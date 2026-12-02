#!/usr/bin/env python3
"""Run addon contracts and inherited Lua 5.1 behavior tests; no game installation."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
ADDON = ROOT / 'src/FafnyirTools'


def check(baseline=False):
    try:
        from lupa.lua51 import LuaRuntime
    except ImportError:
        raise SystemExit('Missing Lupa: install requirements-dev.txt in your Python environment.')
    lua = LuaRuntime(unpack_returned_tuples=True)
    compile_lua = lua.eval('function(s) local f,e=loadstring(s); assert(f,e) end')
    toc = (ADDON / 'FafnyirTools.toc').read_text()
    entries = [line.strip().replace('\\', '/') for line in toc.splitlines()
               if line.strip() and not line.lstrip().startswith('#')]
    assert len(entries) == len(set(entries)), 'Duplicate TOC entry'
    assert all((ADDON / p).is_file() for p in entries), 'Missing TOC file'
    scripts = {p.relative_to(ADDON).as_posix() for p in ADDON.rglob('*.lua')}
    assert set(entries) == scripts, 'An active Lua file is missing from the TOC (or unexpected non-Lua entry)'
    for name in entries:
        compile_lua((ADDON / name).read_text())
    fingerprint = json.loads((ROOT / 'docs/baselines/v1.1.2-quest-xp-fixed.json').read_text())
    expected = {p.removeprefix('FafnyirTools/') for p in fingerprint['files']}
    actual_files = {p.relative_to(ADDON).as_posix() for p in ADDON.rglob('*') if p.is_file()}
    retired = {'Modules/BlizzardBarArt.lua', 'Modules/UnitFrameSources.lua',
               'Modules/UnitFrameNames.lua', 'Modules/FlyoutButtonMatch.lua'}
    assert expected - retired <= actual_files, 'Baseline module/file removed; reconcile feature inventory explicitly'
    assert retired.isdisjoint(actual_files), 'EllesmereUI-owned retired module restored unexpectedly'
    required = {
        'Modules/PermanentCompanionPet.lua': ('PermanentCompanionPet', 'CORE.QOL'),
        'Modules/LevelingForecast.lua': ('LevelingForecast', 'CORE.QOL'),
        'Modules/About.lua': ('About', 'CORE.ABOUT'),
        'Modules/GlobalSettings.lua': ('GlobalSettings', 'CORE.ABOUT'),
        'Modules/ForeverFog.lua': ('ForeverFog', 'CORE.QOL'),
        'Modules/Resting.lua': ('Resting', 'CORE.UNIT_FRAMES'),
        'Modules/NativeResting.lua': ('NativeResting', 'CORE.QOL'),
        'Modules/FPSDisplay.lua': ('FPSDisplay', 'CORE.QOL'),
        'Modules/NicerDamage.lua': ('NicerDamage', 'CORE.QOL'),
        'Modules/TooltipHealthBar.lua': ('TooltipHealthBar', 'CORE.QOL'),
        'Modules/RightClickSelfCast.lua': ('RightClickSelfCast', 'CORE.ACTION_BARS'),
        'Modules/ActionBarMouseover.lua': ('ActionBarMouseover', 'CORE.ACTION_BARS'),
        'Modules/XPBar.lua': ('XPBar', 'CORE.XP_PROGRESSION'),
        'Modules/IconHistoryBorder.lua': ('IconHistoryBorder', 'CORE.QOL'),
        'Modules/BigWigsBorder.lua': ('BigWigsBorder', 'CORE.QOL'),
        'Modules/NaowhForeverIconBorders.lua': ('NaowhForeverIconBorders', 'CORE.QOL'),
        'Modules/CursorReticle.lua': ('CursorReticle', 'CORE.QOL'),
        'Modules/FocusHeader.lua': ('FocusHeader', 'CORE.UNIT_FRAMES'),
        'Modules/SharedArtwork.lua': ('SharedArtwork', 'CORE.UNIT_FRAMES'),
        'Modules/MinimapButtonCollector.lua': ('MinimapButtonCollector', 'CORE.QOL'),
        'Modules/DeviceLayout.lua': ('DeviceLayout', 'CORE.LAYOUTS'),
        'Modules/AuraSkins.lua': ('AuraSkins', 'CORE.UNIT_FRAMES'),
        'Modules/Inventory/Core.lua': ('Inventory', 'CORE.BAGS_INVENTORY'),
    }
    for name, (key, page_key) in required.items():
        text = (ADDON / name).read_text()
        assert re.search(r'key\s*=\s*"' + re.escape(key) + '"', text), name
        assert re.search(r'page\s*=\s*T\("' + re.escape(page_key) + r'"\)', text), name
        assert f'"{key}"' in (ADDON / 'Core/Options.lua').read_text(), f'Feature not ordered in options: {key}'
    version = re.search(r'^## Version: (.+)$', toc, re.M).group(1).strip()
    assert version == re.search(r'local VERSION = "([^"]+)"', (ADDON / 'Modules/About.lua').read_text()).group(1)
    assert '## SavedVariables: FafnyirToolsDB' in toc
    assert '## Dependencies:' not in toc
    assert ('## OptionalDeps: EllesmereUI, EllesmereUIBags, EllesmereUIMinimap, FafnyirMedia, '
            'NaowhForever, NaowhForever_QoL, NaowhForever_Combat') in toc
    interfaces = {value.strip() for value in re.search(r'^## Interface: (.+)$', toc, re.M).group(1).split(',')}
    assert '120107' in interfaces, 'Retail 12.1.7 interface missing'
    assert '120105' in interfaces, 'Retail 12.1.5 interface missing'
    assert '16001' in interfaces, 'Forever interface missing'
    assert entries.index('Core/Bootstrap.lua') < entries.index('Core/Events.lua')
    assert entries.index('Core/Bootstrap.lua') < entries.index('Localization/Core.lua')
    assert entries.index('Localization/Core.lua') < entries.index('Localization/enUS.lua')
    first_module = min(entries.index(name) for name in entries if name.startswith('Modules/'))
    for locale_file in ('Localization/enUS.lua', 'Localization/zhCN.lua', 'Localization/zhTW.lua'):
        assert entries.index(locale_file) < first_module, f'{locale_file} must load before modules'
    lua.execute('SlashCmdList={}; ns={}')
    lua.execute((ADDON / 'Core/Bootstrap.lua').read_text(), 'FafnyirTools', lua.globals().ns)
    lua.execute('''
      for _,key in ipairs({'foreverFog','resting','nativeResting','rightClickSelfCast',
          'deviceLayout','inventory','auraSkins','permanentCompanionPet','xpBar'}) do
        assert(type(FafnyirToolsDB[key])=='table',key)
      end
      FafnyirToolsDB.unrecognizedFutureSetting={keep=true}
      ns:InitializeDatabase(); assert(FafnyirToolsDB.unrecognizedFutureSetting.keep)
    ''')
    release = ROOT / 'releases' / fingerprint['archive']
    assert hashlib.sha256(release.read_bytes()).hexdigest() == fingerprint['sha256'], 'Original release changed'
    if baseline:
        actual = {p.relative_to(ROOT / 'src').as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
                  for p in ADDON.rglob('*') if p.is_file()}
        assert actual == fingerprint['files'], 'Source differs from adopted baseline'
        print('PASS source byte-identical to user-confirmed baseline', flush=True)
    print(f'PASS {len(entries)} Lua files, complete/unique TOC, expected features/pages/default sections, metadata', flush=True)
    for test in ['test_xp.py', 'test_aura_sources_options.py', 'test_reload_contract.py', 'test_companion.py',
                 'test_global_settings.py', 'test_inventory.py', 'test_unit_frame_names.py', 'test_focus_header.py',
                 'test_icon_history_border.py', 'test_bigwigs_border.py', 'test_cursor_reticle.py', 'test_right_click_self_cast.py', 'test_forever_compat.py',
                 'test_diagnostics.py', 'test_shared_artwork.py', 'test_resting.py', 'test_release_names.py',
                 'test_localization.py', 'test_leveling_forecast.py', 'test_native_resting.py', 'test_standalone_mode.py',
                 'test_legacy_standalone_addons.py', 'test_tooltip_health_bar.py', 'test_action_bar_mouseover.py',
                 'test_minimap_button.py', 'test_minimap_collector.py', 'test_compatibility_gates.py',
                 'test_naowh_icon_borders.py',
                 'test_sidebar_order.py']:
        subprocess.run([sys.executable, str(ROOT / 'tests' / test)], cwd=ROOT, check=True)
    print('ALL OFFLINE CHECKS PASSED (in-game rendering/combat still require manual QA)', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--baseline', action='store_true', help='Also require original source fingerprint equality')
    check(parser.parse_args().baseline)

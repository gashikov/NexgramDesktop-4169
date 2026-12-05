#!/usr/bin/env python3
"""Structural checks, not compilation or desktop functional tests."""
from pathlib import Path
from PIL import Image
import yaml

def read(p): return Path(p).read_text()
w=yaml.load(read('.github/workflows/build-windows.yml'), Loader=yaml.BaseLoader)
assert 'workflow_dispatch' in w['on'] and len(w['on']) == 1
workflow=read('.github/workflows/build-windows.yml')
for token in ['secrets.TELEGRAM_API_ID','secrets.TELEGRAM_API_HASH','DESKTOP_APP_DISABLE_AUTOUPDATE=ON','DESKTOP_APP_DISABLE_CRASH_REPORTS=ON','--config Release','Nexgram.exe','LICENSE','LEGAL','SOURCE-INFO.txt']:
    assert token in workflow, token
s=read('Telegram/SourceFiles/ayu/ui/settings/settings_ayu.cpp')
for key in ('saveDeletedMessages','saveMessagesHistory','localPremium'):
    assert f'.getter = &AyuSettings::{key}' in s, key
h=read('Telegram/SourceFiles/ayu/ayu_settings.h')
for value in ('_saveDeletedMessages = true','_saveMessagesHistory = true','_localPremium = false','_ghostModeActive = false'):
    assert value in h, value
assert 'set(output_name "Nexgram")' in read('Telegram/CMakeLists.txt')
assert 'Nexgram Desktop' in read('Telegram/SourceFiles/boxes/about_box.cpp')
assert 'AyuGram' not in '\n'.join(l.split('=',1)[1] for l in read('Telegram/Resources/langs/lang.strings').splitlines() if l.startswith('"') and '=' in l)
for name in ('Telegram/Resources/art/icon256.ico','Telegram/Resources/art/ayu/default/app_icon.ico'):
    im=Image.open(name)
    assert {(x,x) for x in (16,24,32,48,64,128,256)} <= im.info['sizes']
for n in (16,32,48,64,128,256,512):
    for scale in (1,2):
        suffix='@2x' if scale==2 else ''
        assert Image.open(f'Telegram/Resources/art/icon{n}{suffix}.png').size==(n*scale,n*scale)
print('Source, workflow YAML and icon size checks passed; no desktop build or runtime test.')

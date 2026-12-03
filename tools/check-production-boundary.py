#!/usr/bin/env python3
"""Reject accidental dependencies on the legacy preview and cloud adapters."""
import re
import xml.etree.ElementTree as ET
from pathlib import Path

root = Path(__file__).resolve().parent.parent
lib = root / 'lib'
preview = lib / 'preview'
forbidden_packages = {'supabase', 'supabase_flutter', 'http', 'flutter_secure_storage'}
errors = []
for path in lib.rglob('*.dart'):
    if path.is_relative_to(preview):
        continue
    source = path.read_text(encoding='utf-8')
    for directive in re.findall(r'(?m)^\s*(?:import|export|part)\s+([^;]+);', source):
        for uri in re.findall(r"""['"]([^'"]+)['"]""", directive):
            if uri.startswith('package:'):
                package, _, remainder = uri[8:].partition('/')
                if package in forbidden_packages or (
                    package == 'gymms' and (lib / remainder).resolve().is_relative_to(preview)
                ):
                    errors.append(f'{path.relative_to(root)}: forbidden dependency {uri}')
            elif not uri.startswith('dart:') and (path.parent / uri).resolve().is_relative_to(preview):
                errors.append(f'{path.relative_to(root)}: preview dependency {uri}')

pubspec = (root / 'pubspec.yaml').read_text(encoding='utf-8')
for package in forbidden_packages:
    if re.search(rf'(?m)^\s{{2}}{package}:', pubspec):
        errors.append(f'Unexpected direct cloud dependency: {package}')

manifest = ET.parse(root / 'android/app/src/main/AndroidManifest.xml')
android = '{http://schemas.android.com/apk/res/android}'
for permission in manifest.findall('uses-permission'):
    if permission.get(android + 'name') == 'android.permission.INTERNET':
        errors.append('Android production manifest requests INTERNET')
for data in manifest.iter('data'):
    if data.get(android + 'scheme') == 'gymms' and data.get(android + 'host') == 'login':
        errors.append('Android production manifest exposes legacy auth callback')

if errors:
    raise SystemExit('\n'.join(errors))
print('OK: production sources, dependencies and Android manifest are isolated from Kite cloud/demo code.')

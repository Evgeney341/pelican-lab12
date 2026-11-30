$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
python -m venv .venv
if ($LASTEXITCODE -ne 0) { throw 'venv failed' }
& .venv\Scripts\python.exe -m pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) { throw 'pip failed' }
& .venv\Scripts\python.exe prepare_theme.py
if ($LASTEXITCODE -ne 0) { throw 'theme failed' }
& .venv\Scripts\pelican.exe content -s pelicanconf.py
if ($LASTEXITCODE -ne 0) { throw 'build failed' }

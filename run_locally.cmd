@echo off
rem Local preview only. Double-click this file. It does not publish to GitHub Pages.
rem First-time setup: install_prerequisites_for_run_locally.ps1
cd /d "%~dp0"
call bundle install
if errorlevel 1 goto pause
rem --open-url opens the site once Jekyll is ready.
call bundle exec jekyll serve --host 127.0.0.1 --port 4000 --open-url --livereload
:pause
pause

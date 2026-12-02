@echo off
cd /d "%~dp0"
echo Deploying blog...
git add -A
git commit -m "update blog %RANDOM%"
git push origin main
if errorlevel 1 (
echo Deploy failed. Check the git output above.
) else (
echo Done. Site will update in about 1 minute.
)
pause

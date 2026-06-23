@echo off
echo closing explorer...
taskkill /f /im explorer.exe

echo cleaning cache...
cd /d %userprofile%\AppData\Local
if exist IconCache.db (
    del IconCache.db /a
)

echo rebuild cache...
cd /d %userprofile%\AppData\Local\Microsoft\Windows\Explorer
del iconcache*.* /a

echo restart explorer...
start explorer.exe

echo Finish
pause
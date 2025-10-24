title Refesh Icons
echo off

rem Run as local user not as admin

rem Refeshes the icons on the taskbar if they are missing.
rem Does this by calling ie4uinit a internal windows file that is meant to handle the icon database
rem Then deletes the icon cache and restarts explorer
rem Author vroenVen 2025-6-19
rem Source: https://www.elevenforum.com/t/rebuild-icon-cache-in-windows-11.2049/

taskkill /IM explorer.exe /F
start C:\Windows\System32\ie4uinit.exe -show
DEL /A /F /Q "%localappdata%\IconCache.db"
DEL /A /F /Q "%localappdata%\Microsoft\Windows\Explorer\iconcache*"
start Explorer
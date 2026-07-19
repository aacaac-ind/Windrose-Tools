@echo off
date /t
time /t
:start
call C:\Users\Administrator\Tools\winrosestemupdateLocal.cmd
G:\SteamLibrary\steamapps\common\windrose_server\WindroseServer.exe -log
date /t
time /t
goto :start

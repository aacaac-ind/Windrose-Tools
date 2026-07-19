REM is the servers running if so exit
REM tasklist | find /I "WindroseServer.exe" >NUL

REM if "%ERRORLEVEL%"=="0" (
REM  echo %date% %time% [Info]: Windrose Server Still running Please stop.
REM  pause
REM  goto END
REM )


echo Switch to the Steam drive folder
c:
pushd c:\steamcmd
echo Run the steam update command
steamcmd.exe +force_install_dir G:\SteamLibrary\steamapps\common\windrose_server\ +login anonymous +app_update 4129620 validate +quit
rem steamcmd.exe +login anonymous +app_update 4129620 validate +quit
Set CMDERRORLEVEL=%ERRORLEVEL%
popd

:END
echo All Done.
:: exit %CMDERRORLEVEL%

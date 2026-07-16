@echo off
:a
cls
netsh wlan show profile
echo =========================================
set /p fish=Enter Wi-Fi: 
netsh wlan show profile "%fish%" key=clear | findstr "Key Content"
set /p macbook="do you want more(Y,N): "
if "%macbook%"=="y" goto a
if "%macbook%"=="n" goto b
:b
exit

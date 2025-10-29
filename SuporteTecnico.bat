@echo off
title SUPORTE TECNICO

:menu
cls
echo ========= SUPORTE TECNICO =========
echo 0 - Sair
echo 1 - Rede 
echo 2 - Impressoras 
echo 3 - Sistema 
echo ===========================================
set /p opcao=Escolha uma opcao: 

if "%opcao%"=="0" goto sair
if "%opcao%"=="1" goto rede 
if "%opcao%"=="2" goto impressoras
if "%opcao%"=="3" goto sistema,

echo Opcao invalida.
pause
goto menu

:rede
cls
echo ================== REDE ==================
echo 0 - Voltar para o menu inicial
echo 1 - Verificar informacoes completas da rede
echo 2 - Flush DNS
echo 3 - Ping Servidor
echo 4 - Resetar configuracoes de rede (Winsock)
echo 5 - Rotas de rede
echo ===========================================
set /p opcao=Escolha uma opcao: 

if "%opcao%"=="0" goto menu
if "%opcao%"=="1" goto ipall
if "%opcao%"=="2" goto flushdns
if "%opcao%"=="3" goto pingserv 
if "%opcao%"=="4" goto winsock 
if "%opcao%"=="5" goto rotas,

echo Opcao invalida.
pause
goto menu.

:ipall
ipconfig /all
pause
goto menu

:flushdns
ipconfig /flushdns
pause
goto menu

:pingserv
set /p ipNome=Digite o nome ou IP do Servidor:
ping %ipNome%
pause
goto menu

:winsock
netsh winsock reset
netsh int ip reset
echo É necessário reiniciar o computador.
pause
goto menu

:rotas
route print
pause
goto menu

:impressoras
cls
echo =============== IMPRESSORAS ===============
echo 0 - Voltar para o menu inicial
echo 1 - Fix erro 0x0000011b
echo 2 - Fix erro 0x00000bcb
echo 3 - Fix erro 0x00000709
echo 4 - Reiniciar spooler de impressao
echo ===========================================
set /p opcao=Escolha uma opcao: 

if "%opcao%"=="0" goto menu
if "%opcao%"=="1" goto erro11b
if "%opcao%"=="2" goto erro0bcb
if "%opcao%"=="3" goto erro709 
if "%opcao%"=="4" goto spooler,

echo Opcao invalida.
pause
goto menu.

:erro11b
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Print" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f
echo Erro 0x0000011b corrigido.
pause
goto menu

:erro0bcb
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v RestrictDriverInstallationToAdministrators /t REG_DWORD /d 0 /f
echo Erro 0x00000bcb corrigido.
pause
goto menu

:erro709
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcUseNamedPipeProtocol /t REG_DWORD /d 1 /f
echo Erro 0x00000709 corrigido.
pause
goto menu

:spooler
net stop spooler
timeout /t 3 >nul
net start spooler
echo Spooler reiniciado com sucesso.
pause
goto menu


:sistema
cls
echo ================= SISTEMA =================
echo 0 - Voltar para o menu inicial
echo 1 - Reiniciar Computador
echo 2 - Lentidao
echo 3 - Atualizar Group Policy
echo 4 - Processos com maior uso de CPU
echo 5 - Liberar acesso a compartilhamentos
echo 6 - Atualizar pacotes
echo ===========================================
set /p opcao=Escolha uma opcao: 

if "%opcao%"=="0" goto menu
if "%opcao%"=="1" goto reiniciar
if "%opcao%"=="2" goto lentidao
if "%opcao%"=="3" goto updateGp 
if "%opcao%"=="4" goto cpu 
if "%opcao%"=="5" goto compartilhamento
if "%opcao%"=="6" goto atualiza_sistema,

echo Opcao invalida.
pause
goto menu.

:reiniciar
shutdown /r /t 0
goto fim

:lentidao
cls


echo.
echo Etapa 1: Executando SFC...
sfc /scannow

echo.
echo Etapa 2: Limpando arquivos temporarios...
del /f /s /q "%temp%\*.*"
del /f /s /q "%SystemRoot%\SoftwareDistribution\Download\*.*"
del /q /s "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache\*.*"
del /f /s /q "%LocalAppData%\Microsoft\Windows\Explorer\*.*"
rd /s /q "%USERPROFILE%\Recycle.Bin"
del /q /s "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\*.*"
del /f /s /q "C:\Windows\Prefetch\*.*"

REM Parar e desabilitar SysMain
sc stop "SysMain"
sc config "SysMain" start= disabled

REM Parar e desabilitar Connected User Experiences and Telemetry (DiagTrack)
sc stop "DiagTrack"
sc config "DiagTrack" start= disabled

REM Definir AllowTelemetry via reg (pode requerer reboot)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f

REM Aplicar compactação do sistema
echo Aplicando compactacao do sistema com Compact OS...
compact.exe /compactos:always

echo.
echo Operacao concluida. Verifique se foi aplicado corretamente.

echo Aplicando configuracoes visuais...

:: Define "Ajustar para obter melhor desempenho"
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f

:: Desativa todos os efeitos visuais conhecidos
set effects=ComboBoxAnimation CursorShadow DragFullWindows MenuAnimation SelectionFade TooltipAnimation ListBoxSmoothScrolling GradientCaptions TaskbarAnimations FadeEffectMenu FadeEffectTooltip FadeEffectSelection ShowWindowContents
for %%i in (%effects%) do (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\%%i" /v DefaultApplied /t REG_DWORD /d 0 /f
)

:: Ativa apenas as duas opções desejadas:
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\Themes" /v DefaultApplied /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\DropShadow" /v DefaultApplied /t REG_DWORD /d 1 /f

:: Reinicia o Explorer para aplicar as mudanças
taskkill /f /im explorer.exe >nul
start explorer.exe

echo.
echo Configuracoes aplicadas com sucesso.



pause
goto menu

:updateGp 
gpupdate /force
pause
goto menu

:cpu
wmic path Win32_PerfFormattedData_PerfProc_Process get Name,PercentProcessorTime | sort
pause
goto menu

:compartilhamento
powershell -Command "Set-SmbClientConfiguration -RequireSecuritySignature $false -Confirm:$false"
powershell -Command "Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Confirm:$false"
echo Acesso a compartilhamentos liberado.
pause
goto menu

:atualiza_sistema
REM Atualiza todos os pacotes via winget de forma silenciosa
winget upgrade --all --silent --accept-source-agreements --accept-package-agreements
echo Atualizado.
pause
goto menu

:fim


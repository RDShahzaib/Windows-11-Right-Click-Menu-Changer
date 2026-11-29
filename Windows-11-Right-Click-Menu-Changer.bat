@echo off
setlocal EnableExtensions
title Windows 11 Right-Click Menu Changer
color 0B
mode con: cols=68 lines=26 >nul 2>&1

set "REGKEY=HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}"

:MENU
cls
echo.
echo  ================================================================
echo                 WINDOWS 11 RIGHT-CLICK MENU CHANGER
echo  ================================================================
echo.
echo    [1] Enable Windows 10 classic right-click menu
echo    [2] Restore Windows 11 default right-click menu
echo    [3] Check current setting
echo    [4] Exit
echo.
echo  ----------------------------------------------------------------
choice /c 1234 /n /m "  Select an option [1-4]: "
if errorlevel 4 goto END
if errorlevel 3 goto STATUS
if errorlevel 2 goto RESTORE
if errorlevel 1 goto CLASSIC
goto MENU

:CLASSIC
cls
echo.
echo  This enables the classic Windows 10-style context menu
echo  for the current Windows user.
echo.
choice /c YN /n /m "  Apply this change? [Y/N]: "
if errorlevel 2 goto MENU

reg add "%REGKEY%\InprocServer32" /f /ve >nul 2>&1
if errorlevel 1 (
    echo.
    echo  ERROR: Could not update the registry.
    pause
    goto MENU
)

echo.
echo  SUCCESS: Classic context menu setting has been applied.
call :ASKRESTART
goto MENU

:RESTORE
cls
echo.
echo  This removes the classic-menu registry override and returns
echo  the current user to the Windows 11 default context menu.
echo.
choice /c YN /n /m "  Restore Windows 11 menu? [Y/N]: "
if errorlevel 2 goto MENU

reg query "%REGKEY%" >nul 2>&1
if errorlevel 1 (
    echo.
    echo  Windows 11 default menu is already selected.
) else (
    reg delete "%REGKEY%" /f >nul 2>&1
    if errorlevel 1 (
        echo.
        echo  ERROR: Could not remove the registry override.
        pause
        goto MENU
    )
    echo.
    echo  SUCCESS: Classic-menu registry override removed.
)
call :ASKRESTART
goto MENU

:STATUS
cls
echo.
echo  CURRENT CONTEXT MENU SETTING
echo  ----------------------------------------------------------------
reg query "%REGKEY%" >nul 2>&1
if errorlevel 1 (
    echo  Windows 11 default context menu is selected.
) else (
    echo  Classic Windows 10-style context menu override is present.
)
echo.
pause
goto MENU

:ASKRESTART
echo.
choice /c YN /n /m "  Restart Windows Explorer now? [Y/N]: "
if errorlevel 2 (
    echo.
    echo  Explorer was not restarted. The change may take effect
    echo  after signing out and back in, or restarting Explorer later.
    exit /b
)
echo.
echo  Restarting Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1
start "" explorer.exe
echo  Explorer restart command sent.
exit /b

:END
echo.
echo  Exiting Context Menu Manager.
endlocal
exit /b 0

@echo off
setlocal

rem Build Lilly.NoBloodRainRage for RimWorld 1.7.
rem Override RIMWORLD_DIR if your RimWorld installation is elsewhere.
set "MOD_ROOT=%~dp0"
for %%I in ("%MOD_ROOT%..") do set "MOD_ROOT=%%~fI"
set "PROJECT=%MOD_ROOT%\Source\Lilly.NoBloodRainRage.csproj"

if not defined RIMWORLD_DIR set "RIMWORLD_DIR=Y:\SteamLibrary\steamapps\common\RimWorld"

if not exist "%PROJECT%" (
    echo [ERROR] Project file not found:
    echo         "%PROJECT%"
    pause
    exit /b 1
)

if not exist "%RIMWORLD_DIR%\Assembly-CSharp.dll" (
    echo [ERROR] Assembly-CSharp.dll not found:
    echo         "%RIMWORLD_DIR%\Assembly-CSharp.dll"
    echo Set RIMWORLD_DIR to your RimWorld installation directory.
    pause
    exit /b 1
)

if not exist "%RIMWORLD_DIR%\workshop\content\294100\2009463077\1.7\Assemblies\0Harmony.dll" (
    echo [ERROR] Harmony DLL not found in the configured Workshop path.
    echo         "%RIMWORLD_DIR%\workshop\content\294100\2009463077\1.7\Assemblies\0Harmony.dll"
    pause
    exit /b 1
)

where dotnet >nul 2>nul
if errorlevel 1 (
    echo [ERROR] .NET SDK is not installed or dotnet is not on PATH.
    pause
    exit /b 1
)

echo Building Lilly.NoBloodRainRage...
dotnet build "%PROJECT%" --configuration Release /p:GameDir="%RIMWORLD_DIR%"
if errorlevel 1 (
    echo.
    echo [ERROR] Build failed.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] Build completed.
echo Output: "%MOD_ROOT%\1.7\Assemblies\Lilly.NoBloodRainRage.dll"
pause
exit /b 0

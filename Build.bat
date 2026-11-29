@echo off
setlocal

rem Build Lilly.NoBloodRainRage for RimWorld 1.7.
rem Defaults match Lilly's Steam installation. Override RIMWORLD_DIR if needed.
set "MOD_ROOT=%~dp0"
for %%I in ("%MOD_ROOT%..") do set "MOD_ROOT=%%~fI"
set "PROJECT=%MOD_ROOT%\Source\Lilly.NoBloodRainRage.csproj"
if not defined RIMWORLD_DIR set "RIMWORLD_DIR=Y:\SteamLibrary\steamapps\common\RimWorld"
for %%I in ("%RIMWORLD_DIR%\..\..") do set "STEAMAPPS_DIR=%%~fI"
set "HARMONY_DLL=%STEAMAPPS_DIR%\workshop\content\294100\2009463077\1.7\Assemblies\0Harmony.dll"

if not exist "%PROJECT%" (
    echo [ERROR] Project file not found: "%PROJECT%"
    pause
    exit /b 1
)
if not exist "%RIMWORLD_DIR%\Assembly-CSharp.dll" (
    echo [ERROR] RimWorld Assembly-CSharp.dll not found: "%RIMWORLD_DIR%\Assembly-CSharp.dll"
    echo Set RIMWORLD_DIR to your RimWorld installation directory.
    pause
    exit /b 1
)
if not exist "%HARMONY_DLL%" (
    echo [ERROR] Harmony DLL not found: "%HARMONY_DLL%"
    echo Check that Harmony 3.0 is installed in Steam Workshop.
    pause
    exit /b 1
)
where dotnet >nul 2>nul
if errorlevel 1 (
    echo [ERROR] .NET SDK is missing or dotnet is not on PATH.
    pause
    exit /b 1
)

echo Building Lilly.NoBloodRainRage for RimWorld 1.7...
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

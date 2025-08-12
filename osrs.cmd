@echo off
setlocal enabledelayedexpansion

rem RuneLite quick launcher + per-character credential swapping (Windows CMD)
rem Usage:
rem   osrs
rem   osrs -c^|--character LABEL
rem   osrs --snapshot LABEL
rem   osrs --list
rem   osrs -p^|--profile PROFILE
rem   osrs -- [extra args to RuneLite]
rem Tip: set RUNELITE to override the RuneLite path.

set "RL_DIR=%USERPROFILE%\.runelite"
set "BASE_CREDS=%RL_DIR%\credentials.properties"
set "MODE=launch"
set "LABEL="
set "PROFILE="
set "PASS_ARGS="

if not exist "%RL_DIR%" mkdir "%RL_DIR%" >nul 2>&1

:parse
if "%~1"=="" goto endparse

if "%~1"=="-h"  goto usage
if "%~1"=="--help" goto usage

if "%~1"=="--list" (
  set "MODE=list"
  shift
  goto parse
)

if "%~1"=="-c"  (
  if "%~2"=="" ( echo Missing value for -c & exit /b 1 )
  set "LABEL=%~2"
  set "MODE=launch"
  shift & shift
  goto parse
)
if "%~1"=="--character" (
  if "%~2"=="" ( echo Missing value for --character & exit /b 1 )
  set "LABEL=%~2"
  set "MODE=launch"
  shift & shift
  goto parse
)

if "%~1"=="--snapshot" (
  if "%~2"=="" ( echo Missing value for --snapshot & exit /b 1 )
  set "MODE=snapshot"
  set "LABEL=%~2"
  shift & shift
  goto parse
)

if "%~1"=="-p" (
  if "%~2"=="" ( echo Missing value for -p & exit /b 1 )
  set "PROFILE=%~2"
  shift & shift
  goto parse
)
if "%~1"=="--profile" (
  if "%~2"=="" ( echo Missing value for --profile & exit /b 1 )
  set "PROFILE=%~2"
  shift & shift
  goto parse
)

if "%~1"=="--" (
  shift
  set "PASS_ARGS=%*"
  goto endparse
)

rem Unknown token -> treat as pass-through
if defined PASS_ARGS ( set "PASS_ARGS=!PASS_ARGS! %~1" ) else ( set "PASS_ARGS=%~1" )
shift
goto parse

:usage
echo Usage:
echo   osrs
echo   osrs -c^|--character LABEL
echo   osrs --snapshot LABEL
echo   osrs --list
echo   osrs -p^|--profile PROFILE
echo   osrs -- [extra args to RuneLite]
exit /b 0

:endparse

if /i "!MODE!"=="list" (
  for /f "delims=" %%F in ('dir /b "%RL_DIR%\credentials.*.properties" 2^>nul') do (
    set "N=%%~nF"
    set "N=!N:credentials.=!"
    echo !N!
  )
  exit /b 0
)

if /i "!MODE!"=="snapshot" (
  if not exist "%BASE_CREDS%" (
    echo No current credentials found at %BASE_CREDS%.
    echo Open Jagex Launcher, Play as the desired character once, then run snapshot.
    exit /b 1
  )
  copy /y "%BASE_CREDS%" "%RL_DIR%\credentials.!LABEL!.properties" >nul
  echo Saved snapshot: !LABEL!
  exit /b 0
)

rem ---- launch mode ----
if defined LABEL (
  set "SNAP=%RL_DIR%\credentials.!LABEL!.properties"
  if not exist "!SNAP!" (
    echo No snapshot found for "!LABEL!".
    echo First, use the launcher to Play as that character, then run: osrs --snapshot "!LABEL!"
    exit /b 1
  )
  copy /y "!SNAP!" "%BASE_CREDS%" >nul
)

rem Locate RuneLite.exe
set "RL_BIN="
if defined RUNELITE set "RL_BIN=%RUNELITE%"

if not defined RL_BIN if exist "%LOCALAPPDATA%\RuneLite\RuneLite.exe" set "RL_BIN=%LOCALAPPDATA%\RuneLite\RuneLite.exe"
if not defined RL_BIN if exist "%ProgramFiles%\RuneLite\RuneLite.exe" set "RL_BIN=%ProgramFiles%\RuneLite\RuneLite.exe"
if not defined RL_BIN if exist "%ProgramFiles(x86)%\RuneLite\RuneLite.exe" set "RL_BIN=%ProgramFiles(x86)%\RuneLite\RuneLite.exe"

if not defined RL_BIN (
  for /f "delims=" %%P in ('where RuneLite.exe 2^>nul') do if not defined RL_BIN set "RL_BIN=%%P"
)

if not defined RL_BIN (
  echo Could not locate RuneLite automatically.
  echo Set RUNELITE to the full path of RuneLite.exe.
  exit /b 1
)

set "PROFILE_ARG="
if defined PROFILE set "PROFILE_ARG=--profile=!PROFILE!"

if defined PROFILE_ARG (
  call "!RL_BIN!" "!PROFILE_ARG!" !PASS_ARGS!
) else (
  call "!RL_BIN!" !PASS_ARGS!
)
set EXITCODE=!ERRORLEVEL!
exit /b !EXITCODE!

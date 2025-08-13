@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Preview\Common7\Tools\VsDevCmd.bat" -startdir=none -arch=x64 -host_arch=x64

SET ONIG_DIR=%~dp0\src
SET ONIGWRAP_DIR=%~dp0\onigwrap
SET BUILD_DIR=%~dp0\builds
SET THIS_DIR=%~dp0

if not exist %BUILD_DIR% mkdir %BUILD_DIR%

REM First build only oniguruma static library
echo Building oniguruma static library...
copy %ONIG_DIR%\config.h.windows.in %BUILD_DIR%\config.h
cd /d %BUILD_DIR%
nmake -f %ONIG_DIR%\Makefile.windows onig_s.lib

REM Now build onigwrap static library for C# AOT
echo Building onigwrap static library for C# AOT...
cl /c /O2 /DONIG_STATIC /I%ONIG_DIR% /I%BUILD_DIR% %ONIGWRAP_DIR%\onigwrap.c

REM Combine onigwrap.obj with oniguruma static library
echo Combining onigwrap.obj with oniguruma static library...
lib /out:libonigwrap.lib onigwrap.obj onig_s.lib

echo Build complete!
echo libonigwrap.lib (static library for C# AOT) created in %BUILD_DIR%
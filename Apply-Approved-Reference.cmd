@echo off
setlocal
cd /d "%~dp0" || goto fail
set "target=8facfb2c7534f9415bf0c8ee1113a0ee1daab90e"
set "base=ab0f46c8455b85d23e9e5e748d23e02f5920e267"
if not exist ".git" goto fail
set "branch="
for /f %%B in ('git branch --show-current') do set "branch=%%B"
if not "%branch%"=="master" goto changed
git merge-base --is-ancestor "%target%" HEAD 2>nul && goto done
call :same HEAD "%base%" || goto changed
git diff --cached --quiet || goto changed
git bundle verify approved-reference.bundle || goto fail
git bundle list-heads approved-reference.bundle | findstr /b /c:"%target% " >nul || goto fail
git bundle unbundle approved-reference.bundle || goto fail
call :same "%target%~1" "%base%" || goto fail
for %%F in ("ABOUT.md" "AndroidConfessional-Project-v0.3.pdf" "image(2).webp") do call :verify "%%~F" || goto changed
git -c core.autocrlf=false add -- "ABOUT.md" "AndroidConfessional-Project-v0.3.pdf" "image(2).webp" || goto fail
git merge --ff-only "%target%" || goto fail
call :same HEAD "%target%" || goto fail
:done
echo Success. Local master includes 8facfb2. Nothing was pushed.
if /i not "%~1"=="--test" pause
exit /b 0
:verify
set "expected="
for /f %%H in ('git rev-parse "%target%:%~1"') do set "expected=%%H"
if not defined expected exit /b 1
for /f %%H in ('git hash-object --no-filters -- "%~1"') do if "%%H"=="%expected%" exit /b 0
exit /b 1
:same
for /f %%H in ('git rev-parse "%~1"') do if "%%H"=="%~2" exit /b 0
exit /b 1
:changed
echo Stopped. Check the branch, staged changes and approved files.
:fail
echo Could not apply the commit. Review the message above.
if /i not "%~1"=="--test" pause
exit /b 1
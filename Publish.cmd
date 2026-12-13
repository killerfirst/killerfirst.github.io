@echo off
setlocal
cd /d "%~dp0"
set "REPO=killerfirst/killerfirst.github.io"
set "REMOTE=https://github.com/%REPO%.git"
echo Publishing Mathematical Notes to https://killerfirst.github.io/
where git >nul 2>&1 || goto tools
where gh >nul 2>&1 || goto tools
set "ACCOUNT="
for /f "delims=" %%A in ('gh api user --jq .login') do set "ACCOUNT=%%A"
if /i not "%ACCOUNT%"=="killerfirst" goto account
if not exist "_config.yml" goto failed
if not exist ".git" git init -b main
if not exist ".git" goto failed
set "CURRENT="
for /f "delims=" %%A in ('git remote get-url origin 2^>nul') do set "CURRENT=%%A"
if not defined CURRENT git remote add origin "%REMOTE%"
for /f "delims=" %%A in ('git remote get-url origin') do set "CURRENT=%%A"
if /i not "%CURRENT%"=="%REMOTE%" goto wrongrepo
gh repo view %REPO% --json name >nul 2>&1
if errorlevel 1 (
  gh repo create %REPO% --public --description "Mathematical Notes" || goto failed
)
git add -- .gitignore Gemfile LICENSE-Poole.md README.md Publish.cmd _config.yml _includes _layouts _posts _templates assets archive.html categories.html index.html || goto failed
git diff --cached --quiet
if errorlevel 1 (
  git -c user.name=killerfirst -c user.email=196741018+killerfirst@users.noreply.github.com commit -m "Publish mathematical notes" || goto failed
)
git -c credential.helper= -c "credential.helper=!gh auth git-credential" push -u origin HEAD:main || goto failed
gh api repos/%REPO%/pages --silent >nul 2>&1
if errorlevel 1 (
  gh api -X POST repos/%REPO%/pages -f "source[branch]=main" -f "source[path]=/" --silent || goto pages
)
echo Published to GitHub. Pages may take a few minutes to finish building.
echo https://killerfirst.github.io/
pause
exit /b 0
:tools
echo Install Git and GitHub CLI first.
goto failed
:account
echo Check your connection and run gh auth login with your killerfirst account.
goto failed
:wrongrepo
echo This folder points to another repository. No push was attempted.
goto failed
:pages
echo Files pushed. Check the Pages source. Choose main and the root folder.
echo https://github.com/%REPO%/settings/pages
pause
exit /b 1
:failed
echo Publication stopped. Check the message above and retry.
pause
exit /b 1

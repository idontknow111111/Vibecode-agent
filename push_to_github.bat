@echo off
setlocal EnableExtensions
title Vibecode Agent - GitHub Publisher
color 0A
cd /d "%~dp0"

cls
echo ================================================================
echo           VIBECODE AGENT - GITHUB REPOSITORY PUBLISHER
echo ================================================================
echo.
echo Target GitHub Repo: https://github.com/idontknow111111/vibecode-agent-v1.git
echo.
echo [1/3] Adding all files and staging commits...
git add .
git commit -m "Release Vibecode Agent v3.0 - Universal Windows PC AI Agent" >nul 2>nul

echo [2/3] Setting remote origin...
git remote remove origin >nul 2>nul
git remote add origin https://github.com/idontknow111111/vibecode-agent-v1.git
git branch -M main

echo [3/3] Pushing to GitHub (Branch: main)...
echo.
echo NOTE: If a GitHub login window appears, please authorize the login.
echo.
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ================================================================
    echo   [SUCCESS] Vibecode Agent was successfully published to GitHub!
    echo   Repository URL: https://github.com/idontknow111111/vibecode-agent-v1
    echo ================================================================
) else (
    echo.
    echo [!] Push failed or cancelled.
    echo IMPORTANT: Make sure you created the empty repository "vibecode-agent-v1" on GitHub first:
    echo https://github.com/new
)

echo.
echo Press any key to exit.
pause >nul

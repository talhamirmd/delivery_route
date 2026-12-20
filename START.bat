@echo off
title Delivery route planner
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1" -Port 8001
if errorlevel 1 pause

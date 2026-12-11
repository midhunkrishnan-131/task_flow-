@echo off
title Taskflow Desktop
if not exist node_modules (
  echo Installing dependencies first...
  call npm install
)
call npm start

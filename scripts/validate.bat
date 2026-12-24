@echo off
call cargo fmt --all -- --check
if errorlevel 1 exit /b %errorlevel%
call cargo clippy --all-targets --all-features -- -D warnings
if errorlevel 1 exit /b %errorlevel%
call cargo test --all-targets --all-features
if errorlevel 1 exit /b %errorlevel%

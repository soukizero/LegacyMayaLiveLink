@echo off

if exist "%~dp0..\..\..\..\Intermediate\Build\Win64\MayaLiveLinkPlugin%1\" (
  echo "Remove MayaLiveLinkPlugin%1"
  RMDIR "%~dp0..\..\..\..\Intermediate\Build\Win64\MayaLiveLinkPlugin%1" /S /Q
)

if exist "%~dp0..\..\..\..\Binaries\Win64\Maya\" (
  echo "Remove MayaBinaries"
  RMDIR "%~dp0..\..\..\..\Binaries\Win64\Maya" /S /Q
)

"%~dp0BuildMayaPlugin.bat" %1
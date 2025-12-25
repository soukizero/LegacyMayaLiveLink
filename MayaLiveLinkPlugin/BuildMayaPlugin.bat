@echo off

if exist "%~dp0Staging\MayaLiveLink\Binaries\%1\" (
  RMDIR "%~dp0Staging\MayaLiveLink\Binaries\%1" /S /Q
)

MKDIR %~dp0Staging

"%~dp0..\..\..\..\Build\BatchFiles\RunUAT.bat" BuildGraph -Script=Engine/Source/Programs/NotForLicensees/MayaLiveLinkPlugin/BuildMayaPlugin.xml -Target="Stage Maya Plugin Module" -set:MayaVersion=%1
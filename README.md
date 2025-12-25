# Legacy MayaLiveLink Plugin
Plugin for Maya that send data to Unreal Engine.
![](images/LegacyMayaLiveLink.png)
*Maya 2024 with Unreal Engine 5.7*

## Introduction

Since Epic Games ceased support for the legacy MayaLiveLink plugin and transferred its maintenance to Autodesk, versions of Maya released after Maya 2022 have had to use the LiveLink plugin maintained by Autodesk.

Although the plugin maintained by Autodesk offers numerous new features and improves the tool GUI, it customized a Live Link Provider. Users have to use Autodesk's MayaUnrealLiveLink plugin in Unreal Engine to receive data sent from Maya, which results in incompatibility with Unreal Engine's native Live Link and causes considerable inconvenience and no Blueprint nodes supported.

If you want to use the version after Maya 2022 with the native LiveLink support, please try this.

This repository:

* Restores the original [MayaLiveLink](https://github.com/ue4plugins/MayaLiveLink) plugin maintained by Epic Games, enabling its use in any Unreal Engine version that supports Live Link, including the latest Unreal Engine 5.7.

* MayaLiveLinkUI.py is updated to remove dependencies on pymel and adding support for Python 3 to be executed in Maya 2023-2026.

* Maya version argument can be specified when running the build command.

## How to compile

1. Download [Unreal Engine 4.27 source code](https://github.com/EpicGames/UnrealEngine/archive/refs/tags/4.27.2-release.zip) and [Commit.gitdeps.xml](https://github.com/EpicGames/UnrealEngine/releases/download/4.27.2-release/Commit.gitdeps.xml) from GitHub.

2. Replace original Engine/Build/Commit.gitdeps.xml with the downloaded one.

3. Run Setup.bat and GenerateProjectFiles.bat.

4. Clone this repository.

5. Copy "MayaLiveLinkPlugin" folder to Engine/Source/Programs/NotForLicensees, create the directory if not exists.

6. Set up the environment variable for Maya devkit:
```
MAYA_WIN_DIR_2024=c:\MayaDevKits\2024\devkitBase
```

7. Run command prompt from Engine/Source/Programs/NotForLicensees/MayaLiveLinkPlugin, run this command to build: 
```shell
BuildMayaPlugin.bat 2024
```

8. If everything run correctly, you will find "Staging" folder created and related Maya plugin generated.

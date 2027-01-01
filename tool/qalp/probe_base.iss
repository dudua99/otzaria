#define Variant "base"
[Setup]
AppName=qalpbase
AppVersion=1
CreateAppDir=no
OutputDir=.
OutputBaseFilename=probe_base
PrivilegesRequired=lowest
Uninstallable=no

[Code]
function GetACP: Cardinal; external 'GetACP@kernel32.dll stdcall';
#include "base.inc"
#include "body.inc"

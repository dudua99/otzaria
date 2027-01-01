#define Variant "full"
[Setup]
AppName=qalpfull
AppVersion=1
CreateAppDir=no
OutputDir=.
OutputBaseFilename=probe_full
PrivilegesRequired=lowest
Uninstallable=no

[Code]
function GetACP: Cardinal; external 'GetACP@kernel32.dll stdcall';
#include "full.inc"
#include "body.inc"

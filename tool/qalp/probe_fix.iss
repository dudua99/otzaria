#define Variant "fix"
[Setup]
AppName=qalpfix
AppVersion=1
CreateAppDir=no
OutputDir=.
OutputBaseFilename=probe_fix
PrivilegesRequired=lowest
Uninstallable=no

[Code]
function GetACP: Cardinal; external 'GetACP@kernel32.dll stdcall';
#include "fix.inc"
#include "body.inc"

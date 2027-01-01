; זמני (lowpath0101): השגרות האמיתיות (fix).
#define Variant "fix"
[Setup]
AppName=lowpath0101fix
AppVersion=1
CreateAppDir=no
OutputDir=.
OutputBaseFilename=probe_fix
PrivilegesRequired=lowest
Uninstallable=no

[Code]
function GetACP: Cardinal; external 'GetACP@kernel32.dll stdcall';
#include "..\..\installer\preserve_semantic_model.iss"
#include "..\..\installer\library_staging_cleanup.iss"
#include "funcs_fix.inc"
#include "body.inc"

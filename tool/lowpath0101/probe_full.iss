; זמני (lowpath0101): השגרות האמיתיות (full).
#define Variant "full"
[Setup]
AppName=lowpath0101full
AppVersion=1
CreateAppDir=no
OutputDir=.
OutputBaseFilename=probe_full
PrivilegesRequired=lowest
Uninstallable=no

[Code]
function GetACP: Cardinal; external 'GetACP@kernel32.dll stdcall';
#include "..\..\installer\preserve_semantic_model.iss"
#include "..\..\installer\library_staging_cleanup.iss"
#include "funcs_full.inc"
#include "body.inc"

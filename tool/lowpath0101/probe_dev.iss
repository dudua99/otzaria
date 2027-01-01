; זמני (lowpath0101): השגרות האמיתיות (dev).
#define Variant "dev"
[Setup]
AppName=lowpath0101dev
AppVersion=1
CreateAppDir=no
OutputDir=.
OutputBaseFilename=probe_dev
PrivilegesRequired=lowest
Uninstallable=no

[Code]
function GetACP: Cardinal; external 'GetACP@kernel32.dll stdcall';
#include "..\..\installer\preserve_semantic_model.iss"
#include "..\..\installer\library_staging_cleanup.iss"
#include "funcs_dev.inc"
#include "body.inc"

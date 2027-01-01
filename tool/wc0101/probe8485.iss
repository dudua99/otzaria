; זמני (wincheck0101, לא ל-PR): מריץ את השגרות האמיתיות של #8485 ב-Inno Setup
; על NTFS אמיתי, באותו רצף החלפה כמו ExtractLibraryArchives ב-otzaria.iss.
[Setup]
AppName=probe8485
AppVersion=1
CreateAppDir=no
OutputDir=.
#ifndef OutName
  #define OutName "probe8485"
#endif
OutputBaseFilename={#OutName}
PrivilegesRequired=lowest
Uninstallable=no
DisableWelcomePage=yes

[Code]
#include "..\..\installer\preserve_semantic_model.iss"
#ifndef CleanupInc
  #define CleanupInc "..\..\installer\library_staging_cleanup.iss"
#endif
#include CleanupInc

function Swap(const LibraryRoot: String): String;
var
  BooksPath, SourceBooks, BooksBackup: String;
begin
  BooksPath := LibraryRoot + '\books';
  SourceBooks := LibraryRoot + '\staging\books';
  if not CopySemanticModelDirectory(BooksPath + '\' + SemanticModelFolderName,
      SourceBooks + '\' + SemanticModelFolderName) then
  begin
    Result := 'ABORT semantic';
    exit;
  end;
  if not CopyExistingPdfFiles(BooksPath, SourceBooks) then
  begin
    Result := 'ABORT BooksSwapFailed (pdf)';
    exit;
  end;
  BooksBackup := AvailableLibraryPath(LibraryRoot + '\.otzaria-books-backup',
    BooksPath, '');
  if (BooksBackup = '') or not RenameFile(BooksPath, BooksBackup) then
  begin
    Result := 'ABORT rename old';
    exit;
  end;
  if not RenameFile(SourceBooks, BooksPath) then
  begin
    RestoreLibraryBackup(BooksBackup, BooksPath);
    Result := 'ABORT move new';
    exit;
  end;
  RemoveReplacedLibrary(BooksBackup, BooksPath);
  Result := 'SWAPPED backup=' + BooksBackup;
end;

function InitializeSetup(): Boolean;
var
  Root, Outcome: String;
begin
  Root := ExpandConstant('{param:ROOT|}');
  Outcome := Swap(Root);
  Log('P85 ' + Root + ': ' + Outcome);
  SaveStringToFile(Root + '\outcome.txt', Outcome, False);
  Result := False;
end;

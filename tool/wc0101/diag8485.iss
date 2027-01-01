; זמני (wincheck0101): למה RemoveReplacedLibrary משאיר גיבוי כשהכול עבר.
[Setup]
AppName=diag8485
AppVersion=1
CreateAppDir=no
OutputDir=.
OutputBaseFilename=diag8485
PrivilegesRequired=lowest
Uninstallable=no

[Code]
#include "..\..\installer\preserve_semantic_model.iss"
#include "..\..\installer\library_staging_cleanup.iss"

function InitializeSetup(): Boolean;
var
  Root: String;
  FindRec: TFindRec;
  Lit: String;
begin
  Root := ExpandConstant('{param:ROOT|}');
  Lit := 'תלמוד בבלי';
  Log('D85 literal length=' + IntToStr(Length(Lit)) + ' managed(literal)=' + IntToStr(Ord(IsManagedLibraryEntry(Lit))) +
    ' DirExists(root+literal)=' + IntToStr(Ord(DirExists(Root + '\' + Lit))));
  Log('D85 CompareText(same)=' + IntToStr(CompareText('תלמוד', 'תלמוד')) + ' CompareText(different hebrew, same length)=' + IntToStr(CompareText('אבגדה', 'ספרים')) +
    ' Lowercase(path with hebrew)="' + Lowercase('C:\ספרים\Books') + '"');
  if FindFirst(Root + '\*', FindRec) then
  try
    repeat
      if (FindRec.Name <> '.') and (FindRec.Name <> '..') then
        Log('D85 entry "' + FindRec.Name + '" len=' + IntToStr(Length(FindRec.Name)) +
          ' lower="' + Lowercase(FindRec.Name) + '" managed=' + IntToStr(Ord(IsManagedLibraryEntry(FindRec.Name))) +
          ' equalsLiteral=' + IntToStr(Ord(FindRec.Name = Lit)) +
          ' ansiLower="' + AnsiLowercase(FindRec.Name) + '" posRaw=' + IntToStr(Pos('|' + FindRec.Name + '|', '|תלמוד בבלי|')));
    until not FindNext(FindRec);
  finally
    FindClose(FindRec);
  end;
  Result := False;
end;

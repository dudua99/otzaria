// זמני (lowpath0101): תרחישים עם נתיבים עבריים באותו אורך.
const
  TestKey = 'Software\OtzariaLowpath0101';

function Q(const S: String): String;
begin
  Result := '"' + S + '"';
end;

function B(V: Boolean): String;
begin
  if V then Result := 'True' else Result := 'False';
end;

procedure SetPath(const V: String);
begin
  RegWriteExpandStringValue(HKCU, TestKey, 'Path', V);
end;

function GetPath(): String;
begin
  Result := '';
  RegQueryStringValue(HKCU, TestKey, 'Path', Result);
end;

procedure RunCase(const Name, Before, Op, Arg: String);
begin
  SetPath(Before);
  if Op = 'contains' then
    Log('LP ' + Name + ' contains(' + Q(Arg) + ') in ' + Q(Before) + ' = ' + B(PathValueContains(HKCU, TestKey, Arg)))
  else
  begin
    RemoveAppFromPathValue(HKCU, TestKey, Arg);
    Log('LP ' + Name + ' remove(' + Q(Arg) + ') from ' + Q(Before) + ' -> ' + Q(GetPath()));
  end;
end;

function Ords(const S: String): String;
var
  I: Integer;
begin
  Result := 'len=' + IntToStr(Length(S)) + ' [';
  for I := 1 to Length(S) do
    Result := Result + IntToStr(Ord(S[I])) + ' ';
  Result := Result + ']';
end;

procedure Diag();
var
  V, L, Needle: String;
  Arr: array[0..1] of String;
begin
  V := 'D:\אב;';
  SetPath(V);
  V := GetPath();
  L := Lowercase(V);
  Log('LP d1 literal Lowercase: ' + Ords(Lowercase('D:\אב;')));
  Log('LP d2 var(registry) raw: ' + Ords(V) + ' Lowercase: ' + Ords(L));
  Needle := ';' + Lowercase('D:\אב') + ';';
  Arr[0] := ';' + Lowercase('D:\אב') + ';';
  Log('LP d3 needle var: ' + Ords(Needle) + ' needle array: ' + Ords(Arr[0]));
  L := Lowercase(';' + V);
  Log('LP d4 Lowercase(";"+var): ' + Ords(L) + ' Pos(needle)=' + IntToStr(Pos(Needle, L)) + ' Pos(array)=' + IntToStr(Pos(Arr[0], L)));
  V := 'D:\אב';
  Log('LP d5 Lowercase(var literal-assigned): ' + Ords(Lowercase(V)) + ' AnsiLowercase: ' + Ords(AnsiLowercase(V)));
end;

function InitializeSetup(): Boolean;
begin
  Log('LP variant={#Variant} ACP=' + IntToStr(GetACP) + ' Lowercase=' + Q(Lowercase('D:\תוכנות\אוצריא')));
  Diag();
  RunCase('p10-hebrew-user', 'C:\Users\משה\AppData\Local\Programs\Otzaria;C:\Other', 'remove', 'C:\Users\משה\AppData\Local\Programs\Otzaria');
  RunCase('p11-hebrew-user', 'C:\Users\משה\AppData\Local\Programs\Otzaria;C:\Other', 'contains', 'C:\Users\משה\AppData\Local\Programs\Otzaria');
  // PATH: תיקייה עברית אחרת באותו אורך ובאותו מבנה.
  RunCase('p1-install', 'C:\Tools;D:\תוכנות\פייתון;C:\Other', 'contains', 'D:\תוכנות\אוצריא');
  RunCase('p2-uninstall', 'C:\Tools;D:\תוכנות\פייתון;D:\תוכנות\אוצריא;C:\Other', 'remove', 'D:\תוכנות\אוצריא');
  RunCase('p3-uninstall-slash', 'D:\תוכנות\פייתון\;D:\תוכנות\אוצריא\', 'remove', 'D:\תוכנות\אוצריא');
  // אותו נתיב בדיוק: חייב להימצא ולהימחק.
  RunCase('p4-same-hebrew', 'C:\Tools;D:\תוכנות\אוצריא\;C:\Other', 'contains', 'D:\תוכנות\אוצריא');
  RunCase('p5-same-hebrew', 'C:\Tools;D:\תוכנות\אוצריא;D:\תוכנות\אוצריא\;C:\Other', 'remove', 'D:\תוכנות\אוצריא');
  // ASCII באותיות שונות: חייב להישאר לא תלוי רישיות.
  RunCase('p6-ascii-case', 'C:\Tools;C:\PROGRAM FILES\OTZARIA\;C:\Other', 'contains', 'C:\Program Files\Otzaria');
  RunCase('p7-ascii-case', 'C:\Tools;C:\PROGRAM FILES\OTZARIA\;c:\program files\otzaria;C:\Other', 'remove', 'C:\Program Files\Otzaria');
  RunCase('p8-mixed-case', 'C:\Users\משה\AppData\Local\Programs\OTZARIA', 'remove', 'C:\Users\משה\AppData\Local\Programs\Otzaria');
  RunCase('p9-user-dir', 'C:\Users\משה\AppData\Local\Programs\Otzaria', 'remove', 'C:\Users\דוד\AppData\Local\Programs\Otzaria');
  RegDeleteKeyIncludingSubkeys(HKCU, TestKey);
  // השגרות שבהערת המתחזקים (ללא שינוי בענף): מה הן מחזירות.
  Log('LP n1 LibraryPathsOverlap(D:\ספרים\books, D:\אוצרי\books) = ' + B(LibraryPathsOverlap('D:\ספרים\books', 'D:\אוצרי\books')));
  Log('LP n2 LibraryPathsOverlap(D:\ספרים\books, D:\ספרים\index) = ' + B(LibraryPathsOverlap('D:\ספרים\books', 'D:\ספרים\index')));
  Log('LP n3 LibraryPathsOverlap(D:\ספרים\books, D:\ספרים\.otzaria-library-install) = ' + B(LibraryPathsOverlap('D:\ספרים\books', 'D:\ספרים\.otzaria-library-install')));
  Log('LP n4 PathStartsWith(C:\משתמש\Otzaria, {commonpf}) = ' + B(PathStartsWith('C:\משתמש\Otzaria', ExpandConstant('{commonpf}'))) + ' commonpf=' + Q(ExpandConstant('{commonpf}')));
  Log('LP n5 PathStartsWith(C:\PROGRAM FILES\Otzaria, {commonpf}) = ' + B(PathStartsWith('C:\PROGRAM FILES\Otzaria', ExpandConstant('{commonpf}'))));
  Log('LP n6 IsPathUnder(Lowercase(C:\תכנית\x\), {win}) = ' + B(IsPathUnder(Lowercase('C:\תכנית\x\'), ExpandConstant('{win}'))) + ' win=' + Q(ExpandConstant('{win}')) + ' commonappdata=' + Q(ExpandConstant('{commonappdata}')));
  Log('LP n7 IsPathUnder(Lowercase(C:\PROGRAM FILES\Otzaria\), {commonpf}) = ' + B(IsPathUnder(Lowercase('C:\PROGRAM FILES\Otzaria\'), ExpandConstant('{commonpf}'))));
  Log('LP n8 GetLibraryIndexPath condition Pos(Lowercase(D:\אוצרי\), Lowercase(D:\ספרים\books)) = ' + IntToStr(Pos(Lowercase('D:\אוצרי\'), Lowercase('D:\ספרים\books'))));
  Log('LP n9 CompareText(D:\אוצרי, D:\ספרים) = ' + IntToStr(CompareText('D:\אוצרי', 'D:\ספרים')));
  Log('LP n10 userappdata=' + Q(ExpandConstant('{userappdata}')) + ' autopf=' + Q(ExpandConstant('{autopf}')));
  Result := False;
end;

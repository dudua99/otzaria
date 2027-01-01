
const
  K = 'Software\OtzariaQaLowpath';

function Ords(const S: String): String;
var I: Integer;
begin
  Result := IntToStr(Length(S)) + ':';
  for I := 1 to Length(S) do Result := Result + ' ' + IntToStr(Ord(S[I]));
end;

function Bs(V: Boolean): String;
begin
  if V then Result := 'True' else Result := 'False';
end;

procedure SetP(const V: String);
begin
  RegWriteExpandStringValue(HKCU, K, 'Path', V);
end;

function GetP(): String;
begin
  Result := '<none>';
  RegQueryStringValue(HKCU, K, 'Path', Result);
end;

procedure Rm(const Id, Before, App: String);
begin
  SetP(Before);
  RemoveAppFromPathValue(HKCU, K, App);
  Log('QA {#Variant} ' + Id + ' remove -> [' + GetP() + ']');
end;

procedure Ct(const Id, Before, App: String);
begin
  SetP(Before);
  Log('QA {#Variant} ' + Id + ' contains = ' + Bs(PathValueContains(HKCU, K, App)));
end;

procedure Mech();
var V, L: String;
begin
  V := 'D:\אב';
  L := Lowercase(V);
  Log('QA {#Variant} M0 acp=' + IntToStr(GetACP()));
  Log('QA {#Variant} M1 stored Lowercase(var) = ' + Ords(L));
  Log('QA {#Variant} M2 concat = ' + Ords(';' + Lowercase(V) + ';'));
  Log('QA {#Variant} M3 Pos(Lowercase(var),var) = ' + IntToStr(Pos(Lowercase(V), V)));
  Log('QA {#Variant} M4 Lowercase(Latin1 MÜLLER) = ' + Ords(Lowercase('MÜLLER')));
  L := Lowercase('MÜLLER');
  Log('QA {#Variant} M5 stored Lowercase(MÜLLER) = ' + Ords(L));
  Log('QA {#Variant} M6 Lowercase(var)=Lowercase(other same len) = ' + Bs(Lowercase(V) = Lowercase('D:\גד')));
end;

procedure Cases();
var App, Other: String;
begin
  App := 'C:\Users\משה\AppData\Local\Programs\Otzaria';
  Rm('S1', 'C:\A;' + App + ';C:\B', App);
  Rm('S2', 'C:\A;c:\USERS\משה\appdata\LOCAL\programs\OTZARIA\;C:\B', App);
  Rm('S3', App + '2;' + App + '\bin;C:\B', App);
  Rm('S4', 'C:\Users\דוד\AppData\Local\Programs\Otzaria;C:\B', App);
  Rm('S5', App, App);
  Rm('S6', App + ';' + App + '\;C:\B;' + App, App);
  Rm('S7', '', App);
  Ct('C1', 'C:\Users\דוד\AppData\Local\Programs\Otzaria;C:\B', App);
  Ct('C2', 'C:\A;C:\USERS\משה\APPDATA\Local\Programs\Otzaria\', App);
  Ct('C3', 'C:\A;' + App + '2', App);
  Ct('C4', 'C:\A;C:\PROGRAM FILES\OTZARIA\', 'C:\Program Files\Otzaria');
  Other := 'D:\תוכנות\פייתון';
  Ct('C5', 'C:\A;' + Other, 'D:\תוכנות\אוצריא');
  Rm('S8', Other + ';D:\תוכנות\אוצריא\', 'D:\תוכנות\אוצריא');
  Rm('L1', 'C:\A;C:\MÜLLER\Otzaria;C:\B', 'C:\Müller\Otzaria');
  Ct('L2', 'C:\A;C:\MÜLLER\Otzaria', 'C:\Müller\Otzaria');
  Rm('L3', 'C:\A;C:\Müller\Otzaria;C:\B', 'C:\Müller\Otzaria');
  RegDeleteKeyIncludingSubkeys(HKCU, K);
end;

function InitializeSetup(): Boolean;
begin
  Mech();
  Cases();
  Result := False;
end;

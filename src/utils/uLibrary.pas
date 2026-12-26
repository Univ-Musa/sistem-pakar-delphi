unit uLibrary;

interface

uses
  System.SysUtils, System.UITypes, System.Hash, Vcl.Dialogs, Vcl.Forms, Vcl.StdCtrls,
  ZDataset;

const
  judul = 'Sistem Pakar';

function Tanya(s: string): Boolean;
procedure Berhasil(s: string);
function CommandSQL(Query: TZQuery; _SQL: string; cari: Boolean): Boolean;
function CekNullEdit(Edit: TEdit; Nama: string): Boolean;
function CekNullMemo(Memo: TMemo; Nama: string): Boolean;

procedure TampilKeCombo(Combo: TComboBox; Query: TZQuery; _SQL: string);
function FetchCodeCombo(Teks: string): string;
function CekData(Query: TZQuery; nmTabel: string): Boolean;
procedure KosongTabel(const Query: TZQuery; nmTabel: string);
function Enkripsi(const Teks: string): string;
function EscapeHTML(const S: string): string;

implementation

function Tanya(s: string): Boolean;
begin
  Result := MessageDlg('Yakin anda akan ' + s + ' ?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes;
end;

procedure Berhasil(s: string);
begin
  MessageDlg(s, mtInformation, [mbOK], 0);
end;

function CommandSQL(Query: TZQuery; _SQL: string; cari: Boolean): Boolean;
begin
  try
    Result := True;
    with Query do
    begin
      Close;
      SQL.Clear;
      SQL.Add(_SQL);
      if cari then
        Open
      else
        ExecSQL;
    end;
  except
    on E: Exception do
    begin
      Result := False;
      MessageDlg('Query error: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

function CekNullEdit(Edit: TEdit; Nama: string): Boolean;
begin
  Result := Trim(Edit.Text) = '';
  if Result then
  begin
    MessageDlg('Kolom ' + Nama + ' tidak boleh kosong!', mtWarning, [mbOK], 0);
    Edit.SetFocus;
  end;
end;

function CekNullMemo(Memo: TMemo; Nama: string): Boolean;
begin
  Result := Trim(Memo.Text) = '';
  if Result then
  begin
    MessageDlg('Kolom ' + Nama + ' tidak boleh kosong!', mtWarning, [mbOK], 0);
    Memo.SetFocus;
  end;
end;

procedure TampilKeCombo(Combo: TComboBox; Query: TZQuery; _SQL: string);
begin
  Combo.Items.Clear;
  if CommandSQL(Query, _SQL, True) then
  begin
    with Query do
    begin
      First;
      while not Eof do
      begin
        Combo.Items.Add(Fields[0].AsString + ' - ' + Fields[1].AsString);
        Next;
      end;
    end;
  end;
end;

function FetchCodeCombo(Teks: string): string;
var
  P: Integer;
begin
  P := Pos(' - ', Teks);
  if P > 0 then
    Result := Copy(Teks, 1, P - 1)
  else
    Result := Teks;
end;

function CekData(Query: TZQuery; nmTabel: string): Boolean;
begin
  CommandSQL(Query, 'SELECT * FROM ' + nmTabel, True);
  Result := Query.IsEmpty;
end;

procedure KosongTabel(const Query: TZQuery; nmTabel: string);
begin
  CommandSQL(Query, 'TRUNCATE ' + nmTabel, False);
end;

function Enkripsi(const Teks: string): string;
begin
  Result := THashSHA2.GetHashString(Teks);
end;

function EscapeHTML(const S: string): string;
begin
  Result := StringReplace(S, '&', '&amp;', [rfReplaceAll]);
  Result := StringReplace(Result, '<', '&lt;', [rfReplaceAll]);
  Result := StringReplace(Result, '>', '&gt;', [rfReplaceAll]);
  Result := StringReplace(Result, '"', '&quot;', [rfReplaceAll]);
end;

end.

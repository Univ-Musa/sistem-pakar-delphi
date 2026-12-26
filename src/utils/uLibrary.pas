unit uLibrary;

interface

uses
  Winapi.Windows, System.SysUtils, System.UITypes, System.Hash, System.Math,
  Vcl.Dialogs, Vcl.Forms, Vcl.StdCtrls, Vcl.ComCtrls, ZDataset;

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
procedure AutoFitListView(LV: TListView);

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

procedure AutoFitListView(LV: TListView);
var
  i, j, ColCount, AvailWidth, TotalWidth, FlexTotal, Excess, NewW, MinW: Integer;
  Desired, FinalW: array of Integer;
  CellText: string;
begin
  if (LV = nil) or (LV.Columns.Count = 0) then Exit;

  ColCount := LV.Columns.Count;
  SetLength(Desired, ColCount);
  SetLength(FinalW, ColCount);

  LV.Canvas.Font.Assign(LV.Font);

  TotalWidth := 0;
  for i := 0 to ColCount - 1 do
  begin
    Desired[i] := LV.Canvas.TextWidth(LV.Columns[i].Caption) + 28;
    for j := 0 to LV.Items.Count - 1 do
    begin
      if i = 0 then
        CellText := LV.Items[j].Caption
      else if i - 1 < LV.Items[j].SubItems.Count then
        CellText := LV.Items[j].SubItems[i - 1]
      else
        CellText := '';

      Desired[i] := Max(Desired[i], LV.Canvas.TextWidth(CellText) + 24);
    end;
    Desired[i] := Max(Desired[i], 42);
    Inc(TotalWidth, Desired[i]);
  end;

  // Sisakan ruang scrollbar vertikal agar tidak pernah muncul scroll horizontal
  AvailWidth := LV.ClientWidth - GetSystemMetrics(SM_CXVSCROLL) - 6;
  if AvailWidth <= 0 then Exit;

  if TotalWidth <= AvailWidth then
  begin
    for i := 0 to ColCount - 1 do
      FinalW[i] := Desired[i];
    // Lebarkan kolom terakhir untuk mengisi sisa ruang kosong
    FinalW[ColCount - 1] := FinalW[ColCount - 1] + (AvailWidth - TotalWidth);
  end
  else
  begin
    // Jika melebihi lebar layar, kecilkan secara proporsional hanya kolom yang lebar
    FlexTotal := 0;
    for i := 0 to ColCount - 1 do
    begin
      MinW := Min(Desired[i], 90);
      if Desired[i] > MinW then
        Inc(FlexTotal, Desired[i] - MinW);
      FinalW[i] := Desired[i];
    end;

    Excess := TotalWidth - AvailWidth;
    if FlexTotal > 0 then
    begin
      for i := 0 to ColCount - 1 do
      begin
        MinW := Min(Desired[i], 90);
        if Desired[i] > MinW then
        begin
          NewW := Desired[i] - Round(Excess * ((Desired[i] - MinW) / FlexTotal));
          FinalW[i] := Max(NewW, MinW);
        end;
      end;
    end;

    // Pastikan total tidak melebihi AvailWidth setelah pembulatan
    TotalWidth := 0;
    for i := 0 to ColCount - 1 do
      Inc(TotalWidth, FinalW[i]);
    if TotalWidth > AvailWidth then
      FinalW[ColCount - 1] := Max(42, FinalW[ColCount - 1] - (TotalWidth - AvailWidth));
  end;

  LV.Columns.BeginUpdate;
  try
    for i := 0 to ColCount - 1 do
      LV.Columns[i].Width := FinalW[i];
  finally
    LV.Columns.EndUpdate;
  end;
end;

end.

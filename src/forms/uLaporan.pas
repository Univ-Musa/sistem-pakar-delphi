unit uLaporan;

interface

uses
  Winapi.Windows, Winapi.Messages, Winapi.ShellAPI, System.SysUtils,
  System.Variants, System.Classes, System.UITypes, Vcl.Graphics, Vcl.Controls,
  Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TfrmLaporan = class(TForm)
    pnlTop: TPanel;
    pnlFilter: TPanel;
    lblJenis: TLabel;
    cmbJenis: TComboBox;
    lblTotal: TLabel;
    pnlContent: TPanel;
    lvData: TListView;
    gbAksi: TGroupBox;
    BtnCetak: TButton;
    BtnRefresh: TButton;
    BtnTutup: TButton;
    procedure FormShow(Sender: TObject);
    procedure cmbJenisChange(Sender: TObject);
    procedure BtnCetakClick(Sender: TObject);
    procedure BtnTutupClick(Sender: TObject);
  private
    procedure MuatLaporan;
    procedure BukaPreviewHTML(const JudulLaporan: string);
  public
    InitialIndex: Integer;
  end;

var
  frmLaporan: TfrmLaporan;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmLaporan.FormShow(Sender: TObject);
begin
  Caption := judul + ' - Laporan';
  if (InitialIndex >= 0) and (InitialIndex < cmbJenis.Items.Count) then
    cmbJenis.ItemIndex := InitialIndex
  else
    cmbJenis.ItemIndex := 0;
  MuatLaporan;
end;

procedure TfrmLaporan.cmbJenisChange(Sender: TObject);
begin
  MuatLaporan;
end;

procedure TfrmLaporan.MuatLaporan;
var
  SQLText: string;
  Col: TListColumn;
  Item: TListItem;
  i: Integer;
begin
  lvData.Items.Clear;
  lvData.Columns.Clear;

  case cmbJenis.ItemIndex of
    0: // Riwayat Hasil Diagnosa
      begin
        SQLText :=
          'SELECT h.id AS "ID", h.tgl_konsultasi AS "Tanggal", ' +
          'h.nm_pasien AS "Pasien", p.nm_penyakit AS "Hasil Diagnosa", ' +
          'p.pengobatan AS "Saran Pengobatan" ' +
          'FROM hasil_konsultasi h ' +
          'LEFT JOIN penyakit p ON p.penyakitId = h.penyakitId ' +
          'ORDER BY h.id DESC';
      end;
    1: // Seluruh Data Penyakit
      begin
        SQLText :=
          'SELECT penyakitId AS "ID", nm_penyakit AS "Nama Penyakit", ' +
          'penyebab AS "Penyebab", pengobatan AS "Pengobatan", ' +
          'pencegahan AS "Pencegahan" ' +
          'FROM penyakit ORDER BY penyakitId ASC';
      end;
    2: // Seluruh Data Gejala
      begin
        SQLText :=
          'SELECT gejalaId AS "ID", nm_gejala AS "Nama Gejala" ' +
          'FROM gejala ORDER BY gejalaId ASC';
      end;
    3: // Seluruh Data Pasien
      begin
        SQLText :=
          'SELECT kd_pasien AS "ID", nm_pasien AS "Nama Pasien", ' +
          'jk AS "JK", umur AS "Umur", alamat AS "Alamat", ' +
          'tgl_daftar AS "Tgl Daftar" ' +
          'FROM pasien ORDER BY kd_pasien ASC';
      end;
  else
    Exit;
  end;

  if not CommandSQL(DM.Q1, SQLText, True) then Exit;

  // Buat kolom otomatis dari hasil query
  for i := 0 to DM.Q1.FieldCount - 1 do
  begin
    Col := lvData.Columns.Add;
    Col.Caption := DM.Q1.Fields[i].FieldName;
    if i = 0 then
      Col.Width := 50
    else if (cmbJenis.ItemIndex = 2) and (i = 1) then
      Col.Width := 700
    else if (cmbJenis.ItemIndex = 0) and (i = 1) then
      Col.Width := 100
    else if (cmbJenis.ItemIndex = 0) and (i = 2) then
      Col.Width := 120
    else
      Col.Width := 210;
  end;

  lvData.Items.BeginUpdate;
  try
    DM.Q1.First;
    while not DM.Q1.Eof do
    begin
      Item := lvData.Items.Add;
      Item.Caption := DM.Q1.Fields[0].AsString;
      for i := 1 to DM.Q1.FieldCount - 1 do
        Item.SubItems.Add(DM.Q1.Fields[i].AsString);
      DM.Q1.Next;
    end;
  finally
    lvData.Items.EndUpdate;
  end;

  AutoFitListView(lvData);
  lblTotal.Caption := 'Total data: ' + IntToStr(DM.Q1.RecordCount);
end;

procedure TfrmLaporan.BukaPreviewHTML(const JudulLaporan: string);
var
  SL: TStringList;
  FilePath: string;
  i, j: Integer;
begin
  SL := TStringList.Create;
  try
    SL.Add('<!DOCTYPE html><html lang="id"><head><meta charset="utf-8">');
    SL.Add('<title>' + EscapeHTML(JudulLaporan) + '</title>');
    SL.Add('<style>');
    SL.Add('body{font-family:Segoe UI,Arial,sans-serif;margin:28px;color:#222;}');
    SL.Add('h1{margin:0 0 4px;font-size:20px;color:#0052A7;}');
    SL.Add('.meta{margin:0 0 18px;font-size:12px;color:#666;}');
    SL.Add('table{width:100%;border-collapse:collapse;font-size:13px;}');
    SL.Add('th,td{border:1px solid #ccc;padding:8px 10px;text-align:left;vertical-align:top;}');
    SL.Add('th{background:#0052A7;color:#fff;}');
    SL.Add('tr:nth-child(even){background:#f5f7fa;}');
    SL.Add('.actions{margin-top:18px;}');
    SL.Add('@media print{.actions{display:none;}}');
    SL.Add('</style></head><body>');
    SL.Add('<h1>SISTEM PAKAR DIAGNOSA PENYAKIT — ' + EscapeHTML(UpperCase(JudulLaporan)) + '</h1>');
    SL.Add('<p class="meta">Dicetak pada: ' + FormatDateTime('dd mmmm yyyy hh:nn', Now) +
      ' | Total data: ' + IntToStr(lvData.Items.Count) + '</p>');
    SL.Add('<table><thead><tr>');
    for i := 0 to lvData.Columns.Count - 1 do
      SL.Add('<th>' + EscapeHTML(lvData.Columns[i].Caption) + '</th>');
    SL.Add('</tr></thead><tbody>');

    for i := 0 to lvData.Items.Count - 1 do
    begin
      SL.Add('<tr>');
      SL.Add('<td>' + EscapeHTML(lvData.Items[i].Caption) + '</td>');
      for j := 0 to lvData.Items[i].SubItems.Count - 1 do
        SL.Add('<td>' + EscapeHTML(lvData.Items[i].SubItems[j]) + '</td>');
      SL.Add('</tr>');
    end;

    SL.Add('</tbody></table>');
    SL.Add('<div class="actions"><button onclick="window.print()">Cetak / Simpan PDF</button></div>');
    SL.Add('</body></html>');

    FilePath := IncludeTrailingPathDelimiter(GetEnvironmentVariable('TEMP')) +
      'prpakar_laporan.html';
    SL.SaveToFile(FilePath, TEncoding.UTF8);

    ShellExecute(0, 'open', PChar(FilePath), nil, nil, SW_SHOWNORMAL);
  finally
    SL.Free;
  end;
end;

procedure TfrmLaporan.BtnCetakClick(Sender: TObject);
begin
  if lvData.Items.Count = 0 then
  begin
    MessageDlg('Belum ada data untuk dicetak.', mtInformation, [mbOK], 0);
    Exit;
  end;
  BukaPreviewHTML(cmbJenis.Text);
end;

procedure TfrmLaporan.BtnTutupClick(Sender: TObject);
begin
  Close;
end;

end.

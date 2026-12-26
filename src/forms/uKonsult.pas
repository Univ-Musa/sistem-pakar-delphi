unit uKonsult;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TfrmKonsult = class(TForm)
    pnlTop: TPanel;
    pnlInfo: TPanel;
    Label1: TLabel;
    pnlHasil: TPanel;
    Label3: TLabel;
    labelPenyakit: TLabel;
    pnlCenter: TPanel;
    pnlLeft: TPanel;
    lblGejalaHeader: TLabel;
    edCari: TEdit;
    ListData: TListView;
    pnlRight: TPanel;
    lblKandidatHeader: TLabel;
    ListView1: TListView;
    gbAksi: TGroupBox;
    BtnOperasi: TButton;
    BtnDetail: TButton;
    BtnTutup: TButton;
    procedure FormShow(Sender: TObject);
    procedure edCariChange(Sender: TObject);
    procedure ListDataDblClick(Sender: TObject);
    procedure BtnOperasiClick(Sender: TObject);
    procedure BtnDetailClick(Sender: TObject);
    procedure BtnTutupClick(Sender: TObject);
  private
    gejalaID: string;
    penyakitID: string;
    _SQL: string;
    procedure ViewGejala;
  public
    NamaPasien: string;
  end;

var
  frmKonsult: TfrmKonsult;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmKonsult.ViewGejala;
var
  FilterText: string;
begin
  FilterText := Trim(edCari.Text);

  if CekData(DM.Q1, 'taturan') then
  begin
    _SQL := 'SELECT gejalaId, nm_gejala FROM gejala ';
    if FilterText <> '' then
      _SQL := _SQL + 'WHERE nm_gejala LIKE ' + QuotedStr('%' + FilterText + '%') + ' ';
    _SQL := _SQL + 'ORDER BY nm_gejala ASC';
  end
  else
  begin
    _SQL := 'SELECT DISTINCT gp.gejalaId, g.nm_gejala ' +
            'FROM gejala AS g, tpenyakit AS t, aturan AS gp ' +
            'WHERE g.gejalaId = gp.gejalaId ' +
            'AND gp.penyakitId = t.penyakitId ' +
            'AND gp.gejalaId NOT IN (SELECT gejalaId FROM taturan) ';
    if FilterText <> '' then
      _SQL := _SQL + 'AND g.nm_gejala LIKE ' + QuotedStr('%' + FilterText + '%') + ' ';
    _SQL := _SQL + 'ORDER BY g.nm_gejala ASC';
  end;

  CommandSQL(DM.Q2, _SQL, True);
  ListData.Items.Clear;
  ListData.Items.BeginUpdate;
  try
    with DM.Q2 do
    begin
      First;
      while not Eof do
      begin
        with ListData.Items.Add do
        begin
          Caption := Fields[0].AsString;
          SubItems.Add(Fields[1].AsString);
        end;
        Next;
      end;
    end;
  finally
    ListData.Items.EndUpdate;
  end;
  AutoFitListView(ListData);

  CommandSQL(DM.Q3,
    'SELECT DISTINCT t.penyakitId, p.nm_penyakit ' +
    'FROM penyakit AS p, tpenyakit AS t ' +
    'WHERE p.penyakitId = t.penyakitId ' +
    'ORDER BY p.nm_penyakit ASC', True);
  ListView1.Items.Clear;
  ListView1.Items.BeginUpdate;
  try
    with DM.Q3 do
    begin
      First;
      while not Eof do
      begin
        with ListView1.Items.Add do
        begin
          Caption := Fields[0].AsString;
          SubItems.Add(Fields[1].AsString);
        end;
        Next;
      end;
    end;
  finally
    ListView1.Items.EndUpdate;
  end;
  AutoFitListView(ListView1);

  if (not CekData(DM.Q1, 'taturan')) and (DM.Q3.RecordCount = 1) then
  begin
    DM.Q3.First;
    penyakitID := DM.Q3.FieldByName('penyakitId').AsString;
    Label3.Caption := 'Hasil Diagnosa Teridentifikasi:';
    labelPenyakit.Caption := DM.Q3.FieldByName('nm_penyakit').AsString;
    labelPenyakit.Visible := True;
    BtnDetail.Enabled := True;
    BtnOperasi.Enabled := True;
  end
  else if (not CekData(DM.Q1, 'taturan')) and (DM.Q2.RecordCount = 0) and (DM.Q3.RecordCount > 0) then
  begin
    DM.Q3.First;
    penyakitID := DM.Q3.FieldByName('penyakitId').AsString;
    Label3.Caption := 'Kemungkinan Terdekat (sisa ' + IntToStr(DM.Q3.RecordCount) + ' penyakit):';
    labelPenyakit.Caption := DM.Q3.FieldByName('nm_penyakit').AsString;
    labelPenyakit.Visible := True;
    BtnDetail.Enabled := True;
    BtnOperasi.Enabled := True;
  end
  else if not CekData(DM.Q1, 'taturan') then
  begin
    Label3.Caption := 'Kemungkinan Penyakit Tersisa: ' + IntToStr(DM.Q3.RecordCount) + ' penyakit';
    labelPenyakit.Caption := 'Pilih gejala lagi untuk mempersempit...';
    labelPenyakit.Visible := True;
    BtnDetail.Enabled := False;
    BtnOperasi.Enabled := True;
  end;
end;

procedure TfrmKonsult.FormShow(Sender: TObject);
begin
  Caption := judul + ' - Diagnosa Penyakit';
  KosongTabel(DM.Q1, 'tpenyakit');
  KosongTabel(DM.Q1, 'taturan');
  penyakitID := '';
  gejalaID := '';
  edCari.Clear;
  Label3.Caption := 'Hasil Diagnosa:';
  labelPenyakit.Caption := 'Silakan double-click gejala di sebelah kiri';
  BtnOperasi.Enabled := False;
  BtnDetail.Enabled := False;
  ViewGejala;
end;

procedure TfrmKonsult.ListDataDblClick(Sender: TObject);
var
  SL: string;
  DaftarPenyakit: TStringList;
  i: Integer;
begin
  if ListData.ItemIndex < 0 then Exit;

  gejalaID := ListData.Selected.Caption;

  if CekData(DM.Q1, 'taturan') then
    SL := 'SELECT DISTINCT penyakitId FROM aturan WHERE gejalaId=' + QuotedStr(gejalaID)
  else
    SL := 'SELECT DISTINCT gp.penyakitId FROM aturan AS gp, tpenyakit AS t ' +
          'WHERE gp.penyakitId = t.penyakitId AND gp.gejalaId=' + QuotedStr(gejalaID);

  DaftarPenyakit := TStringList.Create;
  try
    if CommandSQL(DM.Q2, SL, True) then
    begin
      DM.Q2.First;
      while not DM.Q2.Eof do
      begin
        DaftarPenyakit.Add(DM.Q2.FieldByName('penyakitId').AsString);
        DM.Q2.Next;
      end;
    end;

    if DaftarPenyakit.Count = 0 then
    begin
      MessageDlg('Tidak ada penyakit yang cocok dengan kombinasi gejala tersebut.',
        mtInformation, [mbOK], 0);
      Exit;
    end;

    KosongTabel(DM.Q1, 'tpenyakit');
    for i := 0 to DaftarPenyakit.Count - 1 do
      CommandSQL(DM.Q1, 'INSERT INTO tpenyakit (penyakitId) VALUES (' +
        QuotedStr(DaftarPenyakit[i]) + ')', False);

    CommandSQL(DM.Q1, 'INSERT INTO taturan (gejalaId) VALUES (' +
      QuotedStr(gejalaID) + ')', False);
  finally
    DaftarPenyakit.Free;
  end;

  edCari.Clear;
  ViewGejala;
end;

procedure TfrmKonsult.edCariChange(Sender: TObject);
begin
  ViewGejala;
end;

procedure TfrmKonsult.BtnOperasiClick(Sender: TObject);
begin
  FormShow(Self);
end;

procedure TfrmKonsult.BtnDetailClick(Sender: TObject);
var
  PasienStr: string;
begin
  if penyakitID = '' then Exit;

  PasienStr := Trim(NamaPasien);
  if PasienStr = '' then
    PasienStr := 'Pasien';

  CommandSQL(DM.Q1,
    'INSERT INTO hasil_konsultasi (penyakitId, nm_pasien, tgl_konsultasi) VALUES (' +
    QuotedStr(penyakitID) + ', ' + QuotedStr(PasienStr) + ', CURDATE())', False);

  if CommandSQL(DM.Q2, 'SELECT * FROM penyakit WHERE penyakitId=' + QuotedStr(penyakitID), True) and
     (not DM.Q2.IsEmpty) then
  begin
    MessageDlg(
      'Penyakit   : ' + DM.Q2.FieldByName('nm_penyakit').AsString + sLineBreak + sLineBreak +
      'Penyebab   : ' + DM.Q2.FieldByName('penyebab').AsString + sLineBreak + sLineBreak +
      'Diagnosa   : ' + DM.Q2.FieldByName('diagnosa').AsString + sLineBreak + sLineBreak +
      'Pengobatan : ' + DM.Q2.FieldByName('pengobatan').AsString + sLineBreak + sLineBreak +
      'Pencegahan : ' + DM.Q2.FieldByName('pencegahan').AsString + sLineBreak + sLineBreak +
      '[Tersimpan atas nama: ' + PasienStr + ']',
      mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmKonsult.BtnTutupClick(Sender: TObject);
begin
  Close;
end;

end.

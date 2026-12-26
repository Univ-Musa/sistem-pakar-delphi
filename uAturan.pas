unit uAturan;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.CheckLst;

type
  TfrmAturan = class(TForm)
    pnlTop: TPanel;
    pnlForm: TPanel;
    lblPenyakit: TLabel;
    cmbPenyakit: TComboBox;
    pnlGejala: TPanel;
    lblGejala: TLabel;
    ListGejala: TCheckListBox;
    gbAksi: TGroupBox;
    BtnOperasi: TButton;
    BtnTutup: TButton;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cmbPenyakitChange(Sender: TObject);
    procedure BtnOperasiClick(Sender: TObject);
    procedure BtnTutupClick(Sender: TObject);
  private
    slGejala: TStringList;
    penyakitID: string;
    procedure Tampil;
  public
    { Public declarations }
  end;

var
  frmAturan: TfrmAturan;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmAturan.Tampil;
begin
  if slGejala = nil then
    slGejala := TStringList.Create;
  slGejala.Clear;
  ListGejala.Items.Clear;

  CommandSQL(DM.Q1, 'SELECT * FROM gejala ORDER BY nm_gejala ASC', True);
  with DM.Q1 do
  begin
    First;
    while not Eof do
    begin
      ListGejala.Items.Add(Fields[1].AsString);
      slGejala.Add(Fields[0].AsString);
      Next;
    end;
  end;
end;

procedure TfrmAturan.FormShow(Sender: TObject);
begin
  Caption := judul + ' - Data Basis Aturan';
  Tampil;
  TampilKeCombo(cmbPenyakit, DM.Q1, 'SELECT * FROM penyakit ORDER BY nm_penyakit ASC');
  cmbPenyakit.ItemIndex := -1;
  penyakitID := '';
end;

procedure TfrmAturan.FormDestroy(Sender: TObject);
begin
  slGejala.Free;
end;

procedure TfrmAturan.cmbPenyakitChange(Sender: TObject);
var
  i: Integer;
begin
  if cmbPenyakit.ItemIndex = -1 then
  begin
    Tampil;
    Exit;
  end;

  penyakitID := FetchCodeCombo(cmbPenyakit.Text);
  Tampil;
  CommandSQL(DM.Q2, 'SELECT gejalaId FROM aturan WHERE penyakitId=' + QuotedStr(penyakitID), True);
  DM.Q2.First;
  while not DM.Q2.Eof do
  begin
    for i := 0 to ListGejala.Items.Count - 1 do
    begin
      if DM.Q2.Fields[0].AsString = slGejala[i] then
        ListGejala.Checked[i] := True;
    end;
    DM.Q2.Next;
  end;
end;

procedure TfrmAturan.BtnOperasiClick(Sender: TObject);
var
  i: Integer;
  AdaCentang: Boolean;
begin
  if cmbPenyakit.ItemIndex = -1 then
  begin
    MessageDlg('Penyakit harus dipilih!', mtWarning, [mbOK], 0);
    cmbPenyakit.SetFocus;
    Exit;
  end;

  AdaCentang := False;
  for i := 0 to ListGejala.Items.Count - 1 do
    if ListGejala.Checked[i] then
    begin
      AdaCentang := True;
      Break;
    end;

  if not AdaCentang then
  begin
    MessageDlg('Minimal 1 gejala harus dicentang!', mtWarning, [mbOK], 0);
    Exit;
  end;

  CommandSQL(DM.Q1, 'DELETE FROM aturan WHERE penyakitId=' + QuotedStr(penyakitID), False);
  for i := 0 to ListGejala.Items.Count - 1 do
  begin
    if ListGejala.Checked[i] then
      CommandSQL(DM.Q2, 'INSERT INTO aturan (penyakitId, gejalaId) VALUES (' +
        QuotedStr(penyakitID) + ', ' + QuotedStr(slGejala[i]) + ')', False);
  end;

  Berhasil('Penyimpanan basis aturan sukses');
  FormShow(Self);
end;

procedure TfrmAturan.BtnTutupClick(Sender: TObject);
begin
  Close;
end;

end.

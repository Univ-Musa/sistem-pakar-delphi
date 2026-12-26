unit uPenyakit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls;

type
  TfrmPenyakit = class(TForm)
    pnlTop: TPanel;
    pnlForm: TPanel;
    lblPenyakit: TLabel;
    lblPenyebab: TLabel;
    lblDiagnosa: TLabel;
    lblPengobatan: TLabel;
    lblPencegahan: TLabel;
    edPenyakit: TEdit;
    edPenyebab: TMemo;
    edDiagnosa: TMemo;
    edPengobatan: TMemo;
    edPencegahan: TMemo;
    ListData: TListView;
    gbAksi: TGroupBox;
    BtnOperasi: TButton;
    BtnBatal: TButton;
    BtnHapus: TButton;
    BtnTutup: TButton;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BtnOperasiClick(Sender: TObject);
    procedure ListDataDblClick(Sender: TObject);
    procedure edPenyakitChange(Sender: TObject);
    procedure BtnBatalClick(Sender: TObject);
    procedure BtnHapusClick(Sender: TObject);
    procedure BtnTutupClick(Sender: TObject);
  private
    stsEdit: Boolean;
    id: string;
    _SQL: string;
    procedure Tampil;
    function cekKosong: Boolean;
  public
    { Public declarations }
  end;

var
  frmPenyakit: TfrmPenyakit;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmPenyakit.Tampil;
begin
  CommandSQL(DM.Q2, 'SELECT * FROM penyakit ORDER BY penyakitId DESC', True);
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
          SubItems.Add(Fields[2].AsString);
        end;
        Next;
      end;
    end;
  finally
    ListData.Items.EndUpdate;
  end;
  AutoFitListView(ListData);
end;

procedure TfrmPenyakit.FormShow(Sender: TObject);
var
  i: Integer;
begin
  Caption := judul + ' - Data Penyakit';
  edPenyakit.Clear;
  for i := 0 to ComponentCount - 1 do
  begin
    if Components[i] is TMemo then
      TMemo(Components[i]).Clear;
  end;
  edPenyakit.SetFocus;
  BtnHapus.Enabled := False;
  BtnBatal.Enabled := False;
  stsEdit := False;
  id := '';
  BtnOperasi.Caption := '&Simpan';
  Tampil;
end;

procedure TfrmPenyakit.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    Perform(WM_NEXTDLGCTL, 0, 0);
end;

function TfrmPenyakit.cekKosong: Boolean;
begin
  Result := True;
  if CekNullEdit(edPenyakit, 'nama penyakit') then Exit;
  if CekNullMemo(edPenyebab, 'penyebab') then Exit;
  if CekNullMemo(edDiagnosa, 'diagnosa') then Exit;
  if CekNullMemo(edPengobatan, 'pengobatan') then Exit;
  if CekNullMemo(edPencegahan, 'pencegahan') then Exit;
  Result := False;
end;

procedure TfrmPenyakit.BtnOperasiClick(Sender: TObject);
begin
  if cekKosong then Exit;

  if Tanya('menyimpan') then
  begin
    if stsEdit then
      _SQL := 'UPDATE penyakit SET ' +
              'nm_penyakit=' + QuotedStr(edPenyakit.Text) + ', ' +
              'penyebab=' + QuotedStr(edPenyebab.Text) + ', ' +
              'diagnosa=' + QuotedStr(edDiagnosa.Text) + ', ' +
              'pengobatan=' + QuotedStr(edPengobatan.Text) + ', ' +
              'pencegahan=' + QuotedStr(edPencegahan.Text) + ' ' +
              'WHERE penyakitId=' + QuotedStr(id)
    else
      _SQL := 'INSERT INTO penyakit ' +
              '(nm_penyakit, penyebab, diagnosa, pengobatan, pencegahan) VALUES (' +
              QuotedStr(edPenyakit.Text) + ', ' +
              QuotedStr(edPenyebab.Text) + ', ' +
              QuotedStr(edDiagnosa.Text) + ', ' +
              QuotedStr(edPengobatan.Text) + ', ' +
              QuotedStr(edPencegahan.Text) + ')';

    if CommandSQL(DM.Q1, _SQL, False) then
    begin
      FormShow(Self);
      Berhasil('Penyimpanan sukses');
    end;
  end;
end;

procedure TfrmPenyakit.ListDataDblClick(Sender: TObject);
begin
  if ListData.ItemIndex < 0 then Exit;

  id := ListData.Selected.Caption;
  CommandSQL(DM.Q3, 'SELECT * FROM penyakit WHERE penyakitId=' + QuotedStr(id), True);
  with DM.Q3 do
  begin
    if not IsEmpty then
    begin
      edPenyakit.Text := Fields[1].AsString;
      edPenyebab.Text := Fields[2].AsString;
      edDiagnosa.Text := Fields[3].AsString;
      edPengobatan.Text := Fields[4].AsString;
      edPencegahan.Text := Fields[5].AsString;
    end;
  end;

  stsEdit := True;
  BtnOperasi.Caption := '&Ubah';
  BtnHapus.Enabled := True;
end;

procedure TfrmPenyakit.edPenyakitChange(Sender: TObject);
begin
  BtnBatal.Enabled := Trim(edPenyakit.Text) <> '';
end;

procedure TfrmPenyakit.BtnBatalClick(Sender: TObject);
begin
  FormShow(Self);
end;

procedure TfrmPenyakit.BtnHapusClick(Sender: TObject);
begin
  if Tanya('menghapus penyakit ' + edPenyakit.Text) then
  begin
    if CommandSQL(DM.Q1, 'DELETE FROM penyakit WHERE penyakitId=' + QuotedStr(id), False) then
    begin
      Berhasil('Penghapusan sukses');
      FormShow(Self);
    end;
  end;
end;

procedure TfrmPenyakit.BtnTutupClick(Sender: TObject);
begin
  Close;
end;

end.

unit uGejala;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls;

type
  TfrmGejala = class(TForm)
    pnlTop: TPanel;
    pnlForm: TPanel;
    lblGejala: TLabel;
    edGejala: TEdit;
    ListData: TListView;
    gbAksi: TGroupBox;
    BtnOperasi: TButton;
    BtnBatal: TButton;
    BtnHapus: TButton;
    BtnTutup: TButton;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edGejalaChange(Sender: TObject);
    procedure ListDataDblClick(Sender: TObject);
    procedure BtnOperasiClick(Sender: TObject);
    procedure BtnBatalClick(Sender: TObject);
    procedure BtnHapusClick(Sender: TObject);
    procedure BtnTutupClick(Sender: TObject);
  private
    stsEdit: Boolean;
    id: string;
    _SQL: string;
    procedure Tampil;
  public
    { Public declarations }
  end;

var
  frmGejala: TfrmGejala;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmGejala.Tampil;
begin
  CommandSQL(DM.Q2, 'SELECT * FROM gejala ORDER BY gejalaId DESC', True);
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
end;

procedure TfrmGejala.FormShow(Sender: TObject);
begin
  Caption := judul + ' - Data Gejala';
  edGejala.Clear;
  edGejala.SetFocus;
  BtnHapus.Enabled := False;
  BtnBatal.Enabled := False;
  stsEdit := False;
  id := '';
  BtnOperasi.Caption := '&Simpan';
  Tampil;
end;

procedure TfrmGejala.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TfrmGejala.edGejalaChange(Sender: TObject);
begin
  BtnBatal.Enabled := Trim(edGejala.Text) <> '';
end;

procedure TfrmGejala.ListDataDblClick(Sender: TObject);
begin
  if ListData.ItemIndex < 0 then Exit;

  id := ListData.Selected.Caption;
  edGejala.Text := ListData.Selected.SubItems[0];
  stsEdit := True;
  BtnOperasi.Caption := '&Ubah';
  BtnHapus.Enabled := True;
end;

procedure TfrmGejala.BtnOperasiClick(Sender: TObject);
begin
  if CekNullEdit(edGejala, 'nama gejala') then Exit;

  if Tanya('menyimpan') then
  begin
    if stsEdit then
      _SQL := 'UPDATE gejala SET nm_gejala=' + QuotedStr(edGejala.Text) +
              ' WHERE gejalaId=' + QuotedStr(id)
    else
      _SQL := 'INSERT INTO gejala (nm_gejala) VALUES (' +
              QuotedStr(edGejala.Text) + ')';

    if CommandSQL(DM.Q1, _SQL, False) then
    begin
      FormShow(Self);
      Berhasil('Penyimpanan sukses');
    end;
  end;
end;

procedure TfrmGejala.BtnBatalClick(Sender: TObject);
begin
  FormShow(Self);
end;

procedure TfrmGejala.BtnHapusClick(Sender: TObject);
begin
  if Tanya('menghapus gejala ' + edGejala.Text) then
  begin
    if CommandSQL(DM.Q1, 'DELETE FROM gejala WHERE gejalaId=' + QuotedStr(id), False) then
    begin
      Berhasil('Penghapusan sukses');
      FormShow(Self);
    end;
  end;
end;

procedure TfrmGejala.BtnTutupClick(Sender: TObject);
begin
  Close;
end;

end.

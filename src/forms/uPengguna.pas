unit uPengguna;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TfrmPengguna = class(TForm)
    pnlTop: TPanel;
    pnlForm: TPanel;
    lblUser: TLabel;
    lblPass: TLabel;
    lblHint: TLabel;
    edUser: TEdit;
    edPassword: TEdit;
    pnlList: TPanel;
    lvPengguna: TListView;
    gbAksi: TGroupBox;
    BtnSimpan: TButton;
    BtnHapus: TButton;
    BtnBatal: TButton;
    BtnTutup: TButton;
    procedure FormShow(Sender: TObject);
    procedure lvPenggunaDblClick(Sender: TObject);
    procedure BtnSimpanClick(Sender: TObject);
    procedure BtnHapusClick(Sender: TObject);
    procedure BtnBatalClick(Sender: TObject);
    procedure BtnTutupClick(Sender: TObject);
  private
    EditID: string;
    procedure ResetForm;
    procedure TampilData;
  public
    { Public declarations }
  end;

var
  frmPengguna: TfrmPengguna;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmPengguna.ResetForm;
begin
  EditID := '';
  edUser.Clear;
  edPassword.Clear;
  lblHint.Visible := False;
  BtnSimpan.Caption := '&Simpan';
  BtnHapus.Enabled := False;
  edUser.SetFocus;
end;

procedure TfrmPengguna.TampilData;
var
  Item: TListItem;
begin
  lvPengguna.Items.Clear;
  if not CommandSQL(DM.Q1,
    'SELECT userId, userName FROM pengguna ORDER BY userId ASC', True) then Exit;

  lvPengguna.Items.BeginUpdate;
  try
    DM.Q1.First;
    while not DM.Q1.Eof do
    begin
      Item := lvPengguna.Items.Add;
      Item.Caption := DM.Q1.FieldByName('userId').AsString;
      Item.SubItems.Add(DM.Q1.FieldByName('userName').AsString);
      Item.SubItems.Add('Terenkripsi (SHA-256)');
      DM.Q1.Next;
    end;
  finally
    lvPengguna.Items.EndUpdate;
  end;
  AutoFitListView(lvPengguna);
end;

procedure TfrmPengguna.FormShow(Sender: TObject);
begin
  Caption := judul + ' - Data Pengguna';
  TampilData;
  ResetForm;
end;

procedure TfrmPengguna.lvPenggunaDblClick(Sender: TObject);
begin
  if lvPengguna.Selected = nil then Exit;
  EditID := lvPengguna.Selected.Caption;
  edUser.Text := lvPengguna.Selected.SubItems[0];
  edPassword.Clear;
  lblHint.Visible := True;
  BtnSimpan.Caption := '&Ubah';
  BtnHapus.Enabled := True;
  edUser.SetFocus;
end;

procedure TfrmPengguna.BtnSimpanClick(Sender: TObject);
var
  SQLText: string;
begin
  if CekNullEdit(edUser, 'User Name') then Exit;

  if EditID = '' then
  begin
    if CekNullEdit(edPassword, 'Password') then Exit;
    SQLText := 'INSERT INTO pengguna (userName, userPassword) VALUES (' +
      QuotedStr(Trim(edUser.Text)) + ', ' +
      QuotedStr(Enkripsi(edPassword.Text)) + ')';
    if CommandSQL(DM.Q1, SQLText, False) then
    begin
      Berhasil('Data pengguna berhasil disimpan.');
      TampilData;
      ResetForm;
    end;
  end
  else
  begin
    if edPassword.Text = '' then
      SQLText := 'UPDATE pengguna SET userName=' + QuotedStr(Trim(edUser.Text)) +
        ' WHERE userId=' + QuotedStr(EditID)
    else
      SQLText := 'UPDATE pengguna SET userName=' + QuotedStr(Trim(edUser.Text)) +
        ', userPassword=' + QuotedStr(Enkripsi(edPassword.Text)) +
        ' WHERE userId=' + QuotedStr(EditID);

    if CommandSQL(DM.Q1, SQLText, False) then
    begin
      Berhasil('Data pengguna berhasil diubah.');
      TampilData;
      ResetForm;
    end;
  end;
end;

procedure TfrmPengguna.BtnHapusClick(Sender: TObject);
begin
  if EditID = '' then Exit;
  if lvPengguna.Items.Count <= 1 then
  begin
    MessageDlg('Minimal harus tersisa 1 akun administrator.', mtWarning, [mbOK], 0);
    Exit;
  end;

  if Tanya('menghapus pengguna "' + edUser.Text + '"') then
  begin
    if CommandSQL(DM.Q1, 'DELETE FROM pengguna WHERE userId=' + QuotedStr(EditID), False) then
    begin
      Berhasil('Data pengguna berhasil dihapus.');
      TampilData;
      ResetForm;
    end;
  end;
end;

procedure TfrmPengguna.BtnBatalClick(Sender: TObject);
begin
  ResetForm;
end;

procedure TfrmPengguna.BtnTutupClick(Sender: TObject);
begin
  Close;
end;

end.

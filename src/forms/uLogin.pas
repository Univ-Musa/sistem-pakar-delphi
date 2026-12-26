unit uLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls;

type
  TfrmLogin = class(TForm)
    pnlTop: TPanel;
    pnlBody: TPanel;
    lblUser: TLabel;
    lblPass: TLabel;
    edUser: TEdit;
    edPassword: TEdit;
    gbAksi: TGroupBox;
    BtnLogin: TButton;
    BtnBatal: TButton;
    procedure FormShow(Sender: TObject);
    procedure edUserKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edPasswordKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BtnLoginClick(Sender: TObject);
    procedure BtnBatalClick(Sender: TObject);
  private
    { Private declarations }
  public
    LoggedInUser: string;
  end;

var
  frmLogin: TfrmLogin;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmLogin.FormShow(Sender: TObject);
begin
  Caption := judul + ' - Login';
  edUser.Clear;
  edPassword.Clear;
  LoggedInUser := '';
  edUser.SetFocus;
end;

procedure TfrmLogin.edUserKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    edPassword.SetFocus;
  end;
end;

procedure TfrmLogin.edPasswordKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    BtnLoginClick(Sender);
  end;
end;

procedure TfrmLogin.BtnLoginClick(Sender: TObject);
var
  SQLText: string;
begin
  if CekNullEdit(edUser, 'User Name') then Exit;
  if CekNullEdit(edPassword, 'Password') then Exit;

  SQLText := 'SELECT userId, userName FROM pengguna WHERE userName=' +
    QuotedStr(Trim(edUser.Text)) + ' AND userPassword=' +
    QuotedStr(Enkripsi(edPassword.Text));

  if CommandSQL(DM.Q1, SQLText, True) and (not DM.Q1.IsEmpty) then
  begin
    LoggedInUser := DM.Q1.FieldByName('userName').AsString;
    ModalResult := mrOk;
  end
  else
  begin
    MessageDlg('User Name atau Password salah!', mtError, [mbOK], 0);
    edPassword.Clear;
    edPassword.SetFocus;
  end;
end;

procedure TfrmLogin.BtnBatalClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.

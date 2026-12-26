unit UMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls;

type
  TfrmMain = class(TForm)
    MainMenu1: TMainMenu;
    menu1: TMenuItem;
    Loginf11: TMenuItem;
    LogoutF21: TMenuItem;
    Pengguna1: TMenuItem;
    N1: TMenuItem;
    Keluar1: TMenuItem;
    BasisPengetahuan1: TMenuItem;
    Data1: TMenuItem;
    Penyakit1: TMenuItem;
    Gejela1: TMenuItem;
    BasisAturan1: TMenuItem;
    Diagnosa1: TMenuItem;
    Registrasi1: TMenuItem;
    DiagnosaPenyakit1: TMenuItem;
    Data2: TMenuItem;
    Pasien1: TMenuItem;
    Laporan1: TMenuItem;
    Pasien2: TMenuItem;
    HasilDiagnosa1: TMenuItem;
    About1: TMenuItem;
    pnlHeader: TPanel;
    lblTitle: TLabel;
    lblSubtitle: TLabel;
    pnlContent: TPanel;
    lblWelcome: TLabel;
    lblDesc: TLabel;
    StatusBar1: TStatusBar;
    procedure FormShow(Sender: TObject);
    procedure Loginf11Click(Sender: TObject);
    procedure LogoutF21Click(Sender: TObject);
    procedure Penyakit1Click(Sender: TObject);
    procedure Gejela1Click(Sender: TObject);
    procedure Keluar1Click(Sender: TObject);
    procedure BasisAturan1Click(Sender: TObject);
    procedure DiagnosaPenyakit1Click(Sender: TObject);
    procedure HasilDiagnosa1Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
  private
    CurrentUser: string;
    procedure Session(Login: Boolean);
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

uses uPenyakit, uGejala, uLibrary, uAturan, uKonsult, uLaporan, uLogin;

{$R *.dfm}

procedure TfrmMain.Session(Login: Boolean);
begin
  Loginf11.Visible := not Login;
  LogoutF21.Visible := Login;
  Pengguna1.Visible := Login;
  BasisPengetahuan1.Visible := Login;
  BasisAturan1.Visible := Login;
  Laporan1.Visible := Login;
  Data2.Visible := Login;
  DiagnosaPenyakit1.Visible := True;

  if Login then
    StatusBar1.Panels[1].Text := 'Status: Login (' + CurrentUser + ')'
  else
  begin
    CurrentUser := '';
    StatusBar1.Panels[1].Text := 'Status: Mode Pasien (Belum Login)';
  end;
end;

procedure TfrmMain.FormShow(Sender: TObject);
begin
  Session(False);
end;

procedure TfrmMain.Loginf11Click(Sender: TObject);
begin
  frmLogin := TfrmLogin.Create(Application);
  try
    if frmLogin.ShowModal = mrOk then
    begin
      CurrentUser := frmLogin.LoggedInUser;
      Session(True);
      Berhasil('Selamat datang, ' + CurrentUser + '!');
    end;
  finally
    frmLogin.Free;
  end;
end;

procedure TfrmMain.LogoutF21Click(Sender: TObject);
begin
  if Tanya('logout') then
    Session(False);
end;

procedure TfrmMain.HasilDiagnosa1Click(Sender: TObject);
begin
  frmLaporan := TfrmLaporan.Create(Application);
  try
    frmLaporan.ShowModal;
  finally
    frmLaporan.Free;
  end;
end;

procedure TfrmMain.About1Click(Sender: TObject);
begin
  MessageDlg(
    'Sistem Pakar Diagnosa Penyakit (prPakar)' + sLineBreak +
    'Versi 1.0.0 — Delphi 10.3 + ZeosLib 8.0 + MySQL 8.4' + sLineBreak + sLineBreak +
    'Modul Praktikum Pemrograman Dasar (BAB I - XI)',
    mtInformation, [mbOK], 0);
end;

procedure TfrmMain.DiagnosaPenyakit1Click(Sender: TObject);
begin
  frmKonsult := TfrmKonsult.Create(Application);
  try
    frmKonsult.ShowModal;
  finally
    frmKonsult.Free;
  end;
end;

procedure TfrmMain.BasisAturan1Click(Sender: TObject);
begin
  frmAturan := TfrmAturan.Create(Application);
  try
    frmAturan.ShowModal;
  finally
    frmAturan.Free;
  end;
end;

procedure TfrmMain.Gejela1Click(Sender: TObject);
begin
  frmGejala := TfrmGejala.Create(Application);
  try
    frmGejala.ShowModal;
  finally
    frmGejala.Free;
  end;
end;

procedure TfrmMain.Keluar1Click(Sender: TObject);
begin
  if Tanya('keluar') then
    Application.Terminate;
end;

procedure TfrmMain.Penyakit1Click(Sender: TObject);
begin
    frmPenyakit := TfrmPenyakit.Create(Application);
  try
    frmPenyakit.ShowModal;
  finally
    frmPenyakit.Free;
  end;
end;

end.

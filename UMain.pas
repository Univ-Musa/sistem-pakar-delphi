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
    procedure Penyakit1Click(Sender: TObject);
    procedure Gejela1Click(Sender: TObject);
    procedure Keluar1Click(Sender: TObject);
    procedure BasisAturan1Click(Sender: TObject);
    procedure DiagnosaPenyakit1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

uses uPenyakit, uGejala, uLibrary, uAturan, uKonsult;

{$R *.dfm}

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

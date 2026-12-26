program prPakar;

uses
  Vcl.Forms,
  UMain in 'src\forms\UMain.pas' {frmMain},
  uPenyakit in 'src\forms\uPenyakit.pas' {frmPenyakit},
  uLibrary in 'src\utils\uLibrary.pas',
  uDM in 'src\data\uDM.pas' {DM: TDataModule},
  uGejala in 'src\forms\uGejala.pas' {frmGejala},
  uAturan in 'src\forms\uAturan.pas' {frmAturan},
  uKonsult in 'src\forms\uKonsult.pas' {frmKonsult},
  uLaporan in 'src\forms\uLaporan.pas' {frmLaporan},
  uLogin in 'src\forms\uLogin.pas' {frmLogin},
  uPengguna in 'src\forms\uPengguna.pas' {frmPengguna},
  uPasien in 'src\forms\uPasien.pas' {frmPasien};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMain, frmMain);
  Application.CreateForm(TfrmPenyakit, frmPenyakit);
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfrmGejala, frmGejala);
  Application.CreateForm(TfrmAturan, frmAturan);
  Application.CreateForm(TfrmKonsult, frmKonsult);
  Application.Run;
end.

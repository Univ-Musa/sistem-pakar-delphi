program prPakar;

uses
  Vcl.Forms,
  UMain in 'UMain.pas' {frmMain},
  uPenyakit in 'uPenyakit.pas' {frmPenyakit},
  uLibrary in 'uLibrary.pas',
  uDM in 'uDM.pas' {DM: TDataModule},
  uGejala in 'uGejala.pas' {frmGejala},
  uAturan in 'uAturan.pas' {frmAturan},
  uKonsult in 'uKonsult.pas' {frmKonsult};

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

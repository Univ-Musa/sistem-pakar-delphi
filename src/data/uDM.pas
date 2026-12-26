unit uDM;

interface

uses
  System.SysUtils, System.Classes, Data.DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ZAbstractConnection, ZConnection;

type
  TDM = class(TDataModule)
    Koneksi: TZConnection;
    Q1: TZQuery;
    Q2: TZQuery;
    Q3: TZQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
var
  ExeDir, DllPath: string;
begin
  ExeDir := ExtractFilePath(ParamStr(0));
  DllPath := ExeDir + 'libmariadb.dll';
  if not FileExists(DllPath) then
    DllPath := ExpandFileName(ExeDir + '..\..\lib\libmariadb.dll');

  if FileExists(DllPath) then
    Koneksi.LibraryLocation := DllPath;

  if not Koneksi.Connected then
    Koneksi.Connect;
end;

end.

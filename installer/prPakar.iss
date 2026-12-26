; Script Inno Setup untuk membuat installer Sistem Pakar (prPakar)
; Alternatif modern & gratis dari InstallShield Express (BAB XI)
; Cara pakai: Buka file ini di Inno Setup Compiler lalu klik Build -> Compile (Ctrl+F9)

#define MyAppName "Sistem Pakar Diagnosa Penyakit"
#define MyAppVersion "1.1.0"
#define MyAppPublisher "Univ-Musa"
#define MyAppExeName "prPakar.exe"

[Setup]
AppId={{9FF7D213-8E1A-4C33-BB9D-BB2DD6A23BE2}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\prPakar
DefaultGroupName={#MyAppName}
OutputDir=output
OutputBaseFilename=Setup_prPakar_v{#MyAppVersion}
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "indonesian"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Buat shortcut di Desktop"; GroupDescription: "Shortcut tambahan:"

[Files]
Source: "..\Win32\Release\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\lib\*.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\database\pakar_db.sql"; DestDir: "{app}\database"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Jalankan {#MyAppName}"; Flags: nowait postinstall skipifsilent

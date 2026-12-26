object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Sistem Pakar Diagnosa Penyakit'
  ClientHeight = 520
  ClientWidth = 920
  Color = 16119285
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 920
    Height = 76
    Align = alTop
    BevelOuter = bvNone
    Color = 10968320
    ParentBackground = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 24
      Top = 14
      Width = 333
      Height = 25
      Caption = 'SISTEM PAKAR DIAGNOSA PENYAKIT'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblSubtitle: TLabel
      Left = 24
      Top = 43
      Width = 278
      Height = 15
      Caption = 'Aplikasi Praktikum Pemrograman Dasar - Delphi 10.3'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 15919822
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlContent: TPanel
    AlignWithMargins = True
    Left = 24
    Top = 100
    Width = 872
    Height = 373
    Margins.Left = 24
    Margins.Top = 24
    Margins.Right = 24
    Margins.Bottom = 24
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblWelcome: TLabel
      Left = 32
      Top = 32
      Width = 146
      Height = 25
      Caption = 'Selamat Datang!'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 4210752
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDesc: TLabel
      Left = 32
      Top = 68
      Width = 540
      Height = 36
      AutoSize = False
      Caption = 
        'Silakan gunakan menu di bagian atas untuk mengelola data penyaki' +
        't, gejala, basis aturan, serta melakukan diagnosa dan melihat la' +
        'poran.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6908265
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 497
    Width = 920
    Height = 23
    Panels = <
      item
        Text = 'Database: pakar_db'
        Width = 200
      end
      item
        Text = 'Status: Siap'
        Width = 200
      end>
  end
  object MainMenu1: TMainMenu
    Left = 824
    Top = 16
    object menu1: TMenuItem
      Caption = '&Menu'
      object Loginf11: TMenuItem
        Caption = 'Login (F1)'
        ShortCut = 112
        OnClick = Loginf11Click
      end
      object LogoutF21: TMenuItem
        Caption = 'Logout (F2)'
        ShortCut = 113
        OnClick = LogoutF21Click
      end
      object Pengguna1: TMenuItem
        Caption = 'Pengguna'
        OnClick = Pengguna1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Keluar1: TMenuItem
        Caption = 'Keluar'
        OnClick = Keluar1Click
      end
    end
    object BasisPengetahuan1: TMenuItem
      Caption = '&Basis Pengetahuan'
      object Data1: TMenuItem
        Caption = 'Data'
        object Penyakit1: TMenuItem
          Caption = 'Penyakit'
          OnClick = Penyakit1Click
        end
        object Gejela1: TMenuItem
          Caption = 'Gejala'
          OnClick = Gejela1Click
        end
      end
      object BasisAturan1: TMenuItem
        Caption = 'Basis Aturan'
        OnClick = BasisAturan1Click
      end
    end
    object Diagnosa1: TMenuItem
      Caption = '&Diagnosa'
      object Registrasi1: TMenuItem
        Caption = 'Registrasi'
        OnClick = Registrasi1Click
      end
      object DiagnosaPenyakit1: TMenuItem
        Caption = 'Diagnosa Penyakit'
        OnClick = DiagnosaPenyakit1Click
      end
    end
    object Data2: TMenuItem
      Caption = 'D&ata'
      object Pasien1: TMenuItem
        Caption = 'Pasien'
        OnClick = Pasien1Click
      end
      object Laporan1: TMenuItem
        Caption = 'Laporan'
        object Pasien2: TMenuItem
          Caption = 'Pasien'
          OnClick = Pasien2Click
        end
        object HasilDiagnosa1: TMenuItem
          Caption = 'Hasil Diagnosa'
          OnClick = HasilDiagnosa1Click
        end
      end
    end
    object About1: TMenuItem
      Caption = 'A&bout'
      OnClick = About1Click
    end
  end
end

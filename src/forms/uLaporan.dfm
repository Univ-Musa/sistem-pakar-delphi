object frmLaporan: TfrmLaporan
  Left = 0
  Top = 0
  Caption = 'Laporan Sistem Pakar'
  ClientHeight = 520
  ClientWidth = 1040
  Color = 16119285
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1040
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'LAPORAN SISTEM PAKAR'
    Color = 10968320
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object pnlFilter: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 60
    Width = 828
    Height = 56
    Margins.Left = 16
    Margins.Top = 12
    Margins.Right = 16
    Margins.Bottom = 4
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblJenis: TLabel
      Left = 16
      Top = 20
      Width = 76
      Height = 15
      Caption = 'Jenis Laporan:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cmbJenis: TComboBox
      Left = 108
      Top = 17
      Width = 280
      Height = 23
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 0
      Text = 'Riwayat Hasil Diagnosa'
      OnChange = cmbJenisChange
      Items.Strings = (
        'Riwayat Hasil Diagnosa'
        'Seluruh Data Penyakit'
        'Seluruh Data Gejala'
        'Seluruh Data Pasien')
    end
    object lblTotal: TLabel
      Left = 412
      Top = 20
      Width = 80
      Height = 15
      Caption = 'Total data: 0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6908265
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlContent: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 124
    Width = 828
    Height = 330
    Margins.Left = 16
    Margins.Top = 4
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object lvData: TListView
      AlignWithMargins = True
      Left = 12
      Top = 12
      Width = 804
      Height = 306
      Margins.Left = 12
      Margins.Top = 12
      Margins.Right = 12
      Margins.Bottom = 12
      Align = alClient
      GridLines = True
      ReadOnly = True
      RowSelect = True
      TabOrder = 0
      ViewStyle = vsReport
    end
  end
  object gbAksi: TGroupBox
    Left = 0
    Top = 462
    Width = 1040
    Height = 58
    Align = alBottom
    TabOrder = 3
    object BtnCetak: TButton
      Left = 16
      Top = 15
      Width = 150
      Height = 32
      Caption = '&Cetak / Preview HTML'
      TabOrder = 0
      OnClick = BtnCetakClick
    end
    object BtnRefresh: TButton
      Left = 176
      Top = 15
      Width = 100
      Height = 32
      Caption = '&Refresh'
      TabOrder = 1
      OnClick = cmbJenisChange
    end
    object BtnTutup: TButton
      Left = 914
      Top = 15
      Width = 110
      Height = 32
      Anchors = [akTop, akRight]
      Caption = '&Tutup'
      TabOrder = 2
      OnClick = BtnTutupClick
    end
  end
end

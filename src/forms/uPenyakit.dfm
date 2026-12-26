object frmPenyakit: TfrmPenyakit
  Left = 0
  Top = 0
  Caption = 'Data Penyakit'
  ClientHeight = 620
  ClientWidth = 900
  Color = 16119285
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'DATA PENYAKIT'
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
  object pnlForm: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 60
    Width = 868
    Height = 250
    Margins.Left = 16
    Margins.Top = 12
    Margins.Right = 16
    Margins.Bottom = 4
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblPenyakit: TLabel
      Left = 20
      Top = 20
      Width = 80
      Height = 15
      Caption = 'Nama Penyakit'
    end
    object lblPenyebab: TLabel
      Left = 20
      Top = 54
      Width = 52
      Height = 15
      Caption = 'Penyebab'
    end
    object lblDiagnosa: TLabel
      Left = 20
      Top = 150
      Width = 49
      Height = 15
      Caption = 'Diagnosa'
    end
    object lblPengobatan: TLabel
      Left = 456
      Top = 20
      Width = 64
      Height = 15
      Caption = 'Pengobatan'
    end
    object lblPencegahan: TLabel
      Left = 456
      Top = 134
      Width = 65
      Height = 15
      Caption = 'Pencegahan'
    end
    object edPenyakit: TEdit
      Left = 120
      Top = 17
      Width = 308
      Height = 23
      TabOrder = 0
      OnChange = edPenyakitChange
    end
    object edPenyebab: TMemo
      Left = 120
      Top = 52
      Width = 308
      Height = 84
      ScrollBars = ssVertical
      TabOrder = 1
    end
    object edDiagnosa: TMemo
      Left = 120
      Top = 148
      Width = 308
      Height = 84
      ScrollBars = ssVertical
      TabOrder = 2
    end
    object edPengobatan: TMemo
      Left = 538
      Top = 17
      Width = 310
      Height = 100
      ScrollBars = ssVertical
      TabOrder = 3
    end
    object edPencegahan: TMemo
      Left = 538
      Top = 132
      Width = 310
      Height = 100
      ScrollBars = ssVertical
      TabOrder = 4
    end
  end
  object ListData: TListView
    AlignWithMargins = True
    Left = 16
    Top = 322
    Width = 868
    Height = 232
    Margins.Left = 16
    Margins.Top = 8
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alClient
    Columns = <
      item
        Caption = 'ID'
      end
      item
        Caption = 'Nama Penyakit'
        Width = 240
      end
      item
        Caption = 'Penyebab'
        Width = 550
      end>
    GridLines = True
    ReadOnly = True
    RowSelect = True
    TabOrder = 2
    ViewStyle = vsReport
    OnDblClick = ListDataDblClick
  end
  object gbAksi: TGroupBox
    Left = 0
    Top = 562
    Width = 900
    Height = 58
    Align = alBottom
    TabOrder = 3
    DesignSize = (
      900
      58)
    object BtnOperasi: TButton
      Left = 16
      Top = 15
      Width = 105
      Height = 32
      Caption = '&Simpan'
      TabOrder = 0
      OnClick = BtnOperasiClick
    end
    object BtnBatal: TButton
      Left = 131
      Top = 15
      Width = 105
      Height = 32
      Caption = '&Batal'
      TabOrder = 1
      OnClick = BtnBatalClick
    end
    object BtnHapus: TButton
      Left = 246
      Top = 15
      Width = 105
      Height = 32
      Caption = '&Hapus'
      TabOrder = 2
      OnClick = BtnHapusClick
    end
    object BtnTutup: TButton
      Left = 779
      Top = 15
      Width = 105
      Height = 32
      Anchors = [akTop, akRight]
      Caption = '&Tutup'
      TabOrder = 3
      OnClick = BtnTutupClick
    end
  end
end

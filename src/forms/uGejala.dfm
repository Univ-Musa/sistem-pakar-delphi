object frmGejala: TfrmGejala
  Left = 0
  Top = 0
  Caption = 'Data Gejala'
  ClientHeight = 480
  ClientWidth = 720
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
    Width = 720
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'DATA GEJALA'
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
    Width = 688
    Height = 58
    Margins.Left = 16
    Margins.Top = 12
    Margins.Right = 16
    Margins.Bottom = 4
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    DesignSize = (
      688
      58)
    object lblGejala: TLabel
      Left = 20
      Top = 21
      Width = 67
      Height = 15
      Caption = 'Nama Gejala'
    end
    object edGejala: TEdit
      Left = 108
      Top = 18
      Width = 556
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
      OnChange = edGejalaChange
    end
  end
  object ListData: TListView
    AlignWithMargins = True
    Left = 16
    Top = 130
    Width = 688
    Height = 284
    Margins.Left = 16
    Margins.Top = 8
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alClient
    Columns = <
      item
        Caption = 'ID'
        Width = 60
      end
      item
        Caption = 'Nama Gejala'
        Width = 590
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
    Top = 422
    Width = 720
    Height = 58
    Align = alBottom
    TabOrder = 3
    DesignSize = (
      720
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
      Left = 599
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

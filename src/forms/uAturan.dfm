object frmAturan: TfrmAturan
  Left = 0
  Top = 0
  Caption = 'Basis Aturan'
  ClientHeight = 500
  ClientWidth = 680
  Color = 16119285
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 680
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'DATA BASIS ATURAN'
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
    Width = 648
    Height = 64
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
      Top = 23
      Width = 75
      Height = 15
      Caption = 'Pilih Penyakit'
    end
    object cmbPenyakit: TComboBox
      Left = 112
      Top = 20
      Width = 516
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      Style = csDropDownList
      TabOrder = 0
      OnChange = cmbPenyakitChange
    end
  end
  object pnlGejala: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 132
    Width = 648
    Height = 302
    Margins.Left = 16
    Margins.Top = 4
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object lblGejala: TLabel
      Left = 20
      Top = 12
      Width = 148
      Height = 15
      Caption = 'Centang Gejala yang Sesuai:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ListGejala: TCheckListBox
      AlignWithMargins = True
      Left = 20
      Top = 34
      Width = 608
      Height = 252
      Margins.Left = 20
      Margins.Top = 34
      Margins.Right = 20
      Margins.Bottom = 16
      Align = alClient
      ItemHeight = 20
      TabOrder = 0
    end
  end
  object gbAksi: TGroupBox
    Left = 0
    Top = 442
    Width = 680
    Height = 58
    Align = alBottom
    TabOrder = 3
    object BtnOperasi: TButton
      Left = 16
      Top = 15
      Width = 110
      Height = 32
      Caption = '&Simpan'
      TabOrder = 0
      OnClick = BtnOperasiClick
    end
    object BtnTutup: TButton
      Left = 554
      Top = 15
      Width = 110
      Height = 32
      Anchors = [akTop, akRight]
      Caption = '&Tutup'
      TabOrder = 1
      OnClick = BtnTutupClick
    end
  end
end

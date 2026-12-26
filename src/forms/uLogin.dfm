object frmLogin: TfrmLogin
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Login Sistem Pakar'
  ClientHeight = 250
  ClientWidth = 400
  Color = 16119285
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 400
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'LOGIN ADMINISTRATOR'
    Color = 10968320
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object pnlBody: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 62
    Width = 368
    Height = 122
    Margins.Left = 16
    Margins.Top = 14
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblUser: TLabel
      Left = 24
      Top = 24
      Width = 60
      Height = 15
      Caption = 'User Name:'
    end
    object lblPass: TLabel
      Left = 24
      Top = 68
      Width = 53
      Height = 15
      Caption = 'Password:'
    end
    object edUser: TEdit
      Left = 112
      Top = 21
      Width = 228
      Height = 23
      TabOrder = 0
      OnKeyDown = edUserKeyDown
    end
    object edPassword: TEdit
      Left = 112
      Top = 65
      Width = 228
      Height = 23
      PasswordChar = '*'
      TabOrder = 1
      OnKeyDown = edPasswordKeyDown
    end
  end
  object gbAksi: TGroupBox
    Left = 0
    Top = 192
    Width = 400
    Height = 58
    Align = alBottom
    TabOrder = 2
    object BtnLogin: TButton
      Left = 16
      Top = 15
      Width = 105
      Height = 32
      Caption = '&Login'
      TabOrder = 0
      OnClick = BtnLoginClick
    end
    object BtnBatal: TButton
      Left = 279
      Top = 15
      Width = 105
      Height = 32
      Anchors = [akTop, akRight]
      Caption = '&Batal'
      TabOrder = 1
      OnClick = BtnBatalClick
    end
  end
end

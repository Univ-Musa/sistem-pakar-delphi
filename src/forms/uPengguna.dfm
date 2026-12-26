object frmPengguna: TfrmPengguna
  Left = 0
  Top = 0
  Caption = 'Data Pengguna'
  ClientHeight = 460
  ClientWidth = 680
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
    Width = 680
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'DATA PENGGUNA (ADMIN)'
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
    Height = 104
    Margins.Left = 16
    Margins.Top = 12
    Margins.Right = 16
    Margins.Bottom = 4
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblUser: TLabel
      Left = 20
      Top = 20
      Width = 60
      Height = 15
      Caption = 'User Name:'
    end
    object lblPass: TLabel
      Left = 20
      Top = 60
      Width = 53
      Height = 15
      Caption = 'Password:'
    end
    object lblHint: TLabel
      Left = 360
      Top = 60
      Width = 248
      Height = 15
      Caption = '(Kosongkan jika tidak ingin mengganti password)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6908265
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsItalic]
      ParentFont = False
      Visible = False
    end
    object edUser: TEdit
      Left = 112
      Top = 17
      Width = 236
      Height = 23
      TabOrder = 0
    end
    object edPassword: TEdit
      Left = 112
      Top = 57
      Width = 236
      Height = 23
      PasswordChar = '*'
      TabOrder = 1
    end
  end
  object pnlList: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 172
    Width = 648
    Height = 222
    Margins.Left = 16
    Margins.Top = 4
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object lvPengguna: TListView
      AlignWithMargins = True
      Left = 12
      Top = 12
      Width = 624
      Height = 198
      Margins.Left = 12
      Margins.Top = 12
      Margins.Right = 12
      Margins.Bottom = 12
      Align = alClient
      Columns = <
        item
          Caption = 'ID'
          Width = 60
        end
        item
          Caption = 'User Name'
          Width = 280
        end
        item
          Caption = 'Status Password'
          Width = 260
        end>
      GridLines = True
      ReadOnly = True
      RowSelect = True
      TabOrder = 0
      ViewStyle = vsReport
      OnDblClick = lvPenggunaDblClick
    end
  end
  object gbAksi: TGroupBox
    Left = 0
    Top = 402
    Width = 680
    Height = 58
    Align = alBottom
    TabOrder = 3
    object BtnSimpan: TButton
      Left = 16
      Top = 15
      Width = 100
      Height = 32
      Caption = '&Simpan'
      TabOrder = 0
      OnClick = BtnSimpanClick
    end
    object BtnHapus: TButton
      Left = 124
      Top = 15
      Width = 100
      Height = 32
      Caption = '&Hapus'
      Enabled = False
      TabOrder = 1
      OnClick = BtnHapusClick
    end
    object BtnBatal: TButton
      Left = 232
      Top = 15
      Width = 100
      Height = 32
      Caption = '&Batal'
      TabOrder = 2
      OnClick = BtnBatalClick
    end
    object BtnTutup: TButton
      Left = 554
      Top = 15
      Width = 110
      Height = 32
      Anchors = [akTop, akRight]
      Caption = '&Tutup'
      TabOrder = 3
      OnClick = BtnTutupClick
    end
  end
end

object frmPasien: TfrmPasien
  Left = 0
  Top = 0
  Caption = 'Data Pasien'
  ClientHeight = 520
  ClientWidth = 760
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
    Width = 760
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'DATA PASIEN'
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
    Width = 728
    Height = 128
    Margins.Left = 16
    Margins.Top = 12
    Margins.Right = 16
    Margins.Bottom = 4
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblNama: TLabel
      Left = 20
      Top = 20
      Width = 74
      Height = 15
      Caption = 'Nama Pasien:'
    end
    object lblJK: TLabel
      Left = 20
      Top = 56
      Width = 77
      Height = 15
      Caption = 'Jenis Kelamin:'
    end
    object lblUmur: TLabel
      Left = 320
      Top = 56
      Width = 34
      Height = 15
      Caption = 'Umur:'
    end
    object lblAlamat: TLabel
      Left = 20
      Top = 92
      Width = 41
      Height = 15
      Caption = 'Alamat:'
    end
    object edNama: TEdit
      Left = 112
      Top = 17
      Width = 348
      Height = 23
      TabOrder = 0
    end
    object cmbJK: TComboBox
      Left = 112
      Top = 53
      Width = 170
      Height = 23
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 1
      Text = 'L - Laki-laki'
      Items.Strings = (
        'L - Laki-laki'
        'P - Perempuan')
    end
    object edUmur: TEdit
      Left = 368
      Top = 53
      Width = 92
      Height = 23
      NumbersOnly = True
      TabOrder = 2
      Text = '0'
    end
    object edAlamat: TEdit
      Left = 112
      Top = 89
      Width = 592
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 3
    end
  end
  object pnlList: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 196
    Width = 728
    Height = 258
    Margins.Left = 16
    Margins.Top = 4
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object lvPasien: TListView
      AlignWithMargins = True
      Left = 12
      Top = 12
      Width = 704
      Height = 234
      Margins.Left = 12
      Margins.Top = 12
      Margins.Right = 12
      Margins.Bottom = 12
      Align = alClient
      Columns = <
        item
          Caption = 'ID'
          Width = 50
        end
        item
          Caption = 'Nama Pasien'
          Width = 180
        end
        item
          Caption = 'JK'
          Width = 45
        end
        item
          Caption = 'Umur'
          Width = 55
        end
        item
          Caption = 'Alamat'
          Width = 255
        end
        item
          Caption = 'Tgl Daftar'
          Width = 95
        end>
      GridLines = True
      ReadOnly = True
      RowSelect = True
      TabOrder = 0
      ViewStyle = vsReport
      OnDblClick = lvPasienDblClick
    end
  end
  object gbAksi: TGroupBox
    Left = 0
    Top = 462
    Width = 760
    Height = 58
    Align = alBottom
    TabOrder = 3
    object BtnSimpan: TButton
      Left = 16
      Top = 15
      Width = 120
      Height = 32
      Caption = '&Simpan'
      TabOrder = 0
      OnClick = BtnSimpanClick
    end
    object BtnHapus: TButton
      Left = 144
      Top = 15
      Width = 100
      Height = 32
      Caption = '&Hapus'
      Enabled = False
      TabOrder = 1
      OnClick = BtnHapusClick
    end
    object BtnBatal: TButton
      Left = 252
      Top = 15
      Width = 100
      Height = 32
      Caption = '&Batal'
      TabOrder = 2
      OnClick = BtnBatalClick
    end
    object BtnTutup: TButton
      Left = 634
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

object frmKonsult: TfrmKonsult
  Left = 0
  Top = 0
  Caption = 'Diagnosa Penyakit'
  ClientHeight = 560
  ClientWidth = 920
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
    Width = 920
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'DIAGNOSA PENYAKIT'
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
  object pnlInfo: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 60
    Width = 888
    Height = 52
    Margins.Left = 16
    Margins.Top = 12
    Margins.Right = 16
    Margins.Bottom = 4
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 20
      Top = 18
      Width = 374
      Height = 15
      Caption = 'Double-click gejala yang Anda alami untuk menyaring kemungkinan penyakit:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 4210752
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnlHasil: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 434
    Width = 888
    Height = 60
    Margins.Left = 16
    Margins.Top = 4
    Margins.Right = 16
    Margins.Bottom = 8
    Align = alBottom
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 2
    object Label3: TLabel
      Left = 20
      Top = 10
      Width = 143
      Height = 15
      Caption = 'Hasil Diagnosa Sementara:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6908265
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object labelPenyakit: TLabel
      Left = 20
      Top = 27
      Width = 6
      Height = 25
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10968320
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnlCenter: TPanel
    AlignWithMargins = True
    Left = 16
    Top = 120
    Width = 888
    Height = 306
    Margins.Left = 16
    Margins.Top = 4
    Margins.Right = 16
    Margins.Bottom = 4
    Align = alClient
    BevelOuter = bvNone
    Color = 16119285
    ParentBackground = False
    TabOrder = 3
    object pnlLeft: TPanel
      Left = 0
      Top = 0
      Width = 520
      Height = 306
      Align = alLeft
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblGejalaHeader: TLabel
        Left = 16
        Top = 10
        Width = 225
        Height = 15
        Caption = 'Daftar Gejala (Double-click untuk pilih)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object edCari: TEdit
        AlignWithMargins = True
        Left = 16
        Top = 30
        Width = 488
        Height = 23
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 1
        TextHint = 'Cari gejala... (ketik untuk memfilter)'
        OnChange = edCariChange
      end
      object ListData: TListView
        AlignWithMargins = True
        Left = 16
        Top = 60
        Width = 488
        Height = 230
        Margins.Left = 16
        Margins.Top = 60
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alClient
        Columns = <
          item
            Caption = 'ID'
            Width = 48
          end
          item
            Caption = 'Nama Gejala'
            Width = 415
          end>
        GridLines = True
        ReadOnly = True
        RowSelect = True
        TabOrder = 0
        ViewStyle = vsReport
        OnDblClick = ListDataDblClick
      end
    end
    object pnlRight: TPanel
      AlignWithMargins = True
      Left = 532
      Top = 0
      Width = 356
      Height = 306
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lblKandidatHeader: TLabel
        Left = 16
        Top = 10
        Width = 179
        Height = 15
        Caption = 'Kemungkinan Penyakit Tersisa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ListView1: TListView
        AlignWithMargins = True
        Left = 16
        Top = 32
        Width = 324
        Height = 258
        Margins.Left = 16
        Margins.Top = 32
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alClient
        Columns = <
          item
            Caption = 'ID'
            Width = 45
          end
          item
            Caption = 'Nama Penyakit'
            Width = 255
          end>
        GridLines = True
        ReadOnly = True
        RowSelect = True
        TabOrder = 0
        ViewStyle = vsReport
      end
    end
  end
  object gbAksi: TGroupBox
    Left = 0
    Top = 502
    Width = 920
    Height = 58
    Align = alBottom
    TabOrder = 4
    object BtnOperasi: TButton
      Left = 16
      Top = 15
      Width = 110
      Height = 32
      Caption = '&Reset'
      TabOrder = 0
      OnClick = BtnOperasiClick
    end
    object BtnDetail: TButton
      Left = 136
      Top = 15
      Width = 135
      Height = 32
      Caption = '&Simpan && Detail'
      TabOrder = 1
      OnClick = BtnDetailClick
    end
    object BtnTutup: TButton
      Left = 794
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

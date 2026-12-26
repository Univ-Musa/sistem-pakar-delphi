object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 150
  Width = 215
  object Koneksi: TZConnection
    ControlsCodePage = cCP_UTF16
    Catalog = ''
    Properties.Strings = (
      'RawStringEncoding=DB_CP')
    Connected = False
    DisableSavepoints = False
    HostName = 'localhost'
    Port = 3306
    Database = 'pakar_db'
    User = 'root'
    Password = ''
    Protocol = 'mariadb'
    LibraryLocation = 
      'C:\Users\Musa\Documents\Embarcadero\Studio\Projects\prpakar\lib\' +
      'libmariadb.dll'
    Left = 96
    Top = 104
  end
  object Q1: TZQuery
    Connection = Koneksi
    Params = <>
    Left = 48
    Top = 40
  end
  object Q2: TZQuery
    Connection = Koneksi
    Params = <>
    Left = 96
    Top = 40
  end
  object Q3: TZQuery
    Connection = Koneksi
    Params = <>
    Left = 152
    Top = 40
  end
end

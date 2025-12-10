object datos: Tdatos
  OnCreate = DataModuleCreate
  Height = 362
  Width = 422
  object conexion: TFDConnection
    Params.Strings = (
      'Database=C:\AplicacionesMoviles\Cocina\datos\baseCocina.db'
      'OpenMode=ReadWrite'
      'DriverID=SQLite')
    LoginPrompt = False
    BeforeConnect = conexionBeforeConnect
    Left = 176
    Top = 80
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'FMX'
    Left = 80
    Top = 208
  end
  object FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink
    Left = 296
    Top = 208
  end
end

object DM1: TDM1
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 305
  Width = 838
  object OraSession1: TOraSession
    Options.Direct = True
    Username = '***'
    Server = '***'
    LoginPrompt = False
    Left = 40
    Top = 24
    EncryptedPassword = '***'
  end
  object OraQuery1: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 36
    Top = 100
  end
  object OraQuery2: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 120
    Top = 100
  end
  object OraQuery3: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 204
    Top = 100
  end
  object OraQuery4: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 284
    Top = 100
  end
  object OraQuery5: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 364
    Top = 100
  end
  object OraQuery6: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 444
    Top = 100
  end
  object OraQuery7: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 524
    Top = 100
  end
  object OraQuery8: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 600
    Top = 100
  end
  object OraQuery9: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 680
    Top = 100
  end
  object OraQuery10: TOraQuery
    Session = OraSession1
    FetchAll = True
    Left = 764
    Top = 100
  end
  object OraSession2: TOraSession
    Options.Direct = True
    Username = '***'
    Server = '***'
    LoginPrompt = False
    Left = 48
    Top = 192
    EncryptedPassword = '***'
  end
  object OraQuery21: TOraQuery
    Session = OraSession2
    FetchAll = True
    Left = 136
    Top = 192
  end
  object OraQuery22: TOraQuery
    Session = OraSession2
    FetchAll = True
    Left = 228
    Top = 192
  end
  object OraSession3: TOraSession
    Options.Direct = True
    Username = '***'
    Server = '***'
    LoginPrompt = False
    Left = 440
    Top = 196
    EncryptedPassword = '***'
  end
  object OraQuery31: TOraQuery
    Session = OraSession3
    FetchAll = True
    Left = 528
    Top = 196
  end
  object OraQuery32: TOraQuery
    Session = OraSession3
    FetchAll = True
    Left = 624
    Top = 196
  end
  object OraQuery33: TOraQuery
    Session = OraSession3
    FetchAll = True
    Left = 720
    Top = 196
  end
end

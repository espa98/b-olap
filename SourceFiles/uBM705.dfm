object BM705: TBM705
  Left = 0
  Top = 0
  Caption = #51109#48512#45824#51312#44288#47532' (BM705.T.7105)'
  ClientHeight = 379
  ClientWidth = 511
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poMainFormCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label5: TLabel
    Left = 0
    Top = 46
    Width = 511
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 40
    ExplicitWidth = 524
  end
  object Label23: TLabel
    Left = 0
    Top = 327
    Width = 511
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 30
    ExplicitWidth = 918
  end
  object Label1: TLabel
    Left = 0
    Top = 0
    Width = 511
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 511
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 11
      Top = 7
      Width = 133
      Height = 20
      Caption = #8857#51109#48512#45824#51312#46321#47197
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object lblBranchName: TLabel
      Left = 179
      Top = 9
      Width = 8
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 360
    Width = 511
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
  end
  object BottomPanel: TPanel
    Left = 0
    Top = 330
    Width = 511
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 1
    object btnClose: TLMDButton
      Left = 420
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #45803#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnRegist: TLMDButton
      Left = 248
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #46321#47197
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnRegistClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnRegistCancel: TLMDButton
      Left = 334
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnRegistCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 511
    Height = 278
    Hint = ''
    Align = alClient
    Bevel.BorderWidth = 1
    Bevel.EdgeStyle = etBump
    Bevel.Mode = bmCustom
    Color = clSilver
    TabOrder = 3
    object Label4: TLabel
      Left = 20
      Top = 15
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#52376#47749
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label2: TLabel
      Left = 20
      Top = 51
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51109#48512#51068#51088
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Shape1: TShape
      Left = 94
      Top = 114
      Width = 200
      Height = 20
      Brush.Color = 10059111
    end
    object Shape2: TShape
      Left = 293
      Top = 114
      Width = 200
      Height = 20
      Brush.Color = 10059111
    end
    object Shape3: TShape
      Left = 20
      Top = 137
      Width = 70
      Height = 20
      Brush.Color = 10059111
    end
    object Shape4: TShape
      Left = 20
      Top = 160
      Width = 70
      Height = 20
      Brush.Color = 10059111
    end
    object Shape5: TShape
      Left = 20
      Top = 183
      Width = 70
      Height = 20
      Brush.Color = 10059111
    end
    object Shape6: TShape
      Left = 20
      Top = 206
      Width = 70
      Height = 60
      Brush.Color = 10059111
    end
    object lblOwnerName: TLabel
      Left = 97
      Top = 118
      Width = 193
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #51333'  '#47196'  '#49436'  '#51201
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object lblBizName: TLabel
      Left = 297
      Top = 118
      Width = 192
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #47588'  '#51077'  '#52376
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label8: TLabel
      Left = 23
      Top = 141
      Width = 63
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #45812' '#45817' '#51088
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 23
      Top = 165
      Width = 63
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #45824#51312#44552#50529
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label10: TLabel
      Left = 23
      Top = 187
      Width = 63
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #51312#51221#44552#50529
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label11: TLabel
      Left = 23
      Top = 228
      Width = 63
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #45824#51312#45236#50669
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label3: TLabel
      Left = 20
      Top = 79
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #45824#51312#51068#51088
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object dtpAccountDate: TDateTimePicker
      Left = 91
      Top = 51
      Width = 97
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnKeyPress = dtpAccountDateKeyPress
    end
    object edtFindBizName: TEdit
      Left = 91
      Top = 15
      Width = 141
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnEnter = edtFindBizNameEnter
      OnExit = edtFindBizNameExit
      OnKeyPress = edtFindBizNameKeyPress
    end
    object edtFindBizCode: TEdit
      Left = 232
      Top = 15
      Width = 76
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
      OnKeyPress = edtFindBizNameKeyPress
    end
    object edtOwnerEmpName: TEdit
      Left = 94
      Top = 137
      Width = 200
      Height = 20
      Alignment = taCenter
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 4
      OnKeyPress = dtpAccountDateKeyPress
    end
    object edtBizEmpName: TEdit
      Left = 293
      Top = 137
      Width = 200
      Height = 20
      Alignment = taCenter
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 5
      OnKeyPress = dtpAccountDateKeyPress
    end
    object edtOwnerCompareMoney: TEdit
      Left = 94
      Top = 160
      Width = 200
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 6
      OnExit = edtOwnerCompareMoneyExit
      OnKeyPress = dtpAccountDateKeyPress
    end
    object edtBizCompareMoney: TEdit
      Left = 293
      Top = 160
      Width = 200
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 7
      OnExit = edtBizCompareMoneyExit
      OnKeyPress = dtpAccountDateKeyPress
    end
    object edtOwnerSettleMoney: TEdit
      Left = 94
      Top = 183
      Width = 200
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 8
      OnExit = edtOwnerSettleMoneyExit
      OnKeyPress = dtpAccountDateKeyPress
    end
    object edtBizSettleMoney: TEdit
      Left = 293
      Top = 183
      Width = 200
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 9
      OnExit = edtBizSettleMoneyExit
      OnKeyPress = dtpAccountDateKeyPress
    end
    object memMemo: TMemo
      Left = 94
      Top = 206
      Width = 399
      Height = 60
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 10
    end
    object dtpCompareDate: TDateTimePicker
      Left = 91
      Top = 79
      Width = 97
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 3
      OnExit = dtpCompareDateExit
      OnKeyPress = dtpAccountDateKeyPress
    end
  end
end

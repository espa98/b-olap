object BM760: TBM760
  Left = 0
  Top = 0
  Caption = #47588#51077#52376#48324' '#49345#49464' '#44144#47000#50896#51109' (BM760.T.7510)'
  ClientHeight = 709
  ClientWidth = 1161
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1161
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 8
    ExplicitWidth = 927
  end
  object Label23: TLabel
    Left = 0
    Top = 657
    Width = 1161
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
    Top = 46
    Width = 1161
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1161
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label52: TLabel
      Left = 565
      Top = 10
      Width = 70
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #51312#54924#44592#44036
      Color = 6570793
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
      Left = 738
      Top = 15
      Width = 10
      Height = 12
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label34: TLabel
      Left = 854
      Top = 10
      Width = 70
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#52376#47749
      Color = 6570793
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
    object btnFind: TLMDButton
      Left = 1063
      Top = 4
      Width = 89
      Height = 34
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object dtpFromDate: TDateTimePicker
      Left = 638
      Top = 10
      Width = 97
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object dtpToDate: TDateTimePicker
      Left = 750
      Top = 10
      Width = 97
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 3
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object cmbbxBranch: TComboBox
      Left = 415
      Top = 10
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object edtFindBizName: TEdit
      Left = 925
      Top = 10
      Width = 120
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 4
      OnEnter = edtFindBizNameEnter
      OnExit = edtFindBizNameExit
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object edtFindBizCode: TEdit
      Left = 1001
      Top = 10
      Width = 35
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      Visible = False
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 1161
    Height = 608
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 1155
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = -9
      ExplicitWidth = 924
    end
    object Label3: TLabel
      Left = 3
      Top = 3
      Width = 1155
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#44160#49353#47785#47197
      Color = 9211020
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitTop = 6
      ExplicitWidth = 435
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 1155
      Height = 581
      Cursor = crDefault
      Align = alClient
      ColCount = 15
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #44144#47000#51068#51088
        'Rec'
        #44396#48516
        #51201#50836
        #48512#49688
        #47588#51077#44552#50529
        #48152#54408#44552#50529
        #51648#48520#44552#50529
        #51109#48512#51312#51221
        #51109#48512#45824#51312
        #51092'    '#50529)
      ControlLook.FixedGradientHoverFrom = 13619409
      ControlLook.FixedGradientHoverTo = 12502728
      ControlLook.FixedGradientHoverMirrorFrom = 12502728
      ControlLook.FixedGradientHoverMirrorTo = 11254975
      ControlLook.FixedGradientHoverBorder = 12033927
      ControlLook.FixedGradientDownFrom = 8816520
      ControlLook.FixedGradientDownTo = 7568510
      ControlLook.FixedGradientDownMirrorFrom = 7568510
      ControlLook.FixedGradientDownMirrorTo = 6452086
      ControlLook.FixedGradientDownBorder = 14991773
      ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownHeader.Font.Color = clWindowText
      ControlLook.DropDownHeader.Font.Height = -11
      ControlLook.DropDownHeader.Font.Name = 'Tahoma'
      ControlLook.DropDownHeader.Font.Style = []
      ControlLook.DropDownHeader.Visible = True
      ControlLook.DropDownHeader.Buttons = <>
      ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownFooter.Font.Color = clWindowText
      ControlLook.DropDownFooter.Font.Height = -11
      ControlLook.DropDownFooter.Font.Name = 'Tahoma'
      ControlLook.DropDownFooter.Font.Style = []
      ControlLook.DropDownFooter.Visible = True
      ControlLook.DropDownFooter.Buttons = <>
      ControlLook.NoDisabledButtonLook = True
      Filter = <>
      FilterDropDown.Font.Charset = DEFAULT_CHARSET
      FilterDropDown.Font.Color = clWindowText
      FilterDropDown.Font.Height = -11
      FilterDropDown.Font.Name = 'Tahoma'
      FilterDropDown.Font.Style = []
      FilterDropDown.TextChecked = 'Checked'
      FilterDropDown.TextUnChecked = 'Unchecked'
      FilterDropDownClear = '(All)'
      FilterEdit.TypeNames.Strings = (
        'Starts with'
        'Ends with'
        'Contains'
        'Not contains'
        'Equal'
        'Not equal'
        'Clear')
      FixedFooters = 1
      FixedColWidth = 37
      FixedRowHeight = 22
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -12
      FixedFont.Name = #44404#47548
      FixedFont.Style = [fsBold]
      Flat = True
      FloatFormat = '%.0n'
      FloatingFooter.Color = clSilver
      FloatingFooter.Visible = True
      HoverButtons.Buttons = <>
      HoverButtons.Position = hbLeftFromColumnLeft
      HTMLSettings.ImageFolder = 'images'
      HTMLSettings.ImageBaseName = 'img'
      Look = glSoft
      PrintSettings.DateFormat = 'dd/mm/yyyy'
      PrintSettings.Font.Charset = DEFAULT_CHARSET
      PrintSettings.Font.Color = clWindowText
      PrintSettings.Font.Height = -11
      PrintSettings.Font.Name = 'Tahoma'
      PrintSettings.Font.Style = []
      PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
      PrintSettings.FixedFont.Color = clWindowText
      PrintSettings.FixedFont.Height = -11
      PrintSettings.FixedFont.Name = 'Tahoma'
      PrintSettings.FixedFont.Style = []
      PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
      PrintSettings.HeaderFont.Color = clWindowText
      PrintSettings.HeaderFont.Height = -11
      PrintSettings.HeaderFont.Name = 'Tahoma'
      PrintSettings.HeaderFont.Style = []
      PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
      PrintSettings.FooterFont.Color = clWindowText
      PrintSettings.FooterFont.Height = -11
      PrintSettings.FooterFont.Name = 'Tahoma'
      PrintSettings.FooterFont.Style = []
      PrintSettings.PageNumSep = '/'
      SearchFooter.AutoSearch = False
      SearchFooter.Color = clBtnFace
      SearchFooter.FindNextCaption = #45796#51020'(&N)'
      SearchFooter.FindPrevCaption = #51060#51204'(&P)'
      SearchFooter.Font.Charset = ANSI_CHARSET
      SearchFooter.Font.Color = clWindowText
      SearchFooter.Font.Height = -12
      SearchFooter.Font.Name = #44404#47548
      SearchFooter.Font.Style = []
      SearchFooter.HighLightCaption = 'Highlight'
      SearchFooter.HintClose = 'Close'
      SearchFooter.HintFindNext = 'Find next occurrence'
      SearchFooter.HintFindPrev = 'Find previous occurrence'
      SearchFooter.HintHighlight = 'Highlight occurrences'
      SearchFooter.MatchCaseCaption = 'Match case'
      SearchFooter.ResultFormat = '(%d of %d)'
      SearchFooter.SearchColumn = 1
      SearchFooter.ShowHighLight = False
      SearchFooter.ShowMatchCase = False
      SelectionColor = clHighlight
      SelectionTextColor = clHighlightText
      ShowDesignHelper = False
      SortSettings.DefaultFormat = ssAutomatic
      SortSettings.Column = 1
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        37
        77
        48
        42
        336
        45
        97
        87
        93
        90
        89
        94
        64
        64
        64)
      RowHeights = (
        22
        22
        22)
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 690
    Width = 1161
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
    Top = 660
    Width = 1161
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnClose: TLMDButton
      Left = 1067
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
    object btnDetailBuy: TLMDButton
      Left = 556
      Top = 2
      Width = 95
      Height = 25
      Hint = ''
      Caption = #47588#51077#49345#49464
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnDetailBuyClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetailReturn: TLMDButton
      Left = 657
      Top = 2
      Width = 95
      Height = 25
      Hint = ''
      Caption = #48152#54408#49345#49464
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnDetailReturnClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnReportPrint: TLMDButton
      Left = 204
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #51064#49604
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = btnReportPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnReportPreview: TLMDButton
      Left = 290
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #48120#47532#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnClick = btnReportPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 12
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetailPay: TLMDButton
      Left = 758
      Top = 2
      Width = 95
      Height = 25
      Hint = ''
      Caption = #51648#48520#49345#49464
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnDetailPayClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetailSettle: TLMDButton
      Left = 859
      Top = 2
      Width = 95
      Height = 25
      Hint = ''
      Caption = #51109#48512#51312#51221#49345#49464
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnDetailSettleClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetailAccount: TLMDButton
      Left = 959
      Top = 2
      Width = 95
      Height = 25
      Hint = ''
      Caption = #51109#48512#45824#51312#49345#49464
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnDetailAccountClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object Report751: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    PrintOptions.ShowDialog = False
    ReportOptions.CreateDate = 41754.475666550900000000
    ReportOptions.LastChange = 41912.723401076390000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report751GetValue
    Left = 44
    Top = 400
    Datasets = <
      item
        DataSet = StringDS751
        DataSetName = 'StringDS751'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Width = 1046.929133860000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588' '#51077' '#52376' '#48324' '#44144' '#47000' '#50896' '#51109)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 26.456692910000000000
          Width = 415.748300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[bizname]')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 49.511811020000000000
          Width = 415.748300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[finddate]')
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 793.701300000000000000
          Top = 26.456692910000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branchname]')
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 794.583180000000000000
          Top = 49.511811020000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[printdate]')
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = 71.433070870000000000
          Width = 1046.929133860000000000
          Height = 49.133890000000000000
          Fill.BackColor = cl3DLight
          Frame.ShadowWidth = 1.000000000000000000
          Frame.Typ = [ftLeft, ftRight]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 76.724409450000000000
          Top = 71.433070870000000000
          Height = 49.133890000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 178.771653540000000000
          Top = 94.811070000000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 280.818897640000000000
          Top = 71.811070000000000000
          Height = 49.133890000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 382.866141730000000000
          Top = 71.811070000000000000
          Height = 49.133890000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 484.913385830000000000
          Top = 71.811070000000000000
          Height = 49.133890000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 586.960629920000000000
          Top = 71.811070000000000000
          Height = 49.133890000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 689.007874020000000000
          Top = 71.811070000000000000
          Height = 49.133890000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 794.834645670000000000
          Top = 71.811070000000000000
          Height = 49.133890000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 77.590600000000000000
          Top = 95.488250000000000000
          Width = 202.204724409449000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 86.795275590000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51068' '#51088)
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 80.724490000000000000
          Top = 75.590600000000000000
          Width = 196.535560000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#44552#50529)
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 81.370130000000000000
          Top = 99.267716540000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #50948' '#53441)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 182.976500000000000000
          Top = 99.267716540000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54788' '#47588)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 285.244280000000000000
          Top = 86.795275590000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #48152#54408#44552#50529)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 387.291590000000000000
          Top = 86.795275590000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51648#48520#44552#50529)
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 488.338900000000000000
          Top = 86.795275590000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51648#48520#51312#51221#44552#50529)
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 590.165740000000000000
          Top = 86.795275590000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51109#48512#45824#51312#44552#50529)
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 692.653990000000000000
          Top = 86.795275590000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54788' '#51092' '#50529)
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 798.260360000000000000
          Top = 86.795275590000000000
          Width = 245.669450000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #48708'    '#44256)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 200.315090000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS751
        DataSetName = 'StringDS751'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 1046.929133860000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.645669290000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[reg_date]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 81.370130000000000000
          Top = 3.645669290000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[buymoney1]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 182.976500000000000000
          Top = 3.645669290000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[buymoney2]')
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 285.244280000000000000
          Top = 3.645669290000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[returnmoney]')
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 387.291590000000000000
          Top = 3.645669290000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[paymoney]')
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 488.338900000000000000
          Top = 3.645669290000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[settlemoney]')
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 590.165740000000000000
          Top = 3.645669290000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[comparemoney]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 692.653990000000000000
          Top = 3.645669290000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[leftmoney]')
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 798.260360000000000000
          Top = 3.645669290000000000
          Width = 245.669450000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[remark]')
          WordWrap = False
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 280.818897640000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 382.866141730000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 484.913385830000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 586.960629920000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 689.007874020000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 794.834645670000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 76.724409450000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 178.771653540000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 76.724409450000000000
          Top = 22.299212600000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 71.811070000000000000
        Top = 283.464750000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 948.441560000000000000
          Top = 53.795300000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
          ParentFont = False
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 1046.929133860000000000
          Height = 49.133858270000000000
          Frame.Typ = []
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Top = 28.346456690000000000
          Width = 1046.929133860000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Left = 76.724409450000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line21: TfrxLineView
          AllowVectorExport = True
          Left = 178.771653540000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line22: TfrxLineView
          AllowVectorExport = True
          Left = 280.818897640000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line23: TfrxLineView
          AllowVectorExport = True
          Left = 382.866141730000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line24: TfrxLineView
          AllowVectorExport = True
          Left = 484.913385830000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line25: TfrxLineView
          AllowVectorExport = True
          Left = 586.960629920000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line26: TfrxLineView
          AllowVectorExport = True
          Left = 689.007874020000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line27: TfrxLineView
          AllowVectorExport = True
          Left = 794.834645670000000000
          Top = 4.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line28: TfrxLineView
          AllowVectorExport = True
          Left = 76.724409450000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line29: TfrxLineView
          AllowVectorExport = True
          Left = 178.771653540000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line30: TfrxLineView
          AllowVectorExport = True
          Left = 280.818897640000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line31: TfrxLineView
          AllowVectorExport = True
          Left = 382.866141730000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line32: TfrxLineView
          AllowVectorExport = True
          Left = 484.913385830000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line33: TfrxLineView
          AllowVectorExport = True
          Left = 586.960629920000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line34: TfrxLineView
          AllowVectorExport = True
          Left = 689.007874020000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line35: TfrxLineView
          AllowVectorExport = True
          Left = 794.834645670000000000
          Top = 29.535250000000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 8.535250000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49548'   '#44228)
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 81.370130000000000000
          Top = 8.535250000000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney1]')
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 182.976500000000000000
          Top = 8.535250000000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney2]')
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 285.244280000000000000
          Top = 8.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney3]')
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 387.291590000000000000
          Top = 8.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney4]')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 488.338900000000000000
          Top = 8.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney5]')
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 590.165740000000000000
          Top = 8.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney6]')
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 692.653990000000000000
          Top = 8.535250000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney7]')
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 32.535250000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633'   '#44228)
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 81.370130000000000000
          Top = 32.535250000000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney1]')
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 182.976500000000000000
          Top = 32.535250000000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney2]')
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 285.244280000000000000
          Top = 32.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney3]')
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 387.291590000000000000
          Top = 32.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney4]')
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 488.338900000000000000
          Top = 32.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney5]')
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 590.165740000000000000
          Top = 32.535250000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney6]')
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 692.653990000000000000
          Top = 32.535250000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney7]')
        end
      end
    end
  end
  object StringDS751: TfrxUserDataSet
    UserName = 'StringDS751'
    Left = 124
    Top = 400
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdMain
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 325
    Top = 401
  end
end

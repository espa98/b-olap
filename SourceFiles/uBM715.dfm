object BM715: TBM715
  Left = 0
  Top = 0
  Caption = #49569#44552#54869#51221#44552#50529#44288#47532' (BM715.T.7115)'
  ClientHeight = 632
  ClientWidth = 1112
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
  object Label1: TLabel
    Left = 0
    Top = 580
    Width = 1112
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object Label3: TLabel
    Left = 0
    Top = 0
    Width = 1112
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitWidth = 1027
  end
  object Label4: TLabel
    Left = 0
    Top = 48
    Width = 1112
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 49
    ExplicitWidth = 1027
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1112
    Height = 45
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 6
      Top = 6
      Width = 171
      Height = 20
      Caption = #8857#49569#44552#54869#51221#44552#50529#54788#54889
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
    object Label2: TLabel
      Left = 788
      Top = 13
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#48520#51068#51088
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
      Left = 943
      Top = 6
      Width = 76
      Height = 33
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object edtPayDate: TEdit
      Left = 861
      Top = 13
      Width = 76
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnExit = edtPayDateExit
      OnKeyDown = FormKeyDown
      OnKeyPress = edtPayDateKeyPress
    end
    object chkbxConfirm: TCheckBox
      Left = 485
      Top = 14
      Width = 245
      Height = 17
      Caption = #49569#44552#54869#51221' '#51088#47308#47564' '#54364#44592' ('#44208#51116#51088#47308' '#51228#50808')'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 51
    Width = 1112
    Height = 529
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label6: TLabel
      Left = 3
      Top = 3
      Width = 1106
      Height = 14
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
      ExplicitLeft = -21
      ExplicitTop = 0
      ExplicitWidth = 1018
    end
    object Label11: TLabel
      Left = 3
      Top = 17
      Width = 1106
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 14
      ExplicitWidth = 1018
    end
  end
  object BottomPanel: TPanel
    Left = 0
    Top = 583
    Width = 1112
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnClose: TLMDButton
      Left = 924
      Top = 2
      Width = 100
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
    object btnOnlineSendCancel: TLMDButton
      Left = 722
      Top = 2
      Width = 100
      Height = 25
      Hint = ''
      Caption = #49569#44552#51228#50808
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnOnlineSendCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnOnlineSendConfirm: TLMDButton
      Left = 823
      Top = 2
      Width = 100
      Height = 25
      Hint = ''
      Caption = #49569#44552#44208#51116
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnOnlineSendConfirmClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPrint: TLMDButton
      Left = 3
      Top = 2
      Width = 90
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
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 94
      Top = 2
      Width = 90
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
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 185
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
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 613
    Width = 1112
    Height = 19
    Panels = <>
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 51
    Width = 1112
    Height = 529
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 4
    object Label5: TLabel
      Left = 3
      Top = 3
      Width = 1106
      Height = 14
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
      ExplicitLeft = -21
      ExplicitTop = 0
      ExplicitWidth = 1018
    end
    object Label7: TLabel
      Left = 3
      Top = 17
      Width = 1106
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 14
      ExplicitWidth = 1018
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 20
      Width = 1106
      Height = 506
      Cursor = crDefault
      Align = alClient
      ColCount = 7
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 4
      FixedRows = 2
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
      OnGetAlignment = grdMainGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #47588#51077#52376#47749
        #51008#54665#47749
        #44228#51340#48264#54840
        #50696#44552#51452
        #49569#44552#54869#51221#44552#50529
        #54633'  '#44228)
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
      FixedColWidth = 41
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
        41
        115
        96
        118
        80
        105
        573)
      RowHeights = (
        22
        22
        22
        22)
    end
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
    Left = 241
    Top = 477
  end
  object StringDS715: TfrxUserDataSet
    UserName = 'StringDS715'
    Left = 423
    Top = 436
  end
  object Report715: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41911.732860173610000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report715GetValue
    Left = 340
    Top = 436
    Datasets = <
      item
        DataSet = StringDS715
        DataSetName = 'StringDS715'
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
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 149.291338580000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 819.267716540000000000
          Top = 125.102350000000000000
          Width = 87.307079290000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 731.622047240000000000
          Top = 125.102350000000000000
          Width = 87.307079290000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 178.291338580000000000
          Top = 102.102350000000000000
          Width = 75.968489290000000000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 471.000000000000000000
          Top = 102.102350000000000000
          Width = 523.086614173228000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 102.094488190000000000
          Width = 38.173228350000000000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.779530000000000000
          Width = 1079.126470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49569#44552' '#54869#51221#44552#50529' '#54788#54889)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 73.921259840000000000
          Width = 421.795300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 814.803650000000000000
          Top = 48.354330710000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branch]')
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 814.803650000000000000
          Top = 73.921259840000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDate]')
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 253.944881890000000000
          Top = 102.102350000000000000
          Width = 128.881909290000000000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 382.968503940000000000
          Top = 102.102350000000000000
          Width = 88.440913150000000000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 4.157480310000000000
          Top = 117.937007870000000000
          Width = 31.370078740000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 476.811023620000000000
          Top = 105.826771650000000000
          Width = 512.787457720000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49569' '#44552' '#54869' '#51221' '#44552' '#50529)
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 182.070866140000000000
          Top = 117.937007870000000000
          Width = 68.031481420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51008#54665#47749)
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 257.858267720000000000
          Top = 117.937007870000000000
          Width = 120.944901420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44228#51340#48264#54840)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 385.881889760000000000
          Top = 117.937007870000000000
          Width = 83.149601420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #50696#44552#51452)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 48.354330710000000000
          Width = 421.795300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Shape36: TfrxShapeView
          AllowVectorExport = True
          Left = 38.929133860000000000
          Top = 102.102350000000000000
          Width = 139.464554720000000000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 42.220472440000000000
          Top = 117.937007870000000000
          Width = 132.283454800000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#52376#47749)
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 994.000000000000000000
          Top = 102.102350000000000000
          Width = 91.086609290000000000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 471.000000000000000000
          Top = 125.102350000000000000
          Width = 87.307079290000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 474.913385830000000000
          Top = 128.881889760000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45432#50896#47928#44256)
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 645.000000000000000000
          Top = 125.102350000000000000
          Width = 87.307079290000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 558.000000000000000000
          Top = 125.102350000000000000
          Width = 87.307079290000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 907.000000000000000000
          Top = 125.102350000000000000
          Width = 87.307079290000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 562.000000000000000000
          Top = 128.881889760000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45432#50896#47928#44396)
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 649.000000000000000000
          Top = 128.881889760000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #50672#49888#45236#47928#44256)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 736.000000000000000000
          Top = 128.881889760000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51473#44228#51216)
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 823.000000000000000000
          Top = 128.881889760000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45432#50896'5'#47588#51109)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 911.000000000000000000
          Top = 128.881889760000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49888#52492#51216)
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 998.000000000000000000
          Top = 117.937007870000000000
          Width = 83.149601420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633#44228)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 230.551330000000000000
        Width = 1084.725110000000000000
        DataSet = StringDS715
        DataSetName = 'StringDS715'
        RowCount = 0
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 558.000000000000000000
          Top = 0.448670000000000000
          Width = 87.307079290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 471.000000000000000000
          Top = 0.448670000000000000
          Width = 87.307079290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 382.968503940000000000
          Top = 0.448670000000000000
          Width = 88.440913150000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 253.944881890000000000
          Top = 0.448670000000000000
          Width = 128.881909290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 178.291338580000000000
          Top = 0.377952760000000000
          Width = 75.968489290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 0.448670000000000000
          Width = 38.173228350000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 4.157480310000000000
          Top = 3.889763780000000000
          Width = 31.370078740000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[no]')
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 257.858267720000000000
          Top = 3.889763780000000000
          Width = 120.944901420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[bankno]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 385.881889760000000000
          Top = 3.889763780000000000
          Width = 83.149601420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[bankname]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 474.913385830000000000
          Top = 3.889763780000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money1]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 562.000000000000000000
          Top = 3.889763780000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money2]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 182.070866140000000000
          Top = 3.889763780000000000
          Width = 68.031481420000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[bank]')
          ParentFont = False
          WordWrap = False
        end
        object Shape37: TfrxShapeView
          AllowVectorExport = True
          Left = 38.929133860000000000
          Top = 0.377952760000000000
          Width = 139.464554720000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 42.220472440000000000
          Top = 3.889763780000000000
          Width = 132.283454800000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[name]')
          WordWrap = False
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 645.000000000000000000
          Top = 0.448670000000000000
          Width = 87.307079290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 649.000000000000000000
          Top = 3.889763780000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money3]')
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 731.622047240000000000
          Top = 0.448670000000000000
          Width = 87.307079290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 819.267716540000000000
          Top = 0.448670000000000000
          Width = 87.307079290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 907.000000000000000000
          Top = 0.448670000000000000
          Width = 87.307079290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 994.000000000000000000
          Top = 0.448670000000000000
          Width = 91.086609290000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 736.000000000000000000
          Top = 3.889763780000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money4]')
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 823.000000000000000000
          Top = 3.889763780000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money5]')
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 911.000000000000000000
          Top = 3.889763780000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money6]')
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 998.000000000000000000
          Top = 3.889763780000000000
          Width = 83.149601420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money7]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 49.984230000000000000
        Top = 313.700990000000000000
        Width = 1084.725110000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 973.882500000000000000
          Top = 24.000000000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
        end
        object Shape17: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 0.377952760000000000
          Width = 470.173228346456700000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 4.645669290000000000
          Width = 462.283054490000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633'          '#44228)
        end
        object Shape28: TfrxShapeView
          AllowVectorExport = True
          Left = 471.000000000000000000
          Top = 0.377952760000000000
          Width = 87.307079290000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape31: TfrxShapeView
          AllowVectorExport = True
          Left = 558.000000000000000000
          Top = 0.377952760000000000
          Width = 87.307079290000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 474.913385830000000000
          Top = 4.645669290000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney1]')
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 562.000000000000000000
          Top = 4.645669290000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney2]')
        end
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 645.000000000000000000
          Top = 0.377952760000000000
          Width = 87.307079290000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 649.000000000000000000
          Top = 4.645669290000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney3]')
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 731.622047240000000000
          Top = 0.377952760000000000
          Width = 87.307079290000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 819.267716540000000000
          Top = 0.377952760000000000
          Width = 87.307079290000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape25: TfrxShapeView
          AllowVectorExport = True
          Left = 907.000000000000000000
          Top = 0.377952760000000000
          Width = 87.307079290000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape27: TfrxShapeView
          AllowVectorExport = True
          Left = 994.000000000000000000
          Top = 0.377952760000000000
          Width = 91.086609290000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 736.000000000000000000
          Top = 4.645669290000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney4]')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 823.000000000000000000
          Top = 4.645669290000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney5]')
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 911.000000000000000000
          Top = 4.645669290000000000
          Width = 79.370071420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney6]')
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 998.000000000000000000
          Top = 4.645669290000000000
          Width = 83.149601420000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney7]')
        end
      end
    end
  end
end

object BM651: TBM651
  Left = 0
  Top = 0
  Caption = #47588#51077#52376#48324' '#54032#47588#54788#54889'II (BM651.T.4111)'
  ClientHeight = 697
  ClientWidth = 1090
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDesktopCenter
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
    Width = 1090
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 24
    ExplicitWidth = 918
  end
  object Label23: TLabel
    Left = 0
    Top = 645
    Width = 1090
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
    Width = 1090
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
    Width = 1090
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label52: TLabel
      Left = 656
      Top = 12
      Width = 90
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #54032#47588#51068#51088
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
    object Label34: TLabel
      Left = 440
      Top = 12
      Width = 90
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
    object Label2: TLabel
      Left = 850
      Top = 16
      Width = 11
      Height = 13
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
    end
    object btnFind: TLMDButton
      Left = 975
      Top = 6
      Width = 106
      Height = 33
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object dtpFromDate: TDateTimePicker
      Left = 748
      Top = 12
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object dtpToDate: TDateTimePicker
      Left = 866
      Top = 12
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 3
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object edtFindBizName: TEdit
      Left = 532
      Top = 12
      Width = 120
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object cmbbxBranch: TComboBox
      Left = 190
      Top = 12
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyPress = edtFindBizNameKeyPress
    end
    object cmbbxKind1: TComboBox
      Left = 343
      Top = 12
      Width = 90
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 5
      OnKeyDown = FormKeyDown
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 1090
    Height = 596
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 1084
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
      Width = 1084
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
      Width = 1084
      Height = 569
      Cursor = crDefault
      Align = alClient
      ColCount = 21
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
      OnDblClickCell = grdMainDblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #51648#51216#47749
        #47588#51077#52376#47749
        #47588#51077#52376#53076#46300
        #54032#47588#45236#50669
        ''
        #54624#51064#44552#50529
        #49892#54032#47588#50529
        #47588#51077#44032#50529
        #50896#44032'(%)')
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
      FixedColWidth = 31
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
        31
        115
        170
        73
        60
        110
        110
        110
        117
        87
        77
        74
        64
        64
        64
        64
        64
        64
        64
        64
        64)
      RowHeights = (
        22
        22
        22
        22)
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 678
    Width = 1090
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
    Top = 648
    Width = 1090
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnClose: TLMDButton
      Left = 995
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
    object btnPrint: TLMDButton
      Left = 4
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
      TabOrder = 1
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 95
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
      TabOrder = 2
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 186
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
      TabOrder = 3
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetail2: TLMDButton
      Left = 789
      Top = 2
      Width = 100
      Height = 25
      Hint = ''
      Caption = #46020#49436#49345#49464#54788#54889
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnDetail2Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetail: TLMDButton
      Left = 892
      Top = 2
      Width = 100
      Height = 25
      Hint = ''
      Caption = #51204#54364#49345#49464#54788#54889
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnDetailClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object Report651: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 44006.519084826390000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report651GetValue
    Left = 472
    Top = 384
    Datasets = <
      item
        DataSet = StringDS651
        DataSetName = 'StringDS651'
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
        Height = 149.291338580000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 900.661417322834600000
          Top = 125.102350000000000000
          Width = 73.700787401574800000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 689.007874015748000000
          Top = 102.047244090000000000
          Width = 106.204724409448800000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 419.905511811023600000
          Top = 125.102350000000000000
          Width = 68.031496062992130000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 419.787401570000000000
          Top = 102.047244094488200000
          Width = 173.858257950000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 351.874015748031500000
          Top = 102.094488190000000000
          Width = 68.031496062992130000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 38.929133860000000000
          Top = 102.094488190000000000
          Width = 89.952755905511810000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952755905511800
          Top = 102.094488190000000000
          Width = 38.173228346456690000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.779530000000000000
          Width = 1043.150280000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#52376#48324' '#47588#51077#54788#54889)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 69.921259840000000000
          Width = 476.220780000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 776.803650000000000000
          Top = 45.354360000000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branch]')
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 776.803650000000000000
          Top = 70.031540000000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDate]')
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 795.212598425196900000
          Top = 102.047244090000000000
          Width = 106.204724409448800000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 487.937007874015700000
          Top = 125.047244090000000000
          Width = 106.204724409448800000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 594.141732283464600000
          Top = 102.047244090000000000
          Width = 94.866141732283460000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 4.157480314960630000
          Top = 117.937007870000000000
          Width = 31.370078740157480000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 42.708661420000000000
          Top = 117.937007870000000000
          Width = 83.149606299212600000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51648#51216#47749)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 356.787401574803200000
          Top = 117.937007870000000000
          Width = 56.692913385826770000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#52376#53076#46300)
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 424.811023620000000000
          Top = 105.826771650000000000
          Width = 164.787457720000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54032' '#47588' '#45236' '#50669)
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 422.929133858267700000
          Top = 128.881889760000000000
          Width = 61.606299212598430000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688' '#47049)
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 798.614173228346500000
          Top = 117.921259840000000000
          Width = 97.511811023622050000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#44032#50529)
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 492.094488188976400000
          Top = 128.881889760000000000
          Width = 98.267716535433070000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552'   '#50529)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 597.921259842519700000
          Top = 117.921259840000000000
          Width = 86.929133858267720000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54624#51064#44552#50529)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 694.299212598425200000
          Top = 117.921259840000000000
          Width = 94.488188976377950000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49892#54032#47588#50529)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 45.354330710000000000
          Width = 478.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 904.818897640000000000
          Top = 128.881889760000000000
          Width = 64.251968503937010000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51221#44032)
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 973.984251970000000000
          Top = 125.102350000000000000
          Width = 72.188976377952760000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 978.897637795275600000
          Top = 128.881889760000000000
          Width = 64.251968503937010000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54032#47588#44032)
        end
        object Shape27: TfrxShapeView
          AllowVectorExport = True
          Left = 901.000000000000000000
          Top = 102.102350000000000000
          Width = 145.133858267716500000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 906.023622050000000000
          Top = 105.826771650000000000
          Width = 135.307091500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #50896#44032'(%)')
        end
        object Shape36: TfrxShapeView
          AllowVectorExport = True
          Left = 128.881889760000000000
          Top = 102.102350000000000000
          Width = 222.992125980000000000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 134.173228350000000000
          Top = 117.921259840000000000
          Width = 211.653543310000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#52376#47749)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS651
        DataSetName = 'StringDS651'
        RowCount = 0
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 900.661417320000000000
          Top = 0.377952755905511800
          Width = 73.700787400000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 351.874015748031500000
          Top = 0.448670000000000000
          Width = 68.031496062992130000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 904.818897640000000000
          Top = 3.889763780000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[per1]')
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 795.212598425196900000
          Top = 0.448670000000000000
          Width = 106.204724409448800000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 689.007874015748000000
          Top = 0.448670000000000000
          Width = 106.204724409448800000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 594.141732283464600000
          Top = 0.448670000000000000
          Width = 94.866141732283460000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 487.937007874015700000
          Top = 0.448670000000000000
          Width = 106.204724409448800000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 419.905511811023600000
          Top = 0.377952760000000000
          Width = 68.031496062992130000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 356.787401570000000000
          Top = 3.889763780000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[bizcode]')
          WordWrap = False
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 38.929133860000000000
          Top = 0.377952760000000000
          Width = 89.952755905511810000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 42.708661420000000000
          Top = 3.779527560000000000
          Width = 83.149606299212600000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[branchname]')
          WordWrap = False
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952755905511800
          Top = 0.448670000000000000
          Width = 38.173228346456690000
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
          Left = 492.094488188976400000
          Top = 3.889763780000000000
          Width = 98.267716535433070000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money1]')
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 597.921259840000000000
          Top = 3.889763780000000000
          Width = 86.929133860000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money2]')
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 694.299212600000000000
          Top = 3.889763780000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money3]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 798.614173230000000000
          Top = 3.889763780000000000
          Width = 97.511811020000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money4]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 422.929133858267700000
          Top = 3.889763780000000000
          Width = 61.606299212598430000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ea1]')
          WordWrap = False
        end
        object Shape37: TfrxShapeView
          AllowVectorExport = True
          Left = 128.881889760000000000
          Top = 0.377952760000000000
          Width = 222.992125984252000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 134.173228346456700000
          Top = 3.779527560000000000
          Width = 211.653543307086600000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[bizname]')
          WordWrap = False
        end
        object Shape38: TfrxShapeView
          AllowVectorExport = True
          Left = 973.984251970000000000
          Top = 0.377952755905511800
          Width = 72.188976380000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 978.897637800000000000
          Top = 3.779530000000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[per2]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 68.881880000000000000
        Top = 313.700990000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 935.882500000000000000
          Top = 48.000000000000000000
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
          Width = 419.149577010000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 22.677165354330710000
          Width = 419.149577010000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 419.905511811023600000
          Top = 0.377952760000000000
          Width = 68.031496062992130000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 487.937007874015700000
          Top = 0.377952760000000000
          Width = 106.204724409448800000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 419.905511811023600000
          Top = 22.677165350000000000
          Width = 68.031496062992130000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape25: TfrxShapeView
          AllowVectorExport = True
          Left = 487.937007874015700000
          Top = 22.677165350000000000
          Width = 106.204724409448800000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 2.645669290000000000
          Width = 403.488064490000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49548'          '#44228)
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 26.834645670000000000
          Width = 403.488064490000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45572'          '#44228)
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 422.929133860000000000
          Top = 2.645669290000000000
          Width = 61.606299210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney1]')
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 422.929133860000000000
          Top = 26.834645670000000000
          Width = 61.606299210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney1]')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 492.094488190000000000
          Top = 2.645669290000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney2]')
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 492.094488190000000000
          Top = 26.834645670000000000
          Width = 98.267716540000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney2]')
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 689.007874015748000000
          Top = 0.377952760000000000
          Width = 106.204724409448800000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 594.141732283464600000
          Top = 22.677165350000000000
          Width = 94.866141732283460000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape28: TfrxShapeView
          AllowVectorExport = True
          Left = 594.141732283464600000
          Top = 0.377952760000000000
          Width = 94.866141732283460000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape30: TfrxShapeView
          AllowVectorExport = True
          Left = 689.007874015748000000
          Top = 22.677165350000000000
          Width = 106.204724409448800000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape31: TfrxShapeView
          AllowVectorExport = True
          Left = 795.212598425196900000
          Top = 0.377952760000000000
          Width = 106.204724409448800000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape33: TfrxShapeView
          AllowVectorExport = True
          Left = 900.661417320000000000
          Top = 0.377952760000000000
          Width = 73.700787400000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape34: TfrxShapeView
          AllowVectorExport = True
          Left = 795.212598425196900000
          Top = 22.677165350000000000
          Width = 106.204724409448800000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape35: TfrxShapeView
          AllowVectorExport = True
          Left = 900.661417320000000000
          Top = 22.677165350000000000
          Width = 73.700787400000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 597.921259840000000000
          Top = 2.645669290000000000
          Width = 86.929133860000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney3]')
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 597.921259840000000000
          Top = 26.834645670000000000
          Width = 86.929133860000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney3]')
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 694.299212600000000000
          Top = 2.645669290000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney4]')
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 694.299212600000000000
          Top = 26.834645670000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney4]')
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 798.614173230000000000
          Top = 2.645669290000000000
          Width = 97.511811020000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney5]')
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 798.614173230000000000
          Top = 26.834645670000000000
          Width = 97.511811020000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[tmoney5]')
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 904.818897640000000000
          Top = 2.645669290000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[smoney6]')
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 904.818897640000000000
          Top = 26.834645670000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[tmoney6]')
        end
        object Shape39: TfrxShapeView
          AllowVectorExport = True
          Left = 973.984251970000000000
          Top = 0.377952755905511800
          Width = 72.188976380000000000
          Height = 22.677165354330710000
          Frame.Typ = []
        end
        object Shape40: TfrxShapeView
          AllowVectorExport = True
          Left = 973.984251970000000000
          Top = 22.677165354330710000
          Width = 72.188976380000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 978.897637800000000000
          Top = 2.645669290000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[smoney7]')
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 978.897637800000000000
          Top = 26.834645670000000000
          Width = 64.251968500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[tmoney7]')
        end
      end
    end
  end
  object StringDS651: TfrxUserDataSet
    UserName = 'StringDS651'
    Left = 559
    Top = 384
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
    Left = 769
    Top = 389
  end
end

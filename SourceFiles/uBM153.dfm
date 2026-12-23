object BM153: TBM153
  Left = 0
  Top = 0
  Caption = #48516#47448#48324' '#54032#47588#54788#54889' (BM153.T.4103)'
  ClientHeight = 743
  ClientWidth = 1100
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
    Width = 1100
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
    Top = 691
    Width = 1100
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
    Width = 1100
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
    Width = 1100
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 11
      Top = 9
      Width = 114
      Height = 20
      Caption = #8857#48516#47448#48324#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label52: TLabel
      Left = 406
      Top = 12
      Width = 80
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
      Left = 590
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
    end
    object Label9: TLabel
      Left = 712
      Top = 12
      Width = 80
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #45824#48708#44592#44036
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
    object Label10: TLabel
      Left = 896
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
    end
    object btnFind: TLMDButton
      Left = 1015
      Top = 5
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
      TabOrder = 6
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object dtpFromDate1: TDateTimePicker
      Left = 488
      Top = 12
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object dtpToDate1: TDateTimePicker
      Left = 603
      Top = 12
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 3
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object cmbbxBranch: TComboBox
      Left = 204
      Top = 12
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyPress = edtFindPubNameKeyPress
    end
    object dtpFromDate2: TDateTimePicker
      Left = 794
      Top = 12
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 4
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object dtpToDate2: TDateTimePicker
      Left = 909
      Top = 12
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 5
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object cmbbxKind: TComboBox
      Left = 355
      Top = 12
      Width = 47
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyPress = edtFindPubNameKeyPress
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 1100
    Height = 642
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 1094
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
      Width = 1094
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
      Width = 1094
      Height = 615
      Cursor = crDefault
      Align = alClient
      ColCount = 11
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
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goColSizing, goRowSelect]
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
        #53076#46300
        #45824#48516#47448
        #49688#47049
        ''
        ''
        #44552#50529
        ''
        ''
        ''
        #54032#47588#48708'(%)')
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 10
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
      FixedColWidth = 34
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
        34
        253
        79
        70
        83
        117
        109
        100
        89
        75
        83)
      RowHeights = (
        22
        22
        22
        22)
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 724
    Width = 1100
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
    Top = 694
    Width = 1100
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnClose: TLMDButton
      Left = 1010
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
      TabOrder = 1
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 93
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
      TabOrder = 2
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 182
      Top = 2
      Width = 85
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
    object btnDetail: TLMDButton
      Left = 924
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #49345#49464#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnDetailClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object Report153: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41792.804610891200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report153GetValue
    Left = 84
    Top = 340
    Datasets = <
      item
        DataSet = StringDS153
        DataSetName = 'StringDS153'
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
        Height = 147.401670000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 102.102350000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 991.000000000000000000
          Top = 125.102350000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 125.102350000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 893.000000000000000000
          Top = 125.102350000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 787.000000000000000000
          Top = 125.102350000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 685.000000000000000000
          Top = 102.102350000000000000
          Width = 257.008040000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape17: TfrxShapeView
          AllowVectorExport = True
          Left = 685.000000000000000000
          Top = 125.102350000000000000
          Width = 102.047310000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 632.000000000000000000
          Top = 125.102350000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 579.000000000000000000
          Top = 125.102350000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 519.000000000000000000
          Top = 125.102350000000000000
          Width = 60.472443390000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 519.000000000000000000
          Top = 102.102350000000000000
          Width = 166.299283390000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 306.000000000000000000
          Top = 102.094488190000000000
          Width = 212.889920000000000000
          Height = 45.732283460000000000
          Frame.Typ = []
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 166.000000000000000000
          Top = 102.094488190000000000
          Width = 139.842610000000000000
          Height = 45.732283460000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 49.000000000000000000
          Top = 102.094488190000000000
          Width = 117.165430000000000000
          Height = 45.732283460000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Top = 102.094488190000000000
          Width = 49.133890000000000000
          Height = 45.732283460000000000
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
            #48516#47448#48324' '#54032#47588#54788#54889)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.645669290000000000
          Top = 115.653543310000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44396#48516)
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 52.488188980000000000
          Top = 115.653543310000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824#48516#47448#47749)
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 169.165354330000000000
          Top = 115.653543310000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51473#48516#47448#47749)
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 309.118110240000000000
          Top = 115.653543310000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49548#48516#47448#47749)
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 521.693260000000000000
          Top = 105.590600000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688#47049#54788#54889)
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 944.528140000000000000
          Top = 105.811070000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54032#47588#48708'(%)')
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 523.244094490000000000
          Top = 127.748031500000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51312#54924)
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 582.669291340000000000
          Top = 127.748031500000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824#48708)
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 636.338582680000000000
          Top = 127.748031500000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51613#44048)
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 688.385826770000000000
          Top = 127.748031500000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51312#54924)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 791.409448820000000000
          Top = 127.748031500000000000
          Width = 98.267718980000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824#48708)
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 896.433070870000000000
          Top = 127.748031500000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51613#44048)
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 945.543307090000000000
          Top = 127.748031500000000000
          Width = 41.574798270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688#47049)
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 993.590551180000000000
          Top = 127.748031500000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552#50529)
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 45.354360000000000000
          Width = 487.559370000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[date1]')
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = -1.000000000000000000
          Top = 69.031540000000000000
          Width = 487.559370000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[date2]')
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
            '[pdate]')
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 689.000000000000000000
          Top = 106.102350000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552#50529#54788#54889)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS153
        DataSetName = 'StringDS153'
        RowCount = 0
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 166.000000000000000000
          Top = 0.669140000000000000
          Width = 139.842610000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 991.000000000000000000
          Top = 0.669140000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 0.669140000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 893.000000000000000000
          Top = 0.669140000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 787.000000000000000000
          Top = 0.669140000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 685.000000000000000000
          Top = 0.669140000000000000
          Width = 102.047310000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 632.000000000000000000
          Top = 0.669140000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 579.000000000000000000
          Top = 0.669140000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 519.000000000000000000
          Top = 0.669140000000000000
          Width = 60.472443390000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 306.000000000000000000
          Top = 0.669140000000000000
          Width = 212.889920000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 49.000000000000000000
          Top = 0.669140000000000000
          Width = 117.165430000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = 0.669140000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 2.779530000000000000
          Top = 3.023622050000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind]')
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 52.354360000000000000
          Top = 3.023622050000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[oncate1_name]')
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 169.299320000000000000
          Top = 3.023622050000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[oncate2_name]')
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 310.118110240000000000
          Top = 3.023622050000000000
          Width = 204.094480870000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[oncate3_name]')
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 522.244094490000000000
          Top = 3.023622050000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[quty1]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 581.669291340000000000
          Top = 3.023622050000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[quty2]')
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 635.338582680000000000
          Top = 3.023622050000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[quty3]')
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 688.385826770000000000
          Top = 3.023622050000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money1]')
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 790.409448820000000000
          Top = 3.023622050000000000
          Width = 98.267718980000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money2]')
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 896.433070870000000000
          Top = 3.023622050000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[money3]')
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 944.543307090000000000
          Top = 3.023622050000000000
          Width = 41.574798270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[rate1]')
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 993.590551180000000000
          Top = 3.023622050000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[rate2]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 944.882500000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 1046.929810000000000000
        object Shape25: TfrxShapeView
          AllowVectorExport = True
          Left = 991.000000000000000000
          Top = 1.078540000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape27: TfrxShapeView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 1.078540000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape28: TfrxShapeView
          AllowVectorExport = True
          Left = 893.000000000000000000
          Top = 1.078540000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape30: TfrxShapeView
          AllowVectorExport = True
          Left = 787.000000000000000000
          Top = 1.078540000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape31: TfrxShapeView
          AllowVectorExport = True
          Left = 685.000000000000000000
          Top = 1.078540000000000000
          Width = 102.047310000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape33: TfrxShapeView
          AllowVectorExport = True
          Left = 632.000000000000000000
          Top = 1.078540000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape34: TfrxShapeView
          AllowVectorExport = True
          Left = 579.000000000000000000
          Top = 1.078540000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape35: TfrxShapeView
          AllowVectorExport = True
          Left = 519.000000000000000000
          Top = 1.078540000000000000
          Width = 60.472443390000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape36: TfrxShapeView
          AllowVectorExport = True
          Top = 1.078540000000000000
          Width = 518.889920000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 297.118110240000000000
          Top = 4.157480310000000000
          Width = 215.433070870000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633'     '#44228)
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 522.244094490000000000
          Top = 4.157480310000000000
          Width = 52.913388270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumquty1]')
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 581.669291340000000000
          Top = 4.157480310000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumquty2]')
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 636.338582680000000000
          Top = 4.157480310000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumquty3]')
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 688.385826770000000000
          Top = 4.157480310000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney1]')
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 790.409448820000000000
          Top = 4.157480310000000000
          Width = 98.267718980000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney2]')
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 993.590551180000000000
          Top = 4.157480310000000000
          Width = 45.354328270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumrate2]')
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 896.433070870000000000
          Top = 4.157480310000000000
          Width = 41.574803150000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney3]')
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 944.543307090000000000
          Top = 4.157480310000000000
          Width = 41.574798270000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumrate1]')
        end
      end
    end
  end
  object StringDS153: TfrxUserDataSet
    UserName = 'StringDS153'
    Left = 203
    Top = 349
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
    Left = 199
    Top = 253
  end
end

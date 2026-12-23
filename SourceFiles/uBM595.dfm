object BM595: TBM595
  Left = 0
  Top = 0
  Caption = #48288#49828#53944#44144#47000#54788#54889'-'#47588#51077#52376#48324' (BM595.T.4515)'
  ClientHeight = 583
  ClientWidth = 1030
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
  object Label23: TLabel
    Left = 0
    Top = 531
    Width = 1030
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
    Width = 1030
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1030
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -8
    ExplicitWidth = 884
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1030
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label52: TLabel
      Left = 286
      Top = 10
      Width = 80
      Height = 25
      Alignment = taCenter
      AutoSize = False
      Caption = #51312#54924#44592#44036
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label2: TLabel
      Left = 467
      Top = 13
      Width = 11
      Height = 21
      AutoSize = False
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label4: TLabel
      Left = 762
      Top = 12
      Width = 11
      Height = 21
      AutoSize = False
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 582
      Top = 10
      Width = 80
      Height = 25
      Alignment = taCenter
      AutoSize = False
      Caption = #48708#44368#44592#44036
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object btnFind: TLMDButton
      Left = 8
      Top = 3
      Width = 90
      Height = 37
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object dtpFromDate1: TDateTimePicker
      Left = 369
      Top = 12
      Width = 95
      Height = 21
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 3
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object dtpToDate1: TDateTimePicker
      Left = 480
      Top = 12
      Width = 95
      Height = 21
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 4
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object cmbbxBranch: TComboBox
      Left = 104
      Top = 12
      Width = 110
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object cmbbxKind: TComboBox
      Left = 220
      Top = 12
      Width = 60
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
      Items.Strings = (
        #51204#52404
        #51068#48152
        #53945#54032)
    end
    object dtpFromDate2: TDateTimePicker
      Left = 665
      Top = 12
      Width = 95
      Height = 21
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 5
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object dtpToDate2: TDateTimePicker
      Left = 775
      Top = 12
      Width = 95
      Height = 21
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 6
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object cmbbxSortKind: TComboBox
      Left = 880
      Top = 12
      Width = 110
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
      Items.Strings = (
        #47588#52636#44552#50529#49692
        #49892#47588#52636#44552#50529#49692
        #47588#51077#52376#47749#49692)
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 1030
    Height = 482
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 1024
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
      Width = 1024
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
      Width = 1024
      Height = 455
      Cursor = crDefault
      Align = alClient
      ColCount = 13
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
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #47588#51077#52376#47749
        #51312' '#54924' '#44592' '#44036
        ''
        ''
        ''
        ''
        #45824' '#48708' '#44592' '#44036
        ''
        ''
        ''
        #51613#44048
        '')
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
      FixedColWidth = 38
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
        38
        175
        56
        96
        47
        96
        46
        98
        47
        97
        49
        72
        81)
      RowHeights = (
        22
        22
        22
        22)
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 564
    Width = 1030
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
    Top = 534
    Width = 1030
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnClose: TLMDButton
      Left = 8
      Top = 2
      Width = 90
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
    object btnExcel: TLMDButton
      Left = 102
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
      TabOrder = 1
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPrint: TLMDButton
      Left = 306
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #51064#49604
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Visible = False
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 397
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #48120#47532#48372#44592
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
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
    Left = 147
    Top = 373
  end
  object Report595: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41893.437878750000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report595GetValue
    Left = 140
    Top = 296
    Datasets = <
      item
        DataSet = StringDS595
        DataSetName = 'StringDS595'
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
        Height = 149.669291340000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 758.944881890000000000
          Top = 126.102350000000000000
          Width = 40.818885430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 653.874015750000000000
          Top = 126.102350000000000000
          Width = 105.070895430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 613.086614170000000000
          Top = 126.102350000000000000
          Width = 40.818885430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 466.850393700000000000
          Top = 126.102350000000000000
          Width = 40.818885430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 362.157480310000000000
          Top = 126.102350000000000000
          Width = 105.070895430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 653.874015750000000000
          Top = 102.047244090000000000
          Width = 292.157480314960600000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 302.000000000000000000
          Top = 102.047244090000000000
          Width = 351.874015748031500000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 56.968503940000000000
          Top = 102.094488190000000000
          Width = 244.913373620000000000
          Height = 47.622047240000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 102.094488190000000000
          Width = 56.692901180000000000
          Height = 47.622047240000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 0.779530000000000000
          Width = 1044.110236220000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #48288#49828#53944' '#44144#47000#54788#54889' - '#47588#51077#52376#48324)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 76.921259840000000000
          Width = 438.331170000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 771.803650000000000000
          Top = 53.011804920000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branch]')
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 771.803650000000000000
          Top = 76.921259840000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDate]')
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 3.267716540000000000
          Top = 118.826771650000000000
          Width = 50.267701890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 59.992125980000000000
          Top = 118.826771650000000000
          Width = 237.354313620000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#52376#47749)
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 471.007874020000000000
          Top = 130.771653540000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 364.937007870000000000
          Top = 130.771653540000000000
          Width = 98.267748270000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#52636#44552#50529)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 617.488188980000000000
          Top = 130.771653540000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 658.031496060000000000
          Top = 130.771653540000000000
          Width = 97.511835430000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#52636#44552#50529)
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 946.000000000000000000
          Top = 102.047244090000000000
          Width = 100.535445280000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 762.968503940000000000
          Top = 130.771653540000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 508.015748030000000000
          Top = 126.102350000000000000
          Width = 105.070895430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 511.173228350000000000
          Top = 130.771653540000000000
          Width = 98.267748270000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49892#47588#52636#50529)
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 306.000000000000000000
          Top = 106.102350000000000000
          Width = 343.937176300000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51312#54924#44592#44036)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 658.031496060000000000
          Top = 106.102350000000000000
          Width = 283.464696300000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824#48708#44592#44036)
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 951.000000000000000000
          Top = 106.102350000000000000
          Width = 90.708666300000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51613#44048)
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 126.102350000000000000
          Width = 105.070895430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape25: TfrxShapeView
          AllowVectorExport = True
          Left = 905.000000000000000000
          Top = 126.102350000000000000
          Width = 40.818885430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape27: TfrxShapeView
          AllowVectorExport = True
          Left = 946.000000000000000000
          Top = 126.102350000000000000
          Width = 48.377945430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape28: TfrxShapeView
          AllowVectorExport = True
          Left = 994.000000000000000000
          Top = 126.102350000000000000
          Width = 52.913385830000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 804.000000000000000000
          Top = 130.771653540000000000
          Width = 96.842539210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49892#47588#52636#50529)
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 909.000000000000000000
          Top = 130.771653540000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 950.000000000000000000
          Top = 130.771653540000000000
          Width = 40.149589210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#52636)
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 998.000000000000000000
          Top = 130.771653540000000000
          Width = 43.929119210000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49892#47588#52636)
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 53.011804920000000000
          Width = 438.331170000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 30.102350000000000000
          Width = 438.331170000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind0]')
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 302.000000000000000000
          Top = 126.102350000000000000
          Width = 59.716535430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 305.000000000000000000
          Top = 130.771653540000000000
          Width = 52.913388270000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688#47049)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS595
        DataSetName = 'StringDS595'
        RowCount = 0
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 758.944881890000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 653.874015750000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 613.086614170000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 508.015748030000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 466.850393700000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 362.157480310000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 56.968503940000000000
          Top = 0.377952760000000000
          Width = 244.913373620000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 0.377952760000000000
          Width = 56.692901180000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape30: TfrxShapeView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 905.000000000000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape34: TfrxShapeView
          AllowVectorExport = True
          Left = 946.000000000000000000
          Top = 0.377952760000000000
          Width = 48.377945430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape35: TfrxShapeView
          AllowVectorExport = True
          Left = 994.000000000000000000
          Top = 0.377952760000000000
          Width = 52.913385830000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 3.267716540000000000
          Top = 3.448670000000000000
          Width = 50.267701890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[no]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 59.992125980000000000
          Top = 3.448670000000000000
          Width = 237.354313620000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[name]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 364.937007870000000000
          Top = 3.448670000000000000
          Width = 98.267748270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[m1]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 471.007874020000000000
          Top = 3.448670000000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[p1]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 511.173228350000000000
          Top = 3.448670000000000000
          Width = 98.267748270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[m2]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 617.488188980000000000
          Top = 3.448670000000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[p2]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 658.031496060000000000
          Top = 3.448670000000000000
          Width = 97.511835430000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[m3]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 762.968503940000000000
          Top = 3.448670000000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[p3]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 804.000000000000000000
          Top = 3.448670000000000000
          Width = 96.842539210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[m4]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 909.000000000000000000
          Top = 3.448670000000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[p4]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 950.000000000000000000
          Top = 3.448670000000000000
          Width = 40.149589210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[b1]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 998.000000000000000000
          Top = 3.448670000000000000
          Width = 43.929119210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[b2]')
          ParentFont = False
        end
        object Shape36: TfrxShapeView
          AllowVectorExport = True
          Left = 302.000000000000000000
          Top = 0.377952760000000000
          Width = 59.716535430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 305.000000000000000000
          Top = 3.448670000000000000
          Width = 52.913388270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ea]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 46.204700000000000000
        Top = 313.700990000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 936.882500000000000000
          Top = 27.000000000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
        end
        object Shape17: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 0.377952760000000000
          Width = 301.984251970000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 4.535433070000000000
          Width = 295.661534490000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633'          '#44228)
        end
        object Shape31: TfrxShapeView
          AllowVectorExport = True
          Left = 362.157480310000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape33: TfrxShapeView
          AllowVectorExport = True
          Left = 466.850393700000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 508.015748030000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 613.086614170000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 653.874015750000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 758.944881890000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape38: TfrxShapeView
          AllowVectorExport = True
          Left = 800.000000000000000000
          Top = 0.377952760000000000
          Width = 105.070895430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape39: TfrxShapeView
          AllowVectorExport = True
          Left = 905.000000000000000000
          Top = 0.377952760000000000
          Width = 40.818885430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape40: TfrxShapeView
          AllowVectorExport = True
          Left = 946.000000000000000000
          Top = 0.377952760000000000
          Width = 48.377945430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape41: TfrxShapeView
          AllowVectorExport = True
          Left = 994.000000000000000000
          Top = 0.377952760000000000
          Width = 52.913385830000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 364.937007870000000000
          Top = 4.535433070000000000
          Width = 98.267748270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sm1]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 471.007874020000000000
          Top = 4.535433070000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sp1]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 511.173228350000000000
          Top = 4.535433070000000000
          Width = 98.267748270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sm2]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 617.488188980000000000
          Top = 4.535433070000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sp2]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 658.031496060000000000
          Top = 4.535433070000000000
          Width = 97.511835430000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sm3]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 762.968503940000000000
          Top = 4.535433070000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sp3]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 804.000000000000000000
          Top = 4.535433070000000000
          Width = 96.842539210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sm4]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 909.000000000000000000
          Top = 4.535433070000000000
          Width = 32.590529210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sp4]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 950.000000000000000000
          Top = 4.535433070000000000
          Width = 40.149589210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sb1]')
          ParentFont = False
        end
        object Shape37: TfrxShapeView
          AllowVectorExport = True
          Left = 302.000000000000000000
          Top = 0.377952760000000000
          Width = 59.716535430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 305.000000000000000000
          Top = 3.299010000000000000
          Width = 52.913388270000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sea]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 998.000000000000000000
          Top = 4.535433070000000000
          Width = 43.929119210000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sb2]')
          ParentFont = False
        end
      end
    end
  end
  object StringDS595: TfrxUserDataSet
    UserName = 'StringDS595'
    Left = 227
    Top = 296
  end
end

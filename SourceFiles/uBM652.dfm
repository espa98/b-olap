object BM652: TBM652
  Left = 0
  Top = 0
  Caption = #47588#51077#52376#48324' '#49345#49464#54788#54889' (BM652.T.4111)'
  ClientHeight = 616
  ClientWidth = 1114
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1114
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
    Top = 564
    Width = 1114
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
    Width = 1114
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object DetailPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 1114
    Height = 515
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    Color = clAppWorkSpace
    TabOrder = 3
    object Label4: TLabel
      Left = 3
      Top = 21
      Width = 1108
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = -9
      ExplicitTop = 12
    end
    object Label44: TLabel
      Left = 3
      Top = 271
      Width = 1108
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#52636#54032#49324#48324#47785#47197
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
      ExplicitTop = 236
      ExplicitWidth = 655
    end
    object Label6: TLabel
      Left = 3
      Top = 3
      Width = 1108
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
      ExplicitLeft = 0
      ExplicitTop = -7
    end
    object Label7: TLabel
      Left = 3
      Top = 268
      Width = 1108
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitTop = 221
    end
    object Label8: TLabel
      Left = 3
      Top = 289
      Width = 1108
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitTop = 227
      ExplicitWidth = 655
    end
    object grdDetail: TAdvStringGrid
      Left = 3
      Top = 292
      Width = 1108
      Height = 220
      Cursor = crDefault
      Align = alClient
      ColCount = 9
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
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdDetailGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #52636#54032#49324#47749
        #52636#54032#49324#53076#46300
        #54032#47588#45236#50669
        ''
        #54624#51064#44552#50529
        #49892#54032#47588#50529
        #47588#51077#44032#50529
        '')
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 8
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
        200
        95
        80
        120
        120
        120
        120
        210)
      RowHeights = (
        22
        22
        22
        22)
    end
    object grdDetail2: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 1108
      Height = 244
      Cursor = crDefault
      Align = alTop
      ColCount = 10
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
      TabOrder = 1
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdDetail2GetAlignment
      OnGetFormat = grdDetail2GetFormat
      OnClickSort = grdDetail2ClickSort
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #52636#54032#49324#47749
        #46020#49436#47749
        #51200#51088#47749
        #51221#44032
        #54032#47588#45236#50669
        ''
        #54624#51064#44552#50529
        #49892#54032#47588#50529
        #47588#51077#44032#50529)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 9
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
      SortSettings.Column = 2
      SortSettings.Show = True
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        31
        140
        326
        129
        52
        50
        90
        90
        90
        108)
      RowHeights = (
        22
        22
        22
        22)
    end
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1114
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 11
      Top = 9
      Width = 171
      Height = 20
      Caption = #8857#47588#51077#52376#48324#49345#49464#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label52: TLabel
      Left = 721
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
      Left = 505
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
      Left = 915
      Top = 16
      Width = 11
      Height = 13
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnFind: TLMDButton
      Left = 1032
      Top = 7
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
      TabOrder = 4
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object dtpFromDate: TDateTimePicker
      Left = 813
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
      Left = 926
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
      Left = 597
      Top = 12
      Width = 120
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object cmbbxBranch: TComboBox
      Left = 353
      Top = 12
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyPress = edtFindBizNameKeyPress
    end
    object edtFindBizCode: TEdit
      Left = 636
      Top = 12
      Width = 53
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 5
      Visible = False
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 597
    Width = 1114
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
    Top = 567
    Width = 1114
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 1
    object btnClose: TLMDButton
      Left = 1025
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
  end
  object Report652: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41849.624526273150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 336
    Top = 196
    Datasets = <
      item
        DataSet = StringDS652
        DataSetName = 'StringDS652'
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
          Left = 842.834645669291300000
          Top = 125.102350000000000000
          Width = 79.370078740157480000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 732.850393700000000000
          Top = 125.102350000000000000
          Width = 109.984251968503900000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 464.881889760000000000
          Top = 125.102350000000000000
          Width = 79.370078740000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 464.787401570000000000
          Top = 102.102350000000000000
          Width = 188.976377950000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 275.905511811023600000
          Top = 102.094488190000000000
          Width = 188.976377952755900000
          Height = 46.866141730000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 38.929133860000000000
          Top = 102.094488190000000000
          Width = 237.354330708661400000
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
            #47588#51077#52376#48324' '#51204#54364#48324' '#47588#51077#54788#54889)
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
          Left = 654.236220472440900000
          Top = 102.102350000000000000
          Width = 188.976377950000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 543.874015750000000000
          Top = 125.047244090000000000
          Width = 109.984251968503900000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 654.236220470000000000
          Top = 125.047244090000000000
          Width = 78.992125984251970000
          Height = 23.811023620000000000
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
          Width = 226.771653540000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#51068#51088)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 280.818897637795300000
          Top = 117.921259840000000000
          Width = 177.637795275590600000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#54364#51068#51088)
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 469.811023620000000000
          Top = 105.826771650000000000
          Width = 179.905577720000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #50948'     '#53441)
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 467.905511811023600000
          Top = 128.881889760000000000
          Width = 72.944881889763780000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688' '#47049)
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 661.370078740000000000
          Top = 105.826771653543300000
          Width = 176.881921500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588'     '#51208)
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 548.031496062992100000
          Top = 128.881889760000000000
          Width = 102.047244094488200000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552'   '#50529)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 656.881889763779500000
          Top = 128.881889760000000000
          Width = 71.811023622047240000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688' '#47049)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 737.385826771653500000
          Top = 128.881889760000000000
          Width = 102.047244094488200000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552'   '#50529)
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
          Left = 846.992125984252000000
          Top = 128.881889760000000000
          Width = 71.811023622047240000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688' '#47049)
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 921.826771650000000000
          Top = 125.102350000000000000
          Width = 124.724409450000000000
          Height = 23.811023622047240000
          Frame.Typ = []
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 925.984251968503900000
          Top = 128.881889760000000000
          Width = 117.165354330708700000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552'   '#50529)
        end
        object Shape27: TfrxShapeView
          AllowVectorExport = True
          Left = 843.000000000000000000
          Top = 102.102350000000000000
          Width = 204.094497950000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 849.023622050000000000
          Top = 105.826771653543300000
          Width = 192.000041500000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633'     '#44228)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS652
        DataSetName = 'StringDS652'
        RowCount = 0
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 921.826771650000000000
          Top = 0.377952755905511800
          Width = 124.724409450000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 275.905511811023600000
          Top = 0.448670000000000000
          Width = 188.976377952755900000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 925.984251968503900000
          Top = 3.889763780000000000
          Width = 117.165354330708700000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money3]')
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 842.834645669291300000
          Top = 0.448670000000000000
          Width = 79.370078740000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 732.850393700000000000
          Top = 0.448670000000000000
          Width = 109.984251968503900000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 654.236220470000000000
          Top = 0.448670000000000000
          Width = 78.992125984251970000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 543.874015750000000000
          Top = 0.448670000000000000
          Width = 109.984251968503900000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 464.881889760000000000
          Top = 0.377952755905511800
          Width = 79.370078740000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 280.818897640000000000
          Top = 3.889763780000000000
          Width = 177.637795280000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[chitdate]')
          WordWrap = False
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 38.929133860000000000
          Top = 0.448670000000000000
          Width = 237.354330708661400000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 42.708661420000000000
          Top = 3.889763780000000000
          Width = 226.771653540000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[regdate]')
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
          Left = 548.031496062992100000
          Top = 3.889763780000000000
          Width = 102.047244094488200000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money1]')
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 656.881889763779500000
          Top = 3.889763780000000000
          Width = 71.811023622047240000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ea2]')
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 737.385826771653500000
          Top = 3.889763780000000000
          Width = 102.047244094488200000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money2]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 846.992125984252000000
          Top = 3.889763780000000000
          Width = 71.811023622047240000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ea3]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 467.905511811023600000
          Top = 3.889763780000000000
          Width = 72.944881889763780000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ea1]')
          WordWrap = False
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
          Width = 464.503937007874000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 22.677165350000000000
          Width = 464.503937010000000000
          Height = 22.677165354330710000
          Frame.Typ = []
        end
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 464.881889760000000000
          Top = 0.377952760000000000
          Width = 79.370078740000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 543.874015750000000000
          Top = 0.377952760000000000
          Width = 109.984251968503900000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 464.881889760000000000
          Top = 22.677165350000000000
          Width = 79.370078740000000000
          Height = 22.677165354330710000
          Frame.Typ = []
        end
        object Shape25: TfrxShapeView
          AllowVectorExport = True
          Left = 543.874015750000000000
          Top = 22.677165350000000000
          Width = 109.984251968503900000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 2.645669291338583000
          Width = 437.503834490000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49548'          '#44228)
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 5.000000000000000000
          Top = 26.834645669291340000
          Width = 437.503834490000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45572'          '#44228)
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 467.905511810000000000
          Top = 2.645669290000000000
          Width = 72.944881890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumea1]')
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 467.905511810000000000
          Top = 26.834645670000000000
          Width = 72.944881890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[totea1]')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 548.031496060000000000
          Top = 2.645669290000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney1]')
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 548.031496060000000000
          Top = 26.834645670000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[totmoney1]')
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 654.236220470000000000
          Top = 0.377952760000000000
          Width = 78.992125980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 654.236220470000000000
          Top = 22.677165350000000000
          Width = 78.992125980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape28: TfrxShapeView
          AllowVectorExport = True
          Left = 732.850393700000000000
          Top = 0.377952760000000000
          Width = 109.984251968503900000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape30: TfrxShapeView
          AllowVectorExport = True
          Left = 732.850393700000000000
          Top = 22.677165350000000000
          Width = 109.984251968503900000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape31: TfrxShapeView
          AllowVectorExport = True
          Left = 842.834645669291300000
          Top = 0.377952760000000000
          Width = 79.370078740000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape33: TfrxShapeView
          AllowVectorExport = True
          Left = 921.826771650000000000
          Top = 0.377952755905511800
          Width = 124.724409450000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape34: TfrxShapeView
          AllowVectorExport = True
          Left = 842.834645670000000000
          Top = 22.677165354330710000
          Width = 79.370078740000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape35: TfrxShapeView
          AllowVectorExport = True
          Left = 921.826771650000000000
          Top = 22.677165350000000000
          Width = 124.724409450000000000
          Height = 22.677165354330710000
          Frame.Typ = []
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 656.881889760000000000
          Top = 2.645669290000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumea2]')
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 656.881889760000000000
          Top = 26.834645670000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[totea2]')
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 737.385826770000000000
          Top = 2.645669290000000000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney2]')
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 737.385826770000000000
          Top = 26.834645670000000000
          Width = 102.047244090000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[totmoney2]')
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 846.992125980000000000
          Top = 2.645669290000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumea3]')
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 846.992125980000000000
          Top = 26.834645670000000000
          Width = 71.811023620000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[totea3]')
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 925.984251970000000000
          Top = 2.645669290000000000
          Width = 117.165354330000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney3]')
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 925.984251970000000000
          Top = 26.834645670000000000
          Width = 117.165354330000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[totmoney3]')
        end
      end
    end
  end
  object StringDS652: TfrxUserDataSet
    UserName = 'StringDS652'
    Left = 423
    Top = 196
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdDetail2
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 569
    Top = 185
  end
end

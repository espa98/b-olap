object BM554: TBM554
  Left = 0
  Top = 0
  Caption = #49884#44036#45824#48324' '#54032#47588#54788#54889' (BM554.T.4204)'
  ClientHeight = 694
  ClientWidth = 1303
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
    Width = 1303
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -8
    ExplicitWidth = 1033
  end
  object Label23: TLabel
    Left = 0
    Top = 642
    Width = 1303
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
    Width = 1303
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
    Width = 1303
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
      Caption = #8857#49884#44036#45824#48324#54032#47588#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label52: TLabel
      Left = 1035
      Top = 10
      Width = 75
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
    object btnFind: TLMDButton
      Left = 1216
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
      TabOrder = 3
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object dtpRegDate: TDateTimePicker
      Left = 1113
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
    object cmbbxBranch: TComboBox
      Left = 733
      Top = 10
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnChange = cmbbxBranchChange
      OnKeyPress = edtFindPubNameKeyPress
    end
    object cmbbxPosNo: TComboBox
      Left = 884
      Top = 10
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyPress = edtFindPubNameKeyPress
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 1303
    Height = 593
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    ExplicitHeight = 533
    object Label54: TLabel
      Left = 3
      Top = 313
      Width = 1297
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 212
      ExplicitWidth = 1027
    end
    object Label3: TLabel
      Left = 3
      Top = 316
      Width = 1297
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#49345#49464#47785#47197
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
      ExplicitTop = 198
      ExplicitWidth = 1027
    end
    object Label2: TLabel
      Left = 3
      Top = 3
      Width = 1297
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
    object Label4: TLabel
      Left = 3
      Top = 334
      Width = 1297
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitTop = 230
      ExplicitWidth = 1027
    end
    object Label6: TLabel
      Left = 3
      Top = 21
      Width = 1297
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = -9
      ExplicitWidth = 924
    end
    object lblMessage: TLabel
      Left = 112
      Top = 320
      Width = 5
      Height = 12
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 1297
      Height = 289
      Cursor = crDefault
      Align = alTop
      ColCount = 30
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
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
      OnRowChanging = grdMainRowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'NO'
        #54032#47588#49884#44036
        #54032#47588#44552#50529
        #54624#51064#44552#50529
        #49892#54032#47588#50529
        #48155' '#51008' '#44552' '#50529
        ''
        ''
        ''
        ''
        ''
        ''
        #54872' '#48520' '#44552' '#50529
        ''
        ''
        ''
        ''
        ''
        ''
        #44144#49828#47492#46024)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 19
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
      FixedColWidth = 32
      FixedRowHeight = 22
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -12
      FixedFont.Name = #44404#47548
      FixedFont.Style = [fsBold]
      Flat = True
      FloatFormat = '%.0n'
      FloatingFooter.Color = clSilver
      HoverButtons.Buttons = <>
      HoverButtons.Position = hbLeftFromColumnLeft
      HTMLSettings.ImageFolder = 'images'
      HTMLSettings.ImageBaseName = 'img'
      Look = glSoft
      MouseActions.WheelAction = waScroll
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
      RowHeaders.Strings = (
        '')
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
        32
        60
        66
        70
        69
        65
        65
        65
        65
        66
        65
        65
        65
        64
        64
        64
        64
        64
        64
        64
        64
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
        22)
    end
    object grdDetail: TAdvStringGrid
      Left = 3
      Top = 337
      Width = 1297
      Height = 253
      Cursor = crDefault
      Align = alClient
      ColCount = 30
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
      TabOrder = 1
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdDetailGetCellColor
      OnGetAlignment = grdDetailGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'NO'
        #52636#54032#49324#47749
        #49345#54408#47749
        #51200#51088#47749
        #51221#44032
        #54032#47588#44032
        #49688#47049
        #54032#47588#44552#50529
        #54624#51064#44552#50529
        #48708#44256)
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
      FixedColWidth = 32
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
      RowHeaders.Strings = (
        '')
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
      ExplicitHeight = 193
      ColWidths = (
        32
        209
        386
        162
        87
        89
        59
        98
        91
        64
        65
        65
        65
        64
        64
        64
        64
        64
        64
        64
        64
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
        22)
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 675
    Width = 1303
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
    ExplicitTop = 615
  end
  object BottomPanel: TPanel
    Left = 0
    Top = 645
    Width = 1303
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    ExplicitTop = 585
    object btnClose: TLMDButton
      Left = 1207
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
    object btnSaleModify: TLMDButton
      Left = 1176
      Top = 2
      Width = 30
      Height = 25
      Hint = ''
      Caption = ' ... '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnSaleModifyClick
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
      TabOrder = 2
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 90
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
      TabOrder = 3
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 176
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
      TabOrder = 4
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object ChangePanel: TLMDSimplePanel
    Left = 371
    Top = 216
    Width = 527
    Height = 349
    Hint = ''
    Bevel.BorderColor = clHighlight
    Bevel.BorderInnerWidth = 5
    Bevel.Mode = bmCustom
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #44404#47548
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object Label15: TLabel
      Left = 5
      Top = 8
      Width = 517
      Height = 25
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #51221' '#49328' '#51088' '#47308' '#49688' '#51221' '#46321' '#47197
      Color = 8224125
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitTop = 5
    end
    object Label7: TLabel
      Left = 33
      Top = 52
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #54032#47588#44552#50529
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label8: TLabel
      Left = 33
      Top = 80
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #54624#51064#44552#50529
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 33
      Top = 108
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #48155#51012#44552#50529
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label10: TLabel
      Left = 272
      Top = 52
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #54788'    '#44552
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label11: TLabel
      Left = 272
      Top = 80
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #52852'    '#46300
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label12: TLabel
      Left = 272
      Top = 108
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #49345' '#54408' '#44428
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label13: TLabel
      Left = 272
      Top = 136
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #44368' '#54872' '#44428
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label14: TLabel
      Left = 272
      Top = 164
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #51201' '#47549' '#44552
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label16: TLabel
      Left = 272
      Top = 260
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #44144#49828#47492#46024
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label17: TLabel
      Left = 33
      Top = 152
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #48155#51008#44552#50529
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label18: TLabel
      Left = 272
      Top = 288
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #44368#54872#44428#48156#54665
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label19: TLabel
      Left = 5
      Top = 33
      Width = 517
      Height = 3
      Align = alTop
      AutoSize = False
      Color = 6570793
      ParentColor = False
      Transparent = False
      ExplicitLeft = 24
      ExplicitTop = 0
      ExplicitWidth = 918
    end
    object Label20: TLabel
      Left = 5
      Top = 5
      Width = 517
      Height = 3
      Align = alTop
      AutoSize = False
      Color = 6570793
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = -1
    end
    object Label21: TLabel
      Left = 272
      Top = 192
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #44592' '#54532' '#53944
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label22: TLabel
      Left = 272
      Top = 219
      Width = 100
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = #47784#48148#51068#49345#54408#44428
      Color = 6570793
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Panel9: TPanel
      Left = 5
      Top = 319
      Width = 517
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 8
      ExplicitTop = 263
      object btnDataChange: TButton
        Left = 363
        Top = 2
        Width = 70
        Height = 21
        Caption = #49688#51221
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnDataChangeClick
      end
      object btnDataChangeCancel: TButton
        Left = 436
        Top = 2
        Width = 70
        Height = 21
        Caption = #52712#49548
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnDataChangeCancelClick
      end
    end
    object edtSaleMoney: TCurrencyEdit
      Left = 135
      Top = 52
      Width = 120
      Height = 23
      TabStop = False
      AutoSize = False
      Color = 15724782
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      ReadOnly = True
      TabOrder = 9
    end
    object edtDiscount: TCurrencyEdit
      Left = 135
      Top = 80
      Width = 120
      Height = 23
      TabStop = False
      AutoSize = False
      Color = 15724782
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      ReadOnly = True
      TabOrder = 10
    end
    object edtDcMoney: TCurrencyEdit
      Left = 135
      Top = 108
      Width = 120
      Height = 23
      TabStop = False
      AutoSize = False
      Color = 15724782
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      ReadOnly = True
      TabOrder = 11
    end
    object edtCashMoney: TCurrencyEdit
      Left = 375
      Top = 52
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 0
      OnExit = edtCashMoneyExit
      OnKeyPress = edtCashMoneyKeyPress
    end
    object edtCardMoney: TCurrencyEdit
      Left = 375
      Top = 80
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 1
      OnExit = edtCashMoneyExit
      OnKeyPress = edtCashMoneyKeyPress
    end
    object edtCouponMoney: TCurrencyEdit
      Left = 375
      Top = 108
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 2
      OnExit = edtCashMoneyExit
      OnKeyPress = edtCashMoneyKeyPress
    end
    object edtExchangeMoney: TCurrencyEdit
      Left = 375
      Top = 136
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 3
      OnExit = edtCashMoneyExit
      OnKeyPress = edtCashMoneyKeyPress
    end
    object edtMileageMoney: TCurrencyEdit
      Left = 375
      Top = 164
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 4
      OnExit = edtCashMoneyExit
      OnKeyPress = edtCashMoneyKeyPress
    end
    object edtReturnMoney: TCurrencyEdit
      Left = 375
      Top = 260
      Width = 120
      Height = 23
      TabStop = False
      AutoSize = False
      Color = 15724782
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      ReadOnly = True
      TabOrder = 13
    end
    object edtReceiveMoney: TCurrencyEdit
      Left = 135
      Top = 152
      Width = 120
      Height = 23
      TabStop = False
      AutoSize = False
      Color = 15724782
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      ReadOnly = True
      TabOrder = 12
    end
    object edtExchangeRepay: TCurrencyEdit
      Left = 375
      Top = 288
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 7
      OnExit = edtCashMoneyExit
    end
    object edtCoupon1Money: TCurrencyEdit
      Left = 375
      Top = 192
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 5
      OnExit = edtCashMoneyExit
      OnKeyPress = edtCashMoneyKeyPress
    end
    object edtCoupon2Money: TCurrencyEdit
      Left = 375
      Top = 220
      Width = 120
      Height = 23
      AutoSize = False
      Ctl3D = False
      DisplayFormat = ',0;-,0 '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 6
      OnExit = edtCashMoneyExit
      OnKeyPress = edtCashMoneyKeyPress
    end
  end
  object grdExcel: TAdvStringGrid
    Left = 105
    Top = 140
    Width = 1204
    Height = 84
    Cursor = crDefault
    ColCount = 21
    Ctl3D = False
    DrawingStyle = gdsClassic
    FixedCols = 0
    RowCount = 3
    FixedRows = 2
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentCtl3D = False
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 5
    Visible = False
    HoverRowCells = [hcNormal, hcSelected]
    OnGetAlignment = grdExcelGetAlignment
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'Tahoma'
    ActiveCellFont.Style = [fsBold]
    ColumnHeaders.Strings = (
      'NO'
      #54032#47588#49884#44036
      #54032#47588#44552#50529
      #54624#51064#44552#50529
      #49892#54032#47588#50529
      #48155#51008#44552#50529
      ''
      ''
      ''
      ''
      ''
      ''
      #54872#48520#44552#50529
      ''
      ''
      ''
      ''
      ''
      ''
      #44144#49828#47492#46024
      '')
    ControlLook.FixedGradientHoverFrom = clGray
    ControlLook.FixedGradientHoverTo = clWhite
    ControlLook.FixedGradientDownFrom = clGray
    ControlLook.FixedGradientDownTo = clSilver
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
    FixedColWidth = 32
    FixedRowHeight = 22
    FixedFont.Charset = ANSI_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -12
    FixedFont.Name = #44404#47548
    FixedFont.Style = [fsBold]
    Flat = True
    FloatFormat = '%.0n'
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
    SearchFooter.Color = clBtnFace
    SearchFooter.FindNextCaption = 'Find &next'
    SearchFooter.FindPrevCaption = 'Find &previous'
    SearchFooter.Font.Charset = DEFAULT_CHARSET
    SearchFooter.Font.Color = clWindowText
    SearchFooter.Font.Height = -11
    SearchFooter.Font.Name = 'Tahoma'
    SearchFooter.Font.Style = []
    SearchFooter.HighLightCaption = 'Highlight'
    SearchFooter.HintClose = 'Close'
    SearchFooter.HintFindNext = 'Find next occurrence'
    SearchFooter.HintFindPrev = 'Find previous occurrence'
    SearchFooter.HintHighlight = 'Highlight occurrences'
    SearchFooter.MatchCaseCaption = 'Match case'
    SearchFooter.ResultFormat = '(%d of %d)'
    SelectionColor = clHighlight
    SelectionTextColor = clHighlightText
    ShowDesignHelper = False
    SortSettings.DefaultFormat = ssAutomatic
    VAlignment = vtaCenter
    Version = '8.2.4.1'
    WordWrap = False
    ColWidths = (
      32
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      54
      55
      64
      35
      64
      64
      64
      64
      64
      64)
    RowHeights = (
      22
      22
      22)
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdExcel
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 385
    Top = 133
  end
  object Report554: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41883.582595717590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report554GetValue
    Left = 244
    Top = 456
    Datasets = <
      item
        DataSet = StringDS554
        DataSetName = 'StringDS554'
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
        Height = 307.275590550000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Shape17: TfrxShapeView
          AllowVectorExport = True
          Left = 736.062992130000000000
          Top = 284.094488190000000000
          Width = 60.472414090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 635.000000000000000000
          Top = 284.094488190000000000
          Width = 101.291338580000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 532.000000000000000000
          Top = 284.094488190000000000
          Width = 102.803149610000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 425.874015750000000000
          Top = 284.094488190000000000
          Width = 105.826800940000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 161.000000000000000000
          Top = 284.094488190000000000
          Width = 264.567100000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 284.094488190000000000
          Width = 122.078740160000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = -3.000000000000000000
          Top = 284.094488190000000000
          Width = 41.574830000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 1.779530000000000000
          Width = 1046.110700000000000000
          Height = 34.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44060#48324' '#51221#49328#54788#54889)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.645669290000000000
          Top = 287.653543310000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 42.488188980000000000
          Top = 287.653543310000000000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #52636#54032#49324#47749)
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 164.165354330000000000
          Top = 287.653543310000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #46020#49436#47749)
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 430.409448820000000000
          Top = 287.653543310000000000
          Width = 98.267745830000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51200#51088#47749)
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 535.669291340000000000
          Top = 287.653543310000000000
          Width = 94.488218270000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51221#44032)
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 638.338582680000000000
          Top = 287.653543310000000000
          Width = 94.488218270000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54032#47588#44032)
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 740.464566930000000000
          Top = 288.653543310000000000
          Width = 52.913358980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688#47049)
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 712.000000000000000000
          Top = 71.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #54788'        '#44552' : ')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 712.000000000000000000
          Top = 108.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #52852'        '#46300' : ')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 712.000000000000000000
          Top = 143.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #49345'   '#54408'   '#44428' : ')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 712.000000000000000000
          Top = 178.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #44368'   '#54872'   '#44428' : ')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 712.000000000000000000
          Top = 213.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #51201'   '#47549'   '#44552' : ')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 712.000000000000000000
          Top = 249.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #44368#54872#44428' '#48156#54665' : ')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 383.000000000000000000
          Top = 71.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #54032' '#47588' '#44552' '#50529' : ')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 383.000000000000000000
          Top = 108.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #54624' '#51064' '#44552' '#50529' : ')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 371.661410000000000000
          Top = 143.102350000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #48155#51012'('#54872#48520')'#44552#50529' : ')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 371.661410000000000000
          Top = 178.102350000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #48155#51008'('#54872#48520')'#44552#50529' : ')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 383.000000000000000000
          Top = 213.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #44144' '#49828' '#47492' '#46024' : ')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 71.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #51648'   '#51216'   '#47749' : ')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 108.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #54032' '#47588' '#51068' '#51088' : ')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 143.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #54252' '#49828' '#48264' '#54840' : ')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 178.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #50689#49688#51613' '#48264#54840' : ')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 71.102350000000000000
          Width = 213.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[branch]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 108.102350000000000000
          Width = 213.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[saledate]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 143.102350000000000000
          Width = 213.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[posno]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 178.102350000000000000
          Width = 213.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[salecode]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 481.000000000000000000
          Top = 71.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[salemoney]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 481.000000000000000000
          Top = 108.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[discount]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 481.000000000000000000
          Top = 143.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dcmoney]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 481.000000000000000000
          Top = 178.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[receivemoney]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 481.000000000000000000
          Top = 213.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[returnmoney]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 810.000000000000000000
          Top = 71.102350000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[cashmoney]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 810.000000000000000000
          Top = 108.102350000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[cardmoney]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 810.000000000000000000
          Top = 143.102350000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[couponmoney]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 810.000000000000000000
          Top = 178.102350000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[exchangemoney]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 810.000000000000000000
          Top = 213.102350000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[pointmoney]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 810.000000000000000000
          Top = 249.102350000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[publicmoney]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 213.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #45812' '#45817' '#51088' '#47749' : ')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 249.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            #54924'   '#50896'   '#47749' : ')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 213.102350000000000000
          Width = 213.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[emp]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 151.000000000000000000
          Top = 249.102350000000000000
          Width = 325.858380000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[member]')
          ParentFont = False
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 797.000000000000000000
          Top = 284.094488190000000000
          Width = 102.047244090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 899.000000000000000000
          Top = 284.094488190000000000
          Width = 102.047244090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 1001.000000000000000000
          Top = 284.094488190000000000
          Width = 45.354294090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 801.000000000000000000
          Top = 287.653543310000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54032#47588#44552#50529)
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 903.000000000000000000
          Top = 287.653543310000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54624#51064#44552#50529)
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 1005.000000000000000000
          Top = 287.653543310000000000
          Width = 37.795238980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44396#48516)
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 62.102350000000000000
          Width = 943.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 97.435683333333330000
          Width = 943.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 132.769016666666700000
          Width = 943.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 168.102350000000000000
          Width = 943.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 203.435683333333300000
          Width = 943.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 238.769016666666700000
          Width = 943.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 274.102350000000000000
          Width = 943.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 371.000000000000000000
          Top = 63.102350000000000000
          Height = 176.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 678.000000000000000000
          Top = 63.102350000000000000
          Height = 211.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 38.000000000000000000
          Top = 62.102350000000000000
          Height = 212.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 982.000000000000000000
          Top = 62.102350000000000000
          Height = 211.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 385.512060000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS554
        DataSetName = 'StringDS554'
        RowCount = 0
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 161.000000000000000000
          Top = 0.669140000000000000
          Width = 264.567100000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 736.062992130000000000
          Top = 0.669140000000000000
          Width = 60.472414090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 635.000000000000000000
          Top = 0.669140000000000000
          Width = 101.291338580000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 532.000000000000000000
          Top = 0.669140000000000000
          Width = 102.803149610000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 425.874015750000000000
          Top = 0.669140000000000000
          Width = 105.826800940000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 39.000000000000000000
          Top = 0.669140000000000000
          Width = 122.078740160000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = -3.000000000000000000
          Top = 0.669140000000000000
          Width = 41.574830000000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 3.645669290000000000
          Top = 5.023622050000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[no]')
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 42.488188980000000000
          Top = 5.023622050000000000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[pubname]')
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 164.165354330000000000
          Top = 5.023622050000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[goodsname]')
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 430.409448820000000000
          Top = 5.023622050000000000
          Width = 98.267745830000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[writer]')
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 535.669291340000000000
          Top = 5.023622050000000000
          Width = 94.488218270000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[price]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 638.338582680000000000
          Top = 5.023622050000000000
          Width = 94.488218270000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[cost]')
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 740.464566930000000000
          Top = 5.023622050000000000
          Width = 52.913358980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[quty]')
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 797.000000000000000000
          Top = 0.669140000000000000
          Width = 102.047244090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 899.000000000000000000
          Top = 0.669140000000000000
          Width = 102.047244090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 1001.000000000000000000
          Top = 0.669140000000000000
          Width = 45.354294090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 801.000000000000000000
          Top = 5.023622050000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money1]')
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 903.000000000000000000
          Top = 5.023622050000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money2]')
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 1005.000000000000000000
          Top = 5.023622050000000000
          Width = 37.795238980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 52.338590000000000000
        Top = 468.661720000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 948.882500000000000000
          Top = 28.000000000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
        end
        object Shape31: TfrxShapeView
          AllowVectorExport = True
          Left = 899.000000000000000000
          Top = 1.724180000000000000
          Width = 102.047244090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape33: TfrxShapeView
          AllowVectorExport = True
          Left = 797.000000000000000000
          Top = 1.724180000000000000
          Width = 102.047244090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape34: TfrxShapeView
          AllowVectorExport = True
          Left = 736.062992130000000000
          Top = 1.724180000000000000
          Width = 60.472414090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape36: TfrxShapeView
          AllowVectorExport = True
          Top = 1.724180000000000000
          Width = 735.874015750000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 3.645669290000000000
          Top = 5.803120310000000000
          Width = 727.354220870000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633'     '#44228)
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 740.464566930000000000
          Top = 5.803120310000000000
          Width = 52.913358980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumquty]')
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 801.000000000000000000
          Top = 5.803120310000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney1]')
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 903.000000000000000000
          Top = 5.803120310000000000
          Width = 94.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney2]')
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 1001.000000000000000000
          Top = 1.724180000000000000
          Width = 45.354294090000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
      end
    end
  end
  object StringDS554: TfrxUserDataSet
    UserName = 'StringDS554'
    Left = 295
    Top = 457
  end
end

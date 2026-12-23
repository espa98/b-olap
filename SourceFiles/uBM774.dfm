object BM774: TBM774
  Left = 0
  Top = 0
  Caption = #50900#48324' '#51092#50529#52628#51060#54788#54889' (BM774.T.7704)'
  ClientHeight = 605
  ClientWidth = 1465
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
    Width = 1465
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
    Top = 553
    Width = 1465
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 565
    ExplicitWidth = 930
  end
  object Label3: TLabel
    Left = 0
    Top = 48
    Width = 1465
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 4
    ExplicitTop = 52
    ExplicitWidth = 1007
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1465
    Height = 45
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label52: TLabel
      Left = 440
      Top = 12
      Width = 90
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #51312#54924#51068#51088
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
      Left = 608
      Top = 16
      Width = 14
      Height = 13
      Caption = #45380
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
    end
    object btnFind: TLMDButton
      Left = 9
      Top = 4
      Width = 75
      Height = 37
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object cmbbxBranch: TComboBox
      Left = 95
      Top = 12
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxBranchKeyPress
    end
    object cmbbxKind: TComboBox
      Left = 250
      Top = 12
      Width = 70
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyDown = FormKeyDown
    end
    object cmbbxKind3: TComboBox
      Left = 330
      Top = 11
      Width = 100
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentFont = False
      TabOrder = 3
      OnKeyDown = FormKeyDown
      Items.Strings = (
        #51204#52404
        #51068#48152
        #53945#54032)
    end
    object edtSpinYear: TSpinEdit
      Left = 536
      Top = 12
      Width = 68
      Height = 21
      AutoSize = False
      MaxValue = 0
      MinValue = 0
      TabOrder = 4
      Value = 0
      OnKeyPress = cmbbxBranchKeyPress
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 51
    Width = 745
    Height = 502
    Hint = ''
    Align = alLeft
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label4: TLabel
      Left = 3
      Top = 3
      Width = 739
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#50900#48324#52628#51060#54788#54889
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
      ExplicitWidth = 924
    end
    object Label6: TLabel
      Left = 3
      Top = 21
      Width = 739
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitLeft = -5
      ExplicitWidth = 822
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 739
      Height = 475
      Cursor = crDefault
      Align = alClient
      ColCount = 7
      Ctl3D = False
      DefaultRowHeight = 30
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdMainGetAlignment
      OnRowChanging = grdMainRowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #51068#51088'('#50900')'
        #47588#51077#54788#54889
        #48152#54408#54788#54889
        #51648#48520#54788#54889
        #51109#48512#51312#51221#54788#54889
        #51109#48512#45824#51312#54788#54889
        #54788#51092#50529)
      ControlLook.FixedGradientHoverFrom = 13619409
      ControlLook.FixedGradientHoverTo = 12502728
      ControlLook.FixedGradientHoverMirrorFrom = 12502728
      ControlLook.FixedGradientHoverMirrorTo = 11254975
      ControlLook.FixedGradientDownFrom = 8816520
      ControlLook.FixedGradientDownTo = 7568510
      ControlLook.FixedGradientDownMirrorFrom = 7568510
      ControlLook.FixedGradientDownMirrorTo = 6452086
      ControlLook.FixedGradientDownBorder = 14007466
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
      FixedColWidth = 85
      FixedRowHeight = 30
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -13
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
      SearchFooter.Color = clSkyBlue
      SearchFooter.ColorTo = clSkyBlue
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
      SortSettings.HeaderColorTo = 16579058
      SortSettings.HeaderMirrorColor = 16380385
      SortSettings.HeaderMirrorColorTo = 16182488
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        85
        121
        124
        110
        92
        92
        112)
      RowHeights = (
        30
        30
        30)
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 586
    Width = 1465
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
    Top = 556
    Width = 1465
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnClose: TLMDButton
      Left = 1365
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
    object btnPrint: TLMDButton
      Left = 40
      Top = 3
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
      Visible = False
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 71
      Top = 3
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
      Visible = False
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 11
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
    object btnDetailBuy: TLMDButton
      Left = 831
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
      TabOrder = 4
      OnClick = btnDetailBuyClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetailReturn: TLMDButton
      Left = 927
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
      TabOrder = 5
      OnClick = btnDetailReturnClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetailPay: TLMDButton
      Left = 1023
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
      Left = 1119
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
      Left = 1215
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
    object btnMonthBuy: TLMDButton
      Left = 171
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
      TabOrder = 9
      OnClick = btnMonthBuyClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnMonthReturn: TLMDButton
      Left = 267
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
      TabOrder = 10
      OnClick = btnMonthReturnClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnMonthPay: TLMDButton
      Left = 363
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
      TabOrder = 11
      OnClick = btnMonthPayClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnMonthSettle: TLMDButton
      Left = 459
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
      TabOrder = 12
      OnClick = btnMonthSettleClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnMonthAccount: TLMDButton
      Left = 555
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
      TabOrder = 13
      OnClick = btnMonthAccountClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object DetailPanel: TLMDSimplePanel
    Left = 745
    Top = 51
    Width = 720
    Height = 502
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 4
    object Label1: TLabel
      Left = 3
      Top = 3
      Width = 714
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#51068#48324#52628#51060#54788#54889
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
      ExplicitWidth = 924
    end
    object Label7: TLabel
      Left = 3
      Top = 21
      Width = 714
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitLeft = -5
      ExplicitWidth = 822
    end
    object grdDetail: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 714
      Height = 475
      Cursor = crDefault
      Align = alClient
      ColCount = 7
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
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdMainGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #51068#51088
        #47588#51077#54788#54889
        #48152#54408#54788#54889
        #51648#48520#54788#54889
        #51109#48512#51312#51221#54788#54889
        #51109#48512#45824#51312#54788#54889
        #54788#51092#50529)
      ControlLook.FixedGradientHoverFrom = 13619409
      ControlLook.FixedGradientHoverTo = 12502728
      ControlLook.FixedGradientHoverMirrorFrom = 12502728
      ControlLook.FixedGradientHoverMirrorTo = 11254975
      ControlLook.FixedGradientDownFrom = 8816520
      ControlLook.FixedGradientDownTo = 7568510
      ControlLook.FixedGradientDownMirrorFrom = 7568510
      ControlLook.FixedGradientDownMirrorTo = 6452086
      ControlLook.FixedGradientDownBorder = 14007466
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
      FixedColWidth = 96
      FixedRowHeight = 30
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
      SearchFooter.Color = clSkyBlue
      SearchFooter.ColorTo = clSkyBlue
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
      SortSettings.HeaderColorTo = 16579058
      SortSettings.HeaderMirrorColor = 16380385
      SortSettings.HeaderMirrorColorTo = 16182488
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        96
        104
        99
        108
        86
        86
        110)
      RowHeights = (
        30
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
    Left = 159
    Top = 473
  end
  object Report973: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    PrintOptions.ShowDialog = False
    ReportOptions.CreateDate = 41754.475666550900000000
    ReportOptions.LastChange = 41928.748992511570000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report973GetValue
    Left = 65
    Top = 412
    Datasets = <
      item
        DataSet = StringDS973
        DataSetName = 'StringDS973'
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
        Height = 124.346456690000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Width = 1084.724433860000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[title1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 25.456692910000000000
          Width = 823.748300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 48.511811020000000000
          Width = 824.748300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 828.701300000000000000
          Top = 25.456692910000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branchname]')
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 828.701300000000000000
          Top = 48.511811020000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[printdate]')
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = 71.433070870000000000
          Width = 1046.929810000000000000
          Height = 52.913385830000000000
          Fill.BackColor = cl3DLight
          Frame.ShadowWidth = 1.000000000000000000
          Frame.Typ = [ftLeft, ftRight]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 39.724409450000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 182.771653540000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 290.866141730000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 398.913385830000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 614.960629920000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 507.007874020000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 90.795275590000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 43.370130000000000000
          Top = 90.795275590000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51068'   '#51088)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 617.976500000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824#52404#52636#44256)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 186.291590000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#54788#54889)
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 294.338900000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #48152#54408#54788#54889)
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 402.165740000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#52636#54788#54889)
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 509.653990000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824#52404#51077#44256)
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 726.000000000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51613#51221#54788#54889)
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 834.000000000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51116#44256#51312#51221)
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 723.000000000000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 143.000000000000000000
          Top = 76.795275590000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688#47049)
          ParentFont = False
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 141.000000000000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 90.795275590000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54788#51116#44256)
        end
        object Line23: TfrxLineView
          AllowVectorExport = True
          Left = 831.000000000000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line24: TfrxLineView
          AllowVectorExport = True
          Left = 939.000000000000000000
          Top = 71.433070870000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line25: TfrxLineView
          AllowVectorExport = True
          Left = 141.000000000000000000
          Top = 99.889746700000000000
          Width = 42.330708661417320000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 143.000000000000000000
          Top = 104.102350000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552#50529)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 45.354360000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS973
        DataSetName = 'StringDS973'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 45.354330710000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 14.645669290000000000
          Width = 34.015770000000000000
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
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 143.000000000000000000
          Top = 2.645669290000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688#47049)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 509.653990000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock4]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 186.291590000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock1]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 294.338900000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock2]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 290.866141730000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 398.913385830000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 39.724409450000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 182.771653540000000000
          Height = 45.354330710000000000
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
        object Line37: TfrxLineView
          AllowVectorExport = True
          Left = 507.007874020000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 402.165740000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock3]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 617.976500000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock5]')
          ParentFont = False
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 614.960629920000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 723.000000000000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 43.370130000000000000
          Top = 4.362090000000000000
          Width = 94.488250000000000000
          Height = 36.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[date1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Left = 141.000000000000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 726.000000000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock6]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 834.000000000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock7]')
          ParentFont = False
        end
        object Line22: TfrxLineView
          AllowVectorExport = True
          Left = 831.000000000000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 2.645669290000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock8]')
          ParentFont = False
        end
        object Line27: TfrxLineView
          AllowVectorExport = True
          Left = 939.000000000000000000
          Height = 45.354330710000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 143.000000000000000000
          Top = 25.905380000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552#50529)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 509.653990000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money4]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 186.291590000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money1]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 294.338900000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money2]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 402.165740000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money3]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 617.976500000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money5]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 726.000000000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money6]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 834.000000000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money7]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 25.905380000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money8]')
          ParentFont = False
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 141.000000000000000000
          Top = 22.905380000000000000
          Width = 904.535560000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 907.000000000000000000
          Top = 4.212430000000000000
          Width = 173.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
          ParentFont = False
        end
      end
      object Line26: TfrxLineView
        AllowVectorExport = True
        Left = 744.000000000000000000
        Top = 176.000000000000000000
        Height = 1.000000000000000000
        Color = clBlack
        Frame.Typ = [ftLeft]
      end
    end
  end
  object StringDS973: TfrxUserDataSet
    UserName = 'StringDS973'
    Left = 160
    Top = 416
  end
end

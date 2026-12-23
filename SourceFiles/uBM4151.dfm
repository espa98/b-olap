object BM4151: TBM4151
  Left = 0
  Top = 0
  Caption = #52636#44256#45824#44592#54788#54889' (BM4151.T.6306)'
  ClientHeight = 621
  ClientWidth = 930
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label23: TLabel
    Left = 0
    Top = 569
    Width = 930
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 30
    ExplicitWidth = 918
  end
  object Label5: TLabel
    Left = 0
    Top = 46
    Width = 930
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -8
    ExplicitTop = 37
  end
  object Label6: TLabel
    Left = 0
    Top = 0
    Width = 930
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 3
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 930
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 1
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 11
      Top = 9
      Width = 133
      Height = 20
      Caption = #8857#52636#44256#45824#44592#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label34: TLabel
      Left = 592
      Top = 12
      Width = 90
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#52636#52376#47749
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
    object Label1: TLabel
      Left = 476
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
    object edtFindBizName: TEdit
      Left = 684
      Top = 12
      Width = 160
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 3
      OnEnter = edtFindBizNameEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxBranchKeyPress
    end
    object dtpFromDate: TDateTimePicker
      Left = 375
      Top = 12
      Width = 101
      Height = 20
      Date = 41688.000000000000000000
      Time = 0.638091053238895300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxBranchKeyPress
    end
    object cmbbxBranch: TComboBox
      Left = 224
      Top = 12
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyPress = cmbbxBranchKeyPress
    end
    object dtpToDate: TDateTimePicker
      Left = 488
      Top = 12
      Width = 101
      Height = 20
      Date = 41688.000000000000000000
      Time = 0.638091053238895300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxBranchKeyPress
    end
    object btnFind: TLMDButton
      Left = 849
      Top = 4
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
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 239
    Width = 930
    Height = 330
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    Color = clWindow
    TabOrder = 1
    object Label2: TLabel
      Left = 3
      Top = 3
      Width = 924
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#52636#44256#47785#47197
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
      ExplicitLeft = 11
      ExplicitTop = 341
    end
    object Label4: TLabel
      Left = 3
      Top = 21
      Width = 924
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 337
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 924
      Height = 303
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
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyUp = grdMainKeyUp
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdMainGetAlignment
      OnCanEditCell = grdMainCanEditCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #46020#49436#47749
        #52636#54032#49324#47749
        #51200#51088#47749
        #51221#44032
        #52636#44256#50984
        #45800#44032
        #52636#44256#49688#47049
        #51665#52293#49688#47049
        #52636#44256#44552#50529)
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
      FixedColWidth = 33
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
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        33
        263
        150
        91
        60
        47
        65
        60
        60
        64
        75
        64
        102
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
    Top = 602
    Width = 930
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
    Top = 572
    Width = 930
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnClose: TLMDButton
      Left = 855
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #45803#44592'(F9)'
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
    object btnNoteNew: TLMDButton
      Left = 4
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #52636#44256#46321#47197
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnNoteNewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnNoteModify: TLMDButton
      Left = 75
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #52636#44256#49688#51221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnNoteModifyClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnNoteDelete: TLMDButton
      Left = 146
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #52636#44256#49325#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnNoteDeleteClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnNoteMerge: TLMDButton
      Left = 713
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #51665#52293#46321#47197
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnNoteMergeClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnNoteComplete: TLMDButton
      Left = 784
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #52636#44256#50756#47308
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnNoteCompleteClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnNoteCancel: TLMDButton
      Left = 217
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #52636#44256#52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnNoteCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnNoteDelivery: TLMDButton
      Left = 288
      Top = 2
      Width = 70
      Height = 25
      Hint = ''
      Caption = #52636#44256#45824#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnNoteDeliveryClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPrint1: TLMDButton
      Left = 364
      Top = 2
      Width = 65
      Height = 25
      Hint = ''
      Caption = #52636#44256#51064#49604
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnPrint1Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview1: TLMDButton
      Left = 431
      Top = 2
      Width = 65
      Height = 25
      Hint = ''
      Caption = #48120#47532#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = btnPreview1Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 497
      Top = 2
      Width = 65
      Height = 25
      Hint = ''
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPrint2: TLMDButton
      Left = 572
      Top = 2
      Width = 65
      Height = 25
      Hint = ''
      Caption = #54788#54889#51064#49604
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      OnClick = btnPrint2Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview2: TLMDButton
      Left = 638
      Top = 2
      Width = 65
      Height = 25
      Hint = ''
      Caption = #48120#47532#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
      OnClick = btnPreview2Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object FindPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 930
    Height = 190
    Hint = ''
    Align = alTop
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    Color = clSilver
    TabOrder = 4
    object Label3: TLabel
      Left = 3
      Top = 3
      Width = 924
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
      ExplicitLeft = 28
      ExplicitTop = 6
      ExplicitWidth = 930
    end
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 924
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = -9
    end
    object grdFind: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 924
      Height = 163
      Cursor = crDefault
      Align = alClient
      ColCount = 20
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
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdFindGetAlignment
      OnRowChanging = grdFindRowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #47588#52636#52376#47749
        #51089#49457#51068#51088
        #52636#44256#50984
        #52636#44256#44552#50529
        #52636#44256#49345#53468
        #52636#44256#48264#54840
        #48708#44256)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 7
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
      FixedColWidth = 26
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
        26
        161
        87
        47
        83
        69
        107
        64
        45
        60
        64
        42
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
  object Report415_2: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    PrintOptions.ShowDialog = False
    ReportOptions.CreateDate = 41754.475666550900000000
    ReportOptions.LastChange = 41934.643534722220000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report415_2GetValue
    Left = 772
    Top = 324
    Datasets = <
      item
        DataSet = StringDS415_2
        DataSetName = 'StringDS415_2'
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
        Height = 97.889746690000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45225' '#54408' '#54788' '#54889)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 25.456692910000000000
          Width = 689.748300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 48.511811020000000000
          Width = 689.748300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 790.701300000000000000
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
          Left = 790.701300000000000000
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
          Height = 26.456692910000000000
          Fill.BackColor = cl3DLight
          Frame.ShadowWidth = 1.000000000000000000
          Frame.Typ = [ftLeft, ftRight]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 40.724409450000000000
          Top = 71.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 344.818897640000000000
          Top = 71.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 413.866141730000000000
          Top = 71.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 520.913385830000000000
          Top = 71.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 710.960629920000000000
          Top = 71.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 605.007874020000000000
          Top = 71.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 76.795275590000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 45.370130000000000000
          Top = 76.795275590000000000
          Width = 196.535560000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#52636#52376#47749)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 714.976500000000000000
          Top = 76.795275590000000000
          Width = 325.039580000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #48708'     '#44256)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 250.244280000000000000
          Top = 76.795275590000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51089#49457#51068#51088)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 349.291590000000000000
          Top = 76.795275590000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#52636#50984)
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 418.338900000000000000
          Top = 76.795275590000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#52636#44552#50529)
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 525.165740000000000000
          Top = 76.795275590000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45225#54408#49345#53468)
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 608.653990000000000000
          Top = 76.795275590000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45225#54408#48264#54840)
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 246.000000000000000000
          Top = 71.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 177.637910000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS415_2
        DataSetName = 'StringDS415_2'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 4.645669290000000000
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
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 608.653990000000000000
          Top = 4.645669290000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[estino]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 250.244280000000000000
          Top = 4.645669290000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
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
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 349.291590000000000000
          Top = 4.645669290000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[rate]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 418.338900000000000000
          Top = 4.645669290000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money]')
          ParentFont = False
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 413.866141730000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 520.913385830000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 40.724409450000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 344.818897640000000000
          Height = 22.677165350000000000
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
          Left = 605.007874020000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 525.165740000000000000
          Top = 4.645669290000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[state]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 712.976500000000000000
          Top = 4.645669290000000000
          Width = 325.039580000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[remark]')
          ParentFont = False
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 710.960629920000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 45.370130000000000000
          Top = 4.645669290000000000
          Width = 196.535560000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[bname]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Left = 246.000000000000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 45.897650000000000000
        Top = 260.787570000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 907.000000000000000000
          Top = 27.212430000000000000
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
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 10.000000000000000000
          Top = 3.858099290000000000
          Width = 399.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633'         '#44228)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 418.047310000000000000
          Top = 3.858099290000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 413.866141730000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 520.913385830000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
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
  object Report415_1: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    PrintOptions.ShowDialog = False
    ReportOptions.CreateDate = 41754.475666550900000000
    ReportOptions.LastChange = 41934.647191516200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report415_1GetValue
    Left = 865
    Top = 316
    Datasets = <
      item
        DataSet = StringDS415_1
        DataSetName = 'StringDS415_1'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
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
        Height = 230.173296690000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 422.000000000000000000
          Top = 35.102350000000000000
          Width = 294.488250000000000000
          Height = 162.897650000000000000
          Frame.Typ = []
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsUnderline]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '  '#32013'   '#21697'   '#26360'  ')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 9.000000000000000000
          Top = 45.456692910000000000
          Width = 404.220470000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 9.000000000000000000
          Top = 69.511811020000000000
          Width = 404.220470000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 425.701300000000000000
          Top = 39.456692910000000000
          Width = 286.071120000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind11]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 17.000000000000000000
          Top = 97.511811020000000000
          Width = 332.409400000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsUnderline]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind3]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = 204.433070870000000000
          Width = 718.110700000000000000
          Height = 26.456692910000000000
          Fill.BackColor = 14540253
          Frame.ShadowWidth = 1.000000000000000000
          Frame.Typ = [ftLeft, ftRight]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 39.724409450000000000
          Top = 204.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 426.771653540000000000
          Top = 204.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 500.818897640000000000
          Top = 204.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 548.866141730000000000
          Top = 204.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 607.913385830000000000
          Top = 204.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 644.007874020000000000
          Top = 204.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 209.795275590000000000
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
          Top = 209.795275590000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[head1]')
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 430.244280000000000000
          Top = 209.795275590000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[head3]')
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 504.291590000000000000
          Top = 209.795275590000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49688#47049)
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 552.338900000000000000
          Top = 209.795275590000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51221#44032)
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 611.165740000000000000
          Top = 209.795275590000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '%')
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 646.653990000000000000
          Top = 209.795275590000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44552'  '#50529)
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 307.000000000000000000
          Top = 209.795275590000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[head2]')
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 304.000000000000000000
          Top = 204.433070870000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line26: TfrxLineView
          AllowVectorExport = True
          Left = 744.000000000000000000
          Top = 157.102350000000000000
          Height = 1.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 500.717070000000000000
          Top = 67.585824330000000000
          Width = 176.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind12]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 500.717070000000000000
          Top = 93.714955750000000000
          Width = 210.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind13]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 500.717070000000000000
          Top = 120.844087160000000000
          Width = 210.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind14]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 500.717070000000000000
          Top = 147.973218580000000000
          Width = 210.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind15]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 500.717070000000000000
          Top = 175.102350000000000000
          Width = 210.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[kind16]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 422.000000000000000000
          Top = 63.102350000000000000
          Width = 294.488250000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 422.000000000000000000
          Top = 90.102350000000000000
          Width = 294.488250000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 422.000000000000000000
          Top = 117.102350000000000000
          Width = 294.488250000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line21: TfrxLineView
          AllowVectorExport = True
          Left = 422.000000000000000000
          Top = 144.102350000000000000
          Width = 294.488250000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line22: TfrxLineView
          AllowVectorExport = True
          Left = 422.000000000000000000
          Top = 171.102350000000000000
          Width = 294.488250000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line23: TfrxLineView
          AllowVectorExport = True
          Left = 497.000000000000000000
          Top = 63.102350000000000000
          Height = 134.000000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 67.102350000000000000
          Width = 65.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824'    '#54364)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 94.102350000000000000
          Width = 65.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49324#50629#51088#48264#54840)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 121.102350000000000000
          Width = 65.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51452'    '#49548)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 148.102350000000000000
          Width = 65.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#54868#48264#54840)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 426.000000000000000000
          Top = 175.102350000000000000
          Width = 65.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54057#49828#48264#54840)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 679.952755910000000000
          Top = 67.585824330000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '('#51064')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 17.000000000000000000
          Top = 134.102350000000000000
          Width = 332.409400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '( '#50500#47000#50752' '#44057#51060'  '#32013#21697#54633#45768#45796' . )')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 9.000000000000000000
          Top = 174.102350000000000000
          Width = 404.220470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind4]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 309.921460000000000000
        Width = 718.110700000000000000
        DataSet = StringDS415_1
        DataSetName = 'StringDS415_1'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 26.456692910000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 4.645669290000000000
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
          Left = 307.000000000000000000
          Top = 4.645669290000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[pname]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 646.653990000000000000
          Top = 4.645669290000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 430.244280000000000000
          Top = 4.645669290000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[writer]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 504.291590000000000000
          Top = 4.645669290000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[quty]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 552.338900000000000000
          Top = 4.645669290000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[price]')
          ParentFont = False
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 500.818897640000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 548.866141730000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 607.913385830000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 39.724409450000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 426.771653540000000000
          Height = 26.456692910000000000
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
          Left = 644.007874020000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 611.165740000000000000
          Top = 4.645669290000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[rate]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 43.370130000000000000
          Top = 4.645669290000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[gname]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Left = 304.000000000000000000
          Height = 26.456692910000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 95.102350000000000000
        Top = 396.850650000000000000
        Width = 718.110700000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 539.000000000000000000
          Top = 76.149350000000000000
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
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 52.913385830000000000
          Frame.Typ = []
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Top = 26.456692910000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line24: TfrxLineView
          AllowVectorExport = True
          Left = 304.000000000000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line25: TfrxLineView
          AllowVectorExport = True
          Left = 426.771653540000000000
          Top = 0.149350000000000000
          Height = 52.913385830000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 5.149350000000000000
          Width = 291.023810000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49548'         '#44228)
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 32.149350000000000000
          Width = 291.023810000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45572'         '#44228)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 317.000000000000000000
          Top = 5.149350000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[pagequty]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 446.000000000000000000
          Top = 5.149350000000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[pagemoney]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 317.000000000000000000
          Top = 32.149350000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[sumquty]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 446.000000000000000000
          Top = 32.149350000000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[summoney]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 58.149350000000000000
          Width = 234.015770000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            #50696'  '#44552'  '#51452' :')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 8.000000000000000000
          Top = 76.149350000000000000
          Width = 234.015770000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            #44228#51340#48264#54840' :')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 269.000000000000000000
          Top = 58.149350000000000000
          Width = 444.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[message1]')
          ParentFont = False
        end
      end
    end
  end
  object StringDS415_2: TfrxUserDataSet
    UserName = 'StringDS415_2'
    Left = 775
    Top = 380
  end
  object StringDS415_1: TfrxUserDataSet
    UserName = 'StringDS415_1'
    Left = 868
    Top = 376
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = #50641#49472' '#54028#51068'|*.xls|'#47784#46304' '#54028#51068'|*.*'
    Left = 331
    Top = 465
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
    Left = 439
    Top = 465
  end
end

object BM703: TBM703
  Left = 0
  Top = 0
  Caption = #51648#48520#49688#51221#44288#47532' (BM703.T.7103)'
  ClientHeight = 583
  ClientWidth = 1008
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
    Top = 43
    Width = 1008
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -8
    ExplicitTop = 41
    ExplicitWidth = 927
  end
  object Label23: TLabel
    Left = 0
    Top = 531
    Width = 1008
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
    Width = 1008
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
    Top = 0
    Width = 1008
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object lblBranchName: TLabel
      Left = 5
      Top = 13
      Width = 8
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label34: TLabel
      Left = 705
      Top = 11
      Width = 80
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
    object Label52: TLabel
      Left = 394
      Top = 11
      Width = 80
      Height = 21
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
    object Label17: TLabel
      Left = 578
      Top = 15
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
      Left = 787
      Top = 11
      Width = 120
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = dtpFromDateKeyPress
    end
    object dtpFromDate: TDateTimePicker
      Left = 476
      Top = 11
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = dtpFromDateKeyPress
    end
    object dtpToDate: TDateTimePicker
      Left = 589
      Top = 11
      Width = 100
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = dtpFromDateKeyPress
    end
    object btnFind: TLMDButton
      Left = 923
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
      TabOrder = 3
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object cmbbxBranch: TComboBox
      Left = 245
      Top = 11
      Width = 145
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 4
      OnKeyDown = FormKeyDown
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 1008
    Height = 344
    Hint = ''
    Align = alTop
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 1002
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
      Width = 1002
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
      Width = 1002
      Height = 317
      Cursor = crDefault
      Align = alClient
      ColCount = 15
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
      OnRowChanging = grdMainRowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #51648#48520#51068#51088
        #46321#47197#51068#51088
        #47588#51077#52376#47749
        #50948'  '#53441'  '#51648'  '#48520
        ''
        ''
        #50612#51020#47564#44592#51068
        #50612#51020#48264#54840
        #51648#48520#45236#50669)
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
      FixedColWidth = 39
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
        39
        70
        70
        179
        114
        116
        125
        75
        75
        120
        74
        60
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
    Top = 564
    Width = 1008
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
    Width = 1008
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnClose: TLMDButton
      Left = 919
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
    object btnPayModify: TLMDButton
      Left = 652
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #49688#51221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnPayModifyClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPayModifyCancel: TLMDButton
      Left = 741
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
      OnClick = btnPayModifyCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPayDelete: TLMDButton
      Left = 830
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #49325#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnPayDeleteClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPayAppend: TLMDButton
      Left = 563
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #52628#44032#46321#47197
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnPayAppendClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object DetailPanel: TLMDSimplePanel
    Left = 0
    Top = 393
    Width = 1008
    Height = 138
    Hint = ''
    Align = alClient
    Bevel.BorderWidth = 1
    Bevel.Mode = bmCustom
    Color = clSilver
    TabOrder = 4
    object Label4: TLabel
      Left = 399
      Top = 11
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
      Left = 211
      Top = 11
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#48520#51068#51088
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
      Left = 213
      Top = 40
      Width = 298
      Height = 20
      Brush.Color = 10059111
    end
    object Shape3: TShape
      Left = 312
      Top = 60
      Width = 100
      Height = 20
      Brush.Color = 10059111
    end
    object Shape4: TShape
      Left = 213
      Top = 60
      Width = 100
      Height = 20
      Brush.Color = 10059111
    end
    object Shape5: TShape
      Left = 411
      Top = 60
      Width = 100
      Height = 20
      Brush.Color = 10059111
    end
    object Shape9: TShape
      Left = 511
      Top = 40
      Width = 291
      Height = 20
      Brush.Color = 10059111
    end
    object Label6: TLabel
      Left = 218
      Top = 44
      Width = 284
      Height = 11
      Alignment = taCenter
      AutoSize = False
      Caption = #51648'  '#48520'  '#44396'  '#48516
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label8: TLabel
      Left = 220
      Top = 64
      Width = 86
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #49688#49884#51648#48520
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 319
      Top = 64
      Width = 86
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#48520#44277#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label10: TLabel
      Left = 418
      Top = 64
      Width = 87
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #51221#44592#51648#48520
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label14: TLabel
      Left = 518
      Top = 44
      Width = 278
      Height = 11
      Alignment = taCenter
      AutoSize = False
      Caption = #51648'  '#48520'  '#45236'  '#50669
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Shape10: TShape
      Left = 211
      Top = 111
      Width = 100
      Height = 20
      Brush.Color = 10059111
    end
    object Shape11: TShape
      Left = 417
      Top = 111
      Width = 100
      Height = 20
      Brush.Color = 10059111
    end
    object Label15: TLabel
      Left = 217
      Top = 115
      Width = 86
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #50612#51020#47564#44592#51068
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object Label16: TLabel
      Left = 422
      Top = 115
      Width = 89
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #50612#51020#48264#54840
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object dtpPayDate: TDateTimePicker
      Left = 282
      Top = 11
      Width = 97
      Height = 20
      Date = 41653.000000000000000000
      Time = 0.619087592589494300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyPress = dtpPayDateKeyPress
    end
    object edtBizName: TEdit
      Left = 470
      Top = 11
      Width = 247
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnExit = edtBizNameExit
      OnKeyPress = edtBizNameKeyPress
    end
    object edtBizCode: TEdit
      Left = 717
      Top = 11
      Width = 76
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 12
      OnKeyPress = edtBizNameKeyPress
    end
    object memMemo: TMemo
      Left = 511
      Top = 60
      Width = 291
      Height = 41
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 11
    end
    object edtDraftFinishDate: TEdit
      Left = 313
      Top = 111
      Width = 100
      Height = 20
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 10
      ParentCtl3D = False
      TabOrder = 9
      OnExit = edtDraftFinishDateExit
      OnKeyPress = dtpPayDateKeyPress
    end
    object edtDraftNo: TEdit
      Left = 519
      Top = 111
      Width = 130
      Height = 20
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 12
      ParentCtl3D = False
      TabOrder = 10
      OnKeyPress = dtpPayDateKeyPress
    end
    object edtPayNo: TEdit
      Left = 666
      Top = 112
      Width = 130
      Height = 20
      AutoSize = False
      BevelInner = bvLowered
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 12
      ParentCtl3D = False
      TabOrder = 0
      Visible = False
      OnKeyPress = dtpPayDateKeyPress
    end
    object cedtCoCash: TCurrencyEdit
      Left = 212
      Top = 80
      Width = 100
      Height = 23
      AutoSize = False
      DisplayFormat = ',0;-,0'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 3
      OnKeyPress = dtpPayDateKeyPress
    end
    object cedtCoDraft: TCurrencyEdit
      Left = 312
      Top = 80
      Width = 100
      Height = 23
      AutoSize = False
      DisplayFormat = ',0;-,0'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 4
      OnKeyPress = dtpPayDateKeyPress
    end
    object cedtCoOnline: TCurrencyEdit
      Left = 411
      Top = 80
      Width = 100
      Height = 23
      AutoSize = False
      DisplayFormat = ',0;-,0'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      PosColor = clWindowText
      TabOrder = 5
      OnKeyPress = dtpPayDateKeyPress
    end
    object cedtCaCash: TCurrencyEdit
      Left = 930
      Top = 3
      Width = 50
      Height = 20
      AutoSize = False
      DisplayFormat = ',0;-,0'
      PosColor = clWindowText
      TabOrder = 6
      Visible = False
      OnKeyPress = dtpPayDateKeyPress
    end
    object cedtCaDraft: TCurrencyEdit
      Left = 930
      Top = 29
      Width = 50
      Height = 20
      AutoSize = False
      DisplayFormat = ',0;-,0'
      PosColor = clWindowText
      TabOrder = 7
      Visible = False
      OnKeyPress = dtpPayDateKeyPress
    end
    object cedtCaOnline: TCurrencyEdit
      Left = 930
      Top = 55
      Width = 50
      Height = 20
      AutoSize = False
      DisplayFormat = ',0;-,0'
      PosColor = clWindowText
      TabOrder = 8
      Visible = False
      OnKeyPress = dtpPayDateKeyPress
    end
  end
end

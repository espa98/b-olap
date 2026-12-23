object BM210: TBM210
  Left = 0
  Top = 0
  Caption = #47588#51077#46321#47197' (BM210.T.6001)'
  ClientHeight = 699
  ClientWidth = 1242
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
    Top = 647
    Width = 1242
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 30
    ExplicitWidth = 918
  end
  object Label25: TLabel
    Left = 0
    Top = 98
    Width = 1242
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -3
    ExplicitTop = 91
    ExplicitWidth = 930
  end
  object Label27: TLabel
    Left = 0
    Top = 0
    Width = 1242
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -16
    ExplicitWidth = 930
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1242
    Height = 64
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
      Width = 95
      Height = 20
      Caption = #8857#47588#51077#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 316
      Top = 6
      Width = 91
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#51068#51088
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
      Left = 527
      Top = 6
      Width = 90
      Height = 22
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
      Left = 892
      Top = 6
      Width = 90
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #51204#54364#51068#51088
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
    object Label8: TLabel
      Left = 85
      Top = 39
      Width = 80
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51204#54868#48264#54840
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 351
      Top = 39
      Width = 80
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #54057#49828#48264#54840
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label10: TLabel
      Left = 618
      Top = 39
      Width = 80
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #44396#48516
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label15: TLabel
      Left = 1074
      Top = 9
      Width = 8
      Height = 13
      Caption = '-'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtFindRegDate: TEdit
      Left = 410
      Top = 6
      Width = 90
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtFindBizName: TEdit
      Left = 620
      Top = 6
      Width = 192
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 5
      OnEnter = edtFindBizNameEnter
      OnExit = edtFindBizNameExit
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object edtFindChitNo1: TEdit
      Left = 985
      Top = 6
      Width = 86
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 6
      ParentCtl3D = False
      TabOrder = 6
      OnEnter = edtFindChitNo1Enter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindChitNo1KeyPress
    end
    object btnFind: TLMDButton
      Left = 1143
      Top = 5
      Width = 90
      Height = 53
      Hint = ''
      Caption = #51204#54364' '#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object edtFindBizCode: TEdit
      Left = 814
      Top = 6
      Width = 58
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
      OnEnter = edtFindBizCodeEnter
    end
    object edtFindChitNo2: TEdit
      Left = 1083
      Top = 6
      Width = 41
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 7
      OnEnter = edtFindChitNo2Enter
      OnExit = edtFindChitNo2Exit
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindChitNo2KeyPress
    end
    object edtFindPhone: TEdit
      Left = 166
      Top = 38
      Width = 160
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 2
    end
    object edtFindFaxNo: TEdit
      Left = 432
      Top = 38
      Width = 160
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 3
    end
    object edtFindMemo: TEdit
      Left = 700
      Top = 38
      Width = 422
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 4
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 250
    Width = 1242
    Height = 397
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
      Width = 1236
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#47588#51077#47785#47197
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
      ExplicitWidth = 924
    end
    object Label4: TLabel
      Left = 3
      Top = 21
      Width = 1236
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 337
      ExplicitWidth = 924
    end
    object lblCateName: TLabel
      Left = 900
      Top = 7
      Width = 84
      Height = 12
      Alignment = taRightJustify
      Caption = 'lblCateName'
      Color = 9211020
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
    end
    object Label6: TLabel
      Left = 14
      Top = 343
      Width = 80
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #45812' '#45817' '#51088
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label12: TLabel
      Left = 14
      Top = 369
      Width = 80
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #53685#54868#45236#50857
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label1: TLabel
      Left = 891
      Top = 348
      Width = 57
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #49548' '#44228
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label14: TLabel
      Left = 891
      Top = 370
      Width = 57
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #45572' '#44228
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label5: TLabel
      Left = 1137
      Top = 325
      Width = 90
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #48512#44032#50529
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label7: TLabel
      Left = 1024
      Top = 325
      Width = 110
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#44552#50529
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label13: TLabel
      Left = 950
      Top = 325
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #49688' '#47049
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object lblBuyRate: TLabel
      Left = 485
      Top = 7
      Width = 70
      Height = 12
      Caption = 'lblBuyRate'
      Color = 9211020
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
    end
    object lblBuyList: TLabel
      Left = 116
      Top = 7
      Width = 65
      Height = 12
      Caption = 'lblBuyList'
      Color = 9211020
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 1236
      Height = 288
      Cursor = crDefault
      Align = alTop
      ColCount = 30
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goColSizing]
      ParentCtl3D = False
      ParentFont = False
      PopupMenu = PopupMenu1
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = grdMainKeyPress
      OnKeyUp = grdMainKeyUp
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      OnGetFormat = grdMainGetFormat
      OnCellChanging = grdMainCellChanging
      OnClickSort = grdMainClickSort
      OnCanEditCell = grdMainCanEditCell
      OnGetEditorType = grdMainGetEditorType
      OnButtonClick = grdMainButtonClick
      OnComboChange = grdMainComboChange
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #49325#51228
        'No'
        #46020#49436#47749
        #52636#54032#49324#47749
        #51200#51088#47749
        #51221#44032
        #44396#48516
        '(%)'
        #45800#44032
        #49688#47049
        #44552#50529
        'VAT')
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 11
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
      FixedColWidth = 45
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
      MouseActions.DisjunctRowSelect = True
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
        45
        44
        382
        206
        129
        71
        47
        47
        67
        44
        83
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
        22)
      object grdExcel: TAdvStringGrid
        Left = 16
        Top = 52
        Width = 1141
        Height = 49
        Cursor = crDefault
        ColCount = 1
        Ctl3D = False
        DrawingStyle = gdsClassic
        FixedCols = 0
        RowCount = 2
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 2
        Visible = False
        HoverRowCells = [hcNormal, hcSelected]
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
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
        FixedRowHeight = 22
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        Flat = True
        FloatFormat = '%.0n'
        HoverButtons.Buttons = <>
        HoverButtons.Position = hbLeftFromColumnLeft
        HTMLSettings.ImageFolder = 'images'
        HTMLSettings.ImageBaseName = 'img'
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
        ShowDesignHelper = False
        SortSettings.DefaultFormat = ssAutomatic
        Version = '8.2.4.1'
        ColWidths = (
          64)
        RowHeights = (
          22
          22)
      end
    end
    object edtCallPerson: TEdit
      Left = 95
      Top = 343
      Width = 120
      Height = 18
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
    end
    object edtCallMemo: TEdit
      Left = 95
      Top = 369
      Width = 650
      Height = 18
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
    end
    object edtSummaryEa: TEdit
      Left = 950
      Top = 348
      Width = 70
      Height = 18
      Alignment = taCenter
      AutoSelect = False
      CharCase = ecUpperCase
      Color = clMoneyGreen
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      OnKeyDown = FormKeyDown
    end
    object edtSummaryMoney: TEdit
      Left = 1024
      Top = 348
      Width = 110
      Height = 18
      Alignment = taCenter
      AutoSelect = False
      CharCase = ecUpperCase
      Color = clMoneyGreen
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      OnKeyDown = FormKeyDown
    end
    object edtSummaryVat: TEdit
      Left = 1137
      Top = 348
      Width = 90
      Height = 18
      Alignment = taCenter
      AutoSelect = False
      CharCase = ecUpperCase
      Color = clMoneyGreen
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
      OnKeyDown = FormKeyDown
    end
    object edtTotalEa: TEdit
      Left = 950
      Top = 370
      Width = 70
      Height = 18
      Alignment = taCenter
      AutoSelect = False
      CharCase = ecUpperCase
      Color = clInactiveCaption
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
      OnKeyDown = FormKeyDown
    end
    object edtTotalMoney: TEdit
      Left = 1024
      Top = 370
      Width = 110
      Height = 18
      Alignment = taCenter
      AutoSelect = False
      CharCase = ecUpperCase
      Color = clInactiveCaption
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
      OnKeyDown = FormKeyDown
    end
    object edtTotalVat: TEdit
      Left = 1137
      Top = 370
      Width = 90
      Height = 18
      Alignment = taCenter
      AutoSelect = False
      CharCase = ecUpperCase
      Color = clInactiveCaption
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
      OnKeyDown = FormKeyDown
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 680
    Width = 1242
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
    Top = 650
    Width = 1242
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnRegist: TLMDButton
      Left = 960
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #46321#47197'(F8)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnRegistClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnBuyList: TLMDButton
      Left = 90
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #51204#54364#54788#54889
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnBuyListClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnGoodsFind: TLMDButton
      Left = 3
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #46020#49436#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnGoodsFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnClose: TLMDButton
      Left = 1146
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #45803#44592'(F9)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCall3: TLMDButton
      Left = 751
      Top = 2
      Width = 128
      Height = 25
      Hint = ''
      Caption = #48513#54540#47084#49828#51088#47308'(F12)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      PopupMenu = PopupMenu1
      TabOrder = 4
      OnClick = btnCall3Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnBizChange: TLMDButton
      Left = 177
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #47588#51077#52376#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnBizChangeClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCancel: TLMDButton
      Left = 1053
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #52712#49548'(F7)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object LMDButton1: TLMDButton
      Left = 264
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #48148#53076#46300#48156#54665
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = LMDButton1Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnAllChange: TLMDButton
      Left = 351
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #51068#44292#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnAllChangeClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCall1: TLMDButton
      Left = 521
      Top = 2
      Width = 110
      Height = 25
      Hint = ''
      Caption = #44368#48372#51088#47308'(F10)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      PopupMenu = PopupMenu1
      TabOrder = 9
      OnClick = btnCall1Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCall2: TLMDButton
      Left = 636
      Top = 2
      Width = 110
      Height = 25
      Hint = ''
      Caption = #48513#49468#51088#47308' (F11)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      PopupMenu = PopupMenu1
      TabOrder = 10
      OnClick = btnCall2Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object FindPanel: TLMDSimplePanel
    Left = 0
    Top = 101
    Width = 1242
    Height = 149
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
      Width = 1236
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = 
        '  '#9655' '#44160#49353#47785#47197'                                                        ' +
        '                                                                ' +
        '                                         '#9655' '#51452#47928#47785#47197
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
      Width = 1236
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = -9
      ExplicitWidth = 924
    end
    object Splitter1: TSplitter
      Left = 886
      Top = 24
      Width = 2
      Height = 122
      ExplicitLeft = 756
    end
    object grdOrder: TAdvStringGrid
      Left = 888
      Top = 24
      Width = 351
      Height = 122
      Cursor = crDefault
      Align = alClient
      ColCount = 11
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 2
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
      OnKeyPress = grdOrderKeyPress
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdOrderGetAlignment
      OnDblClickCell = grdOrderDblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #46020#49436#47749
        #52636#54032#49324#47749
        #49688#47049)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 3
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
      FixedColWidth = 25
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
        25
        167
        78
        64
        56
        41
        55
        48
        45
        77
        36)
      RowHeights = (
        22
        22)
    end
    object grdFind: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 883
      Height = 122
      Cursor = crDefault
      Align = alLeft
      ColCount = 15
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 2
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
      OnKeyPress = grdFindKeyPress
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdFindGetAlignment
      OnDblClickCell = grdFindDblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #48148#53076#46300
        #46020#49436#47749
        #52636#54032#49324#47749
        #51200#51088#47749
        #51221#44032
        #51116#44256
        #47588#51068#51077#51088
        #45824#48516#47448
        #51473#48516#47448)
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
      FixedColWidth = 26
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
        85
        239
        102
        62
        56
        48
        81
        85
        64
        36
        42
        64
        64
        64)
      RowHeights = (
        22
        22)
    end
  end
  object SearchPanel: TLMDSimplePanel
    Left = 0
    Top = 67
    Width = 1242
    Height = 31
    Hint = ''
    Align = alTop
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 1
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 5
    object Label11: TLabel
      Left = 13
      Top = 6
      Width = 100
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #46020#49436#53076#46300'('#47749')'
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
    object edtFindGoods: TEdit
      Left = 116
      Top = 6
      Width = 292
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsKeyPress
    end
    object btnGoodsAppend: TLMDButton
      Left = 420
      Top = 6
      Width = 113
      Height = 20
      Hint = ''
      Caption = 'GoodsAppend'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = btnGoodsAppendClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object DataChangePanel: TLMDSimplePanel
    Left = -269
    Top = 306
    Width = 307
    Height = 213
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    Visible = False
    object Label43: TLabel
      Left = 5
      Top = 29
      Width = 297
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
    object lblCaption: TLabel
      Left = 5
      Top = 5
      Width = 297
      Height = 24
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#51088#47308' '#51068#44292#48320#44221
      Color = 8224125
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
    object Label45: TLabel
      Left = 5
      Top = 32
      Width = 297
      Height = 3
      Align = alTop
      AutoSize = False
      Color = 6570793
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 42
      ExplicitWidth = 267
    end
    object Label16: TLabel
      Left = 61
      Top = 107
      Width = 70
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #47588' '#51077' '#50984
      Color = 10059111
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
    object Label17: TLabel
      Left = 61
      Top = 139
      Width = 70
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#44396#48516
      Color = 10059111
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
    object Label18: TLabel
      Left = 216
      Top = 111
      Width = 23
      Height = 12
      Caption = '(%)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 12
      Top = 45
      Width = 285
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #48320#44221#54616#44256#51088#54616#45716' '#54637#47785#51012' '#52404#53356#54620' '#54980' '#46321#47197#54616#49464#50836
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label21: TLabel
      Left = 61
      Top = 76
      Width = 70
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #49688'    '#47049
      Color = 10059111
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
    object Panel1: TPanel
      Left = 5
      Top = 183
      Width = 297
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 3
      object btnDataChange: TButton
        Left = 167
        Top = 2
        Width = 55
        Height = 21
        Caption = #48320#44221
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
        Left = 228
        Top = 2
        Width = 55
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
    object edtRateChange: TEdit
      Left = 134
      Top = 107
      Width = 82
      Height = 19
      Alignment = taRightJustify
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 2
    end
    object chkbxRateChange: TCheckBox
      Left = 46
      Top = 108
      Width = 15
      Height = 17
      TabOrder = 0
      OnClick = chkbxRateChangeClick
    end
    object chkbxBuyDivChange: TCheckBox
      Left = 46
      Top = 140
      Width = 15
      Height = 17
      TabOrder = 1
      OnClick = chkbxBuyDivChangeClick
    end
    object chkbxQutyChange: TCheckBox
      Left = 46
      Top = 76
      Width = 15
      Height = 17
      TabOrder = 4
      OnClick = chkbxQutyChangeClick
    end
    object edtQutyChange: TEdit
      Left = 134
      Top = 76
      Width = 82
      Height = 19
      Alignment = taRightJustify
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 5
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 5
    end
    object gbBuyDivKind: TGroupBox
      Left = 134
      Top = 137
      Width = 110
      Height = 24
      Enabled = False
      TabOrder = 6
      object rbBuyDivKind1: TRadioButton
        Left = 6
        Top = 4
        Width = 43
        Height = 17
        Caption = #50948#53441
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object rbBuyDivKind3: TRadioButton
        Left = 62
        Top = 4
        Width = 43
        Height = 17
        Caption = #54788#47588
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
  end
  object BarCodePrintPanel: TLMDSimplePanel
    Left = 1199
    Top = 207
    Width = 678
    Height = 305
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 7
    Visible = False
    object Label19: TLabel
      Left = 5
      Top = 25
      Width = 668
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
    object Label22: TLabel
      Left = 5
      Top = 5
      Width = 668
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #48148'  '#53076'  '#46300'  '#52636'  '#47141
      Color = 8224125
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitTop = 3
      ExplicitWidth = 267
    end
    object Label24: TLabel
      Left = 5
      Top = 28
      Width = 668
      Height = 3
      Align = alTop
      AutoSize = False
      Color = 6570793
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 42
      ExplicitWidth = 267
    end
    object Image4: TImage
      Left = 638
      Top = 37
      Width = 16
      Height = 16
      AutoSize = True
      Center = True
      Picture.Data = {
        07544269746D617036050000424D360500000000000036040000280000001000
        0000100000000100080000000000000100000000000000000000000100000000
        0000000000004000000080000000FF000000002000004020000080200000FF20
        0000004000004040000080400000FF400000006000004060000080600000FF60
        0000008000004080000080800000FF80000000A0000040A0000080A00000FFA0
        000000C0000040C0000080C00000FFC0000000FF000040FF000080FF0000FFFF
        0000000020004000200080002000FF002000002020004020200080202000FF20
        2000004020004040200080402000FF402000006020004060200080602000FF60
        2000008020004080200080802000FF80200000A0200040A0200080A02000FFA0
        200000C0200040C0200080C02000FFC0200000FF200040FF200080FF2000FFFF
        2000000040004000400080004000FF004000002040004020400080204000FF20
        4000004040004040400080404000FF404000006040004060400080604000FF60
        4000008040004080400080804000FF80400000A0400040A0400080A04000FFA0
        400000C0400040C0400080C04000FFC0400000FF400040FF400080FF4000FFFF
        4000000060004000600080006000FF006000002060004020600080206000FF20
        6000004060004040600080406000FF406000006060004060600080606000FF60
        6000008060004080600080806000FF80600000A0600040A0600080A06000FFA0
        600000C0600040C0600080C06000FFC0600000FF600040FF600080FF6000FFFF
        6000000080004000800080008000FF008000002080004020800080208000FF20
        8000004080004040800080408000FF408000006080004060800080608000FF60
        8000008080004080800080808000FF80800000A0800040A0800080A08000FFA0
        800000C0800040C0800080C08000FFC0800000FF800040FF800080FF8000FFFF
        80000000A0004000A0008000A000FF00A0000020A0004020A0008020A000FF20
        A0000040A0004040A0008040A000FF40A0000060A0004060A0008060A000FF60
        A0000080A0004080A0008080A000FF80A00000A0A00040A0A00080A0A000FFA0
        A00000C0A00040C0A00080C0A000FFC0A00000FFA00040FFA00080FFA000FFFF
        A0000000C0004000C0008000C000FF00C0000020C0004020C0008020C000FF20
        C0000040C0004040C0008040C000FF40C0000060C0004060C0008060C000FF60
        C0000080C0004080C0008080C000FF80C00000A0C00040A0C00080A0C000FFA0
        C00000C0C00040C0C00080C0C000FFC0C00000FFC00040FFC00080FFC000FFFF
        C0000000FF004000FF008000FF00FF00FF000020FF004020FF008020FF00FF20
        FF000040FF004040FF008040FF00FF40FF000060FF004060FF008060FF00FF60
        FF000080FF004080FF008080FF00FF80FF0000A0FF0040A0FF0080A0FF00FFA0
        FF0000C0FF0040C0FF0080C0FF00FFC0FF0000FFFF0040FFFF0080FFFF00FFFF
        FF00E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
        E3E3E304040404040404040404040404E3E3E304FFFFFFFFFFFFFFFFFFFFFF04
        E3E3E304FFFFFFFFFFFFFFFFFFFFFF04E3E3E304FFFFFFFF0CFFFFFFFFFFFF04
        E3E3E304FFFFFF0C0C0CFFFFFFFFFF04E3E3E304FFFF0C0C0C0C0CFFFFFFFF04
        E3E3E304FFFF0C0CFF0C0C0CFFFFFF04E3E3E304FFFF0CFFFFFF0C0C0CFFFF04
        E3E3E304FFFFFFFFFFFFFF0C0CFFFF04E3E3E30495FFFFFFFFFFFFFF0CFFFF04
        E3E3E304FF95FF95FFFFFFFFFFFFFF04E3E3E304FF95FFFFFFFFFFFFFFFFFF04
        E3E3E304040404040404040404040404E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
        E3E3}
      Transparent = True
      Visible = False
    end
    object Panel2: TPanel
      Left = 5
      Top = 275
      Width = 668
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 0
      object btnBarCodePrint: TButton
        Left = 547
        Top = 1
        Width = 55
        Height = 21
        Caption = #52636#47141
        TabOrder = 0
        OnClick = btnBarCodePrintClick
      end
      object btnBarCodePrintCancel: TButton
        Left = 608
        Top = 1
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnBarCodePrintCancelClick
      end
    end
    object grdBarCodeList: TAdvStringGrid
      Left = 5
      Top = 31
      Width = 668
      Height = 244
      Cursor = crDefault
      Align = alClient
      ColCount = 7
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 2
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
      OnGetAlignment = grdBarCodeListGetAlignment
      OnClickCell = grdBarCodeListClickCell
      OnCanEditCell = grdBarCodeListCanEditCell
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
        #49688#47049
        #51204#52404)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 6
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
      FixedColWidth = 30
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
        30
        275
        139
        68
        62
        41
        51)
      RowHeights = (
        22
        22)
    end
  end
  object PopupMenu1: TPopupMenu
    AutoHotkeys = maManual
    AutoLineReduction = maManual
    Left = 287
    Top = 387
    object mnuOrderAppend1: TMenuItem
      Caption = #52636#54801' '#51204#54364' '#48520#47084#50724#44592
      OnClick = mnuOrderAppend1Click
    end
    object mnuOrderAppend2: TMenuItem
      Caption = #48513#49468' '#51204#54364' '#48520#47084#50724#44592
      OnClick = mnuOrderAppend2Click
    end
    object mnuOrderAppend3: TMenuItem
      Caption = #48513#54540#47084#49828' '#51204#54364' '#48520#47084#50724#44592
      OnClick = mnuOrderAppend3Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnuOrderAppend4: TMenuItem
      Caption = #44368#48372' '#51204#54364' '#48520#47084#50724#44592
      OnClick = mnuOrderAppend4Click
    end
    object mnuExcelAppend1: TMenuItem
      Caption = #44368#48372' '#50641#49472#51204#54364' '#48520#47084#50724#44592
      OnClick = mnuExcelAppend1Click
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 292
    Top = 444
  end
  object ComPort1: TComPort
    BaudRate = br9600
    Port = 'COM1'
    Parity.Bits = prNone
    StopBits = sbOneStopBit
    DataBits = dbEight
    Events = [evRxChar, evTxEmpty, evRxFlag, evRing, evBreak, evCTS, evDSR, evError, evRLSD, evRx80Full]
    FlowControl.OutCTSFlow = False
    FlowControl.OutDSRFlow = False
    FlowControl.ControlDTR = dtrDisable
    FlowControl.ControlRTS = rtsDisable
    FlowControl.XonXoffOut = False
    FlowControl.XonXoffIn = False
    StoredProps = [spBasic]
    TriggersOnRxChar = True
    Left = 376
    Top = 444
  end
end

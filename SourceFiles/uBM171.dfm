object BM171: TBM171
  Left = 0
  Top = 0
  Caption = #49345#54408#48324#54665#49324#46321#47197' (BM171.T.1401)'
  ClientHeight = 743
  ClientWidth = 1094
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
    Width = 1094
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
    Width = 1094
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
    Top = 83
    Width = 1094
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
    Width = 1094
    Height = 80
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitTop = 8
    object Label26: TLabel
      Left = 11
      Top = 9
      Width = 152
      Height = 20
      Caption = #8857#49345#54408#48324#54665#49324#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 727
      Top = 49
      Width = 90
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #52636#54032#49324#47749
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
      Left = 291
      Top = 49
      Width = 90
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #46020#49436#47749'('#53076#46300')'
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
    object GroupBox1: TGroupBox
      Left = 294
      Top = 6
      Width = 265
      Height = 35
      TabOrder = 0
      object rbKind1: TRadioButton
        Left = 13
        Top = 9
        Width = 44
        Height = 14
        Caption = #46020#49436
        Checked = True
        TabOrder = 0
        TabStop = True
        OnClick = rbKind1Click
      end
      object rbKind2: TRadioButton
        Left = 70
        Top = 9
        Width = 46
        Height = 14
        Caption = #51020#48152
        TabOrder = 1
        OnClick = rbKind2Click
      end
      object rbKind3: TRadioButton
        Left = 133
        Top = 9
        Width = 46
        Height = 14
        Caption = #47928#44396
        TabOrder = 2
        OnClick = rbKind2Click
      end
      object rbKind4: TRadioButton
        Left = 196
        Top = 9
        Width = 46
        Height = 14
        Caption = #51105#54868
        TabOrder = 3
        OnClick = rbKind2Click
      end
    end
    object edtFindPubName: TEdit
      Left = 819
      Top = 49
      Width = 160
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 3
      OnEnter = edtFindPubNameEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object GroupBox2: TGroupBox
      Left = 565
      Top = 6
      Width = 415
      Height = 35
      TabOrder = 1
      object Label63: TLabel
        Left = 240
        Top = 10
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
      object chkbxOnCate: TCheckBox
        Left = 13
        Top = 9
        Width = 71
        Height = 17
        Caption = #45236#50857#48516#47448
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbxOnCateClick
      end
      object combxOncate1: TComboBox
        Left = 86
        Top = 7
        Width = 150
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 1
        OnChange = combxOncate1Change
        OnKeyPress = edtFindGoodsNameKeyPress
      end
      object combxOncate2: TComboBox
        Left = 252
        Top = 7
        Width = 150
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 2
        OnKeyPress = edtFindGoodsNameKeyPress
      end
    end
    object edtFindGoodsName: TEdit
      Left = 383
      Top = 49
      Width = 327
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnEnter = edtFindGoodsNameEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object btnFind: TLMDButton
      Left = 1005
      Top = 4
      Width = 80
      Height = 72
      Hint = ''
      Caption = #44160#49353#13#10'(F5)'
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
    object btnEventFind: TLMDButton
      Left = 10
      Top = 38
      Width = 100
      Height = 35
      Hint = ''
      Caption = #54624#51064' '#49345#54408' '#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = btnEventFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnMileageFind: TLMDButton
      Left = 116
      Top = 39
      Width = 100
      Height = 35
      Hint = ''
      Caption = #51201#47549' '#49345#54408' '#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = btnMileageFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcelLoad: TLMDButton
      Left = 180
      Top = 6
      Width = 100
      Height = 26
      Hint = ''
      Caption = 'Excel Load'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      Visible = False
      OnClick = btnExcelLoadClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 86
    Width = 1094
    Height = 605
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    ExplicitHeight = 478
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 1088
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
      Width = 1088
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
      Width = 1088
      Height = 578
      Cursor = crDefault
      Align = alClient
      ColCount = 21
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
      OnGetAlignment = grdMainGetAlignment
      OnCanEditCell = grdMainCanEditCell
      OnGetEditorType = grdMainGetEditorType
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
        #51221#44032
        #54624#51064#54665#49324
        ''
        ''
        #51201#47549#54665#49324
        ''
        '')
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
      ControlLook.NoDisabledCheckRadioLook = True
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
      FixedColWidth = 36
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
      SortSettings.Show = True
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ExplicitHeight = 451
      ColWidths = (
        36
        104
        349
        139
        61
        70
        70
        35
        70
        70
        36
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
      object ExcelLoadGrid: TAdvStringGrid
        Left = 403
        Top = 268
        Width = 308
        Height = 61
        Cursor = crDefault
        ColCount = 2
        Ctl3D = True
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
        TabOrder = 4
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
          'Larger than'
          'Smaller than'
          'Clear')
        FixedRowHeight = 22
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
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
      end
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 724
    Width = 1094
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
    ExplicitTop = 597
  end
  object BottomPanel: TPanel
    Left = 0
    Top = 694
    Width = 1094
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    ExplicitTop = 567
    object btnRegistEvent: TLMDButton
      Left = 619
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #54624#51064#51201#50857
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnRegistEventClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnOrdeBiz: TLMDButton
      Left = 100
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #50529#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnOrdeBizClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnEventDelete: TLMDButton
      Left = 6
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #54665#49324#52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnEventDeleteClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnClose: TLMDButton
      Left = 995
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
      TabOrder = 3
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPartSelect: TLMDButton
      Left = 381
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #48512#48516#49440#53469
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnPartSelectClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPartSelectCancel: TLMDButton
      Left = 475
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #48512#48516#52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnPartSelectCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnRegistMileage: TLMDButton
      Left = 713
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #51201#47549#44552#51201#50857
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnRegistMileageClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCancel: TLMDButton
      Left = 901
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object EventModifyPanel: TLMDSimplePanel
    Left = 76
    Top = 193
    Width = 307
    Height = 213
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 4
    Visible = False
    object Label43: TLabel
      Left = 5
      Top = 25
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
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #49345#54408#48324' '#54624#51064' '#51068#44292#51201#50857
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
    object Label45: TLabel
      Left = 5
      Top = 28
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
    object Label46: TLabel
      Left = 61
      Top = 49
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #49884#51089#51068#51088
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label47: TLabel
      Left = 61
      Top = 76
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51333#47308#51068#51088
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label8: TLabel
      Left = 61
      Top = 112
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #54624' '#51064' '#50984
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label9: TLabel
      Left = 61
      Top = 139
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #54624#51064#44552#50529
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label4: TLabel
      Left = 216
      Top = 116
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
    object Label6: TLabel
      Left = 216
      Top = 144
      Width = 25
      Height = 12
      Caption = '('#50896')'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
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
      TabOrder = 6
      object btnEventModify: TButton
        Left = 151
        Top = 2
        Width = 65
        Height = 21
        Caption = #51201#50857
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnEventModifyClick
      end
      object btnEventModifyCancel: TButton
        Left = 224
        Top = 2
        Width = 65
        Height = 21
        Caption = #52712#49548
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnEventModifyCancelClick
      end
    end
    object edtEventPrice: TEdit
      Left = 134
      Top = 138
      Width = 81
      Height = 18
      Alignment = taRightJustify
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 8
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 5
      OnExit = edtEventPriceExit
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object edtEventRate: TEdit
      Left = 134
      Top = 112
      Width = 82
      Height = 18
      Alignment = taRightJustify
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 4
      OnExit = edtEventRateExit
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object dtpEventFromDate: TDateTimePicker
      Left = 134
      Top = 49
      Width = 105
      Height = 20
      Date = 41662.000000000000000000
      Time = 0.064918263888102960
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object dtpEventToDate: TDateTimePicker
      Left = 134
      Top = 75
      Width = 105
      Height = 20
      Date = 41662.000000000000000000
      Time = 0.064918263888102960
      ImeName = 'Microsoft IME 2010'
      TabOrder = 3
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object chkbxEvent1: TCheckBox
      Left = 45
      Top = 113
      Width = 15
      Height = 17
      TabOrder = 0
      OnClick = chkbxEvent1Click
    end
    object chkbxEvent2: TCheckBox
      Left = 45
      Top = 139
      Width = 15
      Height = 17
      TabOrder = 1
      OnClick = chkbxEvent2Click
    end
  end
  object MileageModifyPanel: TLMDSimplePanel
    Left = 408
    Top = 188
    Width = 307
    Height = 185
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 5
    Visible = False
    object Label7: TLabel
      Left = 5
      Top = 25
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
    object Label10: TLabel
      Left = 5
      Top = 5
      Width = 297
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #49345#54408#48324' '#51201#47549#44552' '#51068#44292#51201#50857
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
      ExplicitLeft = 9
      ExplicitTop = 3
    end
    object Label11: TLabel
      Left = 5
      Top = 28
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
    object Label12: TLabel
      Left = 61
      Top = 49
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #49884#51089#51068#51088
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label13: TLabel
      Left = 61
      Top = 76
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51333#47308#51068#51088
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label14: TLabel
      Left = 61
      Top = 112
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51201' '#50857' '#50984
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label16: TLabel
      Left = 216
      Top = 116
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
    object Panel2: TPanel
      Left = 5
      Top = 155
      Width = 297
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 3
      object btnMileageModify: TButton
        Left = 154
        Top = 2
        Width = 65
        Height = 21
        Caption = #51201#50857
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnMileageModifyClick
      end
      object btnMileageModifyCancel: TButton
        Left = 225
        Top = 2
        Width = 65
        Height = 21
        Caption = #52712#49548
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnMileageModifyCancelClick
      end
    end
    object edtMileageRate: TEdit
      Left = 134
      Top = 112
      Width = 82
      Height = 18
      Alignment = taRightJustify
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 2
      OnExit = edtMileageRateExit
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object dtpMileageFromDate: TDateTimePicker
      Left = 134
      Top = 49
      Width = 105
      Height = 20
      Date = 41662.000000000000000000
      Time = 0.064918263888102960
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object dtpMileageToDate: TDateTimePicker
      Left = 134
      Top = 75
      Width = 105
      Height = 20
      Date = 41662.000000000000000000
      Time = 0.064918263888102960
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyPress = edtFindGoodsNameKeyPress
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
    Left = 225
    Top = 469
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Excel Files|*.xlsx; *.xls|All Files|*.*'
    Left = 79
    Top = 470
  end
end

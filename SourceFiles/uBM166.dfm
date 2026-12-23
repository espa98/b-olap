object BM166: TBM166
  Left = 0
  Top = 0
  Caption = #51452#47928#50696#51221#54788#54889' (BM166.T.1267)'
  ClientHeight = 616
  ClientWidth = 1112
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
    Width = 1112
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
    Width = 1112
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
    Top = 49
    Width = 1112
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1112
    Height = 46
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 11
      Top = 9
      Width = 133
      Height = 20
      Caption = #8857#51452#47928#50696#51221#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 408
      Top = 11
      Width = 80
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #45236#50857#48516#47448
      Color = 6570793
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      Visible = False
    end
    object grpbxKind1: TGroupBox
      Left = 282
      Top = 9
      Width = 107
      Height = 26
      Enabled = False
      TabOrder = 0
      Visible = False
      object rbKind2: TRadioButton
        Left = 8
        Top = 5
        Width = 42
        Height = 14
        Caption = #46020#49436
        Checked = True
        TabOrder = 0
        TabStop = True
        OnClick = rbKind2Click
      end
      object rbKind3: TRadioButton
        Left = 55
        Top = 5
        Width = 43
        Height = 14
        Caption = #51105#54868
        TabOrder = 1
        OnClick = rbKind3Click
      end
    end
    object btnFind: TLMDButton
      Left = 1019
      Top = 5
      Width = 83
      Height = 36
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
    object combxOncate1: TComboBox
      Left = 492
      Top = 11
      Width = 130
      Height = 20
      Ctl3D = False
      Enabled = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      Visible = False
      OnChange = combxOncate1Change
      OnKeyPress = combxOncate1KeyPress
    end
    object combxOncate2: TComboBox
      Left = 625
      Top = 11
      Width = 207
      Height = 20
      Ctl3D = False
      Enabled = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      Visible = False
      OnKeyPress = combxOncate1KeyPress
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 52
    Width = 1112
    Height = 512
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 1106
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
      Width = 1106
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
      Width = 1106
      Height = 485
      Cursor = crDefault
      Align = alClient
      ColCount = 21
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
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdMainGetAlignment
      OnGetFormat = grdMainGetFormat
      OnClickSort = grdMainClickSort
      OnCanSort = grdMainCanSort
      OnCanEditCell = grdMainCanEditCell
      OnButtonClick = grdMainButtonClick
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
        #47588#51077#52376#47749
        #51452#47928
        #51452#47928#48169#48277
        #49688#51221
        #49325#51228)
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
      ColWidths = (
        36
        397
        151
        99
        60
        140
        44
        77
        46
        64
        34
        34
        47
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
        Left = 33
        Top = 384
        Width = 996
        Height = 55
        Cursor = crDefault
        ColCount = 9
        Ctl3D = False
        DrawingStyle = gdsClassic
        FixedColor = clSilver
        FixedCols = 0
        RowCount = 2
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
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
        ColumnHeaders.Strings = (
          'NO'
          #48148#53076#46300
          #46020#49436#47749
          #52636#54032#49324#47749
          #51200#51088#47749
          #51221#44032
          #47588#51077#52376#47749
          #51452#47928#49688#47049
          #51452#47928#48169#48277)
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
        FixedColWidth = 36
        FixedRowHeight = 22
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -13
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
        SortSettings.DefaultFormat = ssAutomatic
        VAlignment = vtaCenter
        Version = '8.2.4.1'
        ColWidths = (
          36
          102
          172
          95
          99
          64
          109
          64
          64)
        RowHeights = (
          22
          22)
      end
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 597
    Width = 1112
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
    Width = 1112
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnClose: TLMDButton
      Left = 1011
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
      Left = 3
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
      Left = 94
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
      Left = 185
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
  object OrderGoodsPanel: TLMDSimplePanel
    Left = 341
    Top = 145
    Width = 411
    Height = 279
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 4
    Visible = False
    object Label65: TLabel
      Left = 5
      Top = 25
      Width = 401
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
    object Label66: TLabel
      Left = 5
      Top = 5
      Width = 401
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #51452' '#47928' '#49688' '#51221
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
      ExplicitLeft = 7
      ExplicitTop = 3
      ExplicitWidth = 407
    end
    object Label67: TLabel
      Left = 5
      Top = 28
      Width = 401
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
    object Label68: TLabel
      Left = 16
      Top = 103
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #52636#54032#49324#47749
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
    object Label69: TLabel
      Left = 16
      Top = 81
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #46020' '#49436' '#47749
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
    object Label70: TLabel
      Left = 16
      Top = 222
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51068#50896#54868#51648#51216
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
    object Label71: TLabel
      Left = 16
      Top = 174
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#47928#49688#47049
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
    object Label74: TLabel
      Left = 16
      Top = 151
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#44396#48516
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
    object Label75: TLabel
      Left = 16
      Top = 125
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51221'      '#44032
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
    object Label2: TLabel
      Left = 16
      Top = 59
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#47928#51068#51088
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
    object Label6: TLabel
      Left = 16
      Top = 198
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
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label16: TLabel
      Left = 212
      Top = 60
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #44396'     '#48516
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
    object Label17: TLabel
      Left = 212
      Top = 152
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47588' '#51077' '#50984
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
    object Label18: TLabel
      Left = 16
      Top = 37
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#47928#51648#51216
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
    object Label22: TLabel
      Left = 212
      Top = 174
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#47928#48169#48277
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
    object edtModifyPubName: TEdit
      Left = 86
      Top = 103
      Width = 307
      Height = 20
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 11
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyGoodsName: TEdit
      Left = 86
      Top = 81
      Width = 307
      Height = 20
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 10
      OnKeyPress = combxOncate1KeyPress
    end
    object Panel4: TPanel
      Left = 5
      Top = 249
      Width = 401
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 19
      object btnOrderModify: TButton
        Left = 271
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnOrderModifyClick
      end
      object btnOrderModifyCancel: TButton
        Left = 332
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnOrderModifyCancelClick
      end
    end
    object edtModifyQuty: TEdit
      Left = 85
      Top = 174
      Width = 85
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 15
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyPrice: TEdit
      Left = 86
      Top = 125
      Width = 120
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 12
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyOrderBranchCode: TEdit
      Left = 272
      Top = 223
      Width = 45
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 4
      Visible = False
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyGoodsCode: TEdit
      Left = 206
      Top = 81
      Width = 139
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 2
      Visible = False
      OnKeyPress = combxOncate1KeyPress
    end
    object cmbbxOrderBranch: TComboBox
      Left = 86
      Top = 222
      Width = 180
      Height = 20
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 18
      OnChange = cmbbxOrderBranchChange
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyOrderDate: TEdit
      Left = 86
      Top = 59
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 13
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 9
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyBizName: TEdit
      Left = 85
      Top = 197
      Width = 204
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 17
      OnChange = edtModifyBizNameChange
      OnEnter = edtModifyBizNameEnter
      OnExit = edtModifyBizNameExit
      OnKeyDown = edtModifyBizNameKeyDown
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyBizCode: TEdit
      Left = 288
      Top = 197
      Width = 57
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 3
      OnKeyPress = combxOncate1KeyPress
    end
    object lstbxModifyBiz: TListBox
      Left = 246
      Top = 199
      Width = 29
      Height = 10
      ImeName = 'Microsoft IME 2010'
      ItemHeight = 12
      TabOrder = 0
      Visible = False
      OnDblClick = lstbxModifyBizDblClick
      OnKeyPress = lstbxModifyBizKeyPress
    end
    object GroupBox1: TGroupBox
      Left = 267
      Top = 34
      Width = 123
      Height = 24
      TabOrder = 1
      object rbKind1: TRadioButton
        Left = 10
        Top = 4
        Width = 50
        Height = 14
        Caption = #46020#49436
        Checked = True
        TabOrder = 0
        TabStop = True
      end
      object RadioButton1: TRadioButton
        Left = 66
        Top = 4
        Width = 50
        Height = 14
        Caption = #51105#54868
        TabOrder = 1
      end
    end
    object edtModifySpecialName: TEdit
      Left = 282
      Top = 60
      Width = 75
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 13
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 8
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyBuyRate: TEdit
      Left = 282
      Top = 152
      Width = 92
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 14
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyBranchName: TEdit
      Left = 86
      Top = 37
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 13
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 7
      OnKeyPress = combxOncate1KeyPress
    end
    object edtModifyBranchCode: TEdit
      Left = 205
      Top = 37
      Width = 45
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 5
      Visible = False
    end
    object edtModifySpecialFlag: TEdit
      Left = 356
      Top = 60
      Width = 37
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 6
      Visible = False
      OnKeyPress = combxOncate1KeyPress
    end
    object cmbbxModifyDivName: TComboBox
      Left = 86
      Top = 151
      Width = 84
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 13
      OnChange = cmbbxModifyDivNameChange
      OnKeyPress = combxOncate1KeyPress
      Items.Strings = (
        '  '#50948' '#53441
        '  '#54788' '#47588)
    end
    object edtModifyDivFlag: TEdit
      Left = 173
      Top = 152
      Width = 30
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 20
      Visible = False
      OnKeyPress = combxOncate1KeyPress
    end
    object cmbbxOrderFlag: TComboBox
      Left = 283
      Top = 174
      Width = 91
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 16
      OnKeyPress = combxOncate1KeyPress
      Items.Strings = (
        ' FaxServer'
        ' E-Mail'
        ' Fax'
        ' Tel')
    end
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
    Left = 133
    Top = 369
  end
  object Report166: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    PrintOptions.ShowDialog = False
    ReportOptions.CreateDate = 41754.475666550900000000
    ReportOptions.LastChange = 41914.502962777780000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report166GetValue
    Left = 221
    Top = 364
    Datasets = <
      item
        DataSet = StringDS166
        DataSetName = 'StringDS166'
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
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 98.267780000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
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
            #51452' '#47928' '#50696' '#51221' '#54788' '#54889)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 25.456692910000000000
          Width = 415.748300000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 48.511811020000000000
          Width = 415.748300000000000000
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
          Width = 1084.724433860000000000
          Height = 26.456710000000000000
          Fill.BackColor = cl3DLight
          Frame.ShadowWidth = 1.000000000000000000
          Frame.Typ = [ftLeft, ftRight]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 51.724409450000000000
          Top = 71.433070870000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 373.771653540000000000
          Top = 71.433070870000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 532.818897640000000000
          Top = 71.433070870000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 646.866141730000000000
          Top = 71.433070870000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 722.913385830000000000
          Top = 71.433070870000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 947.960629920000000000
          Top = 71.433070870000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 879.007874020000000000
          Top = 71.433070870000000000
          Height = 26.456710000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 76.795275590000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 56.370130000000000000
          Top = 76.795275590000000000
          Width = 313.700990000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #46020#49436#47749)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 377.976500000000000000
          Top = 76.795275590000000000
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #52636#54032#49324#47749)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 537.244280000000000000
          Top = 76.795275590000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51200#51088#47749)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 651.291590000000000000
          Top = 76.795275590000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51221#44032)
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 727.338900000000000000
          Top = 76.795275590000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47588#51077#52376#47749)
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 883.165740000000000000
          Top = 76.795275590000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51452#47928#49688#47049)
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 951.653990000000000000
          Top = 76.795275590000000000
          Width = 129.488250000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51452#47928#48169#48277)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 177.637910000000000000
        Width = 1084.725110000000000000
        DataSet = StringDS166
        DataSetName = 'StringDS166'
        RowCount = 0
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 1084.724433860000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.645669290000000000
          Width = 45.354360000000000000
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
          Left = 56.370130000000000000
          Top = 3.645669290000000000
          Width = 313.700990000000000000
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
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 377.976500000000000000
          Top = 3.645669290000000000
          Width = 151.181200000000000000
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
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 537.244280000000000000
          Top = 3.645669290000000000
          Width = 105.826840000000000000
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
          Left = 651.291590000000000000
          Top = 3.645669290000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[price]')
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 727.338900000000000000
          Top = 3.645669290000000000
          Width = 147.401670000000000000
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
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 883.165740000000000000
          Top = 3.645669290000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[quty]')
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 532.818897640000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 646.866141730000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 722.913385830000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 879.007874020000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 51.724409450000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 373.771653540000000000
          Height = 22.677180000000000000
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
          Left = 947.960629920000000000
          Height = 22.677180000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 951.653990000000000000
          Top = 3.645669290000000000
          Width = 129.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[send]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 260.787570000000000000
        Width = 1084.725110000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 907.000000000000000000
          Top = 3.212430000000000000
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
    end
  end
  object StringDS166: TfrxUserDataSet
    UserName = 'StringDS166'
    Left = 284
    Top = 364
  end
end

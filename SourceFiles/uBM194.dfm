object BM194: TBM194
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #50900#48324' '#54924#50896#54788#54889' (BM194.T.1094)'
  ClientHeight = 791
  ClientWidth = 1238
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
    Top = 0
    Width = 1238
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 24
    ExplicitWidth = 918
  end
  object Label3: TLabel
    Left = 0
    Top = 48
    Width = 1238
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 6
    ExplicitTop = 7
    ExplicitWidth = 948
  end
  object Label6: TLabel
    Left = 104
    Top = 317
    Width = 5
    Height = 12
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = #44404#47548
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1238
    Height = 45
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label9: TLabel
      Left = 374
      Top = 13
      Width = 80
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
    object Label10: TLabel
      Left = 543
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
    object Label11: TLabel
      Left = 130
      Top = 13
      Width = 80
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#51216#44396#48516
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
      Left = 15
      Top = 5
      Width = 100
      Height = 36
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object edtSpinYear: TSpinEdit
      Left = 457
      Top = 12
      Width = 80
      Height = 21
      AutoSize = False
      MaxValue = 0
      MinValue = 0
      TabOrder = 0
      Value = 0
    end
    object cmbbxSelectBranch: TComboBox
      Left = 216
      Top = 13
      Width = 149
      Height = 20
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnKeyDown = FormKeyDown
    end
  end
  object DetailPanel: TPanel
    Left = 0
    Top = 51
    Width = 1238
    Height = 710
    Align = alClient
    BevelOuter = bvNone
    BevelWidth = 3
    BorderWidth = 3
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    ExplicitHeight = 557
    object Label2: TLabel
      Left = 3
      Top = 357
      Width = 1232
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
      ExplicitLeft = 0
      ExplicitTop = 186
      ExplicitWidth = 816
    end
    object Label4: TLabel
      Left = 3
      Top = 3
      Width = 1232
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
    object Label1: TLabel
      Left = 3
      Top = 375
      Width = 1232
      Height = 2
      Align = alTop
      AutoSize = False
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitTop = 321
      ExplicitWidth = 816
    end
    object Label7: TLabel
      Left = 3
      Top = 355
      Width = 1232
      Height = 2
      Align = alTop
      AutoSize = False
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitLeft = 23
      ExplicitTop = 303
      ExplicitWidth = 816
    end
    object Label8: TLabel
      Left = 3
      Top = 353
      Width = 1232
      Height = 2
      Align = alTop
      AutoSize = False
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitLeft = -41
      ExplicitTop = 19
      ExplicitWidth = 942
    end
    object lblMessage: TLabel
      Left = 104
      Top = 317
      Width = 5
      Height = 12
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdDetail1: TAdvStringGrid
      Left = 3
      Top = 21
      Width = 1232
      Height = 332
      Cursor = crDefault
      Align = alTop
      ColCount = 18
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
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdDetail1GetCellColor
      OnGetAlignment = grdDetail1GetAlignment
      OnGetFormat = grdDetail1GetFormat
      OnRowChanging = grdDetail1RowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #51068#51088'('#50900')'
        #44256#44061#54788#54889' / '#47749
        ''
        ''
        ''
        ''
        ''
        #54032#47588#54788#54889' / '#44552#50529
        ''
        ''
        ''
        ''
        ''
        #51201#47549#44552#54788#54889
        '')
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 14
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
      FixedColWidth = 75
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
      ExplicitTop = 19
      ColWidths = (
        75
        70
        65
        65
        65
        76
        52
        95
        95
        95
        101
        95
        39
        119
        64
        64
        64
        64)
      RowHeights = (
        22
        22
        22
        22)
    end
    object grdDetail2: TAdvStringGrid
      Left = 3
      Top = 377
      Width = 1232
      Height = 330
      Cursor = crDefault
      Align = alClient
      ColCount = 18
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
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 1
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdDetail2GetCellColor
      OnGetAlignment = grdDetail2GetAlignment
      OnGetFormat = grdDetail1GetFormat
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #51068#51088
        #44256#44061#54788#54889' / '#47749
        ''
        ''
        ''
        ''
        ''
        #54032#47588#54788#54889' / '#44552#50529
        ''
        ''
        ''
        ''
        ''
        #51201#47549#44552#54788#54889
        '')
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 14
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
      FixedColWidth = 75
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
      ExplicitHeight = 177
      ColWidths = (
        75
        70
        65
        65
        65
        75
        53
        95
        95
        95
        105
        95
        39
        120
        64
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
  object Panel4: TPanel
    Left = 0
    Top = 761
    Width = 1238
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    ExplicitTop = 608
    object btnClose: TLMDButton
      Left = 1144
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
      Left = 559
      Top = 3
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
      TabOrder = 1
      Visible = False
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 650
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
      TabOrder = 2
      Visible = False
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 11
      Top = 3
      Width = 100
      Height = 25
      Hint = ''
      Caption = #50900#48324'/'#50641#49472#51200#51109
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
    object btnExcelDetail: TLMDButton
      Left = 117
      Top = 3
      Width = 100
      Height = 25
      Hint = ''
      Caption = #51068#48324'/'#50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnExcelDetailClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object Report194: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41904.530332939820000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report194GetValue
    Left = 140
    Top = 296
    Datasets = <
      item
        DataSet = StringDS194
        DataSetName = 'StringDS194'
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
          Left = 594.944881890000000000
          Top = 126.102350000000000000
          Width = 98.267718980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 496.874015750000000000
          Top = 126.102350000000000000
          Width = 98.267718980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 391.086614170000000000
          Top = 126.102350000000000000
          Width = 105.826778980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 274.850393700000000000
          Top = 126.102350000000000000
          Width = 71.055125430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 211.157480310000000000
          Top = 126.102350000000000000
          Width = 63.496065430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 391.086614170000000000
          Top = 102.047244090000000000
          Width = 452.787401574803000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 75.968503940000000000
          Top = 102.047244090000000000
          Width = 314.834645669291000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 75.968503940000000000
          Top = 126.102350000000000000
          Width = 71.055125430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952755905512000
          Top = 102.094488190000000000
          Width = 75.590551181102400000
          Height = 47.622047240000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.779530000000000000
          Width = 1043.330706220000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #50900' '#48324' '#54924' '#50896' '#54788' '#54889)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 71.921259840000000000
          Width = 751.331170000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 768.803650000000000000
          Top = 45.102350000000000000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branch]')
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 768.803650000000000000
          Top = 71.921259840000000000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDate]')
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 3.267716540000000000
          Top = 118.677165350000000000
          Width = 69.165351890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51068#51088)
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 844.000000000000000000
          Top = 102.047244090000000000
          Width = 203.338582680000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape36: TfrxShapeView
          AllowVectorExport = True
          Left = 147.062992130000000000
          Top = 126.102350000000000000
          Width = 63.496065430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 346.015748030000000000
          Top = 126.102350000000000000
          Width = 44.598415430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 693.000000000000000000
          Top = 126.102350000000000000
          Width = 105.826778980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape25: TfrxShapeView
          AllowVectorExport = True
          Left = 799.000000000000000000
          Top = 126.102350000000000000
          Width = 44.598415430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape27: TfrxShapeView
          AllowVectorExport = True
          Left = 844.000000000000000000
          Top = 126.102350000000000000
          Width = 98.267718980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape28: TfrxShapeView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 126.102350000000000000
          Width = 105.070863700000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 45.102350000000000000
          Width = 751.331170000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 79.000000000000000000
          Top = 106.102350000000000000
          Width = 307.283471890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44256' '#44061' '#54788' '#54889)
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 79.000000000000000000
          Top = 130.102350000000000000
          Width = 65.385821890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#52404)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 150.000000000000000000
          Top = 130.102350000000000000
          Width = 57.826761890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'VIP')
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 214.000000000000000000
          Top = 130.102350000000000000
          Width = 57.826761890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51068#48152)
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 278.000000000000000000
          Top = 130.102350000000000000
          Width = 65.385821890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54924#50896#44228)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 349.000000000000000000
          Top = 130.102350000000000000
          Width = 38.929111890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 395.000000000000000000
          Top = 130.102350000000000000
          Width = 99.401591890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#52404)
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 500.000000000000000000
          Top = 130.102350000000000000
          Width = 91.842531890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'VIP')
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 395.000000000000000000
          Top = 106.102350000000000000
          Width = 444.503941890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54032' '#47588' '#54788' '#54889)
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 598.000000000000000000
          Top = 130.102350000000000000
          Width = 91.842531890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51068#48152)
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 697.000000000000000000
          Top = 130.102350000000000000
          Width = 99.401591890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54924#50896#44228)
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 802.000000000000000000
          Top = 130.102350000000000000
          Width = 38.929111890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 847.000000000000000000
          Top = 130.102350000000000000
          Width = 91.842531890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51201#47549#44552#50529)
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 947.000000000000000000
          Top = 130.102350000000000000
          Width = 95.622061890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49324#50857#51201#47549#44552)
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 848.000000000000000000
          Top = 106.102350000000000000
          Width = 193.889841890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51201' '#47549' '#54788' '#54889)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS194
        DataSetName = 'StringDS194'
        RowCount = 0
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 594.944881890000000000
          Top = 0.377952760000000000
          Width = 98.267718980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 496.874015750000000000
          Top = 0.377952760000000000
          Width = 98.267718980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 391.086614170000000000
          Top = 0.377952760000000000
          Width = 105.826778980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 346.015748030000000000
          Top = 0.377952760000000000
          Width = 44.598415430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 274.850393700000000000
          Top = 0.377952760000000000
          Width = 71.055125430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 211.157480310000000000
          Top = 0.377952760000000000
          Width = 63.496065430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 75.968503940000000000
          Top = 0.377952760000000000
          Width = 71.055125430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 0.377952760000000000
          Width = 75.590551180000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape37: TfrxShapeView
          AllowVectorExport = True
          Left = 147.062992130000000000
          Top = 0.377952760000000000
          Width = 63.496065430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape30: TfrxShapeView
          AllowVectorExport = True
          Left = 693.000000000000000000
          Top = 0.377952760000000000
          Width = 105.826778980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 799.000000000000000000
          Top = 0.377952760000000000
          Width = 44.598415430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape34: TfrxShapeView
          AllowVectorExport = True
          Left = 844.000000000000000000
          Top = 0.377952760000000000
          Width = 98.267718980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape35: TfrxShapeView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 0.377952760000000000
          Width = 105.070863700000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 2.267716540000000000
          Top = 3.448670000000000000
          Width = 72.944881890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[dates]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 79.000000000000000000
          Top = 3.448670000000000000
          Width = 65.385821890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[mem1]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 150.000000000000000000
          Top = 3.448670000000000000
          Width = 57.826761890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[mem2]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 214.000000000000000000
          Top = 3.448670000000000000
          Width = 57.826761890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[mem3]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 278.000000000000000000
          Top = 3.448670000000000000
          Width = 65.385821890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[mem4]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 349.000000000000000000
          Top = 3.448670000000000000
          Width = 38.929111890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[per1]')
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 395.000000000000000000
          Top = 3.448670000000000000
          Width = 99.401591890000000000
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
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 500.000000000000000000
          Top = 3.448670000000000000
          Width = 91.842531890000000000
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
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 598.000000000000000000
          Top = 3.448670000000000000
          Width = 91.842531890000000000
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
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 697.000000000000000000
          Top = 3.448670000000000000
          Width = 99.401591890000000000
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
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 802.000000000000000000
          Top = 3.448670000000000000
          Width = 38.929111890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[per2]')
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 847.000000000000000000
          Top = 3.448670000000000000
          Width = 91.842531890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[point1]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 947.000000000000000000
          Top = 3.448670000000000000
          Width = 95.622061890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[point2]')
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
          Left = 935.882500000000000000
          Top = 26.000000000000000000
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
          Width = 75.590551180000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape31: TfrxShapeView
          AllowVectorExport = True
          Left = 147.062992130000000000
          Top = 0.377952760000000000
          Width = 63.496065430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape33: TfrxShapeView
          AllowVectorExport = True
          Left = 211.157480310000000000
          Top = 0.377952760000000000
          Width = 63.496065430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 274.850393700000000000
          Top = 0.377952760000000000
          Width = 71.055125430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 346.015748030000000000
          Top = 0.377952760000000000
          Width = 44.598415430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 391.086614170000000000
          Top = 0.377952760000000000
          Width = 105.826778980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 496.874015750000000000
          Top = 0.377952760000000000
          Width = 98.267718980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 75.968503940000000000
          Top = 0.377952760000000000
          Width = 71.055125430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape38: TfrxShapeView
          AllowVectorExport = True
          Left = 594.944881890000000000
          Top = 0.377952760000000000
          Width = 98.267718980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape39: TfrxShapeView
          AllowVectorExport = True
          Left = 693.000000000000000000
          Top = 0.377952760000000000
          Width = 105.826778980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape40: TfrxShapeView
          AllowVectorExport = True
          Left = 799.000000000000000000
          Top = 0.377952760000000000
          Width = 44.598415430000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape41: TfrxShapeView
          AllowVectorExport = True
          Left = 844.000000000000000000
          Top = 0.377952760000000000
          Width = 98.267718980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape42: TfrxShapeView
          AllowVectorExport = True
          Left = 942.000000000000000000
          Top = 0.377952760000000000
          Width = 105.070863700000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 3.267716540000000000
          Top = 4.299010000000000000
          Width = 69.165351890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633' '#44228)
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 79.000000000000000000
          Top = 4.299010000000000000
          Width = 65.385821890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smem1]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 150.000000000000000000
          Top = 4.299010000000000000
          Width = 57.826761890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smem2]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 214.000000000000000000
          Top = 4.299010000000000000
          Width = 57.826761890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smem3]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 278.000000000000000000
          Top = 4.299010000000000000
          Width = 65.385821890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smem4]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 349.000000000000000000
          Top = 4.299010000000000000
          Width = 38.929111890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sper1]')
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 395.000000000000000000
          Top = 4.299010000000000000
          Width = 99.401591890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney1]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 500.000000000000000000
          Top = 4.299010000000000000
          Width = 91.842531890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney2]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 598.000000000000000000
          Top = 4.299010000000000000
          Width = 91.842531890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney3]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 697.000000000000000000
          Top = 4.299010000000000000
          Width = 99.401591890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney4]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 802.000000000000000000
          Top = 4.299010000000000000
          Width = 38.929111890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[sper2]')
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 847.000000000000000000
          Top = 4.299010000000000000
          Width = 91.842531890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[spoint1]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 947.000000000000000000
          Top = 4.299010000000000000
          Width = 95.622061890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[spoint2]')
          ParentFont = False
        end
      end
    end
  end
  object StringDS194: TfrxUserDataSet
    UserName = 'StringDS194'
    Left = 227
    Top = 296
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdDetail1
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 315
    Top = 241
  end
end

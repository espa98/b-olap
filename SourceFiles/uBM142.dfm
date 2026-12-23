object BM142: TBM142
  Left = 0
  Top = 0
  Caption = #46020#49436#44160#49353' (BM142.T.1203)'
  ClientHeight = 784
  ClientWidth = 1426
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = #47569#51008' '#44256#46357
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
  TextHeight = 20
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1426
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
    Top = 732
    Width = 1426
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 565
    ExplicitWidth = 930
  end
  object Label1: TLabel
    Left = 0
    Top = 169
    Width = 1426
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
    Width = 1426
    Height = 166
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 16
      Top = 6
      Width = 95
      Height = 20
      Caption = #8857#46020#49436#44160#49353
      Color = 8224125
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = True
      Layout = tlCenter
    end
    object lblBranchName: TLabel
      Left = 128
      Top = 8
      Width = 352
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = 'lblBranchName'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 52
      Top = 36
      Width = 110
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #46020#49436#53076#46300
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label15: TLabel
      Left = 52
      Top = 67
      Width = 110
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #46020#49436#47749
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label16: TLabel
      Left = 52
      Top = 98
      Width = 110
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #52636#54032#49324#47749
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label17: TLabel
      Left = 52
      Top = 129
      Width = 110
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #51200#51088#47749
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object edtFindCode: TEdit
      Left = 166
      Top = 36
      Width = 400
      Height = 26
      AutoSize = False
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnEnter = edtFindCodeEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object edtFindGoodsName: TEdit
      Left = 166
      Top = 67
      Width = 400
      Height = 26
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnChange = edtFindGoodsNameChange
      OnExit = edtFindGoodsNameExit
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object edtFindPubName: TEdit
      Left = 166
      Top = 98
      Width = 400
      Height = 26
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 3
      OnEnter = edtFindPubNameEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object edtFindWriter: TEdit
      Left = 166
      Top = 129
      Width = 400
      Height = 26
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 4
      OnEnter = edtFindWriterEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsNameKeyPress
    end
    object chkbxGoodsNameInclude: TCheckBox
      Left = 574
      Top = 71
      Width = 109
      Height = 18
      Caption = #51473#44036#50612' '#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object GroupBox1: TGroupBox
      Left = 902
      Top = 18
      Width = 413
      Height = 45
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      object Label4: TLabel
        Left = 255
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
      object chkbxPubDate: TCheckBox
        Left = 48
        Top = 12
        Width = 90
        Height = 17
        Caption = #49888#44036#51068#51088
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        State = cbChecked
        TabOrder = 0
        OnClick = chkbxPubDateClick
      end
      object dtpFromDate: TDateTimePicker
        Left = 147
        Top = 8
        Width = 100
        Height = 25
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        ParentFont = False
        TabOrder = 1
      end
      object dtpToDate: TDateTimePicker
        Left = 273
        Top = 8
        Width = 100
        Height = 25
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        ParentFont = False
        TabOrder = 2
      end
    end
    object GroupBox2: TGroupBox
      Left = 844
      Top = 77
      Width = 471
      Height = 45
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      object Label6: TLabel
        Left = 274
        Top = 14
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
      object chkbxOnCate: TCheckBox
        Left = 18
        Top = 13
        Width = 84
        Height = 17
        Caption = #49345#54408#48516#47448
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        State = cbChecked
        TabOrder = 0
        OnClick = chkbxOnCateClick
      end
      object combxOncate1: TComboBox
        Left = 106
        Top = 9
        Width = 161
        Height = 25
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 1
        OnChange = combxOncate1Change
      end
      object combxOncate2: TComboBox
        Left = 290
        Top = 9
        Width = 173
        Height = 25
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 2
      end
    end
    object chkbxStockZero: TCheckBox
      Left = 862
      Top = 130
      Width = 177
      Height = 26
      Caption = #51116#44256#50630#45716' '#46020#49436' '#51228#50808
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 7
    end
    object chkbxSoldoutFlag: TCheckBox
      Left = 1061
      Top = 130
      Width = 150
      Height = 26
      Caption = #51208#54032' '#46020#49436' '#51228#50808
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 8
    end
    object btnFind: TLMDButton
      Left = 1330
      Top = 18
      Width = 85
      Height = 84
      Hint = ''
      Caption = #44160#49353#13#10'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnClear: TLMDButton
      Left = 1330
      Top = 108
      Width = 85
      Height = 50
      Hint = ''
      Caption = #44160#49353#52712#49548#13#10'   (F7)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = btnClearClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object lstbxFindGoodsName: TListBox
      Left = 583
      Top = 111
      Width = 29
      Height = 10
      ImeName = 'Microsoft IME 2010'
      ItemHeight = 20
      TabOrder = 11
      Visible = False
      OnDblClick = lstbxFindGoodsNameDblClick
      OnKeyPress = lstbxFindGoodsNameKeyPress
    end
    object combxKind: TComboBox
      Left = 487
      Top = 8
      Width = 75
      Height = 25
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 12
      Text = #46020#49436
      OnChange = combxKindChange
    end
    object chkbxBranchSearch: TCheckBox
      Left = 576
      Top = 11
      Width = 200
      Height = 26
      Caption = #51312#54924#51648#51216' '#46020#49436#47564' '#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 13
      Visible = False
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 172
    Width = 1426
    Height = 560
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object lblBizCount: TLabel
      Left = 16
      Top = 498
      Width = 67
      Height = 12
      Caption = #52636#54032#49324#49688' : '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 3
      Top = 25
      Width = 1420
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
      ExplicitTop = 21
      ExplicitWidth = 924
    end
    object Label3: TLabel
      Left = 3
      Top = 3
      Width = 1420
      Height = 22
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#44160#49353#47785#47197
      Color = 9211020
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object lblLocation: TLabel
      Left = 1214
      Top = 2
      Width = 77
      Height = 20
      Alignment = taRightJustify
      Caption = 'lblLocation'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblSalePrice: TLabel
      Left = 605
      Top = 3
      Width = 79
      Height = 20
      Alignment = taRightJustify
      Caption = 'lblSalePrice'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 28
      Width = 1420
      Height = 529
      Cursor = crDefault
      Align = alClient
      ColCount = 16
      Ctl3D = False
      DefaultRowHeight = 26
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 4
      FixedRows = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      PopupMenu = BM142PopupMenu
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      OnGetFormat = grdMainGetFormat
      OnRowChanging = grdMainRowChanging
      OnClickSort = grdMainClickSort
      OnCanSort = grdMainCanSort
      OnDblClickCell = grdMainDblClickCell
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
        #51200#51088
        #51221#44032
        #51116#44256
        #45236#50857#48516#47448
        ''
        #52572#52488#47588#51077#51068#51088
        #51452#47928#51068#51088
        #49436#44032#50948#52824
        #49345#49464
        #46020#49436#53076#46300
        #52636#54032#49324#53076#46300
        #44396#48516
        #48148#53076#46300)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 11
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
      FixedColWidth = 46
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
      SearchFooter.Visible = True
      SelectionColor = clHighlight
      SelectionTextColor = clHighlightText
      ShowDesignHelper = False
      SortSettings.DefaultFormat = ssAutomatic
      SortSettings.Column = 0
      SortSettings.Show = True
      SortSettings.HeaderColorTo = 16579058
      SortSettings.HeaderMirrorColor = 16380385
      SortSettings.HeaderMirrorColorTo = 16182488
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        46
        352
        130
        92
        61
        51
        89
        106
        86
        70
        277
        64
        61
        64
        64
        64)
      RowHeights = (
        22
        22
        26
        26)
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 765
    Width = 1426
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
    Top = 735
    Width = 1426
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnRegist: TLMDButton
      Left = 1165
      Top = 1
      Width = 120
      Height = 26
      Hint = ''
      Caption = #49888#44036#46321#47197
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
    object btnRegist2: TLMDButton
      Left = 1036
      Top = 1
      Width = 120
      Height = 26
      Hint = ''
      Caption = #51060#51473#51221#44032#46321#47197
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = btnRegist2Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnClose: TLMDButton
      Left = 1291
      Top = 1
      Width = 120
      Height = 26
      Hint = ''
      Caption = #45803#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnLocateChange: TLMDButton
      Left = 136
      Top = 1
      Width = 120
      Height = 26
      Hint = ''
      Caption = #50948#52824#48320#44221' (F1)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnLocateChangeClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcelSave: TLMDButton
      Left = 12
      Top = 1
      Width = 120
      Height = 26
      Hint = ''
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnExcelSaveClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object LocateChangePanel: TLMDSimplePanel
    Left = 348
    Top = 277
    Width = 625
    Height = 260
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    Visible = False
    object Label10: TLabel
      Left = 5
      Top = 5
      Width = 615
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
    object lblManageLabel: TLabel
      Left = 5
      Top = 8
      Width = 615
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #50948'   '#52824'   '#48320'   '#44221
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
      ExplicitWidth = 267
    end
    object Label12: TLabel
      Left = 5
      Top = 28
      Width = 615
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
    object Label7: TLabel
      Left = 46
      Top = 95
      Width = 100
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #50948#52824#48516#47448'(1)'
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
    object Label8: TLabel
      Left = 46
      Top = 178
      Width = 100
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #50948#52824#48516#47448'(3)'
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
    object Label18: TLabel
      Left = 46
      Top = 137
      Width = 100
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #50948#52824#48516#47448'(2)'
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
    object lblGoodsName: TLabel
      Left = 46
      Top = 44
      Width = 104
      Height = 13
      Caption = 'lblGoodsName'
    end
    object lblPubName: TLabel
      Left = 46
      Top = 68
      Width = 104
      Height = 13
      Caption = 'lblGoodsName'
    end
    object lblGoodsPrice: TLabel
      Left = 376
      Top = 68
      Width = 104
      Height = 13
      Caption = 'lblGoodsName'
    end
    object lblLayerName1: TLabel
      Left = 260
      Top = 119
      Width = 92
      Height = 13
      Caption = 'lblLayerName1'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
    end
    object lblLayerName2: TLabel
      Left = 260
      Top = 161
      Width = 92
      Height = 13
      Caption = 'lblLayerName2'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
    end
    object lblLayerName3: TLabel
      Left = 260
      Top = 202
      Width = 92
      Height = 13
      Caption = 'lblLayerName3'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
    end
    object edtLocate1Code: TEdit
      Left = 150
      Top = 95
      Width = 100
      Height = 21
      AutoSize = False
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 4
      OnKeyPress = edtLocate1CodeKeyPress
      OnKeyUp = edtLocate1CodeKeyUp
    end
    object Panel3: TPanel
      Left = 5
      Top = 230
      Width = 615
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 7
      object btnLocatePanelRegist: TButton
        Left = 444
        Top = 2
        Width = 80
        Height = 21
        Caption = #46321' '#47197
        TabOrder = 0
        OnClick = btnLocatePanelRegistClick
      end
      object btnLocatePanelCancel: TButton
        Left = 530
        Top = 2
        Width = 80
        Height = 21
        Caption = #52712' '#49548
        TabOrder = 1
        OnClick = btnLocatePanelCancelClick
      end
    end
    object edtLocate2Code: TEdit
      Left = 150
      Top = 137
      Width = 100
      Height = 21
      AutoSize = False
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 5
      OnKeyPress = edtLocate2CodeKeyPress
      OnKeyUp = edtLocate2CodeKeyUp
    end
    object edtLocate3Code: TEdit
      Left = 150
      Top = 178
      Width = 100
      Height = 21
      AutoSize = False
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 6
      OnKeyPress = edtLocate3CodeKeyPress
      OnKeyUp = edtLocate3CodeKeyUp
    end
    object edtLocateGoodscode: TEdit
      Left = 580
      Top = 37
      Width = 25
      Height = 21
      ReadOnly = True
      TabOrder = 0
      Visible = False
    end
    object edtLocate1Name: TEdit
      Left = 256
      Top = 95
      Width = 300
      Height = 21
      Color = clInfoBk
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = 'edtLocate1Name'
    end
    object edtLocate2Name: TEdit
      Left = 256
      Top = 137
      Width = 300
      Height = 21
      Color = clInfoBk
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = 'edtLocate2Name'
    end
    object edtLocate3Name: TEdit
      Left = 256
      Top = 178
      Width = 300
      Height = 21
      Color = clInfoBk
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = 'edtLocate3Name'
    end
    object btnLocate1Delete: TBitBtn
      Left = 558
      Top = 95
      Width = 38
      Height = 21
      Caption = #49325#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnLocate1DeleteClick
    end
    object btnLocate2Delete: TBitBtn
      Left = 558
      Top = 137
      Width = 38
      Height = 21
      Caption = #49325#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = btnLocate2DeleteClick
    end
    object btnLocate3Delete: TBitBtn
      Left = 558
      Top = 178
      Width = 38
      Height = 21
      Caption = #49325#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = btnLocate3DeleteClick
    end
  end
  object BM142PopupMenu: TPopupMenu
    AutoHotkeys = maManual
    Left = 180
    Top = 336
    object MenuItem1: TMenuItem
      Caption = #51064#49604
      OnClick = MenuItem1Click
    end
    object MenuItem2: TMenuItem
      Caption = #48120#47532#48372#44592
      OnClick = MenuItem2Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MenuItem3: TMenuItem
      Caption = #50641#49472#51200#51109
      OnClick = MenuItem3Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnuGoodsOrder: TMenuItem
      Caption = #51452#47928#46321#47197'('#45800#54408')'
      OnClick = mnuGoodsOrderClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object mnuUnionGoods: TMenuItem
      Caption = '('#52628#44032#47700#45684')'
      OnClick = mnuUnionGoodsClick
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
    Left = 175
    Top = 417
  end
  object Report142: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41794.038247361110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report142GetValue
    Left = 179
    Top = 276
    Datasets = <
      item
        DataSet = StringDS142
        DataSetName = 'StringDS142'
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
        Height = 124.724490000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 881.007874015748000000
          Top = 102.102350000000000000
          Width = 94.110236220000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 507.968503940000000000
          Top = 102.102350000000000000
          Width = 45.354330708661420000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 432.000000000000000000
          Top = 102.102350000000000000
          Width = 75.590551180000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 314.078740157480300000
          Top = 102.094488190000000000
          Width = 118.299212600000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 30.992125984251970000
          Top = 102.094488190000000000
          Width = 283.464566930000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 102.094488190000000000
          Width = 30.614173228346460000
          Height = 22.677165350000000000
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
            #46020'  '#49436'  '#54788'  '#54889)
          ParentFont = False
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
            '[pdate]')
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 594.897637795275600000
          Top = 102.102350000000000000
          Width = 98.267716540000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 693.165354330708700000
          Top = 102.047244090000000000
          Width = 94.110236220000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 786.897637795275600000
          Top = 102.047244090000000000
          Width = 94.110236220000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 975.118110240000000000
          Top = 102.102350000000000000
          Width = 71.811023620000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 552.944881889763800000
          Top = 102.102350000000000000
          Width = 41.574803150000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 105.102350000000000000
          Width = 27.267780000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 34.000000000000000000
          Top = 105.070866140000000000
          Width = 275.708720000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #46020'  '#49436'  '#47749)
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 318.000000000000000000
          Top = 105.070866140000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #52636#54032#49324#47749)
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 436.000000000000000000
          Top = 105.070866140000000000
          Width = 69.047310000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51200#51088)
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 511.000000000000000000
          Top = 105.070866140000000000
          Width = 39.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51221#44032)
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 556.000000000000000000
          Top = 105.070866140000000000
          Width = 35.267780000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51116#44256)
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 599.000000000000000000
          Top = 105.070866140000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45824#48516#47448#47749)
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 698.000000000000000000
          Top = 105.070866140000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51473#48516#47448#47749)
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 790.000000000000000000
          Top = 105.070866140000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #52572#52488#47588#51077#51068#51088)
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 885.000000000000000000
          Top = 105.070866140000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51452#47928#51068#51088)
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 979.000000000000000000
          Top = 105.070866140000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #48708#44256)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS142
        DataSetName = 'StringDS142'
        RowCount = 0
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 30.992125984251970000
          Width = 283.464566930000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 594.897637795275600000
          Width = 98.267716540000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 552.944881890000000000
          Width = 41.574803150000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 507.968503940000000000
          Width = 45.354330708661420000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 432.000000000000000000
          Width = 75.590551180000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 314.078740157480300000
          Width = 118.299212600000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Width = 30.614173228346460000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 786.897637795275600000
          Width = 94.110236220000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 693.165354330708700000
          Width = 94.110236220000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 881.007874015748000000
          Width = 94.110236220000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 975.118110236220500000
          Width = 71.811023620000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 1.905380000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[no]')
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 34.000000000000000000
          Top = 1.889763779527559000
          Width = 277.047310000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[goodsname]')
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 316.000000000000000000
          Top = 1.889763779527559000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[pubname]')
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 435.000000000000000000
          Top = 1.889763779527559000
          Width = 69.385900000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[writer]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 511.000000000000000000
          Top = 1.889763780000000000
          Width = 40.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[price]')
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 557.000000000000000000
          Top = 1.889763780000000000
          Width = 33.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[stock_ea]')
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 598.000000000000000000
          Top = 1.889763779527559000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[oncate1_name]')
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 696.000000000000000000
          Top = 1.889763779527559000
          Width = 88.165430000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[oncate2_name]')
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 790.000000000000000000
          Top = 1.889763780000000000
          Width = 87.267780000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[buy_date]')
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 885.000000000000000000
          Top = 1.889763780000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[order_date]')
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 979.000000000000000000
          Top = 1.889763779527559000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[remark]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 287.244280000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 944.882500000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
        end
      end
    end
  end
  object StringDS142: TfrxUserDataSet
    UserName = 'StringDS142'
    Left = 271
    Top = 276
  end
end

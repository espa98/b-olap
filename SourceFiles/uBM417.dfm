object BM417: TBM417
  Left = 0
  Top = 0
  Caption = #45225#54408#49688#51221' (BM417.T.6208)'
  ClientHeight = 620
  ClientWidth = 930
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label23: TLabel
    Left = 0
    Top = 568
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
    Top = 0
    Width = 930
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -5
  end
  object Label6: TLabel
    Left = 0
    Top = 77
    Width = 930
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 78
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
      Width = 95
      Height = 20
      Caption = #8857#45225#54408#49688#51221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label34: TLabel
      Left = 252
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
      Left = 562
      Top = 11
      Width = 90
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #46321#47197#51068#51088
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
    object Label3: TLabel
      Left = 763
      Top = 12
      Width = 90
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#52636#50984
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
    object edtFindBizName: TEdit
      Left = 344
      Top = 12
      Width = 160
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnEnter = edtFindBizNameEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object dtpRegDate: TDateTimePicker
      Left = 656
      Top = 11
      Width = 101
      Height = 21
      Date = 41688.000000000000000000
      Time = 0.638091053238895300
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = dtpRegDateKeyPress
    end
    object edtFindBizCode: TEdit
      Left = 506
      Top = 12
      Width = 47
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtFindRate: TEdit
      Left = 859
      Top = 12
      Width = 50
      Height = 21
      Alignment = taRightJustify
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 3
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 3
      OnEnter = edtFindBizNameEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindRateKeyPress
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 80
    Width = 930
    Height = 488
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    Color = clSilver
    TabOrder = 1
    object Label2: TLabel
      Left = 3
      Top = 3
      Width = 924
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#45225#54408#47785#47197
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
    object Label12: TLabel
      Left = 7
      Top = 450
      Width = 80
      Height = 34
      Alignment = taCenter
      AutoSize = False
      Caption = #52280#44256#49324#54637
      Color = clGray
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
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 924
      Height = 421
      Cursor = crDefault
      Align = alTop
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
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goColSizing, goEditing]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = grdMainKeyPress
      OnKeyUp = grdMainKeyUp
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      OnCanDeleteRow = grdMainCanDeleteRow
      OnCanEditCell = grdMainCanEditCell
      OnCellValidate = grdMainCellValidate
      OnGetEditorType = grdMainGetEditorType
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
        #47588#52636#50984
        #45800#44032
        #45225#54408#49688#47049
        #51665#52293#49688#47049
        #45225#54408#44552#50529)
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
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        33
        256
        149
        102
        60
        47
        55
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
    object memMemo: TMemo
      Left = 89
      Top = 450
      Width = 837
      Height = 34
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      Lines.Strings = (
        '')
      ParentCtl3D = False
      TabOrder = 1
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 601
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
    Top = 571
    Width = 930
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnClose: TLMDButton
      Left = 835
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
      TabOrder = 0
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnGoodsAdd: TLMDButton
      Left = 4
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #46020#49436#52628#44032
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnGoodsAddClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnGoodsDelete: TLMDButton
      Left = 98
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #46020#49436#49325#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnGoodsDeleteClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnGoodsForce: TLMDButton
      Left = 192
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #44053#51228#46321#47197
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnGoodsForceClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnRegist: TLMDButton
      Left = 741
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
      TabOrder = 4
      OnClick = btnRegistClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnAllChange: TLMDButton
      Left = 286
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #51068#44292#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnAllChangeClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object SearchPanel: TLMDSimplePanel
    Left = 0
    Top = 46
    Width = 930
    Height = 31
    Hint = ''
    Align = alTop
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 1
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 4
    object Label11: TLabel
      Left = 11
      Top = 5
      Width = 100
      Height = 21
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
      Left = 114
      Top = 5
      Width = 224
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindGoodsKeyPress
    end
    object edtFindDeliNo: TEdit
      Left = 828
      Top = 5
      Width = 81
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      Visible = False
      OnEnter = edtFindBizNameEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindBizNameKeyPress
    end
    object btnGoodsAppend: TLMDButton
      Left = 349
      Top = 5
      Width = 72
      Height = 21
      Hint = ''
      Caption = #46020#49436#52628#44032
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Visible = False
      OnClick = btnGoodsAppendClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object DataChangePanel: TLMDSimplePanel
    Left = 47
    Top = 155
    Width = 307
    Height = 182
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 5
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
      Caption = #45225#54408#51088#47308' '#51068#44292#48320#44221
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
    object Label16: TLabel
      Left = 61
      Top = 107
      Width = 70
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #44204' '#51201' '#50984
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
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #49688'    '#47049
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
    object Panel1: TPanel
      Left = 5
      Top = 152
      Width = 297
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 2
      object btnDataChange: TButton
        Left = 167
        Top = 2
        Width = 55
        Height = 21
        Caption = #48320#44221
        TabOrder = 0
        OnClick = btnDataChangeClick
      end
      object btnDataChangeCancel: TButton
        Left = 228
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnDataChangeCancelClick
      end
    end
    object edtRateChange: TEdit
      Left = 134
      Top = 107
      Width = 82
      Height = 18
      Alignment = taRightJustify
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
    end
    object chkbxRateChange: TCheckBox
      Left = 46
      Top = 108
      Width = 15
      Height = 17
      TabOrder = 0
      OnClick = chkbxRateChangeClick
    end
    object chkbxQutyChange: TCheckBox
      Left = 46
      Top = 76
      Width = 15
      Height = 17
      TabOrder = 3
      OnClick = chkbxQutyChangeClick
    end
    object edtQutyChange: TEdit
      Left = 134
      Top = 76
      Width = 82
      Height = 18
      Alignment = taRightJustify
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 5
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 4
    end
  end
  object DataForcePanel: TLMDSimplePanel
    Left = 427
    Top = 155
    Width = 402
    Height = 182
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 6
    Visible = False
    object Label7: TLabel
      Left = 5
      Top = 25
      Width = 392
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
    object Label8: TLabel
      Left = 5
      Top = 5
      Width = 392
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #48120#46321#47197' '#46020#49436' '#46321#47197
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
    object Label9: TLabel
      Left = 5
      Top = 28
      Width = 392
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
    object Label10: TLabel
      Left = 20
      Top = 65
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
    object Label15: TLabel
      Left = 20
      Top = 37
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
    object Label13: TLabel
      Left = 20
      Top = 93
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51200' '#51088' '#47749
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
      Left = 20
      Top = 122
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51221'    '#44032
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
    object Panel2: TPanel
      Left = 5
      Top = 152
      Width = 392
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 4
      object btnForceRegist: TButton
        Left = 268
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnForceRegistClick
      end
      object btnForceRegistCancel: TButton
        Left = 329
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnForceRegistCancelClick
      end
    end
    object edtForcePubName: TEdit
      Left = 93
      Top = 65
      Width = 292
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyPress = dtpRegDateKeyPress
    end
    object edtForceGoodsName: TEdit
      Left = 93
      Top = 37
      Width = 292
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyPress = dtpRegDateKeyPress
    end
    object edtForceWrite: TEdit
      Left = 96
      Top = 96
      Width = 292
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnKeyPress = dtpRegDateKeyPress
    end
    object edtForcePrice: TEdit
      Left = 93
      Top = 122
      Width = 292
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 3
      OnExit = edtForcePriceExit
      OnKeyPress = dtpRegDateKeyPress
    end
  end
  object grdDelete: TAdvStringGrid
    Left = 200
    Top = 376
    Width = 429
    Height = 53
    Cursor = crDefault
    ColCount = 2
    DefaultRowHeight = 21
    DrawingStyle = gdsClassic
    FixedCols = 0
    RowCount = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 7
    Visible = False
    HoverRowCells = [hcNormal, hcSelected]
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'MS Sans Serif'
    ActiveCellFont.Style = [fsBold]
    CellNode.ShowTree = False
    ControlLook.FixedGradientHoverFrom = clGray
    ControlLook.FixedGradientHoverTo = clWhite
    ControlLook.FixedGradientDownFrom = clGray
    ControlLook.FixedGradientDownTo = clSilver
    ControlLook.ControlStyle = csClassic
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
    EnhRowColMove = False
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
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = []
    FloatFormat = '%.2f'
    HoverButtons.Buttons = <>
    HoverButtons.Position = hbLeftFromColumnLeft
    HTMLSettings.ImageFolder = 'images'
    HTMLSettings.ImageBaseName = 'img'
    PrintSettings.DateFormat = 'dd/mm/yyyy'
    PrintSettings.Font.Charset = DEFAULT_CHARSET
    PrintSettings.Font.Color = clWindowText
    PrintSettings.Font.Height = -11
    PrintSettings.Font.Name = 'MS Sans Serif'
    PrintSettings.Font.Style = []
    PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
    PrintSettings.FixedFont.Color = clWindowText
    PrintSettings.FixedFont.Height = -11
    PrintSettings.FixedFont.Name = 'Tahoma'
    PrintSettings.FixedFont.Style = []
    PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
    PrintSettings.HeaderFont.Color = clWindowText
    PrintSettings.HeaderFont.Height = -11
    PrintSettings.HeaderFont.Name = 'MS Sans Serif'
    PrintSettings.HeaderFont.Style = []
    PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
    PrintSettings.FooterFont.Color = clWindowText
    PrintSettings.FooterFont.Height = -11
    PrintSettings.FooterFont.Name = 'MS Sans Serif'
    PrintSettings.FooterFont.Style = []
    PrintSettings.Borders = pbNoborder
    PrintSettings.Centered = False
    PrintSettings.PageNumSep = '/'
    ScrollWidth = 16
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
    SortSettings.Column = 0
    Version = '8.2.4.1'
    WordWrap = False
    ColWidths = (
      64
      64)
    RowHeights = (
      21
      21)
  end
end

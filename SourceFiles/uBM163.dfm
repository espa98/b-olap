object BM163: TBM163
  Left = 0
  Top = 0
  Caption = #52509#54032#51452#47928#46321#47197' (BM163.T.1264)'
  ClientHeight = 616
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
    ExplicitLeft = 24
    ExplicitWidth = 918
  end
  object Label23: TLabel
    Left = 0
    Top = 564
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
  object Label1: TLabel
    Left = 0
    Top = 46
    Width = 930
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object OrderPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 930
    Height = 515
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    Color = clAppWorkSpace
    TabOrder = 3
    object Label4: TLabel
      Left = 3
      Top = 53
      Width = 924
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 6
      ExplicitTop = 25
      ExplicitWidth = 428
    end
    object Label44: TLabel
      Left = 3
      Top = 3
      Width = 924
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#51452#47928#47785#47197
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
      ExplicitLeft = 6
      ExplicitTop = 7
      ExplicitWidth = 428
    end
    object Label45: TLabel
      Left = 3
      Top = 56
      Width = 924
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 6
      ExplicitTop = 133
      ExplicitWidth = 428
    end
    object AppendPanel: TPanel
      Left = 3
      Top = 21
      Width = 924
      Height = 32
      Align = alTop
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 0
      object btnFindOrderGoods: TSpeedButton
        Left = 8
        Top = 6
        Width = 115
        Height = 22
        Caption = #46020#49436#52628#44032'(F1)'
        OnClick = btnFindOrderGoodsClick
      end
    end
    object grdOrder: TAdvStringGrid
      Left = 3
      Top = 59
      Width = 924
      Height = 453
      Cursor = crDefault
      Align = alClient
      ColCount = 15
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 1
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdOrderGetCellColor
      OnGetAlignment = grdOrderGetAlignment
      OnButtonClick = grdOrderButtonClick
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #47588#51077#52376#47749
        #47588#51077#52376#53076#46300
        #52636#54032#49324#47749
        #46020#49436#47749
        #51221#44032
        #49688#47049
        #49688#51221
        #52712#49548)
      ColumnSize.Stretch = True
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
      FixedColWidth = 41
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
      Look = glSoft
      MouseActions.AutoSizeColOnDblClick = False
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
      SelectionColor = clHighlight
      SelectionTextColor = clHighlightText
      SortSettings.DefaultFormat = ssAutomatic
      VAlignment = vtaCenter
      Version = '7.2.9.1'
      WordWrap = False
      ColWidths = (
        41
        170
        75
        120
        331
        58
        42
        38
        125
        64
        64
        64
        64
        64
        64)
    end
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 930
    Height = 43
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 11
      Top = 9
      Width = 95
      Height = 20
      Caption = #8857#52509#54032#51452#47928
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label52: TLabel
      Left = 625
      Top = 12
      Width = 100
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#47928#51068#51088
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
      Left = 845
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
      TabOrder = 1
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object dtpFindOrderDate: TDateTimePicker
      Left = 729
      Top = 12
      Width = 110
      Height = 20
      Date = 41653.619087592590000000
      Time = 41653.619087592590000000
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = dtpFindOrderDateKeyPress
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 597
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
    Top = 567
    Width = 930
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 1
    object btnRegist: TLMDButton
      Left = 670
      Top = 2
      Width = 85
      Height = 25
      Hint = ''
      Caption = #46321#47197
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
    object btnClose: TLMDButton
      Left = 842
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
      TabOrder = 1
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCancel: TLMDButton
      Left = 756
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
      OnClick = btnCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object OrderGoodsPanel: TLMDSimplePanel
    Left = 236
    Top = 181
    Width = 411
    Height = 247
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
      Caption = #52509#54032' '#51452#47928' '#46020#49436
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
      Left = 15
      Top = 88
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
      Left = 15
      Top = 113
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
      Top = 188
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
      Top = 163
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
    object Label75: TLabel
      Left = 16
      Top = 138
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
    object Label6: TLabel
      Left = 16
      Top = 63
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
    object Label2: TLabel
      Left = 217
      Top = 163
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
    object edtAppendPubName: TEdit
      Left = 85
      Top = 88
      Width = 307
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 5
      OnKeyPress = dtpFindOrderDateKeyPress
    end
    object edtAppendGoodsName: TEdit
      Left = 85
      Top = 113
      Width = 307
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 6
      OnKeyPress = dtpFindOrderDateKeyPress
    end
    object Panel4: TPanel
      Left = 5
      Top = 217
      Width = 401
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 11
      object btnOrderAppend: TButton
        Left = 271
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnOrderAppendClick
      end
      object btnOrderAppendCancel: TButton
        Left = 332
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnOrderAppendCancelClick
      end
    end
    object edtAppendQuty: TEdit
      Left = 85
      Top = 163
      Width = 60
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 8
      OnExit = edtAppendQutyExit
      OnKeyPress = dtpFindOrderDateKeyPress
    end
    object edtAppendPrice: TEdit
      Left = 86
      Top = 138
      Width = 120
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 7
      OnExit = edtAppendPriceExit
      OnKeyPress = dtpFindOrderDateKeyPress
    end
    object edtAppendOrderBranchCode: TEdit
      Left = 272
      Top = 189
      Width = 31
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
      TabOrder = 2
      Visible = False
    end
    object cmbbxOrderBranch: TComboBox
      Left = 86
      Top = 188
      Width = 180
      Height = 20
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 10
      OnKeyPress = dtpFindOrderDateKeyPress
    end
    object edtAppendBizName: TEdit
      Left = 85
      Top = 63
      Width = 204
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 4
      OnChange = edtAppendBizNameChange
      OnEnter = edtAppendBizNameEnter
      OnExit = edtAppendBizNameExit
      OnKeyDown = edtAppendBizNameKeyDown
      OnKeyPress = dtpFindOrderDateKeyPress
    end
    object edtAppendBizCode: TEdit
      Left = 288
      Top = 63
      Width = 54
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
    end
    object lstbxAppendBiz: TListBox
      Left = 241
      Top = 63
      Width = 29
      Height = 10
      ImeName = 'Microsoft IME 2010'
      ItemHeight = 12
      TabOrder = 1
      Visible = False
      OnDblClick = lstbxAppendBizDblClick
      OnKeyPress = lstbxAppendBizKeyPress
    end
    object grpbxKind1: TGroupBox
      Left = 15
      Top = 35
      Width = 123
      Height = 24
      TabOrder = 0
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
      object rbKind2: TRadioButton
        Left = 66
        Top = 4
        Width = 50
        Height = 14
        Caption = #47928#44396
        TabOrder = 1
      end
    end
    object cmbbxOrderFlag: TComboBox
      Left = 286
      Top = 162
      Width = 90
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 9
      OnKeyPress = dtpFindOrderDateKeyPress
      Items.Strings = (
        ' FaxServer'
        ' E-Mail'
        ' Fax'
        ' Tel')
    end
  end
end

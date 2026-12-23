object BM181: TBM181
  Left = 0
  Top = 0
  Caption = 'POS IP '#44288#47532' (BM181.T.1081)'
  ClientHeight = 393
  ClientWidth = 767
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
    Width = 767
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
    Top = 341
    Width = 767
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
    Top = 38
    Width = 767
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
    Width = 767
    Height = 35
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 7
      Top = 8
      Width = 124
      Height = 20
      Caption = #8857'POS IP '#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object cmbbxBranch: TComboBox
      Left = 478
      Top = 7
      Width = 200
      Height = 20
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxBranchKeyPress
      Items.Strings = (
        #52636#54032#49324#47749
        #52636#54032#49324#53076#46300
        #48156#54665#51088#48264#54840)
    end
    object btnFind: TLMDButton
      Left = 684
      Top = 5
      Width = 76
      Height = 25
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
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 41
    Width = 441
    Height = 300
    Hint = ''
    Align = alLeft
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label2: TLabel
      Left = 3
      Top = 3
      Width = 435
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
    end
    object grdMain: TAdvStringGrid
      Left = 8
      Top = 27
      Width = 426
      Height = 265
      Cursor = crDefault
      ColCount = 4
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
        'No'
        #54252#49828#48264#54840
        #54252#49828#47749
        #51456#48708#44552)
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
      FixedColWidth = 38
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
      SearchFooter.SearchColumn = 2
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
        38
        83
        179
        124)
      RowHeights = (
        22
        22)
    end
  end
  object DetailPanel: TLMDSimplePanel
    Left = 441
    Top = 41
    Width = 326
    Height = 300
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 2
    object Label4: TLabel
      Left = 3
      Top = 3
      Width = 320
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#44592#48376#51221#48372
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
      ExplicitWidth = 471
    end
    object Detail1Panel: TPanel
      Left = 3
      Top = 21
      Width = 320
      Height = 276
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object Label6: TLabel
        Left = 16
        Top = 8
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #51648#51216#47749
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
        Left = 16
        Top = 34
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #54252#49828#48264#54840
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
        Left = 16
        Top = 61
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #54252#49828#47749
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
      object Label12: TLabel
        Left = 16
        Top = 88
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = 'IP'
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
        Left = 16
        Top = 194
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #47196#44256#47749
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
      object Label27: TLabel
        Left = 16
        Top = 141
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #54532#47536#53552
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
      object Label35: TLabel
        Left = 16
        Top = 248
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #51089#49457#51088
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
      object Label33: TLabel
        Left = 16
        Top = 168
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #51456#48708#44552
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
      object Label11: TLabel
        Left = 16
        Top = 221
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #52572#51333#51089#49457#51068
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
      object Label7: TLabel
        Left = 16
        Top = 114
        Width = 75
        Height = 18
        Alignment = taCenter
        AutoSize = False
        Caption = #49324#50857#50976#47924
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
      object Label3: TLabel
        Left = 221
        Top = 170
        Width = 13
        Height = 12
        Caption = #50896
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object edtBranchName: TEdit
        Left = 93
        Top = 8
        Width = 200
        Height = 18
        Color = clInfoBk
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 0
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxBranchKeyPress
      end
      object edtPosNo: TEdit
        Left = 93
        Top = 34
        Width = 63
        Height = 18
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 1
        OnExit = edtPosNoExit
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxBranchKeyPress
      end
      object edtPosIP: TEdit
        Left = 93
        Top = 88
        Width = 176
        Height = 18
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 3
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxBranchKeyPress
      end
      object edtLogo: TEdit
        Left = 93
        Top = 194
        Width = 125
        Height = 18
        Color = clInfoBk
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 7
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxBranchKeyPress
      end
      object edtName: TEdit
        Left = 93
        Top = 61
        Width = 176
        Height = 18
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 2
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxBranchKeyPress
      end
      object edtUserName: TEdit
        Left = 93
        Top = 248
        Width = 125
        Height = 18
        Color = clInfoBk
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 9
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxBranchKeyPress
      end
      object edtReadyMoney: TEdit
        Left = 93
        Top = 168
        Width = 125
        Height = 18
        Alignment = taRightJustify
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 6
        OnKeyDown = FormKeyDown
        OnKeyPress = edtReadyMoneyKeyPress
      end
      object edtRegDate: TEdit
        Left = 93
        Top = 221
        Width = 125
        Height = 18
        Color = clInfoBk
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 8
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxBranchKeyPress
      end
      object cmbbxPosUsage: TComboBox
        Left = 93
        Top = 113
        Width = 125
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 4
        OnKeyPress = cmbbxBranchKeyPress
        Items.Strings = (
          #54252#49828' '#49324#50857
          #54252#49828' '#49324#50857#50504#54632)
      end
      object cmbbxPrintUsage: TComboBox
        Left = 93
        Top = 141
        Width = 125
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 5
        OnKeyPress = cmbbxBranchKeyPress
        Items.Strings = (
          #54532#47536#53552' '#49324#50857
          #54532#47536#53552' '#49324#50857#50504#54632)
      end
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 374
    Width = 767
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
  end
  object Panel4: TPanel
    Left = 0
    Top = 344
    Width = 767
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 4
    object btnRegist: TLMDButton
      Left = 400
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
    object btnModify: TLMDButton
      Left = 492
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #49688#51221'(F9)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnModifyClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCancel: TLMDButton
      Left = 583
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
      TabOrder = 2
      OnClick = btnCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnClose: TLMDButton
      Left = 674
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
  end
end

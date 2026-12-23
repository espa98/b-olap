object BM161: TBM161
  Left = 0
  Top = 0
  Caption = #45800#54408#51452#47928#46321#47197' (BM161.T.1262)'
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
  OnCloseQuery = FormCloseQuery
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
    Top = 46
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
  object OrderPanel: TLMDSimplePanel
    Left = 579
    Top = 49
    Width = 533
    Height = 515
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 4
    object Label2: TLabel
      Left = 3
      Top = 140
      Width = 527
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#51452#47928#46321#47197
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
      ExplicitLeft = -5
      ExplicitTop = 147
      ExplicitWidth = 428
    end
    object Label4: TLabel
      Left = 3
      Top = 134
      Width = 527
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
      Width = 527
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
      Top = 137
      Width = 527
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
    object grdOrder: TAdvStringGrid
      Left = 3
      Top = 21
      Width = 527
      Height = 113
      Cursor = crDefault
      Align = alTop
      ColCount = 8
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
      OnGetAlignment = grdOrderGetAlignment
      OnRowChanging = grdOrderRowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #51452#47928#51068#51088
        #47588#51077#52376#47749
        #44396#48516
        '(%)'
        #49688#47049
        #51452#47928#48169#48277
        #51452#47928#49345#53468)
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
      FixedColWidth = 24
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
        24
        74
        145
        48
        41
        50
        71
        72)
      RowHeights = (
        22
        22)
    end
    object AppendPanel: TPanel
      Left = 3
      Top = 158
      Width = 527
      Height = 354
      Align = alClient
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 1
      object Label22: TLabel
        Left = 44
        Top = 7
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
      object Label46: TLabel
        Left = 44
        Top = 30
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
      object Label47: TLabel
        Left = 44
        Top = 53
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
      object Label8: TLabel
        Left = 44
        Top = 76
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
      object Label9: TLabel
        Left = 44
        Top = 99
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
      object Label48: TLabel
        Left = 44
        Top = 123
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
      object Label49: TLabel
        Left = 44
        Top = 146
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
      object Label25: TLabel
        Left = 44
        Top = 194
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
      object Label43: TLabel
        Left = 44
        Top = 169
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
      object Label34: TLabel
        Left = 43
        Top = 244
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
      object Label35: TLabel
        Left = 43
        Top = 219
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
      object Label37: TLabel
        Left = 43
        Top = 269
        Width = 70
        Height = 73
        Alignment = taCenter
        AutoSize = False
        Caption = #48708'      '#44256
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
      object edtAppendOrderDate: TEdit
        Left = 114
        Top = 7
        Width = 120
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Color = clInfoBk
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 4
      end
      object edtAppendPubName: TEdit
        Left = 114
        Top = 30
        Width = 328
        Height = 20
        AutoSize = False
        Color = clInfoBk
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 5
      end
      object edtAppendGoodsName: TEdit
        Left = 114
        Top = 53
        Width = 328
        Height = 20
        AutoSize = False
        Color = clInfoBk
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 6
      end
      object edtAppendWriter: TEdit
        Left = 114
        Top = 76
        Width = 120
        Height = 20
        AutoSize = False
        Color = clInfoBk
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 7
      end
      object edtAppendGoodsCode: TEdit
        Left = 191
        Top = 53
        Width = 182
        Height = 20
        Alignment = taCenter
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 1
        Visible = False
        OnKeyPress = edtFindPubNameKeyPress
      end
      object edtAppendPrice: TEdit
        Left = 114
        Top = 99
        Width = 120
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = clInfoBk
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 8
      end
      object edtAppendBizName: TEdit
        Left = 114
        Top = 123
        Width = 130
        Height = 20
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        TabOrder = 9
        OnChange = edtAppendBizNameChange
        OnEnter = edtAppendBizNameEnter
        OnExit = edtAppendBizNameExit
        OnKeyDown = edtAppendBizNameKeyDown
        OnKeyPress = edtFindPubNameKeyPress
      end
      object edtAppendBizCode: TEdit
        Left = 243
        Top = 123
        Width = 64
        Height = 20
        Alignment = taCenter
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 3
        Visible = False
        OnKeyPress = edtFindPubNameKeyPress
      end
      object edtAppendQuty: TEdit
        Left = 114
        Top = 146
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        NumbersOnly = True
        ParentCtl3D = False
        TabOrder = 10
        OnExit = edtAppendQutyExit
        OnKeyPress = edtFindPubNameKeyPress
      end
      object GroupBox1: TGroupBox
        Left = 114
        Top = 192
        Width = 178
        Height = 22
        Color = clAppWorkSpace
        Ctl3D = False
        ParentBackground = False
        ParentColor = False
        ParentCtl3D = False
        TabOrder = 12
        object rbDivKind1: TRadioButton
          Left = 16
          Top = 2
          Width = 60
          Height = 17
          Caption = #50948#53441
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnKeyPress = edtFindPubNameKeyPress
        end
        object rbDivKind2: TRadioButton
          Left = 87
          Top = 2
          Width = 60
          Height = 17
          Caption = #54788#47588
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnKeyPress = edtFindPubNameKeyPress
        end
      end
      object edtAppendBuyRate: TEdit
        Left = 114
        Top = 169
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        NumbersOnly = True
        ParentCtl3D = False
        TabOrder = 11
        OnKeyPress = edtFindPubNameKeyPress
      end
      object cmbbxAppendOrderBranch: TComboBox
        Left = 114
        Top = 243
        Width = 180
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 14
        OnChange = cmbbxAppendOrderBranchChange
        OnKeyPress = edtFindPubNameKeyPress
      end
      object edtAppendBranchCode: TEdit
        Left = 305
        Top = 244
        Width = 31
        Height = 18
        Alignment = taCenter
        CharCase = ecUpperCase
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 2
        Visible = False
        OnKeyPress = edtFindPubNameKeyPress
      end
      object GroupBox4: TGroupBox
        Left = 114
        Top = 218
        Width = 320
        Height = 22
        Color = clAppWorkSpace
        Ctl3D = True
        ParentBackground = False
        ParentColor = False
        ParentCtl3D = False
        TabOrder = 13
        object rbFaxServer: TRadioButton
          Left = 9
          Top = 2
          Width = 90
          Height = 17
          Caption = 'Fax Server'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnKeyPress = edtFindPubNameKeyPress
        end
        object rbEMail: TRadioButton
          Left = 108
          Top = 2
          Width = 65
          Height = 17
          Caption = 'E-Mail'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnKeyPress = edtFindPubNameKeyPress
        end
        object rbFax: TRadioButton
          Left = 185
          Top = 2
          Width = 50
          Height = 17
          Caption = 'Fax'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnKeyPress = edtFindPubNameKeyPress
        end
        object rbTel: TRadioButton
          Left = 248
          Top = 2
          Width = 50
          Height = 17
          Caption = 'Tel'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          OnKeyPress = edtFindPubNameKeyPress
        end
      end
      object memAppendMemo: TMemo
        Left = 113
        Top = 269
        Width = 327
        Height = 73
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        Lines.Strings = (
          '')
        ParentCtl3D = False
        TabOrder = 15
        OnKeyPress = edtFindPubNameKeyPress
      end
      object lstbxAppendBiz: TListBox
        Left = 199
        Top = 130
        Width = 29
        Height = 10
        ImeName = 'Microsoft IME 2010'
        ItemHeight = 12
        TabOrder = 0
        Visible = False
        OnDblClick = lstbxAppendBizDblClick
        OnKeyPress = lstbxAppendBizKeyPress
      end
    end
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1112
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
      Caption = #8857#45800#54408#51452#47928
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 407
      Top = 11
      Width = 100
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
      Left = 680
      Top = 12
      Width = 100
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #46020#49436#47749'/'#53076#46300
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
    object grpbxKind1: TGroupBox
      Left = 262
      Top = 6
      Width = 123
      Height = 30
      TabOrder = 0
      object rbKind2: TRadioButton
        Left = 10
        Top = 8
        Width = 50
        Height = 14
        Caption = #46020#49436
        Checked = True
        TabOrder = 0
        TabStop = True
      end
      object rbKind3: TRadioButton
        Left = 66
        Top = 8
        Width = 50
        Height = 14
        Caption = #47928#44396
        TabOrder = 1
      end
    end
    object edtFindPubName: TEdit
      Left = 510
      Top = 11
      Width = 160
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object edtFindGoodsName: TEdit
      Left = 784
      Top = 12
      Width = 226
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object btnFind: TLMDButton
      Left = 1015
      Top = 4
      Width = 76
      Height = 35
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
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 49
    Width = 579
    Height = 515
    Hint = ''
    Align = alLeft
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 573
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
      Width = 573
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
      Width = 573
      Height = 488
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
      OnRowChanging = grdMainRowChanging
      OnClickSort = grdMainClickSort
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
        #51200#51088#47749
        #51221#44032
        #49345#49464)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 5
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
      FixedColWidth = 31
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
        31
        268
        102
        65
        54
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
    TabOrder = 2
    object btnRegist: TLMDButton
      Left = 649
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
      Left = 1013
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
    object btnModify: TLMDButton
      Left = 740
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
      TabOrder = 2
      OnClick = btnModifyClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCancel: TLMDButton
      Left = 831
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
      TabOrder = 3
      OnClick = btnCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDelete: TLMDButton
      Left = 922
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
      TabOrder = 4
      OnClick = btnDeleteClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
end

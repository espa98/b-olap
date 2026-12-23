object PM110: TPM110
  Left = 0
  Top = 0
  Caption = #54032#47588#44288#47532' (PM110.T.4001)'
  ClientHeight = 662
  ClientWidth = 983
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
    Top = 83
    Width = 983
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
  object Label23: TLabel
    Left = 0
    Top = 585
    Width = 983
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
    Top = 0
    Width = 983
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 8
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 983
    Height = 80
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    DesignSize = (
      983
      80)
    object Label26: TLabel
      Left = 11
      Top = 9
      Width = 95
      Height = 20
      Caption = #8857#54032#47588#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object lblNowDateTime: TLabel
      Left = 128
      Top = 12
      Width = 107
      Height = 12
      Caption = 'lblNowDateTime'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblPosName: TLabel
      Left = 128
      Top = 32
      Width = 79
      Height = 12
      Caption = 'lblPosName'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblEmpName: TLabel
      Left = 128
      Top = 54
      Width = 83
      Height = 12
      Caption = 'lblEmpName'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblSaleDiv: TLabel
      Left = 310
      Top = 57
      Width = 74
      Height = 15
      Alignment = taRightJustify
      Caption = 'lblSaleDiv'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object lblDiscount: TLabel
      Left = 390
      Top = 57
      Width = 83
      Height = 15
      Caption = 'lblDiscount'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object lblMemberName: TLabel
      Left = 547
      Top = 28
      Width = 114
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      Caption = 'lblMemberName'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblMemberPoint: TLabel
      Left = 550
      Top = 48
      Width = 110
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      Caption = 'lblMemberPoint'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdMainMember: TAdvStringGrid
      Left = 675
      Top = 3
      Width = 304
      Height = 76
      Cursor = crDefault
      Anchors = [akTop, akRight]
      ColCount = 3
      Ctl3D = False
      DefaultRowHeight = 15
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdMainMemberGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #51648#51216
        #54032#47588#51068#51088
        #54032#47588#44552#50529)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 2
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
      FixedColWidth = 121
      FixedRowHeight = 15
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = #44404#47548
      FixedFont.Style = [fsBold]
      Flat = True
      FloatFormat = '%.0n'
      FloatingFooter.Color = clSilver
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
        121
        81
        100)
      RowHeights = (
        15
        15)
    end
    object chkbxMemberSaleDisplay: TCheckBox
      Left = 570
      Top = 5
      Width = 104
      Height = 17
      Anchors = [akTop, akRight]
      Caption = #54032#47588#45236#50669' '#51312#54924
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chkbxMemberSaleDisplayClick
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 86
    Width = 646
    Height = 499
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 3
      Width = 640
      Height = 493
      Cursor = crDefault
      Align = alClient
      ColCount = 40
      Ctl3D = False
      DefaultRowHeight = 36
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
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #49345#54408#47749
        #51221#44032
        '(%)'
        #54032#47588#44032
        #49688#47049
        #44552#50529
        #44396#48516
        'M')
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 7
      ColumnSize.SynchWithGrid = True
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
      FixedColWidth = 267
      FixedRowHeight = 25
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
        267
        88
        32
        67
        34
        73
        34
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
        25
        36)
    end
  end
  object DetailPanel: TLMDSimplePanel
    Left = 646
    Top = 86
    Width = 337
    Height = 499
    Hint = ''
    Align = alRight
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 2
    object Label4: TLabel
      Left = 12
      Top = 9
      Width = 85
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #54032#47588#44552#50529
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label13: TLabel
      Left = 12
      Top = 31
      Width = 85
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #54032#47588#49688#47049
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label19: TLabel
      Left = 12
      Top = 54
      Width = 85
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #48152#51077#49688#47049
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label20: TLabel
      Left = 12
      Top = 85
      Width = 85
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #49345#54408#53076#46300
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
    object edtTotalMoney: TEdit
      Left = 97
      Top = 9
      Width = 147
      Height = 21
      Alignment = taCenter
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtTotalQuty: TEdit
      Left = 97
      Top = 31
      Width = 147
      Height = 21
      Alignment = taCenter
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object edtTotalRQuty: TEdit
      Left = 97
      Top = 54
      Width = 147
      Height = 21
      Alignment = taCenter
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object edtInValue: TEdit
      Left = 97
      Top = 85
      Width = 147
      Height = 18
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 3
      OnKeyDown = FormKeyDown
      OnKeyPress = edtInValueKeyPress
    end
    object btnFind: TLMDButton
      Left = 256
      Top = 14
      Width = 17
      Height = 65
      Hint = ''
      Caption = 'f'#13#10'i'#13#10'n'#13#10'd'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object CalculatePanel: TPanel
      Left = 12
      Top = 109
      Width = 314
      Height = 380
      BevelOuter = bvLowered
      BorderWidth = 3
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      object lblTotalSale: TLabel
        Left = 10
        Top = 48
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #48155#51012#44552#50529
        Color = 9671571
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
      object lblReceiveMoney: TLabel
        Left = 10
        Top = 69
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #48155#51008#44552#50529
        Color = 9671571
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
      object lblPriceDiscount: TLabel
        Left = 10
        Top = 90
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #44552#50529#54624#51064
        Color = 9671571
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
      object lblCreditMoney: TLabel
        Left = 10
        Top = 110
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #50808#49345#44552#50529
        Color = 9671571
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
      object Label31: TLabel
        Left = 10
        Top = 135
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #45572#51201#51201#47549#44552
        Color = 9671571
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
      object Label32: TLabel
        Left = 10
        Top = 156
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #44552#51068#51201#47549#44552
        Color = 9671571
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
      object Label30: TLabel
        Left = 10
        Top = 180
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #54788'     '#44552
        Color = 7566195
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
      object Label33: TLabel
        Left = 10
        Top = 202
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #52852'     '#46300
        Color = 7566195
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
        Left = 10
        Top = 224
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #49345' '#54408' '#44428
        Color = 7566195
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
      object Label35: TLabel
        Left = 10
        Top = 246
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #44368' '#54872' '#44428
        Color = 7566195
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
      object Label36: TLabel
        Left = 10
        Top = 268
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #51201#47549#44552#49324#50857
        Color = 7566195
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
      object Label37: TLabel
        Left = 10
        Top = 292
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #44144#49828#47492#46024
        Color = 7566195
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
      object Label38: TLabel
        Left = 10
        Top = 316
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #44368#54872#44428#48156#54665
        Color = 7566195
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
      object lblTotalPrice: TLabel
        Left = 10
        Top = 27
        Width = 85
        Height = 19
        Alignment = taCenter
        AutoSize = False
        Caption = #54032#47588#44552#50529
        Color = 9671571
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
      object lblCounterLabel: TLabel
        Left = 4
        Top = 4
        Width = 306
        Height = 20
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = #54032' '#47588' '#44228' '#49328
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
        ExplicitLeft = 7
        ExplicitTop = 3
        ExplicitWidth = 407
      end
      object edtTotalSale: TEdit
        Left = 95
        Top = 48
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = cl3DLight
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
      object edtReceiveMoney: TEdit
        Left = 95
        Top = 69
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = cl3DLight
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
      end
      object edtPriceDiscount: TEdit
        Left = 95
        Top = 90
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = cl3DLight
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
      end
      object edtCreditMoney: TEdit
        Left = 95
        Top = 110
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = cl3DLight
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
      end
      object edtUseMileage: TEdit
        Left = 95
        Top = 135
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = cl3DLight
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 4
      end
      object edtTodayMileage: TEdit
        Left = 95
        Top = 156
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = cl3DLight
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
      end
      object edtCashMoney: TEdit
        Left = 95
        Top = 180
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = clWhite
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 6
        OnExit = edtCashMoneyExit
        OnKeyDown = edtCashMoneyKeyDown
        OnKeyPress = edtCashMoneyKeyPress
      end
      object edtCardMoney: TEdit
        Left = 95
        Top = 202
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 7
        OnExit = edtCashMoneyExit
        OnKeyDown = edtCashMoneyKeyDown
        OnKeyPress = edtCashMoneyKeyPress
      end
      object edtCouponMoney: TEdit
        Left = 95
        Top = 224
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 8
        OnExit = edtCashMoneyExit
        OnKeyDown = edtCashMoneyKeyDown
        OnKeyPress = edtCashMoneyKeyPress
      end
      object edtExchangeMoney: TEdit
        Left = 95
        Top = 246
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 9
        OnExit = edtCashMoneyExit
        OnKeyDown = edtCashMoneyKeyDown
        OnKeyPress = edtCashMoneyKeyPress
      end
      object edtMileageMoney: TEdit
        Left = 95
        Top = 268
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 10
        OnExit = edtCashMoneyExit
        OnKeyDown = edtCashMoneyKeyDown
        OnKeyPress = edtCashMoneyKeyPress
      end
      object edtChangeMoney: TEdit
        Left = 95
        Top = 292
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = 9284555
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 11
      end
      object edtExchangePubMoney: TEdit
        Left = 95
        Top = 316
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 12
      end
      object btnExchangePubMoney: TLMDButton
        Left = 248
        Top = 301
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F10)'#13#10#44368#54872#44428#48156#54665
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object btnRegistCancel: TLMDButton
        Left = 95
        Top = 339
        Width = 73
        Height = 40
        Hint = ''
        Caption = '(F9)'#13#10#46321#47197#52712#49548
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 14
        OnClick = btnRegistCancelClick
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object btnRegist: TLMDButton
        Left = 169
        Top = 339
        Width = 73
        Height = 40
        Hint = ''
        Caption = '(F8)'#13#10#46321'  '#47197
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 15
        OnClick = btnRegistClick
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object btnPriceDiscount: TLMDButton
        Left = 248
        Top = 225
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F6)'#13#10#44552#50529#54624#51064
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 16
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object btnMileageMoney: TLMDButton
        Left = 248
        Top = 179
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F5)'#13#10#51201#47549#44552#49324#50857
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 17
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object btnExchangeMoney: TLMDButton
        Left = 248
        Top = 141
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F4)'#13#10#44368' '#54872' '#44428
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 18
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object btnCouponMoney: TLMDButton
        Left = 248
        Top = 103
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F3)'#13#10#49345' '#54408' '#44428
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 19
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object btnCardMoney: TLMDButton
        Left = 248
        Top = 65
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F2)'#13#10#52852'     '#46300
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 20
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object btnCashMoney: TLMDButton
        Left = 248
        Top = 27
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F1)'#13#10#54788'     '#44552
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 21
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object btnCreditMoney: TLMDButton
        Left = 248
        Top = 263
        Width = 60
        Height = 35
        Hint = ''
        Caption = '(F7)'#13#10#50808#49345#44552#50529
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 22
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 11048584
        ParentColor = False
      end
      object edtTotalPrice: TEdit
        Left = 95
        Top = 27
        Width = 147
        Height = 19
        Alignment = taRightJustify
        Color = cl3DLight
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ImeName = 'Microsoft IME 2010'
        MaxLength = 2
        NumbersOnly = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 23
      end
    end
  end
  object BottomPanel: TPanel
    Left = 0
    Top = 588
    Width = 983
    Height = 74
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    DesignSize = (
      983
      74)
    object btnEtcMenu: TLMDSpeedButton
      Left = 918
      Top = 1
      Width = 65
      Height = 70
      Caption = #44592#53440#47700#45684
      Color = 5131854
      AutoSize = False
      Anchors = [akRight, akBottom]
      ThemeMode = ttmNative
      DropDownCombo = True
      DropDownMenu = PopupMenu1
    end
    object btnGoodsSearch: TLMDButton
      Left = 4
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F1)'#13#10#13#10#49345#54408#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnGoodsSearchClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnMemberSearch: TLMDButton
      Left = 65
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F2)'#13#10#13#10#54924#50896#44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnMemberSearchClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnReceiptSearch: TLMDButton
      Left = 126
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F3)'#13#10#13#10#50689#49688#51613
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnReceiptSearchClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCarryIn: TLMDButton
      Left = 187
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F4)'#13#10#13#10#48152#51077
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnCarryInClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleCancel: TLMDButton
      Left = 248
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F5)'#13#10#13#10#49345#54408#52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnSaleCancelClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnTempSale: TLMDButton
      Left = 309
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F6)'#13#10#13#10#51076#49884#46321#47197
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnTempSaleClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnCalculation: TLMDButton
      Left = 381
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F8)'#13#10#13#10#49548#44228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnCalculationClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleAllCancel: TLMDButton
      Left = 784
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Anchors = [akRight, akBottom]
      Caption = '(Del)'#13#10#13#10#51204#52404#52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnSaleAllCancelClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleDelay: TLMDButton
      Left = 845
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Anchors = [akRight, akBottom]
      Caption = '(Ins)'#13#10#13#10#54032#47588#48372#47448
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnSaleDelayClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleQuty: TLMDButton
      Left = 518
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F9)'#13#10#13#10#49688#47049
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = btnSaleQutyClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleDiscount: TLMDButton
      Left = 579
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F10)'#13#10#13#10#45800#54408#54624#51064
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = btnSaleDiscountClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPriceChange: TLMDButton
      Left = 640
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F11)'#13#10#13#10#47588#44032#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      OnClick = btnPriceChangeClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleAllDiscount: TLMDButton
      Left = 701
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F12)'#13#10#13#10#51204#52404#54624#51064
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
      OnClick = btnSaleAllDiscountClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleAllQuty: TLMDButton
      Left = 457
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F7)'#13#10#13#10#51204#52404#49688#47049
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      Visible = False
      OnClick = btnSaleAllQutyClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnUnionGoods: TLMDButton
      Left = 457
      Top = 1
      Width = 60
      Height = 70
      Hint = ''
      Caption = '(F7)'#13#10#13#10#45824#54364#49345#54408
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
      OnClick = btnUnionGoodsClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object UnionGoodsPanel: TLMDSimplePanel
    Left = 799
    Top = 178
    Width = 331
    Height = 387
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 9
    Visible = False
    object Label29: TLabel
      Left = 5
      Top = 5
      Width = 321
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #45824#54364' '#49345#54408' '#47785#47197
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
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 518
    end
    object Panel15: TPanel
      Left = 5
      Top = 25
      Width = 321
      Height = 357
      Align = alClient
      BevelOuter = bvNone
      BorderWidth = 3
      Color = clSilver
      ParentBackground = False
      TabOrder = 0
      object btnUnionPrevious: TBitBtn
        Left = 0
        Top = 0
        Width = 321
        Height = 25
        Caption = #51060#51204' '#49345#54408
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnUnionPreviousClick
      end
      object btnUnionNext: TBitBtn
        Left = 0
        Top = 332
        Width = 321
        Height = 25
        Caption = #45796#51020' '#49345#54408
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnUnionNextClick
      end
      object btnUnionGoods1: TDDButton
        Tag = 1
        Left = 2
        Top = 29
        Width = 315
        Height = 41
        BtnHiliteClr = 8224125
        BeginColor = 8224125
        EndColor = 5131854
        SwapColors = False
        GradientStyle = gsLeftTop
        HTextLayout = tlCenter
        VTextLayout = tlMiddle
        FrameSize = 2
        OnClick = btnUnionGoods1Click
        DisableColor = 9474192
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        TabStop = True
      end
      object btnUnionGoods2: TDDButton
        Tag = 2
        Left = 2
        Top = 72
        Width = 315
        Height = 41
        BtnHiliteClr = 8224125
        BeginColor = 8224125
        EndColor = 5131854
        SwapColors = False
        GradientStyle = gsLeftTop
        HTextLayout = tlCenter
        VTextLayout = tlMiddle
        FrameSize = 2
        OnClick = btnUnionGoods2Click
        DisableColor = 9474192
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        TabStop = True
      end
      object btnUnionGoods3: TDDButton
        Tag = 3
        Left = 2
        Top = 115
        Width = 315
        Height = 41
        BtnHiliteClr = 8224125
        BeginColor = 8224125
        EndColor = 5131854
        SwapColors = False
        GradientStyle = gsLeftTop
        HTextLayout = tlCenter
        VTextLayout = tlMiddle
        FrameSize = 2
        OnClick = btnUnionGoods3Click
        DisableColor = 9474192
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        TabStop = True
      end
      object btnUnionGoods4: TDDButton
        Tag = 4
        Left = 2
        Top = 158
        Width = 315
        Height = 41
        BtnHiliteClr = 8224125
        BeginColor = 8224125
        EndColor = 5131854
        SwapColors = False
        GradientStyle = gsLeftTop
        HTextLayout = tlCenter
        VTextLayout = tlMiddle
        FrameSize = 2
        OnClick = btnUnionGoods4Click
        DisableColor = 9474192
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        TabStop = True
      end
      object btnUnionGoods5: TDDButton
        Tag = 5
        Left = 2
        Top = 201
        Width = 315
        Height = 41
        BtnHiliteClr = 8224125
        BeginColor = 8224125
        EndColor = 5131854
        SwapColors = False
        GradientStyle = gsLeftTop
        HTextLayout = tlCenter
        VTextLayout = tlMiddle
        FrameSize = 2
        OnClick = btnUnionGoods5Click
        DisableColor = 9474192
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        TabStop = True
      end
      object btnUnionGoods6: TDDButton
        Tag = 6
        Left = 2
        Top = 244
        Width = 315
        Height = 41
        BtnHiliteClr = 8224125
        BeginColor = 8224125
        EndColor = 5131854
        SwapColors = False
        GradientStyle = gsLeftTop
        HTextLayout = tlCenter
        VTextLayout = tlMiddle
        FrameSize = 2
        OnClick = btnUnionGoods6Click
        DisableColor = 9474192
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 7
        TabStop = True
      end
      object btnUnionGoods7: TDDButton
        Tag = 7
        Left = 2
        Top = 287
        Width = 315
        Height = 41
        BtnHiliteClr = 8224125
        BeginColor = 8224125
        EndColor = 5131854
        SwapColors = False
        GradientStyle = gsLeftTop
        HTextLayout = tlCenter
        VTextLayout = tlMiddle
        FrameSize = 2
        OnClick = btnUnionGoods7Click
        DisableColor = 9474192
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        TabStop = True
      end
    end
    object btnUnionGoodsFind: TLMDButton
      Left = 14
      Top = 30
      Width = 45
      Height = 16
      Hint = ''
      Caption = 'F'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = btnUnionGoodsFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object ReceiptFindPanel: TLMDSimplePanel
    Left = 850
    Top = 122
    Width = 661
    Height = 497
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 6
    Visible = False
    object Label14: TLabel
      Left = 5
      Top = 5
      Width = 651
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #50689' '#49688' '#51613' '#44160' '#49353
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
      ExplicitLeft = 89
      ExplicitTop = 8
    end
    object Label15: TLabel
      Left = 5
      Top = 462
      Width = 651
      Height = 5
      Align = alBottom
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 7
      ExplicitTop = 302
      ExplicitWidth = 727
    end
    object Label16: TLabel
      Left = 5
      Top = 25
      Width = 651
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 24
      ExplicitTop = 0
      ExplicitWidth = 918
    end
    object Label17: TLabel
      Left = 5
      Top = 296
      Width = 651
      Height = 5
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 3
      ExplicitTop = 284
    end
    object Label24: TLabel
      Left = 5
      Top = 81
      Width = 651
      Height = 5
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 9
      ExplicitTop = 85
    end
    object Label27: TLabel
      Left = 5
      Top = 278
      Width = 651
      Height = 18
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #49345'  '#49464'  '#45236'  '#50669
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label28: TLabel
      Left = 5
      Top = 273
      Width = 651
      Height = 5
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 3
      ExplicitTop = 284
    end
    object Panel7: TPanel
      Left = 5
      Top = 467
      Width = 651
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 0
      object btnReceiptAppend: TButton
        Left = 425
        Top = 1
        Width = 105
        Height = 25
        Caption = #48152#54408#46321#47197'(F7)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnReceiptAppendClick
      end
      object btnReceiptAppendCancel: TButton
        Left = 536
        Top = 0
        Width = 105
        Height = 25
        Caption = #52712#49548'(F9)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnReceiptAppendCancelClick
        OnKeyDown = FormKeyDown
      end
      object btnReceiptPrint: TButton
        Left = 318
        Top = 0
        Width = 105
        Height = 25
        Caption = #50689#49688#51613#52636#47141'(F8)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = btnGoodsFindAppendClick
      end
      object btnReceiptAppendCard: TButton
        Left = 0
        Top = 1
        Width = 105
        Height = 25
        Caption = #52852#46300#48152#54408'(F10)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnClick = btnReceiptAppendCardClick
      end
    end
    object Panel8: TPanel
      Left = 5
      Top = 28
      Width = 651
      Height = 53
      Align = alTop
      BevelOuter = bvNone
      Color = 6570793
      ParentBackground = False
      TabOrder = 1
      object Label18: TLabel
        Left = 13
        Top = 17
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #50689#49688#51613#48264#54840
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
      object Label21: TLabel
        Left = 263
        Top = 5
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #51648#51216#44396#48516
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
        Left = 263
        Top = 29
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #54252#49828#44396#48516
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
      object edtReceiptNo: TEdit
        Left = 84
        Top = 17
        Width = 165
        Height = 20
        AutoSize = False
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 0
        OnEnter = edtReceiptNoEnter
        OnKeyDown = FormKeyDown
        OnKeyPress = edtReceiptNoKeyPress
      end
      object btnReceiptFind: TLMDButton
        Left = 571
        Top = 6
        Width = 70
        Height = 40
        Hint = ''
        Caption = '(F5)'#13#10#44160#49353
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnReceiptFindClick
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object cmbbxReceptBranch: TComboBox
        Left = 334
        Top = 5
        Width = 180
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 2
        OnChange = cmbbxReceptBranchChange
        OnKeyDown = FormKeyDown
      end
      object cmbbxReceptPos: TComboBox
        Left = 334
        Top = 29
        Width = 180
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 3
        OnKeyDown = FormKeyDown
      end
    end
    object grdSaleList: TAdvStringGrid
      Left = 5
      Top = 86
      Width = 651
      Height = 187
      Cursor = crDefault
      Align = alTop
      ColCount = 12
      Ctl3D = False
      DefaultRowHeight = 25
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
      TabOrder = 2
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdSaleListGetAlignment
      OnRowChanging = grdSaleListRowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #50689#49688#51613#48264#54840
        #54032#47588#49884#44036
        #54252#49828#48264#54840
        #54032#47588#49688#47049
        #54032#47588#44552#50529
        #48155#51008#44552#50529
        #54924#50896#47749)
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
      FixedColWidth = 118
      FixedRowHeight = 25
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
        118
        105
        60
        60
        100
        92
        64
        64
        64
        64
        64
        64)
      RowHeights = (
        25
        25)
    end
    object grdSaledeList: TAdvStringGrid
      Left = 5
      Top = 301
      Width = 651
      Height = 161
      Cursor = crDefault
      Align = alClient
      ColCount = 9
      Ctl3D = False
      DefaultRowHeight = 25
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 3
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdSaledeListGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #49345#54408#47749
        #51221#44032
        '(%)'
        #54032#47588#44032
        #49688#47049
        #54032#47588#44552#50529
        #44396#48516)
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
      FixedFooters = 1
      FixedColWidth = 295
      FixedRowHeight = 25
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
        295
        72
        39
        71
        55
        64
        64
        64
        64)
      RowHeights = (
        25
        25
        25)
    end
  end
  object SaleDeplayPanel: TLMDSimplePanel
    Left = 885
    Top = 97
    Width = 661
    Height = 497
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 8
    Visible = False
    object Label25: TLabel
      Left = 5
      Top = 5
      Width = 651
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #54032#47588' '#48372#47448' '#44160#49353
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
      ExplicitTop = 6
    end
    object Label39: TLabel
      Left = 5
      Top = 25
      Width = 651
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 24
      ExplicitTop = 0
      ExplicitWidth = 918
    end
    object Panel3: TPanel
      Left = 5
      Top = 467
      Width = 651
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 0
      object btnDelayAppendCancel: TButton
        Left = 545
        Top = 0
        Width = 100
        Height = 25
        Caption = #52712#49548'(F9)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnDelayAppendCancelClick
        OnKeyDown = FormKeyDown
      end
      object btnDelayAppend: TButton
        Left = 439
        Top = 0
        Width = 100
        Height = 25
        Caption = #49440#53469'(F8)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnDelayAppendClick
      end
      object btnDelayAllDelete: TButton
        Left = 7
        Top = 0
        Width = 80
        Height = 25
        Caption = #51204#52404#49325#51228
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = btnDelayAllDeleteClick
      end
      object btnDelayDelete: TButton
        Left = 89
        Top = 0
        Width = 80
        Height = 25
        Caption = #49325#51228
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnClick = btnDelayDeleteClick
      end
    end
    object Panel9: TPanel
      Left = 5
      Top = 28
      Width = 651
      Height = 53
      Align = alTop
      BevelOuter = bvNone
      Color = 6570793
      ParentBackground = False
      TabOrder = 1
      object Label47: TLabel
        Left = 374
        Top = 15
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #54252#49828#44396#48516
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
      object btnDelayFind: TLMDButton
        Left = 571
        Top = 6
        Width = 70
        Height = 40
        Hint = ''
        Caption = '(F5)'#13#10#44160#49353
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnDelayFindClick
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object cmbbxDelayPosNo: TComboBox
        Left = 446
        Top = 15
        Width = 114
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 1
        OnKeyDown = FormKeyDown
      end
    end
    object Panel10: TPanel
      Left = 5
      Top = 81
      Width = 185
      Height = 386
      Align = alLeft
      BevelOuter = bvNone
      BorderWidth = 3
      Color = clSilver
      ParentBackground = False
      TabOrder = 2
      object Label43: TLabel
        Left = 3
        Top = 3
        Width = 179
        Height = 18
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = #44160' '#49353' '#47785' '#47197
        Color = 9211020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
        ExplicitLeft = 0
        ExplicitTop = 4
        ExplicitWidth = 185
      end
      object Label41: TLabel
        Left = 3
        Top = 21
        Width = 179
        Height = 3
        Align = alTop
        AutoSize = False
        Color = clSilver
        ParentColor = False
        Transparent = False
      end
      object grdMainDelay: TAdvStringGrid
        Left = 3
        Top = 24
        Width = 179
        Height = 359
        Cursor = crDefault
        Align = alClient
        ColCount = 10
        Ctl3D = False
        DefaultRowHeight = 25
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
        OnGetAlignment = grdMainDelayGetAlignment
        OnRowChanging = grdMainDelayRowChanging
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #48372#47448#48264#54840
          #48372#47448#49884#44036)
        ColumnSize.Stretch = True
        ColumnSize.StretchColumn = 1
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
        FixedColWidth = 78
        FixedRowHeight = 25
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
          78
          64
          64
          60
          100
          64
          64
          64
          64
          64)
        RowHeights = (
          25
          25)
      end
    end
    object Panel11: TPanel
      Left = 190
      Top = 81
      Width = 466
      Height = 386
      Align = alClient
      BevelOuter = bvNone
      BorderWidth = 3
      Caption = 'Panel11'
      Color = clSilver
      ParentBackground = False
      TabOrder = 3
      object Label44: TLabel
        Left = 3
        Top = 3
        Width = 460
        Height = 18
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = #49345'  '#49464'  '#45236'  '#50669
        Color = 9211020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
        ExplicitLeft = 0
        ExplicitTop = 4
        ExplicitWidth = 466
      end
      object Label48: TLabel
        Left = 3
        Top = 21
        Width = 460
        Height = 3
        Align = alTop
        AutoSize = False
        Color = clSilver
        ParentColor = False
        Transparent = False
      end
      object grdDetailDelay: TAdvStringGrid
        Left = 3
        Top = 24
        Width = 460
        Height = 359
        Cursor = crDefault
        Align = alClient
        ColCount = 30
        Ctl3D = False
        DefaultRowHeight = 25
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
        OnGetAlignment = grdDetailDelayGetAlignment
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #49345#54408#47749
          #49688#47049
          #54032#47588#44552#50529)
        ColumnSize.Stretch = True
        ColumnSize.StretchColumn = 2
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
        FixedColWidth = 326
        FixedRowHeight = 25
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = #44404#47548
        FixedFont.Style = [fsBold]
        Flat = True
        FloatFormat = '%.0n'
        FloatingFooter.Color = clSilver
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
          326
          72
          64
          71
          55
          64
          34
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
          64
          64
          64
          64
          64
          64
          64)
        RowHeights = (
          25
          25)
      end
    end
  end
  object MemberFindPanel: TLMDSimplePanel
    Left = 126
    Top = 92
    Width = 661
    Height = 449
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 5
    Visible = False
    object Label6: TLabel
      Left = 5
      Top = 5
      Width = 651
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #54924' '#50896' '#44160' '#49353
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
      ExplicitLeft = -196
      ExplicitTop = 2
    end
    object Label7: TLabel
      Left = 5
      Top = 414
      Width = 651
      Height = 5
      Align = alBottom
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 7
      ExplicitTop = 302
      ExplicitWidth = 727
    end
    object Label8: TLabel
      Left = 5
      Top = 25
      Width = 651
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 24
      ExplicitTop = 0
      ExplicitWidth = 918
    end
    object Label9: TLabel
      Left = 5
      Top = 81
      Width = 651
      Height = 5
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 21
      ExplicitTop = 156
      ExplicitWidth = 727
    end
    object Panel5: TPanel
      Left = 5
      Top = 419
      Width = 651
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 0
      object btnMemberSelect: TButton
        Left = 437
        Top = 0
        Width = 100
        Height = 25
        Caption = #54924#50896#49440#53469'(F8)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnMemberSelectClick
      end
      object btnMemberSelectCancel: TButton
        Left = 543
        Top = 0
        Width = 100
        Height = 25
        Caption = #52712#49548'(F9)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnMemberSelectCancelClick
      end
      object btnMemberAppend: TButton
        Left = 10
        Top = 1
        Width = 100
        Height = 25
        Caption = #54924#50896#46321#47197'(F7)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = btnMemberAppendClick
      end
    end
    object Panel6: TPanel
      Left = 5
      Top = 28
      Width = 651
      Height = 53
      Align = alTop
      BevelOuter = bvNone
      Color = 6570793
      ParentBackground = False
      TabOrder = 1
      object Label10: TLabel
        Left = 306
        Top = 6
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #54924#50896#48264#54840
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
        Left = 10
        Top = 29
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #51204#54868#48264#54840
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
        Left = 10
        Top = 6
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #54924' '#50896' '#47749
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
      object edtMemberFindNo: TEdit
        Left = 377
        Top = 6
        Width = 150
        Height = 20
        AutoSize = False
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 1
        OnKeyDown = FormKeyDown
        OnKeyPress = edtMemberFindNoKeyPress
      end
      object edtMemberFindTel: TEdit
        Left = 81
        Top = 29
        Width = 150
        Height = 20
        AutoSize = False
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 2
        OnKeyDown = FormKeyDown
        OnKeyPress = edtGoodsFindGoodsNameKeyPress
      end
      object edtMemberFindName: TEdit
        Left = 81
        Top = 6
        Width = 150
        Height = 20
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 0
        OnKeyDown = FormKeyDown
        OnKeyPress = edtGoodsFindGoodsNameKeyPress
      end
      object btnMemberFindFind: TLMDButton
        Left = 573
        Top = 6
        Width = 65
        Height = 40
        Hint = ''
        Caption = '(F5)'#13#10#44160#49353
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnClick = btnMemberFindFindClick
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object edtSignPadValue: TEdit
        Left = 233
        Top = 29
        Width = 150
        Height = 18
        CharCase = ecUpperCase
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 4
        Visible = False
        OnKeyDown = FormKeyDown
        OnKeyPress = grdGoodsFindKeyPress
      end
      object btnSignPadPhone: TLMDButton
        Left = 237
        Top = 6
        Width = 52
        Height = 20
        Hint = ''
        Caption = #54840#52636'(F4)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        OnClick = btnSignPadPhoneClick
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
    end
    object grdMemberList: TAdvStringGrid
      Left = 5
      Top = 86
      Width = 651
      Height = 328
      Cursor = crDefault
      Align = alClient
      ColCount = 15
      Ctl3D = False
      DefaultRowHeight = 35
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
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = grdMemberListKeyPress
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdMemberListGetAlignment
      OnGetFormat = grdMemberListGetFormat
      OnClickSort = grdMemberListClickSort
      OnDblClickCell = grdMemberListDblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #54924#50896#47749
        #54924#50896#48264#54840
        #50500#51060#46356
        #49373#45380#50900#51068
        #51204#54868#48264#54840
        #55092#45824#51204#54868
        #54924#50896#44396#48516
        #51201#47549#44552)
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
      FixedColWidth = 115
      FixedRowHeight = 25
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
      SortSettings.Column = 0
      SortSettings.Show = True
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        115
        75
        60
        75
        85
        96
        60
        64
        64
        64
        64
        64
        64
        64
        64)
      RowHeights = (
        25
        35)
    end
  end
  object TempGoodsPanel: TLMDSimplePanel
    Left = 938
    Top = 185
    Width = 411
    Height = 196
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 7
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
      Caption = #51076#49884' '#54032#47588' '#46321#47197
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
    object Label69: TLabel
      Left = 16
      Top = 81
      Width = 70
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #49345' '#54408' '#47749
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
      Top = 131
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
    object Label75: TLabel
      Left = 16
      Top = 106
      Width = 70
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #54032' '#47588' '#44032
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
    object edtTempGoodsName: TEdit
      Left = 86
      Top = 81
      Width = 307
      Height = 18
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyPress = edtTempGoodsNameKeyPress
    end
    object Panel1: TPanel
      Left = 5
      Top = 166
      Width = 401
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 4
      object btnTempAppend: TButton
        Left = 238
        Top = 0
        Width = 76
        Height = 25
        Caption = #46321#47197'(F8)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnTempAppendClick
      end
      object btnTempAppendCancel: TButton
        Left = 320
        Top = 0
        Width = 76
        Height = 25
        Caption = #52712#49548'(F9)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnTempAppendCanclClick
      end
    end
    object edtTempSaleQuty: TEdit
      Left = 85
      Top = 131
      Width = 85
      Height = 18
      Alignment = taRightJustify
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 3
      OnExit = edtTempSaleQutyExit
      OnKeyPress = edtTempGoodsNameKeyPress
    end
    object edtTempSalePrice: TEdit
      Left = 86
      Top = 106
      Width = 120
      Height = 18
      Alignment = taRightJustify
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 2
      OnExit = edtTempSalePriceExit
      OnKeyPress = edtTempGoodsNameKeyPress
    end
    object GroupBox1: TGroupBox
      Left = 16
      Top = 43
      Width = 123
      Height = 24
      TabOrder = 0
      object rbKind1: TRadioButton
        Left = 10
        Top = 3
        Width = 50
        Height = 14
        Caption = #46020#49436
        Checked = True
        TabOrder = 0
        TabStop = True
        OnKeyPress = edtTempGoodsNameKeyPress
      end
      object rbKind2: TRadioButton
        Left = 66
        Top = 4
        Width = 50
        Height = 14
        Caption = #47928#44396
        TabOrder = 1
        OnKeyPress = edtTempGoodsNameKeyPress
      end
    end
  end
  object MemberAppendPanel: TLMDSimplePanel
    Left = -141
    Top = 247
    Width = 286
    Height = 134
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 10
    Visible = False
    object Label40: TLabel
      Left = 5
      Top = 25
      Width = 276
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
    object Label42: TLabel
      Left = 5
      Top = 5
      Width = 276
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #54924' '#50896' '#46321' '#47197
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
      ExplicitLeft = -99
      ExplicitTop = 9
    end
    object Label45: TLabel
      Left = 5
      Top = 28
      Width = 276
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
      Left = 48
      Top = 45
      Width = 70
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #54924#50896#53076#46300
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
    object Label50: TLabel
      Left = 48
      Top = 72
      Width = 70
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #54924' '#50896' '#47749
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
    object edtMemberAppendMemberNo: TEdit
      Left = 118
      Top = 45
      Width = 120
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 11
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = edtTempGoodsNameKeyPress
    end
    object Panel12: TPanel
      Left = 5
      Top = 104
      Width = 276
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 2
      object btnMemberAppendRegist: TButton
        Left = 118
        Top = 0
        Width = 76
        Height = 25
        Caption = #46321#47197'(F8)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnMemberAppendRegistClick
      end
      object btnMemberAppendRegistCancel: TButton
        Left = 195
        Top = 0
        Width = 76
        Height = 25
        Caption = #52712#49548'(F9)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnMemberAppendRegistCancelClick
      end
    end
    object edtMemberAppendMemberName: TEdit
      Left = 118
      Top = 72
      Width = 120
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtTempGoodsNameKeyPress
    end
  end
  object GoodsFindPanel: TLMDSimplePanel
    Left = 860
    Top = 150
    Width = 702
    Height = 459
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 4
    Visible = False
    object Label77: TLabel
      Left = 5
      Top = 5
      Width = 692
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #49345' '#54408' '#44160' '#49353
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
      ExplicitLeft = -22
      ExplicitTop = 7
      ExplicitWidth = 651
    end
    object Label53: TLabel
      Left = 5
      Top = 78
      Width = 692
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = -87
      ExplicitTop = 58
      ExplicitWidth = 651
    end
    object Label2: TLabel
      Left = 5
      Top = 424
      Width = 692
      Height = 5
      Align = alBottom
      AutoSize = False
      Color = clSilver
      ParentColor = False
      Transparent = False
      ExplicitLeft = 7
      ExplicitTop = 302
      ExplicitWidth = 727
    end
    object Panel2: TPanel
      Left = 5
      Top = 429
      Width = 692
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 0
      object btnGoodsFindAppend: TButton
        Left = 481
        Top = 0
        Width = 100
        Height = 25
        Caption = #49345#54408#49440#53469'(F8)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnGoodsFindAppendClick
      end
      object btnGoodsFindAppendCancel: TButton
        Left = 587
        Top = 0
        Width = 100
        Height = 25
        Caption = #52712#49548'(F9)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnGoodsFindAppendCancelClick
      end
      object btnGoodsFindAppendContinue: TButton
        Left = 375
        Top = 0
        Width = 100
        Height = 25
        Caption = #44228#49549#49440#53469'(F10)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = btnGoodsFindAppendContinueClick
      end
    end
    object Panel4: TPanel
      Left = 5
      Top = 25
      Width = 692
      Height = 53
      Align = alTop
      BevelOuter = bvNone
      Color = 6570793
      ParentBackground = False
      TabOrder = 1
      object Label56: TLabel
        Left = 10
        Top = 6
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #49345' '#54408' '#47749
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
      object Label57: TLabel
        Left = 10
        Top = 29
        Width = 70
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #49345#54408#53076#46300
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
      object Label58: TLabel
        Left = 265
        Top = 6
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
      object Label59: TLabel
        Left = 265
        Top = 29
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
      object edtGoodsFindGoodsName: TEdit
        Left = 81
        Top = 6
        Width = 180
        Height = 20
        AutoSize = False
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 0
        OnKeyDown = FormKeyDown
        OnKeyPress = edtGoodsFindGoodsNameKeyPress
      end
      object edtGoodsFindGoodsCode: TEdit
        Left = 81
        Top = 29
        Width = 180
        Height = 20
        AutoSize = False
        Ctl3D = False
        ImeMode = imSAlpha
        ImeName = 'Microsoft IME 2010'
        MaxLength = 13
        ParentCtl3D = False
        TabOrder = 2
        OnKeyDown = FormKeyDown
        OnKeyPress = edtGoodsFindGoodsNameKeyPress
      end
      object edtGoodsFindPubName: TEdit
        Left = 336
        Top = 6
        Width = 120
        Height = 20
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        TabOrder = 1
        OnKeyDown = FormKeyDown
        OnKeyPress = edtGoodsFindGoodsNameKeyPress
      end
      object edtGoodsFindWriter: TEdit
        Left = 336
        Top = 29
        Width = 120
        Height = 20
        AutoSize = False
        CharCase = ecUpperCase
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        TabOrder = 3
        OnKeyDown = FormKeyDown
        OnKeyPress = edtGoodsFindGoodsNameKeyPress
      end
      object btnGoodsFindFind: TLMDButton
        Left = 469
        Top = 6
        Width = 70
        Height = 40
        Hint = ''
        Caption = '(F5)'#13#10#44160#49353
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
        OnClick = btnGoodsFindFindClick
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object btnGoodsFindFind2: TLMDButton
        Left = 542
        Top = 6
        Width = 70
        Height = 40
        Hint = ''
        Caption = '(F6)'#13#10#51473#44036#51088
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
        OnClick = btnGoodsFindFind2Click
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object btnGoodsFindFind3: TLMDButton
        Left = 615
        Top = 6
        Width = 70
        Height = 40
        Hint = ''
        Caption = '(F7)'#13#10#44368#44284#49436
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = btnGoodsFindFind3Click
        OnKeyDown = FormKeyDown
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
    end
    object grdGoodsFind: TAdvStringGrid
      Left = 5
      Top = 81
      Width = 692
      Height = 343
      Cursor = crDefault
      Align = alClient
      ColCount = 10
      Ctl3D = False
      DefaultRowHeight = 30
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = grdGoodsFindKeyPress
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdGoodsFindGetAlignment
      OnDblClickCell = grdGoodsFindDblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #49345' '#54408' '#47749
        #48148#53076#46300
        #52636#54032#49324#47749
        #51200#51088#47749
        #51221#44032
        #54032#47588#44032
        #51116#44256
        '(%)'
        #44396#48516)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 8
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
      FixedColWidth = 207
      FixedRowHeight = 30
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
      WordWrap = False
      ColWidths = (
        207
        100
        86
        57
        55
        55
        45
        35
        64
        71)
      RowHeights = (
        30
        30)
    end
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 15
    Top = 118
  end
  object PopupMenu1: TPopupMenu
    Left = 754
    Top = 607
    object N1: TMenuItem
      Caption = #44396#48516' '#47588#52636' '#52636#47141
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #51204#52404' '#47588#52636' '#52636#47141
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #49884#44036#45824#48324' '#47588#52636#52636#47141
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Caption = #46024#53685' '#50676#44592
      OnClick = N5Click
    end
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
    Left = 484
    Top = 336
  end
  object ComPort2: TComPort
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
    Left = 568
    Top = 348
  end
end

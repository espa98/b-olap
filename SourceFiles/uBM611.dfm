object BM611: TBM611
  Left = 0
  Top = 0
  Caption = #54924#50896#54788#54889' (BM611.T.1253)'
  ClientHeight = 683
  ClientWidth = 1013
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
    Width = 1013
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
    Top = 631
    Width = 1013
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
    Top = 87
    Width = 1013
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 3
    ExplicitTop = 41
  end
  object Label6: TLabel
    Left = 0
    Top = 43
    Width = 1013
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 3
    ExplicitTop = 33
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1013
    Height = 40
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label35: TLabel
      Left = 789
      Top = 13
      Width = 11
      Height = 13
      Caption = '~'
      Color = 8224125
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object cmbbxSelectKind3: TComboBox
      Left = 569
      Top = 9
      Width = 104
      Height = 20
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnChange = cmbbxSelectKind3Change
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxSelectKind1KeyPress
      Items.Strings = (
        #46321#47197#51068#51088' '#47924#49884
        #46321#47197#51068#51088' '#51648#51221
        #50976#54952#44592#44036' '#47924#49884
        #50976#54952#44592#44036' '#51648#51221)
    end
    object btnFind: TLMDButton
      Left = 913
      Top = 3
      Width = 90
      Height = 34
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object cmbbxSelectKind2: TComboBox
      Left = 410
      Top = 9
      Width = 149
      Height = 20
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxSelectKind1KeyPress
    end
    object cmbbxSelectKind1: TComboBox
      Left = 283
      Top = 9
      Width = 117
      Height = 20
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxSelectKind1KeyPress
      Items.Strings = (
        #47784#46304#54924#50896
        'VIP '#54924#50896
        #51068#48152#54924#50896)
    end
    object dtpFromDate: TDateTimePicker
      Left = 687
      Top = 9
      Width = 100
      Height = 20
      Date = 41619.000000000000000000
      Time = 0.676018530102737700
      ImeName = 'Microsoft IME 2010'
      TabOrder = 3
    end
    object dtpToDate: TDateTimePicker
      Left = 801
      Top = 9
      Width = 100
      Height = 20
      Date = 41619.000000000000000000
      Time = 0.676018530102737700
      ImeName = 'Microsoft IME 2010'
      TabOrder = 4
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 664
    Width = 1013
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
    Top = 634
    Width = 1013
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnClose: TLMDButton
      Left = 919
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
      TabOrder = 1
      OnClick = btnPreviewClick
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
      TabOrder = 2
      OnClick = btnPrintClick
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
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 90
    Width = 1013
    Height = 402
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 2
    Bevel.Mode = bmCustom
    TabOrder = 3
    object Label2: TLabel
      Left = 2
      Top = 2
      Width = 1009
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
      ExplicitLeft = 3
      ExplicitTop = 6
      ExplicitWidth = 435
    end
    object Label7: TLabel
      Left = 2
      Top = 20
      Width = 1009
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 3
      ExplicitTop = 41
      ExplicitWidth = 1013
    end
    object grdMain: TAdvStringGrid
      Left = 2
      Top = 23
      Width = 1009
      Height = 377
      Cursor = crDefault
      Align = alClient
      ColCount = 9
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
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #49457#47749
        #54924#50896#48264#54840
        #46321#47197#51068#51088
        #44396#48516
        #51204#54868#48264#54840
        #47784#48148#51068
        #51452#49548
        #44032#51077#51648#51216
        ''
        '')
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
      FixedColWidth = 40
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
        40
        99
        89
        80
        75
        95
        95
        303
        131)
      RowHeights = (
        22
        22)
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 46
    Width = 1013
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    Color = 8224125
    ParentBackground = False
    TabOrder = 4
    object Panel1: TPanel
      Left = 4
      Top = 4
      Width = 127
      Height = 33
      BevelInner = bvLowered
      TabOrder = 0
      object chkbx_sex: TCheckBox
        Left = 7
        Top = 8
        Width = 49
        Height = 17
        Caption = #49457#48324
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbx_sexClick
      end
      object cmbbx_sex: TComboBox
        Left = 59
        Top = 5
        Width = 60
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 1
        Items.Strings = (
          #45224#51088
          #50668#51088)
      end
    end
    object Panel5: TPanel
      Left = 137
      Top = 4
      Width = 156
      Height = 33
      BevelInner = bvLowered
      TabOrder = 1
      object chkbx_age: TCheckBox
        Left = 8
        Top = 8
        Width = 49
        Height = 17
        Caption = #50672#47161
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbx_ageClick
      end
      object cmbbx_age: TComboBox
        Left = 59
        Top = 5
        Width = 89
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 1
        Items.Strings = (
          '20'#45824#48120#47564
          '20'#45824
          '30'#45824
          '40'#45824
          '50'#45824
          '60'#45824#51060#49345)
      end
    end
    object Panel6: TPanel
      Left = 302
      Top = 4
      Width = 212
      Height = 33
      BevelInner = bvLowered
      TabOrder = 2
      object Label3: TLabel
        Left = 177
        Top = 10
        Width = 28
        Height = 13
        Caption = #51060#49345
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object chkbx_sale: TCheckBox
        Left = 8
        Top = 8
        Width = 77
        Height = 17
        Caption = #54032#47588#44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbx_saleClick
      end
      object curedt_sale: TCurrencyEdit
        Left = 91
        Top = 6
        Width = 85
        Height = 21
        AutoSize = False
        Ctl3D = False
        DisplayFormat = '#,###'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        PosColor = clWindowText
        TabOrder = 1
        OnKeyPress = curedt_saleKeyPress
      end
    end
    object Panel7: TPanel
      Left = 523
      Top = 4
      Width = 215
      Height = 33
      BevelInner = bvLowered
      TabOrder = 3
      object Label4: TLabel
        Left = 178
        Top = 10
        Width = 28
        Height = 13
        Caption = #51060#49345
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object chkbx_point: TCheckBox
        Left = 7
        Top = 8
        Width = 77
        Height = 17
        Caption = #44288#47532#44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbx_pointClick
      end
      object curedt_point: TCurrencyEdit
        Left = 89
        Top = 6
        Width = 85
        Height = 21
        AutoSize = False
        Ctl3D = False
        DisplayFormat = '#,###'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        PosColor = clWindowText
        TabOrder = 1
        OnKeyPress = curedt_pointKeyPress
      end
    end
    object Panel8: TPanel
      Left = 748
      Top = 4
      Width = 255
      Height = 33
      BevelInner = bvLowered
      TabOrder = 4
      object chkbx_etc: TCheckBox
        Left = 8
        Top = 8
        Width = 49
        Height = 17
        Caption = #44592#53440
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbx_etcClick
      end
      object cmbbx_etc1: TComboBox
        Left = 59
        Top = 5
        Width = 89
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 1
        OnChange = cmbbx_etc1Change
        Items.Strings = (
          #51649#50629
          #52712#48120
          #44288#49900#48516#50556)
      end
      object cmbbx_etc2: TComboBox
        Left = 151
        Top = 5
        Width = 96
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 2
        Items.Strings = (
          '')
      end
    end
  end
  object SummaryPanel: TLMDSimplePanel
    Left = 0
    Top = 492
    Width = 1013
    Height = 139
    Hint = ''
    Align = alBottom
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 2
    Bevel.Mode = bmCustom
    TabOrder = 5
    object Label8: TLabel
      Left = 2
      Top = 2
      Width = 1009
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#51204#52404#54924#50896#54788#54889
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
      ExplicitLeft = 3
      ExplicitTop = 6
      ExplicitWidth = 435
    end
    object Label9: TLabel
      Left = 2
      Top = 20
      Width = 1009
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 3
      ExplicitTop = 41
      ExplicitWidth = 1013
    end
    object grdSummary: TAdvStringGrid
      Left = 2
      Top = 23
      Width = 1009
      Height = 114
      Cursor = crDefault
      Align = alClient
      ColCount = 6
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
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdSummaryGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #51648#51216#47749
        #54540#47000#54000#45336
        #54532#46972#51076
        #51068#48152
        #54924#50896#44228
        '')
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
      FixedColWidth = 67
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
        67
        245
        151
        143
        148
        253)
      RowHeights = (
        22
        22
        22)
    end
  end
  object Report611: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41831.507337824080000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report611GetValue
    Left = 384
    Top = 176
    Datasets = <
      item
        DataSet = StringDS611
        DataSetName = 'StringDS611'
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
          Left = 902.929133858267700000
          Top = 102.102350000000000000
          Width = 141.732283464566900000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 313.322834645669300000
          Top = 102.102350000000000000
          Width = 41.574803149606300000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 230.173228346456700000
          Top = 102.102350000000000000
          Width = 83.149606299212600000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 139.842519685039400000
          Top = 102.094488190000000000
          Width = 90.708661417322830000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 41.952755905511810000
          Top = 102.094488190000000000
          Width = 98.267716535433070000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952755905511800
          Top = 102.094488190000000000
          Width = 41.952755905511810000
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
            #54924'  '#50896'  '#54788'  '#54889)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 69.921259840000000000
          Width = 763.465060000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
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
          Left = 355.275590551181100000
          Top = 102.047244090000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 472.062992125984300000
          Top = 102.047244090000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 589.228346456692900000
          Top = 102.047244090000000000
          Width = 313.322834645669300000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 3.023622050000000000
          Top = 103.937007874015700000
          Width = 35.149606300000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 44.976377952755910000
          Top = 103.937007870000000000
          Width = 90.708661417322830000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #49457#47749)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 142.866141732283500000
          Top = 103.937007870000000000
          Width = 83.149606299212600000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54924#50896#48264#54840)
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 233.196850393700800000
          Top = 103.937007870000000000
          Width = 75.590551181102360000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #46321#47197#51068#51088)
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 316.346456692913400000
          Top = 103.937007870000000000
          Width = 35.149606299212600000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44396#48516)
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 357.165354330708700000
          Top = 103.937007870000000000
          Width = 112.629921259842500000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#54868#48264#54840)
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 476.220472440944900000
          Top = 103.937007870000000000
          Width = 109.606299212598400000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47784#48148#51068)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 590.740157480315000000
          Top = 103.937007870000000000
          Width = 306.141732283464600000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51452#49548)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 905.952755905511800000
          Top = 103.937007870000000000
          Width = 136.062992125984300000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44032#51077#51648#51216)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 45.354330710000000000
          Width = 1041.638220000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS611
        DataSetName = 'StringDS611'
        RowCount = 0
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 41.952755905511810000
          Top = 0.448670000000000000
          Width = 98.267716535433070000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 902.929133858267700000
          Top = 0.448670000000000000
          Width = 141.732283464566900000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 589.228346456692900000
          Top = 0.448670000000000000
          Width = 313.322834645669300000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 472.062992125984300000
          Top = 0.448670000000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 355.275590551181100000
          Top = 0.527612760000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 313.322834650000000000
          Top = 0.377952755905511800
          Width = 41.574803150000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 139.842519685039400000
          Top = 0.448670000000000000
          Width = 90.708661417322830000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952755905511800
          Top = 0.448670000000000000
          Width = 41.952755905511810000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.023622050000000000
          Top = 1.889763780000000000
          Width = 35.149606300000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[no]')
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 142.866141732283500000
          Top = 1.889763780000000000
          Width = 83.149606299212600000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[mem_no]')
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 316.346456692913400000
          Top = 1.889763780000000000
          Width = 35.149606299212600000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[div]')
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 357.165354330708700000
          Top = 1.889763780000000000
          Width = 112.629921259842500000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[phone]')
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 476.220472440944900000
          Top = 1.889763780000000000
          Width = 109.606299212598400000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[mobile]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 590.740157480000000000
          Top = 1.889763780000000000
          Width = 306.141732280000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[addr]')
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 905.952755910000000000
          Top = 1.889763780000000000
          Width = 136.062992130000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[branch]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 44.976377952755910000
          Top = 1.889763780000000000
          Width = 90.708661417322830000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[name]')
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 230.173228350000000000
          Top = 0.905380000000000000
          Width = 83.149606300000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 233.196850390000000000
          Top = 2.905380000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[reg_date]')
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
  object StringDS611: TfrxUserDataSet
    UserName = 'StringDS611'
    Left = 387
    Top = 237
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
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 117
    Top = 233
  end
end

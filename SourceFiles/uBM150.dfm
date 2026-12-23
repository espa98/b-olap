object BM150: TBM150
  Left = 0
  Top = 0
  Caption = #54924#50896#44288#47532' (BM150.T.1251)'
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
    Top = 83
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
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 930
    Height = 80
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label33: TLabel
      Left = 266
      Top = 5
      Width = 100
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #54924' '#50896' '#47749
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
    object Label34: TLabel
      Left = 266
      Top = 29
      Width = 100
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #54924#50896#48264#54840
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
      Left = 266
      Top = 54
      Width = 100
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51204#54868#48264#54840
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
      Left = 20
      Top = 9
      Width = 232
      Height = 62
      TabOrder = 0
      object rbKind9: TRadioButton
        Left = 12
        Top = 13
        Width = 80
        Height = 13
        Caption = #51204#52404#54924#50896
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnKeyDown = FormKeyDown
      end
      object rbKind2: TRadioButton
        Left = 118
        Top = 13
        Width = 80
        Height = 14
        Caption = #54540#47000#54000#45336
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnKeyDown = FormKeyDown
      end
      object rbKind1: TRadioButton
        Left = 12
        Top = 36
        Width = 80
        Height = 17
        Caption = #54532#46972#51076
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnKeyDown = FormKeyDown
      end
      object rbKind0: TRadioButton
        Left = 118
        Top = 36
        Width = 80
        Height = 17
        Caption = #51068#48152#54924#50896
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        OnKeyDown = FormKeyDown
      end
    end
    object edtFindName: TEdit
      Left = 369
      Top = 6
      Width = 125
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 3
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtFindNumber: TEdit
      Left = 369
      Top = 29
      Width = 125
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 4
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object GroupBox1: TGroupBox
      Left = 508
      Top = 4
      Width = 300
      Height = 35
      TabOrder = 1
      object Label35: TLabel
        Left = 182
        Top = 12
        Width = 10
        Height = 12
        Caption = '~'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object chkbxRegDate: TCheckBox
        Left = 6
        Top = 8
        Width = 68
        Height = 17
        Caption = #46321#47197#51068#51088
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        State = cbChecked
        TabOrder = 0
        OnClick = chkbxRegDateClick
      end
      object dtpFromDate: TDateTimePicker
        Left = 79
        Top = 8
        Width = 100
        Height = 20
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
        OnKeyDown = FormKeyDown
      end
      object dtpToDate: TDateTimePicker
        Left = 194
        Top = 8
        Width = 100
        Height = 20
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        ImeName = 'Microsoft IME 2010'
        TabOrder = 2
        OnKeyDown = FormKeyDown
      end
    end
    object GroupBox2: TGroupBox
      Left = 508
      Top = 41
      Width = 300
      Height = 35
      TabOrder = 2
      object chkbxRegBranch: TCheckBox
        Left = 6
        Top = 8
        Width = 71
        Height = 17
        Caption = #46321#47197#51648#51216
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        State = cbChecked
        TabOrder = 0
        OnClick = chkbxRegBranchClick
      end
      object combxRegBranch: TComboBox
        Left = 79
        Top = 7
        Width = 214
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 1
        Text = 'combxRegBranch'
        OnKeyDown = FormKeyDown
      end
    end
    object edtFindPhone: TEdit
      Left = 369
      Top = 54
      Width = 125
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 5
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object btnFind: TLMDButton
      Left = 814
      Top = 3
      Width = 75
      Height = 74
      Hint = ''
      Caption = #44160#49353#13#10'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnFindCancel: TLMDButton
      Left = 891
      Top = 3
      Width = 36
      Height = 74
      Hint = ''
      Caption = #52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnFindCancelClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 86
    Width = 471
    Height = 478
    Hint = ''
    Align = alLeft
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label2: TLabel
      Left = 3
      Top = 3
      Width = 465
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
    object Label54: TLabel
      Left = 3
      Top = 21
      Width = 465
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 4
      ExplicitWidth = 938
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 465
      Height = 451
      Cursor = crDefault
      Align = alClient
      ColCount = 40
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
      PopupMenu = PopupMenu1
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdMainGetAlignment
      OnGetFormat = grdMainGetFormat
      OnRowChanging = grdMainRowChanging
      OnClickSort = grdMainClickSort
      OnCanSort = grdMainCanSort
      OnButtonClick = grdMainButtonClick
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #49457#47749
        #54924#50896#48264#54840
        #51204#54868#48264#54840
        #51204#54868#48264#54840
        #49373#45380#50900#51068
        #54788#54889)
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
      FixedColWidth = 36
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
      SearchFooter.Visible = True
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
        60
        77
        87
        87
        73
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
        64
        64)
      RowHeights = (
        22
        22
        22)
    end
  end
  object DetailPanel: TLMDSimplePanel
    Left = 471
    Top = 86
    Width = 459
    Height = 478
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 2
    object Label4: TLabel
      Left = 3
      Top = 3
      Width = 453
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
    object Label6: TLabel
      Left = 18
      Top = 28
      Width = 76
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #44032#51077#51648#51216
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
      Left = 19
      Top = 72
      Width = 74
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #49457#47749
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
      Left = 19
      Top = 94
      Width = 74
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #50500#51060#46356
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
      Left = 242
      Top = 94
      Width = 74
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#48124#48264#54840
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
    object Label29: TLabel
      Left = 19
      Top = 160
      Width = 74
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #50864#54200#48264#54840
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
    object btnPostFind: TSpeedButton
      Left = 155
      Top = 160
      Width = 56
      Height = 20
      Caption = #50864#54200#48264#54840
      OnClick = btnPostFindClick
    end
    object Label28: TLabel
      Left = 18
      Top = 182
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#49548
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
      Left = 241
      Top = 72
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51201#47549#44552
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
      Left = 18
      Top = 226
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #49373#45380#50900#51068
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
      Left = 19
      Top = 116
      Width = 75
      Height = 18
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
    object Label30: TLabel
      Left = 241
      Top = 116
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #54648#46300#54256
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
      Left = 18
      Top = 263
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51649#51109'/'#54617#44368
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
      Left = 18
      Top = 285
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #48512#49436'/'#54617#44284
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
      Left = 18
      Top = 329
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51649#51109#51452#49548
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
    object Label36: TLabel
      Left = 18
      Top = 307
      Width = 75
      Height = 18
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
    object Label20: TLabel
      Left = 19
      Top = 138
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #47700#51068#51452#49548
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
    object Label41: TLabel
      Left = 17
      Top = 362
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #50864#54200#47932#48156#49569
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
    object Label24: TLabel
      Left = 16
      Top = 386
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #47700#51068#48156#49569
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
    object Label39: TLabel
      Left = 16
      Top = 412
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = 'SMS'#48156#49569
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
    object Label38: TLabel
      Left = 16
      Top = 437
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #52852#46300#48156#44553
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
      Left = 19
      Top = 50
      Width = 74
      Height = 18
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
    object Label10: TLabel
      Left = 203
      Top = 141
      Width = 13
      Height = 12
      Caption = '@'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 142
      Top = 228
      Width = 12
      Height = 12
      Caption = #45380
    end
    object Label15: TLabel
      Left = 195
      Top = 228
      Width = 12
      Height = 12
      Caption = #50900
    end
    object Label17: TLabel
      Left = 250
      Top = 228
      Width = 12
      Height = 12
      Caption = #51068
    end
    object Label18: TLabel
      Left = 271
      Top = 437
      Width = 75
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #46321#47197#51068#51088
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
    object Label19: TLabel
      Left = 271
      Top = 412
      Width = 76
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #46321#47197#49324#50896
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
      Visible = False
    end
    object edtBranchName: TEdit
      Left = 96
      Top = 28
      Width = 176
      Height = 18
      Alignment = taCenter
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemNumber: TEdit
      Left = 96
      Top = 50
      Width = 129
      Height = 18
      Alignment = taCenter
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 11
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
      OnExit = edtMemNumberExit
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemName: TEdit
      Left = 96
      Top = 72
      Width = 129
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemPost: TMaskEdit
      Left = 96
      Top = 160
      Width = 51
      Height = 20
      EditMask = '000-999;0;_'
      ImeName = 'Microsoft IME 2010'
      MaxLength = 7
      ReadOnly = True
      TabOrder = 9
      Text = ''
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemId: TEdit
      Left = 96
      Top = 94
      Width = 129
      Height = 18
      Alignment = taCenter
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 25
      OnKeyDown = FormKeyDown
    end
    object edtMemTel: TEdit
      Left = 96
      Top = 116
      Width = 129
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 5
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemEmailAddress: TEdit
      Left = 218
      Top = 138
      Width = 116
      Height = 18
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 8
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemPoint: TEdit
      Left = 319
      Top = 72
      Width = 128
      Height = 18
      Alignment = taCenter
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 3
      OnExit = edtMemPointExit
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemHp: TEdit
      Left = 319
      Top = 116
      Width = 128
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 6
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemAddress1: TEdit
      Left = 96
      Top = 182
      Width = 351
      Height = 18
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 10
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtOfficePart: TEdit
      Left = 96
      Top = 285
      Width = 280
      Height = 18
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 18
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtOfficePhone: TEdit
      Left = 96
      Top = 307
      Width = 280
      Height = 18
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 19
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtOfficeAddress: TEdit
      Left = 96
      Top = 329
      Width = 280
      Height = 18
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 20
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemEmailId: TEdit
      Left = 96
      Top = 138
      Width = 105
      Height = 18
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 7
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object cmbbxEmailKind: TComboBox
      Left = 336
      Top = 138
      Width = 111
      Height = 20
      DropDownCount = 15
      ImeName = 'Microsoft IME 2010'
      ItemIndex = 0
      TabOrder = 26
      Text = #51649#51217#51077#47141
      OnChange = cmbbxEmailKindChange
      OnKeyPress = cmbbxEmailKindKeyPress
      Items.Strings = (
        #51649#51217#51077#47141
        'naver.com'
        'daum.net'
        'nate.com'
        'hotmail.com'
        'gmail.com'
        'dreamwiz.com'
        'yahoo.co.kr'
        'paran.com'
        'empas.com'
        'freechal.com'
        'lycos.co.kr'
        'hanmir.com'
        '')
    end
    object edtMemAddress2: TEdit
      Left = 96
      Top = 203
      Width = 351
      Height = 18
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 11
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtOfficeName: TEdit
      Left = 96
      Top = 263
      Width = 280
      Height = 18
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 17
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object GroupBox3: TGroupBox
      Left = 278
      Top = 24
      Width = 173
      Height = 25
      Color = clInactiveCaption
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 27
      object rbMemKind0: TRadioButton
        Left = 5
        Top = 4
        Width = 40
        Height = 17
        Caption = #51068#48152
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object rbMemKind1: TRadioButton
        Left = 50
        Top = 4
        Width = 52
        Height = 17
        Caption = #54532#46972#51076
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object rbMemKind2: TRadioButton
        Left = 105
        Top = 4
        Width = 63
        Height = 17
        Caption = #54540#47000#54000#45336
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
    end
    object GroupBox6: TGroupBox
      Left = 96
      Top = 360
      Width = 170
      Height = 23
      Color = clInactiveCaption
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 21
      object rbDmFlagHome: TRadioButton
        Left = 13
        Top = 3
        Width = 68
        Height = 17
        Caption = #51088#53469
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnKeyPress = edtFindNameKeyPress
      end
      object rbDmFlagOffice: TRadioButton
        Left = 83
        Top = 4
        Width = 65
        Height = 17
        Caption = #51649#51109'/'#54617#44368
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnKeyPress = edtFindNameKeyPress
      end
    end
    object GroupBox5: TGroupBox
      Left = 96
      Top = 436
      Width = 170
      Height = 23
      Color = clInactiveCaption
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 24
      object rbCardFlagYes: TRadioButton
        Left = 13
        Top = 4
        Width = 68
        Height = 17
        Caption = #48156#44553
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnKeyPress = edtFindNameKeyPress
      end
      object rbCardFlagNo: TRadioButton
        Left = 83
        Top = 4
        Width = 65
        Height = 17
        Caption = #48120#48156#44553
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnKeyPress = edtFindNameKeyPress
      end
    end
    object GroupBox7: TGroupBox
      Left = 96
      Top = 384
      Width = 170
      Height = 23
      Color = clInactiveCaption
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 22
      object rbMailSendYes: TRadioButton
        Left = 13
        Top = 4
        Width = 68
        Height = 17
        Caption = #48156#49569#44032#45733
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnKeyPress = edtFindNameKeyPress
      end
      object rbMailSendNo: TRadioButton
        Left = 83
        Top = 4
        Width = 65
        Height = 17
        Caption = #48156#49569#48520#44032
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnKeyPress = edtFindNameKeyPress
      end
    end
    object GroupBox4: TGroupBox
      Left = 96
      Top = 411
      Width = 170
      Height = 23
      Color = clInactiveCaption
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 23
      object rbSmsSendYes: TRadioButton
        Left = 13
        Top = 4
        Width = 68
        Height = 17
        Caption = #48156#49569#44032#45733
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnKeyPress = edtFindNameKeyPress
      end
      object rbSmsSendNo: TRadioButton
        Left = 83
        Top = 4
        Width = 65
        Height = 17
        Caption = #48156#49569#48520#44032
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnKeyPress = edtFindNameKeyPress
      end
    end
    object edtMemBirth: TEdit
      Left = 323
      Top = 387
      Width = 125
      Height = 18
      Alignment = taCenter
      Color = cl3DLight
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 28
      Visible = False
      OnKeyDown = FormKeyDown
    end
    object GroupBox8: TGroupBox
      Left = 268
      Top = 223
      Width = 87
      Height = 23
      Color = clBtnFace
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 15
      object rbMemSolar0: TRadioButton
        Left = 13
        Top = 3
        Width = 34
        Height = 17
        Caption = #50577
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnKeyPress = edtFindNameKeyPress
      end
      object rbMemSolar1: TRadioButton
        Left = 47
        Top = 4
        Width = 33
        Height = 17
        Caption = #51020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnKeyPress = edtFindNameKeyPress
      end
    end
    object edtMemRegDate: TEdit
      Left = 349
      Top = 437
      Width = 98
      Height = 18
      Alignment = taCenter
      Color = cl3DLight
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 29
      OnKeyDown = FormKeyDown
    end
    object edtEmpNo: TEdit
      Left = 350
      Top = 411
      Width = 97
      Height = 18
      Alignment = taCenter
      Color = cl3DLight
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 30
      Visible = False
      OnKeyDown = FormKeyDown
    end
    object edtMemIdNo: TEdit
      Left = 319
      Top = 94
      Width = 128
      Height = 18
      Alignment = taCenter
      Color = clWhite
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 4
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemBirthYear: TEdit
      Left = 96
      Top = 226
      Width = 43
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 12
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemBirthMonth: TEdit
      Left = 157
      Top = 226
      Width = 35
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 13
      OnExit = edtMemBirthMonthExit
      OnKeyPress = edtFindNameKeyPress
    end
    object edtMemBirthDay: TEdit
      Left = 211
      Top = 226
      Width = 35
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 14
      OnExit = edtMemBirthDayExit
      OnKeyPress = edtFindNameKeyPress
    end
    object GroupBox9: TGroupBox
      Left = 357
      Top = 223
      Width = 87
      Height = 23
      Color = clBtnFace
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 16
      object rbMemGender0: TRadioButton
        Left = 13
        Top = 3
        Width = 34
        Height = 17
        Caption = #45224
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnKeyPress = edtFindNameKeyPress
      end
      object rbMemGender1: TRadioButton
        Left = 47
        Top = 4
        Width = 33
        Height = 17
        Caption = #50668
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnKeyPress = edtFindNameKeyPress
      end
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
  object Panel4: TPanel
    Left = 0
    Top = 567
    Width = 930
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 4
    object btnRegist: TLMDButton
      Left = 556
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
      Left = 649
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
      Left = 742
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
      Left = 835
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
    object btnPointAppend: TLMDButton
      Left = 5
      Top = 2
      Width = 116
      Height = 25
      Hint = ''
      Caption = #51201#47549#44552#52628#44032
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnPointAppendClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSaleChange: TLMDButton
      Left = 243
      Top = 2
      Width = 116
      Height = 25
      Hint = ''
      Caption = #54032#47588#45236#50669#48320#44221
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      Visible = False
      OnClick = btnSaleChangeClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnNewCard: TLMDButton
      Left = 124
      Top = 2
      Width = 116
      Height = 25
      Hint = ''
      Caption = #52852#46300#51116#48156#44553
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      Visible = False
      OnClick = btnNewCardClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnRegistTemp: TLMDButton
      Left = 362
      Top = 2
      Width = 109
      Height = 25
      Hint = ''
      Caption = #51076#49884#46321#47197
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      Visible = False
      OnClick = btnRegistTempClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object NewCardPublishPanel: TLMDSimplePanel
    Left = -301
    Top = 269
    Width = 417
    Height = 164
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 7
    Visible = False
    object Label53: TLabel
      Left = 5
      Top = 25
      Width = 407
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
    object Label77: TLabel
      Left = 5
      Top = 5
      Width = 407
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #54924#50896#52852#46300' '#51116#48156#44553' '#46321#47197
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
    object Label55: TLabel
      Left = 5
      Top = 28
      Width = 407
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
    object Label56: TLabel
      Left = 8
      Top = 62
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
    object Label57: TLabel
      Left = 8
      Top = 89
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
    object Label58: TLabel
      Left = 218
      Top = 62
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
    object Label59: TLabel
      Left = 218
      Top = 89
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
    object Label60: TLabel
      Left = 10
      Top = 44
      Width = 183
      Height = 12
      Caption = #48320#44221' '#51204' '#54924#50896#51221#48372' -----------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label61: TLabel
      Left = 218
      Top = 44
      Width = 183
      Height = 12
      Caption = #48320#44221' '#54980' '#54924#50896#51221#48372' -----------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtNewCardBeforeMemNumber: TEdit
      Left = 77
      Top = 62
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtNewCardBeforeMemName: TEdit
      Left = 77
      Top = 89
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
    end
    object Panel2: TPanel
      Left = 5
      Top = 134
      Width = 407
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 5
      object btnNewCardRegister: TButton
        Left = 283
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnNewCardRegisterClick
      end
      object btnNewCardCancel: TButton
        Left = 344
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnNewCardCancelClick
      end
    end
    object edtNewCardAfterMemNumber: TEdit
      Left = 287
      Top = 62
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 4
      OnExit = edtNewCardAfterMemNumberExit
      OnKeyPress = edtFindNameKeyPress
    end
    object edtNewCardAfterMemName: TEdit
      Left = 287
      Top = 89
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 2
      OnKeyPress = edtFindNameKeyPress
    end
    object ListBox1: TListBox
      Left = 218
      Top = 113
      Width = 29
      Height = 10
      ImeName = 'Microsoft IME 2010'
      ItemHeight = 12
      TabOrder = 3
      Visible = False
      OnKeyPress = lstbxFindMemNumberKeyPress
    end
  end
  object PointAppendPanel: TLMDSimplePanel
    Left = 145
    Top = 184
    Width = 277
    Height = 183
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 5
    Visible = False
    object Label22: TLabel
      Left = 5
      Top = 25
      Width = 267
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
    object lblManage11Label: TLabel
      Left = 5
      Top = 5
      Width = 267
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #51201#47549#44553' '#52628#44032#46321#47197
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
    end
    object Label25: TLabel
      Left = 5
      Top = 28
      Width = 267
      Height = 3
      Align = alTop
      AutoSize = False
      Color = 6570793
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 42
    end
    object Label31: TLabel
      Left = 24
      Top = 38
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
    object Label32: TLabel
      Left = 24
      Top = 61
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
    object Label37: TLabel
      Left = 24
      Top = 89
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
    object Label40: TLabel
      Left = 24
      Top = 123
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #52628#44032#51201#47549#44552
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
    object Label42: TLabel
      Left = 151
      Top = 111
      Width = 95
      Height = 11
      Caption = #50696')  202003010010'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      Transparent = False
    end
    object edtAppendMemNumber: TEdit
      Left = 93
      Top = 38
      Width = 160
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtAppendMemName: TEdit
      Left = 93
      Top = 61
      Width = 160
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
    end
    object Panel3: TPanel
      Left = 5
      Top = 153
      Width = 267
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 4
      object btnRegistAppend: TButton
        Left = 144
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnRegistAppendClick
      end
      object btnCancelAppend: TButton
        Left = 205
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnCancelAppendClick
      end
    end
    object edtAppendReceipNumber: TEdit
      Left = 93
      Top = 89
      Width = 160
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 2
      OnKeyPress = edtFindNameKeyPress
    end
    object edtAppendPointMoney: TEdit
      Left = 93
      Top = 123
      Width = 160
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 3
      OnExit = edtAppendPointMoneyExit
      OnKeyPress = edtFindNameKeyPress
    end
  end
  object SaleChangePanel: TLMDSimplePanel
    Left = -301
    Top = 387
    Width = 417
    Height = 164
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 6
    Visible = False
    object Label43: TLabel
      Left = 5
      Top = 25
      Width = 407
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
    object Label44: TLabel
      Left = 5
      Top = 5
      Width = 407
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #54032#47588#45236#50669' '#48320#44221#46321#47197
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
      Width = 407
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
      Left = 8
      Top = 62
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
    object Label47: TLabel
      Left = 8
      Top = 89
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
    object Label48: TLabel
      Left = 218
      Top = 62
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
    object Label49: TLabel
      Left = 218
      Top = 89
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
    object Label50: TLabel
      Left = 10
      Top = 44
      Width = 183
      Height = 12
      Caption = #48320#44221' '#54980' '#54924#50896#51221#48372' -----------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label51: TLabel
      Left = 218
      Top = 44
      Width = 183
      Height = 12
      Caption = #48320#44221' '#51204' '#54924#50896#51221#48372' -----------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtChangeAfterMemNumber: TEdit
      Left = 77
      Top = 62
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 2
      NumbersOnly = True
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtChangeAfterMemName: TEdit
      Left = 77
      Top = 89
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Color = clInfoBk
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
    end
    object Panel1: TPanel
      Left = 5
      Top = 134
      Width = 407
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 5
      object btnChangeRegist: TButton
        Left = 283
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnChangeRegistClick
      end
      object btnChangeCancel: TButton
        Left = 344
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnChangeCancelClick
      end
    end
    object edtChangeBeforeMemNumber: TEdit
      Left = 287
      Top = 62
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 4
      OnChange = edtChangeBeforeMemNumberChange
      OnKeyDown = edtChangeBeforeMemNumberKeyDown
      OnKeyPress = edtFindNameKeyPress
    end
    object edtChangeBeforeMemName: TEdit
      Left = 287
      Top = 89
      Width = 120
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 2
      OnKeyPress = edtFindNameKeyPress
    end
    object lstbxFindMemNumber: TListBox
      Left = 218
      Top = 113
      Width = 29
      Height = 10
      ImeName = 'Microsoft IME 2010'
      ItemHeight = 12
      TabOrder = 3
      Visible = False
      OnKeyPress = lstbxFindMemNumberKeyPress
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 39
    Top = 163
    object mnuMemPoint: TMenuItem
      Caption = #51201#47549#44553#52628#44032
      OnClick = mnuMemPointClick
    end
    object mnuMemSale: TMenuItem
      Caption = #54032#47588#45236#50669#48320#44221
      OnClick = mnuMemSaleClick
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object mnuMemCardChange: TMenuItem
      Caption = #52852#46300' '#51116#48156#44553
      OnClick = mnuMemCardChangeClick
    end
  end
end

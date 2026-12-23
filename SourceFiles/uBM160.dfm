object BM160: TBM160
  Left = 0
  Top = 0
  Caption = #51452#47928#46321#47197' (BM160.T.1261)'
  ClientHeight = 766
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
    Top = 714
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
    Top = 83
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
    Height = 80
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
      Caption = #8857#51452#47928#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 213
      Top = 7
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
    object Label34: TLabel
      Left = 213
      Top = 31
      Width = 100
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#52376#47749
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
      Left = 213
      Top = 55
      Width = 100
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #46020' '#49436' '#47749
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
      Left = 135
      Top = 5
      Width = 67
      Height = 69
      TabOrder = 2
      object rbKind1: TRadioButton
        Left = 12
        Top = 7
        Width = 50
        Height = 13
        Caption = #51204#52404
        TabOrder = 0
        OnClick = rbKind1Click
      end
      object rbKind2: TRadioButton
        Left = 12
        Top = 26
        Width = 50
        Height = 14
        Caption = #46020#49436
        Checked = True
        TabOrder = 1
        TabStop = True
        OnClick = rbKind2Click
      end
      object rbKind3: TRadioButton
        Left = 12
        Top = 44
        Width = 50
        Height = 17
        Caption = #47928#44396
        TabOrder = 2
        OnClick = rbKind3Click
      end
    end
    object edtFindPubName: TEdit
      Left = 317
      Top = 7
      Width = 260
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 5
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object edtFindBizName: TEdit
      Left = 317
      Top = 31
      Width = 260
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 6
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object GroupBox1: TGroupBox
      Left = 586
      Top = 4
      Width = 435
      Height = 35
      TabOrder = 3
      object Label35: TLabel
        Left = 215
        Top = 12
        Width = 28
        Height = 12
        Caption = #49884'~ '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label62: TLabel
        Left = 380
        Top = 12
        Width = 13
        Height = 12
        Caption = #49884
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object chkbxSaleDate: TCheckBox
        Left = 6
        Top = 8
        Width = 68
        Height = 17
        Caption = #54032#47588#44592#44036
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbxSaleDateClick
      end
      object dtpFromDate: TDateTimePicker
        Left = 79
        Top = 8
        Width = 97
        Height = 20
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
      end
      object dtpToDate: TDateTimePicker
        Left = 243
        Top = 8
        Width = 97
        Height = 20
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        ImeName = 'Microsoft IME 2010'
        TabOrder = 2
      end
      object cmbbxFromTime: TComboBox
        Left = 178
        Top = 8
        Width = 35
        Height = 20
        ImeName = 'Microsoft IME 2010'
        ItemIndex = 8
        TabOrder = 3
        Text = '09'
        Items.Strings = (
          '01'
          '02'
          '03'
          '04'
          '05'
          '06'
          '07'
          '08'
          '09'
          '10'
          '11'
          '12'
          '13'
          '14'
          '15'
          '16'
          '17'
          '18'
          '19'
          '20'
          '21'
          '22'
          '23'
          '24')
      end
      object cmbbxToTime: TComboBox
        Left = 343
        Top = 8
        Width = 35
        Height = 20
        ImeName = 'Microsoft IME 2010'
        ItemIndex = 19
        TabOrder = 4
        Text = '20'
        Items.Strings = (
          '01'
          '02'
          '03'
          '04'
          '05'
          '06'
          '07'
          '08'
          '09'
          '10'
          '11'
          '12'
          '13'
          '14'
          '15'
          '16'
          '17'
          '18'
          '19'
          '20'
          '21'
          '22'
          '23'
          '24')
      end
    end
    object GroupBox2: TGroupBox
      Left = 586
      Top = 41
      Width = 435
      Height = 35
      TabOrder = 4
      object Label63: TLabel
        Left = 216
        Top = 12
        Width = 7
        Height = 12
        Caption = '-'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object chkbxOnCate: TCheckBox
        Left = 6
        Top = 9
        Width = 71
        Height = 17
        Caption = #45236#50857#48516#47448
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbxOnCateClick
      end
      object combxOncate1: TComboBox
        Left = 79
        Top = 7
        Width = 132
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 1
        Text = 'combxOncate1'
        OnChange = combxOncate1Change
      end
      object combxOncate2: TComboBox
        Left = 225
        Top = 7
        Width = 196
        Height = 20
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 2
        Text = 'combxOncate2'
      end
    end
    object edtFindGoodsName: TEdit
      Left = 316
      Top = 55
      Width = 260
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 7
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object btnFind: TLMDButton
      Left = 1029
      Top = 4
      Width = 75
      Height = 72
      Hint = ''
      Caption = #44160#49353#13#10'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnFindClick
      OnKeyDown = FormKeyDown
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnOrderAppend: TLMDButton
      Left = 11
      Top = 35
      Width = 34
      Height = 25
      Hint = ''
      Caption = 'add'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Visible = False
      OnClick = btnOrderAppendClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnOrderRemove: TLMDButton
      Left = 51
      Top = 35
      Width = 51
      Height = 25
      Hint = ''
      Caption = 'remove'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = btnOrderRemoveClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 86
    Width = 1112
    Height = 628
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object Label2: TLabel
      Left = 3
      Top = 296
      Width = 1106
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
      ExplicitLeft = 11
      ExplicitTop = 341
      ExplicitWidth = 924
    end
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
    object Label4: TLabel
      Left = 3
      Top = 314
      Width = 1106
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 337
      ExplicitWidth = 924
    end
    object Label6: TLabel
      Left = 3
      Top = 293
      Width = 1106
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
    object grdOrder: TAdvStringGrid
      Left = 3
      Top = 317
      Width = 1106
      Height = 308
      Cursor = crDefault
      Align = alClient
      ColCount = 30
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
      FixedRows = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goColSizing]
      ParentCtl3D = False
      ParentFont = False
      PopupMenu = PopupMenu1
      ScrollBars = ssBoth
      TabOrder = 0
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdOrderGetCellColor
      OnGetAlignment = grdOrderGetAlignment
      OnClickSort = grdOrderClickSort
      OnCanEditCell = grdOrderCanEditCell
      OnCellValidate = grdOrderCellValidate
      OnGetEditorType = grdOrderGetEditorType
      OnButtonClick = grdOrderButtonClick
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #52636#54032#49324#47749
        #46020#49436#47749
        #51200#51088#47749
        #51221#44032
        #51116#44256
        #54032#47588
        #48120#51077#44256
        ''
        ''
        ''
        #51452#47928#48169#48277
        #47588#51077#52376#47749
        #52712#49548)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 13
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
        139
        279
        130
        47
        40
        33
        44
        35
        31
        35
        64
        129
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
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 24
      Width = 1106
      Height = 269
      Cursor = crDefault
      Align = alTop
      ColCount = 21
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
      FixedRows = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goColSizing]
      ParentCtl3D = False
      ParentFont = False
      PopupMenu = PopupMenu1
      ScrollBars = ssBoth
      TabOrder = 1
      OnKeyPress = grdMainKeyPress
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      OnDblClickCell = grdMainDblClickCell
      OnCanEditCell = grdMainCanEditCell
      OnButtonClick = grdMainButtonClick
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #52636#54032#49324#47749
        #46020#49436#47749
        #51200#51088#47749
        #51221#44032
        #51116#44256#49688#47049
        ''
        #54032#47588
        #51452#47928
        #44592#51452#47928#45236#50669
        ''
        ''
        #49345#49464)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 12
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
        135
        337
        111
        69
        44
        55
        48
        45
        77
        36
        42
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
    object LMDCheckListComboBox1: TLMDCheckListComboBox
      Left = 592
      Top = 2
      Width = 417
      Height = 21
      Hint = ''
      Bevel.Mode = bmWindows
      Caret.BlinkRate = 530
      TabOrder = 2
      Visible = False
      DraggingAllowed = False
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 747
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
    Top = 717
    Width = 1112
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnRegist: TLMDButton
      Left = 919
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
    object btnOrdeBiz: TLMDButton
      Left = 301
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #47588#51077#52376#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnOrdeBizClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnOrderSend: TLMDButton
      Left = 4
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #51452#47928#48169#48277#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnOrderSendClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnClose: TLMDButton
      Left = 1015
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
    object btnOrderAppend1: TLMDButton
      Left = 201
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #52628#44032#51452#47928
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnOrderAppend1Click
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnOrderCustom: TLMDButton
      Left = 102
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #44256#44061#51452#47928
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnOrderCustomClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object OrderSendChangePanel: TLMDSimplePanel
    Left = 929
    Top = 164
    Width = 277
    Height = 212
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 4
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
      Caption = #51452#47928#48169#48277' '#48320#44221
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
    object Label37: TLabel
      Left = 24
      Top = 88
      Width = 229
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#47928#48169#48277' '#49440#53469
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
    object Panel3: TPanel
      Left = 5
      Top = 182
      Width = 267
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 0
      object btnOrderSendChange: TButton
        Left = 144
        Top = 2
        Width = 55
        Height = 21
        Caption = #48320#44221
        TabOrder = 0
        OnClick = btnOrderSendChangeClick
      end
      object btnOrderSendChangeCancel: TButton
        Left = 205
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnOrderSendChangeCancelClick
      end
    end
    object GroupBox3: TGroupBox
      Left = 24
      Top = 35
      Width = 230
      Height = 47
      TabOrder = 1
      object rbSelectAll: TRadioButton
        Left = 20
        Top = 5
        Width = 200
        Height = 17
        Caption = #47784#46304' '#51452#47928#51088#47308' '#48320#44221
        TabOrder = 0
      end
      object rbSelectCurrent: TRadioButton
        Left = 20
        Top = 24
        Width = 200
        Height = 17
        Caption = #54788#51116' '#51452#47928#51088#47308#47564' '#48320#44221
        Checked = True
        TabOrder = 1
        TabStop = True
      end
    end
    object GroupBox4: TGroupBox
      Left = 24
      Top = 110
      Width = 230
      Height = 64
      Color = clInfoBk
      Ctl3D = True
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      TabOrder = 2
      object rbSelectFaxServer: TRadioButton
        Left = 16
        Top = 11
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
      end
      object rbSelectEMail: TRadioButton
        Left = 133
        Top = 11
        Width = 90
        Height = 17
        Caption = 'E-Mail'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object rbSelectFax: TRadioButton
        Left = 16
        Top = 36
        Width = 90
        Height = 17
        Caption = 'Fax'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object rbSelectTel: TRadioButton
        Left = 133
        Top = 36
        Width = 90
        Height = 17
        Caption = 'Tel'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
    end
  end
  object OrderBranchPanel: TLMDSimplePanel
    Left = 87
    Top = 183
    Width = 417
    Height = 271
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 7
    Visible = False
    object Label65: TLabel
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
    object Label66: TLabel
      Left = 5
      Top = 5
      Width = 407
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #45236#48512#50629#47924' ('#46020#49436#52636#44256#51032#47280')'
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
      ExplicitLeft = -9
      ExplicitTop = -1
    end
    object Label67: TLabel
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
    object Label68: TLabel
      Left = 8
      Top = 100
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
      Left = 8
      Top = 124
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
      Left = 8
      Top = 204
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
      Left = 277
      Top = 204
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
      Left = 8
      Top = 148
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
    object Label75: TLabel
      Left = 8
      Top = 173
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
    object edtOrderBranchPubName: TEdit
      Left = 78
      Top = 100
      Width = 328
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
      TabOrder = 1
    end
    object edtOrderBranchGoodsName: TEdit
      Left = 78
      Top = 124
      Width = 328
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
      TabOrder = 2
    end
    object Panel4: TPanel
      Left = 5
      Top = 241
      Width = 407
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 9
      object btnOrderBranchAppend: TButton
        Left = 283
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnOrderBranchAppendClick
      end
      object btnOrderBranchAppendCancel: TButton
        Left = 344
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnOrderBranchAppendCancelClick
      end
    end
    object edtOrderBranchQuty: TEdit
      Left = 346
      Top = 204
      Width = 59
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
      OnExit = edtOrderBranchQutyExit
      OnKeyPress = edtFindPubNameKeyPress
    end
    object edtOrderBranchWriter: TEdit
      Left = 78
      Top = 148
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
      TabOrder = 3
    end
    object edtOrderBranchPrice: TEdit
      Left = 78
      Top = 173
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
      TabOrder = 4
    end
    object edtOrderBranchBranchcode: TEdit
      Left = 206
      Top = 181
      Width = 31
      Height = 20
      Alignment = taCenter
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 6
      Visible = False
    end
    object edtOrderBranchGoodsCode: TEdit
      Left = 181
      Top = 124
      Width = 197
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
      TabOrder = 5
      OnChange = edtOrderAppendBizNameChange
      OnKeyDown = edtOrderAppendBizNameKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object grdOrderBranchStock: TAdvStringGrid
      Left = 9
      Top = 33
      Width = 400
      Height = 58
      Cursor = crDefault
      ColCount = 6
      Ctl3D = False
      DefaultRowHeight = 30
      DrawingStyle = gdsClassic
      FixedCols = 0
      RowCount = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdOrderBranchStockGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #51333#47196#51216
        #50872#49328#51216
        #52397#46972#51216
        #50857#51064#51216
        #49888#52380#51216
        #54633#44228)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 5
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
      FixedColWidth = 71
      FixedRowHeight = 25
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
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
      ShowDesignHelper = False
      SortSettings.DefaultFormat = ssAutomatic
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        71
        68
        66
        67
        61
        65)
      RowHeights = (
        25
        30)
    end
    object cmbbxOrderBranch: TComboBox
      Left = 78
      Top = 204
      Width = 180
      Height = 20
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 7
      OnExit = cmbbxOrderBranchExit
      OnKeyPress = edtFindPubNameKeyPress
    end
  end
  object OrderBizChangePanel: TLMDSimplePanel
    Left = 577
    Top = 209
    Width = 287
    Height = 213
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 6
    Visible = False
    object Label53: TLabel
      Left = 5
      Top = 25
      Width = 277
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
      Width = 277
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#52376' '#48320#44221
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
      ExplicitLeft = 164
      ExplicitTop = -1
    end
    object Label55: TLabel
      Left = 5
      Top = 28
      Width = 277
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
    object Label58: TLabel
      Left = 28
      Top = 116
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
    object Label59: TLabel
      Left = 28
      Top = 143
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#52376#53076#46300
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
      Left = 28
      Top = 92
      Width = 229
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#52376' '#49440#53469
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
      Top = 183
      Width = 277
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 3
      object btnOrderBizChange: TButton
        Left = 153
        Top = 2
        Width = 55
        Height = 21
        Caption = #48320#44221
        TabOrder = 0
        OnClick = btnOrderBizChangeClick
      end
      object btnOrderBizChangeCancel: TButton
        Left = 214
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnOrderBizChangeCancelClick
      end
    end
    object edtOrderBizNameChange: TEdit
      Left = 97
      Top = 116
      Width = 161
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 2
      OnEnter = edtOrderBizNameChangeEnter
      OnExit = edtOrderBizNameChangeExit
      OnKeyPress = edtOrderBizNameChangeKeyPress
    end
    object edtOrderBizCodeChange: TEdit
      Left = 97
      Top = 143
      Width = 161
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSAlpha
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
      OnKeyPress = edtFindPubNameKeyPress
    end
    object GroupBox5: TGroupBox
      Left = 28
      Top = 39
      Width = 230
      Height = 47
      TabOrder = 1
      object rbSelectAllBiz: TRadioButton
        Left = 20
        Top = 6
        Width = 200
        Height = 17
        Caption = #47784#46304' '#51452#47928#51088#47308' '#47588#51077#52376' '#48320#44221
        TabOrder = 0
      end
      object rbSelectCurrentBiz: TRadioButton
        Left = 20
        Top = 24
        Width = 200
        Height = 17
        Caption = #49440#53469#54620' '#51088#47308#47564' '#47588#51077#52376' '#48320#44221
        Checked = True
        TabOrder = 1
        TabStop = True
      end
    end
  end
  object OrderAppendPanel: TLMDSimplePanel
    Left = -201
    Top = 460
    Width = 417
    Height = 213
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 5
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
      Caption = #51452#47928' '#52628#44032' '#46321#47197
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
      ExplicitLeft = -87
      ExplicitTop = 9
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
      Left = 10
      Top = 53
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
      Left = 10
      Top = 77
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
    object Label48: TLabel
      Left = 208
      Top = 118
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
      Left = 208
      Top = 145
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
    object Label50: TLabel
      Left = 10
      Top = 35
      Width = 165
      Height = 12
      Caption = #49440#53469' '#51452#47928#51221#48372' -----------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label51: TLabel
      Left = 208
      Top = 102
      Width = 165
      Height = 12
      Caption = #52628#44032' '#51452#47928#51221#48372' -----------'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 10
      Top = 101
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
      Left = 10
      Top = 126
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
    object edtAppendPubName: TEdit
      Left = 80
      Top = 53
      Width = 328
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
    object edtAppendGoodsName: TEdit
      Left = 80
      Top = 77
      Width = 328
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
      Top = 183
      Width = 407
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 10
      object btnOrderAppendAdd: TButton
        Left = 283
        Top = 2
        Width = 55
        Height = 21
        Caption = #46321#47197
        TabOrder = 0
        OnClick = btnOrderAppendAddClick
      end
      object btnOrderAppendAddCancel: TButton
        Left = 344
        Top = 2
        Width = 55
        Height = 21
        Caption = #52712#49548
        TabOrder = 1
        OnClick = btnOrderAppendAddCancelClick
      end
    end
    object edtOrderAppendBizName: TEdit
      Left = 278
      Top = 118
      Width = 130
      Height = 20
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 8
      OnChange = edtOrderAppendBizNameChange
      OnEnter = edtOrderAppendBizNameEnter
      OnExit = edtOrderAppendBizNameExit
      OnKeyDown = edtOrderAppendBizNameKeyDown
      OnKeyPress = edtOrderAppendBizNameKeyPress
    end
    object edtOrderAppendQuty: TEdit
      Left = 278
      Top = 145
      Width = 130
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 9
      OnExit = edtOrderAppendQutyExit
      OnKeyPress = edtFindPubNameKeyPress
    end
    object lstbxOrderAppendBiz: TListBox
      Left = 297
      Top = 120
      Width = 29
      Height = 10
      ImeName = 'Microsoft IME 2010'
      ItemHeight = 12
      TabOrder = 7
      Visible = False
      OnDblClick = lstbxOrderAppendBizDblClick
      OnKeyPress = lstbxOrderAppendBizKeyPress
    end
    object edtAppendWriter: TEdit
      Left = 80
      Top = 101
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
      TabOrder = 2
    end
    object edtAppendPrice: TEdit
      Left = 80
      Top = 126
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
      TabOrder = 3
    end
    object edtOrderAppendBizCode: TEdit
      Left = 84
      Top = 159
      Width = 31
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
      TabOrder = 6
      Visible = False
      OnChange = edtOrderAppendBizNameChange
      OnKeyDown = edtOrderAppendBizNameKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object edtAppendPubCode: TEdit
      Left = 10
      Top = 159
      Width = 31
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
      TabOrder = 4
      Visible = False
      OnChange = edtOrderAppendBizNameChange
      OnKeyDown = edtOrderAppendBizNameKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
    object edtAppendGoodsCode: TEdit
      Left = 47
      Top = 159
      Width = 31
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
      TabOrder = 5
      Visible = False
      OnChange = edtOrderAppendBizNameChange
      OnKeyDown = edtOrderAppendBizNameKeyDown
      OnKeyPress = edtFindPubNameKeyPress
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 295
    Top = 463
    object mnuOrderBranchAppend: TMenuItem
      Caption = #46020#49436' '#52636#44256' '#51032#47280
      OnClick = mnuOrderBranchAppendClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object N2: TMenuItem
      Caption = #51452#47928#47785#47197' - '#50641#49472#51200#51109
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #44160#49353#47785#47197' - '#50641#49472#51200#51109
      OnClick = N3Click
    end
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = #50641#49472' '#54028#51068'|*.xls|'#47784#46304' '#54028#51068'|*.*'
    Left = 491
    Top = 465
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
    Left = 401
    Top = 469
  end
end

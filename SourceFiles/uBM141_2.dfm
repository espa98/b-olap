object BM141_2: TBM141_2
  Left = 0
  Top = 0
  Caption = #50948#52824#48516#47448' '#51221#48372#44288#47532' (BM141_2)'
  ClientHeight = 730
  ClientWidth = 1220
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clBlack
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1220
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 24
    ExplicitWidth = 918
  end
  object Label1: TLabel
    Left = 0
    Top = 64
    Width = 1220
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object Label8: TLabel
    Left = 0
    Top = 678
    Width = 1220
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = -3
    ExplicitTop = 490
    ExplicitWidth = 954
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1220
    Height = 61
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 14
      Top = 14
      Width = 179
      Height = 20
      Alignment = taCenter
      Caption = #8857#50948#52824#48516#47448' '#51221#48372#44288#47532
      Color = clWhite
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
    object Label6: TLabel
      Left = 297
      Top = 7
      Width = 85
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #46020#49436#47749
      Color = clMoneyGreen
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label3: TLabel
      Left = 297
      Top = 33
      Width = 85
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #52636#54032#49324#47749
      Color = clMoneyGreen
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label4: TLabel
      Left = 629
      Top = 13
      Width = 39
      Height = 12
      Caption = #51473#44036#50612
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = Label4Click
    end
    object Label7: TLabel
      Left = 629
      Top = 39
      Width = 39
      Height = 12
      Caption = #51473#44036#50612
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = Label7Click
    end
    object edtGoodsName: TEdit
      Left = 388
      Top = 7
      Width = 219
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
    end
    object edtPubName: TEdit
      Left = 388
      Top = 33
      Width = 219
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
    end
    object btnFind: TButton
      Left = 1077
      Top = 4
      Width = 89
      Height = 53
      Caption = #44160#49353
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnFindClick
    end
    object btnClear: TButton
      Left = 1167
      Top = 4
      Width = 45
      Height = 53
      Caption = #52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnClearClick
    end
    object chkbxGoods: TCheckBox
      Left = 615
      Top = 9
      Width = 15
      Height = 17
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object chkbxPub: TCheckBox
      Left = 615
      Top = 35
      Width = 15
      Height = 17
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object Panel2: TPanel
      Left = 677
      Top = 3
      Width = 394
      Height = 26
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 8
      object chkbxOncate: TCheckBox
        Left = 11
        Top = 4
        Width = 65
        Height = 17
        Caption = #45236#50857#48516#47448
        TabOrder = 0
        OnClick = chkbxOncateClick
      end
      object cmbbxOncate1: TComboBox
        Left = 85
        Top = 1
        Width = 145
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
        OnChange = cmbbxOncate1Change
      end
      object cmbbxOncate2: TComboBox
        Left = 236
        Top = 1
        Width = 145
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 2
      end
    end
    object Panel3: TPanel
      Left = 677
      Top = 31
      Width = 394
      Height = 27
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 9
      object chkbxDate: TCheckBox
        Left = 11
        Top = 3
        Width = 65
        Height = 17
        Caption = #49888#44036#51068#51088
        TabOrder = 0
        OnClick = chkbxDateClick
      end
      object dtpDateStart: TDateTimePicker
        Left = 91
        Top = 1
        Width = 120
        Height = 20
        Date = 41040.000000000000000000
        Time = 0.573647164346766700
        Color = 8224125
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
      end
      object dtpDateEnd: TDateTimePicker
        Left = 242
        Top = 1
        Width = 120
        Height = 20
        Date = 41040.000000000000000000
        Time = 0.573647164346766700
        Color = 8224125
        ImeName = 'Microsoft IME 2010'
        TabOrder = 2
      end
    end
    object edtBranchCode: TEdit
      Left = 471
      Top = 8
      Width = 45
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 3
      Visible = False
    end
    object edtLocateCode: TEdit
      Left = 420
      Top = 8
      Width = 45
      Height = 18
      Alignment = taCenter
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
      Visible = False
    end
  end
  object DetailPanel: TPanel
    Left = 0
    Top = 67
    Width = 1220
    Height = 611
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 3
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    object grdDetail: TAdvStringGrid
      Left = 3
      Top = 3
      Width = 1214
      Height = 605
      Cursor = crDefault
      Align = alClient
      ColCount = 13
      Ctl3D = False
      DefaultRowHeight = 20
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 2
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      PopupMenu = PopupMenu1
      ScrollBars = ssBoth
      TabOrder = 0
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdDetailGetAlignment
      OnGetColumnFilter = grdDetailGetColumnFilter
      OnGetFormat = grdDetailGetFormat
      OnClickSort = grdDetailClickSort
      OnCanSort = grdDetailCanSort
      OnCanEditCell = grdDetailCanEditCell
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
        #45824#48516#47448
        #51473#48516#47448
        #50948#52824#48516#47448
        #46321#47197#51068#51088
        ''
        'goodscode'
        'locatecode')
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 9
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
      ControlLook.NoDisabledCheckRadioLook = True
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
      FixedColWidth = 40
      FixedRowHeight = 20
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clBlack
      FixedFont.Height = -12
      FixedFont.Name = #44404#47548
      FixedFont.Style = [fsBold]
      Flat = True
      FloatFormat = '%.0n'
      FloatingFooter.CalculateHiddenRows = False
      FloatingFooter.Color = clSilver
      FloatingFooter.Visible = True
      HoverButtons.Buttons = <>
      HoverButtons.Position = hbLeftFromColumnLeft
      HTMLSettings.ImageFolder = 'images'
      HTMLSettings.ImageBaseName = 'img'
      Look = glSoft
      MouseActions.DirectComboDrop = True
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
      SearchFooter.Color = clBtnFace
      SearchFooter.FindNextCaption = #45796#51020'(&N)'
      SearchFooter.FindPrevCaption = #51060#51204'(&p)'
      SearchFooter.Font.Charset = ANSI_CHARSET
      SearchFooter.Font.Color = clNavy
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
      SearchFooter.ShowClose = False
      SearchFooter.ShowHighLight = False
      SelectionColor = clHighlight
      SelectionTextColor = clHighlightText
      ShowDesignHelper = False
      SortSettings.DefaultFormat = ssAutomatic
      SortSettings.Column = 1
      SortSettings.Show = True
      SortSettings.HeaderColorTo = 16579058
      SortSettings.HeaderMirrorColor = 16380385
      SortSettings.HeaderMirrorColorTo = 16182488
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        40
        242
        126
        89
        55
        84
        94
        368
        94
        64
        64
        64
        64)
      RowHeights = (
        20
        20)
      object ChangePanel: TLMDSimplePanel
        Left = 280
        Top = 159
        Width = 606
        Height = 308
        Hint = ''
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 5
        Bevel.Mode = bmCustom
        Color = clSilver
        TabOrder = 3
        object Label9: TLabel
          Left = 5
          Top = 5
          Width = 596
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
          Width = 596
          Height = 20
          Align = alTop
          Alignment = taCenter
          AutoSize = False
          Caption = #50948' '#52824' '#48516' '#47448' '#48320' '#44221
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
        object Label15: TLabel
          Left = 5
          Top = 28
          Width = 596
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
        object Panel1: TPanel
          Left = 5
          Top = 278
          Width = 596
          Height = 25
          Align = alBottom
          BevelOuter = bvNone
          Color = 9211020
          ParentBackground = False
          TabOrder = 0
          object btnChange: TButton
            Left = 472
            Top = 2
            Width = 55
            Height = 21
            Caption = #48320#44221
            TabOrder = 0
            OnClick = btnChangeClick
          end
          object btnCancel: TButton
            Left = 533
            Top = 2
            Width = 55
            Height = 21
            Caption = #52712#49548
            TabOrder = 1
            OnClick = btnCancelClick
          end
        end
        object grdCode1: TAdvStringGrid
          Left = 10
          Top = 34
          Width = 586
          Height = 244
          Cursor = crDefault
          ColCount = 2
          Ctl3D = False
          DefaultRowHeight = 20
          DrawingStyle = gdsClassic
          FixedColor = clSilver
          FixedCols = 0
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 1
          HoverRowCells = [hcNormal, hcSelected]
          OnGetAlignment = grdDetailGetAlignment
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #50948#52824#51221#48372)
          ColumnSize.Stretch = True
          ColumnSize.StretchColumn = 1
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
          ControlLook.NoDisabledCheckRadioLook = True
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
          FixedColWidth = 193
          FixedRowHeight = 20
          FixedFont.Charset = ANSI_CHARSET
          FixedFont.Color = clBlack
          FixedFont.Height = -12
          FixedFont.Name = #44404#47548
          FixedFont.Style = [fsBold]
          Flat = True
          FloatFormat = '%.0n'
          FloatingFooter.CalculateHiddenRows = False
          FloatingFooter.Color = clInfoBk
          HoverButtons.Buttons = <>
          HoverButtons.Position = hbLeftFromColumnLeft
          HTMLSettings.ImageFolder = 'images'
          HTMLSettings.ImageBaseName = 'img'
          Look = glSoft
          MouseActions.DirectComboDrop = True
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
          SearchFooter.Color = clBtnFace
          SearchFooter.FindNextCaption = #45796#51020'(&N)'
          SearchFooter.FindPrevCaption = #51060#51204'(&p)'
          SearchFooter.Font.Charset = ANSI_CHARSET
          SearchFooter.Font.Color = clNavy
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
          SearchFooter.ShowClose = False
          SearchFooter.ShowHighLight = False
          SelectionColor = clHighlight
          SelectionTextColor = clHighlightText
          ShowDesignHelper = False
          SortSettings.DefaultFormat = ssAutomatic
          SortSettings.Column = 1
          SortSettings.HeaderColorTo = 16579058
          SortSettings.HeaderMirrorColor = 16380385
          SortSettings.HeaderMirrorColorTo = 16182488
          VAlignment = vtaCenter
          Version = '8.2.4.1'
          WordWrap = False
          ColWidths = (
            193
            391)
          RowHeights = (
            20
            20)
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 711
    Width = 1220
    Height = 19
    Panels = <>
  end
  object Panel4: TPanel
    Left = 0
    Top = 681
    Width = 1220
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object Label2: TLabel
      Left = 368
      Top = 8
      Width = 378
      Height = 12
      Caption = #46020#49436#53076#46300'('#48148#53076#46300')'#51032' '#44221#50864' '#48324#46020#51032' '#48260#53948#51004#47196' '#44228#49549' '#46321#47197#54624' '#49688' '#51080#46020#47197' '#51312#52824
      Visible = False
    end
    object btnClose: TLMDButton
      Left = 1126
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
    object btnChangeCall: TLMDButton
      Left = 1035
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #48516#47448#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnChangeCallClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 8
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
      TabOrder = 2
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 64
    Top = 120
    object mnuSelectTrue: TMenuItem
      AutoHotkeys = maManual
      AutoLineReduction = maManual
      Caption = #48516#47448#46020#49436' '#54637#47785' '#49440#53469
      OnClick = mnuSelectTrueClick
    end
    object mnuSelectFalse: TMenuItem
      Caption = #48516#47448#46020#49436' '#49440#53469' '#52712#49548
      OnClick = mnuSelectFalseClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object mnuDetailView: TMenuItem
      Caption = #46020#49436' '#49345#49464#51221#48372' '#48372#44592
    end
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdDetail
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 65
    Top = 201
  end
end

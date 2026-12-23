object BM147: TBM147
  Left = 0
  Top = 0
  Caption = #50948#52824#51221#48372#44288#47532' (BM147.T.1207)'
  ClientHeight = 710
  ClientWidth = 1567
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clBlack
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poMainFormCenter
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
    Width = 1567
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
    Width = 1567
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object Label2: TLabel
    Left = 0
    Top = 658
    Width = 1567
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 8
    ExplicitTop = 509
    ExplicitWidth = 954
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1567
    Height = 61
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 14
      Top = 3
      Width = 133
      Height = 25
      Alignment = taCenter
      Caption = #8857#50948#52824#51221#48372#44288#47532
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 224
      Top = 6
      Width = 91
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #46020#49436#47749'('#53076#46300')'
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
      Left = 579
      Top = 6
      Width = 91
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
    object Label8: TLabel
      Left = 897
      Top = 6
      Width = 91
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51200#51088#47749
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
    object edtLocateCode: TEdit
      Left = 21
      Top = 33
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
    object edtGoodsName: TEdit
      Left = 317
      Top = 6
      Width = 208
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtGoodsNameKeyPress
    end
    object edtPubName: TEdit
      Left = 672
      Top = 6
      Width = 170
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtPubNameKeyPress
    end
    object Panel2: TPanel
      Left = 222
      Top = 31
      Width = 383
      Height = 27
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 4
      object chkbxOncate: TCheckBox
        Left = 5
        Top = 3
        Width = 71
        Height = 17
        Caption = #45236#50857#48516#47448
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbxOncateClick
      end
      object cmbbxOncate1: TComboBox
        Left = 78
        Top = 1
        Width = 145
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
        OnChange = cmbbxOncate1Change
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
      end
      object cmbbxOncate2: TComboBox
        Left = 229
        Top = 1
        Width = 145
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 2
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
      end
    end
    object Panel3: TPanel
      Left = 632
      Top = 31
      Width = 296
      Height = 27
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 5
      object Label4: TLabel
        Left = 174
        Top = 6
        Width = 11
        Height = 13
        Caption = '~'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
      end
      object chkbxDate: TCheckBox
        Left = 3
        Top = 3
        Width = 71
        Height = 17
        Caption = #49888#44036#51068#51088
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbxDateClick
      end
      object dtpDateStart: TDateTimePicker
        Left = 74
        Top = 2
        Width = 97
        Height = 20
        Date = 41040.000000000000000000
        Time = 0.573647164346766700
        Color = 8224125
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
      end
      object dtpDateEnd: TDateTimePicker
        Left = 190
        Top = 1
        Width = 97
        Height = 20
        Date = 41040.000000000000000000
        Time = 0.573647164346766700
        Color = 8224125
        ImeName = 'Microsoft IME 2010'
        TabOrder = 2
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
      end
    end
    object btnFind: TLMDButton
      Left = 1440
      Top = 6
      Width = 108
      Height = 49
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object edtWriter: TEdit
      Left = 990
      Top = 5
      Width = 170
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 3
      OnKeyDown = FormKeyDown
      OnKeyPress = edtWriterKeyPress
    end
    object Panel5: TPanel
      Left = 951
      Top = 31
      Width = 456
      Height = 27
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 6
      object chkbxLocate: TCheckBox
        Left = 5
        Top = 3
        Width = 71
        Height = 17
        Caption = #50948#52824#48516#47448
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chkbxLocateClick
      end
      object cmbbxLocate: TComboBox
        Left = 78
        Top = 1
        Width = 363
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
      end
    end
    object chkbxStockZero: TCheckBox
      Left = 1174
      Top = 8
      Width = 147
      Height = 14
      Caption = #51116#44256#50630#45716' '#46020#49436' '#51228#50808
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
  end
  object DetailPanel: TPanel
    Left = 0
    Top = 67
    Width = 1567
    Height = 591
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 3
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    object grdDetail: TAdvStringGrid
      Left = 3
      Top = 3
      Width = 1561
      Height = 585
      Cursor = crDefault
      Align = alClient
      ColCount = 15
      Ctl3D = False
      DefaultRowHeight = 20
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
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
      OnGetCellColor = grdDetailGetCellColor
      OnGetAlignment = grdDetailGetAlignment
      OnGetFormat = grdDetailGetFormat
      OnClickSort = grdDetailClickSort
      OnCanSort = grdDetailCanSort
      OnDblClickCell = grdDetailDblClickCell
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
        #51473#48516#47448
        #50676#48516#47448#47749
        #50948#52824#48516#47448
        ''
        #52572#51333#51452#47928#51068#51088
        #52572#51333#54032#47588#51068#51088
        #51116#44256
        #46020#49436#53076#46300
        #50948#52824#53076#46300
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
        275
        126
        67
        55
        125
        137
        466
        30
        86
        86
        64
        80
        95
        64)
      RowHeights = (
        20
        20
        20)
      object ChangePanel: TLMDSimplePanel
        Left = 395
        Top = 82
        Width = 657
        Height = 335
        Hint = ''
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 5
        Bevel.Mode = bmCustom
        TabOrder = 3
        object Label9: TLabel
          Left = 5
          Top = 5
          Width = 647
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
          Width = 647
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
          Width = 647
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
          Top = 305
          Width = 647
          Height = 25
          Align = alBottom
          BevelOuter = bvNone
          Color = 9211020
          ParentBackground = False
          TabOrder = 0
          object btnChange: TButton
            Left = 440
            Top = 1
            Width = 100
            Height = 24
            Caption = #48320#44221
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            OnClick = btnChangeClick
          end
          object btnCancel: TButton
            Left = 542
            Top = 1
            Width = 100
            Height = 24
            Caption = #52712#49548
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnClick = btnCancelClick
          end
        end
        object grdCode1: TAdvStringGrid
          Left = 5
          Top = 31
          Width = 647
          Height = 274
          Cursor = crDefault
          Align = alClient
          ColCount = 3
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
          OnDblClickCell = grdCode1DblClickCell
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #50948#52824#51221#48372
            #50676#48516#47448#47749)
          ColumnSize.Stretch = True
          ColumnSize.StretchColumn = 2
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
          FixedColWidth = 119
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
          SearchFooter.AutoSearch = False
          SearchFooter.Color = clSilver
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
          SearchFooter.SearchActiveColumnOnly = True
          SearchFooter.SearchColumn = 1
          SearchFooter.ShowHighLight = False
          SearchFooter.ShowMatchCase = False
          SearchFooter.Visible = True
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
            119
            322
            204)
          RowHeights = (
            20
            20)
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 691
    Width = 1567
    Height = 19
    Panels = <>
  end
  object Panel4: TPanel
    Left = 0
    Top = 661
    Width = 1567
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnClose: TLMDButton
      Left = 1470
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
      Left = 570
      Top = 2
      Width = 110
      Height = 25
      Hint = ''
      Caption = #50948#52824#48516#47448' '#48320#44221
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
    object btnClear: TLMDButton
      Left = 9
      Top = 2
      Width = 120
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
      OnClick = btnClearClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSelect: TLMDButton
      Left = 1197
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #48512#48516#49440#53469
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnSelectClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnSelectCancel: TLMDButton
      Left = 1288
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #48512#48516#52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnSelectCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnGoodsDetail: TLMDButton
      Left = 1106
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #49345#49464#51221#48372
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnGoodsDetailClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 130
      Top = 2
      Width = 120
      Height = 25
      Hint = ''
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDeleteCall: TLMDButton
      Left = 696
      Top = 2
      Width = 110
      Height = 25
      Hint = ''
      Caption = #50948#52824#48516#47448' '#49325#51228
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = btnDeleteCallClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnLocateChange: TLMDButton
      Left = 256
      Top = 2
      Width = 120
      Height = 25
      Hint = ''
      Caption = #50948#52824#48320#44221'/'#45800#54408
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = btnLocateChangeClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object LocateChangePanel: TLMDSimplePanel
    Left = 21
    Top = 181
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
      Top = 25
      Width = 615
      Height = 3
      Align = alTop
      AutoSize = False
      Color = 6570793
      ParentColor = False
      Transparent = False
      ExplicitLeft = -75
      ExplicitTop = 19
    end
    object Label7: TLabel
      Left = 5
      Top = 5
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
      ExplicitLeft = 9
      ExplicitTop = 11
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
    object Label11: TLabel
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
    object Label13: TLabel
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
    object Panel6: TPanel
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
      Left = 562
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
    Left = 299
    Top = 533
  end
  object PopupMenu1: TPopupMenu
    Left = 207
    Top = 538
    object N1: TMenuItem
      Caption = #51452#47928#46321#47197'('#45800#54408')'
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Caption = #50948#52824#48320#44221'('#45800#54408')'
      OnClick = N3Click
    end
  end
end

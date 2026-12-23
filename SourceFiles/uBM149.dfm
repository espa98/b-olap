object BM149: TBM149
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #45236#50857#48516#47448#44288#47532' (BM149.T.1209)'
  ClientHeight = 725
  ClientWidth = 1130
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
    Width = 1130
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
    Width = 1130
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
    Top = 673
    Width = 1130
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
    Width = 1130
    Height = 61
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 14
      Top = 7
      Width = 133
      Height = 20
      Alignment = taCenter
      Caption = #8857#45236#50857#48516#47448#44288#47532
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
      Left = 495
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
      Left = 763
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
    object edtGoodsName: TEdit
      Left = 317
      Top = 6
      Width = 170
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = edtGoodsNameKeyPress
    end
    object edtPubName: TEdit
      Left = 588
      Top = 6
      Width = 170
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyDown = FormKeyDown
      OnKeyPress = edtPubNameKeyPress
    end
    object Panel2: TPanel
      Left = 96
      Top = 31
      Width = 628
      Height = 27
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 3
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
        Left = 146
        Top = 1
        Width = 145
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 2
        OnChange = cmbbxOncate1Change
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
      end
      object cmbbxOncate2: TComboBox
        Left = 297
        Top = 1
        Width = 320
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 3
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
      end
      object cmbbxOncateKind: TComboBox
        Left = 86
        Top = 1
        Width = 52
        Height = 20
        Color = clWhite
        ImeName = 'Microsoft IME 2010'
        TabOrder = 1
        OnChange = cmbbxOncateKindChange
        OnKeyDown = FormKeyDown
        OnKeyPress = cmbbxOncate1KeyPress
        Items.Strings = (
          #46020#49436
          #51020#48152
          #47928#44396
          #51105#54868
          #44592#53440)
      end
    end
    object Panel3: TPanel
      Left = 728
      Top = 31
      Width = 298
      Height = 27
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clAppWorkSpace
      ParentBackground = False
      TabOrder = 4
      object Label4: TLabel
        Left = 179
        Top = 6
        Width = 11
        Height = 13
        Caption = '~'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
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
        Left = 79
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
        Left = 193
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
      Left = 1043
      Top = 6
      Width = 73
      Height = 49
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
    object edtWriter: TEdit
      Left = 856
      Top = 5
      Width = 170
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 2
      OnKeyDown = FormKeyDown
      OnKeyPress = edtWriterKeyPress
    end
  end
  object DetailPanel: TPanel
    Left = 0
    Top = 67
    Width = 1130
    Height = 606
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 3
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    ExplicitHeight = 540
    object grdDetail: TAdvStringGrid
      Left = 3
      Top = 3
      Width = 1124
      Height = 600
      Cursor = crDefault
      Align = alClient
      ColCount = 16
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
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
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
        #45824#48516#47448
        #51473#48516#47448
        #49548#48516#47448
        ''
        #52572#51333#51452#47928#51068#51088
        #52572#51333#54032#47588#51068#51088
        #51116#44256
        'goodscode'
        'locatecode')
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
      ExplicitHeight = 534
      ColWidths = (
        40
        285
        148
        67
        55
        115
        136
        16
        30
        86
        86
        64
        64
        64
        64
        64)
      RowHeights = (
        20
        20
        20)
      object ChangePanel: TLMDSimplePanel
        Left = 266
        Top = 70
        Width = 526
        Height = 322
        Hint = ''
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 5
        Bevel.Mode = bmCustom
        TabOrder = 3
        object Label9: TLabel
          Left = 5
          Top = 5
          Width = 516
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
          Width = 516
          Height = 20
          Align = alTop
          Alignment = taCenter
          AutoSize = False
          Caption = #45236' '#50857' '#48516' '#47448' '#48320' '#44221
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
          Width = 516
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
        object Label7: TLabel
          Left = 5
          Top = 289
          Width = 516
          Height = 3
          Align = alBottom
          AutoSize = False
          Color = 6570793
          ParentColor = False
          Transparent = False
          ExplicitLeft = 21
          ExplicitTop = 292
          ExplicitWidth = 702
        end
        object Label10: TLabel
          Left = 261
          Top = 31
          Width = 3
          Height = 258
          Align = alLeft
          AutoSize = False
          Color = clAppWorkSpace
          ParentColor = False
          Transparent = False
          ExplicitLeft = 258
          ExplicitTop = 34
        end
        object Panel1: TPanel
          Left = 5
          Top = 292
          Width = 516
          Height = 25
          Align = alBottom
          BevelOuter = bvNone
          Color = 9211020
          ParentBackground = False
          TabOrder = 0
          object btnChange: TButton
            Left = 394
            Top = 3
            Width = 55
            Height = 21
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
            Left = 453
            Top = 3
            Width = 55
            Height = 21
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
          Width = 256
          Height = 258
          Cursor = crDefault
          Align = alLeft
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
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 2
          HoverRowCells = [hcNormal, hcSelected]
          OnGetAlignment = grdCode1GetAlignment
          OnRowChanging = grdCode1RowChanging
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #45824#48516#47448#47749)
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
          FixedColWidth = 65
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
            65
            189)
          RowHeights = (
            20
            20)
        end
        object grdCode2: TAdvStringGrid
          Left = 264
          Top = 31
          Width = 257
          Height = 258
          Cursor = crDefault
          Align = alClient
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
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 3
          HoverRowCells = [hcNormal, hcSelected]
          OnGetAlignment = grdCode1GetAlignment
          OnRowChanging = grdCode2RowChanging
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #51473#48516#47448#47749)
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
          FixedColWidth = 65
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
            65
            190)
          RowHeights = (
            20
            20)
        end
        object cmbbxBookOrNot2: TComboBox
          Left = 11
          Top = 7
          Width = 59
          Height = 20
          Color = clWhite
          ImeName = 'Microsoft IME 2010'
          TabOrder = 1
          OnChange = cmbbxBookOrNot2Change
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxOncate1KeyPress
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 706
    Width = 1130
    Height = 19
    Panels = <>
    ExplicitTop = 640
  end
  object Panel4: TPanel
    Left = 0
    Top = 676
    Width = 1130
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    ExplicitTop = 610
    object btnClose: TLMDButton
      Left = 1034
      Top = 3
      Width = 90
      Height = 24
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
      Left = 943
      Top = 3
      Width = 90
      Height = 24
      Hint = ''
      Caption = #45236#50857#48516#47448#48320#44221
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
      Top = 3
      Width = 90
      Height = 24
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
      Left = 761
      Top = 3
      Width = 90
      Height = 24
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
    object btnelectCancel: TLMDButton
      Left = 852
      Top = 3
      Width = 90
      Height = 24
      Hint = ''
      Caption = #48512#48516#52712#49548
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnelectCancelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnGoodsDetail: TLMDButton
      Left = 670
      Top = 3
      Width = 90
      Height = 24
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
      Left = 100
      Top = 3
      Width = 90
      Height = 24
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
    Left = 431
    Top = 541
  end
end

object BM134: TBM134
  Left = 0
  Top = 0
  Caption = #47588#52636#44144#47000#52376#44288#47532' (BM134.T.1008)'
  ClientHeight = 619
  ClientWidth = 1192
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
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
  TextHeight = 15
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1192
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
    Top = 565
    Width = 1192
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
    Top = 47
    Width = 1192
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
    Width = 1192
    Height = 44
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object lblBranchName: TLabel
      Left = 20
      Top = 8
      Width = 117
      Height = 21
      Caption = 'lblBranchName'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 919
      Top = 12
      Width = 75
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #49345#54408#44396#48516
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
    object Label40: TLabel
      Left = 830
      Top = 12
      Width = 75
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#52636#52376#47749
      Color = 6570793
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object edtFindText: TEdit
      Left = 911
      Top = 12
      Width = 156
      Height = 21
      AutoSize = False
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      OnEnter = edtFindTextEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = cmbbxSelectKindKeyPress
    end
    object btnFind: TLMDButton
      Left = 1077
      Top = 5
      Width = 103
      Height = 34
      Hint = ''
      Caption = #44160#49353'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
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
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 600
    Width = 1192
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
    Top = 568
    Width = 1192
    Height = 32
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnRegist: TLMDButton
      Left = 730
      Top = 1
      Width = 110
      Height = 28
      Hint = ''
      Caption = #46321#47197'(F8)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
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
      Left = 846
      Top = 1
      Width = 110
      Height = 28
      Hint = ''
      Caption = #49688#51221'(F9)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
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
      Left = 962
      Top = 1
      Width = 110
      Height = 28
      Hint = ''
      Caption = #52712#49548'(F7)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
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
      Left = 1078
      Top = 1
      Width = 110
      Height = 28
      Hint = ''
      Caption = #45803#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 119
      Top = 1
      Width = 110
      Height = 28
      Hint = ''
      Caption = #48120#47532#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPrint: TLMDButton
      Left = 3
      Top = 1
      Width = 110
      Height = 28
      Hint = ''
      Caption = #51064#49604
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 235
      Top = 1
      Width = 110
      Height = 28
      Hint = ''
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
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
  object LMDSimplePanel2: TLMDSimplePanel
    Left = 0
    Top = 50
    Width = 1192
    Height = 515
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 2
    Bevel.Mode = bmCustom
    TabOrder = 3
    object MainPanel: TLMDSimplePanel
      Left = 2
      Top = 2
      Width = 539
      Height = 511
      Hint = ''
      Align = alLeft
      Bevel.BorderColor = clAppWorkSpace
      Bevel.BorderWidth = 2
      Bevel.Mode = bmCustom
      TabOrder = 0
      object Label2: TLabel
        Left = 2
        Top = 2
        Width = 535
        Height = 18
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' '#44160#49353#47785#47197
        Color = 9211020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
        ExplicitWidth = 536
      end
      object grdMain: TAdvStringGrid
        Left = 2
        Top = 20
        Width = 535
        Height = 489
        Cursor = crDefault
        Align = alClient
        ColCount = 61
        Ctl3D = False
        DefaultRowHeight = 24
        DrawingStyle = gdsClassic
        FixedColor = clSilver
        FixedCols = 0
        RowCount = 3
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -15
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
        OnGetFormat = grdMainGetFormat
        OnRowChanging = grdMainRowChanging
        OnClickSort = grdMainClickSort
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #53076#46300
          #44144#47000#52376#47749
          #44396#48516)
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
        FixedColWidth = 123
        FixedRowHeight = 24
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -13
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
        SearchFooter.Font.Height = -13
        SearchFooter.Font.Name = #47569#51008' '#44256#46357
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
          123
          304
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
          24
          24
          24)
      end
    end
    object DetailPanel: TLMDSimplePanel
      Left = 541
      Top = 2
      Width = 649
      Height = 511
      Hint = ''
      Align = alClient
      Bevel.BorderColor = clAppWorkSpace
      Bevel.BorderWidth = 2
      Bevel.Mode = bmCustom
      TabOrder = 1
      object Label4: TLabel
        Left = 2
        Top = 2
        Width = 645
        Height = 18
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' '#44592#48376#51221#48372
        Color = 9211020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
        ExplicitLeft = 3
        ExplicitWidth = 479
      end
      object Detail1Panel: TPanel
        Left = 2
        Top = 20
        Width = 645
        Height = 262
        Align = alClient
        BevelOuter = bvNone
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsItalic]
        ParentFont = False
        TabOrder = 0
        object Label6: TLabel
          Left = 16
          Top = 4
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44144#47000#52376#53076#46300
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label7: TLabel
          Left = 322
          Top = 4
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44144#47000#44396#48516
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label8: TLabel
          Left = 16
          Top = 30
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44144#47000#52376#47749
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label9: TLabel
          Left = 322
          Top = 30
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #45824#54364#51088
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label10: TLabel
          Left = 16
          Top = 56
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #49324#50629#51088#48264#54840
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label11: TLabel
          Left = 322
          Top = 56
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51452#48124#48264#54840
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label12: TLabel
          Left = 16
          Top = 156
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #50629#53468
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label13: TLabel
          Left = 322
          Top = 156
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51333#47785
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label14: TLabel
          Left = 16
          Top = 182
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #52572#52488#47588#51077#50984
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label15: TLabel
          Left = 322
          Top = 182
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #52572#52488#47588#52636#50984
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label16: TLabel
          Left = 16
          Top = 208
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51648#48520#51068#51088
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object btnPostFind: TSpeedButton
          Left = 210
          Top = 82
          Width = 65
          Height = 21
          Caption = #50864#54200#48264#54840
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          OnClick = btnPostFindClick
        end
        object Label27: TLabel
          Left = 16
          Top = 234
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #54856#54168#51060#51648
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label28: TLabel
          Left = 16
          Top = 108
          Width = 100
          Height = 43
          Alignment = taCenter
          AutoSize = False
          Caption = #51452#49548
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label29: TLabel
          Left = 16
          Top = 82
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #50864#54200#48264#54840
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label30: TLabel
          Left = 322
          Top = 208
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44144#47000#44060#49884#51068
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label31: TLabel
          Left = 174
          Top = 187
          Width = 23
          Height = 12
          Caption = '(%)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label49: TLabel
          Left = 175
          Top = 215
          Width = 26
          Height = 13
          Caption = '('#51068')'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label32: TLabel
          Left = 479
          Top = 187
          Width = 25
          Height = 13
          Caption = '(%)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label19: TLabel
          Left = 322
          Top = 82
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #47588#52636#44396#48516
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object cmbbxBizKind: TComboBox
          Left = 425
          Top = 4
          Width = 125
          Height = 21
          BevelInner = bvNone
          BevelOuter = bvNone
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 1
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
          Items.Strings = (
            #46020#49436
            #51020#48152
            #47928#44396
            #51105#54868
            #44592#53440)
        end
        object edtBizCode: TEdit
          Left = 119
          Top = 4
          Width = 185
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Color = clInfoBk
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          OnKeyDown = FormKeyDown
        end
        object edtName: TEdit
          Left = 119
          Top = 30
          Width = 185
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 2
          OnExit = edtNameExit
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtAddress: TEdit
          Left = 119
          Top = 108
          Width = 491
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 7
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtCategory: TEdit
          Left = 119
          Top = 156
          Width = 185
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 9
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtItem: TEdit
          Left = 425
          Top = 156
          Width = 185
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 10
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtBuyRate1: TEdit
          Left = 119
          Top = 182
          Width = 50
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          NumbersOnly = True
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 11
          OnExit = edtBuyRate1Exit
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtOfferRate1: TEdit
          Left = 425
          Top = 182
          Width = 50
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          NumbersOnly = True
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 12
          OnExit = edtOfferRate1Exit
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtPayDate: TEdit
          Left = 119
          Top = 208
          Width = 50
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 13
          OnKeyDown = FormKeyDown
          OnKeyPress = edtPayDateKeyPress
        end
        object edtBizNo: TMaskEdit
          Left = 119
          Top = 56
          Width = 185
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Ctl3D = False
          EditMask = '999-99-99999;0;_'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          MaxLength = 12
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 4
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtPost: TMaskEdit
          Left = 119
          Top = 82
          Width = 86
          Height = 21
          Alignment = taCenter
          AutoSize = False
          EditMask = '000-999;0;_'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          MaxLength = 7
          ParentFont = False
          TabOrder = 6
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtCeo: TEdit
          Left = 425
          Top = 30
          Width = 185
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 3
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtIdNo: TMaskEdit
          Left = 425
          Top = 56
          Width = 185
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Ctl3D = False
          EditMask = '999999-9999999;0;_'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          MaxLength = 14
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 5
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtHomePage: TEdit
          Left = 119
          Top = 234
          Width = 491
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 15
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtRegDate: TEdit
          Left = 425
          Top = 208
          Width = 185
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Color = clInfoBk
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          ReadOnly = True
          TabOrder = 14
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtAddress2: TEdit
          Left = 119
          Top = 131
          Width = 491
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 8
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object cmbbxBizStyle: TComboBox
          Left = 425
          Top = 82
          Width = 125
          Height = 21
          BevelInner = bvNone
          BevelOuter = bvNone
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 16
          OnKeyDown = FormKeyDown
          Items.Strings = (
            #51068#48152#47588#52636
            #45236#48512#44144#47000
            #51064#53552#45255#47588#52636
            #50689#50629#50808#47588#52636)
        end
      end
      object Detail2Panel: TPanel
        Left = 2
        Top = 282
        Width = 645
        Height = 227
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 1
        object Label22: TLabel
          Left = 0
          Top = 0
          Width = 645
          Height = 23
          Align = alTop
          AutoSize = False
          Caption = '  '#9655' '#51648#51216#51221#48372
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
        end
        object Label3: TLabel
          Left = 16
          Top = 28
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51648#51216#47749
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label17: TLabel
          Left = 16
          Top = 132
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #48708#44256
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label20: TLabel
          Left = 322
          Top = 80
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #47700#51068#51452#49548
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label21: TLabel
          Left = 322
          Top = 28
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #45812#45817#51088
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label36: TLabel
          Left = 16
          Top = 54
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51204#54868#48264#54840'1'
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label37: TLabel
          Left = 16
          Top = 80
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #54057#49828#48264#54840
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label43: TLabel
          Left = 16
          Top = 106
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #47588#52636#50984
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label44: TLabel
          Left = 322
          Top = 54
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51204#54868#48264#54840'2'
          Color = 10059111
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          Layout = tlCenter
        end
        object Label48: TLabel
          Left = 169
          Top = 111
          Width = 23
          Height = 12
          Caption = '(%)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtDetailBranchName: TEdit
          Left = 119
          Top = 28
          Width = 185
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 7
          OnKeyDown = FormKeyDown
        end
        object edtDetailManager: TEdit
          Left = 425
          Top = 28
          Width = 185
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 0
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtDetailEmail: TEdit
          Left = 425
          Top = 80
          Width = 185
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 4
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtDetailMemo: TEdit
          Left = 119
          Top = 132
          Width = 491
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 6
          OnKeyDown = FormKeyDown
        end
        object edtDetailTel1: TEdit
          Left = 119
          Top = 54
          Width = 125
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 1
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtDetailTel2: TEdit
          Left = 425
          Top = 54
          Width = 125
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 2
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtDetailFax: TEdit
          Left = 119
          Top = 80
          Width = 125
          Height = 21
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 3
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
        object edtDetailOfferRate: TEdit
          Left = 119
          Top = 106
          Width = 45
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          NumbersOnly = True
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 5
          OnExit = edtDetailOfferRateExit
          OnKeyDown = FormKeyDown
          OnKeyPress = cmbbxSelectKindKeyPress
        end
      end
    end
  end
  object grdExcel: TAdvStringGrid
    Left = 20
    Top = 271
    Width = 493
    Height = 80
    Cursor = crDefault
    ColCount = 24
    Ctl3D = True
    DrawingStyle = gdsClassic
    FixedColor = clSilver
    FixedCols = 0
    RowCount = 2
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing]
    ParentCtl3D = False
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 4
    Visible = False
    HoverRowCells = [hcNormal, hcSelected]
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'Tahoma'
    ActiveCellFont.Style = [fsBold]
    ColumnHeaders.Strings = (
      'No'
      #44144#47000#52376#53076#46300
      #44144#47000#52376#47749
      #44396#48516
      #45824#54364#51088#47749
      #49324#50629#51088#48264#54840
      #50864#54200#48264#54840
      #51452#49548
      #50629#53468
      #51333#47785
      #45824#54364#47588#51077#50984
      #45824#54364#52636#44256#50984
      #46321#47197#51068#51088
      #51008#54665#47749
      #50696#44552#51452
      #44228#51340#48264#54840
      #45812#45817#51088
      #51204#54868#48264#54840'(1)'
      #51204#54868#48264#54840'(2)'
      #54057#49828#48264#54840
      #54788#47588#44396#48516
      #51649#44144#47000#44396#48516
      #44144#47000#51333#47308
      #48708#44256)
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
    FixedColWidth = 35
    FixedRowHeight = 22
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FloatFormat = '%.0n'
    HoverButtons.Buttons = <>
    HoverButtons.Position = hbLeftFromColumnLeft
    HTMLSettings.ImageFolder = 'images'
    HTMLSettings.ImageBaseName = 'img'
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
    ShowDesignHelper = False
    SortSettings.DefaultFormat = ssAutomatic
    Version = '8.2.4.1'
    ColWidths = (
      35
      73
      60
      34
      60
      73
      60
      34
      34
      34
      73
      73
      60
      47
      47
      60
      47
      77
      77
      60
      86
      60
      73
      60)
    RowHeights = (
      22
      22)
  end
  object Report130: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41829.554661550920000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report130GetValue
    Left = 320
    Top = 428
    Datasets = <
      item
        DataSet = StringDS130
        DataSetName = 'StringDS130'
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
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 981.921259842519700000
          Top = 102.102350000000000000
          Width = 64.251968503937010000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape26: TfrxShapeView
          AllowVectorExport = True
          Left = 918.047244094488200000
          Top = 102.102350000000000000
          Width = 64.251968503937010000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape29: TfrxShapeView
          AllowVectorExport = True
          Left = 503.055118110236200000
          Top = 102.102350000000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 419.905511811023600000
          Top = 102.102350000000000000
          Width = 83.149606299212600000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 124.724409448818900000
          Top = 102.094488190000000000
          Width = 294.803149606299200000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 41.952755905511810000
          Top = 102.094488190000000000
          Width = 83.149606299212600000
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
            #44144' '#47000' '#52376' '#54788' '#54889)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 69.921259840000000000
          Width = 487.559370000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 776.803650000000000000
          Top = 45.354360000000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branch]')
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
          Left = 620.220472440944900000
          Top = 102.102350000000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 737.007874015748000000
          Top = 102.047244090000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 854.173228346456700000
          Top = 102.047244090000000000
          Width = 63.874015748031500000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 3.023622047244094000
          Top = 103.937007870000000000
          Width = 35.149606299212600000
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
          Width = 75.590551181102360000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44144#47000#52376#53076#46300)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 127.748031496063000000
          Top = 103.937007870000000000
          Width = 287.244094488189000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44144#47000#52376#47749)
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 422.929133858267700000
          Top = 103.937007870000000000
          Width = 75.590551181102360000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44144#47000#51333#47448)
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 506.078740157480300000
          Top = 103.937007870000000000
          Width = 110.740157480315000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#54868#48264#54840'(1)')
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 623.244094488189000000
          Top = 103.937007870000000000
          Width = 108.850393700787400000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#54868#48264#54840'(2)')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 740.031496062992100000
          Top = 103.937007870000000000
          Width = 109.606299212598400000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54057#49828#48264#54840)
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 856.818897637795300000
          Top = 103.937007870000000000
          Width = 56.692913385826770000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54788#47588#44396#48516)
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 921.070866141732300000
          Top = 103.937007870000000000
          Width = 56.692913385826770000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44144#47000#44396#48516)
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 45.354330710000000000
          Width = 478.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 984.944881890000000000
          Top = 104.039357870000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44144#47000#51333#47308)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS130
        DataSetName = 'StringDS130'
        RowCount = 0
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 41.952755905511810000
          Top = 0.448670000000000000
          Width = 83.149606299212600000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 981.921259842519700000
          Top = 0.621915430000000000
          Width = 64.251968503937010000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 918.047244090000000000
          Top = 0.448670000000000000
          Width = 64.251968500000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 854.173228346456700000
          Top = 0.448670000000000000
          Width = 63.874015748031500000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 737.007874015748000000
          Top = 0.448670000000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 620.220472440944900000
          Top = 0.448670000000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 503.055118110236200000
          Top = 0.448670000000000000
          Width = 117.165354330708700000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 124.724409448818900000
          Top = 0.448670000000000000
          Width = 294.803149606299200000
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
          Left = 3.023622047244094000
          Top = 1.889763780000000000
          Width = 35.149606299212600000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[no]')
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 127.748031496063000000
          Top = 1.889763780000000000
          Width = 287.244094488189000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[bizname]')
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 506.078740160000000000
          Top = 1.889763780000000000
          Width = 110.740157480000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[tel1]')
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 623.244094490000000000
          Top = 1.889763780000000000
          Width = 108.850393700000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[tel2]')
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 740.031496060000000000
          Top = 1.889763780000000000
          Width = 109.606299210000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[fax]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 856.818897640000000000
          Top = 1.889763780000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[purchase_text]')
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 984.944881890000000000
          Top = 1.889763780000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[bizstop_text]')
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 921.070866140000000000
          Top = 1.889763780000000000
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[direct_text]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 44.976377950000000000
          Top = 1.889763780000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[bizcode]')
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 419.905511811023600000
          Top = 0.905380000000000000
          Width = 83.149606299212600000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 422.929133860000000000
          Top = 2.905380000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[bizkind]')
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
  object StringDS130: TfrxUserDataSet
    UserName = 'StringDS130'
    Left = 331
    Top = 381
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdExcel
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 165
    Top = 433
  end
end

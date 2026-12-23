object BM130: TBM130
  Left = 0
  Top = 0
  Caption = #47588#51077#44144#47000#52376#44288#47532' (BM130.T.1003)'
  ClientHeight = 849
  ClientWidth = 1476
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
    Width = 1476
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
    Top = 795
    Width = 1476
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
    Width = 1476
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
    Width = 1476
    Height = 44
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label40: TLabel
      Left = 1114
      Top = 11
      Width = 75
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #47588#51077#52376#47749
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
    object Label27: TLabel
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
    object edtFindText: TEdit
      Left = 1192
      Top = 11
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
      TabOrder = 1
      OnEnter = edtFindTextEnter
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindTextKeyPress
    end
    object btnFind: TLMDButton
      Left = 1358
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
      TabOrder = 2
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object cmbbxKindCategory: TComboBox
      Left = 998
      Top = 11
      Width = 90
      Height = 21
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      OnKeyPress = edtFindTextKeyPress
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 830
    Width = 1476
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
    Top = 798
    Width = 1476
    Height = 32
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    object btnRegist: TLMDButton
      Left = 1012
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
      Left = 1128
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
      Left = 1244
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
      Left = 1360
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
    Width = 1476
    Height = 612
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
      Height = 608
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
        Height = 586
        Cursor = crDefault
        Align = alClient
        ColCount = 81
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
        OnButtonClick = grdMainButtonClick
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #53076#46300
          #44144#47000#52376#47749
          #44396#48516
          #51116#44256
          '')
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
        FixedColWidth = 73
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
          73
          304
          87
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
      object chkbxFormCalled: TCheckBox
        Left = 364
        Top = 2
        Width = 150
        Height = 17
        Caption = #51204#51648#51216' '#51221#48372' '#48372#44592
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        Visible = False
        OnClick = chkbxFormCalledClick
      end
    end
    object DetailPanel: TLMDSimplePanel
      Left = 541
      Top = 2
      Width = 933
      Height = 608
      Hint = ''
      Align = alClient
      Bevel.BorderColor = clAppWorkSpace
      Bevel.BorderWidth = 2
      Bevel.Mode = bmCustom
      TabOrder = 1
      object Label4: TLabel
        Left = 2
        Top = 2
        Width = 929
        Height = 18
        Align = alTop
        AutoSize = False
        Caption = '     '#9655' '#47588' '#51077' '#52376' '#51221' '#48372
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
        Width = 929
        Height = 363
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
          Top = 232
          Width = 110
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
          Left = 622
          Top = 232
          Width = 110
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
          Left = 319
          Top = 232
          Width = 110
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
          Left = 622
          Top = 6
          Width = 110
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
          Top = 6
          Width = 110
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
          Left = 16
          Top = 32
          Width = 110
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
          Left = 319
          Top = 32
          Width = 110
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
          Left = 622
          Top = 32
          Width = 110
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
          Left = 319
          Top = 310
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #45824#54364'/'#54217#44512#47588#51077#50984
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
          Left = 219
          Top = 84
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
        object Label29: TLabel
          Left = 16
          Top = 84
          Width = 110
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
        object Label31: TLabel
          Left = 484
          Top = 315
          Width = 7
          Height = 12
          Caption = '/'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label32: TLabel
          Left = 550
          Top = 315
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
        object Label38: TLabel
          Left = 319
          Top = 6
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #49324#50629#51088#47749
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
        object Label42: TLabel
          Left = 16
          Top = 58
          Width = 110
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
        object Label46: TLabel
          Left = 319
          Top = 58
          Width = 110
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
        object Label50: TLabel
          Left = 622
          Top = 58
          Width = 110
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
        object Label51: TLabel
          Left = 16
          Top = 110
          Width = 110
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
        object Label52: TLabel
          Left = 319
          Top = 110
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44228#50557#49436#50668#48512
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
        object Label53: TLabel
          Left = 622
          Top = 110
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #48372#51613#44552#50529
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
        object Label56: TLabel
          Left = 16
          Top = 258
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51452#44144#47000#50976#54805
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
        object Label57: TLabel
          Left = 319
          Top = 258
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #50612#51020#48156#54665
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
        object Label58: TLabel
          Left = 622
          Top = 258
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44208#51228#50976#54805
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
        object Label59: TLabel
          Left = 16
          Top = 284
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51648#48520#50976#54805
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
        object Label60: TLabel
          Left = 319
          Top = 284
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #54620#46020#44552#50529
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
        object Label61: TLabel
          Left = 622
          Top = 284
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51648#48520#47560#44048#51068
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
        object Label62: TLabel
          Left = 16
          Top = 310
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #47588#51077#44396#48516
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
          Left = 16
          Top = 336
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #49464#44552#44228#49328#49436#47700#51068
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
          Left = 622
          Top = 310
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44144#47000#49345#53468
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
        object Label18: TLabel
          Left = 621
          Top = 336
          Width = 110
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #49324#50629#51088#44396#48516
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
        object Label26: TLabel
          Left = 304
          Top = 288
          Width = 11
          Height = 12
          Caption = '%'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          Visible = False
        end
        object gbBankInfo: TGroupBox
          Left = 2
          Top = 144
          Width = 924
          Height = 83
          BiDiMode = bdLeftToRight
          Caption = '     ('#51648#48520') '#44144#47000#51008#54665' '#51221#48372
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentBackground = False
          ParentBiDiMode = False
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 31
          object Label33: TLabel
            Left = 16
            Top = 22
            Width = 110
            Height = 21
            Alignment = taCenter
            AutoSize = False
            Caption = #51008#54665#47749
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
          object Label34: TLabel
            Left = 319
            Top = 22
            Width = 110
            Height = 21
            Alignment = taCenter
            AutoSize = False
            Caption = #44228#51340#48264#54840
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
          object Label35: TLabel
            Left = 622
            Top = 22
            Width = 110
            Height = 21
            Alignment = taCenter
            AutoSize = False
            Caption = #50696#44552#51452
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
          object Label54: TLabel
            Left = 16
            Top = 48
            Width = 110
            Height = 21
            Alignment = taCenter
            AutoSize = False
            Caption = #51204#51088#50612#51020'/'#51008#54665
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
          object Label55: TLabel
            Left = 319
            Top = 48
            Width = 110
            Height = 21
            Alignment = taCenter
            AutoSize = False
            Caption = #51204#51088#50612#51020'/'#44228#51340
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
          object edtAccountNo: TEdit
            Left = 431
            Top = 22
            Width = 185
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
            TabOrder = 1
            OnKeyDown = FormKeyDown
            OnKeyPress = edtFindTextKeyPress
          end
          object edtMaster: TEdit
            Left = 734
            Top = 22
            Width = 182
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
            OnKeyDown = FormKeyDown
            OnKeyPress = edtFindTextKeyPress
          end
          object edtBankName: TEdit
            Left = 128
            Top = 22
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
            TabOrder = 0
            OnKeyDown = FormKeyDown
            OnKeyPress = edtFindTextKeyPress
          end
          object edtBankName1: TEdit
            Left = 128
            Top = 48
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
            OnKeyPress = edtFindTextKeyPress
          end
          object edtAccountNo1: TEdit
            Left = 431
            Top = 48
            Width = 185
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
            TabOrder = 4
            OnKeyDown = FormKeyDown
            OnKeyPress = edtFindTextKeyPress
          end
        end
        object cmbbxBizKind: TComboBox
          Left = 734
          Top = 232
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 17
          Text = #46020#49436
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #46020#49436
            #51020#48152
            #47928#44396
            #51105#54868
            #44592#53440)
        end
        object edtBizCode: TEdit
          Left = 128
          Top = 232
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
          Left = 431
          Top = 232
          Width = 185
          Height = 21
          AutoSize = False
          Color = clYellow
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
          TabOrder = 16
          OnExit = edtNameExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtAddress: TEdit
          Left = 288
          Top = 84
          Width = 337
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
          TabOrder = 11
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtCategory: TEdit
          Left = 431
          Top = 32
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
          TabOrder = 5
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtItem: TEdit
          Left = 734
          Top = 32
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
          TabOrder = 6
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtBuyRate1: TEdit
          Left = 431
          Top = 310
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
          TabOrder = 25
          OnExit = edtBuyRate1Exit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtAvgRate: TEdit
          Left = 496
          Top = 310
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
          ReadOnly = True
          TabOrder = 26
          OnKeyDown = FormKeyDown
        end
        object edtBizNo: TMaskEdit
          Left = 128
          Top = 6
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
          TabOrder = 1
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtPost: TMaskEdit
          Left = 128
          Top = 84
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
          TabOrder = 10
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtCeo: TEdit
          Left = 734
          Top = 6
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
          OnKeyPress = edtFindTextKeyPress
        end
        object edtIdNo: TMaskEdit
          Left = 128
          Top = 32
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
          TabOrder = 4
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object chkbxPayBank: TCheckBox
          Left = 18
          Top = 144
          Width = 16
          Height = 17
          TabOrder = 30
          OnClick = chkbxPayBankClick
          OnKeyPress = chkbxPayBankKeyPress
        end
        object edtAddress2: TEdit
          Left = 628
          Top = 84
          Width = 291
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
          TabOrder = 12
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtPassword: TEdit
          Left = 431
          Top = 6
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
          OnExit = edtPasswordExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtTel1_No: TEdit
          Left = 128
          Top = 58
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
          OnExit = edtTel1_NoExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtTel2_No: TEdit
          Left = 431
          Top = 58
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
          TabOrder = 8
          OnExit = edtTel2_NoExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtFax_No: TEdit
          Left = 734
          Top = 58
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
          TabOrder = 9
          OnExit = edtFax_NoExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object cmbbxBuyDiv: TComboBox
          Left = 128
          Top = 110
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
          TabOrder = 13
          Text = #51068#48152
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #51068#48152
            #49324#51077)
        end
        object cmbbxMeetDiv: TComboBox
          Left = 431
          Top = 110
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 14
          Text = #48120#44228#50557
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #48120#44228#50557
            #44228#50557)
        end
        object edtGuarantyMoney: TCurrencyEdit
          Left = 734
          Top = 110
          Width = 185
          Height = 21
          AutoSize = False
          DisplayFormat = ',0;-,0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          PosColor = clWindowText
          TabOrder = 15
          OnKeyPress = edtFindTextKeyPress
        end
        object cmbbxMainDiv: TComboBox
          Left = 128
          Top = 258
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 18
          Text = #50948#53441'/'#54788#47588
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #50948#53441'/'#54788#47588
            #54788#47588)
        end
        object cmbbxNoteDiv: TComboBox
          Left = 431
          Top = 258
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 19
          Text = #50612#51020#48156#54665
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #50612#51020#48156#54665
            #50612#51020#48156#54665#50504#54632)
        end
        object cmbbxPayBillKind: TComboBox
          Left = 734
          Top = 258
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 20
          Text = #50612#51020
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #50612#51020
            #54788#44552)
        end
        object cmbbxPayDiv: TComboBox
          Left = 128
          Top = 284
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 21
          Text = #44277#44036
          OnChange = cmbbxPayDivChange
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #44277#44036
            #54032#47588#44552#50529
            #54620#46020#44552#50529
            #54620#46020'(%)'
            #50900#47568#51648#48520
            #51092#44256'(%)'
            #54788#47588)
        end
        object edtLimitMoney: TCurrencyEdit
          Left = 431
          Top = 284
          Width = 185
          Height = 21
          AutoSize = False
          DisplayFormat = ',0;-,0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          PosColor = clWindowText
          TabOrder = 22
          OnKeyPress = edtFindTextKeyPress
        end
        object cmbbxPayBillDate: TComboBox
          Left = 734
          Top = 284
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
          ItemIndex = 1
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 23
          Text = #47568#51068
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            '25'#51068
            #47568#51068)
        end
        object cmbbxSaleDiv: TComboBox
          Left = 128
          Top = 310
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 24
          Text = #51068#48152
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #51068#48152
            #54032#47588#48516)
        end
        object edtTaxEmail: TEdit
          Left = 128
          Top = 336
          Width = 417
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
          TabOrder = 28
          OnExit = edtNameExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object cmbbxSaleState: TComboBox
          Left = 734
          Top = 310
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
          ItemIndex = 0
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 27
          Text = #44144#47000
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #44144#47000
            #48372#47448
            #48520#44032)
        end
        object cmbbxBizStyle: TComboBox
          Left = 734
          Top = 336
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
          ItemIndex = 1
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 29
          Text = #44060#51064
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #48277#51064
            #44060#51064
            #44060#51064#49324#50629#51088)
        end
        object edtOfferRate: TEdit
          Left = 256
          Top = 284
          Width = 44
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          Ctl3D = False
          Enabled = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          NumbersOnly = True
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 32
          Visible = False
          OnExit = edtDetailBuyRateExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
      end
      object Detail2Panel: TPanel
        Left = 2
        Top = 383
        Width = 929
        Height = 223
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 1
        object Label22: TLabel
          Left = 0
          Top = 0
          Width = 929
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
          ExplicitWidth = 645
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
          Top = 158
          Width = 100
          Height = 55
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
        object Label19: TLabel
          Left = 622
          Top = 80
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51452#47928#51648#51216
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
          Left = 16
          Top = 106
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
          Left = 319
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
        object Label24: TLabel
          Left = 16
          Top = 132
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #48176#48376#52376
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
        object Label25: TLabel
          Left = 319
          Top = 132
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #48176#49569#52376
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
          Left = 622
          Top = 54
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
        object Label41: TLabel
          Left = 16
          Top = 80
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #47588#51077#50984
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
        object Label45: TLabel
          Left = 319
          Top = 80
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #51452#47928#48169#48277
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
          Left = 319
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
        object Label47: TLabel
          Left = 173
          Top = 85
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
        object Label28: TLabel
          Left = 622
          Top = 106
          Width = 100
          Height = 21
          Alignment = taCenter
          AutoSize = False
          Caption = #44228#50557#44592#44036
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
          Left = 819
          Top = 112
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
        object edtDetailBranchName: TEdit
          Left = 118
          Top = 28
          Width = 185
          Height = 21
          AutoSize = False
          Color = clInfoBk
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
          ReadOnly = True
          TabOrder = 3
          OnKeyDown = FormKeyDown
        end
        object edtDetailManager: TEdit
          Left = 421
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
          TabOrder = 4
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailTransName: TEdit
          Left = 118
          Top = 132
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
          TabOrder = 17
          OnExit = edtDetailTransNameExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailTransBackName: TEdit
          Left = 421
          Top = 132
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
          TabOrder = 18
          OnExit = edtDetailTransBackNameExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailEmail: TEdit
          Left = 118
          Top = 106
          Width = 427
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
          TabOrder = 14
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailTel1: TEdit
          Left = 118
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
          TabOrder = 8
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailTel2: TEdit
          Left = 421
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
          TabOrder = 9
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailFax: TEdit
          Left = 724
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
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 10
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailBuyRate: TEdit
          Left = 118
          Top = 80
          Width = 50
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
          TabOrder = 11
          OnExit = edtDetailBuyRateExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object cmbbxDetailSendWay: TComboBox
          Left = 421
          Top = 80
          Width = 125
          Height = 21
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ItemIndex = 0
          ParentFont = False
          TabOrder = 12
          Text = #54057#49828#51452#47928
          OnKeyPress = edtFindTextKeyPress
          Items.Strings = (
            #54057#49828#51452#47928
            #47700#51068#51452#47928)
        end
        object cmbbxDetailOrderBranch: TComboBox
          Left = 724
          Top = 80
          Width = 185
          Height = 21
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentFont = False
          TabOrder = 13
          OnKeyPress = edtFindTextKeyPress
        end
        object chkbxDetailTel1All: TCheckBox
          Left = 247
          Top = 56
          Width = 53
          Height = 17
          Caption = #51204#51648#51216
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnKeyPress = edtFindTextKeyPress
        end
        object chkbxDetailFaxAll: TCheckBox
          Left = 853
          Top = 56
          Width = 53
          Height = 17
          Caption = #51204#51648#51216
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnKeyPress = edtFindTextKeyPress
        end
        object chkbxDetailTel2All: TCheckBox
          Left = 550
          Top = 56
          Width = 53
          Height = 17
          Caption = #51204#51648#51216
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailTransCode: TEdit
          Left = 629
          Top = 133
          Width = 70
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
          ReadOnly = True
          TabOrder = 19
          Visible = False
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailTransBackCode: TEdit
          Left = 705
          Top = 131
          Width = 70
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
          ReadOnly = True
          TabOrder = 20
          Visible = False
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object chkbxDirect: TCheckBox
          Left = 633
          Top = 30
          Width = 80
          Height = 17
          Caption = #51649#44144#47000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
          OnKeyPress = edtFindTextKeyPress
        end
        object chkbxBizStop: TCheckBox
          Left = 727
          Top = 30
          Width = 80
          Height = 17
          Caption = #44144#47000#51333#47308
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 6
          OnKeyPress = edtFindTextKeyPress
        end
        object edtDetailMemo: TMemo
          Left = 118
          Top = 158
          Width = 729
          Height = 55
          TabOrder = 21
          OnKeyDown = FormKeyDown
        end
        object chkbxReturn: TCheckBox
          Left = 823
          Top = 30
          Width = 80
          Height = 16
          Caption = #48152#54408#48520#44032
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
          OnKeyPress = edtFindTextKeyPress
        end
        object dtpScmFromDate: TDateTimePicker
          Left = 724
          Top = 106
          Width = 90
          Height = 21
          Date = 45229.000000000000000000
          Time = 0.259989837963075800
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          TabOrder = 15
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
        object dtpScmToDate: TDateTimePicker
          Left = 832
          Top = 106
          Width = 90
          Height = 21
          Date = 45229.000000000000000000
          Time = 0.259989837963075800
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = []
          ParentFont = False
          TabOrder = 16
          OnKeyDown = FormKeyDown
          OnKeyPress = edtFindTextKeyPress
        end
      end
    end
  end
  object LMDSimplePanel3: TLMDSimplePanel
    Left = 0
    Top = 662
    Width = 1476
    Height = 133
    Hint = ''
    Align = alBottom
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 2
    Bevel.Mode = bmCustom
    TabOrder = 4
    object grdDetail: TAdvStringGrid
      Left = 2
      Top = 2
      Width = 1472
      Height = 129
      Cursor = crDefault
      Align = alClient
      ColCount = 12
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
      HoverRowCells = [hcNormal, hcSelected]
      OnGetAlignment = grdDetailGetAlignment
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        #51648#51216#47749
        #51204#54868#48264#54840'1'
        #51204#54868#48264#54840'2'
        #54057#49828#48264#54840
        #51649#44144#47000
        #48152#54408#48520#44032
        #44144#47000#51333#47308
        #51452#44144#47000#50976#54805
        #47588#51077#50984
        #48176#48376#52376
        #48176#49569#52376
        #48708#44256)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 11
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
      FixedColWidth = 153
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
      SearchFooter.ShowClose = False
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
        153
        114
        112
        113
        47
        60
        60
        73
        47
        144
        128
        419)
      RowHeights = (
        22
        22)
    end
  end
  object grdExcel: TAdvStringGrid
    Left = 20
    Top = 271
    Width = 505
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
    TabOrder = 5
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
    Left = 164
    Top = 492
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
          Left = 623.244094488189100000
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
          Left = 921.070866141732400000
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
    Left = 103
    Top = 493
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

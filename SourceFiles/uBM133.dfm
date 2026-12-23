object BM133: TBM133
  Left = 0
  Top = 0
  Caption = #48176#48376'('#49569')'#52376#44288#47532' (BM133.T.1007)'
  ClientHeight = 768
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
  OnCreate = FormCreate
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
    Top = 716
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
    Top = 38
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
    Height = 35
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 7
      Top = 8
      Width = 145
      Height = 20
      Caption = #8857#48176#48376'('#49569')'#52376#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object lblBranchName: TLabel
      Left = 480
      Top = 11
      Width = 109
      Height = 15
      Alignment = taRightJustify
      Caption = 'lblBranchName'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cmbbxSelectKind: TComboBox
      Left = 596
      Top = 8
      Width = 100
      Height = 20
      BevelInner = bvNone
      BevelOuter = bvNone
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnChange = cmbbxSelectKindChange
      OnKeyPress = edtFindTextKeyPress
      Items.Strings = (
        #48176#48376'('#49569')'#52376#47749)
    end
    object edtFindText: TEdit
      Left = 702
      Top = 8
      Width = 121
      Height = 20
      AutoSize = False
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnKeyPress = edtFindTextKeyPress
    end
    object btnFind: TButton
      Left = 829
      Top = 5
      Width = 75
      Height = 25
      Caption = #44160#49353
      TabOrder = 2
      OnClick = btnFindClick
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 41
    Width = 441
    Height = 675
    Hint = ''
    Align = alLeft
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    Color = clSilver
    TabOrder = 1
    ExplicitHeight = 523
    object Label2: TLabel
      Left = 3
      Top = 3
      Width = 435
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
    end
    object lblBizCount: TLabel
      Left = 16
      Top = 653
      Width = 92
      Height = 12
      Caption = #48176#48376'('#49569')'#52376#49688' : '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grdMain: TAdvStringGrid
      Left = 8
      Top = 27
      Width = 426
      Height = 613
      Cursor = crDefault
      ColCount = 7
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
        'No'
        #53076#46300
        #48176#48376'('#49569')'#52376#47749
        #45812#45817#51088
        #51204#54868#48264#54840
        #49688#51221
        #49325#51228)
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
      FixedColWidth = 30
      FixedRowHeight = 22
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -12
      FixedFont.Name = #44404#47548
      FixedFont.Style = [fsBold]
      Flat = True
      FloatFormat = '%.n'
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
      SortSettings.Show = True
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        30
        34
        100
        85
        88
        34
        53)
      RowHeights = (
        22
        22)
      object ManagePanel: TLMDSimplePanel
        Left = 58
        Top = 241
        Width = 277
        Height = 184
        Hint = ''
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 5
        Bevel.Mode = bmCustom
        TabOrder = 1
        object Label10: TLabel
          Left = 5
          Top = 5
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
        object lblManageLabel: TLabel
          Left = 5
          Top = 8
          Width = 267
          Height = 20
          Align = alTop
          Alignment = taCenter
          AutoSize = False
          Caption = #48176' '#48376' '#52376' '#44288' '#47532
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
        end
        object Label12: TLabel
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
        object Label13: TLabel
          Left = 24
          Top = 44
          Width = 70
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #53076#46300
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
          Left = 24
          Top = 70
          Width = 70
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #48176#48376#52376#47749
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
        object Label15: TLabel
          Left = 24
          Top = 124
          Width = 70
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
        object Label18: TLabel
          Left = 24
          Top = 97
          Width = 70
          Height = 18
          Alignment = taCenter
          AutoSize = False
          Caption = #45812#45817#51088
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
        object edtMainTransCode: TEdit
          Left = 95
          Top = 44
          Width = 160
          Height = 18
          Color = clInfoBk
          Ctl3D = False
          ImeName = 'Microsoft IME 2010'
          MaxLength = 50
          ParentCtl3D = False
          ReadOnly = True
          TabOrder = 0
        end
        object edtmainTransName: TEdit
          Left = 95
          Top = 70
          Width = 160
          Height = 18
          Ctl3D = False
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          MaxLength = 50
          ParentCtl3D = False
          TabOrder = 1
          OnKeyPress = edtFindTextKeyPress
        end
        object Panel3: TPanel
          Left = 5
          Top = 154
          Width = 267
          Height = 25
          Align = alBottom
          BevelOuter = bvNone
          Color = 9211020
          ParentBackground = False
          TabOrder = 4
          object btnRegist: TButton
            Left = 144
            Top = 2
            Width = 55
            Height = 21
            Caption = #46321#47197
            TabOrder = 0
            OnClick = btnRegistClick
          end
          object btnCancel: TButton
            Left = 205
            Top = 2
            Width = 55
            Height = 21
            Caption = #52712#49548
            TabOrder = 1
            OnClick = btnCancelClick
          end
        end
        object edtMainManager: TEdit
          Left = 95
          Top = 97
          Width = 160
          Height = 18
          Ctl3D = False
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          MaxLength = 50
          ParentCtl3D = False
          TabOrder = 2
          OnKeyPress = edtFindTextKeyPress
        end
        object edtMainTel: TEdit
          Left = 95
          Top = 124
          Width = 160
          Height = 18
          Ctl3D = False
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          MaxLength = 50
          ParentCtl3D = False
          TabOrder = 3
          OnKeyPress = edtFindTextKeyPress
        end
      end
    end
    object btnAddTrans: TButton
      Left = 333
      Top = 646
      Width = 101
      Height = 25
      Caption = #52628#44032#46321#47197
      TabOrder = 1
      OnClick = btnAddTransClick
    end
  end
  object DetailPanel: TLMDSimplePanel
    Left = 441
    Top = 41
    Width = 489
    Height = 675
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 2
    ExplicitHeight = 523
    object Label4: TLabel
      Left = 3
      Top = 3
      Width = 483
      Height = 18
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#48176#48376#47588#51077#52376' '#47785#47197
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
    object Detail1Panel: TPanel
      Left = 3
      Top = 21
      Width = 483
      Height = 331
      Align = alClient
      BevelOuter = bvNone
      Color = clSilver
      ParentBackground = False
      TabOrder = 0
      ExplicitHeight = 328
      object grdDetail1: TAdvStringGrid
        Left = 2
        Top = 6
        Width = 478
        Height = 319
        Cursor = crDefault
        ColCount = 6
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
        OnGetAlignment = grdMainGetAlignment
        OnGetFormat = grdMainGetFormat
        OnButtonClick = grdDetail1ButtonClick
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          'No'
          #53076#46300
          #47588#51077#52376#47749
          #45812#45817#51088#47749
          #51204#54868#48264#54840
          #49688#51221)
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
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = #44404#47548
        FixedFont.Style = [fsBold]
        Flat = True
        FloatFormat = '%.n'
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
        SortSettings.Show = True
        VAlignment = vtaCenter
        Version = '8.2.4.1'
        WordWrap = False
        ColWidths = (
          35
          51
          162
          85
          85
          58)
        RowHeights = (
          22
          22)
        object TransPanel: TLMDSimplePanel
          Left = 94
          Top = 61
          Width = 277
          Height = 131
          Hint = ''
          Bevel.BorderColor = clAppWorkSpace
          Bevel.BorderWidth = 5
          Bevel.Mode = bmCustom
          TabOrder = 1
          object Label24: TLabel
            Left = 5
            Top = 5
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
          object MainBizCaption: TLabel
            Left = 5
            Top = 8
            Width = 267
            Height = 20
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = #48176' '#48376' '#52376' '#49688' '#51221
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
          end
          object Label27: TLabel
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
          object Label28: TLabel
            Left = 23
            Top = 43
            Width = 70
            Height = 18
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
          object Label29: TLabel
            Left = 23
            Top = 71
            Width = 70
            Height = 18
            Alignment = taCenter
            AutoSize = False
            Caption = #48176#48376#52376#47749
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
          object edtDetailBizName1: TEdit
            Left = 95
            Top = 43
            Width = 160
            Height = 18
            Ctl3D = False
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 0
          end
          object edtDetailTransName1: TEdit
            Left = 95
            Top = 71
            Width = 160
            Height = 18
            Ctl3D = False
            ImeMode = imSHanguel
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            TabOrder = 1
            OnExit = edtDetailTransName1Exit
            OnKeyPress = edtDetailTransName1KeyPress
          end
          object Panel1: TPanel
            Left = 5
            Top = 101
            Width = 267
            Height = 25
            Align = alBottom
            BevelOuter = bvNone
            Color = 9211020
            ParentBackground = False
            TabOrder = 2
            object btnTransModify: TButton
              Left = 144
              Top = 2
              Width = 55
              Height = 21
              Caption = #49688#51221
              TabOrder = 0
              OnClick = btnTransModifyClick
            end
            object btnTransCancel: TButton
              Left = 205
              Top = 2
              Width = 55
              Height = 21
              Caption = #52712#49548
              TabOrder = 1
              OnClick = btnTransCancelClick
            end
          end
          object edtDetailBizCode1: TEdit
            Left = 51
            Top = 103
            Width = 22
            Height = 18
            Ctl3D = False
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 3
            Visible = False
          end
          object edtDetailTransCode1: TEdit
            Left = 95
            Top = 103
            Width = 18
            Height = 18
            Ctl3D = False
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 4
            Visible = False
          end
        end
      end
    end
    object Detail2Panel: TPanel
      Left = 3
      Top = 352
      Width = 483
      Height = 320
      Align = alBottom
      BevelOuter = bvNone
      Color = clSilver
      ParentBackground = False
      TabOrder = 1
      object Label22: TLabel
        Left = 0
        Top = 0
        Width = 483
        Height = 18
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' '#48176#49569#47588#51077#52376' '#47785#47197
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
        ExplicitTop = -1
      end
      object grdDetail2: TAdvStringGrid
        Left = 2
        Top = 22
        Width = 478
        Height = 295
        Cursor = crDefault
        ColCount = 6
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
        OnGetAlignment = grdMainGetAlignment
        OnGetFormat = grdMainGetFormat
        OnButtonClick = grdDetail2ButtonClick
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          'No'
          #53076#46300
          #47588#51077#52376#47749
          #45812#45817#51088#47749
          #51204#54868#48264#54840
          #49688#51221)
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
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = #44404#47548
        FixedFont.Style = [fsBold]
        Flat = True
        FloatFormat = '%.n'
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
        SortSettings.Show = True
        VAlignment = vtaCenter
        Version = '8.2.4.1'
        WordWrap = False
        ColWidths = (
          35
          51
          162
          85
          85
          58)
        RowHeights = (
          22
          22)
        object TransBackPanel: TLMDSimplePanel
          Left = 94
          Top = 61
          Width = 277
          Height = 131
          Hint = ''
          Bevel.BorderColor = clAppWorkSpace
          Bevel.BorderWidth = 5
          Bevel.Mode = bmCustom
          TabOrder = 1
          object Label3: TLabel
            Left = 5
            Top = 5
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
          object Label6: TLabel
            Left = 5
            Top = 8
            Width = 267
            Height = 20
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = #48176' '#49569' '#52376' '#49688' '#51221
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
          end
          object Label7: TLabel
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
          object Label8: TLabel
            Left = 23
            Top = 43
            Width = 70
            Height = 18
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
          object Label9: TLabel
            Left = 23
            Top = 71
            Width = 70
            Height = 18
            Alignment = taCenter
            AutoSize = False
            Caption = #48176#49569#52376#47749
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
          object edtDetailBizName2: TEdit
            Left = 95
            Top = 43
            Width = 160
            Height = 18
            Ctl3D = False
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 0
          end
          object edtDetailTransName2: TEdit
            Left = 95
            Top = 71
            Width = 160
            Height = 18
            Ctl3D = False
            ImeMode = imSHanguel
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            TabOrder = 1
            OnExit = edtDetailTransName2Exit
            OnKeyPress = edtDetailTransName2KeyPress
          end
          object Panel2: TPanel
            Left = 5
            Top = 101
            Width = 267
            Height = 25
            Align = alBottom
            BevelOuter = bvNone
            Color = 9211020
            ParentBackground = False
            TabOrder = 2
            object btnTransBackModify: TButton
              Left = 143
              Top = 2
              Width = 55
              Height = 21
              Caption = #49688#51221
              TabOrder = 0
              OnClick = btnTransBackModifyClick
            end
            object btnTransBackCancel: TButton
              Left = 204
              Top = 2
              Width = 55
              Height = 21
              Caption = #52712#49548
              TabOrder = 1
              OnClick = btnTransBackCancelClick
            end
          end
          object edtDetailBizCode2: TEdit
            Left = 51
            Top = 103
            Width = 22
            Height = 18
            Ctl3D = False
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 3
            Visible = False
          end
          object edtDetailTransCode2: TEdit
            Left = 95
            Top = 103
            Width = 18
            Height = 18
            Ctl3D = False
            ImeName = 'Microsoft IME 2010'
            MaxLength = 50
            ParentCtl3D = False
            ReadOnly = True
            TabOrder = 4
            Visible = False
          end
        end
      end
    end
    object cmbbxDetailBranch: TComboBox
      Left = 283
      Top = 0
      Width = 200
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 2
      OnChange = cmbbxDetailBranchChange
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 749
    Width = 930
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
    ExplicitTop = 597
  end
  object Panel4: TPanel
    Left = 0
    Top = 719
    Width = 930
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 4
    ExplicitTop = 567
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
      TabOrder = 0
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPrint: TLMDButton
      Left = 6
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #52636#47141
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
end

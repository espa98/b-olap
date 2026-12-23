object BM110: TBM110
  Left = 0
  Top = 0
  Caption = #51648#51216#44288#47532' (BM110.T.1001)'
  ClientHeight = 785
  ClientWidth = 1107
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #47569#51008' '#44256#46357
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
  TextHeight = 17
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1107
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
    Top = 31
    Width = 1107
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 30
    ExplicitWidth = 918
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1107
    Height = 28
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    TabOrder = 0
    object Label1: TLabel
      Left = 0
      Top = 0
      Width = 1107
      Height = 28
      Align = alClient
      Caption = '  '#8857#51648#51216' '#48143' '#48512#49436#44288#47532
      Color = 8224125
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitWidth = 184
      ExplicitHeight = 20
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 34
    Width = 565
    Height = 732
    Hint = ''
    Align = alLeft
    Bevel.Mode = bmCustom
    TabOrder = 1
    object LMDSimplePanel4: TLMDSimplePanel
      Left = 0
      Top = 0
      Width = 565
      Height = 436
      Hint = ''
      Align = alClient
      Bevel.BorderColor = clAppWorkSpace
      Bevel.BorderWidth = 5
      Bevel.Mode = bmCustom
      Color = clSilver
      TabOrder = 0
      object Label2: TLabel
        Left = 5
        Top = 5
        Width = 555
        Height = 25
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' '#51648#51216#47785#47197
        Color = 9211020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label42: TLabel
        Left = 5
        Top = 30
        Width = 555
        Height = 5
        Align = alTop
        AutoSize = False
        Color = clAppWorkSpace
        ParentColor = False
        ExplicitTop = 23
      end
      object grdBranch: TAdvStringGrid
        Left = 5
        Top = 35
        Width = 555
        Height = 396
        Cursor = crDefault
        Align = alClient
        ColCount = 4
        Ctl3D = False
        DefaultRowHeight = 30
        DrawingStyle = gdsClassic
        FixedColor = clSilver
        FixedCols = 0
        RowCount = 2
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
        ParentCtl3D = False
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
        OnKeyDown = FormKeyDown
        HoverRowCells = [hcNormal, hcSelected]
        OnGetAlignment = grdBranchGetAlignment
        OnRowChanging = grdBranchRowChanging
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          'No'
          #51648#51216#53076#46300
          #51648#51216#47749
          #45236#48512#47749#52845)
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
        FixedColWidth = 46
        FixedRowHeight = 30
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -13
        FixedFont.Name = #47569#51008' '#44256#46357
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
          46
          84
          243
          180)
        RowHeights = (
          30
          30)
      end
    end
    object LMDSimplePanel5: TLMDSimplePanel
      Left = 0
      Top = 436
      Width = 565
      Height = 296
      Hint = ''
      Align = alBottom
      Bevel.BorderColor = clAppWorkSpace
      Bevel.BorderWidth = 5
      Bevel.Mode = bmCustom
      Color = clSilver
      TabOrder = 1
      object Label3: TLabel
        Left = 5
        Top = 5
        Width = 555
        Height = 25
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' '#48512#49436#51221#48372
        Color = 9211020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label43: TLabel
        Left = 5
        Top = 256
        Width = 555
        Height = 5
        Align = alBottom
        AutoSize = False
        ExplicitLeft = 6
        ExplicitTop = 25
        ExplicitWidth = 559
      end
      object Label44: TLabel
        Left = 5
        Top = 30
        Width = 555
        Height = 5
        Align = alTop
        AutoSize = False
        ExplicitLeft = 9
        ExplicitTop = 27
      end
      object grdDepart: TAdvStringGrid
        Left = 5
        Top = 35
        Width = 555
        Height = 221
        Cursor = crDefault
        Align = alClient
        Ctl3D = False
        DefaultRowHeight = 30
        DrawingStyle = gdsClassic
        FixedColor = clSilver
        FixedCols = 0
        RowCount = 2
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect]
        ParentCtl3D = False
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
        OnKeyDown = FormKeyDown
        HoverRowCells = [hcNormal, hcSelected]
        OnGetAlignment = grdBranchGetAlignment
        OnButtonClick = grdDepartButtonClick
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          'No'
          #48512#49436#53076#46300
          #48512#49436#47749
          #49688#51221
          #49325#51228)
        ColumnSize.Stretch = True
        ColumnSize.StretchColumn = 4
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
        FixedColWidth = 41
        FixedRowHeight = 30
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -15
        FixedFont.Name = #47569#51008' '#44256#46357
        FixedFont.Style = [fsBold]
        Flat = True
        FloatFormat = '%.2f'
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
          41
          83
          285
          67
          77)
        RowHeights = (
          30
          30)
      end
      object Panel6: TPanel
        Left = 5
        Top = 261
        Width = 555
        Height = 30
        Align = alBottom
        BevelOuter = bvNone
        Color = 9211020
        ParentBackground = False
        TabOrder = 1
        object btnDepartAdd: TLMDButton
          Left = 458
          Top = 2
          Width = 100
          Height = 28
          Hint = ''
          Caption = #48512#49436#52628#44032
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnDepartAddClick
          ButtonStyle = ubsFlat
          Color = 5131854
          ParentColor = False
        end
      end
    end
  end
  object LMDSimplePanel3: TLMDSimplePanel
    Left = 565
    Top = 34
    Width = 542
    Height = 732
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    TabOrder = 2
    object Label4: TLabel
      Left = 5
      Top = 5
      Width = 532
      Height = 25
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#51648#51216#51221#48372
      Color = 9211020
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitLeft = 3
      ExplicitTop = 3
      ExplicitWidth = 536
    end
    object Label46: TLabel
      Left = 5
      Top = 431
      Width = 532
      Height = 10
      Align = alBottom
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitTop = 432
    end
    object Label45: TLabel
      Left = 5
      Top = 30
      Width = 532
      Height = 5
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = 9
      ExplicitTop = 34
    end
    object Label47: TLabel
      Left = 5
      Top = 692
      Width = 532
      Height = 5
      Align = alBottom
      AutoSize = False
      Color = clAppWorkSpace
      ParentColor = False
      Transparent = False
      ExplicitLeft = -15
      ExplicitTop = 698
    end
    object Panel2: TPanel
      Left = 5
      Top = 35
      Width = 532
      Height = 396
      Align = alClient
      BevelOuter = bvNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label6: TLabel
        Left = 43
        Top = 13
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #44396#48516
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label7: TLabel
        Left = 43
        Top = 44
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #51648#51216#47749
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label8: TLabel
        Left = 43
        Top = 106
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #49324#50629#51088#48264#54840
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label9: TLabel
        Left = 43
        Top = 137
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #45824#54364#51088
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label10: TLabel
        Left = 43
        Top = 168
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #50864#54200#48264#54840
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label11: TLabel
        Left = 43
        Top = 200
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #51452#49548
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label12: TLabel
        Left = 43
        Top = 231
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #52629#50557#51452#49548
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label13: TLabel
        Left = 43
        Top = 262
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #50629#53468
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label14: TLabel
        Left = 43
        Top = 294
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #51333#47785
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label15: TLabel
        Left = 43
        Top = 325
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #51204#54868#48264#54840
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label16: TLabel
        Left = 43
        Top = 357
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #54057#49828#48264#54840
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object sbtnPostFind: TSpeedButton
        Left = 209
        Top = 169
        Width = 57
        Height = 28
        Caption = #44160#49353
        OnClick = sbtnPostFindClick
      end
      object Label33: TLabel
        Left = 43
        Top = 76
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #45236#48512#47749#52845
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object cmbbxBranchKind: TComboBox
        Left = 147
        Top = 14
        Width = 135
        Height = 28
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        ParentCtl3D = False
        TabOrder = 0
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
        Items.Strings = (
          #46020#47588#51216
          #51649#50689#51216
          #44396#45236#49436#51216
          #45824#47532#51216
          #48513#52852#54168)
      end
      object edtBranchName: TEdit
        Left = 147
        Top = 46
        Width = 250
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 50
        ParentCtl3D = False
        TabOrder = 1
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtCeo: TEdit
        Left = 147
        Top = 138
        Width = 150
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 20
        ParentCtl3D = False
        TabOrder = 4
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtAddress: TEdit
        Left = 147
        Top = 201
        Width = 370
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 80
        ParentCtl3D = False
        TabOrder = 6
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtShortAddress: TEdit
        Left = 147
        Top = 232
        Width = 370
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 46
        ParentCtl3D = False
        TabOrder = 7
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtCategory: TEdit
        Left = 147
        Top = 263
        Width = 250
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 40
        ParentCtl3D = False
        TabOrder = 8
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtItem: TEdit
        Left = 147
        Top = 294
        Width = 250
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 40
        ParentCtl3D = False
        TabOrder = 9
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtPhone: TEdit
        Left = 147
        Top = 326
        Width = 150
        Height = 26
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        MaxLength = 15
        ParentCtl3D = False
        TabOrder = 10
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtFax: TEdit
        Left = 147
        Top = 358
        Width = 150
        Height = 26
        Ctl3D = False
        ImeName = 'Microsoft IME 2010'
        MaxLength = 13
        ParentCtl3D = False
        TabOrder = 11
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtBizNo: TMaskEdit
        Left = 147
        Top = 106
        Width = 134
        Height = 26
        Alignment = taCenter
        Ctl3D = False
        EditMask = '999-99-99999;0;_'
        ImeName = 'Microsoft IME 2010'
        MaxLength = 12
        ParentCtl3D = False
        TabOrder = 3
        Text = ''
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtPostCode: TMaskEdit
        Left = 147
        Top = 169
        Width = 62
        Height = 28
        ImeName = 'Microsoft IME 2010'
        TabOrder = 5
        Text = ''
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtBranchNickName: TEdit
        Left = 147
        Top = 76
        Width = 180
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 30
        ParentCtl3D = False
        TabOrder = 2
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
    end
    object Panel3: TPanel
      Left = 5
      Top = 441
      Width = 532
      Height = 251
      Align = alBottom
      BevelOuter = bvNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object Label17: TLabel
        Left = 43
        Top = 58
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #47672#47551#47568'1'
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label18: TLabel
        Left = 43
        Top = 89
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #47672#47551#47568'2'
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label19: TLabel
        Left = 43
        Top = 130
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #44844#47551#47568'1'
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label20: TLabel
        Left = 43
        Top = 162
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #44844#47551#47568'2'
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label21: TLabel
        Left = 43
        Top = 194
        Width = 100
        Height = 26
        Alignment = taCenter
        AutoSize = False
        Caption = #44844#47551#47568'3'
        Color = 10059111
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
      end
      object Label22: TLabel
        Left = 0
        Top = 0
        Width = 532
        Height = 25
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' POS '#50689#49688#51613' '#47928#44396' '#51221#48372
        Color = 9211020
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        Layout = tlCenter
        ExplicitLeft = 1
        ExplicitTop = -20
      end
      object Label49: TLabel
        Left = 0
        Top = 25
        Width = 532
        Height = 5
        Align = alTop
        AutoSize = False
        Color = clAppWorkSpace
        ParentColor = False
        Transparent = False
        ExplicitLeft = 1
        ExplicitTop = 460
      end
      object edtPosHeader1: TEdit
        Left = 147
        Top = 59
        Width = 330
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 42
        ParentCtl3D = False
        TabOrder = 0
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtPosHeader2: TEdit
        Left = 147
        Top = 90
        Width = 330
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 42
        ParentCtl3D = False
        TabOrder = 1
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtPosFooter1: TEdit
        Left = 147
        Top = 131
        Width = 330
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 42
        ParentCtl3D = False
        TabOrder = 2
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtPosFooter2: TEdit
        Left = 147
        Top = 163
        Width = 330
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 42
        ParentCtl3D = False
        TabOrder = 3
        OnKeyDown = FormKeyDown
        OnKeyPress = edtBranchNameKeyPress
      end
      object edtPosFooter3: TEdit
        Left = 147
        Top = 195
        Width = 330
        Height = 26
        Ctl3D = False
        ImeMode = imSHanguel
        ImeName = 'Microsoft IME 2010'
        MaxLength = 42
        ParentCtl3D = False
        TabOrder = 4
        OnKeyDown = FormKeyDown
      end
    end
    object Panel4: TPanel
      Left = 5
      Top = 697
      Width = 532
      Height = 30
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 2
      object btnManageFooter: TSpeedButton
        Left = 4
        Top = 1
        Width = 29
        Height = 27
        Caption = '...'
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnManageFooterClick
      end
      object btnBranchRegist: TLMDButton
        Left = 128
        Top = 2
        Width = 100
        Height = 28
        Hint = ''
        Caption = #46321#47197'(F8)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnBranchRegistClick
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object btnBranchModify: TLMDButton
        Left = 229
        Top = 2
        Width = 100
        Height = 28
        Hint = ''
        Caption = #49688#51221'(F9)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnBranchModifyClick
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object btnBranchCancel: TLMDButton
        Left = 330
        Top = 2
        Width = 100
        Height = 28
        Hint = ''
        Caption = #52712#49548'(F7)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = btnBranchCancelClick
        ButtonStyle = ubsFlat
        Color = 5131854
        ParentColor = False
      end
      object btnClose: TLMDButton
        Left = 431
        Top = 2
        Width = 100
        Height = 28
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
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 766
    Width = 1107
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
  end
  object DepartPanel: TLMDSimplePanel
    Left = 95
    Top = 548
    Width = 338
    Height = 153
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #47569#51008' '#44256#46357
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object Label24: TLabel
      Left = 5
      Top = 5
      Width = 328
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
    object DepartCaption: TLabel
      Left = 5
      Top = 8
      Width = 328
      Height = 25
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #48512' '#49436' '#46321' '#47197
      Color = 8224125
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label27: TLabel
      Left = 5
      Top = 33
      Width = 328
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
    object Label28: TLabel
      Left = 26
      Top = 49
      Width = 80
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #48512#49436#53076#46300
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label29: TLabel
      Left = 26
      Top = 84
      Width = 80
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #48512' '#49436' '#47749
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object edtDepartCode: TEdit
      Left = 109
      Top = 49
      Width = 210
      Height = 26
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 0
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtDepartName: TEdit
      Left = 109
      Top = 84
      Width = 210
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 1
      OnKeyPress = edtBranchNameKeyPress
    end
    object Panel1: TPanel
      Left = 5
      Top = 123
      Width = 328
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 2
      object btnDepartRegist: TButton
        Left = 163
        Top = 1
        Width = 80
        Height = 23
        Caption = #46321#47197
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnDepartRegistClick
      end
      object btnDepartCancel: TButton
        Left = 244
        Top = 1
        Width = 80
        Height = 23
        Caption = #52712#49548
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnDepartCancelClick
      end
    end
  end
  object FooterPanel: TLMDSimplePanel
    Left = -489
    Top = 64
    Width = 506
    Height = 656
    Hint = ''
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 5
    Bevel.Mode = bmCustom
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #47569#51008' '#44256#46357
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    object Label25: TLabel
      Left = 5
      Top = 5
      Width = 496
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
    object Label30: TLabel
      Left = 5
      Top = 8
      Width = 496
      Height = 25
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = #44288#47532#51088' '#47928#44396#44288#47532
      Color = 8224125
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label31: TLabel
      Left = 5
      Top = 33
      Width = 496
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
    object Label32: TLabel
      Left = 35
      Top = 43
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' A'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label26: TLabel
      Left = 35
      Top = 70
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' B'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label35: TLabel
      Left = 35
      Top = 99
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' C'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label36: TLabel
      Left = 35
      Top = 128
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' D'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label37: TLabel
      Left = 35
      Top = 157
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' E'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label38: TLabel
      Left = 35
      Top = 188
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' F'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label39: TLabel
      Left = 35
      Top = 216
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' G'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label40: TLabel
      Left = 35
      Top = 245
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568' H'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label41: TLabel
      Left = 35
      Top = 274
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #47672#47551#47568'I'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label48: TLabel
      Left = 35
      Top = 303
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label50: TLabel
      Left = 35
      Top = 334
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' A'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label51: TLabel
      Left = 35
      Top = 362
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' B'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label52: TLabel
      Left = 35
      Top = 391
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' C'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label53: TLabel
      Left = 35
      Top = 420
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' D'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label54: TLabel
      Left = 35
      Top = 449
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' E'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label55: TLabel
      Left = 35
      Top = 478
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' F'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label56: TLabel
      Left = 35
      Top = 506
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' G'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label57: TLabel
      Left = 35
      Top = 535
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' H'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label58: TLabel
      Left = 35
      Top = 564
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' I'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object Label59: TLabel
      Left = 35
      Top = 593
      Width = 100
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = #44844#47551#47568' J'
      Color = 10059111
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
    end
    object edtHeaderA: TEdit
      Left = 139
      Top = 42
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 0
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderB: TEdit
      Left = 139
      Top = 70
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 1
      OnKeyPress = edtBranchNameKeyPress
    end
    object Panel5: TPanel
      Left = 5
      Top = 626
      Width = 496
      Height = 25
      Align = alBottom
      BevelOuter = bvNone
      Color = 9211020
      ParentBackground = False
      TabOrder = 5
      object btnFooterRegist: TButton
        Left = 263
        Top = 1
        Width = 100
        Height = 23
        Caption = #46321#47197
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnFooterRegistClick
      end
      object btnFooterCancel: TButton
        Left = 366
        Top = 1
        Width = 100
        Height = 23
        Caption = #52712#49548
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnFooterCancelClick
      end
    end
    object edtHeaderC: TEdit
      Left = 139
      Top = 99
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 2
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderD: TEdit
      Left = 139
      Top = 128
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 3
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderE: TEdit
      Left = 139
      Top = 157
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 4
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderF: TEdit
      Left = 139
      Top = 188
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 6
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderG: TEdit
      Left = 139
      Top = 216
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 7
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderH: TEdit
      Left = 139
      Top = 245
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 8
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderI: TEdit
      Left = 139
      Top = 274
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 9
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtHeaderJ: TEdit
      Left = 139
      Top = 303
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 10
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterA: TEdit
      Left = 139
      Top = 334
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 11
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterB: TEdit
      Left = 139
      Top = 362
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 12
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterC: TEdit
      Left = 139
      Top = 391
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 13
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterD: TEdit
      Left = 139
      Top = 420
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 14
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterE: TEdit
      Left = 139
      Top = 449
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 15
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterF: TEdit
      Left = 139
      Top = 478
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 16
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterG: TEdit
      Left = 139
      Top = 506
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 17
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterH: TEdit
      Left = 139
      Top = 535
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 18
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterI: TEdit
      Left = 139
      Top = 564
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 19
      OnKeyPress = edtBranchNameKeyPress
    end
    object edtFooterJ: TEdit
      Left = 139
      Top = 593
      Width = 330
      Height = 26
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      MaxLength = 50
      ParentCtl3D = False
      TabOrder = 20
      OnKeyPress = edtBranchNameKeyPress
    end
  end
end

object BM489: TBM489
  Left = 0
  Top = 0
  Caption = #44228#51340#44288#47532' (BM489.T.6289)'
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
    object btnFind: TLMDButton
      Left = 1078
      Top = 4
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
      TabOrder = 0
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
        Height = 35
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' '#44160#49353#47785#47197
        Color = 9211020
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
      object grdMain: TAdvStringGrid
        Left = 2
        Top = 37
        Width = 535
        Height = 472
        Cursor = crDefault
        Align = alClient
        ColCount = 4
        Ctl3D = False
        DefaultRowHeight = 24
        DrawingStyle = gdsClassic
        FixedColor = clSilver
        FixedCols = 0
        RowCount = 2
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
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #44228#51340#48264#54840
          #44228#51340#47749
          #51648#51216
          #48708#44256)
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
        FixedColWidth = 183
        FixedRowHeight = 24
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -13
        FixedFont.Name = #44404#47548
        FixedFont.Style = [fsBold]
        Flat = True
        FloatFormat = '%.0n'
        FloatingFooter.Color = clSilver
        HoverButtons.Buttons = <>
        HoverButtons.Position = hbLeftFromColumnLeft
        HTMLSettings.ImageFolder = 'images'
        HTMLSettings.ImageBaseName = 'img'
        Look = glSoft
        MouseActions.WheelAction = waScroll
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
        SelectionColor = clHighlight
        SelectionTextColor = clHighlightText
        ShowDesignHelper = False
        SortSettings.DefaultFormat = ssAutomatic
        SortSettings.Column = 1
        VAlignment = vtaCenter
        Version = '8.2.4.1'
        WordWrap = False
        ExplicitLeft = 0
        ExplicitTop = 36
        ColWidths = (
          183
          114
          86
          150)
        RowHeights = (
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
        Height = 35
        Align = alTop
        AutoSize = False
        Caption = '  '#9655' '#44592#48376#51221#48372
        Color = 9211020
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
      object Detail1Panel: TPanel
        Left = 2
        Top = 37
        Width = 645
        Height = 472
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
          Left = 28
          Top = 81
          Width = 100
          Height = 25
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
        object Label7: TLabel
          Left = 28
          Top = 124
          Width = 100
          Height = 27
          Alignment = taCenter
          AutoSize = False
          Caption = #51648#51216#44396#48516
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
          Left = 28
          Top = 168
          Width = 100
          Height = 25
          Alignment = taCenter
          AutoSize = False
          Caption = #44228' '#51340' '#47749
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
          Left = 28
          Top = 212
          Width = 100
          Height = 25
          Alignment = taCenter
          AutoSize = False
          Caption = #48708'    '#44256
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
        object Label3: TLabel
          Left = 28
          Top = 37
          Width = 100
          Height = 25
          Alignment = taCenter
          AutoSize = False
          Caption = #44228#51340#53076#46300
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
        object cmbBranchName: TComboBox
          Left = 134
          Top = 124
          Width = 331
          Height = 27
          BevelInner = bvNone
          BevelOuter = bvNone
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 2
          OnChange = cmbBranchNameChange
          OnKeyDown = FormKeyDown
          OnKeyPress = edtBankAccountKeyPress
          Items.Strings = (
            #46020#49436
            #51020#48152
            #47928#44396
            #51105#54868
            #44592#53440)
        end
        object edtBankAccount: TEdit
          Left = 134
          Top = 80
          Width = 250
          Height = 25
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 1
          OnKeyDown = FormKeyDown
          OnKeyPress = edtBankAccountKeyPress
        end
        object edtBankName: TEdit
          Left = 134
          Top = 167
          Width = 250
          Height = 25
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 3
          OnKeyDown = FormKeyDown
          OnKeyPress = edtBankAccountKeyPress
        end
        object edtBankRemark: TEdit
          Left = 134
          Top = 212
          Width = 491
          Height = 25
          AutoSize = False
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 4
          OnKeyDown = FormKeyDown
        end
        object edtBranchcode: TEdit
          Left = 471
          Top = 124
          Width = 60
          Height = 26
          AutoSize = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          Visible = False
        end
        object edtBankCode: TEdit
          Left = 134
          Top = 36
          Width = 250
          Height = 25
          Alignment = taCenter
          AutoSize = False
          Color = clInfoBk
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          ReadOnly = True
          TabOrder = 5
          OnKeyDown = FormKeyDown
          OnKeyPress = edtBankAccountKeyPress
        end
      end
    end
  end
end

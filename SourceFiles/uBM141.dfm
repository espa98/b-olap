object BM141: TBM141
  Left = 0
  Top = 0
  Caption = #48516#47448#44288#47532' (BM141.T.1201)'
  ClientHeight = 772
  ClientWidth = 1231
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = #47569#51008' '#44256#46357
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDesktopCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 20
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1231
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
    Top = 720
    Width = 1231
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
    Width = 1231
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 36
    ExplicitTop = 149
    ExplicitWidth = 930
  end
  object MainPageControl: TPageControl
    Left = 0
    Top = 41
    Width = 1231
    Height = 679
    ActivePage = LocateTabSheet
    Align = alClient
    TabOrder = 3
    OnChange = MainPageControlChange
    object OnCategoryTabSheet: TTabSheet
      Caption = '  '#45236#50857#48516#47448#44288#47532'  '
      object Oncate1Panel: TLMDSimplePanel
        Left = 0
        Top = 0
        Width = 541
        Height = 644
        Hint = ''
        Align = alLeft
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Color = clSilver
        TabOrder = 0
        object Label2: TLabel
          Left = 3
          Top = 3
          Width = 535
          Height = 25
          Align = alTop
          AutoSize = False
          Caption = '  '#9655' '#45824#48516#47448' '#44160#49353#47785#47197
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
        end
        object grdOncate1: TAdvStringGrid
          Left = 9
          Top = 60
          Width = 520
          Height = 545
          Cursor = crDefault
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
          OnGetAlignment = grdOncate1GetAlignment
          OnRowChanging = grdOncate1RowChanging
          OnButtonClick = grdOncate1ButtonClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #45824#48516#47448#47749
            #44396#48516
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
          FixedColWidth = 47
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
          VAlignment = vtaCenter
          Version = '8.2.4.1'
          WordWrap = False
          ColWidths = (
            47
            297
            71
            40
            63)
          RowHeights = (
            22
            22)
          object Oncate11Panel: TLMDSimplePanel
            Left = 111
            Top = 149
            Width = 277
            Height = 156
            Hint = ''
            Bevel.BorderColor = clAppWorkSpace
            Bevel.BorderWidth = 5
            Bevel.Mode = bmCustom
            TabOrder = 1
            object Label10: TLabel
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
              Caption = #45824#48516#47448#44288#47532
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
              Top = 52
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #45824#48516#47448#53076#46300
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
              Top = 86
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #45824#48516#47448#47749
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
            object edtOncate1Code: TEdit
              Left = 95
              Top = 52
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeName = 'Microsoft IME 2010'
              MaxLength = 2
              ParentCtl3D = False
              TabOrder = 0
              OnExit = edtOncate1CodeExit
            end
            object edtOncate1Name: TEdit
              Left = 95
              Top = 86
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 1
            end
            object Panel3: TPanel
              Left = 5
              Top = 126
              Width = 267
              Height = 25
              Align = alBottom
              BevelOuter = bvNone
              Color = 9211020
              ParentBackground = False
              TabOrder = 2
              object btnRegistOncate1: TButton
                Left = 144
                Top = 2
                Width = 55
                Height = 21
                Caption = #46321#47197
                TabOrder = 0
                OnClick = btnRegistOncate1Click
              end
              object btnCancelOncate1: TButton
                Left = 205
                Top = 2
                Width = 55
                Height = 21
                Caption = #52712#49548
                TabOrder = 1
                OnClick = btnCancelOncate1Click
              end
            end
          end
        end
        object btnAddOncate1: TButton
          Left = 409
          Top = 610
          Width = 120
          Height = 28
          Caption = #52628#44032#46321#47197
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnAddOncate1Click
        end
        object btnOncate1Find: TButton
          Left = 448
          Top = 2
          Width = 75
          Height = 24
          Caption = #44160#49353
          TabOrder = 2
          Visible = False
          OnClick = btnOncate1FindClick
        end
        object cmbbxOncateKind: TComboBox
          Left = 9
          Top = 32
          Width = 124
          Height = 25
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 3
          OnChange = cmbbxOncateKindChange
          Items.Strings = (
            '')
        end
      end
      object Oncate2Panel: TLMDSimplePanel
        Left = 547
        Top = 0
        Width = 650
        Height = 645
        Hint = ''
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Color = clSilver
        TabOrder = 1
        object Label4: TLabel
          Left = 3
          Top = 3
          Width = 644
          Height = 25
          Align = alTop
          AutoSize = False
          Caption = '  '#9655' '#51473#48516#47448' '#44160#49353#47785#47197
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
        end
        object grdOncate2: TAdvStringGrid
          Left = 12
          Top = 60
          Width = 625
          Height = 545
          Cursor = crDefault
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
          OnGetAlignment = grdOncate2GetAlignment
          OnButtonClick = grdOncate2ButtonClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #51473#48516#47448#47749
            #44396#48516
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
          FixedColWidth = 47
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
          VAlignment = vtaCenter
          Version = '8.2.4.1'
          WordWrap = False
          ColWidths = (
            47
            387
            86
            47
            56)
          RowHeights = (
            22
            22)
          object Oncate12Panel: TLMDSimplePanel
            Left = 193
            Top = 151
            Width = 257
            Height = 156
            Hint = ''
            Bevel.BorderColor = clAppWorkSpace
            Bevel.BorderWidth = 5
            Bevel.Mode = bmCustom
            TabOrder = 1
            object Label9: TLabel
              Left = 5
              Top = 5
              Width = 247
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
            object lblManage12Label: TLabel
              Left = 5
              Top = 8
              Width = 247
              Height = 20
              Align = alTop
              Alignment = taCenter
              AutoSize = False
              Caption = #51473#48516#47448#44288#47532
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
              Width = 247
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
            object Label16: TLabel
              Left = 13
              Top = 68
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #51473#48516#47448#53076#46300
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
            object Label17: TLabel
              Left = 13
              Top = 94
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #51473#48516#47448#47749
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
              Left = 13
              Top = 41
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #45824#48516#47448#53076#46300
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
            object edtOncate22Code: TEdit
              Left = 84
              Top = 68
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeName = 'Microsoft IME 2010'
              MaxLength = 2
              ParentCtl3D = False
              TabOrder = 1
              OnExit = edtOncate22CodeExit
            end
            object edtOncate22Name: TEdit
              Left = 84
              Top = 94
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 2
            end
            object Panel1: TPanel
              Left = 5
              Top = 126
              Width = 247
              Height = 25
              Align = alBottom
              BevelOuter = bvNone
              Color = 9211020
              ParentBackground = False
              TabOrder = 3
              object btnRegistOncate2: TButton
                Left = 124
                Top = 2
                Width = 55
                Height = 21
                Caption = #46321#47197
                TabOrder = 0
                OnClick = btnRegistOncate2Click
              end
              object btnCancelOncate2: TButton
                Left = 185
                Top = 2
                Width = 55
                Height = 21
                Caption = #52712#49548
                TabOrder = 1
                OnClick = btnCancelOncate2Click
              end
            end
            object edtOncate21Code: TEdit
              Left = 84
              Top = 41
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeName = 'Microsoft IME 2010'
              MaxLength = 2
              ParentCtl3D = False
              ReadOnly = True
              TabOrder = 0
            end
          end
        end
        object btnAddOncate2: TButton
          Left = 517
          Top = 610
          Width = 120
          Height = 28
          Caption = #52628#44032#46321#47197
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnAddOncate2Click
        end
        object btnChangeOnCate: TButton
          Left = 12
          Top = 610
          Width = 120
          Height = 28
          Caption = #46020#49436#51221#48372#48320#44221
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = btnChangeOncateClick
        end
      end
    end
    object CategoryTabSheet: TTabSheet
      Caption = '  '#51333#48324#48516#47448#44288#47532'  '
      ImageIndex = 1
      object Cate1Panel: TLMDSimplePanel
        Left = 0
        Top = 0
        Width = 575
        Height = 644
        Hint = ''
        Align = alLeft
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Color = clSilver
        TabOrder = 0
        object Label3: TLabel
          Left = 3
          Top = 3
          Width = 569
          Height = 25
          Align = alTop
          AutoSize = False
          Caption = '  '#9655' '#45824#48516#47448' '#44160#49353#47785#47197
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
          ExplicitWidth = 435
        end
        object grdCate1: TAdvStringGrid
          Left = 10
          Top = 33
          Width = 551
          Height = 567
          Cursor = crDefault
          ColCount = 4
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
          OnGetAlignment = grdCate1GetAlignment
          OnRowChanging = grdCate1RowChanging
          OnButtonClick = grdCate1ButtonClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #45824#48516#47448#47749
            #49688#51221
            #49325#51228)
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
          FilterDropDownClear = '(All)'
          FilterEdit.TypeNames.Strings = (
            'Starts with'
            'Ends with'
            'Contains'
            'Not contains'
            'Equal'
            'Not equal'
            'Clear')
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
          VAlignment = vtaCenter
          Version = '8.2.4.1'
          WordWrap = False
          ColWidths = (
            64
            371
            45
            69)
          RowHeights = (
            22
            22)
          object Cate11Panel: TLMDSimplePanel
            Left = 134
            Top = 202
            Width = 277
            Height = 156
            Hint = ''
            Bevel.BorderColor = clAppWorkSpace
            Bevel.BorderWidth = 5
            Bevel.Mode = bmCustom
            TabOrder = 1
            object Label11: TLabel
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
            object Label21: TLabel
              Left = 5
              Top = 5
              Width = 267
              Height = 20
              Align = alTop
              Alignment = taCenter
              AutoSize = False
              Caption = #45824#48516#47448#44288#47532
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
            object Label22: TLabel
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
            object Label24: TLabel
              Left = 24
              Top = 55
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #45824#48516#47448#53076#46300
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
            object Label25: TLabel
              Left = 24
              Top = 87
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #45824#48516#47448#47749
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
            object edtCate1Code: TEdit
              Left = 95
              Top = 55
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeName = 'Microsoft IME 2010'
              MaxLength = 2
              ParentCtl3D = False
              TabOrder = 0
              OnExit = edtCate1CodeExit
            end
            object edtCate1Name: TEdit
              Left = 95
              Top = 87
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 1
            end
            object Panel2: TPanel
              Left = 5
              Top = 126
              Width = 267
              Height = 25
              Align = alBottom
              BevelOuter = bvNone
              Color = 9211020
              ParentBackground = False
              TabOrder = 2
              object btnRegistCate1: TButton
                Left = 144
                Top = 2
                Width = 55
                Height = 21
                Caption = #46321#47197
                TabOrder = 0
                OnClick = btnRegistCate1Click
              end
              object btnCancelCate1: TButton
                Left = 205
                Top = 2
                Width = 55
                Height = 21
                Caption = #52712#49548
                TabOrder = 1
                OnClick = btnCancelCate1Click
              end
            end
          end
        end
        object btnAddCate1: TButton
          Left = 441
          Top = 606
          Width = 120
          Height = 28
          Caption = #52628#44032#46321#47197
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnAddCate1Click
        end
        object btnCate1Find: TButton
          Left = 481
          Top = 6
          Width = 75
          Height = 21
          Caption = #44160#49353
          TabOrder = 2
          Visible = False
          OnClick = btnCate1FindClick
        end
      end
      object Cate2Panel: TLMDSimplePanel
        Left = 575
        Top = 0
        Width = 648
        Height = 644
        Hint = ''
        Align = alClient
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        TabOrder = 1
        object Label19: TLabel
          Left = 3
          Top = 3
          Width = 642
          Height = 25
          Align = alTop
          AutoSize = False
          Caption = '  '#9655' '#51473#48516#47448' '#44160#49353#47785#47197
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
          ExplicitWidth = 776
        end
        object Panel5: TPanel
          Left = 3
          Top = 28
          Width = 642
          Height = 613
          Align = alClient
          BevelOuter = bvNone
          Color = clSilver
          ParentBackground = False
          TabOrder = 0
          object grdCate2: TAdvStringGrid
            Left = 6
            Top = 5
            Width = 627
            Height = 567
            Cursor = crDefault
            ColCount = 4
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
            OnGetAlignment = grdCate2GetAlignment
            OnButtonClick = grdCate2ButtonClick
            ActiveCellFont.Charset = DEFAULT_CHARSET
            ActiveCellFont.Color = clWindowText
            ActiveCellFont.Height = -11
            ActiveCellFont.Name = 'Tahoma'
            ActiveCellFont.Style = [fsBold]
            ColumnHeaders.Strings = (
              #53076#46300
              #51473#48516#47448#47749
              #49688#51221
              #49325#51228)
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
            FilterDropDownClear = '(All)'
            FilterEdit.TypeNames.Strings = (
              'Starts with'
              'Ends with'
              'Contains'
              'Not contains'
              'Equal'
              'Not equal'
              'Clear')
            FixedColWidth = 78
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
            VAlignment = vtaCenter
            Version = '8.2.4.1'
            WordWrap = False
            ColWidths = (
              78
              432
              45
              70)
            RowHeights = (
              22
              22)
            object Cate12Panel: TLMDSimplePanel
              Left = 170
              Top = 217
              Width = 277
              Height = 156
              Hint = ''
              Bevel.BorderColor = clAppWorkSpace
              Bevel.BorderWidth = 5
              Bevel.Mode = bmCustom
              TabOrder = 1
              object Label27: TLabel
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
              object Label28: TLabel
                Left = 5
                Top = 8
                Width = 267
                Height = 20
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = #51473#48516#47448#44288#47532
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
              object Label29: TLabel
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
              object Label30: TLabel
                Left = 24
                Top = 69
                Width = 70
                Height = 20
                Alignment = taCenter
                AutoSize = False
                Caption = #51473#48516#47448#53076#46300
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
              object Label31: TLabel
                Left = 24
                Top = 95
                Width = 70
                Height = 20
                Alignment = taCenter
                AutoSize = False
                Caption = #51473#48516#47448#47749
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
                Top = 42
                Width = 70
                Height = 20
                Alignment = taCenter
                AutoSize = False
                Caption = #45824#48516#47448#53076#46300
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
              object edtCate22Code: TEdit
                Left = 95
                Top = 69
                Width = 160
                Height = 20
                AutoSize = False
                Ctl3D = False
                ImeName = 'Microsoft IME 2010'
                MaxLength = 2
                NumbersOnly = True
                ParentCtl3D = False
                TabOrder = 1
                OnExit = edtCate22CodeExit
              end
              object edtCate22Name: TEdit
                Left = 95
                Top = 95
                Width = 160
                Height = 20
                AutoSize = False
                Ctl3D = False
                ImeMode = imSHanguel
                ImeName = 'Microsoft IME 2010'
                MaxLength = 50
                ParentCtl3D = False
                TabOrder = 2
              end
              object Panel6: TPanel
                Left = 5
                Top = 126
                Width = 267
                Height = 25
                Align = alBottom
                BevelOuter = bvNone
                Color = 9211020
                ParentBackground = False
                TabOrder = 3
                object btnRegistCate2: TButton
                  Left = 144
                  Top = 2
                  Width = 55
                  Height = 21
                  Caption = #46321#47197
                  TabOrder = 0
                  OnClick = btnRegistCate2Click
                end
                object btnCancelCate2: TButton
                  Left = 205
                  Top = 2
                  Width = 55
                  Height = 21
                  Caption = #52712#49548
                  TabOrder = 1
                  OnClick = btnCancelCate2Click
                end
              end
              object edtCate21Code: TEdit
                Left = 95
                Top = 42
                Width = 160
                Height = 20
                AutoSize = False
                Ctl3D = False
                ImeName = 'Microsoft IME 2010'
                MaxLength = 2
                NumbersOnly = True
                ParentCtl3D = False
                ReadOnly = True
                TabOrder = 0
              end
            end
          end
          object btnAddCate2: TButton
            Left = 513
            Top = 578
            Width = 120
            Height = 28
            Caption = #52628#44032#46321#47197
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = #47569#51008' '#44256#46357
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnClick = btnAddCate2Click
          end
          object btnChangeCate: TButton
            Left = 6
            Top = 578
            Width = 120
            Height = 28
            Caption = #46020#49436#51221#48372#48320#44221
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = #47569#51008' '#44256#46357
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = btnChangeCateClick
          end
        end
      end
    end
    object ObjCategoryTabSheet: TTabSheet
      Caption = '  '#46021#51088#48516#47448#44288#47532'  '
      ImageIndex = 2
      object ObjCatePanel: TLMDSimplePanel
        Left = 385
        Top = 0
        Width = 441
        Height = 637
        Hint = ''
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Color = clSilver
        TabOrder = 0
        object Label6: TLabel
          Left = 3
          Top = 3
          Width = 435
          Height = 25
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
        end
        object grdObjCate: TAdvStringGrid
          Left = 9
          Top = 31
          Width = 423
          Height = 562
          Cursor = crDefault
          ColCount = 4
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
          OnGetAlignment = grdOncate1GetAlignment
          OnButtonClick = grdObjCateButtonClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #48516#47448#47749
            #49688#51221
            #49325#51228)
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
          FilterDropDownClear = '(All)'
          FilterEdit.TypeNames.Strings = (
            'Starts with'
            'Ends with'
            'Contains'
            'Not contains'
            'Equal'
            'Not equal'
            'Clear')
          FixedColWidth = 50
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
          VAlignment = vtaCenter
          Version = '8.2.4.1'
          WordWrap = False
          ColWidths = (
            50
            280
            45
            46)
          RowHeights = (
            22
            22)
          object ObjCate11Panel: TLMDSimplePanel
            Left = 74
            Top = 153
            Width = 277
            Height = 156
            Hint = ''
            Bevel.BorderColor = clAppWorkSpace
            Bevel.BorderWidth = 5
            Bevel.Mode = bmCustom
            TabOrder = 1
            object Label33: TLabel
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
            object Label34: TLabel
              Left = 5
              Top = 5
              Width = 267
              Height = 20
              Align = alTop
              Alignment = taCenter
              AutoSize = False
              Caption = #48516#47448#44288#47532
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
            object Label35: TLabel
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
            object Label36: TLabel
              Left = 24
              Top = 54
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #48516#47448#53076#46300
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
              Top = 86
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #48516#47448#47749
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
            object edtObjCode: TEdit
              Left = 95
              Top = 54
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeName = 'Microsoft IME 2010'
              MaxLength = 1
              ParentCtl3D = False
              TabOrder = 0
              OnExit = edtObjCodeExit
            end
            object edtObjName: TEdit
              Left = 95
              Top = 86
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 1
            end
            object Panel7: TPanel
              Left = 5
              Top = 126
              Width = 267
              Height = 25
              Align = alBottom
              BevelOuter = bvNone
              Color = 9211020
              ParentBackground = False
              TabOrder = 2
              object btnRegistObjCate: TButton
                Left = 144
                Top = 2
                Width = 55
                Height = 21
                Caption = #46321#47197
                TabOrder = 0
                OnClick = btnRegistObjCateClick
              end
              object btnCancelObjCate: TButton
                Left = 205
                Top = 2
                Width = 55
                Height = 21
                Caption = #52712#49548
                TabOrder = 1
                OnClick = btnCancelObjCateClick
              end
            end
          end
        end
        object btnAddObjCate: TButton
          Left = 312
          Top = 599
          Width = 120
          Height = 28
          Caption = #52628#44032#46321#47197
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnAddObjCateClick
        end
        object btnObjCateFind: TButton
          Left = 359
          Top = 3
          Width = 75
          Height = 25
          Caption = #44160#49353
          TabOrder = 2
          Visible = False
          OnClick = btnObjCateFindClick
        end
      end
    end
    object BookSizeTabSheet: TTabSheet
      Caption = '  '#54032#54805#48516#47448#44288#47532'  '
      ImageIndex = 3
      object BookSizePanel: TLMDSimplePanel
        Left = 345
        Top = 0
        Width = 523
        Height = 641
        Hint = ''
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Color = clSilver
        TabOrder = 0
        object Label7: TLabel
          Left = 3
          Top = 3
          Width = 517
          Height = 25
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
        end
        object grdBookSize: TAdvStringGrid
          Left = 9
          Top = 33
          Width = 505
          Height = 569
          Cursor = crDefault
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
          OnGetAlignment = grdBookSizeGetAlignment
          OnButtonClick = grdBookSizeButtonClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            #53076#46300
            #48516#47448#47749
            #48708#44256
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
          FixedColWidth = 50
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
          VAlignment = vtaCenter
          Version = '8.2.4.1'
          WordWrap = False
          ColWidths = (
            50
            180
            182
            45
            46)
          RowHeights = (
            22
            22)
          object BookSize11Panel: TLMDSimplePanel
            Left = 114
            Top = 149
            Width = 277
            Height = 156
            Hint = ''
            Bevel.BorderColor = clAppWorkSpace
            Bevel.BorderWidth = 5
            Bevel.Mode = bmCustom
            TabOrder = 1
            object Label38: TLabel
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
            object Label39: TLabel
              Left = 5
              Top = 5
              Width = 267
              Height = 20
              Align = alTop
              Alignment = taCenter
              AutoSize = False
              Caption = #48516#47448#44288#47532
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
            object Label40: TLabel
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
            object Label41: TLabel
              Left = 24
              Top = 43
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #48516#47448#53076#46300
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
              Left = 24
              Top = 69
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #48516#47448#47749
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
            object Label43: TLabel
              Left = 24
              Top = 94
              Width = 70
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Caption = #48708#44256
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
            object edtBookSize: TEdit
              Left = 95
              Top = 43
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeName = 'Microsoft IME 2010'
              MaxLength = 2
              ParentCtl3D = False
              TabOrder = 0
              OnExit = edtBookSizeExit
            end
            object edtBookName: TEdit
              Left = 95
              Top = 69
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 1
            end
            object Panel8: TPanel
              Left = 5
              Top = 126
              Width = 267
              Height = 25
              Align = alBottom
              BevelOuter = bvNone
              Color = 9211020
              ParentBackground = False
              TabOrder = 3
              object btnRegistBookSize: TButton
                Left = 144
                Top = 2
                Width = 55
                Height = 21
                Caption = #46321#47197
                TabOrder = 0
                OnClick = btnRegistBookSizeClick
              end
              object btnCancelBookSize: TButton
                Left = 205
                Top = 2
                Width = 55
                Height = 21
                Caption = #52712#49548
                TabOrder = 1
                OnClick = btnCancelBookSizeClick
              end
            end
            object edtBookMark: TEdit
              Left = 95
              Top = 94
              Width = 160
              Height = 20
              AutoSize = False
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 2
            end
          end
        end
        object btnAddBookSize: TButton
          Left = 394
          Top = 606
          Width = 120
          Height = 28
          Caption = #52628#44032#46321#47197
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnAddBookSizeClick
        end
        object btnBookSizeFind: TButton
          Left = 436
          Top = 3
          Width = 75
          Height = 24
          Caption = #44160#49353
          TabOrder = 2
          Visible = False
          OnClick = btnBookSizeFindClick
        end
      end
    end
    object LocateTabSheet: TTabSheet
      Caption = '  '#50948#52824#48516#47448#44288#47532'  '
      ImageIndex = 4
      object LocatePanel: TLMDSimplePanel
        Left = 0
        Top = 0
        Width = 1223
        Height = 644
        Hint = ''
        Align = alClient
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Color = clSilver
        TabOrder = 0
        object Label8: TLabel
          Left = 3
          Top = 3
          Width = 1217
          Height = 25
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
          ExplicitLeft = -17
          ExplicitTop = 2
        end
        object grdLocate: TAdvStringGrid
          Left = 3
          Top = 34
          Width = 1208
          Height = 574
          Cursor = crDefault
          ColCount = 13
          Ctl3D = False
          DrawingStyle = gdsClassic
          FixedColor = clSilver
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowMoving, goRowSelect]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          HoverRowCells = [hcNormal, hcSelected]
          OnGetAlignment = grdLocateGetAlignment
          OnGetFormat = grdLocateGetFormat
          OnClickSort = grdLocateClickSort
          OnCanSort = grdLocateCanSort
          OnButtonClick = grdLocateButtonClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            ''
            #50948#52824#48264#54840
            #44396#50669#48264#54840
            #44396#50669#47749#52845
            #49436#44032#48264#54840
            #49436#44032#47749#52845
            #50676#48264#54840
            #50676#48516#47448#49692#49436
            #50676#48516#47448#47749#52845
            #46020#49436#50948#52824
            #51060#48120#51648#50948#52824
            #49688#51221
            #49325#51228)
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
          FilterDropDownClear = '(All)'
          FilterEdit.TypeNames.Strings = (
            'Starts with'
            'Ends with'
            'Contains'
            'Not contains'
            'Equal'
            'Not equal'
            'Clear')
          FixedColWidth = 15
          FixedRowHeight = 22
          FixedFont.Charset = ANSI_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -12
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
          SortSettings.Column = 0
          SortSettings.Show = True
          VAlignment = vtaCenter
          Version = '8.2.4.1'
          WordWrap = False
          ColWidths = (
            15
            100
            59
            167
            61
            170
            53
            74
            166
            170
            72
            46
            53)
          RowHeights = (
            22
            22)
          object Locate11Panel: TLMDSimplePanel
            Left = 290
            Top = 58
            Width = 611
            Height = 485
            Hint = ''
            Bevel.BorderColor = clAppWorkSpace
            Bevel.BorderWidth = 5
            Bevel.Mode = bmCustom
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = #47569#51008' '#44256#46357
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object Label44: TLabel
              Left = 5
              Top = 30
              Width = 601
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
            object Label45: TLabel
              Left = 5
              Top = 5
              Width = 601
              Height = 25
              Align = alTop
              Alignment = taCenter
              AutoSize = False
              Caption = #49436' '#44032' '#50948' '#52824' '#44288' '#47532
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
              ExplicitLeft = 37
              ExplicitTop = 3
            end
            object Label46: TLabel
              Left = 5
              Top = 33
              Width = 601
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
            object Label47: TLabel
              Left = 80
              Top = 77
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #50948#52824#48264#54840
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
            object Label48: TLabel
              Left = 80
              Top = 113
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #44396#50669#48264#54840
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
            object Label49: TLabel
              Left = 80
              Top = 145
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #44396#50669#47749#52845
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
            object Label50: TLabel
              Left = 80
              Top = 249
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #50676#48264#54840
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
            object lblLocateBranchName: TLabel
              Left = 79
              Top = 39
              Width = 478
              Height = 20
              Alignment = taCenter
              AutoSize = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -15
              Font.Name = #47569#51008' '#44256#46357
              Font.Style = [fsBold]
              ParentFont = False
              Transparent = False
            end
            object Label18: TLabel
              Left = 80
              Top = 281
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #50676#45236#48516#47448#49692#49436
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
            object Label59: TLabel
              Left = 80
              Top = 213
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #49436#44032#47749#52845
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
            object Label60: TLabel
              Left = 80
              Top = 181
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #49436#44032#48264#54840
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
            object Label61: TLabel
              Left = 80
              Top = 313
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #50676#45236#48516#47448#51060#47492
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
            object Label62: TLabel
              Left = 80
              Top = 360
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #46020#49436#50948#52824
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
            object Label63: TLabel
              Left = 80
              Top = 398
              Width = 110
              Height = 26
              Alignment = taCenter
              AutoSize = False
              Caption = #51060#48120#51648#50948#52824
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
            object edtLocateCode: TEdit
              Left = 195
              Top = 77
              Width = 214
              Height = 26
              Alignment = taCenter
              CharCase = ecUpperCase
              Ctl3D = False
              ImeMode = imSAlpha
              ImeName = 'Microsoft IME 2010'
              MaxLength = 5
              ParentCtl3D = False
              ReadOnly = True
              TabOrder = 1
              OnExit = edtLocateCodeExit
            end
            object Panel9: TPanel
              Left = 5
              Top = 450
              Width = 601
              Height = 30
              Align = alBottom
              BevelOuter = bvNone
              Color = 9211020
              ParentBackground = False
              TabOrder = 11
              object btnRegistLocate: TButton
                Left = 178
                Top = 2
                Width = 120
                Height = 28
                Caption = #46321#47197
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlack
                Font.Height = -15
                Font.Name = #47569#51008' '#44256#46357
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                OnClick = btnRegistLocateClick
              end
              object btnCancelLocate: TButton
                Left = 307
                Top = 2
                Width = 120
                Height = 28
                Caption = #52712#49548
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlack
                Font.Height = -15
                Font.Name = #47569#51008' '#44256#46357
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                OnClick = btnCancelLocateClick
              end
            end
            object edtSectorName: TEdit
              Left = 195
              Top = 145
              Width = 350
              Height = 26
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              ParentCtl3D = False
              TabOrder = 4
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtStandCode: TEdit
              Left = 195
              Top = 181
              Width = 80
              Height = 26
              Ctl3D = False
              ImeMode = imSAlpha
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 5
              OnExit = edtLayerSortExit
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtStandName: TEdit
              Left = 195
              Top = 213
              Width = 350
              Height = 26
              CharCase = ecUpperCase
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              ParentCtl3D = False
              TabOrder = 6
              OnExit = edtLocateCodeExit
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtLayerNo: TEdit
              Left = 195
              Top = 249
              Width = 80
              Height = 26
              Alignment = taCenter
              Ctl3D = False
              ImeMode = imSAlpha
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 7
              OnExit = edtLayerSortExit
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtLayerSort: TEdit
              Left = 195
              Top = 281
              Width = 80
              Height = 26
              Alignment = taCenter
              Ctl3D = False
              ImeMode = imSAlpha
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 8
              OnExit = edtLayerSortExit
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtLayerName: TEdit
              Left = 195
              Top = 313
              Width = 350
              Height = 26
              Ctl3D = False
              ImeMode = imSHanguel
              ImeName = 'Microsoft IME 2010'
              ParentCtl3D = False
              TabOrder = 9
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtStandInfo: TEdit
              Left = 195
              Top = 360
              Width = 350
              Height = 26
              CharCase = ecUpperCase
              Ctl3D = False
              ImeMode = imSAlpha
              ImeName = 'Microsoft IME 2010'
              ParentCtl3D = False
              ReadOnly = True
              TabOrder = 2
              OnExit = edtLocateCodeExit
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtImageInfo: TEdit
              Left = 195
              Top = 398
              Width = 80
              Height = 26
              Ctl3D = False
              ImeMode = imSAlpha
              ImeName = 'Microsoft IME 2010'
              MaxLength = 50
              ParentCtl3D = False
              TabOrder = 10
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object cmbbxSectorCode: TComboBox
              Left = 195
              Top = 113
              Width = 80
              Height = 25
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -13
              Font.Name = #47569#51008' '#44256#46357
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              OnChange = cmbbxSectorCodeChange
              OnKeyPress = cmbbxSectorCodeKeyPress
            end
            object edtSectorCode: TEdit
              Left = 296
              Top = 113
              Width = 121
              Height = 26
              ReadOnly = True
              TabOrder = 0
              Visible = False
            end
          end
        end
        object btnAddLocate: TButton
          Left = 1094
          Top = 610
          Width = 120
          Height = 28
          Caption = #52628#44032#46321#47197
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnAddLocateClick
        end
        object btnLocateFind: TButton
          Left = 950
          Top = 3
          Width = 75
          Height = 24
          Caption = #44160#49353
          TabOrder = 2
          Visible = False
          OnClick = btnLocateFindClick
        end
        object cmbbxBranch: TComboBox
          Left = 1030
          Top = 2
          Width = 184
          Height = 25
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentFont = False
          TabOrder = 3
          OnChange = cmbbxBranchChange
        end
      end
    end
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1231
    Height = 35
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label26: TLabel
      Left = 7
      Top = 8
      Width = 95
      Height = 20
      Caption = #8857#48516#47448#44288#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = #55092#47676#50715#52404
      Font.Style = []
      ParentFont = False
    end
    object lblBranchName: TLabel
      Left = 140
      Top = 10
      Width = 109
      Height = 15
      Caption = 'lblBranchName'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 753
    Width = 1231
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
    Top = 723
    Width = 1231
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 1
    object btnClose: TLMDButton
      Left = 1105
      Top = 1
      Width = 120
      Height = 26
      Hint = ''
      Caption = #45803#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnCloseClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnChangeLocate: TButton
      Left = 138
      Top = 1
      Width = 120
      Height = 28
      Caption = #46020#49436#51221#48372#48320#44221
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnChangeLocateClick
    end
    object btnExcelLocate: TButton
      Left = 13
      Top = 1
      Width = 120
      Height = 28
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnExcelLocateClick
    end
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdLocate
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 157
    Top = 425
  end
end

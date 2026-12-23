object BM120: TBM120
  Left = 0
  Top = 0
  Caption = #51649#50896#44288#47532' (BM120.T.1002)'
  ClientHeight = 718
  ClientWidth = 1106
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 20
  object Label5: TLabel
    Left = 0
    Top = 0
    Width = 1106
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
    Width = 1106
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 30
    ExplicitWidth = 918
  end
  object Label3: TLabel
    Left = 0
    Top = 666
    Width = 1106
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 35
    ExplicitWidth = 918
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1106
    Height = 28
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    TabOrder = 0
    object Label1: TLabel
      Left = 0
      Top = 0
      Width = 1106
      Height = 28
      Align = alClient
      Caption = '  '#8857#51649#50896' '#48143' '#44428#54620#44288#47532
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
    Width = 528
    Height = 632
    Hint = ''
    Align = alLeft
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    Color = clSilver
    TabOrder = 1
    object Label2: TLabel
      Left = 3
      Top = 3
      Width = 522
      Height = 25
      Align = alTop
      AutoSize = False
      Caption = '  '#9655' '#44160#49353#47785#47197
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
    object grdEmployee: TAdvStringGrid
      Left = 14
      Top = 72
      Width = 499
      Height = 528
      Cursor = crDefault
      Ctl3D = False
      DefaultRowHeight = 26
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
      OnGetAlignment = grdEmployeeGetAlignment
      OnRowChanging = grdEmployeeRowChanging
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #51649#50896#47749
        #48512#49436#47749
        #51649#44553
        #44396#48516)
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
      FixedColWidth = 40
      FixedRowHeight = 26
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -15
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
        40
        138
        131
        87
        101)
      RowHeights = (
        26
        26)
    end
    object cmbbxBranch: TComboBox
      Left = 313
      Top = 36
      Width = 200
      Height = 28
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 1
      OnChange = cmbbxBranchChange
    end
    object chkbxWorkFlag: TCheckBox
      Left = 14
      Top = 604
      Width = 215
      Height = 17
      Caption = #55092#51649', '#53748#51649#51088' '#54252#54632' '#51312#54924
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = cmbbxBranchChange
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 699
    Width = 1106
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
  end
  object PageControl1: TPageControl
    Left = 528
    Top = 34
    Width = 578
    Height = 632
    ActivePage = RightTabSheet
    Align = alClient
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #44404#47548
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object EmployeeTabSheet: TTabSheet
      Caption = '          '#51649' '#50896' '#51221' '#48372'          '
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object DetailPanel1: TLMDSimplePanel
        Left = 0
        Top = 0
        Width = 570
        Height = 601
        Hint = ''
        Align = alClient
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label6: TLabel
          Left = 42
          Top = 42
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #49457#47749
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
        object sbtnPostFind: TSpeedButton
          Left = 231
          Top = 138
          Width = 57
          Height = 26
          Caption = #44160#49353
          OnClick = sbtnPostFindClick
        end
        object Label4: TLabel
          Left = 42
          Top = 74
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #51452#48124#46321#47197#48264#54840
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
        object Label7: TLabel
          Left = 305
          Top = 74
          Width = 90
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #49457#48324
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
        object Label8: TLabel
          Left = 42
          Top = 106
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #49373#45380#50900#51068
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
        object Label9: TLabel
          Left = 42
          Top = 138
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #50864#54200#48264#54840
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
        object Label10: TLabel
          Left = 42
          Top = 170
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #51452#49548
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
        object Label11: TLabel
          Left = 42
          Top = 202
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #51204#54868#48264#54840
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
        object Label12: TLabel
          Left = 42
          Top = 234
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #54648#46300#54256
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
        object Label13: TLabel
          Left = 42
          Top = 266
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = 'E-Mail'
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
        object Label14: TLabel
          Left = 42
          Top = 297
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = 'ID'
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
        object Label15: TLabel
          Left = 42
          Top = 329
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #48708#48128#48264#54840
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
        object Label16: TLabel
          Left = 42
          Top = 361
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #51077#49324#51068#51088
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
        object Label17: TLabel
          Left = 42
          Top = 393
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #48512#49436#47749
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
        object Label18: TLabel
          Left = 42
          Top = 425
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #51649#44553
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
        object Label19: TLabel
          Left = 42
          Top = 456
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #51116#51649#44396#48516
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
        object Label22: TLabel
          Left = 42
          Top = 489
          Width = 120
          Height = 26
          Alignment = taCenter
          AutoSize = False
          Caption = #44288#47532#50689#50669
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
        object edtName: TEdit
          Left = 165
          Top = 42
          Width = 128
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          MaxLength = 50
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 0
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtIDNo: TMaskEdit
          Left = 165
          Top = 74
          Width = 92
          Height = 26
          Ctl3D = False
          EditMask = '999999-9999999;0;_'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          MaxLength = 14
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 1
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtPosition: TEdit
          Left = 165
          Top = 425
          Width = 120
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          MaxLength = 20
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 14
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtPost: TMaskEdit
          Left = 165
          Top = 138
          Width = 60
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 5
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtAddress: TEdit
          Left = 165
          Top = 170
          Width = 352
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSHanguel
          ImeName = 'Microsoft IME 2010'
          MaxLength = 80
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 6
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtTel: TEdit
          Left = 165
          Top = 202
          Width = 152
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          MaxLength = 46
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 7
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtCellPhone: TEdit
          Left = 165
          Top = 234
          Width = 148
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          MaxLength = 40
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 8
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtEmail: TEdit
          Left = 165
          Top = 266
          Width = 190
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          MaxLength = 40
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 9
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtID: TEdit
          Left = 165
          Top = 297
          Width = 120
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          MaxLength = 15
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 10
          OnExit = edtIDExit
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtPassword: TEdit
          Left = 165
          Top = 329
          Width = 120
          Height = 26
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          MaxLength = 13
          ParentCtl3D = False
          ParentFont = False
          PasswordChar = '*'
          TabOrder = 11
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object edtBirthDay: TMaskEdit
          Left = 165
          Top = 106
          Width = 85
          Height = 26
          Ctl3D = False
          EditMask = '9999-99-99;0;_'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeMode = imSAlpha
          ImeName = 'Microsoft IME 2010'
          MaxLength = 10
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 3
          Text = ''
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object chkbxSolarKind: TCheckBox
          Left = 257
          Top = 107
          Width = 50
          Height = 26
          Caption = #51020#47141
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object dtpJoinDate: TDateTimePicker
          Left = 165
          Top = 361
          Width = 120
          Height = 28
          Date = 41031.000000000000000000
          Time = 0.721662141200795300
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          ImeName = 'Microsoft IME 2010'
          ParentFont = False
          TabOrder = 12
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
          OnUserInput = dtpJoinDateUserInput
        end
        object cmbbxWorkFlag: TComboBox
          Left = 165
          Top = 456
          Width = 97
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
          TabOrder = 15
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
          Items.Strings = (
            #51116#51649
            #55092#51649
            #53748#49324
            #51076#49884#51649)
        end
        object cmbbxSexKind: TComboBox
          Left = 399
          Top = 74
          Width = 88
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
          TabOrder = 2
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
          Items.Strings = (
            #45224#51088
            #50668#51088)
        end
        object cmbbxDepart: TComboBox
          Left = 165
          Top = 393
          Width = 145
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
          TabOrder = 13
          OnKeyDown = FormKeyDown
          OnKeyPress = edtNameKeyPress
        end
        object chkbxWorkKind1: TCheckBox
          Left = 169
          Top = 489
          Width = 55
          Height = 28
          Caption = #46020#49436
          TabOrder = 16
        end
        object chkbxWorkKind2: TCheckBox
          Left = 240
          Top = 489
          Width = 55
          Height = 28
          Caption = #51020#48152
          TabOrder = 17
        end
        object chkbxWorkKind3: TCheckBox
          Left = 311
          Top = 489
          Width = 55
          Height = 28
          Caption = #47928#44396
          TabOrder = 18
        end
        object chkbxWorkKind4: TCheckBox
          Left = 382
          Top = 489
          Width = 55
          Height = 28
          Caption = #51105#54868
          TabOrder = 19
        end
        object chkbxWorkKind5: TCheckBox
          Left = 453
          Top = 489
          Width = 55
          Height = 28
          Caption = #44592#53440
          TabOrder = 20
        end
      end
    end
    object RightTabSheet: TTabSheet
      Caption = '          '#51217' '#44540' '#44428' '#54620'          '
      ImageIndex = 1
      object DetailPanel2: TLMDSimplePanel
        Left = 0
        Top = 0
        Width = 570
        Height = 601
        Hint = ''
        Align = alClient
        Bevel.BorderColor = clAppWorkSpace
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label20: TLabel
          Left = 257
          Top = 566
          Width = 295
          Height = 20
          Alignment = taRightJustify
          Caption = #8251' '#54756#46300#48512#48516#51012' '#53364#47533#54616#47732' '#47784#46160' '#48320#44221#51060' '#46121#45768#45796'.'
        end
        object grdRight: TAdvStringGrid
          Left = 14
          Top = 12
          Width = 539
          Height = 548
          Cursor = crDefault
          Ctl3D = False
          DefaultColWidth = 68
          DefaultRowHeight = 26
          DrawingStyle = gdsClassic
          FixedColor = clSilver
          FixedCols = 2
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = #47569#51008' '#44256#46357
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          OnKeyDown = FormKeyDown
          HoverRowCells = [hcNormal, hcSelected]
          OnGetAlignment = grdRightGetAlignment
          OnClickCell = grdRightClickCell
          OnCanEditCell = grdRightCanEditCell
          OnCheckBoxClick = grdRightCheckBoxClick
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'Tahoma'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            'ID'
            #54532#47196#44536#47016#47749
            #51217#44540#48520#44032
            #51069#44592#47564#54728#50857
            #47784#46160#54728#50857)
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
          FixedColWidth = 68
          FixedRowHeight = 26
          FixedFont.Charset = ANSI_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -15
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
            68
            204
            86
            86
            93)
          RowHeights = (
            26
            26)
        end
      end
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 669
    Width = 1106
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 4
    object btnManageFooter: TSpeedButton
      Left = 0
      Top = 1
      Width = 17
      Height = 27
      Caption = '...'
      Flat = True
    end
    object btnRegist: TLMDButton
      Left = 608
      Top = 1
      Width = 120
      Height = 27
      Hint = ''
      Caption = #46321#47197'(F8)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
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
      Left = 732
      Top = 1
      Width = 120
      Height = 27
      Hint = ''
      Caption = #49688#51221'(F9)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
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
      Left = 856
      Top = 1
      Width = 120
      Height = 27
      Hint = ''
      Caption = #52712#49548'(F7)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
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
      Left = 980
      Top = 1
      Width = 120
      Height = 27
      Hint = ''
      Caption = #45803#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -15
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

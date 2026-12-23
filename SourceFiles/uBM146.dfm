object BM146: TBM146
  Left = 0
  Top = 0
  Caption = #46020#49436#44160#49353'(ii) (BM146.T.1202)'
  ClientHeight = 784
  ClientWidth = 1426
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
    Width = 1426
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
    Top = 732
    Width = 1426
    Height = 3
    Align = alBottom
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 565
    ExplicitWidth = 930
  end
  object Label1: TLabel
    Left = 0
    Top = 157
    Width = 1426
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitTop = 4
    ExplicitWidth = 938
  end
  object TopPanel: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1426
    Height = 154
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object lblBranchName: TLabel
      Left = 56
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
    object edtFindText: TEdit
      Left = 167
      Top = 102
      Width = 400
      Height = 26
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = False
      ImeMode = imSHanguel
      ImeName = 'Microsoft IME 2010'
      ParentCtl3D = False
      TabOrder = 0
      OnKeyDown = FormKeyDown
      OnKeyPress = edtFindTextKeyPress
    end
    object GroupBox1: TGroupBox
      Left = 271
      Top = 40
      Width = 413
      Height = 45
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object Label4: TLabel
        Left = 255
        Top = 15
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
      object chkbxPubDate: TCheckBox
        Left = 48
        Top = 12
        Width = 90
        Height = 17
        Caption = #49888#44036#51068#51088
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        State = cbChecked
        TabOrder = 0
        OnClick = chkbxPubDateClick
      end
      object dtpFromDate: TDateTimePicker
        Left = 147
        Top = 8
        Width = 100
        Height = 25
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        ParentFont = False
        TabOrder = 1
      end
      object dtpToDate: TDateTimePicker
        Left = 273
        Top = 8
        Width = 100
        Height = 25
        Date = 41619.000000000000000000
        Time = 0.676018530102737700
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = []
        ImeName = 'Microsoft IME 2010'
        ParentFont = False
        TabOrder = 2
      end
    end
    object GroupBox2: TGroupBox
      Left = 694
      Top = 40
      Width = 471
      Height = 45
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object Label6: TLabel
        Left = 274
        Top = 14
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
      object chkbxOnCate: TCheckBox
        Left = 18
        Top = 13
        Width = 84
        Height = 17
        Caption = #49345#54408#48516#47448
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        State = cbChecked
        TabOrder = 0
        OnClick = chkbxOnCateClick
      end
      object combxOncate1: TComboBox
        Left = 106
        Top = 9
        Width = 161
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
        TabOrder = 1
        OnChange = combxOncate1Change
      end
      object combxOncate2: TComboBox
        Left = 290
        Top = 9
        Width = 173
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
      end
    end
    object btnFind: TLMDButton
      Left = 1330
      Top = 9
      Width = 85
      Height = 84
      Hint = ''
      Caption = #44160#49353#13#10'(F5)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnFindClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnClear: TLMDButton
      Left = 1330
      Top = 99
      Width = 85
      Height = 44
      Hint = ''
      Caption = #44160#49353#52712#49548#13#10'   (F7)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnClearClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object chkbxStockZero: TCheckBox
      Left = 590
      Top = 108
      Width = 177
      Height = 26
      Caption = #51116#44256#50630#45716' '#46020#49436' '#51228#50808
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 5
    end
    object chkbxSoldoutFlag: TCheckBox
      Left = 793
      Top = 108
      Width = 150
      Height = 26
      Caption = #51208#54032' '#46020#49436' '#51228#50808
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 6
    end
    object ComboBox1: TComboBox
      Left = 24
      Top = 104
      Width = 137
      Height = 25
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      ItemIndex = 0
      ParentFont = False
      TabOrder = 7
      Text = #49345#54408#47749' / '#53076#46300
      Items.Strings = (
        #49345#54408#47749' / '#53076#46300
        #52636#54032#49324#47749
        #47588#51077#52376#47749)
    end
    object GroupBox3: TGroupBox
      Left = 20
      Top = 40
      Width = 240
      Height = 42
      TabOrder = 8
      object lblKind1: TLabel
        Left = 26
        Top = 10
        Width = 30
        Height = 20
        Caption = #46020#49436
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblKind2: TLabel
        Left = 85
        Top = 10
        Width = 30
        Height = 20
        Caption = #51020#48152
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblKind3: TLabel
        Left = 146
        Top = 10
        Width = 30
        Height = 20
        Caption = #47928#44396
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblKind4: TLabel
        Left = 199
        Top = 10
        Width = 30
        Height = 20
        Caption = #51105#54868
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
      end
      object rdKind1: TRadioButton
        Left = 8
        Top = 12
        Width = 15
        Height = 17
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object rdKind2: TRadioButton
        Left = 68
        Top = 12
        Width = 15
        Height = 17
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object rdKind3: TRadioButton
        Left = 130
        Top = 12
        Width = 15
        Height = 17
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object rdKind4: TRadioButton
        Left = 184
        Top = 12
        Width = 15
        Height = 17
        Font.Charset = ANSI_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = #47569#51008' '#44256#46357
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
    end
  end
  object MainPanel: TLMDSimplePanel
    Left = 0
    Top = 160
    Width = 1426
    Height = 572
    Hint = ''
    Align = alClient
    Bevel.BorderColor = clAppWorkSpace
    Bevel.BorderWidth = 3
    Bevel.Mode = bmCustom
    TabOrder = 1
    object lblBizCount: TLabel
      Left = 16
      Top = 498
      Width = 67
      Height = 12
      Caption = #52636#54032#49324#49688' : '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 3
      Top = 25
      Width = 1420
      Height = 3
      Align = alTop
      AutoSize = False
      Color = clAppWorkSpace
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitTop = 21
      ExplicitWidth = 924
    end
    object Label3: TLabel
      Left = 3
      Top = 3
      Width = 1420
      Height = 22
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
    object Splitter1: TSplitter
      Left = 1109
      Top = 28
      Height = 541
      Align = alRight
      ExplicitLeft = 7
      ExplicitTop = 29
    end
    object grdMain: TAdvStringGrid
      Left = 3
      Top = 28
      Width = 1106
      Height = 541
      Cursor = crDefault
      Align = alClient
      ColCount = 50
      Ctl3D = False
      DefaultRowHeight = 26
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #47569#51008' '#44256#46357
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      PopupMenu = BM146PopupMenu
      ScrollBars = ssBoth
      TabOrder = 0
      OnKeyDown = FormKeyDown
      HoverRowCells = [hcNormal, hcSelected]
      OnGetCellColor = grdMainGetCellColor
      OnGetAlignment = grdMainGetAlignment
      OnGetFormat = grdMainGetFormat
      OnRowChanging = grdMainRowChanging
      OnClickSort = grdMainClickSort
      OnCanSort = grdMainCanSort
      OnButtonClick = grdMainButtonClick
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #48148#53076#46300
        #46020#49436#47749
        #52636#54032#49324#47749
        #51200#51088
        #51221#44032
        #54032#47588#44032
        #51116#44256
        #49345#49464)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 8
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
      FixedFooters = 1
      FixedColWidth = 46
      FixedRowHeight = 22
      FixedFont.Charset = ANSI_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -12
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
      SearchFooter.Color = clSkyBlue
      SearchFooter.ColorTo = clSkyBlue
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
      SearchFooter.Visible = True
      SelectionColor = clHighlight
      SelectionTextColor = clHighlightText
      ShowDesignHelper = False
      SortSettings.DefaultFormat = ssAutomatic
      SortSettings.Column = 0
      SortSettings.Show = True
      SortSettings.HeaderColorTo = 16579058
      SortSettings.HeaderMirrorColor = 16380385
      SortSettings.HeaderMirrorColorTo = 16182488
      VAlignment = vtaCenter
      Version = '8.2.4.1'
      WordWrap = False
      ColWidths = (
        46
        112
        384
        143
        97
        89
        89
        70
        64
        70
        277
        64
        61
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
        22
        22
        26)
    end
    object LMDSimplePanel1: TLMDSimplePanel
      Left = 1112
      Top = 28
      Width = 311
      Height = 541
      Hint = ''
      Align = alRight
      Bevel.Mode = bmCustom
      TabOrder = 1
      object LMDSimplePanel2: TLMDSimplePanel
        Left = 12
        Top = 6
        Width = 265
        Height = 323
        Hint = ''
        Bevel.BorderColor = clGradientActiveCaption
        Bevel.BorderWidth = 3
        Bevel.Mode = bmCustom
        TabOrder = 0
        object WebImage1: TWebImage
          Left = 3
          Top = 3
          Width = 259
          Height = 317
          Animate = False
          Async = False
          AutoSize = False
          CheckContentLength = False
          WebPicture.Stretch = False
          WebPicture.Frame = 0
          PicturePosition = bpStretched
          Align = alClient
          Version = '1.2.0.2'
          ExplicitLeft = 20
          ExplicitTop = 8
          ExplicitWidth = 153
          ExplicitHeight = 105
        end
      end
    end
  end
  object LMDStatusBar1: TLMDStatusBar
    Left = 0
    Top = 765
    Width = 1426
    Height = 19
    Hint = ''
    ControlGap = 3
    Panels = <>
    ValidationPanelNumber = 0
    Bevel.Mode = bmCustom
    Align = alBottom
  end
  object BottomPanel: TPanel
    Left = 0
    Top = 735
    Width = 1426
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 3
    object btnClose: TLMDButton
      Left = 1291
      Top = 1
      Width = 120
      Height = 26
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
    object btnExcelSave: TLMDButton
      Left = 12
      Top = 1
      Width = 120
      Height = 26
      Hint = ''
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnExcelSaveClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object BM146PopupMenu: TPopupMenu
    AutoHotkeys = maManual
    Left = 56
    Top = 556
    object MenuItem1: TMenuItem
      Caption = #51064#49604
    end
    object MenuItem2: TMenuItem
      Caption = #48120#47532#48372#44592
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MenuItem3: TMenuItem
      Caption = #50641#49472#51200#51109
      OnClick = MenuItem3Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnuGoodsOrder: TMenuItem
      Caption = #51452#47928#46321#47197'('#45800#54408')'
      OnClick = mnuGoodsOrderClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object mnuUnionGoods: TMenuItem
      Caption = '('#52628#44032#47700#45684')'
      OnClick = mnuUnionGoodsClick
    end
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdMain
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 159
    Top = 549
  end
  object OraSession69: TOraSession
    Options.Direct = True
    Username = '***'
    Server = '***'
    LoginPrompt = False
    Left = 1036
    Top = 280
    EncryptedPassword = '***'
  end
  object OraQuery69: TOraQuery
    Session = OraSession69
    Left = 1036
    Top = 328
  end
  object RESTClient1: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 'https://openapi.naver.com/v1/search/book.json'
    Params = <>
    RaiseExceptionOn500 = False
    Left = 596
    Top = 292
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Params = <
      item
        Kind = pkHTTPHEADER
        Name = 'X-Naver-Client-Id'
        Value = '***'
      end
      item
        Kind = pkHTTPHEADER
        Name = 'X-Naver-Client-Secret'
        Value = '***'
      end
      item
        Name = 'query'
        Options = [poDoNotEncode]
        Value = #52712#54693#51012
      end>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 592
    Top = 348
  end
  object RESTResponse1: TRESTResponse
    ContentType = 'application/json'
    Left = 592
    Top = 400
  end
  object RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter
    Active = True
    Dataset = FDMemTable1
    FieldDefs = <>
    Response = RESTResponse1
    Left = 584
    Top = 452
  end
  object FDMemTable1: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'lastBuildDate'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'total'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'start'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'display'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'items'
        DataType = ftWideString
        Size = 255
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 584
    Top = 504
  end
end

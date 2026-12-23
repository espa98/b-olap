object BM195: TBM195
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #54924#50896' '#51201#47549#54788#54889' (BM195.T.1095)'
  ClientHeight = 716
  ClientWidth = 1112
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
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
    Width = 1112
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 24
    ExplicitWidth = 918
  end
  object Label3: TLabel
    Left = 0
    Top = 48
    Width = 1112
    Height = 3
    Align = alTop
    AutoSize = False
    Color = 6570793
    ParentColor = False
    Transparent = False
    ExplicitLeft = 6
    ExplicitTop = 7
    ExplicitWidth = 948
  end
  object LMDSimplePanel1: TLMDSimplePanel
    Left = 0
    Top = 3
    Width = 1112
    Height = 45
    Hint = ''
    Align = alTop
    Bevel.Mode = bmCustom
    Color = 8224125
    TabOrder = 0
    object Label35: TLabel
      Left = 727
      Top = 16
      Width = 10
      Height = 12
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
    end
    object Label9: TLabel
      Left = 541
      Top = 12
      Width = 80
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #51312#54924#51068#51088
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
    object Label6: TLabel
      Left = 480
      Top = 17
      Width = 44
      Height = 12
      Caption = #50896' '#51060#49345
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 117
      Top = 12
      Width = 80
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #54924#50896#44396#48516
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
    object dtpFromDate: TDateTimePicker
      Left = 625
      Top = 12
      Width = 100
      Height = 20
      Date = 41619.000000000000000000
      Time = 0.676018530102737700
      ImeName = 'Microsoft IME 2010'
      TabOrder = 3
      OnKeyPress = dtpFromDateKeyPress
    end
    object dtpToDate: TDateTimePicker
      Left = 739
      Top = 12
      Width = 100
      Height = 20
      Date = 41619.000000000000000000
      Time = 0.676018530102737700
      ImeName = 'Microsoft IME 2010'
      TabOrder = 4
      OnKeyPress = dtpFromDateKeyPress
    end
    object btnFind: TLMDButton
      Left = 10
      Top = 5
      Width = 100
      Height = 34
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
    object cmbbxMoney: TComboBox
      Left = 308
      Top = 12
      Width = 95
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 1
      OnKeyPress = dtpFromDateKeyPress
      Items.Strings = (
        #54788#51116#51201#47549#44552#50529
        #45572#51201#51201#47549#44552#50529
        #45572#51201#54032#47588#44552#50529
        #44592#44036#54032#47588#44552#50529)
    end
    object edtFindPrice: TEdit
      Left = 405
      Top = 12
      Width = 75
      Height = 21
      Alignment = taRightJustify
      AutoSize = False
      Ctl3D = False
      ImeName = 'Microsoft IME 2010'
      NumbersOnly = True
      ParentCtl3D = False
      TabOrder = 2
      Text = '0'
      OnExit = edtFindPriceExit
      OnKeyDown = FormKeyDown
      OnKeyPress = dtpFromDateKeyPress
    end
    object cmbbxKind: TComboBox
      Left = 202
      Top = 12
      Width = 96
      Height = 20
      ImeName = 'Microsoft IME 2010'
      TabOrder = 0
      OnKeyPress = dtpFromDateKeyPress
      Items.Strings = (
        #51204#52404#54924#50896
        #54540#47000#54000#45336
        #54532#46972#51076
        #51068#48152#54924#50896)
    end
  end
  object DetailPanel: TPanel
    Left = 0
    Top = 51
    Width = 1112
    Height = 635
    Align = alClient
    BevelOuter = bvNone
    BevelWidth = 3
    BorderWidth = 3
    Color = clSilver
    ParentBackground = False
    TabOrder = 1
    ExplicitHeight = 512
    object Label4: TLabel
      Left = 3
      Top = 3
      Width = 1106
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
      ExplicitTop = 6
      ExplicitWidth = 435
    end
    object Label1: TLabel
      Left = 3
      Top = 23
      Width = 1106
      Height = 2
      Align = alTop
      AutoSize = False
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitTop = 321
      ExplicitWidth = 816
    end
    object Label8: TLabel
      Left = 3
      Top = 21
      Width = 1106
      Height = 2
      Align = alTop
      AutoSize = False
      Color = clSilver
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitWidth = 816
    end
    object grdDetail1: TAdvStringGrid
      Left = 3
      Top = 25
      Width = 1106
      Height = 607
      Cursor = crDefault
      Align = alClient
      ColCount = 11
      Ctl3D = False
      DrawingStyle = gdsClassic
      FixedColor = clSilver
      FixedCols = 0
      RowCount = 3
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
      OnGetAlignment = grdDetail1GetAlignment
      OnDblClickCell = grdDetail1DblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        'No'
        #54924#50896#47749
        #54924#50896#48264#54840
        #44396#48516
        #54788#51116#51201#47549#44552
        #44592#44036#54032#47588#44552#50529
        #45572#51201#54032#47588#44552#50529
        #45572#51201#51201#47549#44552#50529
        #45572#51201#49324#50857#51201#47549#44552
        #51204#54868#48264#54840
        #47784#48148#51068)
      ColumnSize.Stretch = True
      ColumnSize.StretchColumn = 10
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
      FixedColWidth = 50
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
      ExplicitHeight = 484
      ColWidths = (
        50
        107
        90
        72
        101
        104
        108
        108
        111
        106
        147)
      RowHeights = (
        22
        22
        22)
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 686
    Width = 1112
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    Color = 9211020
    ParentBackground = False
    TabOrder = 2
    ExplicitTop = 563
    object btnClose: TLMDButton
      Left = 1005
      Top = 2
      Width = 100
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
      Left = 255
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #51064#49604
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = btnPrintClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnPreview: TLMDButton
      Left = 346
      Top = 2
      Width = 90
      Height = 25
      Hint = ''
      Caption = #48120#47532#48372#44592
      Enabled = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Visible = False
      OnClick = btnPreviewClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnExcel: TLMDButton
      Left = 10
      Top = 2
      Width = 100
      Height = 25
      Hint = ''
      Caption = #50641#49472#51200#51109
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnExcelClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
    object btnDetail: TLMDButton
      Left = 902
      Top = 2
      Width = 100
      Height = 25
      Hint = ''
      Caption = #49345#49464#54788#54889
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = btnDetailClick
      ButtonStyle = ubsFlat
      Color = 5131854
      ParentColor = False
    end
  end
  object Report195: TfrxReport
    Version = '6.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41792.656186851900000000
    ReportOptions.LastChange = 41904.547652997690000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = Report195GetValue
    Left = 140
    Top = 296
    Datasets = <
      item
        DataSet = StringDS195
        DataSetName = 'StringDS195'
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
        Height = 126.236220472440900000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 605.944881890000000000
          Top = 102.094488190000000000
          Width = 113.385838980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 492.874015750000000000
          Top = 102.094488190000000000
          Width = 113.385838980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 380.086614170000000000
          Top = 102.094488190000000000
          Width = 113.385838980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 266.850393700000000000
          Top = 102.094488190000000000
          Width = 113.385838980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 218.157480310000000000
          Top = 102.094488190000000000
          Width = 48.377945430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 52.968503940000000000
          Top = 102.094488190000000000
          Width = 78.614185430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 102.094488190000000000
          Width = 52.913371180000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.779530000000000000
          Width = 1043.330706220000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54924' '#50896' '#51201' '#47549' '#54788' '#54889)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 71.921259840000000000
          Width = 751.331170000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind2]')
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 768.803650000000000000
          Top = 45.102350000000000000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[branch]')
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 768.803650000000000000
          Top = 71.921259840000000000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[PDate]')
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 3.267716540000000000
          Top = 106.677165350000000000
          Width = 46.488171890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
        end
        object Shape36: TfrxShapeView
          AllowVectorExport = True
          Left = 132.062992130000000000
          Top = 102.094488190000000000
          Width = 86.173245430000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape24: TfrxShapeView
          AllowVectorExport = True
          Left = 719.000000000000000000
          Top = 102.094488190000000000
          Width = 113.385838980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape27: TfrxShapeView
          AllowVectorExport = True
          Left = 832.000000000000000000
          Top = 102.094488190000000000
          Width = 105.826778980000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Shape28: TfrxShapeView
          AllowVectorExport = True
          Left = 938.000000000000000000
          Top = 102.094488190000000000
          Width = 108.850393700000000000
          Height = 23.811023620000000000
          Frame.Typ = []
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 45.102350000000000000
          Width = 751.331170000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[kind1]')
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 56.000000000000000000
          Top = 106.677165350000000000
          Width = 72.944881890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54924#50896#47749)
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 135.000000000000000000
          Top = 106.677165350000000000
          Width = 80.503941890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54924#50896#48264#54840)
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 221.000000000000000000
          Top = 106.677165350000000000
          Width = 42.708641890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44396#48516)
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 270.000000000000000000
          Top = 106.677165350000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54788#51116#51201#47549#44552)
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 383.000000000000000000
          Top = 106.677165350000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #44592#44036#54032#47588#44552#50529)
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 496.000000000000000000
          Top = 106.677165350000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45572#51201#54032#47588#44552#50529)
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 609.000000000000000000
          Top = 106.677165350000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45572#51201#51201#47548#44552#50529)
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 722.000000000000000000
          Top = 106.677165350000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #45572#51201#49324#50857#51201#47549#44552)
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 835.000000000000000000
          Top = 106.677165350000000000
          Width = 99.401591890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #51204#54868#48264#54840)
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 941.000000000000000000
          Top = 106.677165350000000000
          Width = 103.181121890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #47784#48148#51068)
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        DataSet = StringDS195
        DataSetName = 'StringDS195'
        RowCount = 0
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 492.874015750000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape7: TfrxShapeView
          AllowVectorExport = True
          Left = 380.086614170000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape6: TfrxShapeView
          AllowVectorExport = True
          Left = 266.850393700000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Left = 380.086614170000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 218.157480310000000000
          Top = 0.377952760000000000
          Width = 48.377945430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 52.968503940000000000
          Top = 0.377952760000000000
          Width = 78.614185430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 0.377952760000000000
          Width = 52.913371180000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape37: TfrxShapeView
          AllowVectorExport = True
          Left = 132.062992130000000000
          Top = 0.377952760000000000
          Width = 86.173245430000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape30: TfrxShapeView
          AllowVectorExport = True
          Left = 605.944881890000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape32: TfrxShapeView
          AllowVectorExport = True
          Left = 719.000000000000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape34: TfrxShapeView
          AllowVectorExport = True
          Left = 832.000000000000000000
          Top = 0.377952760000000000
          Width = 105.826778980000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Shape35: TfrxShapeView
          AllowVectorExport = True
          Left = 938.000000000000000000
          Top = 0.377952760000000000
          Width = 108.850393700000000000
          Height = 22.677180000000000000
          Frame.Typ = []
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 3.267716540000000000
          Top = 3.905380000000000000
          Width = 46.488171890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[no]')
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 56.000000000000000000
          Top = 3.905380000000000000
          Width = 72.944881890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[name]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 135.000000000000000000
          Top = 3.905380000000000000
          Width = 80.503941890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[mem_no]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 221.000000000000000000
          Top = 3.905380000000000000
          Width = 42.708641890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[gubun]')
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 270.000000000000000000
          Top = 3.905380000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money1]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 383.000000000000000000
          Top = 3.905380000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money2]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 496.000000000000000000
          Top = 3.905380000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money3]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 609.000000000000000000
          Top = 3.905380000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money4]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 722.000000000000000000
          Top = 3.905380000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[money5]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 835.000000000000000000
          Top = 3.905380000000000000
          Width = 99.401591890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[tel]')
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 941.000000000000000000
          Top = 3.905380000000000000
          Width = 103.181121890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[hp]')
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 46.204700000000000000
        Top = 287.244280000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 935.882500000000000000
          Top = 26.000000000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Page : [PAGE#] of [TOTALPAGES#]')
        end
        object Shape17: TfrxShapeView
          AllowVectorExport = True
          Left = 0.377952760000000000
          Top = 0.377952760000000000
          Width = 266.913371180000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 266.850393700000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 380.086614170000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 380.086614170000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 492.874015750000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape39: TfrxShapeView
          AllowVectorExport = True
          Left = 605.944881890000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape40: TfrxShapeView
          AllowVectorExport = True
          Left = 719.000000000000000000
          Top = 0.377952760000000000
          Width = 113.385838980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape41: TfrxShapeView
          AllowVectorExport = True
          Left = 832.000000000000000000
          Top = 0.377952760000000000
          Width = 105.826778980000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Shape42: TfrxShapeView
          AllowVectorExport = True
          Left = 938.000000000000000000
          Top = 0.377952760000000000
          Width = 108.850393700000000000
          Height = 22.677165350000000000
          Frame.Typ = []
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 7.267716540000000000
          Top = 4.299010000000000000
          Width = 253.165351890000000000
          Height = 15.118120000000000000
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            #54633' '#44228)
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 270.000000000000000000
          Top = 4.299010000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney1]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 383.000000000000000000
          Top = 4.299010000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney2]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 496.000000000000000000
          Top = 4.299010000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney3]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 609.000000000000000000
          Top = 4.299010000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney4]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 722.000000000000000000
          Top = 4.299010000000000000
          Width = 106.960651890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[smoney5]')
          ParentFont = False
        end
      end
    end
  end
  object StringDS195: TfrxUserDataSet
    UserName = 'StringDS195'
    Left = 227
    Top = 296
  end
  object AdvGridExcelIO1: TAdvGridExcelIO
    AdvStringGrid = grdDetail1
    Options.ExportOverwrite = omWarn
    Options.ExportOverwriteMessage = #54028#51068' %s '#51060'('#44032') '#51060#48120' '#51316#51116#54633#45768#45796'. '#44217#52432#50416#49884#44192#49845#45768#44620'?'
    Options.ExportRawRTF = False
    UseUnicode = False
    GridStartRow = 0
    GridStartCol = 0
    Version = '3.13'
    OnCellFormat = AdvGridExcelIO1CellFormat
    OnExportColumnFormat = AdvGridExcelIO1ExportColumnFormat
    Left = 179
    Top = 353
  end
end

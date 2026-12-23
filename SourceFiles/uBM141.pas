unit uBM141;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM141 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    lblBranchName: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    MainPageControl: TPageControl;
    OnCategoryTabSheet: TTabSheet;
    CategoryTabSheet: TTabSheet;
    ObjCategoryTabSheet: TTabSheet;
    BookSizeTabSheet: TTabSheet;
    LocateTabSheet: TTabSheet;
    Oncate1Panel: TLMDSimplePanel;
    Label2: TLabel;
    grdOncate1: TAdvStringGrid;
    Oncate11Panel: TLMDSimplePanel;
    Label10: TLabel;
    lblManage11Label: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    edtOncate1Code: TEdit;
    edtOncate1Name: TEdit;
    Panel3: TPanel;
    btnRegistOncate1: TButton;
    btnCancelOncate1: TButton;
    btnAddOncate1: TButton;
    Oncate2Panel: TLMDSimplePanel;
    Label4: TLabel;
    btnOncate1Find: TButton;
    Cate1Panel: TLMDSimplePanel;
    Label3: TLabel;
    grdCate1: TAdvStringGrid;
    btnAddCate1: TButton;
    btnCate1Find: TButton;
    Cate2Panel: TLMDSimplePanel;
    Label19: TLabel;
    Panel5: TPanel;
    grdCate2: TAdvStringGrid;
    ObjCatePanel: TLMDSimplePanel;
    Label6: TLabel;
    grdObjCate: TAdvStringGrid;
    btnAddObjCate: TButton;
    btnObjCateFind: TButton;
    BookSizePanel: TLMDSimplePanel;
    Label7: TLabel;
    grdBookSize: TAdvStringGrid;
    btnAddBookSize: TButton;
    btnBookSizeFind: TButton;
    LocatePanel: TLMDSimplePanel;
    Label8: TLabel;
    grdLocate: TAdvStringGrid;
    btnAddLocate: TButton;
    btnLocateFind: TButton;
    btnAddCate2: TButton;
    cmbbxBranch: TComboBox;
    Cate11Panel: TLMDSimplePanel;
    Label11: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    edtCate1Code: TEdit;
    edtCate1Name: TEdit;
    Panel2: TPanel;
    btnRegistCate1: TButton;
    btnCancelCate1: TButton;
    Cate12Panel: TLMDSimplePanel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    edtCate22Code: TEdit;
    edtCate22Name: TEdit;
    Panel6: TPanel;
    btnRegistCate2: TButton;
    btnCancelCate2: TButton;
    edtCate21Code: TEdit;
    ObjCate11Panel: TLMDSimplePanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    edtObjCode: TEdit;
    edtObjName: TEdit;
    Panel7: TPanel;
    btnRegistObjCate: TButton;
    btnCancelObjCate: TButton;
    BookSize11Panel: TLMDSimplePanel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    edtBookSize: TEdit;
    edtBookName: TEdit;
    Panel8: TPanel;
    btnRegistBookSize: TButton;
    btnCancelBookSize: TButton;
    Label43: TLabel;
    edtBookMark: TEdit;
    Locate11Panel: TLMDSimplePanel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    edtLocateCode: TEdit;
    Panel9: TPanel;
    btnRegistLocate: TButton;
    btnCancelLocate: TButton;
    Label49: TLabel;
    edtSectorName: TEdit;
    Label50: TLabel;
    edtStandCode: TEdit;
    lblLocateBranchName: TLabel;
    btnChangeCate: TButton;
    grdOncate2: TAdvStringGrid;
    Oncate12Panel: TLMDSimplePanel;
    Label9: TLabel;
    lblManage12Label: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label20: TLabel;
    edtOncate22Code: TEdit;
    edtOncate22Name: TEdit;
    Panel1: TPanel;
    btnRegistOncate2: TButton;
    btnCancelOncate2: TButton;
    edtOncate21Code: TEdit;
    btnAddOncate2: TButton;
    cmbbxOncateKind: TComboBox;
    edtStandName: TEdit;
    edtLayerNo: TEdit;
    edtLayerSort: TEdit;
    edtLayerName: TEdit;
    edtStandInfo: TEdit;
    edtImageInfo: TEdit;
    Label18: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    cmbbxSectorCode: TComboBox;
    btnChangeOnCate: TButton;
    edtSectorCode: TEdit;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnChangeLocate: TButton;
    btnExcelLocate: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdOncate1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdOncate1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdOncate2ButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnAddOncate1Click(Sender: TObject);
    procedure btnRegistOncate1Click(Sender: TObject);
    procedure btnCancelOncate1Click(Sender: TObject);
    procedure grdOncate1ButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnOncate1FindClick(Sender: TObject);
    procedure btnCate1FindClick(Sender: TObject);
    procedure grdCate1RowChanging(Sender: TObject; OldRow, NewRow: Integer;

      var Allow: Boolean);
    procedure btnObjCateFindClick(Sender: TObject);
    procedure btnBookSizeFindClick(Sender: TObject);
    procedure btnLocateFindClick(Sender: TObject);
    procedure grdOncate2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdCate1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdCate2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdBookSizeGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdLocateGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure MainPageControlChange(Sender: TObject);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure edtOncate1CodeExit(Sender: TObject);
    procedure btnAddOncate2Click(Sender: TObject);
    procedure btnCancelOncate2Click(Sender: TObject);
    procedure btnRegistOncate2Click(Sender: TObject);
    procedure edtOncate22CodeExit(Sender: TObject);
    procedure btnAddCate1Click(Sender: TObject);
    procedure edtCate1CodeExit(Sender: TObject);
    procedure btnCancelCate1Click(Sender: TObject);
    procedure btnRegistCate1Click(Sender: TObject);
    procedure grdCate1ButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnAddCate2Click(Sender: TObject);
    procedure btnRegistCate2Click(Sender: TObject);
    procedure btnCancelCate2Click(Sender: TObject);
    procedure grdCate2ButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure edtCate22CodeExit(Sender: TObject);
    procedure btnAddObjCateClick(Sender: TObject);
    procedure edtObjCodeExit(Sender: TObject);
    procedure btnRegistObjCateClick(Sender: TObject);
    procedure btnCancelObjCateClick(Sender: TObject);
    procedure grdObjCateButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnAddBookSizeClick(Sender: TObject);
    procedure edtBookSizeExit(Sender: TObject);
    procedure btnRegistBookSizeClick(Sender: TObject);
    procedure btnCancelBookSizeClick(Sender: TObject);
    procedure grdBookSizeButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnAddLocateClick(Sender: TObject);
    procedure btnCancelLocateClick(Sender: TObject);
    procedure edtLocateCodeExit(Sender: TObject);
    procedure btnRegistLocateClick(Sender: TObject);
    procedure grdLocateButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnChangeOncateClick(Sender: TObject);
    procedure btnChangeCateClick(Sender: TObject);
    procedure btnChangeLocateClick(Sender: TObject);
    procedure btnRegistOncate3Click(Sender: TObject);
    procedure cmbbxOncateKindChange(Sender: TObject);
    procedure grdLocateClickSort(Sender: TObject; ACol: Integer);
    procedure grdLocateGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdLocateCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure cmbbxSectorCodeKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxSectorCodeChange(Sender: TObject);
    procedure edtLayerSortExit(Sender: TObject);
    procedure btnExcelLocateClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    nMainKind : integer;
    procedure Oncate2DataFetch(iRow: Integer);
    procedure Cate2DataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM141: TBM141;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uTransFind, uBM141_1, uBM141_2, uDataUnit;

procedure TBM141.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  //--if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM141.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..10] then ExportCellAsString := True;
  //--if GridCol in [6..11] then ExportCellAsString := False;
end;

procedure TBM141.btnAddBookSizeClick(Sender: TObject);
begin
  BookSize11Panel.Visible := True;
  Label39.Caption := '분류관리 - 등록';
  btnRegistBookSize.Caption := '등록';
  edtBookSize.ReadOnly := False;
  nMainKind := 1;
  edtBookSize.Clear;
  edtBookName.Clear;
  edtBookMark.Clear;
  edtBookSize.SetFocus;
end;

procedure TBM141.btnAddCate1Click(Sender: TObject);
begin
  Cate11Panel.Visible := True;
  Label21.Caption := '대분류관리 - 등록';
  btnRegistCate1.Caption := '등록';
  edtOncate1Code.ReadOnly := False;
  nMainKind := 1;
  edtCate1Code.Clear;
  edtCate1Name.Clear;
  edtCate1Code.SetFocus;
end;

procedure TBM141.btnAddCate2Click(Sender: TObject);
begin
  Cate12Panel.Visible := True;
  Label28.Caption := '중분류관리 - 등록';
  btnRegistCate2.Caption := '등록';
  edtCate22Code.ReadOnly := False;
  nMainKind := 1;
  edtCate21Code.Text := grdCate1.Cells[0, grdCate1.Row];
  edtCate22Code.Clear;
  edtCate22Name.Clear;
  edtCate22Code.SetFocus;
end;

procedure TBM141.btnAddLocateClick(Sender: TObject);
var
  i : integer;
begin
  Locate11Panel.Left := 290;
  Locate11Panel.Top := 36;
  Locate11Panel.Visible := True;

  Label45.Caption := '서가위치관리 - 등록';
  btnRegistLocate.Caption := '등록';
  edtLocateCode.ReadOnly := False;
  nMainKind := 1;
  lblLocatebranchName.Caption := cmbbxBranch.Items[cmbbxBranch.ItemIndex];

  SQLText := 'select * from locate_sector order by sector_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxSectorCode.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxSectorCode.Items.AddObject(FieldByName('sector_code').AsString, TObject(FieldByName('sector_name').AsInteger));
      Next;
    end;
  end;

  edtLocateCode.Clear;
  cmbbxSectorCode.ItemIndex := -1;
  edtSectorName.Clear;
  edtStandCode.Clear;
  edtStandName.Clear;
  edtLayerNo.Clear;
  edtLayerSort.Clear;
  edtLayerName.Clear;
  edtStandInfo.Clear;
  edtImageInfo.Clear;

  cmbbxSectorCode.SetFocus;
end;

procedure TBM141.btnAddObjCateClick(Sender: TObject);
begin
  ObjCate11Panel.Visible := True;
  Label34.Caption := '분류관리 - 등록';
  btnRegistObjCate.Caption := '등록';
  edtObjCode.ReadOnly := False;
  nMainKind := 1;
  edtObjCode.Clear;
  edtObjName.Clear;
  edtObjCode.SetFocus;
end;

procedure TBM141.btnAddOncate1Click(Sender: TObject);
begin
  Oncate11Panel.Visible := True;
  lblManage11Label.Caption := '대분류관리 - 등록';
  btnRegistOncate1.Caption := '등록';
  edtOncate1Code.ReadOnly := False;
  nMainKind := 1;
  edtOncate1Code.Clear;
  edtOncate1Name.Clear;
  edtOncate1Code.SetFocus;
end;

procedure TBM141.btnAddOncate2Click(Sender: TObject);
begin
  Oncate12Panel.Visible := True;
  lblManage12Label.Caption := '중분류관리 - 등록';
  btnRegistOncate2.Caption := '등록';
  edtOncate22Code.ReadOnly := False;
  nMainKind := 1;
  edtOncate21Code.Text := grdOncate1.Cells[0, grdOncate1.Row];
  edtOncate22Code.Clear;
  edtOncate22Name.Clear;
  edtOncate22Code.SetFocus;
end;

procedure TBM141.btnBookSizeFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    GridClear(grdBookSize);
    SQLText := 'select * from booksize order by b_size ';
    with dm1.OraQuery1, grdBookSize do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('b_size').AsString;
          Cells[1, i] := FieldByName('b_sizename').AsString;
          Cells[2, i] := FieldByName('b_standard').AsString;
          AddButton(3, i, 30, 19, '수정', haCenter, vaCenter);
          AddButton(4, i, 30, 19, '삭제', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;
end;

procedure TBM141.btnCancelBookSizeClick(Sender: TObject);
begin
  BookSize11Panel.Visible := False;
end;

procedure TBM141.btnCancelCate1Click(Sender: TObject);
begin
  Cate11Panel.Visible := False;
end;

procedure TBM141.btnCancelCate2Click(Sender: TObject);
begin
  Cate12Panel.Visible := False;
end;

procedure TBM141.btnCancelLocateClick(Sender: TObject);
begin
  Locate11Panel.Visible := False;
end;

procedure TBM141.btnCancelObjCateClick(Sender: TObject);
begin
  ObjCate11Panel.Visible := False;
end;

procedure TBM141.btnCancelOncate1Click(Sender: TObject);
begin
  Oncate11Panel.Visible := False;
end;

procedure TBM141.btnCancelOncate2Click(Sender: TObject);
begin
  Oncate12Panel.Visible := False;
end;

procedure TBM141.btnCate1FindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  try
    GridClear(grdCate1);
    SQLText := 'select * from goodscategory1 order by cate1_code ';
    with dm1.OraQuery1, grdCate1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('cate1_code').AsString;
          Cells[1, i] := FieldByName('cate1_name').AsString;
          AddButton(2, i, 30, 19, '수정', haCenter, vaCenter);
          AddButton(3, i, 30, 19, '삭제', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    grdCate1.OnRowChanging(grdCate1, 0, 1, Allow);
  end;
end;

procedure TBM141.btnChangeCateClick(Sender: TObject);
begin
  if grdCate2.Row > 0 then begin
    try
      BM141_1 := TBM141_1.Create(Application);
      BM141_1.nKind := 12;
      BM141_1.edtCode1.Text := grdCate1.Cells[0, grdCate1.Row];
      BM141_1.edtName1.Text := grdCate1.Cells[1, grdCate1.Row];
      BM141_1.edtCode2.Text := grdCate2.Cells[0, grdCate2.Row];
      BM141_1.edtName2.Text := grdCate2.Cells[1, grdCate2.Row];
      BM141_1.ShowModal;
    finally
      BM141_1.Free;
    end;
    grdCate2.SetFocus;
  end;
end;

procedure TBM141.btnChangeLocateClick(Sender: TObject);
begin
  if grdLocate.Row > 0 then begin
    try
      BM141_2 := TBM141_2.Create(Application);
      BM141_2.nKind := 11;
      BM141_2.edtLocateCode.Text := grdLocate.Cells[1, grdLocate.Row];
      BM141_2.edtBranchCode.Text := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
      BM141_2.ShowModal;
    finally
      BM141_2.Free;
    end;
    grdLocate.SetFocus;
  end;
end;

procedure TBM141.btnChangeOncateClick(Sender: TObject);
begin
  if grdOncate2.Row > 0 then begin
    try
      BM141_1 := TBM141_1.Create(Application);
      BM141_1.nKind := 11;
      BM141_1.edtBookOrNot.Text := IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex]));
      BM141_1.edtCode1.Text := grdOncate1.Cells[0, grdOncate1.Row];
      BM141_1.edtName1.Text := grdOncate1.Cells[1, grdOncate1.Row];
      BM141_1.edtCode2.Text := grdOncate2.Cells[0, grdOncate2.Row];
      BM141_1.edtName2.Text := grdOncate2.Cells[1, grdOncate2.Row];
      BM141_1.ShowModal;
    finally
      BM141_1.Free;
    end;
    grdOncate2.SetFocus;
  end;
end;

procedure TBM141.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM141.btnExcelLocateClick(Sender: TObject);
begin
  if grdLocate.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  AdvGridExcelIO1.AdvStringGrid := grdLocate;
  ExcelExport1(grdLocate, AdvGridExcelIO1);
  grdLocate.Row := 1;
  grdLocate.SetFocus;
end;

procedure TBM141.btnLocateFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    GridClear(grdLocate);
    SQLText := 'select * '
             + 'from locate_base '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + 'order by branchcode, locate_code ';
    with dm1.OraQuery1, grdLocate do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := '';
          Cells[1, i] := COpy(FieldByName('locate_code').AsString,1,2) + '-'
                       + COpy(FieldByName('locate_code').AsString,3,2) + '-'
                       + COpy(FieldByName('locate_code').AsString,5,2) + '-'
                       + COpy(FieldByName('locate_code').AsString,7,2);
          Cells[2, i] := FieldByName('section_code').AsString;
          Cells[3, i] := FieldByName('section_name').AsString;
          Cells[4, i] := FieldByName('stand_code').AsString;
          Cells[5, i] := FieldByName('stand_name').AsString;
          Cells[6, i] := FieldByName('layer_no').AsString;
          Cells[7, i] := FieldByName('layer_sort').AsString;
          Cells[8, i] := FieldByName('layer_name').AsString;
          Cells[9, i] := FieldByName('stand_info').AsString;
          Cells[10,i] := FieldByName('image_info').AsString;
          AddButton(11, i, 30, 19, '수정', haCenter, vaCenter);
          AddButton(12, i, 30, 19, '삭제', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
        Row := 1;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    grdLocate.SetFocus;
  end;
end;

procedure TBM141.btnObjCateFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    GridClear(grdObjCate);
    SQLText := 'select * from objectcategory order by obj_code ';
    with dm1.OraQuery1, grdObjCate do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('obj_code').AsString;
          Cells[1, i] := FieldByName('obj_name').AsString;
          AddButton(2, i, 30, 19, '수정', haCenter, vaCenter);
          AddButton(3, i, 30, 19, '삭제', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;
end;

procedure TBM141.btnOncate1FindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  GridClear(grdOncate1);
  GridClear(grdOncate2);

  SQLText := 'select oncate_kind, oncate1_code, oncate1_name, use_or_not '
           + 'from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex])) + ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery1, grdOncate1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      First;
      BeginUpdate;
      RowCount := RecordCount + 1;
      for i := 1 to RecordCount do begin
        Cells[0, i] := FieldByName('oncate1_code').AsString;
        Cells[1, i] := FieldByName('oncate1_name').AsString;
        Cells[2, i] := '';  //--FieldByName('kind').AsString;
        AddButton(3, i, 30, 19, '수정', haCenter, vaCenter);
        AddButton(4, i, 30, 19, '삭제', haCenter, vaCenter);
        Cells[5, i] := FieldByName('use_or_not').AsString;
        Next;
      end;
      EndUpdate;
      OnRowChanging(grdOncate1, 0, 1, Allow);
    end else begin
      RowCount := 2;
    end;
  end;
end;

procedure TBM141.btnRegistBookSizeClick(Sender: TObject);
var
  xRegDate, xModDate : string;
begin
  if Length(edtBookSize.Text) = 0 then begin
    Application.MessageBox('코드는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtBookName.Text) = 0 then begin
    Application.MessageBox('분류명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if nMainKind = 1 then begin
    xRegDate := FormatDateTime('yyyymmdd', Now());
    xModDate := '';
  end else if nMainKind = 2 then begin
    xRegDate := '';
    xModDate := FormatDateTime('yyyymmdd', Now());
  end else if nMainKind = 3 then begin
    xRegDate := '';
    xModDate := '';
  end;

  dm1.OraSession1.StartTransaction;
  try
    if nMainKind = 1 then begin
      SQLText := 'insert into booksize (B_Size, B_SizeName, B_Standard, Emp_No, Reg_Date, Mod_Date) '
               + 'values ('
               + ' '   + edtBookSize.Text + ', '
               + ' ''' + edtBookName.Text + ''', '
               + ' ''' + edtBookMark.Text + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + xRegDate + ''', '
               + ' ''' + xModDate + ''') ';
    end else if nMainKind = 2 then begin
      SQLText := 'update booksize set '
               + ' B_SizeName = ''' + edtBookName.Text + ''', '
               + ' B_Standard = ''' + edtBookMark.Text + ''', '
               + ' Emp_No = ''' + MainForm.UserCode + ''', '
               + ' Mod_date = ''' + xModDate + ''' '
               + 'where B_Size = ' + edtBookSize.Text + ' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from booksize where B_Size = ' + edtBookSize.Text + ' ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    if nMainKind = 1 then begin
      Application.MessageBox('분류를 등록하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('분류를 수정하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('분류를 삭제하였습니다.', '확인', MB_OK);
    end;
  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('분류 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('분류 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('분류 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  BookSize11Panel.Visible := False;
  btnBookSizeFind.OnClick(Self);
  edtBookSize.Clear;
  edtBookName.Clear;
  edtBookMark.Clear;
end;

procedure TBM141.btnRegistCate1Click(Sender: TObject);
var
  xRegDate, xModDate : string;
begin
  if Length(edtCate1Code.Text) = 0 then begin
    Application.MessageBox('종별코드는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtCate1Name.Text) = 0 then begin
    Application.MessageBox('종별분류명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if nMainKind = 1 then begin
    xRegDate := FormatDateTime('yyyymmdd', Now());
    xModDate := '';
  end else if nMainKind = 2 then begin
    xRegDate := '';
    xModDate := FormatDateTime('yyyymmdd', Now());
  end else if nMainKind = 3 then begin
    xRegDate := '';
    xModDate := '';
  end;

  dm1.OraSession1.StartTransaction;
  try
    if nMainKind = 1 then begin
      SQLText := 'insert into goodscategory1 (Cate1_code, Cate1_Name, Reg_date, Emp_No, Mod_Date) '
               + 'values ('
               + ' ''' + edtCate1Code.Text + ''', '
               + ' ''' + edtCate1Name.Text + ''', '
               + ' ''' + xRegDate + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + xModDate + ''') ';
    end else if nMainKind = 2 then begin
      SQLText := 'update goodscategory1 set '
               + ' Cate1_Name = ''' + edtCate1Name.Text + ''', '
               + ' Emp_No = ''' + MainForm.UserCode + ''', '
               + ' Mod_Date = ''' + xModDate + ''' '
               + 'where Cate1_Code = ''' + edtCate1Code.Text + ''' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from goodscategory1 where Cate1_Code = ''' + edtCate1Code.Text + ''' ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    if nMainKind = 1 then begin
      Application.MessageBox('종별분류 대분류를 등록하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('종별분류 대분류를 수정하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('종별분류 대분류를 삭제하였습니다.', '확인', MB_OK);
    end;
  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('종별분류 대분류 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('종별분류 대분류 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('종별분류 대분류 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Cate11Panel.Visible := False;
  btnCate1Find.OnClick(Self);
  edtCate1Code.Clear;
  edtCate1Name.Clear;
end;

procedure TBM141.btnRegistCate2Click(Sender: TObject);
var
  xRegDate, xModDate : string;
  Allow : Boolean;
begin
  if Length(edtCate22Code.Text) = 0 then begin
    Application.MessageBox('종별코드는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtCate22Name.Text) = 0 then begin
    Application.MessageBox('분류명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if nMainKind = 1 then begin
    xRegDate := FormatDateTime('yyyymmdd', Now());
    xModDate := '';
  end else if nMainKind = 2 then begin
    xRegDate := '';
    xModDate := FormatDateTime('yyyymmdd', Now());
  end else if nMainKind = 3 then begin
    xRegDate := '';
    xModDate := '';
  end;

  dm1.OraSession1.StartTransaction;
  try
    if nMainKind = 1 then begin
      SQLText := 'insert into goodscategory2 (Cate1_code, Cate2_Code, Cate2_Name, Reg_date, Emp_No, Mod_Date) '
               + 'values ('
               + ' ''' + edtCate21Code.Text + ''', '
               + ' ''' + edtCate22Code.Text + ''', '
               + ' ''' + edtCate22Name.Text + ''', '
               + ' ''' + xRegDate + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + xModDate + ''') ';
    end else if nMainKind = 2 then begin
      SQLText := 'update goodscategory2 set '
               + ' Cate2_Name = ''' + edtCate22Name.Text + ''', '
               + ' Emp_No = ''' + MainForm.UserCode + ''', '
               + ' Mod_Date = ''' + xModDate + ''' '
               + 'where Cate1_Code = ''' + edtCate21Code.Text + ''' '
               + '  and Cate2_Code = ''' + edtCate22Code.Text + ''' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from goodscategory2 '
               + 'where Cate1_Code = ''' + edtCate21Code.Text + ''' '
               + '  and Cate2_Code = ''' + edtCate22Code.Text + ''' ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    if nMainKind = 1 then begin
      Application.MessageBox('종별분류 중분류를 등록하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('종별분류 중분류를 수정하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('종별분류 중분류를 삭제하였습니다.', '확인', MB_OK);
    end;
  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('종별분류 중분류 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('종별분류 중분류 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('종별분류 중분류 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Cate12Panel.Visible := False;
  grdCate1.OnRowChanging(grdCate1, 0, grdCate1.Row, Allow);
  edtCate21Code.Clear;
  edtCate22Code.Clear;
  edtCate22Name.Clear;
end;

procedure TBM141.btnRegistLocateClick(Sender: TObject);
var
  xSectionKind, xStandInfo : string;
begin
  if cmbbxSectorCode.ItemIndex = -1 then begin
    Application.MessageBox('구역번호는필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtSectorName.Text) = 0 then begin
    Application.MessageBox('구역명칭은필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if Length(edtStandCode.Text) = 0 then begin
    Application.MessageBox('서가번호는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtStandName.Text) = 0 then begin
    Application.MessageBox('서가명칭은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if Length(edtLayerNo.Text) = 0 then begin
    Application.MessageBox('열번호는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtLayerSort.Text) = 0 then begin
    Application.MessageBox('열번호 분류순서 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if Length(edtLayerName.Text) = 0 then begin
    Application.MessageBox('열분류이름은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  dm1.OraSession1.Commit;
  try
    if nMainKind = 1 then begin
      {
      SQLText := 'select * from locate_sector where sector_code = ''' + cmbbxSectorCode.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        edtLocateCode.Text := FieldByName('sector_name').AsString + edtStandCode.Text + edtLayerNo.Text + edtLayerSort.Text;
      end;
      }
      edtLocateCode.Text := edtSectorCode.Text + edtStandCode.Text + edtLayerNo.Text + edtLayerSort.Text;

      SQLText := 'select * from locate_base '
               + 'where BranchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and Locate_Code = ''' + edtLocateCode.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          dm1.OraSession1.Rollback;
          Application.MessageBox('이미 등록된 자료입니다.', '확인', MB_OK);
          Exit;
        end;
      end;

      SQLText := 'insert into locate_base (branchcode, locate_code, section_code, section_name, '
               + ' stand_code, stand_name, layer_no, layer_sort, layer_name, stand_info, image_info) '
               + 'values ('
               + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
               + ' ''' + edtLocateCode.Text + ''', '
               + ' ''' + cmbbxSectorCode.Text + ''', '
               + ' ''' + edtSectorName.Text + ''', '
               + ' ''' + edtStandCode.Text + ''', '
               + ' ''' + edtStandName.Text + ''', '
               + ' ''' + edtLayerNo.Text + ''', '
               + ' ''' + edtLayerSort.Text + ''', '
               + ' ''' + edtLayerName.Text + ''', '
               + ' ''' + edtStandInfo.Text + ''', '
               + ' ''' + edtImageInfo.Text + ''') ';
    end else if nMainKind = 2 then begin
      {
      if cmbbxSectorCode.ItemIndex <> -1 then begin
        edtStandInfo.Text := cmbbxSectorCode.Text;
        if edtStandCode.Text <> '' then
          edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text));
        if edtStandName.Text <> '' then
          edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' / ' + edtStandName.Text;
        if edtLayerNo.Text <> '' then
          edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerNo.Text)) + ' / ' + edtStandName.Text;
        if edtLayerSort.Text <> '' then
          edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerNo.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerSort.Text)) + ' / ' + edtStandName.Text;
      end;
      }
      SQLText := 'update locate_base set '
               + ' section_code = ''' + cmbbxSectorCode.Text + ''', '
               + ' section_name = ''' + edtSectorName.Text + ''', '
               + ' stand_code = ''' + edtStandCode.Text + ''', '
               + ' stand_name = ''' + edtStandName.Text + ''', '
               + ' layer_no = ''' + edtLayerNo.Text + ''', '
               + ' layer_sort = ''' + edtLayerSort.Text + ''', '
               + ' layer_name = ''' + edtLayerName.Text + ''', '
               + ' stand_info = ''' + edtStandInfo.Text + ''', '
               + ' image_info = ''' + edtImageInfo.Text + ''' '
               + 'where BranchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and Locate_Code = ''' + edtLocateCode.Text + ''' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from locate_base '
               + 'where BranchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and Locate_Code = ''' + edtLocateCode.Text + ''' ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    if nMainKind = 1 then begin
      Application.MessageBox('위치분류를 등록하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('위치분류를 수정하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('위치분류를 삭제하였습니다.', '확인', MB_OK);
    end;
    Locate11Panel.Visible := False;

    if (nMainKind = 1) or (nMainKind = 3) then begin
      btnLocateFind.OnClick(Self);
    end else begin
      grdLocate.BeginUpdate;
      grdLocate.Cells[4, grdLocate.Row] := edtStandCode.Text;
      grdLocate.Cells[5, grdLocate.Row] := edtStandName.Text;
      grdLocate.Cells[6, grdLocate.Row] := edtLayerNo.Text;
      grdLocate.Cells[7, grdLocate.Row] := edtLayerSort.Text;
      grdLocate.Cells[8, grdLocate.Row] := edtLayerName.Text;
      grdLocate.Cells[9, grdLocate.Row] := edtStandInfo.Text;
      grdLocate.Cells[10,grdLocate.Row] := edtImageInfo.Text;
      grdLocate.EndUpdate;
    end;
    edtLocateCode.Clear;
    //--edtLocateName.Clear;
    //--edtLocateRemark.Clear;
    //--edtLocateSort.Clear;
  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('위치분류 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('위치분류 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('위치분류 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM141.btnRegistObjCateClick(Sender: TObject);
begin
  if Length(edtObjCode.Text) = 0 then begin
    Application.MessageBox('분류코드는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtObjName.Text) = 0 then begin
    Application.MessageBox('분류명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    if nMainKind = 1 then begin
      SQLText := 'insert into objectcategory (Obj_Code, Obj_Name) '
               + 'values ('
               + ' '   + edtObjCode.Text + ', '
               + ' ''' + edtObjName.Text + ''') ';
    end else if nMainKind = 2 then begin
      SQLText := 'update objectcategory set Obj_Name = ''' + edtObjName.Text + ''' '
               + 'where Obj_Code = ' + edtObjCode.Text + ' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from objectcategory where Obj_Code = ' + edtObjCode.Text + ' ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    if nMainKind = 1 then begin
      Application.MessageBox('분류를 등록하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('분류를 수정였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('분류를 삭제하였습니다.', '확인', MB_OK);
    end;
  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('분류 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('분류 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('분류 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  ObjCate11Panel.Visible := False;
  btnObjCateFind.OnClick(Self);
  edtObjCode.Clear;
  edtObjName.Clear;
end;

procedure TBM141.btnRegistOncate1Click(Sender: TObject);
var
  xRegDate, xModDate, xKind, xUseOrNot : string;
begin
  if Length(edtOncate1Code.Text) = 0 then begin
    Application.MessageBox('분류코드는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtOncate1Name.Text) = 0 then begin
    Application.MessageBox('분류명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if nMainKind = 1 then begin
    xRegDate := FormatDateTime('yyyymmdd', Now());
    xModDate := '';
  end else if nMainKind = 2 then begin
    xRegDate := '';
    xModDate := FormatDateTime('yyyymmdd', Now());
  end else if nMainKind = 3 then begin
    xRegDate := '';
    xModDate := '';
  end;

  xKind := IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex]));
  xUseOrNot := '0';

  dm1.OraSession1.StartTransaction;
  try
    if nMainKind = 1 then begin
      SQLText := 'insert into onlinecategory1 (oncate_kind, Oncate1_code, Oncate1_Name, '
               + '  Reg_date, Emp_No, Mod_Date, Use_Or_Not) '
               + 'values ('
               + ' ''' + xKind + ''', '
               + ' ''' + edtOncate1Code.Text + ''', '
               + ' ''' + edtOncate1Name.Text + ''', '
               + ' ''' + xRegDate + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + xModDate + ''', '
               + ' ''' + xUseOrNot + ''') ';
    end else if nMainKind = 2 then begin
      SQLText := 'update onlinecategory1 set '
               + ' Oncate1_Name = ''' + edtOncate1Name.Text + ''', '
               + ' Emp_No = ''' + MainForm.UserCode + ''', '
               + ' Mod_Date = ''' + xModDate + ''' '
               + 'where oncate_kind = ''' + xKind + ''' '
               + '  and Oncate1_Code = ''' + edtOncate1Code.Text + ''' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from onlinecategory1 '
               + 'where oncate_kind = ''' + xKind + ''' '
               + '  and Oncate1_Code = ''' + edtOncate1Code.Text + ''' ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;

    edtOncate1Code.Clear;
    edtOncate1Name.Clear;
    Oncate11Panel.Visible := False;

    if nMainKind = 1 then begin
      Application.MessageBox('내용분류 대분류를 등록하였습니다.', '확인', MB_OK);
      btnOncate1Find.OnClick(Self);
    end else if nMainKind = 2 then begin
      Application.MessageBox('내용분류 대분류를 수정하였습니다.', '확인', MB_OK);
      SQLText := 'select oncate1_code, oncate1_name, decode(use_or_not, ''0'', ''도서'', ''도서외'') kind '
               + 'from onlinecategory1 '
               + 'where oncate1_code = ' + grdOncate1.Cells[0, grdOncate1.Row] + ' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          grdOncate1.BeginUpdate;
          grdOncate1.Cells[1, grdOncate1.Row] := FieldByName('oncate1_name').AsString;
          grdOncate1.Cells[2, grdOncate1.Row] := FieldByName('kind').AsString;
          grdOncate1.EndUpdate;
        end;
      end;
    end else if nMainKind = 3 then begin
      Application.MessageBox('내용분류 대분류를 삭제하였습니다.', '확인', MB_OK);
      btnOncate1Find.OnClick(Self);
    end;
  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('내용분류 대분류 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('내용분류 대분류 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('내용분류 대분류 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM141.btnRegistOncate2Click(Sender: TObject);
var
  xRegDate, xModDate, xKind, xUseOrNot : string;
  Allow : Boolean;
begin
  if Length(edtOncate22Code.Text) = 0 then begin
    Application.MessageBox('분류코드는 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;
  if Length(edtOncate22Name.Text) = 0 then begin
    Application.MessageBox('분류명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if nMainKind = 1 then begin
    xRegDate := FormatDateTime('yyyymmdd', Now());
    xModDate := '';
  end else if nMainKind = 2 then begin
    xRegDate := '';
    xModDate := FormatDateTime('yyyymmdd', Now());
  end else if nMainKind = 3 then begin
    xRegDate := '';
    xModDate := '';
  end;

  xKind := IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex]));
  xUseOrNot := '0';

  dm1.OraSession1.StartTransaction;
  try
    if nMainKind = 1 then begin
      SQLText := 'insert into onlinecategory2 (oncate_kind, Oncate1_code, OnCate2_Code, '
               + '  Oncate2_Name, Reg_date, Emp_No, Mod_Date, Use_Or_Not) '
               + 'values ('
               + ' ''' + xKind + ''', '
               + ' ''' + edtOncate21Code.Text + ''', '
               + ' ''' + edtOncate22Code.Text + ''', '
               + ' ''' + edtOncate22Name.Text + ''', '
               + ' ''' + xRegDate + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + xModDate + ''', '
               + ' ''' + xUseOrNot + ''') ';
    end else if nMainKind = 2 then begin
      SQLText := 'update onlinecategory2 set '
               + ' Oncate2_Name = ''' + edtOncate22Name.Text + ''', '
               + ' Emp_No = ''' + MainForm.UserCode + ''', '
               + ' Mod_Date = ''' + xModDate + ''' '
               + 'where oncate_kind = ''' + xKind + ''' '
               + '  and Oncate1_Code = ''' + edtOncate21Code.Text + ''' '
               + '  and Oncate2_Code = ''' + edtOncate22Code.Text + ''' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from onlinecategory2 '
               + 'where oncate_kind = ''' + xKind + ''' '
               + '  and Oncate1_Code = ''' + edtOncate21Code.Text + ''' '
               + '  and Oncate2_Code = ''' + edtOncate22Code.Text + ''' ';
    end;
        with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;

    edtOncate21Code.Clear;
    edtOncate22Code.Clear;
    edtOncate22Name.Clear;
    Oncate12Panel.Visible := False;
    if nMainKind = 1 then begin
      Application.MessageBox('내용분류 중분류를 등록하였습니다.', '확인', MB_OK);
      grdOncate1.OnRowChanging(grdOncate1, 0, grdOncate1.Row, Allow);
    end else if nMainKind = 2 then begin
      Application.MessageBox('내용분류 중분류를 수정하였습니다.', '확인', MB_OK);
      SQLText := 'select oncate1_code, oncate2_code, oncate2_name '
               + 'from onlinecategory2 '
               + 'where oncate1_code = ' + grdOncate1.Cells[0, grdOncate1.Row] + ' '
               + '  and oncate2_code = ' + grdOncate2.Cells[0, grdOncate2.Row] + ' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          grdOncate2.BeginUpdate;
          grdOncate2.Cells[1, grdOncate2.Row] := FieldByName('oncate2_name').AsString;
        end;
        grdOncate2.EndUpdate;
      end;
    end else if nMainKind = 3 then begin
      Application.MessageBox('내용분류 중분류를 삭제하였습니다.', '확인', MB_OK);
      grdOncate1.OnRowChanging(grdOncate1, 0, grdOncate1.Row, Allow);
    end;
  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('내용분류 중분류 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('내용분류 중분류 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('내용분류 중분류 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM141.btnRegistOncate3Click(Sender: TObject);
var
  xRegDate, xModDate : string;
  Allow : Boolean;
begin

end;

procedure TBM141.Cate2DataFetch(iRow: Integer);
var
  i : integer;
begin
  GridClear(grdCate2);
  try
    SQLText := 'select * from goodscategory2 '
             + 'where cate1_code = ''' + grdCate1.Cells[0, iRow] + ''' '
             + 'order by cate1_code, cate2_code ';
    with dm1.OraQuery5, grdCate2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('cate2_code').AsString;
          Cells[1, i] := FieldByName('cate2_name').AsString;
          AddButton(2, i, 32, 19, '수정', haCenter, vaCenter);
          AddButton(3, i, 32, 19, '삭제', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        grdCate2.RowCount := 2;
      end;
    end;
  finally

  end;
end;

procedure TBM141.cmbbxSectorCodeChange(Sender: TObject);
begin
  edtSectorCode.Text := Format('%2.2d', [Integer(cmbbxSectorCode.Items.Objects[cmbbxSectorCode.ItemIndex])]);
  if cmbbxSectorCode.ItemIndex <> -1 then begin
    edtStandInfo.Text := cmbbxSectorCode.Text;
    if edtStandCode.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text));
    if edtStandName.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' / ' + edtStandName.Text;
    if edtLayerNo.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerNo.Text)) + ' / ' + edtStandName.Text;
    if edtLayerSort.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerNo.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerSort.Text)) + ' / ' + edtStandName.Text;
  end;
end;

procedure TBM141.cmbbxSectorCodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM141.cmbbxBranchChange(Sender: TObject);
begin
  btnLocateFind.OnClick(Self);
  grdLocate.SetFocus;
end;

procedure TBM141.cmbbxOncateKindChange(Sender: TObject);
begin
  btnOncate1Find.OnClick(Self);
end;

procedure TBM141.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM141.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select * from branch_kind where kind <> ''0''order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncateKind.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxOncateKind.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxOncateKind.ItemIndex := 0;
  end;
end;

procedure TBM141.FormShow(Sender: TObject);
begin
  lblBranchName.Caption := MainForm.UserBranchName;
  Oncate11Panel.Visible := False;
  Oncate12Panel.Visible := False;
  Cate11Panel.Visible := False;
  Cate12Panel.Visible := False;
  ObjCate11Panel.Visible := False;
  BookSize11Panel.Visible := False;
  Locate11Panel.Visible := False;

  MainPageControl.ActivePageIndex := 0;
  btnOncate1Find.OnClick(Self);
  MainPageControl.ActivePageIndex := 1;
  btnCate1Find.OnClick(Self);
  MainPageControl.ActivePageIndex := 2;
  btnObjCateFind.OnClick(Self);
  MainPageControl.ActivePageIndex := 3;
  btnBookSizeFind.OnClick(Self);
  MainPageControl.ActivePageIndex := 4;
  btnLocateFind.OnClick(Self);
  MainPageControl.ActivePageIndex := 4;
end;

procedure TBM141.grdOncate2ButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  grdOncate2.Row := ARow;
  isData := True;
  
  if isData then begin
    Oncate12Panel.Visible := True;
    edtOncate21Code.ReadOnly := True;
    edtOncate22Code.ReadOnly := True;

    edtOncate21Code.Text := grdOncate1.Cells[0, grdOncate1.Row];
    edtOncate22Code.Text := grdOncate2.Cells[0, ARow];
    edtOncate22Name.Text := grdOncate2.Cells[1, ARow];

    if (ARow > 0) and (ACol = 3) then begin
      btnRegistOncate2.Caption := '수정';
      lblManage12Label.Caption := '중분류관리 - 수정';
      nMainKind := 2;
      edtOncate22Name.SetFocus;
    end else if (ARow > 0) and (ACol = 4) then begin
      btnRegistOncate2.Caption := '삭제';
      lblManage12Label.Caption := '중분류관리 - 삭제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM141.grdOncate2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2..3]) then HAlign := taCenter;
end;

procedure TBM141.MainPageControlChange(Sender: TObject);
begin
  case MainPageControl.ActivePageIndex of
    0 : grdOncate1.SetFocus;
    1 : grdCate1.SetFocus;
    2 : grdObjCate.SetFocus;
    3 : grdBookSize.SetFocus;
    4 : grdLocate.SetFocus;
  end;
end;

procedure TBM141.Oncate2DataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
begin
  GridClear(grdOncate2);
  SQLText := 'select oncate_kind, oncate1_code, oncate2_code, oncate2_name, use_or_not, floor_name '
           + 'from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex])) + ''' '
           + '  and oncate1_code = ' + grdOncate1.Cells[0, iRow] + ' '
           + 'order by oncate_kind, oncate1_code, oncate2_code ';
  with dm1.OraQuery5, grdOncate2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
     if RecordCount <> 0 then begin
      First;
      BeginUpdate;
      RowCount := RecordCount + 1;
      for i := 1 to RecordCount do begin
        Cells[0, i] := FieldByName('oncate2_code').AsString;
        Cells[1, i] := FieldByName('oncate2_name').AsString;
        Cells[2, i] := '';  //--FieldByName('use_or_not').AsString;
        AddButton(3, i, 32, 19, '수정', haCenter, vaCenter);
        AddButton(4, i, 32, 19, '삭제', haCenter, vaCenter);
        Next;
      end;
      EndUpdate;
    end else begin
      RowCount := 2;
    end;
  end;
end;

procedure TBM141.grdBookSizeButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  isData := True;
  if (ARow > 0) and (ACol = 4) then begin
    try
      SQLText := 'select * from goods '
               + 'where goods_size = ' + grdBookSize.Cells[0, ARow] + ' '
               + '  and rownum = 1 ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount > 0) then begin
          Application.MessageBox('해당 분류에 도서정보가 연결되어 있습니다.', '확인', MB_OK);
          isData := False;
        end;
      end;
    finally

    end;
  end;

  if isData then begin
    BookSize11Panel.Visible := True;
    edtBookSize.ReadOnly := True;

    edtBookSize.Text := grdBookSize.Cells[0, ARow];
    edtBookName.Text := grdBookSize.Cells[1, ARow];
    edtBookMark.Text := grdBookSize.Cells[2, ARow];

    if (ARow > 0) and (ACol = 3) then begin
      btnRegistBookSize.Caption := '수정';
      Label39.Caption := '분류관리 - 수정';
      nMainKind := 2;
      edtBookName.SetFocus;
    end else if (ARow > 0) and (ACol = 4) then begin
      btnRegistBookSize.Caption := '삭제';
      Label39.Caption := '분류관리 - 삭제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM141.grdBookSizeGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 4]) then HAlign := taCenter;
end;

procedure TBM141.grdCate1ButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  isData := True;
  if (ARow > 0) and (ACol = 3) then begin
    try
      SQLText := 'select * from goods '
               + 'where cate1_code = ''' + grdCate1.Cells[0, ARow] + ''' '
               + '  and rownum = 1 ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount > 0) then begin
          Application.MessageBox('해당 대분류에 도서정보가 연결되어 있습니다.', '확인', MB_OK);
          isData := False;
        end;
      end;
    finally

    end;
  end;

  if isData then begin
    Cate11Panel.Visible := True;
    edtCate1Code.ReadOnly := True;

    edtCate1Code.Text := grdCate1.Cells[0, ARow];
    edtCate1Name.Text := grdCate1.Cells[1, ARow];
    if (ARow > 0) and (ACol = 2) then begin
      btnRegistCate1.Caption := '수정';
      Label21.Caption := '대분류관리 - 수정';
      nMainKind := 2;
      edtCate1Name.SetFocus;
    end else if (ARow > 0) and (ACol = 3) then begin
      btnRegistCate1.Caption := '삭제';
      Label21.Caption := '대분류관리 - 삭제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM141.grdCate1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
end;

procedure TBM141.grdCate1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  Cate2DataFetch(NewRow);
  grdCate1.SetFocus;
end;

procedure TBM141.grdCate2ButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  isData := True;
  if (ARow > 0) and (ACol = 3) then begin
    try
      SQLText := 'select * from goods '
               + 'where cate1_code = ' + grdCate1.Cells[0, grdCate1.Row] + ' '
               + '  and cate2_code = ' + grdCate2.Cells[0, ARow] + ' '
               + '  and rownum = 1 ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount > 0) then begin
          Application.MessageBox('해당 중분류에 도서정보가 연결되어 있습니다.', '확인', MB_OK);
          isData := False;
        end;
      end;
    finally

    end;
  end;

  if isData then begin
    Cate12Panel.Visible := True;
    edtCate21Code.ReadOnly := True;
    edtCate22Code.ReadOnly := True;

    edtCate21Code.Text := grdCate1.Cells[0, grdCate1.Row];
    edtCate22Code.Text := grdCate2.Cells[0, ARow];
    edtCate22Name.Text := grdCate2.Cells[1, ARow];

    if (ARow > 0) and (ACol = 2) then begin
      btnRegistCate2.Caption := '수정';
      Label28.Caption := '중분류관리 - 수정';
      nMainKind := 2;
      edtCate22Name.SetFocus;
    end else if (ARow > 0) and (ACol = 3) then begin
      btnRegistCate2.Caption := '삭제';
      Label28.Caption := '중분류관리 - 삭제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM141.grdCate2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
end;

procedure TBM141.grdLocateButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  i, xSectorIndex : integer;
  isData : Boolean;
begin
  isData := True;
  grdLocate.Row := ARow;
  if (ARow > 0) and (ACol = 12) then begin
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and locate1_code = ''' + StringReplace(grdLocate.Cells[1, ARow],'-','',[rfReplaceAll]) + ''' ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount > 0) then begin
        Application.MessageBox('해당 위치분류에 도서정보가 연결되어 있습니다.', '확인', MB_OK);
        isData := False;
      end;
    end;
  end;

  if isData then begin
    Locate11Panel.Left := 290;
    Locate11Panel.Top := 36;
    Locate11Panel.Visible := True;

    edtLocateCode.ReadOnly := True;

    i := 0;
    xSectorIndex := -1;

    SQLText := 'select * from locate_sector order by sector_code ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxSectorCode.Clear;
      for i := 0 to RecordCount-1 do begin
        cmbbxSectorCode.Items.AddObject(FieldByName('sector_code').AsString, TObject(FieldByName('sector_name').AsInteger));
        if FieldByName('sector_code').AsString = grdLocate.Cells[2, ARow] then xSectorIndex := i;
        Next;
      end;
      cmbbxSectorCode.ItemIndex := xSectorIndex;
    end;

    lblLocatebranchName.Caption := cmbbxBranch.Items[cmbbxBranch.ItemIndex];
    edtLocateCode.Text := StringReplace(grdLocate.Cells[1, ARow],'-','',[rfReplaceAll]);
    cmbbxSectorCode.ItemIndex := xSectorIndex;
    edtSectorName.Text := grdLocate.Cells[3, ARow];
    edtStandCode.Text := grdLocate.Cells[4, ARow];
    edtStandName.Text := grdLocate.Cells[5, ARow];
    edtLayerNo.Text := grdLocate.Cells[6, ARow];
    edtLayerSort.Text := grdLocate.Cells[7, ARow];
    edtLayerName.Text := grdLocate.Cells[8, ARow];
    edtStandInfo.Text := grdLocate.Cells[9, ARow];
    edtImageInfo.Text := grdLocate.Cells[10, ARow];

    if (ARow > 0) and (ACol = 11) then begin
      btnRegistLocate.Caption := '수정';
      Label45.Caption := '위치관리 - 수정';
      nMainKind := 2;
      edtLayerName.SetFocus;
    end else if (ARow > 0) and (ACol = 12) then begin
      btnRegistLocate.Caption := '삭제';
      Label45.Caption := '위치관리 - 삭제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM141.grdLocateCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..10] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM141.grdLocateClickSort(Sender: TObject; ACol: Integer);
begin
  with grdLocate do begin
    SortSettings.Column := ACol;
    QSort;
  end;
end;

procedure TBM141.grdLocateGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 2, 4, 6, 7, 10]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 5, 8, 9]) then HAlign := taLeftJustify;
end;

procedure TBM141.grdLocateGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..10 : AStyle := ssAlphabetic;
    //--   4 : AStyle := ssAlphaNumeric;
    //--5..6 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM141.grdObjCateButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  isData := True;
  if (ARow > 0) and (ACol = 3) then begin
    try
      SQLText := 'select * from goods '
               + 'where obj_code = ' + grdOncate1.Cells[0, ARow] + ' '
               + '  and rownum = 1 ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount > 0) then begin
          Application.MessageBox('해당 분류에 도서정보가 연결되어 있습니다.', '확인', MB_OK);
          isData := False;
        end;
      end;
    finally

    end;
  end;

  if isData then begin
    ObjCate11Panel.Visible := True;
    edtObjCode.ReadOnly := True;

    edtObjCode.Text := grdObjCate.Cells[0, ARow];
    edtObjName.Text := grdObjCate.Cells[1, ARow];

    if (ARow > 0) and (ACol = 2) then begin
      btnRegistObjCate.Caption := '수정';
      Label34.Caption := '분류관리 - 수정';
      nMainKind := 2;
      edtObjName.SetFocus;
    end else if (ARow > 0) and (ACol = 3) then begin
      btnRegistObjCate.Caption := '삭제';
      Label34.Caption := '분류관리 - 삭제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM141.grdOncate1ButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  grdOncate1.Row := ARow;
  isData := True;
  if (ARow > 0) and (ACol = 4) then begin
    SQLText := 'select * from onlinecategory2 '
             + 'where oncate_kind = ''' + IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex])) + ''' '
             + '  and oncate1_code = ' + grdOncate1.Cells[0, ARow] + ' ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount > 0) then begin
        Application.MessageBox('해당 대분류에 중분류가 연결되어 있습니다.', '확인', MB_OK);
        isData := False;
      end;
    end;
    if isData then begin
      SQLText := 'select * from goods '
               + 'where book_or_not = ''' + IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex])) + ''' '
               + '  and oncate1_code = ' + grdOncate1.Cells[0, ARow] + ' '
               + '  and rownum = 1 ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount > 0) then begin
          Application.MessageBox('해당 대분류에 도서정보가 연결되어 있습니다.', '확인', MB_OK);
          isData := False;
        end;
      end;
    end;
  end;

  if isData then begin
    Oncate11Panel.Visible := True;
    edtOncate1Code.ReadOnly := True;

    edtOncate1Code.Text := grdOncate1.Cells[0, ARow];
    edtOncate1Name.Text := grdOncate1.Cells[1, ARow];

    if (ARow > 0) and (ACol = 3) then begin
      btnRegistOncate1.Caption := '수정';
      lblManage11Label.Caption := '대분류관리 - 수정';
      nMainKind := 2;
      edtOncate1Name.SetFocus;
    end else if (ARow > 0) and (ACol = 4) then begin
      btnRegistOncate1.Caption := '삭제';
      lblManage11Label.Caption := '대분류관리 - 삭제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM141.grdOncate1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2..4]) then HAlign := taCenter;
end;

procedure TBM141.grdOncate1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  grdOncate1.SetFocus;
  if grdOncate1.Cells[0, 1] = '' then Exit;
  grdOncate2.Row := 1;
  Oncate2DataFetch(NewRow);
end;

procedure TBM141.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdOncate1.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM141.edtBookSizeExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if nMainKind = 2 then begin
    try
      SQLText := 'select * from booksize where b_size = ' + edtBookSize.Text + ' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if FieldByName('b_size').AsString = edtBookSize.Text then nPassCheck := 1;
      end;
    finally
      dm1.OraQuery7.Params.Clear;
      dm1.OraQuery7.Active := False;
    end;
  end;

  if (nPassCheck = 0) and (Length(edtBookSize.Text) <> 0) then begin
    try
      SQLText := 'select * from booksize where b_size = ' + edtBookSize.Text + ' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 분류코드 입니다.', '확인', MB_OK);
          edtBookSize.SetFocus;
        end;
      end;
    finally
      dm1.OraQuery7.Params.Clear;
      dm1.OraQuery7.Active := False;
    end;
  end;
end;

procedure TBM141.edtCate1CodeExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if nMainKind = 2 then begin
    try
      SQLText := 'select * from goodscategory1 where cate1_code = ''' + edtCate1Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if FieldByName('cate1_code').AsString = edtCate1Code.Text then nPassCheck := 1;
      end;
    finally

    end;
  end;

  if (nPassCheck = 0) and (Length(edtCate1Code.Text) <> 0) then begin
    try
      SQLText := 'select * from goodscategory1 where cate1_code = ''' + edtCate1Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 대분류코드 입니다.', '확인', MB_OK);
          edtCate1Code.SetFocus;
        end;
      end;
    finally

    end;
  end;
end;

procedure TBM141.edtCate22CodeExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if nMainKind = 2 then begin
    try
      SQLText := 'select * from goodscategory2 '
               + 'where cate1_code = ''' + edtCate21Code.Text + ''' '
               + '  and cate2_code = ''' + edtCate22Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (FieldByName('cate1_code').AsString = edtCate21Code.Text) and
           (FieldByName('cate2_code').AsString = edtCate22Code.Text) then nPassCheck := 1;
      end;
    finally

    end;
  end;

  if (nPassCheck = 0) and (Length(edtCate22Code.Text) <> 0) then begin
    try
      SQLText := 'select * from goodscategory2 '
               + 'where cate1_code = ''' + edtCate21Code.Text + ''' '
               + '  and cate2_code = ''' + edtCate22Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 중분류코드 입니다.', '확인', MB_OK);
          edtCate22Code.SetFocus;
        end;
      end;
    finally

    end;
  end;
end;

procedure TBM141.edtLayerSortExit(Sender: TObject);
begin
  if cmbbxSectorCode.ItemIndex <> -1 then begin
    edtStandInfo.Text := cmbbxSectorCode.Text;
    if edtStandCode.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text));
    if edtStandName.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' / ' + edtStandName.Text;
    if edtLayerNo.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerNo.Text)) + ' / ' + edtStandName.Text;
    if edtLayerSort.Text <> '' then
      edtStandInfo.Text := cmbbxSectorCode.Text + IntToStr(StrToInt(edtStandCode.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerNo.Text)) + ' -> ' + IntToStr(StrToInt(edtLayerSort.Text)) + ' / ' + edtStandName.Text;
  end;
end;

procedure TBM141.edtLocateCodeExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if nMainKind = 2 then begin
    try
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and locate_code = ''' + edtLocateCode.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (FieldByName('branchcode').AsString = IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]))) and
           (FieldByName('locate_code').AsString = edtLocateCode.Text) then nPassCheck := 1;
      end;
    finally

    end;
  end;

  if (nPassCheck = 0) and (Length(edtLocateCode.Text) <> 0) then begin
    try
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and locate_code = ''' + edtLocateCode.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 위치코드 입니다.', '확인', MB_OK);
          edtLocateCode.SetFocus;
        end;
      end;
    finally

    end;
  end;
end;

procedure TBM141.edtObjCodeExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if nMainKind = 2 then begin
    try
      SQLText := 'select * from objectcategory where obj_code = ' + edtObjCode.Text + ' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if FieldByName('obj_code').AsString = edtObjCode.Text then nPassCheck := 1;
      end;
    finally
      dm1.OraQuery7.Params.Clear;
      dm1.OraQuery7.Active := False;
    end;
  end;

  if (nPassCheck = 0) and (Length(edtObjCode.Text) <> 0) then begin
    try
      SQLText := 'select * from objectcategory where obj_code = ' + edtObjCode.Text + ' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 분류코드 입니다.', '확인', MB_OK);
          edtObjCode.SetFocus;
        end;
      end;
    finally
      dm1.OraQuery7.Params.Clear;
      dm1.OraQuery7.Active := False;
    end;
  end;
end;

procedure TBM141.edtOncate1CodeExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if StrToInt(Trim(edtOncate1Code.Text)) in [1..9] then edtOncate1Code.Text := '0' + IntToStr(StrToInt(Trim(edtOncate1Code.Text)));

  if nMainKind = 2 then begin
    try
      SQLText := 'select * from onlinecategory1 '
               + 'where oncate_kind = ''' + IntToStr(cmbbxOncateKind.ItemIndex+1) + ''' '
               + '  and oncate1_code = ''' + edtOncate1Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if FieldByName('oncate1_code').AsInteger = StrToInt(edtOncate1Code.Text) then nPassCheck := 1;
      end;
    finally

    end;
  end;

  if (nPassCheck = 0) and (Length(edtOncate1Code.Text) <> 0) then begin
    try
      SQLText := 'select * from onlinecategory1 '
               + 'where oncate_kind = ''' + IntToStr(cmbbxOncateKind.ItemIndex+1) + ''' '
               + '  and oncate1_code = ''' + edtOncate1Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 대분류코드 입니다.', '확인', MB_OK);
          edtOncate1Code.SetFocus;
        end;
      end;
    finally

    end;
  end;
end;

procedure TBM141.edtOncate22CodeExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if StrToInt(Trim(edtOncate21Code.Text)) in [1..9] then edtOncate21Code.Text := '0' + IntToStr(StrToInt(Trim(edtOncate21Code.Text)));

  if nMainKind = 2 then begin
    try
      SQLText := 'select * from onlinecategory2 '
               + 'where oncate_kind = ''' + IntToStr(cmbbxOncateKind.ItemIndex+1) + ''' '
               + '  and oncate1_code = ''' + edtOncate21Code.Text + ''' '
               + '  and oncate2_code = ''' + edtOncate22Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (FieldByName('oncate1_code').AsInteger = StrToInt(edtOncate21Code.Text)) and
           (FieldByName('oncate2_code').AsInteger = StrToInt(edtOncate22Code.Text)) then nPassCheck := 1;
      end;
    finally

    end;
  end;

  if (nPassCheck = 0) and (Length(edtOncate22Code.Text) <> 0) then begin
    try
      SQLText := 'select * from onlinecategory2 '
               + 'where oncate_kind = ''' + IntToStr(cmbbxOncateKind.ItemIndex+1) + ''' '
               + '  and oncate1_code = ''' + edtOncate21Code.Text + ''' '
               + '  and oncate2_code = ''' + edtOncate22Code.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 중분류코드 입니다.', '확인', MB_OK);
          edtOncate22Code.SetFocus;
        end;
      end;
    finally
      dm1.OraQuery7.Params.Clear;
      dm1.OraQuery7.Active := False;
    end;
  end;
end;

end.

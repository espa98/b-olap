unit uBM131;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM131 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label4: TLabel;
    Label5: TLabel;
    Detail1Panel: TPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtPubCode: TEdit;
    edtName: TEdit;
    edtAddress: TEdit;
    edtCategory: TEdit;
    edtItem: TEdit;
    edtBizNo: TMaskEdit;
    edtPost: TMaskEdit;
    Label23: TLabel;
    btnPostFind: TSpeedButton;
    cmbbxSelectKind: TComboBox;
    edtFindText: TEdit;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    edtCeo: TEdit;
    edtHomePage: TEdit;
    edtRegDate: TEdit;
    lblBranchName: TLabel;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    btnExcel: TLMDButton;
    Label1: TLabel;
    Detail2Panel: TPanel;
    Label22: TLabel;
    Label3: TLabel;
    Label36: TLabel;
    edtDetailBranchName: TEdit;
    edtDetailBizName: TEdit;
    chkbxDetailBizCodeAll: TCheckBox;
    edtDetailBizCode: TEdit;
    Label35: TLabel;
    edtGoodsCnt: TEdit;
    Label33: TLabel;
    edtPubIsbn: TEdit;
    btnIsbnAdd: TBitBtn;
    Label34: TLabel;
    lstbxPubIsbn: TListBox;
    grdMainBiz: TAdvStringGrid;
    edtFax: TEdit;
    Label11: TLabel;
    edtTel: TEdit;
    Label7: TLabel;
    btnIsbnDelete: TBitBtn;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    btnFind: TLMDButton;
    grdExcel: TAdvStringGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report131: TfrxReport;
    StringDS131: TfrxUserDataSet;
    btnPreview: TLMDButton;
    btnPrint: TLMDButton;
    Label14: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnPostFindClick(Sender: TObject);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxSelectKindChange(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtNameExit(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnIsbnAddClick(Sender: TObject);
    procedure btnIsbnDeleteClick(Sender: TObject);
    procedure edtDetailBizNameExit(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report131GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure edtFindTextEnter(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    nInsertCheck : integer;
    NewPubCode : string;
    StringArray : array of array of string;
    procedure InitDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM131: TBM131;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uPostFind, uBM130_2, uBM131_1, uBizFind1, uDataUnit;

procedure TBM131.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  //--if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM131.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..13] then ExportCellAsString := True;
end;

procedure TBM131.btnCancelClick(Sender: TObject);
var
  i : integer;
begin
  MainPanel.Enabled := True;

  if btnRegist.Tag = 1 then begin
    if nInsertCheck = 0 then begin
      DetailDataFetch(grdMain.Row);
    end else begin
      cmbbxSelectKind.ItemIndex := 0;
      edtFindText.Text := edtName.Text;
      btnFind.OnClick(Self);
    end;
  end;
  if btnModify.Tag = 1 then begin
    with grdMain do begin
      BeginUpdate;
      //--Base info
      Cells[1, Row] := edtPubCode.Text;
      Cells[2, Row] := edtName.Text;
      Cells[5, Row] := edtCeo.Text;
      Cells[6, Row] := edtBizNo.Text;
      Cells[10, Row] := edtRegDate.Text;
      Cells[7, Row] := edtPost.Text;
      Cells[15, Row] := edtAddress.Text;
      Cells[8, Row] := edtCategory.Text;
      Cells[9, Row] := edtItem.Text;
      Cells[16, Row] := edtTel.Text;
      Cells[12, Row] := edtFax.Text;
      Cells[11, Row] := edtHomePage.Text;
      Cells[39, Row] := edtGoodsCnt.Text;
      //--PubIsbn Info
      Cells[21, Row] := '';
      for i := 0 to lstbxPubIsbn.Items.Count-1 do begin
        if i <> 0 then Cells[21, Row] := Cells[21, Row] + ';';
        Cells[21, Row] := Cells[21, Row] + lstbxPubIsbn.Items.Strings[i];
      end;
      Cells[3, Row] := Cells[21, Row];
      //--Branch Info
      Cells[24, Row] := edtDetailBizName.Text;
      Cells[23, Row] := edtDetailBizCode.Text;
      GridClear(grdMainBiz);
      grdMainBiz.RowCount := 2;
      EndUpdate;
    end;
    DetailDataFetch(grdMain.Row);
  end;

  btnRegist.Enabled := True;
  btnModify.Enabled := True;
  btnClose.Enabled := True;

  btnRegist.Caption := '등록(F8)';
  btnModify.Caption := '수정(F9)';
  btnRegist.Tag := 0;
  btnModify.Tag := 0;

  chkbxDetailBizCodeAll.Checked := False;

  DetailPanel.Enabled := False;
end;

procedure TBM131.btnModifyClick(Sender: TObject);
var
  xModDate : string;
  i, ARow : Integer;
begin
  ARow := grdMain.Row;

  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnModify.Caption := '수정완료(F9)';
    DetailPanel.Enabled := True;
  end else if btnModify.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('출판사명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    try
      {
      SQLText := 'select * from pub where pubcode = ''' + edtPubCode.Text + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          Application.MessageBox('출판사정보가 존재하지 않습니다.', '경고', mb_OK);
          Exit;
        end;
      end;

      //--Same PubName Modify Error
      SQLText := 'select * from pub '
               + 'where name = ''' + edtName.Text + ''' '
               + '  and pubcode <> ''' + edtPubCode.Text + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('동일한 출판사명이 존재합니다.', '경고', MB_OK);
          Exit;
        end;
      end;
      }

      dm1.OraSession1.StartTransaction;
      try
        //--Pub
        xModDate := FormatDateTime('yyyymmdd', Now());
        SQLText := 'update pub set '
                 + ' Name = ''' + edtName.Text + ''', '
                 + ' Ceo = ''' + edtCeo.Text + ''', '
                 + ' Biz_No = ''' + edtBizNo.Text + ''', '
                 + ' Post = ''' + edtPost.Text + ''', '
                 + ' Category = ''' + edtCategory.Text + ''', '
                 + ' Item = ''' + edtItem.Text + ''', '
                 + ' Reg_Date = ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' HomePage = ''' + edtHomePage.Text + ''', '
                 + ' Fax = ''' + edtFax.Text + ''', '
                 + ' Mod_Date = ''' + xModDate + ''', '
                 + ' Emp_No = ''' + MainForm.UserCode + ''', '
                 + ' Addr = ''' + edtAddress.Text + ''', '
                 + ' Tel1 = ''' + edtTel.Text + ''' '
                 + 'where pubcode = ''' + edtPubCode.Text + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--Pub_Dup
        for i := 0 to lstbxPubIsbn.Items.Count-1 do begin
          if Integer(lstbxPubIsbn.Items.Objects[i]) = 1 then begin

            SQLText := 'insert into pub_dup (PubIsbn, PubCode, Book_Sum) '
                     + 'values ('
                     + ' ''' + lstbxPubIsbn.Items.Strings[i] + ''', '
                     + ' ''' + edtPubCode.Text + ''', '
                     + ' '   + edtGoodsCnt.Text + ') ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        //--Main_Biz
        SQLText := 'select * from main_biz '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and pubcode = ''' + edtPubCode.Text + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            xModDate := '';
            SQLText := 'insert into main_biz (BranchCode, PubCode, BizCode, Reg_Date, Mod_Date, Emp_No) '
                     + 'values ('
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''' + edtPubCode.Text + ''', '
                     + ' ''' + edtDetailBizCode.Text + ''', '
                     + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                     + ' ''' + xModDate + ''', '
                     + ' ''' + MainForm.UserCode + ''') ';
          end else begin
            xModDate := FormatDateTime('yyyymmdd', Now());
            SQLText := 'update main_biz set '
                     + ' BizCode = ''' + edtDetailBizCode.Text + ''', '
                     + ' Reg_Date = ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                     + ' Mod_Date = ''' + xModDate + ''', '
                     + ' Emp_No = ''' + MainForm.UserCode + ''' '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and pubcode = ''' + edtPubCode.Text + ''' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;

        //--Main_Biz All Check
        if chkbxDetailBizCodeAll.Checked then begin
          xModDate := FormatDateTime('yyyymmdd', Now());
          SQLText := 'update main_biz set '
                   + ' BizCode = ''' + edtDetailBizCode.Text + ''', '
                   + ' Mod_Date = ''' + xModDate + ''', '
                   + ' Emp_No = ''' + MainForm.UserCode + ''' '
                   + 'where pubcode = ''' + edtPubCode.Text + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('출판사정보가 수정되었습니다.', '확인', MB_OK);
        btnCancel.OnClick(Self);
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('출판사정보 수정에 실패하였습니다.', '확인', MB_OK);
      end;
    finally
    end;
  end;
end;

procedure TBM131.btnRegistClick(Sender: TObject);
var
  i : Integer;
  xModDate, NewPubIsbn : string;
begin
  if btnRegist.Tag = 0 then begin
    nInsertCheck := 0;
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegist.Caption := '등록완료(F8)';
    DetailPanel.Enabled := True;
    //--Base info
    edtPubCode.Clear;
    edtName.Clear;
    edtCeo.Clear;
    edtBizNo.Clear;
    edtRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
    edtPost.Clear;
    edtAddress.Clear;
    edtCategory.Clear;
    edtItem.Clear;
    edtTel.Clear;
    edtFax.Clear;
    edtHomePage.Clear;
    edtGoodsCnt.Clear;
    //--PubIsbn Info
    lstbxPubIsbn.Clear;
    //--Branch Info
    edtDetailBranchName.Text := MainForm.UserBranchName;
    edtDetailBizName.Clear;
    edtDetailBizCode.Clear;
    GridClear(grdMainBiz);
    grdMainBiz.RowCount := 2;

    edtName.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('출판사명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtPubIsbn.Text) <> 0 then begin
      Application.MessageBox('발행자번호에 추가하지 않은 번호가 있습니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtDetailBizName.Text) = 0 then begin
      Application.MessageBox('주매입처명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    //--Same PubName Insert Error
    SQLText := 'select * from pub where name = ''' + edtName.Text + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Application.MessageBox('동일한 출판사명이 존재합니다.', '경고', MB_OK);
        Exit;
      end;
    end;

    nInsertCheck := 1;

    try
      //--NewPubCode Create
      SQLText := 'select max(pubcode) as  maxcode from pub';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
          NewPubCode := '00001';
        end else begin
          NewPubCode := Format('%5.5d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
        end;
        edtPubCode.Text := NewPubCode;
      end;

      xModDate := '';

      dm1.OraSession1.StartTransaction;
      try
        //--Pub
        SQLText := 'insert into pub (PubCode, Name, Ceo, Biz_No, Post, Category, Item, '
                 + ' Reg_Date, HomePage, Fax, Mod_Date, Emp_No, Addr, Tel1) '
                 + 'values ('
                 + ' ''' + NewPubCode + ''', '
                 + ' ''' + edtName.Text + ''', '
                 + ' ''' + edtCeo.Text + ''', '
                 + ' ''' + edtBizNo.Text + ''', '
                 + ' ''' + edtPost.Text + ''', '
                 + ' ''' + edtCategory.Text + ''', '
                 + ' ''' + edtItem.Text + ''', '
                 + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' ''' + edtHomePage.Text + ''', '
                 + ' ''' + edtFax.Text + ''', '
                 + ' ''' + xModDate + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + edtAddress.Text + ''', '
                 + ' ''' + edtTel.Text + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--Pub_Dup
        if lstbxPubIsbn.Items.Count = 0 then begin
          SQLtext := 'select max(pubisbn) as  maxcode from pub_dup where pubisbn like ''P%'' ';
          with dm1.OraQuery7 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
              NewPubIsbn := 'P0001';
            end else begin
              NewPubIsbn := 'P' + Format('%4.4d', [StrToInt(Copy(FieldByname('MaxCode').AsString,2,4)) + 1]);
            end;
            lstbxPubIsbn.Items.AddObject(NewPubIsbn, TObject(1));
          end;
        end;

        for i := 0 to lstbxPubIsbn.Items.Count-1 do begin
          if Integer(lstbxPubIsbn.Items.Objects[i]) = 1 then begin
            SQLText := 'insert into pub_dup (PubIsbn, PubCode, Book_Sum) '
                     + 'values ('
                     + ' ''' + NewPubIsbn + ''', '
                     + ' ''' + NewPubCode + ''', '
                     + ' 0) ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        //--Main_Biz
        SQLText := 'insert into main_biz (BranchCode, PubCode, BizCode, Reg_Date, Mod_Date, Emp_No) '
                 + 'values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + NewPubCode + ''', '
                 + ' ''' + edtDetailBizCode.Text + ''', '
                 + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' ''' + xModDate + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('출판사정보가 등록되었습니다.', '확인', MB_OK);
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('출판사정보 등록에 실패하였습니다.', '확인', MB_OK);
      end;
    finally
      btnCancel.OnClick(Self);
    end;
  end;
end;

procedure TBM131.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM131.btnExcelClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdExcel);
  grdExcel.RowCount := grdMain.RowCount;

  with grdMain do begin
    grdExcel.BeginUpdate;
    for i := 1 to RowCount-1 do begin
      grdExcel.Cells[0, i] := Cells[0, i];
      grdExcel.Cells[1, i] := Cells[1, i];
      grdExcel.Cells[2, i] := Cells[2, i];
      //--grdExcel.Cells[3, i] := Trim(Cells[3, i]); 발행자번호
      grdExcel.Cells[3, i] := Cells[10,i];
      grdExcel.Cells[4, i] := Cells[24,i];
      grdExcel.Cells[5, i] := Cells[5, i];
      grdExcel.Cells[6, i] := Copy(Cells[6, i],1,3) + '-' + Copy(Cells[6, i],4,2) + '-' + Copy(Cells[6, i],6,5);
      grdExcel.Cells[7, i] := Cells[7, i];
      grdExcel.Cells[8, i] := Cells[15,i];
      grdExcel.Cells[9, i] := Cells[8, i];
      grdExcel.Cells[10,i] := Cells[9, i];
      grdExcel.Cells[11,i] := Cells[16,i];
      grdExcel.Cells[12,i] := Cells[12,i];
    end;
    grdExcel.EndUpdate;
  end;

  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM131.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  edtFindText.Text := TrimMASK(edtFindText.Text);
  try
    SQLText := 'select p.pubcode, p.name, p.ceo, p.biz_no, p.post, p.category, p.item, '
             + '  p.reg_date, p.homepage, p.fax, p.mod_date, p.emp_no, p.addr, p.tel1, '
             + '  pd.pubisbn, pd.pubcode as pubcode_1, pd.book_sum, '
             + '  nvl(g.pubcode, p.pubcode) as pubcode_2, nvl(g.goods_cnt, 0) as goods_cnt, '
             + '  mb.pubcode as pubcode_3, mb.bizcode, mb.bizname '
             + 'from pub p, pub_dup pd, '
             + ' (select pubcode, count(goodscode) as goods_cnt from goods group by pubcode) g, '
             + ' (select mb.pubcode, mb.bizcode, b.name as bizname from main_biz mb, biz b '
             + '  where mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and mb.bizcode = b.bizcode) mb '
             + 'where p.pubcode = pd.pubcode(+) '
             + '  and p.pubcode = g.pubcode(+) '
             + '  and p.pubcode = mb.pubcode(+) ';
    if cmbbxSelectKind.ItemIndex = 0 then begin
      SQLText := SQLText
               + '  and p.name like ''%' + edtFindText.Text + '%'' ';
    end else if cmbbxSelectKind.ItemIndex = 1 then begin
      SQLText := SQLText
               + '  and p.pubcode >= ''' + Format('%5.5d', [StrToInt(edtFindText.Text)]) + ''' ';
    end else if cmbbxSelectKind.ItemIndex = 2 then begin
      if Length(edtFindText.Text) <> 0 then begin
        SQLText := SQLText
                 + '  and rtrim(pd.pubisbn) = ''' + edtFindText.Text + ''' ';
      end else begin
        SQLText := SQLText
                 + '  and p.name like ''' + edtFindText.Text + '%'' ';
      end;
    end;
    if cmbbxSelectKind.ItemIndex = 0 then begin
      SQLText := SQLText
             + 'order by p.name, p.pubcode, pd.pubisbn ';
    end else if cmbbxSelectKind.ItemIndex = 1 then begin
      SQLText := SQLText
             + 'order by p.pubcode, p.name, pd.pubisbn ';
    end else if cmbbxSelectKind.ItemIndex = 2 then begin
      SQLText := SQLText
             + 'order by p.name, pd.pubisbn ';
    end;
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        grdMain.RowCount := 2;
      end;
    end;
  finally
    dm1.OraQuery1.Params.Clear;
    dm1.OraQuery1.Active := False;
    Screen.Cursor := crDefault;
    grdMain.OnRowChanging(grdMain, 0, 1, Allow);
  end;
end;

procedure TBM131.btnIsbnAddClick(Sender: TObject);
var
  i : integer;
begin
  if Length(edtPubIsbn.Text) = 0 then Exit;

  try
    SQLText := 'select * from pub_dup where rtrim(pubisbn) = ''' + edtPubIsbn.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        Application.MessageBox('등록된 발행자 번호입니다.', '확인', MB_OK);
        edtPubIsbn.SetFocus;
      end else begin
        for i := 0 to lstbxPubIsbn.Items.Count-1 do begin
          if IntToStr(Integer(lstbxPubIsbn.Items.Objects[i])) = edtPubIsbn.Text then Exit;
        end;
        lstbxPubIsbn.Items.AddObject(edtPubIsbn.Text, TObject(1));
        edtPubIsbn.Clear;
      end;
    end;
  finally

  end;
end;

procedure TBM131.btnIsbnDeleteClick(Sender: TObject);
begin
  if Integer(lstbxPubIsbn.Items.Objects[lstbxPubIsbn.ItemIndex]) = 1 then begin
    lstbxPubIsbn.Items.Delete(lstbxPubIsbn.ItemIndex);
    Exit;
  end;

  //--Pub_Dup Delete
  if Application.MessageBox('발행자 번호를 삭제하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from pub_dup '
             + 'where pubisbn = ''' + lstbxPubIsbn.Items.Strings[lstbxPubIsbn.ItemIndex] + ''' '
             + '  and pubcode = ''' + edtPubCode.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('발행자번호 삭제하였습니다.', '확인', MB_OK);

    lstbxPubIsbn.Clear;
    SQLText := 'select * from pub_dup '
             + 'where pubcode = ''' + grdMain.Cells[1, grdMain.Row] + ''' '
             + 'order by pubisbn ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        while not EOF do begin
          lstbxPubIsbn.Items.AddObject(TrimMASK(FieldByname('pubisbn').AsString), TObject(0));
          Next;
        end;
      end;
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('발행자번호 삭제에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM131.cmbbxSelectKindChange(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM131.cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM131.edtDetailBizNameExit(Sender: TObject);
var
  nValue : integer;
begin
  if Length(edtDetailBizName.Text) = 0 then Exit;

  nValue := 0;
  try
    SQLText := 'select * from biz '
             + 'where biz_div in (''1'',''3'') '
             + '  and name like ''' + edtDetailBizName.Text + '%'' '
             + 'order by name ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtDetailBizName.Text := FieldByName('name').AsString;
        edtDetailBizCode.Text := FieldByName('bizcode').AsString;
        nValue := 1;
      end;
    end;
  finally

  end;

  if nValue = 0 then begin
    BizFind1 := TBizFind1.Create(Self);
    try
      BizFind1.txtSelectName := Self.edtDetailBizName.Text;
      BizFind1.ShowModal;
    finally
      if BizFind1.ModalResult = mrOK then begin
        Self.edtDetailBizName.Text := BizFind1.txtSelectName;
        Self.edtDetailBizCode.Text := BizFind1.txtSelectCode;
      end;
      BizFind1.Free;
    end;
  end;
end;

procedure TBM131.edtFindTextEnter(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM131.edtNameExit(Sender: TObject);
begin
  if btnRegist.Tag = 1 then begin
    SQLText := 'select * from pub where name = ''' + edtName.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        Application.MessageBox('동일한 이름의 출판사가 존재합니다.', '확인', MB_OK);
      end;
    end;
  end;
end;

procedure TBM131.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtHomePage.SetFocus;
  end;
end;

procedure TBM131.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM131.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) and (btnModify.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end else if btnModify.Tag = 1 then begin
    Application.MessageBox('수정작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM131.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(5, 39);
end;

procedure TBM131.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM131.FormShow(Sender: TObject);
begin
  lblBranchName.Caption := MainForm.UserBranchName + ' / ' + MainForm.UserNickName;
  DetailPanel.Enabled := False;
  cmbbxSelectKind.ItemIndex := 0;
  edtFindText.Clear;
  cmbbxSelectKind.SetFocus;
end;

procedure TBM131.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM131.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 4) then begin
    try
      BM131_1 := TBM131_1.Create(Application);
      BM131_1.edtPubCode.Text := grdMain.Cells[1, ARow];
      BM131_1.edtPubName.Text := grdMain.Cells[2, ARow];
      BM131_1.ShowModal;
    finally
      BM131_1.Free;
    end;
    grdMain.SetFocus;
  end;
end;

procedure TBM131.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(5, 39);
    if ACol in [1, 2] then SortSettings.Column := ACol;
    QSort;
    HideColumns(5, 39);
    AutoNumberCol(0);
  end;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM131.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taLeftJustify;
end;

procedure TBM131.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3 : AStyle := ssAlphabetic;
    5..39 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM131.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM131.InitDataFetch;
var
  i, j : integer;
begin
  Screen.Cursor := crSQLWait;
  if grdMain.FloatingFooter.Visible = True then grdMain.FloatingFooter.Visible := False;
  if grdMain.SearchFooter.Visible = True then grdMain.SearchFooter.Visible := False;
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    j := 1;
    for i := 1 to RecordCount do begin
      if (RecordCount <> 1) and (Cells[1, j-1] = FieldByName('pubcode').AsString) then begin
        Cells[3, j-1] := Cells[3, j-1] + ';' + TrimMASK(FieldByName('pubisbn').AsString);
      end else begin
        Cells[0, j] := IntToStr(j);
        Cells[1, j] := FieldByName('pubcode').AsString;
        Cells[2, j] := FieldByName('name').AsString;
        Cells[3, j] := TrimMASK(FieldByName('pubisbn').AsString);
        AddButton(4, j, 32, 19, '조회', AdvGrid.haCenter, AdvGrid.vaCenter);

        //--Hide Column (Pub)
        Cells[5, j] := FieldByName('ceo').AsString;
        Cells[6, j] := FieldByName('biz_no').AsString;
        Cells[7, j] := FieldByName('post').AsString;
        Cells[8, j] := FieldByName('category').AsString;
        Cells[9, j] := FieldByName('item').AsString;
        Cells[10,i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                     + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                     + Copy(FieldByName('reg_date').AsString,7,2);
        Cells[11,j] := FieldByName('homepage').AsString;
        Cells[12,j] := FieldByName('fax').AsString;
        Cells[13,i] := Copy(FieldByName('mod_date').AsString,1,4) + '-'
                     + Copy(FieldByName('mod_date').AsString,5,2) + '-'
                     + Copy(FieldByName('mod_date').AsString,7,2);
        Cells[14,j] := FieldByName('emp_no').AsString;
        Cells[15,i] := FieldByName('addr').AsString;
        Cells[16,j] := FieldByName('tel1').AsString;
        //--Hide Column (pub_dup)
        Cells[17,j] := FieldByName('pubisbn').AsString;
        Cells[18,j] := FieldByName('pubcode_1').AsString;
        Cells[19,j] := FieldByName('book_sum').AsString;
        //--Hide Column (goods count)
        Cells[20,j] := FieldByName('pubcode_2').AsString;
        Cells[39,j] := FieldByName('goods_cnt').AsString;
        //--Hide Column (main_biz)
        Cells[22,j] := FieldByName('pubcode_3').AsString;
        Cells[23,j] := FieldByName('bizcode').AsString;
        Cells[24,j] := FieldByName('bizname').AsString;
        Inc(j);
      end;
      Next;
    end;
    EndUpdate;
    RowCount := j;
    RowCount := RowCount + 1;
    FloatingFooter.Visible := True;
    for i := 0 to 4 do Cells[i, RowCount-1] := '';
    //--Cells[2, RowCount-1] := '출판사수 : ' + IntTostr(grdMain.RowCount-2) + ' 건';
    Cells[2, RowCount-1] := '출판사수 : ' + FormatFloat('#,##0', grdMain.RowCount-2) + ' 건';
    FloatingFooter.Invalidate;
    SearchFooter.Visible := True;
  end;
end;

procedure TBM131.Report131GetValue(const VarName: string; var Value: Variant);
begin
  if Length(Trim(edtFindText.Text)) = 0 then begin
    if CompareText(VarName, 'kind') = 0 then  Value := '거래처명 : 전체';
  end else begin
    if CompareText(VarName, 'kind') = 0 then  Value := '거래처명 : ' + edtFindText.Text;
  end;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS131.RecNo];
  if CompareText(VarName, 'pubcode') = 0 then Value := StringArray[1][StringDS131.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS131.RecNo];
  if CompareText(VarName, 'isbn') = 0 then Value := StringArray[3][StringDS131.RecNo];
  if CompareText(VarName, 'tel1') = 0 then Value := StringArray[4][StringDS131.RecNo];
  if CompareText(VarName, 'fax') = 0 then Value := StringArray[5][StringDS131.RecNo];
end;

procedure TBM131.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnModify, btnCancel]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM131.btnPostFindClick(Sender: TObject);
begin
  PostFind := TPostFind.Create(Self);
  try
    PostFind.ShowModal;
  finally
    if PostFind.ModalResult = mrOK then begin
      Self.edtPost.Text := StringReplace(PostFind.txtPostCode,'-', '', [rfReplaceAll]);
      Self.edtAddress.Text := PostFind.txtAddress;
    end;
    PostFind.Free;
    edtAddress.SetFocus;
    edtAddress.SelStart := Length(edtAddress.Text);
  end;
end;

procedure TBM131.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 6, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[16,i];
      StringArray[5, aIndex] := Cells[12,i];
    end;
    StringDS131.RangeEnd := reCount;
    StringDS131.RangeEndCount := iRow;
    Report131.ShowReport;
    //--Report131.PrepareReport();
    //--Report131.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM131.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 6, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[16,i];
      StringArray[5, aIndex] := Cells[12,i];
    end;
    StringDS131.RangeEnd := reCount;
    StringDS131.RangeEndCount := iRow;
    //--Report131.ShowReport;
    Report131.PrepareReport();
    Report131.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM131.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  with grdMain do begin
    //--Base info
    edtPubCode.Text := Cells[1, iRow];
    edtName.Text := Cells[2, iRow];
    edtCeo.Text := Cells[5, iRow];
    edtBizNo.Text := Cells[6, iRow];
    edtRegDate.Text := Cells[10, iRow];
    edtPost.Text := Cells[7, iRow];
    edtAddress.Text := Cells[15, iRow];
    edtCategory.Text := Cells[8, iRow];
    edtItem.Text := Cells[9, iRow];
    edtTel.Text := TrimMASK(Cells[16, iRow]);
    edtFax.Text := TrimMASK(Cells[12, iRow]);
    edtHomePage.Text := Cells[11, iRow];
    edtGoodsCnt.Text := Cells[39, iRow];

    //--PubIsbn Info
    lstbxPubIsbn.Clear;
    try
      SQLText := 'select * from pub_dup '
               + 'where pubcode = ''' + Cells[1, iRow] + ''' '
               + 'order by pubisbn ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          First;
          while not EOF do begin
            lstbxPubIsbn.Items.AddObject(TrimMASK(FieldByname('pubisbn').AsString), TObject(0));
            Next;
          end;
        end;
      end;
    finally
      //--
    end;

    //--Branch Info
    edtDetailBranchName.Text := MainForm.UserNickName;  //--MainForm.UserBranchName;
    edtDetailBizName.Text := Cells[24, iRow];
    edtDetailBizCode.Text := Cells[23, iRow];
    try
      GridClear(grdMainBiz);
      {
      SQLText := 'select br.branchcode, br.name as branchname, mb.bizcode, mb.pubcode, '
               + '  b.name as bizname, bd.trans, bd.transback, tr.name as transname, '
               + '  tb.name as transbackname '
               + 'from main_biz mb, '
               + ' (select * from branch) br, '
               + ' (select * from biz) b, '
               + ' (select * from bizde) bd, '
               + ' (select * from trans) tr, '
               + ' (select * from trans) tb '
               + 'where br.branchcode = mb.branchcode(+) '
               + '  and mb.bizcode = b.bizcode '
               + '  and b.bizcode = bd.bizcode '
               + '  and br.branchcode = bd.branchcode(+) '
               + '  and bd.trans = tr.transcode(+) '
               + '  and bd.transback = tb.transcode(+) '
               + '  and mb.pubcode = ''' + grdMain.Cells[1, iRow] + ''' '
               + 'order by br.branchcode ';
      }
      SQLText := 'select br.branchcode, nickname as branch_name, mb.bizcode, mb.biz_name, '
               + ' t.trans, t.trans_name, t.transback, t.transback_name '
               + 'from branch br, '
               + ' (select mb.branchcode, mb.bizcode, b.name as biz_name '
               + '  from main_biz mb, biz b '
               + '  where mb.bizcode = b.bizcode '
               + '    and mb.pubcode = ''' + grdMain.Cells[1, iRow] + ''') mb, '
               + ' (select bd.branchcode, bd.bizcode, bd.trans, tr.name as trans_name, bd.transback, tb.name as transback_name '
               + '  from bizde bd, (select * from trans) tr, (select * from trans) tb '
               + '  where bd.trans = tr.transcode(+) '
               + '    and bd.transback = tb.transcode(+)) t '
               + 'where br.branchcode = mb.branchcode(+) '
               + '  and mb.branchcode = t.branchcode(+) '
               + '  and mb.bizcode = t.bizcode(+) '
               + 'order by br.branchcode ';
      with dm1.OraQuery8, grdMainBiz do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          First;
          BeginUpdate;
          RowCount := RecordCount+1;
          for i := 1 to RecordCount do begin
            Cells[0, i] := FieldByName('branch_name').AsString;
            Cells[1, i] := FieldByName('bizcode').AsString;
            Cells[2, i] := FieldByName('biz_name').AsString;
            Cells[3, i] := FieldByName('trans_name').AsString;
            Cells[4, i] := FieldByName('transback_name').AsString;
            Next;
          end;
          EndUpdate;
        end else begin
          RowCount := 2;
        end;
      end;
    finally
      dm1.OraQuery8.Params.Clear;
      dm1.OraQuery8.Active := False;
    end;
  end;
  grdMain.SetFocus;
end;

end.

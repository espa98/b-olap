unit uBM110;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton;

type
  TBM110 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDSimplePanel3: TLMDSimplePanel;
    LMDSimplePanel4: TLMDSimplePanel;
    LMDSimplePanel5: TLMDSimplePanel;
    Label1: TLabel;
    LMDStatusBar1: TLMDStatusBar;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    grdBranch: TAdvStringGrid;
    grdDepart: TAdvStringGrid;
    Label5: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    cmbbxBranchKind: TComboBox;
    edtBranchName: TEdit;
    edtCeo: TEdit;
    edtAddress: TEdit;
    edtShortAddress: TEdit;
    edtCategory: TEdit;
    edtItem: TEdit;
    edtPhone: TEdit;
    edtFax: TEdit;
    edtPosHeader1: TEdit;
    edtPosHeader2: TEdit;
    edtPosFooter1: TEdit;
    edtPosFooter2: TEdit;
    edtPosFooter3: TEdit;
    edtBizNo: TMaskEdit;
    edtPostCode: TMaskEdit;
    Label23: TLabel;
    sbtnPostFind: TSpeedButton;
    DepartPanel: TLMDSimplePanel;
    Label24: TLabel;
    DepartCaption: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    edtDepartCode: TEdit;
    edtDepartName: TEdit;
    Panel1: TPanel;
    btnDepartRegist: TButton;
    btnDepartCancel: TButton;
    FooterPanel: TLMDSimplePanel;
    Label25: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    edtHeaderA: TEdit;
    edtHeaderB: TEdit;
    Panel5: TPanel;
    btnFooterRegist: TButton;
    btnFooterCancel: TButton;
    edtHeaderC: TEdit;
    edtHeaderD: TEdit;
    edtHeaderE: TEdit;
    btnManageFooter: TSpeedButton;
    btnBranchRegist: TLMDButton;
    btnBranchModify: TLMDButton;
    btnBranchCancel: TLMDButton;
    btnClose: TLMDButton;
    Label42: TLabel;
    Label43: TLabel;
    Panel6: TPanel;
    btnDepartAdd: TLMDButton;
    Label44: TLabel;
    Label46: TLabel;
    Label45: TLabel;
    Label47: TLabel;
    Label49: TLabel;
    edtHeaderF: TEdit;
    edtHeaderG: TEdit;
    edtHeaderH: TEdit;
    edtHeaderI: TEdit;
    edtHeaderJ: TEdit;
    edtFooterA: TEdit;
    edtFooterB: TEdit;
    edtFooterC: TEdit;
    edtFooterD: TEdit;
    edtFooterE: TEdit;
    edtFooterF: TEdit;
    edtFooterG: TEdit;
    edtFooterH: TEdit;
    edtFooterI: TEdit;
    edtFooterJ: TEdit;
    Label26: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label48: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    edtBranchNickName: TEdit;
    Label33: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdBranchGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdBranchRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure sbtnPostFindClick(Sender: TObject);
    procedure btnBranchModifyClick(Sender: TObject);
    procedure edtBranchNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnBranchCancelClick(Sender: TObject);
    procedure btnBranchRegistClick(Sender: TObject);
    procedure btnDepartAddClick(Sender: TObject);
    procedure btnDepartCancelClick(Sender: TObject);
    procedure btnDepartRegistClick(Sender: TObject);
    procedure grdDepartButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnManageFooterClick(Sender: TObject);
    procedure btnFooterCancelClick(Sender: TObject);
    procedure btnFooterRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    nDepartKind, nFooterKind : integer;
    procedure InitDataFetch;
    procedure BranchDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM110: TBM110;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uPostFind, uDataUnit, uMainForm;

procedure TBM110.btnBranchCancelClick(Sender: TObject);
begin
  MainPanel.Enabled := True;

  if btnBranchRegist.Tag = 1 then InitDataFetch;
  if btnBranchModify.Tag = 1 then BranchDataFetch(grdBranch.Row);

  btnBranchRegist.Enabled := True;
  btnBranchModify.Enabled := True;
  btnClose.Enabled := True;

  btnBranchRegist.Caption := '등록(F8)';
  btnBranchModify.Caption := '수정(F9)';
  btnBranchRegist.Tag := 0;
  btnBranchModify.Tag := 0;

  Panel2.Enabled := False;
  Panel3.Enabled := False;
end;

procedure TBM110.btnBranchModifyClick(Sender: TObject);
begin
  if btnBranchModify.Tag = 0 then begin
    btnBranchModify.Tag := 1;
    btnBranchRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnBranchModify.Caption := '수정완료(F9)';
    Panel2.Enabled := True;
    Panel3.Enabled := True;
    edtBranchName.SetFocus;
  end else if btnBranchModify.Tag = 1 then begin
    if Length(edtBranchName.Text) = 0 then begin
      Application.MessageBox('지점명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    try
      SQLText := 'select * from branch '
               + 'where branchcode = ''' + grdBranch.Cells[1, grdBranch.Row] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          Application.MessageBox('지점정보가 존재하지 않습니다.', '경고', mb_OK);
        end else if RecordCount = 1 then begin
          dm1.OraSession1.StartTransaction;
          try
            SQLText := 'update branch set '
                     + ' name = ''' + edtBranchName.Text + ''', '
                     + ' nickname = ''' + edtBranchNickName.Text + ''', '
                     + ' biz_no = ''' + edtBizNo.Text + ''', '
                     + ' ceo = ''' + edtCeo.Text + ''', '
                     + ' addr = ''' + edtAddress.Text + ''', '
                     + ' short_addr = ''' + edtShortAddress.Text + ''', '
                     + ' category = ''' + edtCategory.Text + ''', '
                     + ' item = ''' + edtItem.Text + ''', '
                     + ' post = ''' + edtPostCode.Text + ''', '
                     + ' tel = ''' + edtPhone.Text + ''', '
                     + ' fax = ''' + edtFax.Text + ''', '
                     + ' pos_hd1 = ''' + edtPosHeader1.Text + ''', '
                     + ' pos_hd2 = ''' + edtPosHeader2.Text + ''', '
                     + ' pos_ft1 = ''' + edtPosFooter1.Text + ''', '
                     + ' pos_ft2 = ''' + edtPosFooter2.Text + ''', '
                     + ' pos_ft3 = ''' + edtPosFooter3.Text + ''' '
                     + 'where branchcode = ''' + grdBranch.Cells[1, grdBranch.Row] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
            dm1.OraSession1.Commit;
            Application.MessageBox('지점정보가 변경되었습니다.', '확인', MB_OK);
          except
            dm1.OraSession1.Rollback;
            Application.MessageBox('지점정보 변경에 실패하였습니다.', '확인', MB_OK);
          end;
        end;
      end;
    finally
      btnBranchCancel.OnClick(Self);
    end;
  end;
end;

procedure TBM110.btnBranchRegistClick(Sender: TObject);
var
  xBranchCode : string;
begin
  if btnBranchRegist.Tag = 0 then begin
    btnBranchRegist.Tag := 1;
    btnBranchModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnBranchRegist.Caption := '등록완료(F8)';
    Panel2.Enabled := True;
    Panel3.Enabled := True;

    cmbbxBranchKind.ItemIndex := -1;
    edtBranchName.Clear;
    edtBranchNickName.Clear;
    edtBizNo.Clear;
    edtCeo.Clear;
    edtAddress.Clear;
    edtShortAddress.Clear;
    edtCategory.Clear;
    edtItem.Clear;
    edtPostCode.Clear;
    edtPhone.Clear;
    edtFax.Clear;
    edtPosHeader1.Clear;
    edtPosHeader2.Clear;
    edtPosFooter1.Clear;
    edtPosFooter2.Clear;
    edtPosFooter3.Clear;

    cmbbxBranchKind.SetFocus;
  end else if btnBranchRegist.Tag = 1 then begin
    if Length(edtBranchName.Text) = 0 then begin
      Application.MessageBox('지점명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    SQLText := 'select max(branchcode) as maxcode '
             + 'from branch ';
    if cmbbxBranchKind.ItemIndex = 1 then begin
      SQLText := SQLText
             + 'where branchcode like ''' + IntToStr(cmbbxBranchKind.ItemIndex+1) + '%'' '
             + '  and branchcode < ''290'' ';
    end else begin
      SQLText := SQLText
             + 'where branchcode like ''' + IntToStr(cmbbxBranchKind.ItemIndex+1) + '%'' ';
    end;
    try
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
          xBranchCode := IntToStr(cmbbxBranchKind.ItemIndex + 1) + '01';
        end else begin
          xBranchCode := IntToStr(cmbbxBranchKind.ItemIndex + 1)
                       + Format('%2.2d', [StrToInt(Copy(FieldByname('MaxCode').AsString, 2, 2)) + 1]);
        end;

        dm1.OraSession1.StartTransaction;
        try
          SQLText := 'insert into branch (branchcode, name, nickname, biz_no, ceo, addr, short_addr, '
                   + ' category, item, post, tel, fax, pos_hd1, pos_hd2, pos_ft1, pos_ft2, pos_ft3) '
                   + 'values ('
                   + ' ''' + xBranchCode + ''', '
                   + ' ''' + edtBranchName.Text + ''', '
                   + ' ''' + edtBranchNickName.Text + ''', '
                   + ' ''' + edtBizNo.Text + ''', '
                   + ' ''' + edtCeo.Text + ''', '
                   + ' ''' + edtAddress.Text + ''', '
                   + ' ''' + edtShortAddress.Text + ''', '
                   + ' ''' + edtCategory.Text + ''', '
                   + ' ''' + edtItem.Text + ''', '
                   + ' ''' + edtPostCode.Text + ''', '
                   + ' ''' + edtPhone.Text + ''', '
                   + ' ''' + edtFax.Text + ''', '
                   + ' ''' + edtPosHeader1.Text + ''', '
                   + ' ''' + edtPosHeader2.Text + ''', '
                   + ' ''' + edtPosFooter1.Text + ''', '
                   + ' ''' + edtPosFooter2.Text + ''', '
                   + ' ''' + edtPosFooter3.Text + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          dm1.OraSession1.Commit;
          Application.MessageBox('지점정보가 등록되었습니다.', '확인', MB_OK);
        except
          dm1.OraSession1.Rollback;
          Application.MessageBox('지점정보 등록에 실패하였습니다.', '확인', MB_OK);
        end;
      end;
    finally
      btnBranchCancel.OnClick(Self);
    end;
  end;
end;

procedure TBM110.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM110.btnDepartAddClick(Sender: TObject);
begin
  MainPanel.Enabled := False;
  DepartPanel.Left := 95;
  DepartPanel.Top := 548;
  DepartPanel.Visible := True;
  btnDepartRegist.Caption := '등록';
  DepartCaption.Caption := '부 서 등 록';
  edtDepartName.Clear;
  nDepartKind := 1;
  try
    SQLText := 'select max(departcode) as maxcode from department '
             + 'where departcode like ''' + grdBranch.Cells[1, grdbranch.Row] + '%'' ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
        edtDepartCode.Text := grdBranch.Cells[1, grdbranch.Row] + '01';
      end else begin
        edtDepartCode.Text := grdBranch.Cells[1, grdbranch.Row]
                            + Format('%2.2d', [StrToInt(Copy(FieldByname('MaxCode').AsString, 4, 2)) + 1]);
      end;
    end;
  finally
    edtDepartName.SetFocus;
  end;
end;

procedure TBM110.btnDepartCancelClick(Sender: TObject);
begin
  DepartPanel.Visible := False;
  MainPanel.Enabled := True;
end;

procedure TBM110.btnDepartRegistClick(Sender: TObject);
begin
  if Length(edtDepartName.Text) = 0 then begin
    Application.MessageBox('부서명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  try
    dm1.OraSession1.StartTransaction;
    try
      if nDepartKind = 1 then begin
        SQLText := 'insert into department (departcode, name) '
                 + 'values ('
                 + ' ''' + edtDepartCode.Text + ''', '
                 + ' ''' + edtDepartName.Text + ''') ';
      end else if nDepartKind = 2 then begin
        SQLText := 'update department set '
                 + ' name = ''' + edtDepartName.Text + ''' '
                 + 'where departcode = ''' + edtDepartCode.Text + ''' ';
      end else if nDepartKind = 3 then begin
        SQLText := 'delete from department where departcode = ''' + edtDepartCode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      if nDepartKind = 1 then begin
        Application.MessageBox('부서정보를 등록하였습니다.', '확인', MB_OK);
      end else if nDepartKind = 2 then begin
        Application.MessageBox('부서정보를 수정하였습니다.', '확인', MB_OK);
      end else if nDepartKind = 3 then begin
        Application.MessageBox('부서정보를 삭제하였습니다.', '확인', MB_OK);
      end;
    except
      dm1.OraSession1.RollBack;
      if nDepartKind = 1 then begin
        Application.MessageBox('부서정보 등록에 실패하였습니다.', '확인', MB_OK);
      end else if nDepartKind = 2 then begin
        Application.MessageBox('부서정보 수정에 실패하였습니다.', '확인', MB_OK);
      end else if nDepartKind = 3 then begin
        Application.MessageBox('부서정보 삭제에 실패하였습니다.', '확인', MB_OK);
      end;
    end;
  finally
    BranchDataFetch(grdBranch.Row);
    DepartPanel.Visible := False;
    MainPanel.Enabled := True;
  end;
end;

procedure TBM110.btnFooterCancelClick(Sender: TObject);
begin
  FooterPanel.Visible := False;
end;

procedure TBM110.btnFooterRegistClick(Sender: TObject);
begin
  if nFooterKind = 1 then begin
    SQLText := 'insert into branch_posmessage (branchcode, pos_hd1, pos_hd2, pos_hd3, pos_hd4, pos_hd5, pos_hd6, pos_hd7, '
             + '  pos_hd8, pos_hd9, pos_ft1, pos_ft2, pos_ft3, pos_ft4, pos_ft5, pos_ft6, pos_ft7, pos_ft8, pos_ft9, pos_ftA) '
             + 'values ('
             + ' ''' + MainForm.UserBranchCode + ''', '
             + ' ''' + Trim(edtHeaderA.Text) + ''', '
             + ' ''' + Trim(edtHeaderB.Text) + ''', '
             + ' ''' + Trim(edtHeaderC.Text) + ''', '
             + ' ''' + Trim(edtHeaderD.Text) + ''', '
             + ' ''' + Trim(edtHeaderE.Text) + ''', '
             + ' ''' + Trim(edtHeaderF.Text) + ''', '
             + ' ''' + Trim(edtHeaderG.Text) + ''', '
             + ' ''' + Trim(edtHeaderH.Text) + ''', '
             + ' ''' + Trim(edtHeaderI.Text) + ''', '
             + ' ''' + Trim(edtFooterA.Text) + ''', '
             + ' ''' + Trim(edtFooterB.Text) + ''', '
             + ' ''' + Trim(edtFooterC.Text) + ''', '
             + ' ''' + Trim(edtFooterD.Text) + ''', '
             + ' ''' + Trim(edtFooterE.Text) + ''', '
             + ' ''' + Trim(edtFooterF.Text) + ''', '
             + ' ''' + Trim(edtFooterG.Text) + ''', '
             + ' ''' + Trim(edtFooterH.Text) + ''', '
             + ' ''' + Trim(edtFooterI.Text) + ''', '
             + ' ''' + Trim(edtFooterJ.Text) + ''') ';
  end else if nFooterKind = 2 then begin
    SQLText := 'update branch_posmessage set '
             + ' pos_hd1 = ''' + Trim(edtHeaderA.Text) + ''', '
             + ' pos_hd2 = ''' + Trim(edtHeaderB.Text) + ''', '
             + ' pos_hd3 = ''' + Trim(edtHeaderC.Text) + ''', '
             + ' pos_hd4 = ''' + Trim(edtHeaderD.Text) + ''', '
             + ' pos_hd5 = ''' + Trim(edtHeaderE.Text) + ''', '
             + ' pos_hd6 = ''' + Trim(edtHeaderF.Text) + ''', '
             + ' pos_hd7 = ''' + Trim(edtHeaderG.Text) + ''', '
             + ' pos_hd8 = ''' + Trim(edtHeaderH.Text) + ''', '
             + ' pos_hd9 = ''' + Trim(edtHeaderI.Text) + ''', '
             + ' pos_ft1 = ''' + Trim(edtFooterA.Text) + ''', '
             + ' pos_ft2 = ''' + Trim(edtFooterB.Text) + ''', '
             + ' pos_ft3 = ''' + Trim(edtFooterC.Text) + ''', '
             + ' pos_ft4 = ''' + Trim(edtFooterD.Text) + ''', '
             + ' pos_ft5 = ''' + Trim(edtFooterE.Text) + ''', '
             + ' pos_ft6 = ''' + Trim(edtFooterF.Text) + ''', '
             + ' pos_ft7 = ''' + Trim(edtFooterG.Text) + ''', '
             + ' pos_ft8 = ''' + Trim(edtFooterH.Text) + ''', '
             + ' pos_ft9 = ''' + Trim(edtFooterI.Text) + ''', '
             + ' pos_ftA = ''' + Trim(edtFooterJ.Text) + ''' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else if nFooterKind = 3 then begin
    SQLText := 'delete from branch_posmessage where branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;

  dm1.OraSession1.StartTransaction;
  try
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('문구정보가 등록되었습니다.', '확인', MB_OK);
    FooterPanel.Visible := False;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('문구정보 등록에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM110.btnManageFooterClick(Sender: TObject);
begin
  FooterPanel.Left := 31;
  FooterPanel.Top := 64;
  FooterPanel.BringToFront;
  FooterPanel.Visible := True;
  try
    SQLText := 'select * from branch_posmessage '
             + 'where branchcode = ''' + grdBranch.Cells[1, grdbranch.Row] + ''' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 1) then begin
        edtHeaderA.Text := FieldByname('pos_hd1').AsString;
        edtHeaderB.Text := FieldByname('pos_hd2').AsString;
        edtHeaderC.Text := FieldByname('pos_hd3').AsString;
        edtHeaderD.Text := FieldByname('pos_hd4').AsString;
        edtHeaderE.Text := FieldByname('pos_hd5').AsString;
        edtHeaderF.Text := FieldByname('pos_hd6').AsString;
        edtHeaderG.Text := FieldByname('pos_hd7').AsString;
        edtHeaderH.Text := FieldByname('pos_hd8').AsString;
        edtHeaderI.Text := FieldByname('pos_hd9').AsString;
        edtFooterA.Text := FieldByname('pos_ft1').AsString;
        edtFooterB.Text := FieldByname('pos_ft2').AsString;
        edtFooterC.Text := FieldByname('pos_ft3').AsString;
        edtFooterD.Text := FieldByname('pos_ft4').AsString;
        edtFooterE.Text := FieldByname('pos_ft5').AsString;
        edtFooterF.Text := FieldByname('pos_ft6').AsString;
        edtFooterG.Text := FieldByname('pos_ft7').AsString;
        edtFooterH.Text := FieldByname('pos_ft8').AsString;
        edtFooterI.Text := FieldByname('pos_ft9').AsString;
        edtFooterJ.Text := FieldByname('pos_ftA').AsString;
        nFooterKind := 2;
      end else begin
        edtHeaderA.Clear;
        edtHeaderB.Clear;
        edtHeaderC.Clear;
        edtHeaderD.Clear;
        edtHeaderE.Clear;
        edtHeaderF.Clear;
        edtHeaderG.Clear;
        edtHeaderH.Clear;
        edtHeaderI.Clear;
        edtFooterA.Clear;
        edtFooterB.Clear;
        edtFooterC.Clear;
        edtFooterD.Clear;
        edtFooterE.Clear;
        edtFooterF.Clear;
        edtFooterG.Clear;
        edtFooterH.Clear;
        edtFooterI.Clear;
        edtFooterJ.Clear;
        nFooterKind := 1;
      end;
    end;
  finally

  end;
end;

procedure TBM110.edtBranchNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key =#13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM110.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM110.FormCreate(Sender: TObject);
begin
//
end;

procedure TBM110.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnBranchCancelClick(Self);
    VK_F8 : btnBranchRegistClick(Self);
    VK_F9 : btnBranchModifyClick(Self);
  end;

end;

procedure TBM110.FormShow(Sender: TObject);
begin
  DepartPanel.Visible := False;
  FooterPanel.Visible := False;
  Panel2.Enabled := False;
  Panel3.Enabled := False;
  InitDataFetch;
end;

procedure TBM110.grdBranchGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taLeftJustify;
end;

procedure TBM110.grdBranchRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  BranchDataFetch(NewRow);
  grdBranch.SetFocus;
end;

procedure TBM110.grdDepartButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  isData := True;
  if (ARow > 0) and (ACol = 4) then begin
    try
      SQLText := 'select * from employeemanage '
               + 'where departcode = ''' + grdDepart.Cells[1, ARow] + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount > 0) then begin
          Application.MessageBox('해당 부서에 직원정보가 연결되어 있습니다.', '확인', MB_OK);
          isData := False;
        end;
      end;
    finally

    end;
  end;

  if isData then begin
    MainPanel.Enabled := False;
    DepartPanel.Left := 95;
    DepartPanel.Top := 548;
    DepartPanel.Visible := True;
    edtDepartCode.Text := grdDepart.Cells[1, ARow];
    edtDepartName.Text := grdDepart.Cells[2, ARow];

    if (ARow > 0) and (ACol = 3) then begin
      btnDepartRegist.Caption := '수정';
      DepartCaption.Caption := '부 서 수 정';
      nDepartKind := 2;
      edtDepartName.SetFocus;
    end else if (ARow > 0) and (ACol = 4) then begin
      btnDepartRegist.Caption := '삭제';
      DepartCaption.Caption := '부 서 삭 제';
      nDepartKind := 3;
    end;
  end;
end;

procedure TBM110.InitDataFetch;
var
  i : integer;
  Allow : Boolean;
begin
  try
    if MainForm.UserLevel3 = 'N' then begin
      SQLText := 'select * from branch order by branchcode ';
    end else begin
      SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end;
    with dm1.oraQuery1, grdBranch do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      GridClear(grdBranch);
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('branchcode').AsString;
          Cells[2, i] := FieldByName('name').AsString;
          Cells[3, i] := FieldByName('nickname').AsString;
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdBranch.OnRowChanging(grdBranch, 0, 1, Allow);
  end;
end;

procedure TBM110.sbtnPostFindClick(Sender: TObject);
begin
  PostFind := TPostFind.Create(Self);
  try
    PostFind.ShowModal;
  finally
    if PostFind.ModalResult = mrOK then begin
      Self.edtPostCode.Text := StringReplace(PostFind.txtPostCode,'-', '', [rfReplaceAll]);
      Self.edtAddress.Text := PostFind.txtAddress;
    end;
    PostFind.Free;
    edtAddress.SetFocus;
    edtAddress.SelStart := Length(edtAddress.Text);
  end;
end;

procedure TBM110.BranchDataFetch(iRow: Integer);
var
  i : integer;
begin
  try
    SQLText := 'select * from department '
             + 'where departcode like ''' + grdBranch.Cells[1, iRow] + '%'' '
             + 'order by departcode ';
    with dm1.OraQuery2, grdDepart do begin
      Close;
      SQL.Clear;
      SQL.Text := SQlText;
      Open;
      GridClear(grdDepart);
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('departcode').AsString;
          Cells[2, i] := FieldByName('name').AsString;
          AddButton(3, i, 50, 25, '수정', haCenter, vaCenter);
          AddButton(4, i, 50, 25, '삭제', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;

  try
    SQLText := 'select * from branch where branchcode = ''' + grdBranch.Cells[1, iRow] + ''' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        cmbbxBranchKind.ItemIndex := StrtoInt(Copy(FieldByName('branchcode').AsString,1,1))-1;
        edtBranchName.Text := FieldByName('name').AsString;
        edtBranchNickName.Text := FieldByName('nickname').AsString;
        edtBizNo.Text := FieldByName('biz_no').AsString;
        edtCeo.Text := FieldByName('ceo').AsString;
        edtPostCode.Text := FieldByName('post').AsString;
        edtAddress.Text := FieldByName('addr').AsString;
        edtShortAddress.Text := FieldByName('short_addr').AsString;
        edtCategory.Text := FieldByName('category').AsString;
        edtItem.Text := FieldByName('item').AsString;
        edtPhone.Text := FieldByName('tel').AsString;
        edtFax.Text := TrimMASK(FieldByName('fax').AsString);

        edtPosHeader1.Text := FieldByName('pos_hd1').AsString;
        edtPosHeader2.Text := FieldByName('pos_hd2').AsString;
        edtPosFooter1.Text := FieldByName('pos_ft1').AsString;
        edtPosFooter2.Text := FieldByName('pos_ft2').AsString;
        edtPosFooter3.Text := FieldByName('pos_ft3').AsString;
      end;
    end;
  finally

  end;
end;

end.

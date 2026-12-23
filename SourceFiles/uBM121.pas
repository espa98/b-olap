unit uBM121;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.ExtActns,
  Vcl.StdActns, System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan;

type
  TBM121 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    btnRegist: TLMDButton;
    btnRegistCancel: TLMDButton;
    Label1: TLabel;
    MainPanel: TLMDSimplePanel;
    Label4: TLabel;
    Label2: TLabel;
    Shape6: TShape;
    Label11: TLabel;
    Label6: TLabel;
    dtpFromDate: TDateTimePicker;
    edtCaption: TEdit;
    dtpToDate: TDateTimePicker;
    LMDSimplePanel1: TLMDSimplePanel;
    ActionManager1: TActionManager;
    ImageList1: TImageList;
    LMDSimplePanel2: TLMDSimplePanel;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    FormatRichEditBold1: TRichEditBold;
    FormatRichEditItalic1: TRichEditItalic;
    FormatRichEditUnderline1: TRichEditUnderline;
    FormatRichEditAlignLeft1: TRichEditAlignLeft;
    FormatRichEditAlignRight1: TRichEditAlignRight;
    FormatRichEditAlignCenter1: TRichEditAlignCenter;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn11: TBitBtn;
    BitBtn12: TBitBtn;
    memContents: TRichEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure edtCaptionKeyPress(Sender: TObject; var Key: Char);
    procedure btnRegistCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM121: TBM121;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM121.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM121.btnRegistCancelClick(Sender: TObject);
begin
  edtCaption.Clear;
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  memContents.Clear;
  edtCaption.SetFocus;
end;

procedure TBM121.btnRegistClick(Sender: TObject);
var
  xNotiCode, xNotiCode1, xNotiCode2 : string;
begin
  if Length(Trim(edtCaption.Text)) = 0 then begin
    Application.MessageBox('제목를 등록 해주세요.', '확인', MB_OK);
    edtCaption.SetFocus;
    Exit;
  end;

  //--공지 일련번호 yyyymm+0001

  xNotiCode1 := Copy(FormatDateTime('yyyymmdd', Now()),1,4);

  SQLText := 'select count(noti_code) as noti_code '
           + 'from notices '
           + 'where noti_code like ''' + xNotiCode1 + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if fieldbyname('noti_code').asInteger = 0 then begin
      xNotiCode2 := '0001';
    end else begin
      SQLText := 'select max(substr(noti_code,5,4)) as max_code '
               + 'from notices '
               + 'where noti_code like ''' + xNotiCode1 + '%'' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        xNotiCode2 := Format('%4.4d',[fieldbyname('max_code').asInteger+1]);
      end;
    end;
  end;
  xNotiCode := xNotiCode1 + xNotiCode2;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'insert into notices (noti_code, noti_caption, from_date, '
             + ' to_date, finish_flag, noti_contents, emp_no, reg_date) '
             + 'values ('
             + ' ''' + xNotiCode + ''', '
             + ' ''' + edtCaption.Text + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', dtpFromDate.Date) + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', dtpToDate.Date) + ''', '
             + ' ''0'', '
             + ' ''' + StringReplace(memContents.Text,'''','''''',[rfReplaceAll]) + ''', '
             + ' ''' + MainForm.UserCode + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('공지사항 등록에 성공했습니다.', '확인', MB_OK);

    MainForm.StatusBar1.Panels[1].Text := '[공지사항] ' + edtCaption.Text;

    btnRegistCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('공지사항 등록에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM121.edtCaptionKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtCaption.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM121.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM121.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtCaption.SetFocus;
end;

end.

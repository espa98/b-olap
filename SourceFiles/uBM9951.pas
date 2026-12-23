unit uBM9951;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass,
  LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM9951 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnSave: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    OpenDialog1: TOpenDialog;
    AdvGridExcelIO2: TAdvGridExcelIO;
    btnExcelFileOpen: TLMDButton;
    btnCodeInit: TLMDButton;
    btnLocate1: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnExcelFileOpenClick(Sender: TObject);
    procedure btnLocate1Click(Sender: TObject);
    procedure btnCodeInitClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM9951: TBM9951;
  SQLText: string;

implementation

{$R *.dfm}

uses uDataUnit, uMainForm;

procedure TBM9951.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM9951.btnCodeInitClick(Sender: TObject);
var
  SQLText : string;
begin
  if Application.MessageBox(PChar(cmbbxBranch.Text + ' 위치코드를' + #13#13 + '초기화하시겠습니까?'), '확인', MB_YESNO)= IDNO then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from locate_base '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
  Application.MessageBox('위치분류 코드정보가 초기화되었습니다.', '확인', MB_OK);
end;

procedure TBM9951.btnExcelFileOpenClick(Sender: TObject);
begin
  //--if OpenDialog1.Execute then AdvGridExcelIO1.XLSImport(OpenDialog1.FileName);
  if OpenDialog1.Execute then grdDetail.LoadFromXLS(OpenDialog1.FileName);
  grdDetail.AddColumn;
  grdDetail.AddColumn;
end;

procedure TBM9951.btnSaveClick(Sender: TObject);
var
  i : integer;
  SQLText, xLocateCode : string;
begin
  //--btnLocate1.OnClick(Self); //--코드생생

  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdDetail.RowCount-1 do begin
      grdDetail.Row := i;
      grdDetail.SetFocus;
      if Trim(grdDetail.Cells[0, i]) = '' then Continue;

      xLocateCode := StringReplace(Trim(grdDetail.Cells[0, i]), '-', '', [rfReplaceAll]);
      SQLText := 'insert into locate_base (branchcode, locate_code, section_code, section_name, '
               + ' stand_code, stand_name, layer_no, layer_sort, layer_name, stand_info, image_info) '
               + 'values ('
               + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
               + ' ''' + xLocateCode + ''', '
               + ' ''' + Trim(grdDetail.Cells[1, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[2, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[3, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[4, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[5, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[6, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[7, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[8, i]) + ''', '
               + ' ''' + Trim(grdDetail.Cells[9, i]) + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('위치분류 코드정보가 등록되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('위치분류 코드정보 등록을 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM9951.btnLocate1Click(Sender: TObject);
var
  i : integer;
  xLocateCode, xLocateName : string;
begin
  with grdDetail do begin
    for i := 1 to RowCount-1 do begin
      if Trim(Cells[1, i]) = '' then Continue;

      if Cells[1, i] = 'A' then xLocateCode := '01';
      if Cells[1, i] = 'B' then xLocateCode := '02';
      if Cells[1, i] = 'C' then xLocateCode := '03';
      if Cells[1, i] = 'D' then xLocateCode := '04';
      if Cells[1, i] = 'E' then xLocateCode := '05';
      if Cells[1, i] = 'F' then xLocateCode := '06';
      if Cells[1, i] = 'G' then xLocateCode := '07';
      if Cells[1, i] = 'H' then xLocateCode := '08';
      if Cells[1, i] = 'I' then xLocateCode := '09';
      if Cells[1, i] = 'J' then xLocateCode := '10';
      if Cells[1, i] = 'K' then xLocateCode := '11';
      if Cells[1, i] = 'L' then xLocateCode := '12';
      if Cells[1, i] = 'M' then xLocateCode := '13';
      if Cells[1, i] = 'N' then xLocateCode := '14';
      if Cells[1, i] = 'O' then xLocateCode := '15';
      if Cells[1, i] = 'P' then xLocateCode := '16';
      if Cells[1, i] = 'Q' then xLocateCode := '17';
      if Cells[1, i] = 'R' then xLocateCode := '18';
      if Cells[1, i] = 'S' then xLocateCode := '19';
      if Cells[1, i] = 'T' then xLocateCode := '20';
      if Cells[1, i] = 'U' then xLocateCode := '21';
      if Cells[1, i] = 'V' then xLocateCode := '22';
      if Cells[1, i] = 'W' then xLocateCode := '23';
      if Cells[1, i] = 'X' then xLocateCode := '24';
      if Cells[1, i] = 'Y' then xLocateCode := '25';
      if Cells[1, i] = 'Z' then xLocateCode := '26';

      //--xLocateCode := xLocateCode + Cells[2, i] + Cells[4, i] + Cells[5, i];
      xLocateCode := StringReplace(Cells[0, i], '-', '', [rfReplaceAll]);
      Cells[10, i] := xLocateCode;

      xLocateName := Cells[1, i] + IntToStr(StrToInt(Cells[3, i]));
      if Cells[5, i] = '00' then begin
        xLocateName := xLocateName + ' / ' + Cells[4, i];
      end else if Cells[6, i] = '00' then begin
        xLocateName := xLocateName + ' -> ' + IntToStr(StrToInt(Cells[5, i])) + ' / ' + Cells[4, i];
      end else begin
        xLocateName := xLocateName + ' -> ' + IntToStr(StrToInt(Cells[5, i])) + ' -> ' + IntToStr(StrToInt(Cells[6, i])) + ' / ' + Cells[4, i];
      end;

      Cells[11, i] := xLocateName;
    end;
  end;
end;

procedure TBM9951.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM9951.FormCreate(Sender: TObject);
var
  i, nIndex: Integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

end.

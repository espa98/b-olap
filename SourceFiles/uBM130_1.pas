unit uBM130_1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox;

type
  TBM130_1 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    edtBizCode: TEdit;
    edtBizName: TEdit;
    grdDetail3: TAdvStringGrid;
    grdDetail2: TAdvStringGrid;
    grdDetail1: TAdvStringGrid;
    Label2: TLabel;
    Label3: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail3GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure InitDataFetch(BizCode: string);
  end;

var
  BM130_1: TBM130_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uBM130, uDataUnit;

procedure TBM130_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM130_1.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [1..3, 6]) then HAlign := taCenter;
end;

procedure TBM130_1.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [1..4, 7, 8]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 6]) then HAlign := taRightJustify;
end;

procedure TBM130_1.grdDetail3GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taRightJustify;
end;

procedure TBM130_1.InitDataFetch(BizCode: string);
var
  i : integer;
  xBranchCode : string;
  xDetailRow : integer;
begin
  xDetailRow := 0;
  try
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;

      GridClear(grdDetail1);
      GridClear(grdDetail2);
      GridClear(grdDetail3);
      if RecordCount <> 0 then begin
        First;
        grdDetail1.BeginUpdate;
        grdDetail2.BeginUpdate;
        grdDetail3.BeginUpdate;
        grdDetail1.RowCount := RecordCount + 1;
        grdDetail2.RowCount := RecordCount + 1;
        grdDetail3.RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin

          if MainForm.UserBranchCode = FieldByName('branchcode').AsString then begin
            xBranchCode := FieldByName('branchcode').AsString;
            xDetailRow := i;
          end;

          grdDetail1.Cells[0, i] := FieldByName('name').AsString;
          grdDetail2.Cells[0, i] := FieldByName('name').AsString;
          grdDetail3.Cells[0, i] := FieldByName('name').AsString;

          try
            SQLText := 'select * from bizde '
                     + 'where branchcode = ''' + dm1.OraQuery6.FieldByName('branchcode').AsString + ''' '
                     + '  and bizcode = ''' + BizCode + ''' ';
            with dm1.OraQuery7 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                //--grdDetail1
                grdDetail1.Cells[1, i] := FieldByName('manager').AsString;
                grdDetail1.Cells[2, i] := FieldByName('tel1').AsString;
                grdDetail1.Cells[3, i] := FieldByName('tel2').AsString;
                grdDetail1.Cells[4, i] := TrimMASK(FieldByName('fax').AsString);
                grdDetail1.Cells[5, i] := FieldByName('email').AsString;
                if FieldByName('sendway_flag').AsString = '0' then begin
                  grdDetail1.Cells[6, i] := 'Fax';
                end else if FieldByName('sendway_flag').AsString = '1' then begin
                  grdDetail1.Cells[6, i] := 'Email';
                end;
                if FieldByName('order_branch').AsString <> '' then begin
                  try
                    SQLText := 'select * from branch '
                             + 'where branchcode = ''' + dm1.OraQuery7.FieldByName('order_branch').AsString + ''' ';
                    with dm1.OraQuery8 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      Open;
                      if RecordCount = 1 then begin
                        grdDetail1.Cells[7, i] := FieldByName('name').AsString;
                      end else begin
                        grdDetail1.Cells[7, i] := '';
                      end;
                    end;
                  finally

                  end;
                end else begin
                  grdDetail1.Cells[7, i] := '';
                end;
                //--grdDetail2
                grdDetail2.Floats[1,i] := FieldByName('buy_rate').AsFloat;
                grdDetail2.Floats[2,i] := FieldByName('offer_rate').AsFloat;
                if FieldByName('purchase_flag').AsString = '0' then begin
                  grdDetail2.AddCheckBox(3, i, False, True);
                end else begin
                  grdDetail2.AddCheckBox(3, i, True, True);
                end;
                if FieldByName('direct_flag').AsString = '0' then begin
                  grdDetail2.AddCheckBox(4, i, False, True);
                end else begin
                  grdDetail2.AddCheckBox(4, i, True, True);
                end;
                grdDetail2.Floats[5, i] := FieldByName('guaranty_money').AsFloat;
                grdDetail2.Floats[6, i] := FieldByName('limit_money').AsFloat;
                if FieldByName('divbiz_code').AsString = '' then begin
                  grdDetail2.Cells[7, i] := '';
                end else begin
                  case FieldByName('divbiz_code').AsInteger of
                    0 : grdDetail2.Cells[7, i] := '조검없슴';
                    1 : grdDetail2.Cells[7, i] := '현금지급';
                    2 : grdDetail2.Cells[7, i] := '1개월어음';
                    3 : grdDetail2.Cells[7, i] := '2개월어음';
                    4 : grdDetail2.Cells[7, i] := '3개월어음';
                    5 : grdDetail2.Cells[7, i] := '4개월어음';
                  end;
                end;
                if FieldByName('bizstop_flag').AsString = '0' then begin
                  grdDetail2.AddCheckBox(8, i, False, True);
                end else begin
                  grdDetail2.AddCheckBox(8, i, True, True);
                end;
                if FieldByName('trans').AsString <> '' then begin
                  try
                    SQLText := 'select * from trans '
                             + 'where transcode = ''' + dm1.OraQuery7.FieldByName('trans').AsString + ''' ';
                    with dm1.OraQuery8 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      Open;
                      if RecordCount = 1 then begin
                        grdDetail3.Cells[1, i] := FieldByName('name').AsString;
                      end else begin
                        grdDetail3.Cells[1,i] := '';
                      end;
                    end;
                  finally

                  end;
                end else begin
                  grdDetail3.Cells[1,i] := '';
                end;
                if FieldByName('transback').AsString <> '' then begin
                  try
                    SQLText := 'select * from trans '
                             + 'where transcode = ''' + dm1.OraQuery7.FieldByName('transback').AsString + ''' ';
                    with dm1.OraQuery8 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      Open;
                      if RecordCount = 1 then begin
                        grdDetail3.Cells[2, i] := FieldByName('name').AsString;
                      end else begin
                        grdDetail3.Cells[2, i] := '';
                      end;
                    end;
                  finally

                  end;
                end else begin
                  grdDetail3.Cells[2, i] := '';
                end;
                grdDetail3.Cells[3, i] := FieldByName('memo').AsString;
              end;
            end;
          finally

          end;
          dm1.OraQuery6.Next;
        end;
        grdDetail1.EndUpdate;
        grdDetail2.EndUpdate;
        grdDetail3.EndUpdate;
      end else begin
        grdDetail1.RowCount := 2;
        grdDetail2.RowCount := 2;
        grdDetail3.RowCount := 2;
      end;
    end;
  finally

  end;
  grdDetail1.Row := xDetailRow;
  grdDetail2.Row := xDetailRow;
  grdDetail3.Row := xDetailRow;
end;

end.

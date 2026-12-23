unit uBM143_1;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox;

type
  TBM143_1 = class(TForm)
    CardAcceptPanel: TLMDSimplePanel;
    Label64: TLabel;
    Panel16: TPanel;
    btnClose: TButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure DataFatch(xBarcode: string);
  end;

var
  BM143_1: TBM143_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3;

procedure TBM143_1.btnCloseClick(Sender: TObject);
begin
  ModalResult := mrOK;
end;

procedure TBM143_1.DataFatch(xBarcode: string);
var
  i : integer;
  CodeFlag : TCodeFlag;
begin
  xBarcode := Code_Divergence(xBarcode, CodeFlag);
  if CodeFlag = cd_ERROR then begin
    ModalResult := mrOk;
    Exit;
  end;

  GridClear(grdMain);

  SQLText := 'select g.goodscode, g.name as goodsname, g.writer, g.price, '
           + '  g.reg_date, p.pubcode, p.name as pubname '
           + 'from goods g, pub p '
           + 'where p.pubcode = g.pubcode ';
  if CodeFlag = cd_INBOOK then begin
    SQLText := SQLText + ' and g.goodscode = ''' + xBarcode + ''' ';
  end else if CodeFlag = cd_MBOOKS then begin
    SQLText := SQLText + ' and g.barcode = ''' + xBarcode + ''' ';
  end else begin
    SQLText := SQLText + ' and g.barcode = ''' + xBarcode + ''' ';
  end;
  SQLText := SQLText + 'order by goodsname, pubname';
  with dm1.OraQuery6, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      ModalResult := mrOk;
    end else begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := fieldbyname('goodsname').asstring;
        Cells[2, i] := fieldbyname('pubname').asstring;
        Cells[3, i] := fieldbyname('writer').asstring;
        Floats[4,i] := fieldbyname('price').AsCurrency;
        Next;
      end;
      EndUpdate;
      ShowModal;
    end;
  end;
end;

procedure TBM143_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM143_1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if dm1.OraQuery6.RecordCount > 0 then ExistCodeCheck := 'Yes';
end;

procedure TBM143_1.FormShow(Sender: TObject);
begin
  btnClose.SetFocus;
end;

procedure TBM143_1.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
end;

end.

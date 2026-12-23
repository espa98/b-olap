unit uLoding;

interface

uses Winapi.Windows, Winapi.Messages, System.Classes, Vcl.Controls, Vcl.StdCtrls, Vcl.Graphics, Vcl.Forms,
  Vcl.OleCtrls, Vcl.Dialogs, Vcl.Imaging.Jpeg;
{
 System.SysUtils, System.Variants,
    Vcl.ExtCtrls,
  Vcl.StdCtrls;
 }
 //Messages, SysUtils, Dialogs,
 // OleCtrls, jpeg, ExtCtrls, StdCtrls;
type
  TLodingForm = class(TForm)
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure CreateParams(var Params: TCreateParams);override;
  public
    { Public declarations }
    procedure WMNCPaint(var Msg: TWMNCPaint);message wm_ncpaint;
  end;

var
  LodingForm: TLodingForm;

implementation

{$R *.DFM}

procedure TLodingForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
    Params.Style := Params.Style and not WS_OVERLAPPEDWINDOW or WS_BORDER;
end;

procedure TLodingForm.FormCreate(Sender: TObject);
begin
  DoubleBuffered := True;
end;

procedure TLodingForm.FormDestroy(Sender: TObject);
begin
  DoubleBuffered := False;
end;

procedure TLodingForm.WMNCPaint(var Msg: TWMNCPaint);
var
  dc : hDc;
  Pen : hPen;
  OldPen : hPen;
  OldBrush : hBrush;
begin
  inherited;
  dc := GetWindowDC(Handle);
  msg.Result := 0;
  Pen := CreatePen(PS_SOLID, 1, RGB(255, 255, 255));
  OldPen := SelectObject(dc, Pen);
  OldBrush := SelectObject(dc, GetStockObject(NULL_BRUSH));
  Rectangle(dc, 0,0, self.Width, self.Height);
  SelectObject(dc, OldBrush);
  SelectObject(dc, OldPen);
  DeleteObject(Pen);
  ReleaseDC(Handle, Canvas.Handle);
end;

end.

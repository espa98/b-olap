unit uDataUnit;

interface

uses
  GUnit, IniFiles,
  System.SysUtils, System.Classes, Data.DB, DBAccess, Ora, MemDS, OraCall;

type
  TDM1 = class(TDataModule)
    OraSession1: TOraSession;
    OraQuery1: TOraQuery;
    OraQuery2: TOraQuery;
    OraQuery3: TOraQuery;
    OraQuery4: TOraQuery;
    OraQuery5: TOraQuery;
    OraQuery6: TOraQuery;
    OraQuery7: TOraQuery;
    OraQuery8: TOraQuery;
    OraQuery9: TOraQuery;
    OraQuery10: TOraQuery;
    OraSession2: TOraSession;
    OraQuery21: TOraQuery;
    OraQuery22: TOraQuery;
    OraSession3: TOraSession;
    OraQuery31: TOraQuery;
    OraQuery32: TOraQuery;
    OraQuery33: TOraQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
    ServerIni : TiniFile;
  public
    { Public declarations }
  end;

var
  DM1: TDM1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM1.DataModuleCreate(Sender: TObject);
begin
  xUserName := '***';
  xPassWord := '***';
  xConnectString := '***';
  xServer := '***';

  if OraSession1.Connected = False then OraSession1.Connected := True;
  //--if OraSession2.Connected = False then OraSession2.Connected := True;
end;

procedure TDM1.DataModuleDestroy(Sender: TObject);
begin
  if OraSession1.Connected = True then OraSession1.Connected := False;
  if OraSession2.Connected = True then OraSession2.Connected := False;
  if OraSession3.Connected = True then OraSession3.Connected := False;
end;

end.

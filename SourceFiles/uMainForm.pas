unit uMainForm;

interface

uses
  GUnit, CPort, ShellAPI,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Menus, Data.DB,
  Vcl.Imaging.GIFImg, Vcl.Imaging.pngimage;

type
  TRights = Record
    Prog_ID : string;
    Name : string;
    Access_Flag : string;
  End;

  TMainForm = class(TForm)
    StatusBar1: TStatusBar;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    mnuAccessBM110: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N15: TMenuItem;
    N18: TMenuItem;
    mnuAccessBM130: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    N29: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    N32: TMenuItem;
    N33: TMenuItem;
    POS1: TMenuItem;
    POSIP1: TMenuItem;
    N34: TMenuItem;
    N35: TMenuItem;
    N36: TMenuItem;
    N37: TMenuItem;
    N38: TMenuItem;
    N39: TMenuItem;
    N40: TMenuItem;
    N41: TMenuItem;
    N42: TMenuItem;
    N43: TMenuItem;
    N44: TMenuItem;
    N45: TMenuItem;
    N46: TMenuItem;
    N47: TMenuItem;
    N48: TMenuItem;
    N49: TMenuItem;
    N50: TMenuItem;
    N51: TMenuItem;
    N52: TMenuItem;
    N53: TMenuItem;
    N54: TMenuItem;
    N55: TMenuItem;
    N56: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N57: TMenuItem;
    N58: TMenuItem;
    N59: TMenuItem;
    N60: TMenuItem;
    N61: TMenuItem;
    N62: TMenuItem;
    N63: TMenuItem;
    N64: TMenuItem;
    N65: TMenuItem;
    N66: TMenuItem;
    N67: TMenuItem;
    N68: TMenuItem;
    N69: TMenuItem;
    N70: TMenuItem;
    N71: TMenuItem;
    N72: TMenuItem;
    N73: TMenuItem;
    N74: TMenuItem;
    N75: TMenuItem;
    N76: TMenuItem;
    N77: TMenuItem;
    N78: TMenuItem;
    N79: TMenuItem;
    N80: TMenuItem;
    N81: TMenuItem;
    N82: TMenuItem;
    N83: TMenuItem;
    N84: TMenuItem;
    N85: TMenuItem;
    N86: TMenuItem;
    N87: TMenuItem;
    N88: TMenuItem;
    N89: TMenuItem;
    N90: TMenuItem;
    N91: TMenuItem;
    N92: TMenuItem;
    N93: TMenuItem;
    N94: TMenuItem;
    N95: TMenuItem;
    N96: TMenuItem;
    N97: TMenuItem;
    N98: TMenuItem;
    N99: TMenuItem;
    N100: TMenuItem;
    N101: TMenuItem;
    N102: TMenuItem;
    N103: TMenuItem;
    N104: TMenuItem;
    N105: TMenuItem;
    N106: TMenuItem;
    N107: TMenuItem;
    N108: TMenuItem;
    N109: TMenuItem;
    N110: TMenuItem;
    N111: TMenuItem;
    N112: TMenuItem;
    N113: TMenuItem;
    N114: TMenuItem;
    N115: TMenuItem;
    N116: TMenuItem;
    N117: TMenuItem;
    N118: TMenuItem;
    N119: TMenuItem;
    N120: TMenuItem;
    N121: TMenuItem;
    N122: TMenuItem;
    N127: TMenuItem;
    N128: TMenuItem;
    N210: TMenuItem;
    N123: TMenuItem;
    N124: TMenuItem;
    N125: TMenuItem;
    N129: TMenuItem;
    N130: TMenuItem;
    N131: TMenuItem;
    N132: TMenuItem;
    N133: TMenuItem;
    N134: TMenuItem;
    N135: TMenuItem;
    N136: TMenuItem;
    N137: TMenuItem;
    N139: TMenuItem;
    N140: TMenuItem;
    N141: TMenuItem;
    N142: TMenuItem;
    N143: TMenuItem;
    N144: TMenuItem;
    N145: TMenuItem;
    N146: TMenuItem;
    N147: TMenuItem;
    N148: TMenuItem;
    N149: TMenuItem;
    N150: TMenuItem;
    N151: TMenuItem;
    N152: TMenuItem;
    N153: TMenuItem;
    N154: TMenuItem;
    N155: TMenuItem;
    N156: TMenuItem;
    N157: TMenuItem;
    N158: TMenuItem;
    N159: TMenuItem;
    N160: TMenuItem;
    N161: TMenuItem;
    N162: TMenuItem;
    N163: TMenuItem;
    N164: TMenuItem;
    N165: TMenuItem;
    N166: TMenuItem;
    N167: TMenuItem;
    N168: TMenuItem;
    N169: TMenuItem;
    N170: TMenuItem;
    N171: TMenuItem;
    N172: TMenuItem;
    N173: TMenuItem;
    N174: TMenuItem;
    N175: TMenuItem;
    N176: TMenuItem;
    N177: TMenuItem;
    N178: TMenuItem;
    N179: TMenuItem;
    N180: TMenuItem;
    N181: TMenuItem;
    N182: TMenuItem;
    N186: TMenuItem;
    N187: TMenuItem;
    N188: TMenuItem;
    N189: TMenuItem;
    N190: TMenuItem;
    N191: TMenuItem;
    N192: TMenuItem;
    N193: TMenuItem;
    N194: TMenuItem;
    N195: TMenuItem;
    N196: TMenuItem;
    N197: TMenuItem;
    N198: TMenuItem;
    N199: TMenuItem;
    N200: TMenuItem;
    N201: TMenuItem;
    N202: TMenuItem;
    N203: TMenuItem;
    N204: TMenuItem;
    N205: TMenuItem;
    N206: TMenuItem;
    N207: TMenuItem;
    N208: TMenuItem;
    N209: TMenuItem;
    N211: TMenuItem;
    N212: TMenuItem;
    N213: TMenuItem;
    N214: TMenuItem;
    N215: TMenuItem;
    N216: TMenuItem;
    N217: TMenuItem;
    N218: TMenuItem;
    N219: TMenuItem;
    N220: TMenuItem;
    N221: TMenuItem;
    N222: TMenuItem;
    N223: TMenuItem;
    N224: TMenuItem;
    N225: TMenuItem;
    N226: TMenuItem;
    N227: TMenuItem;
    N228: TMenuItem;
    N229: TMenuItem;
    N231: TMenuItem;
    N232: TMenuItem;
    N233: TMenuItem;
    N234: TMenuItem;
    N235: TMenuItem;
    N236: TMenuItem;
    N237: TMenuItem;
    N238: TMenuItem;
    N239: TMenuItem;
    N240: TMenuItem;
    N241: TMenuItem;
    N242: TMenuItem;
    N1100: TMenuItem;
    N243: TMenuItem;
    N244: TMenuItem;
    N1101: TMenuItem;
    N245: TMenuItem;
    N246: TMenuItem;
    N1102: TMenuItem;
    N247: TMenuItem;
    N248: TMenuItem;
    N249: TMenuItem;
    N250: TMenuItem;
    N251: TMenuItem;
    N252: TMenuItem;
    N254: TMenuItem;
    N255: TMenuItem;
    N256: TMenuItem;
    N257: TMenuItem;
    N258: TMenuItem;
    N259: TMenuItem;
    N260: TMenuItem;
    N261: TMenuItem;
    N262: TMenuItem;
    N263: TMenuItem;
    N264: TMenuItem;
    N266: TMenuItem;
    N267: TMenuItem;
    N268: TMenuItem;
    N265: TMenuItem;
    N269: TMenuItem;
    N270: TMenuItem;
    N271: TMenuItem;
    N272: TMenuItem;
    N273: TMenuItem;
    N274: TMenuItem;
    N275: TMenuItem;
    N276: TMenuItem;
    N277: TMenuItem;
    N278: TMenuItem;
    N279: TMenuItem;
    N280: TMenuItem;
    N281: TMenuItem;
    N282: TMenuItem;
    N283: TMenuItem;
    N284: TMenuItem;
    N285: TMenuItem;
    N286: TMenuItem;
    N287: TMenuItem;
    N288: TMenuItem;
    N289: TMenuItem;
    N290: TMenuItem;
    N291: TMenuItem;
    N292: TMenuItem;
    N293: TMenuItem;
    II1: TMenuItem;
    II2: TMenuItem;
    N295: TMenuItem;
    N296: TMenuItem;
    II3: TMenuItem;
    N297: TMenuItem;
    II4: TMenuItem;
    N298: TMenuItem;
    N299: TMenuItem;
    N300: TMenuItem;
    II5: TMenuItem;
    N301: TMenuItem;
    N302: TMenuItem;
    II6: TMenuItem;
    N303: TMenuItem;
    N304: TMenuItem;
    N305: TMenuItem;
    N306: TMenuItem;
    N307: TMenuItem;
    N308: TMenuItem;
    N309: TMenuItem;
    Image1: TImage;
    N294: TMenuItem;
    N310: TMenuItem;
    N311: TMenuItem;
    N312: TMenuItem;
    N313: TMenuItem;
    N314: TMenuItem;
    N315: TMenuItem;
    N316: TMenuItem;
    N317: TMenuItem;
    N318: TMenuItem;
    N319: TMenuItem;
    Timer1: TTimer;
    N320: TMenuItem;
    SCM1: TMenuItem;
    N323: TMenuItem;
    N321: TMenuItem;
    N322: TMenuItem;
    N324: TMenuItem;
    N326: TMenuItem;
    N327: TMenuItem;
    N328: TMenuItem;
    N329: TMenuItem;
    N184: TMenuItem;
    N330: TMenuItem;
    N331: TMenuItem;
    N332: TMenuItem;
    N333: TMenuItem;
    N334: TMenuItem;
    N335: TMenuItem;
    N336: TMenuItem;
    N2100: TMenuItem;
    N337: TMenuItem;
    N338: TMenuItem;
    N339: TMenuItem;
    N340: TMenuItem;
    N341: TMenuItem;
    N342: TMenuItem;
    N343: TMenuItem;
    N344: TMenuItem;
    N345: TMenuItem;
    N346: TMenuItem;
    N347: TMenuItem;
    N2102: TMenuItem;
    N2103: TMenuItem;
    N348: TMenuItem;
    N138: TMenuItem;
    N349: TMenuItem;
    N350: TMenuItem;
    N351: TMenuItem;
    N352: TMenuItem;
    N353: TMenuItem;
    N354: TMenuItem;
    N355: TMenuItem;
    N356: TMenuItem;
    N185: TMenuItem;
    N183: TMenuItem;
    N357: TMenuItem;
    N358: TMenuItem;
    cnfrheorlgusghkd1: TMenuItem;
    N359: TMenuItem;
    N360: TMenuItem;
    N361: TMenuItem;
    N362: TMenuItem;
    N363: TMenuItem;
    N364: TMenuItem;
    N365: TMenuItem;
    N366: TMenuItem;
    N367: TMenuItem;
    N368: TMenuItem;
    N369: TMenuItem;
    N370: TMenuItem;
    N371: TMenuItem;
    N372: TMenuItem;
    N373: TMenuItem;
    N374: TMenuItem;
    N375: TMenuItem;
    N376: TMenuItem;
    N377: TMenuItem;
    N378: TMenuItem;
    N379: TMenuItem;
    N380: TMenuItem;
    N381: TMenuItem;
    N382: TMenuItem;
    N383: TMenuItem;
    N384: TMenuItem;
    N385: TMenuItem;
    N386: TMenuItem;
    N387: TMenuItem;
    N388: TMenuItem;
    N389: TMenuItem;
    ComPort1: TComPort;
    N390: TMenuItem;
    N2101: TMenuItem;
    N2104: TMenuItem;
    N325: TMenuItem;
    N391: TMenuItem;
    N392: TMenuItem;
    N393: TMenuItem;
    N395: TMenuItem;
    N253: TMenuItem;
    N394: TMenuItem;
    N396: TMenuItem;
    N397: TMenuItem;
    N398: TMenuItem;
    N399: TMenuItem;
    N2105: TMenuItem;
    N400: TMenuItem;
    N404: TMenuItem;
    N405: TMenuItem;
    N406: TMenuItem;
    N407: TMenuItem;
    N408: TMenuItem;
    N401: TMenuItem;
    N402: TMenuItem;
    N403: TMenuItem;
    N409: TMenuItem;
    N410: TMenuItem;
    ii7: TMenuItem;
    N411: TMenuItem;
    N412: TMenuItem;
    N414: TMenuItem;
    N415: TMenuItem;
    N417: TMenuItem;
    N418: TMenuItem;
    N419: TMenuItem;
    N421: TMenuItem;
    N422: TMenuItem;
    N423: TMenuItem;
    N424: TMenuItem;
    N425: TMenuItem;
    N426: TMenuItem;
    N126: TMenuItem;
    N230: TMenuItem;
    N413: TMenuItem;
    N416: TMenuItem;
    N420: TMenuItem;
    N427: TMenuItem;
    N428: TMenuItem;
    N429: TMenuItem;
    N430: TMenuItem;
    N431: TMenuItem;
    N432: TMenuItem;
    N433: TMenuItem;
    N434: TMenuItem;
    procedure FormActivate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mnuAccessBM110Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure ComPort1RxChar(Sender: TObject; Count: Integer);
    procedure N403Click(Sender: TObject);
    procedure N409Click(Sender: TObject);
    procedure StatusBar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    tmpString : Ansistring;
    FClientInstance, FPrevClientProc : TFarProc;
    procedure OpenForm(FormClass: TFormClass; var Reference); overload;
    procedure OpenForm(const FormName: string; Rigth: string); overload;
  public
    { Public declarations }
    StatusBarText1, StatusBarText2, StatusBarText3 : string;
    UserBranchCode, UserBranchName, UserNickName : string;
    UserCode, UserName : string;
    UserLevel1, UserLevel2, UserLevel3 : string;
    AccessRight : Array of TRights;
    AccessBranch : array of string;
    AccessNickname : array of string;
    procedure AddRights(sID: string);
  end;

var
  MainForm: TMainForm;
  SQLText : String;

implementation

{$R *.dfm}

uses uDataUnit,
  uBM110, uBM120, uBM121, uBM122, uBM123,
  uBM130, uBM131, uBM132, uBM133, uBM134, uBM135,
  uBM141, uBM142, uBM143, uBM145, uBM147, uBM148, uBM149, uBM144, uBM146,
  uBM531, uBM532, uBM533, uBM535,
  uBM150, uBM611, uBM612,
  uBM160, uBM161, uBM162, uBM163, uBM164, uBM165, uBM166, uBM167, uBM168, uBM169,
  uBM181,
  uBM191, uBM192, uBM193, uBM194, uBM195, uBM196, uBM197, uBM198,
  uPM110, uBM171, uBM172, uBM173, uBM174,
  uBM210, uBM211, uBM212, uBM213, uBM220, uBM221,
  uBM251, uBM252, uBM253, uBM254, uBM255, uBM256, uBM257, uBM258,
  uBM291, uBM295,
  uBM310, uBM311, uBM320, uBM330, uBM340, uBM351, uBM352, uBM353, uBM354, uBM355, uBM356, uBM357, uBM358, uBM359,
  uBM391, uBM395,
  uBM410, uBM411, uBM415, uBM416, uBM419, uBM420, uBM423, uBM424,
  uBM4151, uBM4161, uBM4171, uBM4191, uBM4201, uBM4231, uBM4241,
  uBM450, uBM451, uBM452, uBM453, uBM454, uBM455, uBM456, uBM457, uBM458, uBM459, uBM460, uBM461,
  uBM481, uBM485, uBM486, uBM487, uBM488, uBM489,
  uBM4501, uBM4511, uBM4521, uBM4531, uBM4541, uBM4551, uBM4561, uBM4571, uBM4581, uBM4591, uBM4601, uBM4611,
  uBM151, uBM152, uBM153, uBM154, uBM155, uBM551, uBM552, uBM553, uBM554,
  uBM651, uBM654, uBM657, uBM658, uBM659, uBM660, uBM661, uBM662,
  uBM555, uBM556, uBM557, uBM558, uBM559,
  uBM571, uBM572, uBM573, uBM574, uBM575,
  uBM581, uBM582, uBM583, uBM584, uBM585, uBM586, uBM587, uBM588, uBM589,
  uBM591, uBM592, uBM563, uBM593, uBM594,
  uBM595, uBM596, uBM597, uBM598,
  uBM560, uBM561, uBM562,
  uBM701, uBM702, uBM703, uBM705, uBM706, uBM708, uBM709,
  uBM711, uBM712, uBM713, uBM714, uBM715,
  uBM751, uBM760, uBM752, uBM753, uBM754, uBM755, uBM756, uBM757, uBM758, uBM759, uBM761, uBM772, uBM773, uBM774,
  uBM810, uBM811, uBM820, uBM821, uBM830, uBM851, uBM852, uBM853, uBM854,
  uBM910, uBM911, uBM912, uBM921, uBM922, uBM923, uBM931,
  uBM951, uBM952, uBM953, uBM954, uBM955, uBM956, uBM957, uBM971, uBM972, uBM973, uBM974, uBM977, uBM978,
  uBM981, uBM982, uBM983, uBM984, uBM985, uBM986, uBM987,
  uBM991, uBM992, uBM993, uBM994, uBM995, uBM996, uBM997, uBM998, uBM999, uBM9910, uBM9911, uBM9912,
  uBM1011, uBM1012, uBM1013, uBM1014, uBM1015, uBM1016, uBM1023,
  uBM7111, uBM7112, uBM7113, uBM7114,
  uBM9951, uBM9952;

procedure TMainForm.AddRights(sID: string);
var
  i : integer;
begin
  SQLText := 'select * from employeemanage where id = ''' + sID + ''' ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if FieldByName('Work_Flag').AsString = '2' then begin
      Application.MessageBox('사용자는 휴직계정입니다.'+#13+#13+'사용하실 수 없습니다', '경고', MB_OK);
      Exit;
    end else if FieldByName('Work_Flag').AsString = '3' then begin
      Application.MessageBox('사용자는 퇴직계정입니다.'+#13+#13+'사용하실 수 없습니다', '경고', MB_OK);
      Exit;
    end;

    UserCode := FieldByName('emp_no').AsString;
    UserName := FieldByName('name').AsString;
    UserBranchCode := FieldByName('branchcode').AsString;

    UserLevel1 := FieldByName('right_ck1').AsString;
    UserLevel2 := FieldByName('right_ck2').AsString;
    UserLevel3 := FieldByName('right_ck3').AsString;
  end;

  SQLText := 'select * from branch where branchcode = ''' + UserBranchCode + ''' ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    UserBranchName := FieldByName('name').AsString;
    UserNickName := FieldByName('nickname').AsString;
  end;

  SQLText := 'select r.prog_id, r.access_flag, p.name as progname '
           + 'from right r, programlist p '
           + 'where r.emp_no = ''' + UserCode + ''' '
           + '  and r.prog_id = p.prog_id '
           + 'order by r.prog_id ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    SetLength(AccessRight, RecordCount);
    for i := 0 to RecordCount-1 do begin
      AccessRight[i].Prog_ID := FieldByName('prog_id').AsString;
      AccessRight[i].Name := FieldByName('progname').AsString;
      AccessRight[i].Access_Flag := FieldByName('access_flag').AsString;
      Next;
    end;
  end;

  StatusBar1.Panels[0].Text := '          ' + '지점명 : ' + UserBranchName + ' / ' + UserNickName
                             + '          ' + '사용자 : ' + UserName;

  //--Access Branchs Right
  if UserLevel3 = 'N' then begin
    SQLText := 'select * from branch where display_flag = ''0'' order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      SetLength(AccessBranch, RecordCount+1);
      SetLength(AccessNickname, RecordCount+1);
      AccessBranch[0] := '200';
      AccessNickname[0] := '전 지 점';
      for i := 1 to RecordCount do begin
        AccessBranch[i] := FieldByName('branchcode').AsString;
        AccessNickname[i] := FieldByName('nickname').AsString;
        Next;
      end;
    end;
  end else if UserLevel3 = 'B' then begin
    if (UserCode = '20200101006') or (UserCode = '20200101013') then begin //--문영상
      SQLText := 'select * from branch where branchcode in (''202'',''205'') order by branchcode ';
    end else begin
      SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end;
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      SetLength(AccessBranch, RecordCount);
      SetLength(AccessNickname, RecordCount+1);
      for i := 0 to RecordCount-1 do begin
        AccessBranch[i] := FieldByName('branchcode').AsString;
        AccessNickname[i] := FieldByName('nickname').AsString;
        Next;
      end;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      SetLength(AccessBranch, RecordCount);
      SetLength(AccessNickname, RecordCount+1);
      AccessBranch[0] := FieldByName('branchcode').AsString;
      AccessNickname[0] := FieldByName('nickname').AsString;
    end;
  end;
  {
  SQLText := 'select * from notices '
           + 'where from_date <= ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
           + '  and to_date >= ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
           + '  and finish_flag = ''0'' '
           + 'order by noti_code ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    last;
    if RecordCount > 0 then begin
      StatusBar1.Panels[1].Text := '[공지사항] ' + FieldByName('noti_caption').AsString;
      if Application.MessageBox(#13+#13+
                               '공지사항이 존재합니다'+#13+#13+#13+
                               '확인하시기 바랍니다!!'+#13+#13,
                               '확인', MB_OK)= idOK then begin
      end;
    end else begin
      StatusBar1.Panels[1].Text := '';
    end;
  end;
  }
  Application.ProcessMessages;
end;

procedure TMainForm.ComPort1RxChar(Sender: TObject; Count: Integer);
var
  xBuffer : Ansistring;
begin
  ComPort1.ReadAnsiStr(xBuffer, Count);
  tmpString := tmpString + xBuffer;  //--tmpString :: 전역변수로

  if Pos(#13, xBuffer) <> 0 then begin
    //--PresentCode := Copy(tmpString, 1, Length(tmpString)-1);
    //--lmd_BarScan.OnClick(Self);
    //--Screen.ActiveForm.Perform(WM_SCANCODE,Integer(PAnsiChar(tmpString)),0);
    tmpString := '';
  end;
end;

procedure TMainForm.FormActivate(Sender: TObject);
var
  iSystemDate : TSystemTime;
begin
  MainForm.Caption := '    Copyright ⓒ JONGNOBOOKS.COM  All right reserved.            종로서적(주)   영 업 관 리 시 스 템';

  FClientInstance := MakeObjectInstance(ClientWndProc);
  FPrevClientProc := Pointer(SetWindowLong(ClientHandle, GWL_WNDPROC, LongInt(FClientInstance)));

  SQLText := 'select sysdate as sys_date from dual';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    DateTimeToSystemTime(FieldByName('sys_date').AsDateTime, iSystemDate);
    SetLocalTime(iSystemDate);
    StatusBar1.Panels[2].Text := HFormatDate(Now()) + '          ';
  end;

  Timer1.Enabled := True;

  MainMenu1.OwnerDraw := True;
  Screen.MenuFont.Size := 10;

  AddRights(ParamStr(1));
  //--AddRights('short44');
  //==201:170201  202:19123104  203:19092502  204:19020101  205:8888  206:20230301 207:170211  208:240223
  //==209:240801  290:short29
  //==401:20071801  402:21070101  404:38226219  405:60013     all:short44
  //--'    Copyright ⓒ JONGNOBOOKS.COM  All right reserved.            종로서적(주)   영 업 관 리 시 스 템';
end;

procedure TMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if MDIChildCount <> 0 then begin
    if Application.MessageBox('열려진 창이 있습니다'+#13#13+'그래도 종료하시려면 확인을 누르세요.', '경고', MB_OKCANCEL) = IDOK then begin
      CanClose := True;
    end else begin
      CanClose := False;
    end;
  end;
end;

procedure TMainForm.FormCreate(Sender: TObject);
var
  MyPC_DC : THandle;    //--Display context
  //--MyPC_Bits : integer;  //--Bits per pixel
  MyPC_HRes : integer;  //--Horizontal resolution
  MyPC_VRes : integer;  //--Vertical resolution
begin
  MyPC_DC := Canvas.Handle;
  //--MyPC_Bits := GetDeviceCaps(MyPC_DC, BITSPIXEL); //--각 pixel당 칼러의 비트수
  MyPC_HRes := GetDeviceCaps(MyPC_DC, HORZRES);   //--화면의 폭(Width)의 비트수
  MyPC_VRes := GetDeviceCaps(MyPC_DC, VERTRES);   //--화면의 높이(Height)의 비트수

  //--Image1.Height := 350;
  //--Image1.Width := 1200;
  Image1.Width := Trunc(MyPC_HRes * 900 / 1920);
  Image1.Height := Trunc(MyPC_VRes * 250 / 1080);
  Image1.Left := Trunc((MyPC_HRes - Image1.Width) / 2);
  Image1.Top := Trunc((MyPC_VRes - Image1.Height) / 2)-50;

  StatusBar1.Panels[0].Width := 400;
  StatusBar1.Panels[2].Width := 50;
  StatusBar1.Panels[1].Width := StatusBar1.Width - StatusBar1.Panels[0].Width - StatusBar1.Panels[2].Width;
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  SetWindowLong(ClientHandle, GWL_WNDPROC, LongInt(FPrevClientProc));
  FreeObjectInstance(FClientInstance);;
end;

procedure TMainForm.FormResize(Sender: TObject);
begin
  MainForm.Perform(WM_ERASEBKGND, 0, 0);
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  SQLText := 'select * from notices '
           + 'where from_date <= ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
           + '  and to_date >= ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
           + '  and finish_flag = ''0'' '
           + 'order by noti_code ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    last;
    if RecordCount > 0 then begin
      StatusBar1.Panels[1].Text := '[공지사항] ' + FieldByName('noti_caption').AsString;
      if Application.MessageBox(#13+#13+
                               '공지사항이 존재합니다'+#13+#13+#13+
                               '확인하시기 바랍니다!!'+#13+#13,
                               '확인', MB_OK)= idOK then begin
      end;
    end else begin
      StatusBar1.Panels[1].Text := '';
    end;
  end;

  Application.ProcessMessages;
end;

procedure TMainForm.mnuAccessBM110Click(Sender: TObject);
var
  sTag : string;
  i : integer;
begin
  sTag := Format('%4.4d', [(Sender as TMenuItem).Tag]);
  for i := 0 to Length(AccessRight)-1 do begin
    if AccessRight[i].Prog_ID = sTag then begin
      if AccessRight[i].Access_Flag = '1' then begin
        Application.MessageBox('접근 권한이 없습니다.', '확인', MB_OK);
        Break;
      end;
      if AccessRight[i].Access_Flag = '2' then begin  //--읽기만 허용
        Application.MessageBox('접근 권한이 없습니다.', '확인', MB_OK);
        Break;
      end;
      OpenForm('T' + AccessRight[i].Name, AccessRight[i].Access_Flag);
      Break;
    end;
  end;
end;

procedure TMainForm.N403Click(Sender: TObject);
var
  xURL : string;
begin
  xURL := 'https://www.aladin.co.kr/home/welcome.aspx?partner=jongno';
  ShellExecute(Handle, 'Open', PChar(xURL), NIl, Nil, SW_SHOW);
end;

procedure TMainForm.N409Click(Sender: TObject);
var
  xURL : string;
begin
  xURL := 'https://smartstore.naver.com/jnbooks';
  ShellExecute(Handle, 'Open', PChar(xURL), NIl, Nil, SW_SHOW);
end;

procedure TMainForm.OpenForm(FormClass: TFormClass; var Reference);
var
  iCount : Byte;
begin
  for iCount := 0 to MDIChildCount-1 do begin
    if MDIChildren[iCount] is FormClass then begin
      MDIChildren[iCount].BringToFront;
      Exit;
    end;
  end;
  Application.CreateForm(FormClass, Reference);
  TForm(Reference).Show;
end;

procedure TMainForm.OpenForm(const FormName: string; Rigth: string);
var
  iCount : Byte;
  tmpClass : TPersistentClass;
  tmpForm : TForm;
begin
  tmpClass := GetClass(FormName);
  if tmpClass = nil then Exit;

  if MDIChildCount <> 0 then begin
    for iCount := 0 to MDIChildCount-1 do begin
      if MDIChildren[iCount] is tmpClass then begin
        MDIChildren[iCount].BringToFront;
        MDIChildren[iCount].WindowState := wsNormal;
        Exit;
      end;
    end;
  end;
  tmpForm := TFormClass(tmpClass).Create(Self);
  SendMessage(tmpForm.Handle, WM_Right, StrToInt(Rigth),0);
  with tmpForm do begin
    FormStyle := fsMDIChild;
    Visible := True;
    Show;
  end;
end;

procedure TMainForm.StatusBar1Click(Sender: TObject);
begin
  {
  BM123 := TBM123.Create(Self);
  try
    BM123.ShowModal;
  finally
    BM123.Free;
  end;
  }
  {
  TFormClass(BM123).Create(Self);
  //SendMessage(tmpForm.Handle, WM_Right, StrToInt(Rigth),0);
  with BM123 do begin
    FormStyle := fsMDIChild;
    Visible := True;
    Show;
  end;
  }
end;

procedure TMainForm.Timer1Timer(Sender: TObject);
begin
  //--dm1.OraSession1.Username := xUserName;
  //--dm1.OraSession1.Password := xPassWord;
  //--dm1.OraSession1.ConnectString := xConnectString;
  //--dm1.OraSession1.Server := xServer;
  if dm1.OraSession1.Connected = False then dm1.OraSession1.Connected := True;
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := 'select 1 from Dual';
    Open;
  end;
end;

initialization
begin
  RegisterClasses([
    //--기본관리
    TBM110, TBM120, TBM121, TBM122, TBM123,
    TBM130, TBM131, TBM132, TBM133, TBM134, TBM135, TBM181,
    //--회원관리
    TBM150, TBM611, TBM612,
    //--도서관리
    TBM141, TBM142, TBM143, TBM145, TBM147, TBM148, TBM149, TBM144, TBM146,
    TBM531, TBM532, TBM533, TBM535,
    //--주문관리
    TBM160, TBM161, TBM162, TBM163, TBM164, TBM165, TBM166, TBM167, TBM168, TBM169,
    //--판매관리
    TPM110, TBM171, TBM172, TBM173, TBM174,
    TBM151, TBM152, TBM153, TBM154, TBM155,
    TBM651, TBM654, TBM657, TBM658, TBM659, TBM660, TBM661, TBM662,
    TBM551, TBM552, TBM553, TBM554, TBM555, TBM556, TBM557, TBM558, TBM559,
    //--매입관리
    TBM210, TBM211, TBM212, TBM213, TBM220, TBM221,
    TBM251, TBM252, TBM253, TBM254, TBM255, TBM256, TBM257, TBM258,
    TBM291, TBM295,
    //--반품관리
    TBM310, TBM311, TBM320, TBM330, TBM340, TBM351, TBM352, TBM353, TBM354, TBM355, TBM356, TBM357, TBM358, TBM359,
    TBM391, TBM395,
    //--특판관리
    TBM410, TBM411, TBM415, TBM416, TBM419, TBM420, TBM423, TBM424,
    TBM450, TBM451, TBM452, TBM453, TBM454, TBM455, TBM456, TBM457, TBM458, TBM459, TBM460, TBM461,
    //--스마트스토어
    TBM481, TBM485, TBM486, TBM487, TBM488, TBM489,
    //--도매관리
    TBM4151, TBM4161, TBM4171, TBM4191, TBM4201, TBM4231, TBM4241,
    TBM4501, TBM4511, TBM4521, TBM4531, TBM4541, TBM4551, TBM4561, TBM4571, TBM4581, TBM4591, TBM4601, TBM4611,
    //--분석관리
    TBM571, TBM572, TBM573, TBM574, TBM575,
    TBM581, TBM582, TBM583, TBM584, TBM585, TBM586, TBM587, TBM588, TBM589,
    TBM591, TBM592, TBM563, TBM593, TBM594,
    TBM595, TBM596, TBM597, TBM598,
    TBM191, TBM192, TBM193, TBM194, TBM195, TBM196, TBM197, TBM198,
    TBM560, TBM561, TBM562,
    //--지불관리
    TBM701, TBM702, TBM703, TBM705, TBM706, TBM708,  TBM709,
    TBM711, TBM712, TBM713, TBM714, TBM715,
    TBM751, TBM760, TBM752, TBM753, TBM754, TBM755, TBM756, TBM757, TBM758, TBM759, TBM761, TBM772, TBM773, TBM774,
    //--내부업무관리
    TBM810, TBM811, TBM820, TBM821, TBM830,
    TBM851, TBM852, TBM853, TBM854,
    //--재고관리
    TBM910, TBM911, TBM912, TBM921, TBM922, TBM923, TBM931,
    TBM951, TBM952, TBM953, TBM954, TBM955, TBM956, TBM957, TBM971, TBM972, TBM973, TBM974, TBM977, TBM978,
    //--물류관리
    TBM981, TBM982, TBM983, TBM984, TBM985, TBM986, TBM987,
    //--실적관리
    TBM991, TBM992, TBM993, TBM994, TBM995, TBM996, TBM997, TBM998, TBM999, TBM9910, TBM9911, TBM9912,
    //--영업분석
    TBM1011, TBM1012, TBM1013, TBM1014, TBM1015, TBM1016, TBM1023,
    //--지불관리/개선
    TBM7111, TBM7112, TBM7113, TBM7114,
    TBM9951, TBM9952
    ]);
end;

end.

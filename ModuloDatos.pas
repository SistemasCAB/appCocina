unit ModuloDatos;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs, FireDAC.FMXUI.Wait,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.Comp.UI, Data.DB, FireDAC.Comp.Client,
  FMX.Dialogs,IOUtils;

type
  Tdatos = class(TDataModule)
    conexion: TFDConnection;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink;
    procedure ConectarBD;
    procedure conexionBeforeConnect(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    urlApiCab,tokenAcceso:String; // URL de la API de la CAB | Token de Acceso a la api de la CAB

    urlApiMarkey, apiKeyMarkey:String; // URL de la API de Markey | ApiKEY de Markey

    tokenFCM:String; // token que Google le asignó al dispositivo al conectarse a FCM
    idAndroid:String; // ID Android del dispositivo
    loginDni: String; // DNI del usuario que está logueado
    loginApellido,loginNombre:String; // Apellido y nombre del usuario que está logueado
    loginDispositivo: String; // nombre del dispositivo definido en la configuración de la aplicación.
  end;

var
  datos: Tdatos;

implementation

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

{ Tdatos }

procedure Tdatos.ConectarBD;
begin
  try
    conexion.Connected := true;
  Except
    on E:Exception do
      begin
        showmessage('Error en conexión a BD SQLite.'+ sLineBreak +'Revise la configuración.');
      end;
  end;
end;

procedure Tdatos.conexionBeforeConnect(Sender: TObject);
begin
  {$IF DEFINED(IOS) or DEFINED(ANDROID)}
    Conexion.Params.Values['Database'] := TPath.GetDocumentsPath + PathDelim + 'baseCocina.db';
  {$ELSE}
    Conexion.Params.Values['Database'] := 'baseCocina.db';
  {$ENDIF}
end;

procedure Tdatos.DataModuleCreate(Sender: TObject);
begin
  try
    ConectarBD;
  except
    on E: Exception do
      ShowMessage('Error inicializando base de datos SQLite: ' + E.Message);
  end;
end;

end.

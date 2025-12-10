unit Configurar_form;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.Objects, FMX.Layouts, FMX.Edit, FMX.TabControl,
  System.Actions, FMX.ActnList, FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.Intf, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet,FireDAC.Comp.Client,


  // para detectar el IMEI del dispositivo
  Androidapi.JNI.Telephony, Androidapi.JNI.Provider ,
  Androidapi.JNIBridge, Androidapi.JNI.GraphicsContentViewText ,
  Androidapi.JNI.JavaTypes,FMX.Helpers.Android, Androidapi.Helpers,
  Androidapi.JNI.App,

  // para obtener permisos a leer el estado del dispositivo READ_PHONE_STATE
  System.Permissions,Androidapi.Jni.Os, FMX.DialogService;
type
  Tform_Configurar = class(TForm)
    Layout1: TLayout;
    Rectangle1: TRectangle;
    tituloForm: TLabel;
    Rectangle2: TRectangle;
    TabControl: TTabControl;
    fichaLogin: TTabItem;
    fichaConfig: TTabItem;
    ly_urlApiCab: TLayout;
    Label1: TLabel;
    edt_urlApiCab: TEdit;
    ly_tokenAcceso: TLayout;
    Label2: TLabel;
    edt_tokenAcceso: TEdit;
    ly_botonGrabar: TLayout;
    botonGrabar: TRoundRect;
    formulario: TLayout;
    usuario: TEdit;
    clave: TEdit;
    Layout6: TLayout;
    botonLogin: TRoundRect;
    acciones: TActionList;
    actCambiar: TChangeTabAction;
    mensajeError: TLabel;
    login: TFDQuery;
    ly_idAndroid: TLayout;
    Label4: TLabel;
    grabar: TFDQuery;
    Layout8: TLayout;
    recBotonCancelar: TRoundRect;
    ly_botonCancelar: TLayout;
    RoundRect1: TRoundRect;
    ly_ApiKeyMarkey: TLayout;
    Label5: TLabel;
    edt_ApiKeyMarkey: TEdit;
    Layout10: TLayout;
    Layout11: TLayout;
    edt_idAndroid: TEdit;
    botonBuscarID: TSpeedButton;
    botonIngresar: TButton;
    StyleBook1: TStyleBook;
    botonCancelar: TButton;
    loginusuario: TStringField;
    loginclave: TStringField;
    ly_urlApiMarkey: TLayout;
    Label6: TLabel;
    edt_urlApiMarkey: TEdit;
    botonGrabarConfiguracion: TButton;
    botonCancelarConfiguracion: TButton;
    Layout2: TLayout;
    Label7: TLabel;
    edt_nombreDispositivo: TEdit;

    function GetDeviceId: string;
    procedure FormCreate(Sender: TObject);
    procedure cambiarFicha(tabItem:TTabItem; sender:TObject);
    procedure ActualizarDatos;
    procedure botonBuscarIDClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure botonIngresarClick(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
    procedure botonGrabarConfiguracionClick(Sender: TObject);
    procedure botonCancelarConfiguracionClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    sesionOk:integer;
  end;

var
  form_Configurar: Tform_Configurar;

implementation

{$R *.fmx}

uses Inicio_form, moduloDatos;

procedure Tform_Configurar.cambiarFicha(tabItem: TTabItem; sender: TObject);
begin
  with form_Configurar do
    begin
      actCambiar.Tab := tabItem;
      actCambiar.ExecuteTarget(sender);
    end;
end;

procedure Tform_Configurar.FormActivate(Sender: TObject);
begin
  TabControl.TabIndex := 0; // abro el tab en la ficha de login.
end;

procedure Tform_Configurar.FormCreate(Sender: TObject);
begin
  sesionOk := 0; // sesión no iniciada.
end;


function Tform_Configurar.GetDeviceId: string;
begin
  try
    Result := JStringToString(TJSettings_SECURE.JavaClass.getString(TAndroidHelper.Activity.getContentResolver, TJSettings_SECURE.JavaClass.ANDROID_ID));
  except
    Result := '';
  end;
end;

procedure Tform_Configurar.botonBuscarIDClick(Sender: TObject);
const
  PermissionAccessFineLocation = 'android.permission.READ_PHONE_STATE';
begin
  {$IFDEF ANDROID}
    PermissionsService.RequestPermissions([PermissionAccessFineLocation],
      procedure(const APermissions: TClassicStringDynArray; const AGrantResults: TClassicPermissionStatusDynArray)
      begin
        if (Length(AGrantResults) = 1) and (AGrantResults[0] = TPermissionStatus.Granted) then
          edt_idAndroid.Text := GetDeviceId // ID Android
        else
        begin
          TDialogService.ShowMessage('No puede usar la aplicación sin conceder los permisos necesarios.');
          Application.Terminate;
        end;
      end);
  {$ENDIF}
end;

procedure Tform_Configurar.ActualizarDatos;
begin
  formInicio.api.Active := false;
  formInicio.api.SQL.Text := 'Select * from api';
  formInicio.api.Active := true;

  if formInicio.api.RecordCount > 0 then
    begin
      edt_urlApiCab.Text          := formInicio.apiurlApiCab.AsString;
      edt_tokenAcceso.Text        := formInicio.apitokenAcceso.AsString;
      //edt_IdServicio.Text         := formInicio.apiidServicio.AsString;
      edt_idAndroid.Text          := formInicio.apiidAndroid.AsString;
      edt_urlApiMarkey.Text       := formInicio.apiurlApiMarkey.AsString;
      edt_ApiKeyMarkey.Text       := formInicio.apiapiKeyMarkey.AsString;
      edt_nombreDispositivo.Text  := formInicio.apinombreDispositivo.AsString;
    end
  else
    begin
      edt_urlApiCab.Text          := '';
      edt_tokenAcceso.Text        := '';
      //edt_IdServicio.Text         := '';
      edt_idAndroid.Text          := '';
      edt_urlApiMarkey.Text       := '';
      edt_ApiKeyMarkey.Text       := '';
      edt_nombreDispositivo.Text  := '';
    end;
end;

procedure Tform_Configurar.botonIngresarClick(Sender: TObject);
begin
  if (usuario.Text <> '') and (clave.Text <> '') then
    begin
      login.Active := false;
      login.SQL.Text := 'select * from login where usuario = '+ quotedstr(usuario.Text) +' and clave = ' + quotedstr(clave.Text);
      login.Active := true;

      if login.RecordCount = 1 then
        begin
          cambiarFicha(fichaConfig,sender);
          sesionOk:= 1;
          ActualizarDatos;
        end
      else
        begin
          mensajeError.Text := 'USUARIO O CONTRASEÑA INCORRECTOS';
        end;
    end
  else
    begin
      mensajeError.Text := 'USUARIO O CONTRASEÑA INCORRECTOS';
    end;
end;

procedure Tform_Configurar.botonGrabarConfiguracionClick(Sender: TObject);
var
  v_urlApiCab,v_tokenAcceso, v_idServicio, v_idAndroid, v_urlApiMarkey, v_apiKeyMarkey, v_nombreDispositivo:string;
begin
  if sesionOK = 1 then
    begin
      if (edt_urlApiCab.Text <> '') and (edt_tokenAcceso.Text <> '') and (edt_idAndroid.Text <> '') and (edt_apiKeyMarkey.Text <> '')  and (edt_urlApiMarkey.Text <> '') and (edt_nombreDispositivo.Text <> '') then
        begin
          v_urlApiCab     := QuotedStr(edt_urlApiCab.Text);
          v_tokenAcceso   := QuotedStr(edt_tokenAcceso.Text);
          v_idAndroid     := QuotedStr(edt_idAndroid.Text);
          v_urlApiMarkey  := QuotedStr(edt_urlApiMarkey.Text);
          v_apiKeyMarkey  := QuotedStr(edt_ApiKeyMarkey.Text);
          v_nombreDispositivo := QuotedStr(edt_nombreDispositivo.Text);

          grabar.Active   := false;
          grabar.SQL.Text := 'update api set urlApiCab = ' + v_urlApiCab + ',tokenAcceso = ' + v_tokenAcceso + ',idAndroid = ' + v_idAndroid + ',urlApiMarkey = ' + v_urlApiMarkey + ',apiKeyMarkey = ' + v_apiKeyMarkey + ',nombreDispositivo =' + v_nombreDispositivo;
          grabar.ExecSQL;

          formInicio.actualizarDatosConexion;

          Close;
        end
      else
        begin
          ShowMessage('Todos los datos son obligatorios.');
        end;
    end
  else
    begin
      ShowMessage('No inició sesión.');
      Close;
    end;
end;

procedure Tform_Configurar.botonCancelarClick(Sender: TObject);
begin
  formInicio.actualizarDatosConexion;
  Close;
end;

procedure Tform_Configurar.botonCancelarConfiguracionClick(Sender: TObject);
begin
  formInicio.actualizarDatosConexion;
  Close;
end;

end.

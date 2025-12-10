unit Login_form;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FMX.StdCtrls, FMX.Effects, FMX.Controls.Presentation,
  FMX.Objects, FMX.Layouts, FMX.Edit, REST.Types, REST.Response.Adapter,
  REST.Client, Data.Bind.Components, Data.Bind.ObjectScope, FMX.Memo.Types,
  FMX.ScrollBox, FMX.Memo;

type
  TformLogin = class(TForm)
    lyCabecera: TLayout;
    rectCabecera: TRectangle;
    tituloForm: TLabel;
    rectanguloFondo: TRectangle;
    Mensajes: TLayout;
    mensajeOpacidad: TRectangle;
    mensajeMarco: TRectangle;
    mensajeTitulo: TLabel;
    ShadowEffect1: TShadowEffect;
    mensajeTexto: TLabel;
    mensajeRecBoton: TRectangle;
    mensajeBoton: TButton;
    mensajeBordeTop: TRectangle;
    api: TFDQuery;
    formulario: TLayout;
    dni: TEdit;
    clave: TEdit;
    Layout6: TLayout;
    rec_botonLogin: TRoundRect;
    mensajeError: TLabel;
    Layout8: TLayout;
    rec_botonCancelar: TRoundRect;
    grabar: TFDQuery;
    botonLogin: TButton;
    StyleBook1: TStyleBook;
    botonCancelar: TButton;
    fotoUsuario: TCircle;
    Image2: TImage;
    lyFoto: TLayout;
    apiurlApiCab: TStringField;
    apitokenAcceso: TStringField;
    apiidServicio: TIntegerField;
    apiidAndroid: TStringField;
    apitokenFcm: TStringField;
    apiloginNombre: TStringField;
    apiapiKeyMarkey: TStringField;
    apiurlApiMarkey: TStringField;
    loginReg: TFDMemTable;
    loginRegestado: TWideStringField;
    loginRegId_Usuario: TWideStringField;
    loginRegnombre: TWideStringField;
    loginRegapellido: TWideStringField;
    loginRegacceso_tablero: TWideStringField;
    apiloginApellido: TStringField;
    dispositivoCli: TRESTClient;
    dispositivoReq: TRESTRequest;
    dispositivoRes: TRESTResponse;
    dispositivoDSA: TRESTResponseDataSetAdapter;
    dispositivo: TFDMemTable;
    apinombreDispositivo: TStringField;
    lyLogoCAB: TLayout;
    logo: TImage;
    loginRegdni: TStringField;
    apiloginDni: TStringField;
    procedure mostrarMensaje(titulo, texto, boton,accion,tipo: string);
    procedure mensajeBotonClick(Sender: TObject);
    procedure ocultarMensaje(accion:string);
    procedure botonLoginClick(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
  private
    procedure registrarLogin(loginApellido: string; loginNombre, loginDni: string);
    procedure registrarDispositivo(loginDni:string; loginNombre: string; loginApellido: string; tokenFcm: string);
    
  public
    accionBotonMensaje:string;
  end;

var
  formLogin: TformLogin;

implementation

{$R *.fmx}

uses ModuloDatos, Inicio_form, System.JSON, RESTRequest4D, DataSet.Serialize.Adapter.RESTRequest4D;

procedure TformLogin.botonLoginClick(Sender: TObject);
var
  jsonBody: TJSONObject;
  response: IResponse;
  recurso: string;
begin
  if (dni.Text <> '') and (clave.Text <> '') then
    begin
      api.Active := false;
      api.SQL.Text := 'select * from api';
      api.Open();

      // Login con el sistema Markey. Uso la api de Markey.
      recurso := 'api/login';
      response := TRequest.New
              .BaseURL(apiurlApiMarkey.AsString)
              .resource(recurso)
              .AddParam('APIKey', apiapiKeyMarkey.AsString)
              .AddParam('Usuario', dni.Text)
              .AddParam('Password', clave.Text)
              .Accept('application/json')
              .Adapters(TDataSetSerializeAdapter.New(loginReg))
              .Post;


      if response.StatusCode = 200 then
        begin
          if (LoginRegacceso_tablero.AsBoolean = True) then
            begin
              // ACCESO PERMITIDO

              // grabo los datos del usuario que está logueado (en bd local), para no pedírselo la próxima vez que la abra.
              registrarLogin(LoginRegapellido.AsString,LoginRegnombre.AsString,LoginRegdni.AsString);

              datos.loginDni          := loginRegdni.AsString;
              datos.loginApellido     := loginRegapellido.AsString;
              datos.loginNombre       := loginRegnombre.AsString;
              datos.loginDispositivo  := apinombreDispositivo.AsString;

              if apitokenFcm.AsString <> '' then
                begin
                  try
                    // guardo en el servidor el tokenFCM con los datos del usuario logueado. También guarda un log en logDispositivo
                    dispositivoCli.BaseURL := apiurlApiCab.AsString + '/dispositivos/registrar';
                    dispositivoReq.Method := rmPOST;
                    dispositivoReq.Params.Clear;

                    // agrego el header
                    dispositivoReq.Params.AddHeader('TokenAcceso',datos.tokenAcceso);

                    // Crear el JSON
                    jsonBody := TJSONObject.Create;
                    jsonBody.AddPair('tokenFcm', apitokenFcm.AsString);
                    jsonBody.AddPair('loginDni', LoginRegdni.AsString);
                    jsonBody.AddPair('loginNombre', LoginRegnombre.AsString);
                    jsonBody.AddPair('loginApellido', LoginRegapellido.AsString);
                    jsonBody.AddPair('nombreDispositivo', apinombreDispositivo.AsString);
                    jsonBody.AddPair('idAndroid', apiidAndroid.AsString);
                    jsonBody.AddPair('idAplicacion', TJSONNumber.Create(3));

                    dispositivoReq.AddBody(jsonBody.ToString, ctAPPLICATION_JSON);
                    dispositivoReq.Execute;

                    if dispositivoRes.StatusCode <> 200 then
                      begin
                        mostrarMensaje('ERROR ' + dispositivoRes.StatusCode.ToString, 'El dispositivo no pudo ser registrado en el servidor de la CAB. No recibirá notificaciones. Avise a Tecnología de la Información', 'Aceptar', 'cerrarAplicacion','error');
                      end
                    else
                      begin
                        formInicio.ActualizarUsuario;
                        formInicio.actualizarNotificaciones(datos.loginDni);
                        mostrarMensaje('Hola ' + LoginRegNombre.AsString, 'Recibirás notificaciones de tus pacientes en este dispositivo. Mantenelo encendido y conectado a Internet', 'Aceptar', 'closeForm','ok');
                        //Close;
                      end;
                  except
                    on E:Exception do
                      begin
                        showmessage('Error en API: '+ dispositivoCli.BaseURL +' . Solicitá asitencia en Tecnología de la Información.');
                      end;
                  end;
                end;
            end
          else
            begin
              mostrarMensaje('ERROR', 'Hola ' + LoginRegapellido.AsString + ', ' + LoginRegnombre.AsString + '. No estás habilitado para usar esta aplicación.', 'Aceptar', 'cerrarAplicacion','error');
              registrarLogin('','','');
            end;
        end
      else
        begin
          mostrarMensaje('ACCESO DENEGADO', 'Usuario y/o contraseña incorrectos', 'Aceptar', '', 'error');
          registrarLogin('','','');
        end;


    end
  else
    begin
      mostrarMensaje('ACCESO DENEGADO', 'Usuario y/o contraseña incorrectos', 'Aceptar', '', 'error');
      registrarLogin('','','');
    end;
end;

procedure TformLogin.botonCancelarClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TformLogin.mensajeBotonClick(Sender: TObject);
begin
  ocultarMensaje(accionBotonMensaje);
end;

procedure TformLogin.mostrarMensaje(titulo, texto, boton, accion, tipo: string);
begin
  if tipo = 'ok' then
    begin
      mensajeBordeTop.Fill.Color := TAlphaColorRec.Dodgerblue; // azul
      mensajeRecBoton.Fill.Color := TAlphaColorRec.Dodgerblue; // azul
      mensajeBoton.TintColor     := TAlphaColorRec.Dodgerblue; // azul
    end;

  if tipo = 'error' then
    begin
      mensajeBordeTop.Fill.Color := TAlphaColorRec.Crimson; // rojo
      mensajeRecBoton.Fill.Color := TAlphaColorRec.Crimson; // rojo
      mensajeBoton.TintColor     := TAlphaColorRec.Crimson; // rojo
    end;

  if tipo = 'warning' then
    begin
      mensajeBordeTop.Fill.Color := TAlphaColorRec.Goldenrod;
      mensajeRecBoton.Fill.Color := TAlphaColorRec.Goldenrod;
      mensajeBoton.TintColor     := TAlphaColorRec.Goldenrod;
    end;

  accionBotonMensaje := accion;
  mensajeTitulo.Text := titulo;
  mensajeTexto.Text := texto;
  mensajeBoton.Text := boton;

  mensajeMarco.Visible := true;
  mensajeOpacidad.Visible := true;
end;

procedure TformLogin.ocultarMensaje(accion: string);
begin
  mensajeTitulo.Text := '';
  mensajeTexto.Text := '';
  mensajeBoton.Text := '';

  mensajeMarco.Visible := false;
  mensajeOpacidad.Visible := false;

  if(accion = 'cerrarAplicacion') then
    Application.Terminate;

  if(accion = 'closeForm') then
    formLogin.Close;
end;

procedure TformLogin.registrarDispositivo(loginDni, loginNombre, loginApellido, tokenFcm: string);
begin
  // Registro en el servidor los datos del usuario que se logueo y el token de Firebase



end;

procedure TformLogin.registrarLogin(loginApellido: string; loginNombre, loginDni: string);
begin
  // Grabo en la BD local los datos del usuario que se logueo.
  grabar.Active   := false;
  grabar.SQL.Text := 'update api set loginApellido = '+ quotedstr(loginApellido) +', loginNombre = ' + quotedstr(loginNombre) + ', loginDni = ' + loginDni;
  grabar.ExecSQL;
end;

end.

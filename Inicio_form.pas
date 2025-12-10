unit Inicio_form;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Layouts, FMX.Controls.Presentation, FMX.StdCtrls, FMX.MultiView,
  REST.Types, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter,
  REST.Client, Data.Bind.Components, Data.Bind.ObjectScope, FireDAC.Stan.Async,
  FireDAC.DApt, FMX.Effects,

  FMX.ListView,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,

  {$IFDEF ANDROID}
  FMX.PushNotification.Android,
  {$ENDIF}
  {$IFDEF IOS}
  FMX.PushNotification.FCM.iOS,
  {$ENDIF}

  System.PushNotification,
  System.Notification,
  FMX.Platform, FMX.Memo.Types, FMX.ScrollBox, FMX.Memo,
  RESTRequest4D, DataSet.Serialize.Adapter.RESTRequest4D, FMX.TabControl;


type
  TformInicio = class(TForm)
    menuLateral: TMultiView;
    contenedorMenu: TRectangle;
    perfilUsuario: TRectangle;
    fotoUsuario: TCircle;
    Image2: TImage;
    lbLoginApellido: TLabel;
    lbLoginNombre: TLabel;
    Label1: TLabel;
    lbLoginDni: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    botonSalir: TRoundRect;
    botonCerrarSesion: TButton;
    rec_botonConfigurar: TRectangle;
    Label7: TLabel;
    botonConfiguracion: TSpeedButton;
    Image1: TImage;
    StyleBook1: TStyleBook;
    api: TFDQuery;
    borrarLogin: TFDQuery;
    NotificationCenter: TNotificationCenter;
    guardarToken: TFDQuery;
    botonActualizar: TRoundRect;
    botonActualizarTareas: TButton;
    dispositivos: TFDMemTable;
    dispositivosestado: TWideStringField;
    dispositivosmensaje: TWideStringField;
    Mensajes: TLayout;
    opacidadFondoMensaje: TRectangle;
    marcoMensaje: TRectangle;
    tituloMensaje: TLabel;
    ShadowEffect2: TShadowEffect;
    textoMensaje: TLabel;
    rectanguloBoton: TRectangle;
    mensajeBoton: TButton;
    bordeMensajeTop: TRectangle;
    Rectangle2: TRectangle;
    Label6: TLabel;
    lb_copy: TLabel;
    apiurlApiCab: TStringField;
    apitokenAcceso: TStringField;
    apiidServicio: TIntegerField;
    apiidAndroid: TStringField;
    apitokenFcm: TStringField;
    apiloginNombre: TStringField;
    apiloginDni: TStringField;
    apiapiKeyMarkey: TStringField;
    apiurlApiMarkey: TStringField;
    apiloginApellido: TStringField;
    apinombreDispositivo: TStringField;
    notificaciones: TFDMemTable;
    notificacionesidNotificacion: TFloatField;
    notificacionestipoNotificacion: TFloatField;
    notificacionestituloNotificacion: TWideStringField;
    notificacionesidInternacion: TFloatField;
    notificacionespaciente: TWideStringField;
    notificacionesfechaIndicacion: TWideStringField;
    notificacionesprofesional: TWideStringField;
    notificacionesurgente: TFloatField;
    notificacionesidNotificacionMarkey: TFloatField;
    notificacionesidLog: TFloatField;
    notificacionesmedicacionGenerico: TWideStringField;
    notificacionesmedicacionDosis: TWideStringField;
    notificacionesmedicacionVia: TWideStringField;
    notificacionesmedicacionFrecuencia: TWideStringField;
    notificacionesmedicacionCompuestos: TWideStringField;
    notificacionesdietaIndicacion: TWideStringField;
    notificacionesdietaCantidad: TWideStringField;
    notificacionesdietaFrecuencia: TWideStringField;
    notificacionesdietaDuracion: TWideStringField;
    notificacionesobservaciones: TWideStringField;
    notificacionesleida: TFloatField;
    Notificacion: TLayout;
    Rectangle1: TRectangle;
    Layout1: TLayout;
    circulo: TCircle;
    Image3: TImage;
    Layout6: TLayout;
    lbTituloNotificacion: TLabel;
    Rectangle7: TRectangle;
    Layout7: TLayout;
    Label5: TLabel;
    lbPaciente: TLabel;
    Layout8: TLayout;
    Label4: TLabel;
    lbDni: TLabel;
    datosCamaFecha: TLayout;
    lyCama: TLayout;
    Label8: TLabel;
    lbCama: TLabel;
    lyFecha: TLayout;
    Label15: TLabel;
    lbFechaIndicacion: TLabel;
    ScrollBox1: TScrollBox;
    lyDatosNotificacion: TLayout;
    lbdietaIndicacion: TLabel;
    Label9: TLabel;
    recUrgente: TRectangle;
    Label10: TLabel;
    Label11: TLabel;
    lbdietaCantidad: TLabel;
    Label12: TLabel;
    lbdietaFrecuencia: TLabel;
    Label13: TLabel;
    lbdietaDuracion: TLabel;
    Label14: TLabel;
    lbObservaciones: TLabel;
    Label16: TLabel;
    lbProfesional: TLabel;
    mensajeRecBoton: TRectangle;
    botonMensaje: TButton;
    Layout9: TLayout;
    Rectangle8: TRectangle;
    botonRegistro: TButton;
    lbIdNotificacion: TLabel;
    lyCabecera: TLayout;
    rectCabecera: TRectangle;
    botonMenu: TButton;
    tituloForm: TLabel;
    rectanguloFondo: TRectangle;
    contenedor: TVertScrollBox;
    Rectangle3: TRectangle;
    Rectangle4: TRectangle;
    Layout2: TLayout;
    Image4: TImage;
    Layout3: TLayout;
    Rectangle5: TRectangle;
    Rectangle6: TRectangle;
    Layout4: TLayout;
    Image5: TImage;
    Layout5: TLayout;
    ShadowEffect3: TShadowEffect;
    notificacionescama: TStringField;
    notificacionesdniPaciente: TStringField;
    procedure actualizarDatosConexion;
    procedure FormActivate(Sender: TObject);
    procedure botonCerrarSesionClick(Sender: TObject);
    procedure ActualizarUsuario;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure botonActualizarTareasClick(Sender: TObject);
    procedure actualizarNotificaciones(dni:string);
    procedure botonConfiguracionClick(Sender: TObject);
    procedure mostrarMensaje(titulo, texto, boton,accion,tipo: string);
    procedure mensajeBotonClick(Sender: TObject);
    procedure ocultarMensaje(accion:string);
    procedure botonMensajeClick(Sender: TObject);
    procedure botonRegistroClick(Sender: TObject);
    procedure MarcarLeida(idNotificacion:integer);
    procedure CerrarNotificacion;
    procedure FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);




  private
    { Private declarations }
    FPushService: TPushService;
    FPushServiceConnection: TPushServiceConnection;

    function AppEventProc(AAppEvent: TApplicationEvent;  AContext: TObject): Boolean;
    procedure LimpiarNotificaciones;
    procedure OnServiceConnectionChange(Sender: TObject; PushChanges: TPushService.TChanges);
    procedure OnServiceConnectionReceiveNotification(Sender: TObject; const ServiceNotification: TPushServiceNotification);
    procedure GuardarTokenFCM(tokenFCM:string);

    procedure mostrarNotificacion(
      idNotificacion:Integer;
      tituloNotificacion:string;
      fecha:string;
      tipoIndicacion:string;
      cama:string;
      dniPaciente:string;
      paciente:string;
      urgente:string;
      dietaIndicacion:string;
      dietaCantidad:string;
      dietaFrecuencia:string;
      dietaDuracion:string;
      dietaObservaciones:string;
      profesional:string
    );
    procedure buscarNotificaciones;

    procedure borrarLoginEnServidor(dni: string);

    procedure clicBoton(Sender: TObject;  const Point: TPointF);

    function validarDispositivo(id:string):boolean;
    //function sesionIniciada(idDispositivo,loginDni: string): boolean;
  public
    { Public declarations }
    //urlApiCab, tokenAcceso,idServicio,loginDni,loginNombre,idDispositivo,apiKeyMarkey,urlApiMarkey:string;
    accionBotonMensaje:string;
    accionBotonMensajeError:string;

    // variables para las notificaciones push recibidas
    para,fecha,cama, dniPaciente, paciente, apellidoPaciente, tituloNotificacion,dni:string;
    tipoNotificacion, tipoIndicacion, profesional, urgente:string;
    dietaIndicacion, dietaCantidad, dietaFrecuencia, dietaDuracion, dietaObservaciones:string;
    idNotificacion: integer;
  end;

var
  formInicio: TformInicio;

implementation

{$R *.fmx}

uses ModuloDatos, Configurar_form, Login_form,System.JSON, LogLeidas_form;

{ TformInicio }

procedure TformInicio.actualizarDatosConexion;
begin
  api.Active    := false;
  api.SQL.Text  := 'select * from api';
  api.Open;

  if api.RecordCount > 0 then
    begin
      datos.urlApiCab         := apiurlApiCab.AsString;
      datos.tokenAcceso       := apitokenAcceso.AsString;
      datos.idAndroid         := apiidAndroid.AsString;
      datos.loginDispositivo  := apinombreDispositivo.AsString; // nombre del dispositivo
      datos.loginDni          := apiloginDni.AsString;
      datos.loginNombre       := apiloginNombre.AsString;
      datos.loginApellido     := apiloginApellido.AsString;

      datos.apiKeyMarkey      := apiapiKeyMarkey.AsString;
      datos.urlApiMarkey      := apiurlApiMarkey.AsString;



      if (datos.urlApiCab = '') or (datos.tokenAcceso = '') or (datos.idAndroid = '') or (datos.apiKeyMarkey = '') or (datos.urlApiMarkey = '')
      then
        begin
          Application.CreateForm(Tform_Configurar, form_Configurar);
          form_Configurar.Show;
        end
      else
        begin
          // verifico si el dispositivo está habilitado a usar la aplicación. (tabla CAB.dbo.dispositivosHabilitados)

          if validarDispositivo(datos.idAndroid) then
            begin
              if (datos.loginDni = '') and (datos.loginNombre = '') and (datos.loginApellido = '') then
                begin
                  // login del usuario
                  Application.CreateForm(TformLogin, formLogin);
                  formLogin.Show;
                end
              else
                begin
                  // el usuario ya está logueado, por lo tanto ingreso directamente a la aplicación.
                  ActualizarUsuario;
                  actualizarNotificaciones(datos.loginDni);
                end;
            end
          else
            begin
              // no autorizado
              mostrarMensaje('ACCESO DENEGADO', dispositivosmensaje.AsString,'Aceptar','cerrarAplicacion','error');
            end;
        end;
    end
  else
    begin
      // abro el formulario de configuración.
      Application.CreateForm(Tform_Configurar, form_Configurar);
      form_Configurar.Show;
    end;
end;

procedure TformInicio.actualizarNotificaciones(dni: string);
var
  rect,rec:TRectangle;
  cont,linea1:TLayout;
  contenedor:TVertScrollBox;
  response:IResponse;
  recurso:string;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
begin
  rectanguloFondo.DisposeOf;

  rec := TRectangle.Create(formInicio);
  rec.Parent := formInicio;
  rec.Align := TAlignLayout.Client;
  rec.Name := 'rectanguloFondo';
  rec.Fill.Kind := TBrushKind.Gradient;
  rec.Fill.Gradient.Style := TGradientStyle.Linear;
  rec.Fill.Gradient.Points.Points[0].Color := $FF9CD7F5;
  rec.Fill.Gradient.Points.Points[0].Offset := 0;
  rec.Fill.Gradient.Points.Points[1].Color := $FFFCFCFC;
  rec.Fill.Gradient.Points.Points[1].Offset := 0.496894419193267800;
  rec.Fill.Gradient.StartPosition.X := 0.5;
  rec.Fill.Gradient.StartPosition.Y := 1.0;
  rec.Fill.Gradient.StopPosition.X := 0.499999970197677600;
  rec.Fill.Gradient.StopPosition.Y := 0.0;

  rec.Stroke.Kind := TBrushKind.None;

  rec.Padding.Left := 10;
  rec.Padding.Top := 10;
  rec.Padding.Right := 10;
  rec.Padding.Bottom := 10;


  //contenedor.DisposeOf;
  contenedor                := TVertScrollBox.Create(rec);
  contenedor.Parent         := rec;
  contenedor.Align          := TAlignLayout.Client;
  contenedor.Visible        := true;
  contenedor.ShowScrollBars := true;
  contenedor.AutoHide       := true;
  contenedor.Enabled        := true;
  contenedor.HitTest        := true;

  botonActualizar.BringToFront;  // traigo el botón al frente

  // busco las notificaciones en el servidor (API)

  recurso := 'notificaciones/';

  response := TRequest.New
              .BaseURL(apiurlApiCab.AsString)
              .Resource(recurso)
              .AddHeader('TokenAcceso', apitokenAcceso.AsString)
              .AddParam('dni', dni)
              .AddParam('idAplicacion', '3') // 3 = app cocina en tableroCamas.dbo.aplicaciones
              .Accept('application/json')
              .Adapters(TDataSetSerializeAdapter.New(notificaciones))
              .Get;

  try
    if response.StatusCode = 200 then
      begin
        if notificaciones.RecordCount > 0 then
          begin
            //SinTareas.Visible := false;

            rectanguloFondo.Visible := true;

            //muestro todas las notificaciones creando los componentes en tiempo de ejecución.
            notificaciones.First;
            repeat
              //rectContenedor
              rect                := TRectangle.Create(contenedor);
              rect.Parent         := contenedor;
              rect.Name           := 'rectContenedor' + notificacionesIdNotificacion.AsString;
              rect.Fill.Kind      := TBrushKind.Solid;
              rect.Fill.Color     := $FFFEFEFE;
              rect.Stroke.Kind    := TBrushKind.Solid;
              rect.Stroke.Color   := $FFE2E2E2;
              rect.Align          := TAlignLayout.Top;
              rect.Height         := 80.0;
              rect.Margins.Left   := 10;
              rect.Margins.Right  := 10;
              rect.Margins.Top    := 5;
              rect.Margins.Bottom := 10;
              rect.XRadius        := 7;
              rect.YRadius        := 7;

              // efecto sombra
              with TShadowEffect.Create(rect) do
                begin
                  Parent      := rect;
                  Name        := 'efecto'+ notificacionesIdNotificacion.AsString;
                  Direction   := 45;
                  Distance    := 3;
                  Enabled     := true;
                  Opacity     := 0.6;
                  ShadowColor := TAlphaColorRec.Black;
                  Softness    := 0.3;
                end;

              // estado
              with TRectangle.Create(rect) do
                begin
                  Parent      := rect;
                  Name        := 'estado'+ notificacionesIdNotificacion.AsString;
                  Align       := TAlignLayout.Left;
                  Width       := 17.0;
                  Fill.Kind   := TBrushKind.Solid;
                  if(notificacionesleida.AsInteger = 0) then
                    Fill.Color := TAlphaColorRec.Tomato
                  else
                    Fill.Color := TAlphaColorRec.Yellowgreen;
                  Stroke.Kind := TBrushKind.None;
                  XRadius        := 7;
                  YRadius        := 7;
                  Corners        := [TCorner.TopLeft,TCorner.BottomLeft];
                end;

              //Layout cont: todos los datos se muestran acá
              cont                := TLayout.Create(rect);
              cont.Parent         := rect;
              cont.Name           := 'lyCont' + notificacionesIdNotificacion.AsString;
              cont.Align          := TAlignLayout.Client;
              cont.Margins.Top    := 10;
              cont.Margins.Bottom := 10;
              cont.Margins.Left   := 10;
              cont.Margins.Right  := 5;

              //Línea 1
              linea1                := TLayout.Create(cont);
              linea1.Parent         := cont;
              linea1.Name           := 'linea1' + notificacionesIdNotificacion.AsString;
              linea1.Height         := 33;
              linea1.Align          := TAlignLayout.Top;

              // cama
              with TLabel.Create(linea1) do
                begin
                  Parent                    := linea1;
                  Name                      := 'cama'+ notificacionesIdNotificacion.AsString;
                  Text                      := notificacionescama.AsString;
                  Align                     := TAlignLayout.Contents;
                  StyledSettings            := StyledSettings - [TStyledSetting.Style];
                  StyledSettings            := StyledSettings - [TStyledSetting.Size];
                  StyledSettings            := StyledSettings - [TStyledSetting.FontColor];
                  FontColor                 := TAlphaColorRec.Black;
                  TextSettings.Font.Size    := 18;
                  TextSettings.Font.Style   := [TFontStyle.fsBold];
                end;


              // fecha
              with TLabel.Create(linea1) do
                begin
                  Parent                    := linea1;
                  Name                      := 'lb_fecha'+ notificacionesIdNotificacion.AsString;
                  Text                      := copy(notificacionesfechaIndicacion.AsString,0,16);
                  StyledSettings            := StyledSettings - [TStyledSetting.Style];
                  StyledSettings            := StyledSettings - [TStyledSetting.Size];
                  StyledSettings            := StyledSettings - [TStyledSetting.FontColor];
                  Align                     := TAlignLayout.Right;
                  Autosize                  := false;
                  width                     := 132;
                  FontColor                 := $FF1394D7;
                  TextSettings.Font.Size    := 14;
                  TextSettings.Font.Style   := [TFontStyle.fsItalic];
                  TextSettings.HorzAlign    := TTextAlign.Trailing;
                end;


              // paciente
              with TLabel.Create(cont) do
                begin
                  Parent                    := cont;
                  Name                      := 'lb_paciente'+ notificacionesIdNotificacion.AsString;
                  Text                      := notificacionespaciente.AsString;
                  Align                     := TAlignLayout.Top;
                  StyledSettings            := StyledSettings - [TStyledSetting.Style];
                  StyledSettings            := StyledSettings - [TStyledSetting.Size];
                  StyledSettings            := StyledSettings - [TStyledSetting.FontColor];
                  FontColor                 := TAlphaColorRec.Black;
                  if StrLen(PChar(string(notificacionespaciente.AsString))) > 34  then // si el nombre del paciente tiene más de 34 de largo
                    TextSettings.Font.Size    := 14
                  else
                    TextSettings.Font.Size    := 16;


                  TextSettings.WordWrap     := true;
                  TextSettings.Font.Style   := [TFontStyle.fsBold];
                end;



              // boton
              with TButton.Create(rect) do
                begin
                  Parent      := rect;
                  Name        := 'boton'+ notificacionesidNotificacion.AsString;
                  Align       := TAlignLayout.Contents;
                  Text        := '';
                  Opacity     := 0.1;
                  Tag         := notificacionesidNotificacion.AsInteger;
                  OnTap       := clicBoton;
                end;
              notificaciones.Next;
            until (notificaciones.Eof);
          end
        else
          begin
            rectanguloFondo.Visible := false;
            //SinTareas.Visible := true;
          end;
      end
    else
      begin
        mostrarMensaje('ERROR' + response.StatusCode.ToString,'No se pudo acceder a las notificaciones','Aceptar','cerrarAplicacion','error');
      end;

  except
    on E:Exception do
      begin
        mostrarMensaje('ERROR','No se pudo conectar a la API. Solicite asitencia en Sistemas.','Aceptar','cerrarAplicacion','error');
      end;
  end;
end;

procedure TformInicio.ActualizarUsuario;
begin
  // busco los datos en la bd local
  api.Active := false;
  api.SQL.Text := 'select * from api';
  api.Open;

  // muestro los datos en el formulario
  lbLoginNombre.Text    := apiloginNombre.AsString;
  lbLoginApellido.Text  := apiloginApellido.AsString;
  lbLoginDni.Text       := apiloginDni.AsString;

  datos.loginDni := apiloginDni.AsString;
end;

function TformInicio.AppEventProc(AAppEvent: TApplicationEvent; AContext: TObject): Boolean;
begin
  if (AAppEvent = TApplicationEvent.BecameActive) then
        LimpiarNotificaciones;
end;

procedure TformInicio.borrarLoginEnServidor(dni: string);
var
  response : IResponse;
  recurso :string;
  idApp:integer;
  jsonBody: TJSONObject;
begin
  idApp := 3;

  jsonBody := TJSONObject.Create;
  jsonBody.AddPair('loginDni', dni);
  jsonBody.AddPair('idAplicacion',idApp);
  jsonBody.AddPair('idAndroid',datos.idAndroid);


  recurso := '/dispositivos/cerrarSesionDispositivo';

  response := TRequest.New
              .BaseURL(apiurlApiCab.AsString)
              .Resource(recurso)
              .AddHeader('TokenAcceso', apitokenAcceso.AsString)
              .AddBody(jsonBody.ToString, ctAPPLICATION_JSON)
              .Accept('application/json')
              .Post;
end;

procedure TformInicio.botonActualizarTareasClick(Sender: TObject);
begin
  actualizarNotificaciones(datos.loginDni);
end;

procedure TformInicio.botonCerrarSesionClick(Sender: TObject);
begin
  // vacío los campos loginNombre, loginDni y loginApellido en la base de datos local
  borrarLogin.Active := false;
  borrarLogin.SQL.Text := 'update api set loginNombre = null, loginDni = null, loginApellido = null';
  borrarLogin.ExecSQL;

  // borro el registro de login en el servidor
  borrarLoginEnServidor(datos.loginDni);

  // vuelvo a mostrar la pantalla de login
  Application.CreateForm(TformLogin, formLogin);
  formLogin.Show;
end;

procedure TformInicio.botonConfiguracionClick(Sender: TObject);
begin
  Application.CreateForm(Tform_Configurar, form_Configurar);
  form_Configurar.Show;
end;

procedure TformInicio.botonMensajeClick(Sender: TObject);
begin
  CerrarNotificacion;
//  MarcarLeida(lbIdNotificacion.Tag);
//
//  Notificacion.SendToBack;
//  Notificacion.Visible := false;
//  actualizarNotificaciones(datos.loginDni);
end;

procedure TformInicio.botonRegistroClick(Sender: TObject);
begin
  Application.CreateForm(TformLogLeidas, formLogLeidas);
  formLogLeidas.lbIdNotificacion.Text := 'ID notificacion: ' + lbidNotificacion.Tag.ToString;
  formLogLeidas.CargarLeidaDetalle(lbidNotificacion.Tag.ToString);
  formLogLeidas.Show;
end;

procedure TformInicio.buscarNotificaciones;
var
  Notifications : TArray<TPushServiceNotification>;
  x : integer;
begin
  Notifications := FPushService.StartupNotifications; // notificaciones que abriran la app

  if Length(Notifications) > 0 then
    begin
        for x := 0 to Notifications[0].DataObject.Count - 1 do
          begin
              // idNotificacion
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'idNotificacion' then
                begin
                  idNotificacion := Notifications[0].DataObject.Pairs[x].JsonValue.Value.ToInteger();
                end;

              // titulo de la notificacion
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'tituloNotificacion' then
                begin
                  tituloNotificacion := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // fecha
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'fecha' then
                begin
                  fecha := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // tipoIndicacion
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'tipoIndicacion' then
                begin
                  tipoIndicacion := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // cama
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'cama' then
                begin
                  cama := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // dniPaciente
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'dniPaciente' then
                begin
                  dniPaciente := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // paciente
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'paciente' then
                  paciente := Notifications[0].DataObject.Pairs[x].JsonValue.Value;

              // urgente
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'urgente' then
                  urgente := Notifications[0].DataObject.Pairs[x].JsonValue.Value;


              // dietaindicacion
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'dietaIndicacion' then
                begin
                  dietaIndicacion := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // dietaCantidad
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'dietaCantidad' then
                begin
                  dietaCantidad := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // dietaFrecuencia
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'dietaFrecuencia' then
                begin
                  dietaFrecuencia := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // dietaDuracion
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'dietaDuracion' then
                begin
                  dietaDuracion := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // dietaObservaciones
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'dietaObservaciones' then
                begin
                  dietaObservaciones := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;

              // profesional
              if Notifications[0].DataObject.Pairs[x].JsonString.Value = 'profesional' then
                begin
                  profesional := Notifications[0].DataObject.Pairs[x].JsonValue.Value;
                end;
          end;

        // muestro la notificación.
        mostrarNotificacion(
          idNotificacion,
          tituloNotificacion,
          fecha,
          tipoIndicacion,
          cama,
          dniPaciente,
          paciente,
          urgente,
          dietaIndicacion,
          dietaCantidad,
          dietaFrecuencia,
          dietaDuracion,
          dietaObservaciones,
          profesional
        );
    end;
end;

procedure TformInicio.CerrarNotificacion;
begin
  MarcarLeida(lbIdNotificacion.Tag);

  lbTituloNotificacion.Text := '';
  lbPaciente.Text := '';
  lbDni.Text := '';
  lbCama.Text := '';
  lbFechaIndicacion.Text := '';
  lbdietaIndicacion.Text := '';
  lbdietaCantidad.Text := '';
  lbdietaFrecuencia.Text := '';
  lbdietaDuracion.Text := '';
  lbProfesional.Text := '';
  lbObservaciones.Text := '';
  lbIdNotificacion.Text := 'ID: ';
  recUrgente.Visible := false;

  Notificacion.SendToBack;
  Notificacion.Visible := false;
  actualizarNotificaciones(datos.loginDni);
end;

procedure TformInicio.clicBoton(Sender: TObject; const Point: TPointF);
var
  id:string;
  e:boolean;
  JSONArray: TJSONArray;
  ItemObj: TJSONObject;
  I: Integer;
  Item: TListViewItem;
  idApp:integer;
begin
  idApp := 3;
  id := (sender as TButton).Tag.ToString;
  e:= notificaciones.Locate('idNotificacion',id,[]);

  // muestro el mensaje con la notificación.
  mostrarNotificacion(
    id.ToInteger(),
    notificacionestituloNotificacion.AsString,
    notificacionesfechaIndicacion.AsString,
    //notificaciones.tipoIndicacion,
    '1', // paso porque de todos modos no muestro este dato.
    notificacionescama.AsString,
    notificacionesdniPaciente.AsString,
    //'falta dni',
    notificacionespaciente.AsString,
    notificacionesurgente.AsString,
    notificacionesdietaIndicacion.AsString,
    notificacionesdietaCantidad.AsString,
    notificacionesdietaFrecuencia.AsString,
    notificacionesdietaDuracion.AsString,
    notificacionesobservaciones.AsString,
    notificacionesprofesional.AsString
  );
end;



procedure TformInicio.FormActivate(Sender: TObject);
begin
  actualizarDatosConexion;

  buscarNotificaciones; // busca y muestra la notificación.

  //actualizarNotificaciones(datos.loginDni);  // esto se está ejecutando en el procedure actualizarDatosConexion
end;

procedure TformInicio.FormCreate(Sender: TObject);
var
    AppEvent : IFMXApplicationEventService;
begin
  // Eventos de la App (para eliminar las notificaciones)
  if TPlatformServices.Current.SupportsPlatformService(IFMXApplicationEventService, IInterface(AppEvent)) then
    AppEvent.SetApplicationEventHandler(AppEventProc);

  FPushService := TPushServiceManager.Instance.GetServiceByName(TPushService.TServiceNames.FCM);
  FPushServiceConnection := TPushServiceConnection.Create(FPushService);

  FPushServiceConnection.OnChange := OnServiceConnectionChange;
  FPushServiceConnection.OnReceiveNotification := OnServiceConnectionReceiveNotification;

  FPushServiceConnection.Active := True;

  buscarNotificaciones;
end;

procedure TformInicio.FormKeyUp(Sender: TObject; var Key: Word;
  var KeyChar: Char; Shift: TShiftState);
begin
  if Key = vkHardwareBack then
  begin
    if Notificacion.Visible then
      begin
          Key := 0; // consume el evento -> evita que Android cierre automáticamente

          CerrarNotificacion;
      end;
  end;
end;

procedure TformInicio.FormShow(Sender: TObject);
begin
  buscarNotificaciones;
end;

procedure TformInicio.GuardarTokenFCM(tokenFCM: string);
begin
  // guardo en la bd local el token asignado al dispositivo por Firebase
  guardarToken.Active := false;
  guardarToken.SQL.Text := 'Update api set tokenFcm = ' + quotedstr(tokenFCM);
  guardarToken.ExecSQL;
end;

procedure TformInicio.LimpiarNotificaciones;
begin
  NotificationCenter.CancelAll;
end;

procedure TformInicio.MarcarLeida(idNotificacion: integer);
var
  response:IResponse;
  recurso:string;
  jsonBody: TJSONObject;
  idApp:integer;
begin
  idApp := 3;
  jsonBody := TJSONObject.Create;
  jsonBody.AddPair('idNotificacion', idNotificacion);
  jsonBody.AddPair('idAndroid',datos.idAndroid);
  jsonBody.AddPair('idAplicacion',idApp);

  recurso := 'notificaciones/leida';

  response := TRequest.New
              .BaseURL(formInicio.apiurlApiCab.AsString)
              .Resource(recurso)
              .AddHeader('TokenAcceso', formInicio.apitokenAcceso.AsString)
              .AddBody(jsonBody.ToString, ctAPPLICATION_JSON)
              .Accept('application/json')
              .Post;
  //showmessage(response.StatusCode.ToString + sLineBreak + 'idAndroid: ' + datos.idAndroid + sLineBreak + 'idNotificacion: ' + idNotificacion.ToString );
end;

procedure TformInicio.mensajeBotonClick(Sender: TObject);
begin
  ocultarMensaje(accionBotonMensajeError);
end;

procedure TformInicio.mostrarMensaje(titulo, texto, boton, accion,  tipo: string);
begin
  if tipo = 'ok' then
    begin
      bordeMensajeTop.Fill.Color := TAlphaColorRec.Dodgerblue; // azul
      rectanguloBoton.Fill.Color := TAlphaColorRec.Dodgerblue; // azul
      mensajeBoton.TintColor     := TAlphaColorRec.Dodgerblue; // azul
    end;

  if tipo = 'error' then
    begin
      bordeMensajeTop.Fill.Color := TAlphaColorRec.Crimson; // rojo
      rectanguloBoton.Fill.Color := TAlphaColorRec.Crimson; // rojo
      mensajeBoton.TintColor     := TAlphaColorRec.Crimson; // rojo
    end;

  if tipo = 'warning' then
    begin
      bordeMensajeTop.Fill.Color := TAlphaColorRec.Goldenrod;
      rectanguloBoton.Fill.Color := TAlphaColorRec.Goldenrod;
      mensajeBoton.TintColor     := TAlphaColorRec.Goldenrod;
    end;

  accionBotonMensajeError := accion;
  tituloMensaje.Text := titulo;
  textoMensaje.Text := texto;
  mensajeBoton.Text := boton;

  marcoMensaje.Visible := true;
  opacidadFondoMensaje.Visible := true;
end;

procedure TformInicio.ocultarMensaje(accion: string);
begin
  tituloMensaje.Text := '';
  textoMensaje.Text := '';
  mensajeBoton.Text := '';

  marcoMensaje.Visible := false;
  opacidadFondoMensaje.Visible := false;

  if(accion = 'cerrarAplicacion') then
    Application.Terminate;
end;

procedure TformInicio.mostrarNotificacion(
      idNotificacion:Integer;
      tituloNotificacion:string;
      fecha:string;
      tipoIndicacion:string;
      cama:string;
      dniPaciente:string;
      paciente:string;
      urgente:string;
      dietaIndicacion:string;
      dietaCantidad:string;
      dietaFrecuencia:string;
      dietaDuracion:string;
      dietaObservaciones:string;
      profesional:string
    );
begin
    //idNotificacion := idNotificacion;
    lbIdNotificacion.Tag := idNotificacion;
    lbTituloNotificacion.Text := tituloNotificacion;
    lbPaciente.Text := paciente;
    lbDni.Text := dniPaciente;
    lbCama.Text := cama;
    lbFechaIndicacion.Text := fecha;
    lbdietaIndicacion.Text := dietaIndicacion;
    lbdietaCantidad.Text := dietaCantidad;
    lbdietaFrecuencia.Text := dietaFrecuencia;
    lbdietaDuracion.Text := dietaDuracion;
    lbProfesional.Text := profesional;
    lbObservaciones.Text := dietaObservaciones;
    lbIdNotificacion.Text := 'ID: ' + idNotificacion.ToString();

    if urgente = '1' then
      recUrgente.Visible := true
    else
      recUrgente.Visible := false;

    Notificacion.BringToFront;
    Notificacion.Visible := true; // muestro la fichaNotificacion del TabControl
end;

procedure TformInicio.OnServiceConnectionChange(Sender: TObject;  PushChanges: TPushService.TChanges);
var
  tokenFCM:string;
begin
  if TPushService.TChange.Status in PushChanges then
    begin
      if FPushService.Status = TPushService.TStatus.Started then
        begin
        //memLog.Lines.Add('Servicio push iniciado con éxito');
        //memLog.Lines.Add('----');
        end
      else
        if FPushService.Status = TPushService.TStatus.StartupError then
          begin
            FPushServiceConnection.Active := False;

            //memLog.Lines.Add('Error al iniciar el servicio push');
            //memLog.Lines.Add(FPushService.StartupError);
            //memLog.Lines.Add('----');
          end;
    end;

  if TPushService.TChange.DeviceToken in PushChanges then
    begin
      // Obtengo el token de firebase para este dispositivo.
      tokenFCM := FPushService.DeviceTokenValue[TPushService.TDeviceTokenNames.DeviceToken];

      //memLog.Lines.Add('Token del dispositivo recibido');
      //memLog.Lines.Add('Token: ' + tokenFCM);
      //memLog.Lines.Add('---');

      // Si inició sesión en Firebase, guardo en la bd local el tokenFCM.
      GuardarTokenFCM(tokenFCM);
    end;
end;

procedure TformInicio.OnServiceConnectionReceiveNotification(Sender: TObject; const ServiceNotification: TPushServiceNotification);
var
  x   : integer;
  idNotificacion  : string;
begin
  for x := 0 to ServiceNotification.DataObject.Count - 1 do
    begin
      // idNotificacion
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'idNotificacion' then
        begin
          idNotificacion := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;
        end;

      // tituloNotificacion
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'tituloNotificacion' then
        begin
          tituloNotificacion := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;
        end;

      // Fecha
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'fecha' then
        begin
          fecha := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;
        end;

      // tipoIndicacion
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'tipoIndicacion' then
          tipoIndicacion := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // cama
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'cama' then
        begin
          cama := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;
        end;

      // dniPaciente
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'dniPaciente' then
          dniPaciente := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // Paciente
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'paciente' then
          paciente := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // urgente
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'urgente' then
        begin
          urgente := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;
        end;

      // dietaIndicacion
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'dietaIndicacion' then
          dietaIndicacion := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // dietaCantidad
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'dietaCantidad' then
          dietaCantidad := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // dietaFrecuencia
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'dietaFrecuencia' then
          dietaFrecuencia := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // dietaDuracion
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'dietaDuracion' then
          dietaDuracion := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // observaciones
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'dietaObservaciones' then
          dietaObservaciones := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;

      // profesional
      if ServiceNotification.DataObject.Pairs[x].JsonString.Value = 'profesional' then
          profesional := ServiceNotification.DataObject.Pairs[x].JsonValue.Value;


    end;

  // muestro el mensaje con la notificación.
  mostrarNotificacion(
        idNotificacion.ToInteger(),
        tituloNotificacion,
        fecha,
        tipoIndicacion,
        cama,
        dniPaciente,
        paciente,
        urgente,
        dietaIndicacion,
        dietaCantidad,
        dietaFrecuencia,
        dietaDuracion,
        dietaObservaciones,
        profesional
      );
end;

function TformInicio.validarDispositivo(id: string): boolean;
var
  res:boolean;
  response: IResponse;
begin
  res := false;

  response := TRequest.New.BaseURL(datos.urlApiCab + '/dispositivos/validar')
              .AddHeader('TokenAcceso', datos.tokenAcceso)
              .AddParam('idAndroid', id)
              .AddParam('idAplicacion', '3') // 3 = app cocina en tableroCamas.dbo.aplicaciones
              .Accept('application/json')
              .Adapters(TDataSetSerializeAdapter.New(dispositivos))
              .Get;

  try
    if response.StatusCode = 200 then
      begin
        if dispositivosestado.AsInteger = 1 then
          res := true
        else
          res := false;
      end
    else
      res := false;
  except
    on E:Exception do
      begin
        res := false;
      end;
  end;

  validarDispositivo := res;
end;

//function TformInicio.sesionIniciada(idDispositivo, loginDni: string): boolean;
//var
//  response : IResponse;
//begin
//  { devuelve true o false si la sesión del usuario es válida o no.
//    Para que la sesión sea válida los siguientes datos deben coincidir con los almacenados en la tabla TableroCamas.dbo.dispositivos
//    1- idAplicacion = 3
//    2- idDispositivo (ID de Android)
//    3- loginDni
//
//    Para esta validación se usa el webservice sesionIniciada
//   }
//
//  response := TRequest.New.BaseURL(datos.urlApiCab + '/dispositivos/sesionIniciada')
//                    .AddHeader('TokenAcceso', datos.tokenAcceso)
//                    .AddParam('idDispositivo', idDispositivo)
//                    .AddParam('idAplicacion', '3') // 3 = app cocina en tableroCamas.dbo.aplicaciones
//                    .AddParam('loginDni', loginDni)
//                    .Accept('application/json')
//                    //.Adapters(TDataSetSerializeAdapter.New(validarSesion))
//                    .Get;
//
//  if response.StatusCode = 200 then
//    Result := true // sesión no válida, debe iniciar sesión
//  else
//    Result := false;
//end;

end.

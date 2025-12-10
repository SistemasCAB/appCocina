unit LogLeidas_form;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Objects, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,System.JSON, System.DateUtils, FMX.Memo.Types,
  FMX.ScrollBox, FMX.Memo,

  RESTRequest4D;

//  DataSet.Serialize.Adapter.RESTRequest4D,
//  REST.Types,
//  System.Rtti,
//  REST.Response.Adapter, REST.Client, Data.Bind.ObjectScope


type
  TformLogLeidas = class(TForm)
    rectanguloFondo: TRectangle;
    lyCabecera: TLayout;
    Layout1: TLayout;
    titulo: TLabel;
    Rectangle1: TRectangle;
    lyNotificacion: TLayout;
    lbIdNotificacion: TLabel;
    contenedor: TVertScrollBox;
    Rectangle2: TRectangle;
    Button1: TButton;
    leidaPor: TFDMemTable;
    leidaPorfecha: TDateTimeField;
    leidaPoridDispositivo: TIntegerField;
    leidaPornombreDispositivo: TStringField;
    leidaPoridAplicacion: TIntegerField;
    leidaPornombreAplicacion: TStringField;
    leidaPordniUsuario: TStringField;
    leidaPornombreUsuario: TStringField;
    leidaPorapellidoUsuario: TStringField;
    memo: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure CargarLeidaDetalle(idNotificacion:string);
    function ParsearFechaISO(const AFecha: string): String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formLogLeidas: TformLogLeidas;

implementation

{$R *.fmx}

uses ModuloDatos;



procedure TformLogLeidas.Button1Click(Sender: TObject);
begin
  Close;
end;

procedure TformLogLeidas.CargarLeidaDetalle(idNotificacion:string);
var
  JSONArr, LeidaArr: TJSONArray;
  Obj, LeidaObj: TJSONObject;
  i: Integer;
  dni, apellido, nombre, dispositivo, fecha, app:string;

  response : IResponse;
  recurso:string;

  jsonRespuesta: string;
begin
  // obtengo el log de leidas.
  recurso := 'notificaciones/'+ idNotificacion +'/logLeida';
  response := TRequest.New.BaseURL(datos.urlApiCab)
                    .resource(recurso)
                    .AddHeader('TokenAcceso', datos.tokenAcceso)
                    .Accept('application/json')
                    .Get;

  jsonRespuesta := response.Content;

  if response.StatusCode = 200 then
    begin
      // Parsear el contenido de jsonRespuesta
      JSONArr := TJSONObject.ParseJSONValue(jsonRespuesta) as TJSONArray;
      try
        if (JSONArr <> nil) and (JSONArr.Count > 0) then
        begin
          for i := 0 to JSONArr.Count - 1 do
          begin
            Obj := JSONArr.Items[i] as TJSONObject;

            fecha       := Obj.GetValue<string>('fecha');
            dni         := Obj.GetValue<string>('dniUsuario');
            nombre      := Obj.GetValue<string>('nombreUsuario');
            apellido    := Obj.GetValue<string>('apellidoUsuario');
            dispositivo := Obj.GetValue<string>('nombreDispositivo');
            app         := Obj.GetValue<string>('nombreAplicacion');

            if (i <> 0) then
            begin
              memo.Lines.Add('----------------------------------------');
              memo.Lines.Add('');
            end;

            memo.Lines.Add('Fecha: ' + fecha);
            memo.Lines.Add('Usuario: ' + apellido + ', ' + nombre);
            memo.Lines.Add('Documento: ' + dni);
            memo.Lines.Add('Dispositivo: ' + dispositivo);
            memo.Lines.Add('Aplicación: ' + app);
          end;
        end
        else
          memo.Lines.Add('No hay registros de lectura de esta notificación.');
      finally
        JSONArr.Free;
      end;

    end
  else
    begin
      memo.Lines.Add('Status code: ' + response.StatusCode.ToString());
      memo.Lines.Add('Se produjo un error que impide obtener el log de lecturas de esta notificación.');
    end;


//      JSONArr := TJSONObject.ParseJSONValue(jsonRespuesta) as TJSONArray;
//      try
//
//        if (JSONArr <> nil) and (JSONArr.Count > 0) then
//        begin
//          Obj := JSONArr.Items[0] as TJSONObject;
//
//          // Verifica si existe la clave "leidaDetalle"
//          if Obj.TryGetValue<TJSONArray>('leidaDetalle', LeidaArr) then
//          begin
//
//            // Recorre cada registro dentro de "leidaDetalle"
//            for i := 0 to LeidaArr.Count - 1 do
//            begin
//              LeidaObj := LeidaArr.Items[i] as TJSONObject;
//
//              fecha       := ParsearFechaISO(LeidaObj.GetValue<string>('fecha'));
//              dni         := LeidaObj.GetValue<string>('dniUsuario');
//              nombre      := LeidaObj.GetValue<string>('nombreUsuario');
//              apellido    := LeidaObj.GetValue<string>('apellidoUsuario');
//              dispositivo := LeidaObj.GetValue<string>('nombreDispositivo');
//
//              if(i<>0) then
//                begin
//                  memo.Lines.Add('----------------------------------------');
//                  memo.Lines.Add('');
//                end;
//              memo.Lines.Add('Fecha: ' + fecha);
//              memo.Lines.Add('Usuario: ' + apellido + ', ' + nombre);
//              memo.Lines.Add('Documento: '+ dni);
//              memo.Lines.Add('Dispositivo: ' + dispositivo);
//
//
//            end;
//          end;
//        end;
//      finally
//        JSONArr.Free;
//      end;
end;

function TformLogLeidas.ParsearFechaISO(const AFecha: string): String;
var
  fec:string;
begin
  // Convierte "2025-10-23 10:32:25" a "23-10-2025 10:32:25"

  fec := Copy(AFecha, 9, 2) + '-' + Copy(AFecha, 6, 2) +'-'+ Copy(AFecha, 1, 4); // dia-mes-año

  fec := fec + ' ' + Copy(AFecha, 12, 2) + ':'+  Copy(AFecha, 15, 2) +':'+ Copy(AFecha, 18, 2);

  Result := fec;
end;

end.

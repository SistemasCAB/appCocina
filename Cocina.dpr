program Cocina;

uses
  System.StartUpCopy,
  FMX.Forms,
  Inicio_form in 'Inicio_form.pas' {formInicio},
  ModuloDatos in 'ModuloDatos.pas' {datos: TDataModule},
  Configurar_form in 'Configurar_form.pas' {form_Configurar},
  Login_form in 'Login_form.pas' {formLogin},
  LogLeidas_form in 'LogLeidas_form.pas' {formLogLeidas};

{$R *.res}

begin
  Application.Initialize;
  Application.FormFactor.Orientations := [TFormOrientation.Portrait];
  Application.CreateForm(Tdatos, datos);
  Application.CreateForm(TformInicio, formInicio);
  // Application.CreateForm(TformPrueba, formPrueba);
  Application.Run;
end.

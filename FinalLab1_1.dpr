program FinalLab1_1;

uses
  Vcl.Forms,
  Lab1_1 in 'Lab1_1.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.

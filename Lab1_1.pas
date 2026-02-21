unit Lab1_1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ExtDlgs, System.Math, System.Generics.Collections, System.IOUtils;

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    FileButton: TMenuItem;
    InstructionButton: TMenuItem;
    AboutDevButton: TMenuItem;
    OpenButton: TMenuItem;
    CloseButton: TMenuItem;
    ExitButton: TMenuItem;
    RadioGroupLanguage: TRadioGroup;
    RadioGroupCypher: TRadioGroup;
    RadioGroupAction: TRadioGroup;
    InputLabel: TLabel;
    OutputLabel: TLabel;
    KeyLabel: TLabel;
    InputStringEdit: TEdit;
    KeyStringEdit: TEdit;
    OutputStringLabel: TLabel;
    OpenTextFileDialog1: TOpenTextFileDialog;
    SaveTextFileDialog1: TSaveTextFileDialog;
    ResultButton: TButton;
    procedure ResultButtonClick(Sender: TObject);
    procedure OpenButtonClick(Sender: TObject);
    procedure ExitButtonClick(Sender: TObject);
    procedure InstructionButtonClick(Sender: TObject);
    procedure AboutDevButtonClick(Sender: TObject);
    procedure CloseButtonClick(Sender: TObject);
  private
    { Private declarations }
    function GetAlphabet: string;
    function FilterText(const Text, Alpha: string): string;
    // Столбцовый метод
    function GetColumnarRanks(Key: string): TArray<Integer>;
    function ColumnarEncrypt(Text, Key: string): string;
    function ColumnarDecrypt(Text, Key: string): string;
    // Виженер
    function VigenereProcess(Text, Key, Alpha: string; IsEncrypt: Boolean): string;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

const
  ALPHA_EN = 'abcdefghijklmnopqrstuvwxyz';
  ALPHA_RU = 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя';

{ --- ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ --- }

function TForm1.GetAlphabet: string;
begin
  if RadioGroupLanguage.ItemIndex = 0 then Result := ALPHA_EN else Result := ALPHA_RU;
end;

function TForm1.FilterText(const Text, Alpha: string): string;
var C: Char;
begin
  Result := '';
  for C in Text.ToLower do
    if Pos(C, Alpha) > 0 then Result := Result + C;
end;

{ --- ЛОГИКА СТОЛБЦОВОГО МЕТОДА --- }

function TForm1.GetColumnarRanks(Key: string): TArray<Integer>;
var
  i, j: Integer;
  SortedChars: TArray<Char>;
  Used: TArray<Boolean>;
begin
  SetLength(Result, Length(Key));
  SetLength(Used, Length(Key));
  SetLength(SortedChars, Length(Key));
  for i := 1 to Length(Key) do SortedChars[i-1] := Key[i];
  TArray.Sort<Char>(SortedChars);
  for i := 0 to Length(SortedChars) - 1 do
    for j := 1 to Length(Key) do
      if (not Used[j-1]) and (Key[j] = SortedChars[i]) then
      begin
        Result[j-1] := i + 1;
        Used[j-1] := True;
        Break;
      end;
end;

function TForm1.ColumnarEncrypt(Text, Key: string): string;
var
  Ranks: TArray<Integer>;
  Rows, Cols, i, j, k: Integer;
  Matrix: TArray<TArray<string>>;
  Temp: TArray<string>;
begin
  Cols := Length(Key);
  Ranks := GetColumnarRanks(Key);
  Rows := Ceil(Length(Text) / Cols);
  SetLength(Matrix, Cols);
  for i := 0 to Cols - 1 do SetLength(Matrix[i], Rows + 1);
  for i := 0 to Cols - 1 do Matrix[i][0] := IntToStr(Ranks[i]);
  k := 1;
  for i := 1 to Rows do
    for j := 0 to Cols - 1 do begin
      if k <= Length(Text) then Matrix[j][i] := Text[k] else Matrix[j][i] := ' ';
      Inc(k);
    end;
  for i := 0 to Cols - 2 do
    for j := 0 to Cols - 2 - i do
      if StrToInt(Matrix[j][0]) > StrToInt(Matrix[j+1][0]) then begin
        Temp := Matrix[j]; Matrix[j] := Matrix[j+1]; Matrix[j+1] := Temp;
      end;
  Result := '';
  for j := 0 to Cols - 1 do
    for i := 1 to Rows do Result := Result + Matrix[j][i];
end;

function TForm1.ColumnarDecrypt(Text, Key: string): string;
var
  Ranks, Seq: TArray<Integer>;
  Rows, Cols, i, j, k: Integer;
  Matrix, FinalMatrix: TArray<TArray<string>>;
begin
  Cols := Length(Key);
  Ranks := GetColumnarRanks(Key);
  SetLength(Seq, Cols);
  for i := 0 to Cols - 1 do Seq[i] := i + 1;
  Rows := Ceil(Length(Text) / Cols);
  SetLength(Matrix, Cols);
  for i := 0 to Cols - 1 do SetLength(Matrix[i], Rows + 2);
  for i := 0 to Cols - 1 do begin
    Matrix[i][0] := IntToStr(Ranks[i]);
    Matrix[i][1] := IntToStr(Seq[i]);
  end;
  k := 1;
  for j := 0 to Cols - 1 do
    for i := 2 to Rows + 1 do begin
      if k <= Length(Text) then Matrix[j][i] := Text[k] else Matrix[j][i] := ' ';
      Inc(k);
    end;
  SetLength(FinalMatrix, Cols);
  for i := 0 to Cols - 1 do
    for j := 0 to Cols - 1 do
      if StrToInt(Matrix[j][1]) = Ranks[i] then begin
        FinalMatrix[i] := Matrix[j];
        Break;
      end;
  Result := '';
  for i := 2 to Rows + 1 do
    for j := 0 to Cols - 1 do Result := Result + FinalMatrix[j][i];
end;

{ --- ЛОГИКА ВИЖЕНЕРА --- }

function TForm1.VigenereProcess(Text, Key, Alpha: string; IsEncrypt: Boolean): string;
var
  Matrix: TArray<TArray<string>>;
  KeySeq: TArray<Integer>;
  i, j, RowIdx, ColIdx, Len: Integer;
begin
  Len := Length(Alpha);
  SetLength(Matrix, Len + 1, Len + 2);
  for j := 2 to Len + 1 do Matrix[0, j] := Alpha[j - 1];
  for i := 1 to Len do begin
    Matrix[i, 0] := IntToStr(i - 1);
    Matrix[i, 1] := Alpha[i];
    for j := 0 to Len - 1 do
      Matrix[i, j + 2] := Alpha[((j + (i - 1)) mod Len) + 1];
  end;
  SetLength(KeySeq, Length(Text));
  for i := 0 to Length(Text) - 1 do
    KeySeq[i] := (Pos(Key[(i mod Length(Key)) + 1], Alpha) - 1 + (i div Length(Key))) mod Len;

  Result := '';
  for i := 1 to Length(Text) do begin
    RowIdx := KeySeq[i - 1] + 1;
    if IsEncrypt then begin
      ColIdx := Pos(Text[i], Alpha) + 1;
      Result := Result + Matrix[RowIdx, ColIdx];
    end else begin
      for j := 2 to Len + 1 do
        if Matrix[RowIdx, j] = Text[i] then begin
          Result := Result + Matrix[0, j];
          Break;
        end;
    end;
  end;
end;

{ --- ОБРАБОТЧИКИ СОБЫТИЙ --- }

procedure TForm1.ResultButtonClick(Sender: TObject);
var
  Alpha, Key, Input: string;
begin
  Alpha := GetAlphabet;
  Key := FilterText(KeyStringEdit.Text, Alpha);

  if Key = '' then begin
    ShowMessage('Ключ пуст или несоответствие языков!'); Exit;
  end;

  if RadioGroupCypher.ItemIndex = 0 then // Столбцовый метод
  begin
    // ВАЖНО: При шифровании фильтруем текст, при дешифровании - нет (там могут быть пробелы)
    if RadioGroupAction.ItemIndex = 0 then
    begin
      Input := FilterText(InputStringEdit.Text, Alpha);
      OutputStringLabel.Caption := ColumnarEncrypt(Input, Key); // Строго шифрование
    end
    else
    begin
      Input := InputStringEdit.Text;
      OutputStringLabel.Caption := Trim(ColumnarDecrypt(Input, Key)); // Строго дешифрование
    end;
  end
  else // Виженер
  begin
    Input := FilterText(InputStringEdit.Text, Alpha);
    OutputStringLabel.Caption := VigenereProcess(Input, Key, Alpha, RadioGroupAction.ItemIndex = 0);
  end;
end;

procedure TForm1.OpenButtonClick(Sender: TObject);
begin
  if OpenTextFileDialog1.Execute then
    InputStringEdit.Text := TFile.ReadAllText(OpenTextFileDialog1.FileName, TEncoding.UTF8);
end;

procedure TForm1.InstructionButtonClick(Sender: TObject);
begin
  ShowMessage('Инструкция:'#13'1. Выберите язык и метод.'#13'2. Введите ключ (только буквы выбранного языка).'#13'3. Загрузите файл или введите текст.'#13'4. Нажмите "Выполнить".');
end;

procedure TForm1.AboutDevButtonClick(Sender: TObject);
begin
  ShowMessage('Разработчик: Студент Группы 451004 Киселев Владислав'#13'Лабораторная работа №1.'#13'2026г.');
end;

procedure TForm1.CloseButtonClick(Sender: TObject);
begin
  InputStringEdit.Clear;
  OutputStringLabel.Caption := '...';
end;

procedure TForm1.ExitButtonClick(Sender: TObject);
begin
  Application.Terminate;
end;

end.

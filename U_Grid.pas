unit U_Grid;

interface
uses System.Generics.Collections, U_Constant;

type
  TCella = class
  private
    FColore: Integer;
  public
    constructor Create(AColore: Integer = BYT_VUOTO);
    property Colore: Integer read FColore write FColore;
    function IsVuota: Boolean;
  end;

  TRiga = class
  private
    FCelle: TList<TCella>;
  public
    constructor Create;
    destructor Destroy; override;
    function GetCella(X: Integer): TCella;
    function IsCompleta: Boolean;
    procedure Svuota;
    procedure CopiaRiga(ARiga: TRiga);
    property Celle: TList<TCella> read FCelle;
  end;

  TGriglia = class
  private
    FRighe: TList<TRiga>;
  public
    constructor Create;
    destructor Destroy; override;
    function GetCella(X, Y: Integer): TCella;
    function GetRiga(Y: Integer): TRiga;
    procedure SpostaRigheGiu(DaRiga: Integer);
    procedure AggiungiRigaVuota;
    function EliminaRigheComplete: Integer;
    property Righe: TList<TRiga> read FRighe;
  end;

implementation

{ TCella }

constructor TCella.Create(AColore: Integer);
begin
  FColore := AColore;
end;

function TCella.IsVuota: Boolean;
begin
  Result := FColore = BYT_VUOTO;
end;

{ TRiga }

constructor TRiga.Create;
var i: Integer;
begin
  FCelle := TList<TCella>.Create;
  for i := 0 to BYT_COLONNE - 1 do
    FCelle.Add(TCella.Create);
end;

destructor TRiga.Destroy;
var Cella: TCella;
begin
  for Cella in FCelle do
    Cella.Free;
  FCelle.Free;
  inherited;
end;

function TRiga.GetCella(X: Integer): TCella;
begin
  Result := FCelle[X];
end;

function TRiga.IsCompleta: Boolean;
var Cella: TCella;
begin
  Result := True;
  for Cella in FCelle do
    if Cella.IsVuota then
    begin
      Result := False;
      Break;
    end;
end;

procedure TRiga.Svuota;
var Cella: TCella;
begin
  for Cella in FCelle do
    Cella.Colore := BYT_VUOTO;
end;

procedure TRiga.CopiaRiga(ARiga: TRiga);
var i: Integer;
begin
  for i := 0 to BYT_COLONNE - 1 do
    FCelle[i].Colore := ARiga.FCelle[i].Colore;
end;

{ TGriglia }

constructor TGriglia.Create;
var i: Integer;
begin
  FRighe := TList<TRiga>.Create;
  for i := 0 to BYT_RIGHE - 1 do
    FRighe.Add(TRiga.Create);
end;

destructor TGriglia.Destroy;
var Riga: TRiga;
begin
  for Riga in FRighe do
    Riga.Free;
  FRighe.Free;
  inherited;
end;

function TGriglia.GetCella(X, Y: Integer): TCella;
begin
  Result := FRighe[Y].GetCella(X);
end;

function TGriglia.GetRiga(Y: Integer): TRiga;
begin
  Result := FRighe[Y];
end;

procedure TGriglia.SpostaRigheGiu(DaRiga: Integer);
var i: Integer;
begin
  for i := DaRiga downto 1 do
    FRighe[i].CopiaRiga(FRighe[i - 1]);
  FRighe[0].Svuota;
end;

procedure TGriglia.AggiungiRigaVuota;
begin
  FRighe.Insert(0, TRiga.Create);
  if FRighe.Count > BYT_RIGHE then
  begin
    FRighe.Last.Free;
    FRighe.Delete(FRighe.Count - 1);
  end;
end;

function TGriglia.EliminaRigheComplete: Integer;
var i: Integer;
begin
  Result := 0;
  i := BYT_RIGHE - 1;
  while i >= 0 do
  begin
    if FRighe[i].IsCompleta then
    begin
      SpostaRigheGiu(i);
      Inc(Result);
    end
    else
      Dec(i);
  end;
end;

end.

unit BloccoTetris;

interface
uses System.Classes, System.SysUtils, MMSystem, U_Constant, U_Grid, Winapi.Windows;

type
  TSuono = class
    Private
    fSound: TStringList;
    public
      Constructor Create;
      Destructor Destroy;
      Procedure Play(nSound: Integer);
      Procedure StopPlay;
      Procedure Load;
      Procedure PlayFile(sFile:String);
      Property Sound: TStringList read fSound write fSound;
  end;

type
  TBloccoTetris = class
  private
    fColore: Integer;
    fTipo: Integer;
    fQ1: TPoint;
    fQ2: TPoint;
    fQ3: TPoint;
    fQ4: TPoint;
    fPR: TPoint;

    fCloneColore: Integer;
    fCloneTipo: Integer;
    fCloneQ1: TPoint;
    fCloneQ2: TPoint;
    fCloneQ3: TPoint;
    fCloneQ4: TPoint;
    fClonePR: TPoint;

    function GetQ1: TPoint;
    procedure SetQ1(const Value: TPoint);

  public
    Constructor create(bytTipo, bytColore, shrQ1_X, shrQ1_Y, shrQ2_X,
                       shrQ2_Y, shrQ3_X, shrQ3_Y, shrQ4_X, shrQ4_Y, shrPR_X, shrPR_Y: Integer);Overload;
    Constructor create();Overload;
    Procedure Clear;
    Procedure Clone;
    Procedure Reset;
    Function Check(Griglia: TGriglia): Boolean;
    Procedure Move(nDirection: Integer);
    Procedure Turn(nDirection: Integer);
    Procedure ApplicaAGriglia(Griglia: TGriglia);
    Procedure RimuoviDaGriglia(Griglia: TGriglia);
    
    PROPERTY Tipo: Integer Read fTipo write fTipo;
    PROPERTY Colore: Integer Read fColore write fColore;
    PROPERTY Q1: TPoint Read GetQ1 write SetQ1;
    PROPERTY Q2: TPoint Read fQ2 write fQ2;
    PROPERTY Q3: TPoint Read fQ3 write fQ3;
    PROPERTY Q4: TPoint Read fQ4 write fQ4;
    PROPERTY PR: TPoint Read fPR write fPR;
  end;

implementation

{ TBloccoTetris }

function TBloccoTetris.Check(Griglia: TGriglia): Boolean;
begin
  Result := True;

  // Controllo limiti griglia
  IF ((fQ1.Y > (BYT_RIGHE - 1)) OR (fQ1.Y < 0) OR (fQ1.X > (BYT_COLONNE - 1)) OR (fQ1.X < 0)) or
     ((fQ2.Y > (BYT_RIGHE - 1)) OR (fQ2.Y < 0) OR (fQ2.X > (BYT_COLONNE - 1)) OR (fQ2.X < 0)) or
     ((fQ3.Y > (BYT_RIGHE - 1)) OR (fQ3.Y < 0) OR (fQ3.X > (BYT_COLONNE - 1)) OR (fQ3.X < 0)) or
     ((fQ4.Y > (BYT_RIGHE - 1)) OR (fQ4.Y < 0) OR (fQ4.X > (BYT_COLONNE - 1)) OR (fQ4.X < 0)) then
  begin
    Result := False;
    Exit;
  end;

  // Controllo se le posizioni sono occupate (escludendo la posizione precedente del blocco stesso)
  if (not ((fQ1.X = fCloneQ1.X) AND (fQ1.Y = fCloneQ1.Y)) AND
      not ((fQ1.X = fCloneQ2.X) AND (fQ1.Y = fCloneQ2.Y)) AND
      not ((fQ1.X = fCloneQ3.X) AND (fQ1.Y = fCloneQ3.Y)) AND
      not ((fQ1.X = fCloneQ4.X) AND (fQ1.Y = fCloneQ4.Y))) then
  begin
    if not Griglia.GetCella(fQ1.X, fQ1.Y).IsVuota then
    begin
      Result := False;
      Exit;
    end;
  end;

  if (not ((fQ2.X = fCloneQ1.X) AND (fQ2.Y = fCloneQ1.Y)) AND
      not ((fQ2.X = fCloneQ2.X) AND (fQ2.Y = fCloneQ2.Y)) AND
      not ((fQ2.X = fCloneQ3.X) AND (fQ2.Y = fCloneQ3.Y)) AND
      not ((fQ2.X = fCloneQ4.X) AND (fQ2.Y = fCloneQ4.Y))) then
  begin
    if not Griglia.GetCella(fQ2.X, fQ2.Y).IsVuota then
    begin
      Result := False;
      Exit;
    end;
  end;

  if (not ((fQ3.X = fCloneQ1.X) AND (fQ3.Y = fCloneQ1.Y)) AND
      not ((fQ3.X = fCloneQ2.X) AND (fQ3.Y = fCloneQ2.Y)) AND
      not ((fQ3.X = fCloneQ3.X) AND (fQ3.Y = fCloneQ3.Y)) AND
      not ((fQ3.X = fCloneQ4.X) AND (fQ3.Y = fCloneQ4.Y))) then
  begin
    if not Griglia.GetCella(fQ3.X, fQ3.Y).IsVuota then
    begin
      Result := False;
      Exit;
    end;
  end;

  if (not ((fQ4.X = fCloneQ1.X) AND (fQ4.Y = fCloneQ1.Y)) AND
      not ((fQ4.X = fCloneQ2.X) AND (fQ4.Y = fCloneQ2.Y)) AND
      not ((fQ4.X = fCloneQ3.X) AND (fQ4.Y = fCloneQ3.Y)) AND
      not ((fQ4.X = fCloneQ4.X) AND (fQ4.Y = fCloneQ4.Y))) then
  begin
    if not Griglia.GetCella(fQ4.X, fQ4.Y).IsVuota then
    begin
      Result := False;
      Exit;
    end;
  end;
//  Result := True;
//
//  IF ((fQ1.Y > (BYT_RIGHE - 1)) OR (fQ1.Y < 0) OR (fQ1.X > (BYT_COLONNE - 1)) OR (fQ1.X < 0)) or
//     ((fQ2.Y > (BYT_RIGHE - 1)) OR (fQ2.Y < 0) OR (fQ2.X > (BYT_COLONNE - 1)) OR (fQ2.X < 0)) or
//     ((fQ3.Y > (BYT_RIGHE - 1)) OR (fQ3.Y < 0) OR (fQ3.X > (BYT_COLONNE - 1)) OR (fQ3.X < 0)) or
//     ((fQ4.Y > (BYT_RIGHE - 1)) OR (fQ4.Y < 0) OR (fQ4.X > (BYT_COLONNE - 1)) OR (fQ4.X < 0)) then
//    Result := False
//
//  else if (((fQ1.X = fCloneQ1.X) AND (fQ1.Y = fCloneQ1.Y)) OR
//          ((fQ1.X = fCloneQ2.X) AND (fQ1.Y = fCloneQ2.Y)) OR
//          ((fQ1.X = fCloneQ3.X) AND (fQ1.Y = fCloneQ3.Y)) OR
//          ((fQ1.X = fCloneQ4.X) AND (fQ1.Y = fCloneQ4.Y))) or
//
//          (((fQ2.X = fCloneQ1.X) AND (fQ2.Y = fCloneQ1.Y)) OR
//          ((fQ2.X = fCloneQ2.X) AND (fQ2.Y = fCloneQ2.Y)) OR
//          ((fQ2.X = fCloneQ3.X) AND (fQ2.Y = fCloneQ3.Y)) OR
//          ((fQ2.X = fCloneQ4.X) AND (fQ2.Y = fCloneQ4.Y))) or
//
//          (((fQ3.X = fCloneQ1.X) AND (fQ3.Y = fCloneQ1.Y)) OR
//          ((fQ3.X = fCloneQ2.X) AND (fQ3.Y = fCloneQ2.Y)) OR
//          ((fQ3.X = fCloneQ3.X) AND (fQ3.Y = fCloneQ3.Y)) OR
//          ((fQ3.X = fCloneQ4.X) AND (fQ3.Y = fCloneQ4.Y))) or
//
//          (((fQ4.X = fCloneQ1.X) AND (fQ4.Y = fCloneQ1.Y)) OR
//          ((fQ4.X = fCloneQ2.X) AND (fQ4.Y = fCloneQ2.Y)) OR
//          ((fQ4.X = fCloneQ3.X) AND (fQ4.Y = fCloneQ3.Y)) OR
//          ((fQ4.X = fCloneQ4.X) AND (fQ4.Y = fCloneQ4.Y)))  THEN
//    Result := True
//
//  else if (not Griglia.GetCella(fQ1.X, fQ1.Y).IsVuota) or
//          (not Griglia.GetCella(fQ2.X, fQ2.Y).IsVuota) or
//          (not Griglia.GetCella(fQ3.X, fQ3.Y).IsVuota) or
//          (not Griglia.GetCella(fQ4.X, fQ4.Y).IsVuota) then
//    Result := False
//  else
//    Result := True;
end;

procedure TBloccoTetris.ApplicaAGriglia(Griglia: TGriglia);
begin
  Griglia.GetCella(fQ1.X, fQ1.Y).Colore := fColore;
  Griglia.GetCella(fQ2.X, fQ2.Y).Colore := fColore;
  Griglia.GetCella(fQ3.X, fQ3.Y).Colore := fColore;
  Griglia.GetCella(fQ4.X, fQ4.Y).Colore := fColore;
end;

procedure TBloccoTetris.RimuoviDaGriglia(Griglia: TGriglia);
begin
  Griglia.GetCella(fQ1.X, fQ1.Y).Colore := BYT_VUOTO;
  Griglia.GetCella(fQ2.X, fQ2.Y).Colore := BYT_VUOTO;
  Griglia.GetCella(fQ3.X, fQ3.Y).Colore := BYT_VUOTO;
  Griglia.GetCella(fQ4.X, fQ4.Y).Colore := BYT_VUOTO;
end;

procedure TBloccoTetris.Clear;
begin
  fColore := 0;
  fTipo := 0;
  fPR.X := 0;
  fPR.Y := 0;
  fQ2.X := 0;
  fQ3.X := 0;
  fQ2.Y := 0;
  fQ3.Y := 0;
  fQ1.X := 0;
  fQ1.Y := 0;
  fQ4.X := 0;
  fQ4.Y := 0;
end;

procedure TBloccoTetris.Clone;
begin
  fCloneColore := fColore;
  fCloneTipo   := fTipo;
  fCloneQ1   := fQ1;
  fCloneQ2   := fQ2;
  fCloneQ3   := fQ3;
  fCloneQ4   := fQ4;
  fClonePR   := fPR;
end;

constructor TBloccoTetris.create;
begin
//
end;

constructor TBloccoTetris.create(bytTipo, bytColore, shrQ1_X, shrQ1_Y, shrQ2_X,
  shrQ2_Y, shrQ3_X, shrQ3_Y, shrQ4_X, shrQ4_Y, shrPR_X, shrPR_Y: Integer);
begin
  Tipo := bytTipo;
  Colore := bytColore;
  fQ1.X := shrQ1_X;
  fQ1.Y := shrQ1_Y;
  fQ2.X := shrQ2_X;
  fQ2.Y := shrQ2_Y;
  fQ3.X := shrQ3_X;
  fQ3.Y := shrQ3_Y;
  fQ4.X := shrQ4_X;
  fQ4.Y := shrQ4_Y;
  fPR.X := shrPR_X;
  fPR.Y := shrPR_Y;
end;

procedure TBloccoTetris.SetQ1(const Value: TPoint);
begin
  fQ1 := Value
end;

function TBloccoTetris.GetQ1: TPoint;
begin
  result := fQ1;
end;

procedure TBloccoTetris.Move(nDirection: Integer);
begin
  CASE nDirection of
    BYT_SX, BYT_DX:
    begin
      fQ1.X := fQ1.X + nDirection;
      fQ2.X := fQ2.X + nDirection;
      fQ3.X := fQ3.X + nDirection;
      fQ4.X := fQ4.X + nDirection;
      fPR.X := fPR.X + nDirection;
    end;
    BYT_GIU:
    begin
      fQ1.Y := fQ1.Y + 1;
      fQ2.Y := fQ2.Y + 1;
      fQ3.Y := fQ3.Y + 1;
      fQ4.Y := fQ4.Y + 1;
      fPR.Y := fPR.Y + 1;
    end;
    BYT_RSX, BYT_RDX:
    begin
      IF Tipo <> BYT_BLOCCO_O THEN
        turn(nDirection);
    end;
  END;
end;

procedure TBloccoTetris.Reset;
begin
  fColore := fCloneColore;
  fTipo   := fCloneTipo;
  fQ1   := fCloneQ1;
  fQ2   := fCloneQ2;
  fQ3   := fCloneQ3;
  fQ4   := fCloneQ4;
  fPR   := fClonePR;
end;

procedure TBloccoTetris.Turn(nDirection: Integer);
Var
  X: Integer;
  Y: Integer;
  nDir: Integer;
begin
  IF nDirection = BYT_RDX THEN
    nDir := BYT_SX;
  IF nDirection = BYT_RSX THEN
    nDir := BYT_DX;

  X := nDir * (Q1.Y - PR.Y) + PR.X;
  Y := (0 - nDir) * (Q1.X - PR.X) + PR.Y;
  fQ1.X := X;
  fQ1.Y := Y;

  X := nDir * (Q2.Y - PR.Y) + PR.X;
  Y := (0 - nDir) * (Q2.X - PR.X) + PR.Y;
  fQ2.X := X;
  fQ2.Y := Y;

  X := nDir * (Q3.Y - PR.Y) + PR.X;
  Y := (0 - nDir) * (Q3.X - PR.X) + PR.Y;
  fQ3.X := X;
  fQ3.Y := Y;

  X := nDir * (Q4.Y - PR.Y) + PR.X;
  Y := (0 - nDir) * (Q4.X - PR.X) + PR.Y;
  fQ4.X := X;
  fQ4.Y := Y;
end;

{ TSuono }

constructor TSuono.Create;
begin
  fSound := TStringList.Create;
end;

destructor TSuono.Destroy;
begin
  FreeAndNil(fSound);
end;

procedure TSuono.Load;
Var
  i: Integer;
begin
  sndPlaySound(nil, 0);
  FOR i := 41 TO 44 do
    fSound.Add('effetto' + i.ToString + '.wav');
  fSound.Add('effetto14.wav');
  fSound.Add('effetto20.wav');
end;

procedure TSuono.PlayFile(sFile: String);
begin
  StopPlay;
end;

procedure TSuono.Play(nSound: Integer);
begin
end;

procedure TSuono.StopPlay;
begin
  sndPlaySound(nil, 0);
end;

end.

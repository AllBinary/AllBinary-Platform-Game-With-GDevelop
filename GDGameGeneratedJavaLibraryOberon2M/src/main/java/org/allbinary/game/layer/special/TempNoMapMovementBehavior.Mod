(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass TempNoMapMovementBehavior extends TempMovementBehavior*)
TYPE
  TempNoMapMovementBehavior* = POINTER TO TempNoMapMovementBehaviorDesc;
  TempNoMapMovementBehaviorDesc* = RECORD (TempMovementBehaviorDesc)
  END;
VAR
  TempNoMapMovementBehavior9090sinit: BOOLEAN;
  TempNoMapMovementBehavior9090sv90instance*: Object;
PROCEDURE TempNoMapMovementBehavior9090sget90instance*(): Object; BEGIN TempNoMapMovementBehavior9090clinit(); RETURN TempNoMapMovementBehavior9090sv90instance END TempNoMapMovementBehavior9090sget90instance;
PROCEDURE TempNoMapMovementBehavior9090sset90instance*(v: Object): Object; BEGIN TempNoMapMovementBehavior9090clinit(); TempNoMapMovementBehavior9090sv90instance := v; RETURN v END TempNoMapMovementBehavior9090sset90instance;
PROCEDURE TempNoMapMovementBehavior9090clinit*();
BEGIN
    IF TempNoMapMovementBehavior9090sinit THEN RETURN END;
    TempNoMapMovementBehavior9090sinit := TRUE;
    TempMovementBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    TempNoMapMovementBehavior9090sv90instance := TempNoMapMovementBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END TempNoMapMovementBehavior9090clinit;
PROCEDURE TempNoMapMovementBehavior9090initFields*(this: TempNoMapMovementBehavior);
BEGIN
END TempNoMapMovementBehavior9090initFields;
PROCEDURE TempNoMapMovementBehavior9090init9009090p*(this: TempNoMapMovementBehavior);
BEGIN
    TempMovementBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TempNoMapMovementBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TempNoMapMovementBehavior9090init9009090p;
PROCEDURE TempNoMapMovementBehavior9090new9009090p*(): Object;
  VAR this: TempNoMapMovementBehavior;
BEGIN
    TempNoMapMovementBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TempNoMapMovementBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TempNoMapMovementBehavior9090new9009090p;
PROCEDURE TempNoMapMovementBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    TempNoMapMovementBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN TempNoMapMovementBehavior9090sget90instance();
    RETURN NIL;
END TempNoMapMovementBehavior9090s90getInstance9009090p;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass TempMapMovementBehavior extends TempMovementBehavior*)
TYPE
  TempMapMovementBehavior* = POINTER TO TempMapMovementBehaviorDesc;
  TempMapMovementBehaviorDesc* = RECORD (TempMovementBehaviorDesc)
  END;
VAR
  TempMapMovementBehavior9090sinit: BOOLEAN;
  TempMapMovementBehavior9090sv90instance*: Object;
PROCEDURE TempMapMovementBehavior9090sget90instance*(): Object; BEGIN TempMapMovementBehavior9090clinit(); RETURN TempMapMovementBehavior9090sv90instance END TempMapMovementBehavior9090sget90instance;
PROCEDURE TempMapMovementBehavior9090sset90instance*(v: Object): Object; BEGIN TempMapMovementBehavior9090clinit(); TempMapMovementBehavior9090sv90instance := v; RETURN v END TempMapMovementBehavior9090sset90instance;
PROCEDURE TempMapMovementBehavior9090clinit*();
BEGIN
    IF TempMapMovementBehavior9090sinit THEN RETURN END;
    TempMapMovementBehavior9090sinit := TRUE;
    TempMovementBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    TempMapMovementBehavior9090sv90instance := TempMapMovementBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END TempMapMovementBehavior9090clinit;
PROCEDURE TempMapMovementBehavior9090initFields*(this: TempMapMovementBehavior);
BEGIN
END TempMapMovementBehavior9090initFields;
PROCEDURE TempMapMovementBehavior9090init9009090p*(this: TempMapMovementBehavior);
BEGIN
    TempMovementBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TempMapMovementBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TempMapMovementBehavior9090init9009090p;
PROCEDURE TempMapMovementBehavior9090new9009090p*(): Object;
  VAR this: TempMapMovementBehavior;
BEGIN
    TempMapMovementBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TempMapMovementBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TempMapMovementBehavior9090new9009090p;
PROCEDURE TempMapMovementBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    TempMapMovementBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN TempMapMovementBehavior9090sget90instance();
    RETURN NIL;
END TempMapMovementBehavior9090s90getInstance9009090p;


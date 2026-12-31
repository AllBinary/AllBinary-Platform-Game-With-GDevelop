(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass TempMovementBehavior extends Object*)
TYPE
  TempMovementBehavior* = POINTER TO TempMovementBehaviorDesc;
  TempMovementBehaviorDesc* = RECORD (ObjectDesc)
  END;
VAR
  TempMovementBehavior9090sinit: BOOLEAN;
  TempMovementBehavior9090sv90NULL90TEMP90MOVEMENT90BEHAVIOR*: Object;
PROCEDURE TempMovementBehavior9090sget90NULL90TEMP90MOVEMENT90BEHAVIOR*(): Object; BEGIN TempMovementBehavior9090clinit(); RETURN TempMovementBehavior9090sv90NULL90TEMP90MOVEMENT90BEHAVIOR END TempMovementBehavior9090sget90NULL90TEMP90MOVEMENT90BEHAVIOR;
PROCEDURE TempMovementBehavior9090sset90NULL90TEMP90MOVEMENT90BEHAVIOR*(v: Object): Object; BEGIN TempMovementBehavior9090clinit(); TempMovementBehavior9090sv90NULL90TEMP90MOVEMENT90BEHAVIOR := v; RETURN v END TempMovementBehavior9090sset90NULL90TEMP90MOVEMENT90BEHAVIOR;
PROCEDURE TempMovementBehavior9090clinit*();
BEGIN
    IF TempMovementBehavior9090sinit THEN RETURN END;
    TempMovementBehavior9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    TempMovementBehavior9090sv90NULL90TEMP90MOVEMENT90BEHAVIOR := TempMovementBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END TempMovementBehavior9090clinit;
PROCEDURE TempMovementBehavior9090initFields*(this: TempMovementBehavior);
BEGIN
END TempMovementBehavior9090initFields;
PROCEDURE TempMovementBehavior9090init9009090p*(this: TempMovementBehavior);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TempMovementBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TempMovementBehavior9090init9009090p;
PROCEDURE TempMovementBehavior9090new9009090p*(): Object;
  VAR this: TempMovementBehavior;
BEGIN
    TempMovementBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TempMovementBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TempMovementBehavior9090new9009090p;


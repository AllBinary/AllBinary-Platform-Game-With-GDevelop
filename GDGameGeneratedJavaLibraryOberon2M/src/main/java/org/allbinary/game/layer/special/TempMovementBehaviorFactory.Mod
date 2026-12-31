(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass TempMovementBehaviorFactory extends Object*)
TYPE
  TempMovementBehaviorFactory* = POINTER TO TempMovementBehaviorFactoryDesc;
  TempMovementBehaviorFactoryDesc* = RECORD (ObjectDesc)
    f90movementBehavior*: Object;
  END;
VAR
  TempMovementBehaviorFactory9090sinit: BOOLEAN;
  TempMovementBehaviorFactory9090sv90instance*: Object;
PROCEDURE TempMovementBehaviorFactory9090sget90instance*(): Object; BEGIN TempMovementBehaviorFactory9090clinit(); RETURN TempMovementBehaviorFactory9090sv90instance END TempMovementBehaviorFactory9090sget90instance;
PROCEDURE TempMovementBehaviorFactory9090sset90instance*(v: Object): Object; BEGIN TempMovementBehaviorFactory9090clinit(); TempMovementBehaviorFactory9090sv90instance := v; RETURN v END TempMovementBehaviorFactory9090sset90instance;
PROCEDURE TempMovementBehaviorFactory9090clinit*();
BEGIN
    IF TempMovementBehaviorFactory9090sinit THEN RETURN END;
    TempMovementBehaviorFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    TempMovementBehaviorFactory9090sv90instance := TempMovementBehaviorFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END TempMovementBehaviorFactory9090clinit;
PROCEDURE TempMovementBehaviorFactory9090initFields*(this: TempMovementBehaviorFactory);
BEGIN
    this.f90movementBehavior := TempMovementBehavior9090sget90NULL90TEMP90MOVEMENT90BEHAVIOR();
    IF jr90exc # NIL THEN RETURN END;
END TempMovementBehaviorFactory9090initFields;
PROCEDURE TempMovementBehaviorFactory9090init9009090p*(this: TempMovementBehaviorFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TempMovementBehaviorFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TempMovementBehaviorFactory9090init9009090p;
PROCEDURE TempMovementBehaviorFactory9090new9009090p*(): Object;
  VAR this: TempMovementBehaviorFactory;
BEGIN
    TempMovementBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TempMovementBehaviorFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TempMovementBehaviorFactory9090new9009090p;
PROCEDURE TempMovementBehaviorFactory9090s90getInstance9009090p*(): Object;
BEGIN
    TempMovementBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN TempMovementBehaviorFactory9090sget90instance();
    RETURN NIL;
END TempMovementBehaviorFactory9090s90getInstance9009090p;


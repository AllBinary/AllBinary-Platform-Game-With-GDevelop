(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.behavior*)

(*jclass GDBehaviorUtil extends Object*)
TYPE
  GDBehaviorUtil* = POINTER TO GDBehaviorUtilDesc;
  GDBehaviorUtilDesc* = RECORD (ObjectDesc)
    f90PATHFINDING90BEHAVIOR90INDEX*: INTEGER;
    f90DRAGGABLE90BEHAVIOR90INDEX*: INTEGER;
    f90PHYSICS290BEHAVIOR90INDEX*: INTEGER;
    f90TOPDOWNMOVEMENT90BEHAVIOR90INDEX*: INTEGER;
    f90SPRITEPROJECTION90BEHAVIOR90INDEX*: INTEGER;
    f90MAX*: INTEGER;
  END;
VAR
  GDBehaviorUtil9090sinit: BOOLEAN;
  GDBehaviorUtil9090sv90instance*: Object;
PROCEDURE GDBehaviorUtil9090sget90instance*(): Object; BEGIN GDBehaviorUtil9090clinit(); RETURN GDBehaviorUtil9090sv90instance END GDBehaviorUtil9090sget90instance;
PROCEDURE GDBehaviorUtil9090sset90instance*(v: Object): Object; BEGIN GDBehaviorUtil9090clinit(); GDBehaviorUtil9090sv90instance := v; RETURN v END GDBehaviorUtil9090sset90instance;
PROCEDURE GDBehaviorUtil9090clinit*();
BEGIN
    IF GDBehaviorUtil9090sinit THEN RETURN END;
    GDBehaviorUtil9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDBehaviorUtil9090sv90instance := GDBehaviorUtil9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDBehaviorUtil9090clinit;
PROCEDURE GDBehaviorUtil9090initFields*(this: GDBehaviorUtil);
BEGIN
    this.f90PATHFINDING90BEHAVIOR90INDEX := 0;
    this.f90DRAGGABLE90BEHAVIOR90INDEX := 1;
    this.f90PHYSICS290BEHAVIOR90INDEX := 2;
    this.f90TOPDOWNMOVEMENT90BEHAVIOR90INDEX := (this.f90PHYSICS290BEHAVIOR90INDEX + 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90SPRITEPROJECTION90BEHAVIOR90INDEX := (this.f90TOPDOWNMOVEMENT90BEHAVIOR90INDEX + 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90MAX := (this.f90SPRITEPROJECTION90BEHAVIOR90INDEX + 1);
    IF jr90exc # NIL THEN RETURN END;
END GDBehaviorUtil9090initFields;
PROCEDURE GDBehaviorUtil9090init9009090p*(this: GDBehaviorUtil);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDBehaviorUtil9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDBehaviorUtil9090init9009090p;
PROCEDURE GDBehaviorUtil9090new9009090p*(): Object;
  VAR this: GDBehaviorUtil;
BEGIN
    GDBehaviorUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBehaviorUtil9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBehaviorUtil9090new9009090p;
PROCEDURE GDBehaviorUtil9090s90getInstance9009090p*(): Object;
BEGIN
    GDBehaviorUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDBehaviorUtil9090sget90instance();
    RETURN NIL;
END GDBehaviorUtil9090s90getInstance9009090p;
PROCEDURE (VAR this: GDBehaviorUtilDesc) m90getInstance9019090pI90rO*(l90index: INTEGER): Object;
BEGIN
        IF (l90index = this.f90PATHFINDING90BEHAVIOR90INDEX) THEN
            RETURN PathFindingBehavior9090s90getInstance9009090h();
        ELSIF (l90index = this.f90DRAGGABLE90BEHAVIOR90INDEX) THEN
            RETURN DraggableBehavior9090s90getInstance9009090h();
        ELSE
            jr90throw(RuntimeException9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getInstance9019090pI90rO;


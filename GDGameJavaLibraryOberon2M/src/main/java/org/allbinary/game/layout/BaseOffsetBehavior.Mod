(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass BaseOffsetBehavior extends Object*)
TYPE
  BaseOffsetBehavior* = POINTER TO BaseOffsetBehaviorDesc;
  BaseOffsetBehaviorDesc* = RECORD (ObjectDesc)
  END;
VAR
  BaseOffsetBehavior9090sinit: BOOLEAN;
  BaseOffsetBehavior9090sv90instance*: Object;
PROCEDURE BaseOffsetBehavior9090sget90instance*(): Object; BEGIN BaseOffsetBehavior9090clinit(); RETURN BaseOffsetBehavior9090sv90instance END BaseOffsetBehavior9090sget90instance;
PROCEDURE BaseOffsetBehavior9090sset90instance*(v: Object): Object; BEGIN BaseOffsetBehavior9090clinit(); BaseOffsetBehavior9090sv90instance := v; RETURN v END BaseOffsetBehavior9090sset90instance;
PROCEDURE BaseOffsetBehavior9090clinit*();
BEGIN
    IF BaseOffsetBehavior9090sinit THEN RETURN END;
    BaseOffsetBehavior9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    BaseOffsetBehavior9090sv90instance := BaseOffsetBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END BaseOffsetBehavior9090clinit;
PROCEDURE BaseOffsetBehavior9090initFields*(this: BaseOffsetBehavior);
BEGIN
END BaseOffsetBehavior9090initFields;
PROCEDURE BaseOffsetBehavior9090init9009090p*(this: BaseOffsetBehavior);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    BaseOffsetBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END BaseOffsetBehavior9090init9009090p;
PROCEDURE BaseOffsetBehavior9090new9009090p*(): Object;
  VAR this: BaseOffsetBehavior;
BEGIN
    BaseOffsetBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    BaseOffsetBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END BaseOffsetBehavior9090new9009090p;
PROCEDURE BaseOffsetBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    BaseOffsetBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN BaseOffsetBehavior9090sget90instance();
    RETURN NIL;
END BaseOffsetBehavior9090s90getInstance9009090p;
PROCEDURE (VAR this: BaseOffsetBehaviorDesc) m90PointX9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90PointX9019090pI90rI;
PROCEDURE (VAR this: BaseOffsetBehaviorDesc) m90PointY9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90PointY9019090pI90rI;


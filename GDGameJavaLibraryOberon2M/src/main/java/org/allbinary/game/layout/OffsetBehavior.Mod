(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass OffsetBehavior extends BaseOffsetBehavior*)
TYPE
  OffsetBehavior* = POINTER TO OffsetBehaviorDesc;
  OffsetBehaviorDesc* = RECORD (BaseOffsetBehaviorDesc)
  END;
VAR
  OffsetBehavior9090sinit: BOOLEAN;
  OffsetBehavior9090sv90instance*: Object;
PROCEDURE OffsetBehavior9090sget90instance*(): Object; BEGIN OffsetBehavior9090clinit(); RETURN OffsetBehavior9090sv90instance END OffsetBehavior9090sget90instance;
PROCEDURE OffsetBehavior9090sset90instance*(v: Object): Object; BEGIN OffsetBehavior9090clinit(); OffsetBehavior9090sv90instance := v; RETURN v END OffsetBehavior9090sset90instance;
PROCEDURE OffsetBehavior9090clinit*();
BEGIN
    IF OffsetBehavior9090sinit THEN RETURN END;
    OffsetBehavior9090sinit := TRUE;
    BaseOffsetBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    OffsetBehavior9090sv90instance := OffsetBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END OffsetBehavior9090clinit;
PROCEDURE OffsetBehavior9090initFields*(this: OffsetBehavior);
BEGIN
END OffsetBehavior9090initFields;
PROCEDURE OffsetBehavior9090init9009090p*(this: OffsetBehavior);
BEGIN
    BaseOffsetBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    OffsetBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END OffsetBehavior9090init9009090p;
PROCEDURE OffsetBehavior9090new9009090p*(): Object;
  VAR this: OffsetBehavior;
BEGIN
    OffsetBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    OffsetBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END OffsetBehavior9090new9009090p;
PROCEDURE OffsetBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    OffsetBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN OffsetBehavior9090sget90instance();
    RETURN NIL;
END OffsetBehavior9090s90getInstance9009090p;
PROCEDURE (VAR this: OffsetBehaviorDesc) m90PointX9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90PointX9019090pI90rI;
PROCEDURE (VAR this: OffsetBehaviorDesc) m90PointY9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90PointY9019090pI90rI;


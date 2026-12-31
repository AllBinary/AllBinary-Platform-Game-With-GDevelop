(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDRotationBehaviorFactory extends GDAnimationBehaviorBaseFactory*)
TYPE
  GDRotationBehaviorFactory* = POINTER TO GDRotationBehaviorFactoryDesc;
  GDRotationBehaviorFactoryDesc* = RECORD (GDAnimationBehaviorBaseFactoryDesc)
  END;
VAR
  GDRotationBehaviorFactory9090sinit: BOOLEAN;
  GDRotationBehaviorFactory9090sv90instance*: Object;
PROCEDURE GDRotationBehaviorFactory9090sget90instance*(): Object; BEGIN GDRotationBehaviorFactory9090clinit(); RETURN GDRotationBehaviorFactory9090sv90instance END GDRotationBehaviorFactory9090sget90instance;
PROCEDURE GDRotationBehaviorFactory9090sset90instance*(v: Object): Object; BEGIN GDRotationBehaviorFactory9090clinit(); GDRotationBehaviorFactory9090sv90instance := v; RETURN v END GDRotationBehaviorFactory9090sset90instance;
PROCEDURE GDRotationBehaviorFactory9090clinit*();
BEGIN
    IF GDRotationBehaviorFactory9090sinit THEN RETURN END;
    GDRotationBehaviorFactory9090sinit := TRUE;
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRotationBehaviorFactory9090sv90instance := GDRotationBehaviorFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRotationBehaviorFactory9090clinit;
PROCEDURE GDRotationBehaviorFactory9090initFields*(this: GDRotationBehaviorFactory);
BEGIN
END GDRotationBehaviorFactory9090initFields;
PROCEDURE GDRotationBehaviorFactory9090init9009090p*(this: GDRotationBehaviorFactory);
BEGIN
    GDAnimationBehaviorBaseFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRotationBehaviorFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRotationBehaviorFactory9090init9009090p;
PROCEDURE GDRotationBehaviorFactory9090new9009090p*(): Object;
  VAR this: GDRotationBehaviorFactory;
BEGIN
    GDRotationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRotationBehaviorFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRotationBehaviorFactory9090new9009090p;
PROCEDURE GDRotationBehaviorFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDRotationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDRotationBehaviorFactory9090sget90instance();
    RETURN NIL;
END GDRotationBehaviorFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDRotationBehaviorFactoryDesc) m90create9009090p90rO*(): Object;
BEGIN
        RETURN GDRotationBehavior9090new9009090h();
    RETURN NIL;
END m90create9009090p90rO;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDSingleAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory*)
TYPE
  GDSingleAnimationBehaviorFactory* = POINTER TO GDSingleAnimationBehaviorFactoryDesc;
  GDSingleAnimationBehaviorFactoryDesc* = RECORD (GDAnimationBehaviorBaseFactoryDesc)
  END;
VAR
  GDSingleAnimationBehaviorFactory9090sinit: BOOLEAN;
  GDSingleAnimationBehaviorFactory9090sv90instance*: Object;
PROCEDURE GDSingleAnimationBehaviorFactory9090sget90instance*(): Object; BEGIN GDSingleAnimationBehaviorFactory9090clinit(); RETURN GDSingleAnimationBehaviorFactory9090sv90instance END GDSingleAnimationBehaviorFactory9090sget90instance;
PROCEDURE GDSingleAnimationBehaviorFactory9090sset90instance*(v: Object): Object; BEGIN GDSingleAnimationBehaviorFactory9090clinit(); GDSingleAnimationBehaviorFactory9090sv90instance := v; RETURN v END GDSingleAnimationBehaviorFactory9090sset90instance;
PROCEDURE GDSingleAnimationBehaviorFactory9090clinit*();
BEGIN
    IF GDSingleAnimationBehaviorFactory9090sinit THEN RETURN END;
    GDSingleAnimationBehaviorFactory9090sinit := TRUE;
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSingleAnimationBehaviorFactory9090sv90instance := GDSingleAnimationBehaviorFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSingleAnimationBehaviorFactory9090clinit;
PROCEDURE GDSingleAnimationBehaviorFactory9090initFields*(this: GDSingleAnimationBehaviorFactory);
BEGIN
END GDSingleAnimationBehaviorFactory9090initFields;
PROCEDURE GDSingleAnimationBehaviorFactory9090init9009090p*(this: GDSingleAnimationBehaviorFactory);
BEGIN
    GDAnimationBehaviorBaseFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSingleAnimationBehaviorFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSingleAnimationBehaviorFactory9090init9009090p;
PROCEDURE GDSingleAnimationBehaviorFactory9090new9009090p*(): Object;
  VAR this: GDSingleAnimationBehaviorFactory;
BEGIN
    GDSingleAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSingleAnimationBehaviorFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSingleAnimationBehaviorFactory9090new9009090p;
PROCEDURE GDSingleAnimationBehaviorFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDSingleAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDSingleAnimationBehaviorFactory9090sget90instance();
    RETURN NIL;
END GDSingleAnimationBehaviorFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDSingleAnimationBehaviorFactoryDesc) m90create9009090p90rO*(): Object;
BEGIN
        RETURN GDSingleAnimationBehavior9090new9009090h();
    RETURN NIL;
END m90create9009090p90rO;


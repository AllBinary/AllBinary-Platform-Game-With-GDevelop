(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDAnimationBehaviorBaseFactory extends Object*)
TYPE
  GDAnimationBehaviorBaseFactory* = POINTER TO GDAnimationBehaviorBaseFactoryDesc;
  GDAnimationBehaviorBaseFactoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDAnimationBehaviorBaseFactory9090sinit: BOOLEAN;
  GDAnimationBehaviorBaseFactory9090sv90instance*: Object;
PROCEDURE GDAnimationBehaviorBaseFactory9090sget90instance*(): Object; BEGIN GDAnimationBehaviorBaseFactory9090clinit(); RETURN GDAnimationBehaviorBaseFactory9090sv90instance END GDAnimationBehaviorBaseFactory9090sget90instance;
PROCEDURE GDAnimationBehaviorBaseFactory9090sset90instance*(v: Object): Object; BEGIN GDAnimationBehaviorBaseFactory9090clinit(); GDAnimationBehaviorBaseFactory9090sv90instance := v; RETURN v END GDAnimationBehaviorBaseFactory9090sset90instance;
PROCEDURE GDAnimationBehaviorBaseFactory9090clinit*();
BEGIN
    IF GDAnimationBehaviorBaseFactory9090sinit THEN RETURN END;
    GDAnimationBehaviorBaseFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDAnimationBehaviorBaseFactory9090sv90instance := GDAnimationBehaviorBaseFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDAnimationBehaviorBaseFactory9090clinit;
PROCEDURE GDAnimationBehaviorBaseFactory9090initFields*(this: GDAnimationBehaviorBaseFactory);
BEGIN
END GDAnimationBehaviorBaseFactory9090initFields;
PROCEDURE GDAnimationBehaviorBaseFactory9090init9009090p*(this: GDAnimationBehaviorBaseFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDAnimationBehaviorBaseFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDAnimationBehaviorBaseFactory9090init9009090p;
PROCEDURE GDAnimationBehaviorBaseFactory9090new9009090p*(): Object;
  VAR this: GDAnimationBehaviorBaseFactory;
BEGIN
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAnimationBehaviorBaseFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAnimationBehaviorBaseFactory9090new9009090p;
PROCEDURE GDAnimationBehaviorBaseFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDAnimationBehaviorBaseFactory9090sget90instance();
    RETURN NIL;
END GDAnimationBehaviorBaseFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDAnimationBehaviorBaseFactoryDesc) m90create9009090p90rO*(): Object;
BEGIN
        RETURN GDAnimationBehaviorBase9090s90getInstance9009090h();
    RETURN NIL;
END m90create9009090p90rO;


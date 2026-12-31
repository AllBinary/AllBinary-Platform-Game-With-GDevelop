(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDTextInputAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory*)
TYPE
  GDTextInputAnimationBehaviorFactory* = POINTER TO GDTextInputAnimationBehaviorFactoryDesc;
  GDTextInputAnimationBehaviorFactoryDesc* = RECORD (GDAnimationBehaviorBaseFactoryDesc)
  END;
VAR
  GDTextInputAnimationBehaviorFactory9090sinit: BOOLEAN;
  GDTextInputAnimationBehaviorFactory9090sv90instance*: Object;
PROCEDURE GDTextInputAnimationBehaviorFactory9090sget90instance*(): Object; BEGIN GDTextInputAnimationBehaviorFactory9090clinit(); RETURN GDTextInputAnimationBehaviorFactory9090sv90instance END GDTextInputAnimationBehaviorFactory9090sget90instance;
PROCEDURE GDTextInputAnimationBehaviorFactory9090sset90instance*(v: Object): Object; BEGIN GDTextInputAnimationBehaviorFactory9090clinit(); GDTextInputAnimationBehaviorFactory9090sv90instance := v; RETURN v END GDTextInputAnimationBehaviorFactory9090sset90instance;
PROCEDURE GDTextInputAnimationBehaviorFactory9090clinit*();
BEGIN
    IF GDTextInputAnimationBehaviorFactory9090sinit THEN RETURN END;
    GDTextInputAnimationBehaviorFactory9090sinit := TRUE;
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDTextInputAnimationBehaviorFactory9090sv90instance := GDTextInputAnimationBehaviorFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDTextInputAnimationBehaviorFactory9090clinit;
PROCEDURE GDTextInputAnimationBehaviorFactory9090initFields*(this: GDTextInputAnimationBehaviorFactory);
BEGIN
END GDTextInputAnimationBehaviorFactory9090initFields;
PROCEDURE GDTextInputAnimationBehaviorFactory9090init9009090p*(this: GDTextInputAnimationBehaviorFactory);
BEGIN
    GDAnimationBehaviorBaseFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTextInputAnimationBehaviorFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDTextInputAnimationBehaviorFactory9090init9009090p;
PROCEDURE GDTextInputAnimationBehaviorFactory9090new9009090p*(): Object;
  VAR this: GDTextInputAnimationBehaviorFactory;
BEGIN
    GDTextInputAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTextInputAnimationBehaviorFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTextInputAnimationBehaviorFactory9090new9009090p;
PROCEDURE GDTextInputAnimationBehaviorFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDTextInputAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDTextInputAnimationBehaviorFactory9090sget90instance();
    RETURN NIL;
END GDTextInputAnimationBehaviorFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDTextInputAnimationBehaviorFactoryDesc) m90create9009090p90rO*(): Object;
BEGIN
        RETURN GDTextInputAnimationBehavior9090new9009090h();
    RETURN NIL;
END m90create9009090p90rO;


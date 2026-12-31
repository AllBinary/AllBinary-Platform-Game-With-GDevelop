(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDSliderAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory*)
TYPE
  GDSliderAnimationBehaviorFactory* = POINTER TO GDSliderAnimationBehaviorFactoryDesc;
  GDSliderAnimationBehaviorFactoryDesc* = RECORD (GDAnimationBehaviorBaseFactoryDesc)
  END;
VAR
  GDSliderAnimationBehaviorFactory9090sinit: BOOLEAN;
  GDSliderAnimationBehaviorFactory9090sv90instance*: Object;
PROCEDURE GDSliderAnimationBehaviorFactory9090sget90instance*(): Object; BEGIN GDSliderAnimationBehaviorFactory9090clinit(); RETURN GDSliderAnimationBehaviorFactory9090sv90instance END GDSliderAnimationBehaviorFactory9090sget90instance;
PROCEDURE GDSliderAnimationBehaviorFactory9090sset90instance*(v: Object): Object; BEGIN GDSliderAnimationBehaviorFactory9090clinit(); GDSliderAnimationBehaviorFactory9090sv90instance := v; RETURN v END GDSliderAnimationBehaviorFactory9090sset90instance;
PROCEDURE GDSliderAnimationBehaviorFactory9090clinit*();
BEGIN
    IF GDSliderAnimationBehaviorFactory9090sinit THEN RETURN END;
    GDSliderAnimationBehaviorFactory9090sinit := TRUE;
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSliderAnimationBehaviorFactory9090sv90instance := GDSliderAnimationBehaviorFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSliderAnimationBehaviorFactory9090clinit;
PROCEDURE GDSliderAnimationBehaviorFactory9090initFields*(this: GDSliderAnimationBehaviorFactory);
BEGIN
END GDSliderAnimationBehaviorFactory9090initFields;
PROCEDURE GDSliderAnimationBehaviorFactory9090init9009090p*(this: GDSliderAnimationBehaviorFactory);
BEGIN
    GDAnimationBehaviorBaseFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSliderAnimationBehaviorFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSliderAnimationBehaviorFactory9090init9009090p;
PROCEDURE GDSliderAnimationBehaviorFactory9090new9009090p*(): Object;
  VAR this: GDSliderAnimationBehaviorFactory;
BEGIN
    GDSliderAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSliderAnimationBehaviorFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSliderAnimationBehaviorFactory9090new9009090p;
PROCEDURE GDSliderAnimationBehaviorFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDSliderAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDSliderAnimationBehaviorFactory9090sget90instance();
    RETURN NIL;
END GDSliderAnimationBehaviorFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDSliderAnimationBehaviorFactoryDesc) m90create9009090p90rO*(): Object;
BEGIN
        RETURN GDSliderAnimationBehavior9090new9009090h();
    RETURN NIL;
END m90create9009090p90rO;


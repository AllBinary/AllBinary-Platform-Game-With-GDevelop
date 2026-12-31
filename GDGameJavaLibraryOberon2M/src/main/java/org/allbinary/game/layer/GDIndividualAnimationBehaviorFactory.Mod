(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDIndividualAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory*)
TYPE
  GDIndividualAnimationBehaviorFactory* = POINTER TO GDIndividualAnimationBehaviorFactoryDesc;
  GDIndividualAnimationBehaviorFactoryDesc* = RECORD (GDAnimationBehaviorBaseFactoryDesc)
  END;
VAR
  GDIndividualAnimationBehaviorFactory9090sinit: BOOLEAN;
  GDIndividualAnimationBehaviorFactory9090sv90instance*: Object;
PROCEDURE GDIndividualAnimationBehaviorFactory9090sget90instance*(): Object; BEGIN GDIndividualAnimationBehaviorFactory9090clinit(); RETURN GDIndividualAnimationBehaviorFactory9090sv90instance END GDIndividualAnimationBehaviorFactory9090sget90instance;
PROCEDURE GDIndividualAnimationBehaviorFactory9090sset90instance*(v: Object): Object; BEGIN GDIndividualAnimationBehaviorFactory9090clinit(); GDIndividualAnimationBehaviorFactory9090sv90instance := v; RETURN v END GDIndividualAnimationBehaviorFactory9090sset90instance;
PROCEDURE GDIndividualAnimationBehaviorFactory9090clinit*();
BEGIN
    IF GDIndividualAnimationBehaviorFactory9090sinit THEN RETURN END;
    GDIndividualAnimationBehaviorFactory9090sinit := TRUE;
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDIndividualAnimationBehaviorFactory9090sv90instance := GDIndividualAnimationBehaviorFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDIndividualAnimationBehaviorFactory9090clinit;
PROCEDURE GDIndividualAnimationBehaviorFactory9090initFields*(this: GDIndividualAnimationBehaviorFactory);
BEGIN
END GDIndividualAnimationBehaviorFactory9090initFields;
PROCEDURE GDIndividualAnimationBehaviorFactory9090init9009090p*(this: GDIndividualAnimationBehaviorFactory);
BEGIN
    GDAnimationBehaviorBaseFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDIndividualAnimationBehaviorFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDIndividualAnimationBehaviorFactory9090init9009090p;
PROCEDURE GDIndividualAnimationBehaviorFactory9090new9009090p*(): Object;
  VAR this: GDIndividualAnimationBehaviorFactory;
BEGIN
    GDIndividualAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDIndividualAnimationBehaviorFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDIndividualAnimationBehaviorFactory9090new9009090p;
PROCEDURE GDIndividualAnimationBehaviorFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDIndividualAnimationBehaviorFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDIndividualAnimationBehaviorFactory9090sget90instance();
    RETURN NIL;
END GDIndividualAnimationBehaviorFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDIndividualAnimationBehaviorFactoryDesc) m90create9009090p90rO*(): Object;
BEGIN
        RETURN GDIndividualAnimationBehavior9090new9009090h();
    RETURN NIL;
END m90create9009090p90rO;


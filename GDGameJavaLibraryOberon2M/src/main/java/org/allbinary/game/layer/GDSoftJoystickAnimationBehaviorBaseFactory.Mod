(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDSoftJoystickAnimationBehaviorBaseFactory extends GDAnimationBehaviorBaseFactory*)
TYPE
  GDSoftJoystickAnimationBehaviorBaseFactory* = POINTER TO GDSoftJoystickAnimationBehaviorBaseFactoryDesc;
  GDSoftJoystickAnimationBehaviorBaseFactoryDesc* = RECORD (GDAnimationBehaviorBaseFactoryDesc)
  END;
VAR
  GDSoftJoystickAnimationBehaviorBaseFactory9090sinit: BOOLEAN;
  GDSoftJoystickAnimationBehaviorBaseFactory9090sv90instance*: Object;
PROCEDURE GDSoftJoystickAnimationBehaviorBaseFactory9090sget90instance*(): Object; BEGIN GDSoftJoystickAnimationBehaviorBaseFactory9090clinit(); RETURN GDSoftJoystickAnimationBehaviorBaseFactory9090sv90instance END GDSoftJoystickAnimationBehaviorBaseFactory9090sget90instance;
PROCEDURE GDSoftJoystickAnimationBehaviorBaseFactory9090sset90instance*(v: Object): Object; BEGIN GDSoftJoystickAnimationBehaviorBaseFactory9090clinit(); GDSoftJoystickAnimationBehaviorBaseFactory9090sv90instance := v; RETURN v END GDSoftJoystickAnimationBehaviorBaseFactory9090sset90instance;
PROCEDURE GDSoftJoystickAnimationBehaviorBaseFactory9090clinit*();
BEGIN
    IF GDSoftJoystickAnimationBehaviorBaseFactory9090sinit THEN RETURN END;
    GDSoftJoystickAnimationBehaviorBaseFactory9090sinit := TRUE;
    GDAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSoftJoystickAnimationBehaviorBaseFactory9090sv90instance := GDSoftJoystickAnimationBehaviorBaseFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSoftJoystickAnimationBehaviorBaseFactory9090clinit;
PROCEDURE GDSoftJoystickAnimationBehaviorBaseFactory9090initFields*(this: GDSoftJoystickAnimationBehaviorBaseFactory);
BEGIN
END GDSoftJoystickAnimationBehaviorBaseFactory9090initFields;
PROCEDURE GDSoftJoystickAnimationBehaviorBaseFactory9090init9009090p*(this: GDSoftJoystickAnimationBehaviorBaseFactory);
BEGIN
    GDAnimationBehaviorBaseFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSoftJoystickAnimationBehaviorBaseFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSoftJoystickAnimationBehaviorBaseFactory9090init9009090p;
PROCEDURE GDSoftJoystickAnimationBehaviorBaseFactory9090new9009090p*(): Object;
  VAR this: GDSoftJoystickAnimationBehaviorBaseFactory;
BEGIN
    GDSoftJoystickAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSoftJoystickAnimationBehaviorBaseFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSoftJoystickAnimationBehaviorBaseFactory9090new9009090p;
PROCEDURE GDSoftJoystickAnimationBehaviorBaseFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDSoftJoystickAnimationBehaviorBaseFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDSoftJoystickAnimationBehaviorBaseFactory9090sget90instance();
    RETURN NIL;
END GDSoftJoystickAnimationBehaviorBaseFactory9090s90getInstance9009090p;
PROCEDURE (VAR this: GDSoftJoystickAnimationBehaviorBaseFactoryDesc) m90create9009090p90rO*(): Object;
BEGIN
        RETURN GDSoftJoystickAnimationBehavior9090new9009090h();
    RETURN NIL;
END m90create9009090p90rO;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDTwodBehavior2 extends GDTwodBehavior*)
TYPE
  GDTwodBehavior2* = POINTER TO GDTwodBehavior2Desc;
  GDTwodBehavior2Desc* = RECORD (GDTwodBehaviorDesc)
    f90rotationRemainder*: REAL;
  END;
VAR
  GDTwodBehavior29090sinit: BOOLEAN;
PROCEDURE GDTwodBehavior29090clinit*();
BEGIN
    IF GDTwodBehavior29090sinit THEN RETURN END;
    GDTwodBehavior29090sinit := TRUE;
    GDTwodBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTwodBehavior29090clinit;
PROCEDURE GDTwodBehavior29090initFields*(this: GDTwodBehavior2);
BEGIN
END GDTwodBehavior29090initFields;
PROCEDURE GDTwodBehavior29090init9019090pO*(this: GDTwodBehavior2; l90animationBehavior: Object);
BEGIN
        GDTwodBehavior9090init9019090hO(this, l90animationBehavior);
        IF jr90exc # NIL THEN RETURN END;
        GDTwodBehavior29090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDTwodBehavior29090init9019090pO;
PROCEDURE GDTwodBehavior29090new9019090pO*(l90animationBehavior: Object): Object;
  VAR this: GDTwodBehavior2;
BEGIN
    GDTwodBehavior29090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTwodBehavior29090init9019090pO(this, l90animationBehavior);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTwodBehavior29090new9019090pO;


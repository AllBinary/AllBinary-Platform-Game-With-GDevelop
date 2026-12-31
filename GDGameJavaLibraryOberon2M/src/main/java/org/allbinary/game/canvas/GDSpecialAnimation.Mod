(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDSpecialAnimation extends SpecialAnimation*)
TYPE
  GDSpecialAnimation* = POINTER TO GDSpecialAnimationDesc;
  GDSpecialAnimationDesc* = RECORD (SpecialAnimationDesc)
  END;
VAR
  GDSpecialAnimation9090sinit: BOOLEAN;
PROCEDURE GDSpecialAnimation9090clinit*();
BEGIN
    IF GDSpecialAnimation9090sinit THEN RETURN END;
    GDSpecialAnimation9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSpecialAnimation9090clinit;
PROCEDURE GDSpecialAnimation9090initFields*(this: GDSpecialAnimation);
BEGIN
END GDSpecialAnimation9090initFields;
PROCEDURE GDSpecialAnimation9090init9009090p*(this: GDSpecialAnimation);
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDSpecialAnimation9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDSpecialAnimation9090init9009090p;
PROCEDURE GDSpecialAnimation9090new9009090p*(): Object;
  VAR this: GDSpecialAnimation;
BEGIN
    GDSpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSpecialAnimation9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSpecialAnimation9090new9009090p;
PROCEDURE (VAR this: GDSpecialAnimationDesc) m90getGlobals9009090p90rO*(): Object;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getGlobals9009090p90rO;


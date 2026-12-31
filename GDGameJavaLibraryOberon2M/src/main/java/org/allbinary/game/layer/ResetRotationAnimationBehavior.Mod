(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass ResetRotationAnimationBehavior extends ResetAnimationBehavior*)
TYPE
  ResetRotationAnimationBehavior* = POINTER TO ResetRotationAnimationBehaviorDesc;
  ResetRotationAnimationBehaviorDesc* = RECORD (ResetAnimationBehaviorDesc)
    f90frameUtil*: Object;
  END;
VAR
  ResetRotationAnimationBehavior9090sinit: BOOLEAN;
  ResetRotationAnimationBehavior9090sv90instance*: Object;
PROCEDURE ResetRotationAnimationBehavior9090sget90instance*(): Object; BEGIN ResetRotationAnimationBehavior9090clinit(); RETURN ResetRotationAnimationBehavior9090sv90instance END ResetRotationAnimationBehavior9090sget90instance;
PROCEDURE ResetRotationAnimationBehavior9090sset90instance*(v: Object): Object; BEGIN ResetRotationAnimationBehavior9090clinit(); ResetRotationAnimationBehavior9090sv90instance := v; RETURN v END ResetRotationAnimationBehavior9090sset90instance;
PROCEDURE ResetRotationAnimationBehavior9090clinit*();
BEGIN
    IF ResetRotationAnimationBehavior9090sinit THEN RETURN END;
    ResetRotationAnimationBehavior9090sinit := TRUE;
    ResetAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    ResetRotationAnimationBehavior9090sv90instance := ResetRotationAnimationBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END ResetRotationAnimationBehavior9090clinit;
PROCEDURE ResetRotationAnimationBehavior9090initFields*(this: ResetRotationAnimationBehavior);
BEGIN
    this.f90frameUtil := FrameUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END ResetRotationAnimationBehavior9090initFields;
PROCEDURE ResetRotationAnimationBehavior9090init9009090p*(this: ResetRotationAnimationBehavior);
BEGIN
    ResetAnimationBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ResetRotationAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END ResetRotationAnimationBehavior9090init9009090p;
PROCEDURE ResetRotationAnimationBehavior9090new9009090p*(): Object;
  VAR this: ResetRotationAnimationBehavior;
BEGIN
    ResetRotationAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ResetRotationAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ResetRotationAnimationBehavior9090new9009090p;
PROCEDURE ResetRotationAnimationBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    ResetRotationAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN ResetRotationAnimationBehavior9090sget90instance();
    RETURN NIL;
END ResetRotationAnimationBehavior9090s90getInstance9009090p;
PROCEDURE (VAR this: ResetRotationAnimationBehaviorDesc) m90resetAnimation9029090pAOI90rV*(l90indexedAnimationInterfaceArray: JObjArray; l90animationIndex: INTEGER);
BEGIN
        jm90setFrame9019090hI9090cIndexedAnimation(l90indexedAnimationInterfaceArray.a[l90animationIndex], jm90getFrameForAngle9029090hII9090cFrameUtil(this.f90frameUtil, jr90i16(0), 1));
        IF jr90exc # NIL THEN RETURN END;
END m90resetAnimation9029090pAOI90rV;


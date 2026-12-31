(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass ResetAnimationBehavior extends Object*)
TYPE
  ResetAnimationBehavior* = POINTER TO ResetAnimationBehaviorDesc;
  ResetAnimationBehaviorDesc* = RECORD (ObjectDesc)
  END;
VAR
  ResetAnimationBehavior9090sinit: BOOLEAN;
  ResetAnimationBehavior9090sv90instance*: Object;
PROCEDURE ResetAnimationBehavior9090sget90instance*(): Object; BEGIN ResetAnimationBehavior9090clinit(); RETURN ResetAnimationBehavior9090sv90instance END ResetAnimationBehavior9090sget90instance;
PROCEDURE ResetAnimationBehavior9090sset90instance*(v: Object): Object; BEGIN ResetAnimationBehavior9090clinit(); ResetAnimationBehavior9090sv90instance := v; RETURN v END ResetAnimationBehavior9090sset90instance;
PROCEDURE ResetAnimationBehavior9090clinit*();
BEGIN
    IF ResetAnimationBehavior9090sinit THEN RETURN END;
    ResetAnimationBehavior9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    ResetAnimationBehavior9090sv90instance := ResetAnimationBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END ResetAnimationBehavior9090clinit;
PROCEDURE ResetAnimationBehavior9090initFields*(this: ResetAnimationBehavior);
BEGIN
END ResetAnimationBehavior9090initFields;
PROCEDURE ResetAnimationBehavior9090init9009090p*(this: ResetAnimationBehavior);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ResetAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END ResetAnimationBehavior9090init9009090p;
PROCEDURE ResetAnimationBehavior9090new9009090p*(): Object;
  VAR this: ResetAnimationBehavior;
BEGIN
    ResetAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ResetAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ResetAnimationBehavior9090new9009090p;
PROCEDURE ResetAnimationBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    ResetAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN ResetAnimationBehavior9090sget90instance();
    RETURN NIL;
END ResetAnimationBehavior9090s90getInstance9009090p;
PROCEDURE (VAR this: ResetAnimationBehaviorDesc) m90resetAnimation9029090pAOI90rV*(l90indexedAnimationInterfaceArray: JObjArray; l90animationIndex: INTEGER);
BEGIN
        jm90setFrame9019090hI9090cIndexedAnimation(l90indexedAnimationInterfaceArray.a[l90animationIndex], 0);
        IF jr90exc # NIL THEN RETURN END;
END m90resetAnimation9029090pAOI90rV;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDItemAnimationBehavior extends GDAnimationBehaviorBase*)
TYPE
  GDItemAnimationBehavior* = POINTER TO GDItemAnimationBehaviorDesc;
  GDItemAnimationBehaviorDesc* = RECORD (GDAnimationBehaviorBaseDesc)
    f90gameKeyFactory*: Object;
    f90hasFocus*: BOOLEAN;
  END;
VAR
  GDItemAnimationBehavior9090sinit: BOOLEAN;
PROCEDURE GDItemAnimationBehavior9090clinit*();
BEGIN
    IF GDItemAnimationBehavior9090sinit THEN RETURN END;
    GDItemAnimationBehavior9090sinit := TRUE;
    GDAnimationBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDItemAnimationBehavior9090clinit;
PROCEDURE GDItemAnimationBehavior9090initFields*(this: GDItemAnimationBehavior);
BEGIN
    this.f90gameKeyFactory := GameKeyFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDItemAnimationBehavior9090initFields;
PROCEDURE GDItemAnimationBehavior9090init9009090p*(this: GDItemAnimationBehavior);
BEGIN
    GDAnimationBehaviorBase9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDItemAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDItemAnimationBehavior9090init9009090p;
PROCEDURE GDItemAnimationBehavior9090new9009090p*(): Object;
  VAR this: GDItemAnimationBehavior;
BEGIN
    GDItemAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDItemAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDItemAnimationBehavior9090new9009090p;
(*jparams GDItemAnimationBehavior__m_select_2__pOI_rI GameKey,_*)
PROCEDURE (VAR this: GDItemAnimationBehaviorDesc) m90select9029090pOI90rI*(l90gameKey: Object; l90keyCode: INTEGER): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90select9029090pOI90rI;
(*jparams GDItemAnimationBehavior__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDItemAnimationBehaviorDesc) m90onMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onMotionGestureEvent9019090pO90rV;
PROCEDURE (VAR this: GDItemAnimationBehaviorDesc) m90keyPressed9019090pI90rV*(l90keyCode: INTEGER);
BEGIN
END m90keyPressed9019090pI90rV;
PROCEDURE (VAR this: GDItemAnimationBehaviorDesc) m90isFocusable9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN TRUE;
    RETURN FALSE;
END m90isFocusable9009090p90rZ;
PROCEDURE (VAR this: GDItemAnimationBehaviorDesc) m90setFocus9019090pZ90rV*(l90hasFocus: BOOLEAN);
BEGIN
        this.f90hasFocus := l90hasFocus;
END m90setFocus9019090pZ90rV;
PROCEDURE (VAR this: GDItemAnimationBehaviorDesc) m90hasFocus9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90hasFocus;
    RETURN FALSE;
END m90hasFocus9009090p90rZ;
PROCEDURE (VAR this: GDItemAnimationBehaviorDesc) m90traverse9049090pIIIZ90rI*(l90gameKeyCode: INTEGER; l90top: INTEGER; l90bottom: INTEGER; l90action: BOOLEAN): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90traverse9049090pIIIZ90rI;


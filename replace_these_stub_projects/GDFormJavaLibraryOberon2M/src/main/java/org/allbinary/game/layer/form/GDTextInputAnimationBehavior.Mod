(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDTextInputAnimationBehavior extends GDItemAnimationBehavior implements GDGameLayerItemStateListener*)
TYPE
  GDTextInputAnimationBehavior* = POINTER TO GDTextInputAnimationBehaviorDesc;
  GDTextInputAnimationBehaviorDesc* = RECORD (GDItemAnimationBehaviorDesc)
  END;
VAR
  GDTextInputAnimationBehavior9090sinit: BOOLEAN;
PROCEDURE GDTextInputAnimationBehavior9090clinit*();
BEGIN
    IF GDTextInputAnimationBehavior9090sinit THEN RETURN END;
    GDTextInputAnimationBehavior9090sinit := TRUE;
    GDItemAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTextInputAnimationBehavior9090clinit;
PROCEDURE GDTextInputAnimationBehavior9090initFields*(this: GDTextInputAnimationBehavior);
BEGIN
END GDTextInputAnimationBehavior9090initFields;
PROCEDURE GDTextInputAnimationBehavior9090init9009090p*(this: GDTextInputAnimationBehavior);
BEGIN
    GDItemAnimationBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTextInputAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDTextInputAnimationBehavior9090init9009090p;
PROCEDURE GDTextInputAnimationBehavior9090new9009090p*(): Object;
  VAR this: GDTextInputAnimationBehavior;
BEGIN
    GDTextInputAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTextInputAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTextInputAnimationBehavior9090new9009090p;
(*jparams GDTextInputAnimationBehavior__m_init_2__pOAO_rAO GDObject,_*)
PROCEDURE (VAR this: GDTextInputAnimationBehaviorDesc) m90init9029090pOAO90rAO*(l90gdObject: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray): JObjArray;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90init9029090pOAO90rAO;
PROCEDURE (VAR this: GDTextInputAnimationBehaviorDesc) m90setAnimationArray9019090pAO90rV*(l90animationArray: JObjArray);
BEGIN
END m90setAnimationArray9019090pAO90rV;
(*jparams GDTextInputAnimationBehavior__m_add_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDTextInputAnimationBehaviorDesc) m90add9019090pO90rV*(l90gameLayer: Object);
BEGIN
END m90add9019090pO90rV;
(*jparams GDTextInputAnimationBehavior__m_itemStateChanged_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDTextInputAnimationBehaviorDesc) m90itemStateChanged9019090pO90rV*(l90gameLayerAsItem: Object);
BEGIN
END m90itemStateChanged9019090pO90rV;
(*jparams GDTextInputAnimationBehavior__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDTextInputAnimationBehaviorDesc) m90onMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onMotionGestureEvent9019090pO90rV;
PROCEDURE (VAR this: GDTextInputAnimationBehaviorDesc) m90keyPressed9019090pI90rV*(l90keyCode: INTEGER);
BEGIN
END m90keyPressed9019090pI90rV;
PROCEDURE (VAR this: GDTextInputAnimationBehaviorDesc) m90setFocus9019090pZ90rV*(l90hasFocus: BOOLEAN);
BEGIN
END m90setFocus9019090pZ90rV;


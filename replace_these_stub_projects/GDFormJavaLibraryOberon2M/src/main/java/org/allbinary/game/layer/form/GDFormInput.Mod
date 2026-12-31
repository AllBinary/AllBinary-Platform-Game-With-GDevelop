(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDFormInput extends Object implements KeyInterface DownGameKeyEventListenerInterface BaseMotionGestureEventListener RawKeyEventListener DownKeyEventListenerInterface*)
TYPE
  GDFormInput* = POINTER TO GDFormInputDesc;
  GDFormInputDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDFormInput9090sinit: BOOLEAN;
PROCEDURE GDFormInput9090clinit*();
BEGIN
    IF GDFormInput9090sinit THEN RETURN END;
    GDFormInput9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDFormInput9090clinit;
PROCEDURE GDFormInput9090initFields*(this: GDFormInput);
BEGIN
END GDFormInput9090initFields;
PROCEDURE GDFormInput9090init9009090p*(this: GDFormInput);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFormInput9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDFormInput9090init9009090p;
PROCEDURE GDFormInput9090new9009090p*(): Object;
  VAR this: GDFormInput;
BEGIN
    GDFormInput9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFormInput9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFormInput9090new9009090p;
PROCEDURE (VAR this: GDFormInputDesc) m90onEventRaw9039090pIIZ90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER; l90repeated: BOOLEAN);
BEGIN
END m90onEventRaw9039090pIIZ90rV;
(*jparams GDFormInput__m_onEvent_1__pO_rV AllBinaryEventObject*)
PROCEDURE (VAR this: GDFormInputDesc) m90onEvent9019090pO90rV*(l90eventObject: Object);
BEGIN
END m90onEvent9019090pO90rV;
(*jparams GDFormInput__m_onPressGameKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormInputDesc) m90onPressGameKeyEvent9019090pO90rV*(l90gameKeyEvent: Object);
BEGIN
END m90onPressGameKeyEvent9019090pO90rV;
(*jparams GDFormInput__m_onDownGameKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormInputDesc) m90onDownGameKeyEvent9019090pO90rV*(l90gameKeyEvent: Object);
BEGIN
END m90onDownGameKeyEvent9019090pO90rV;
(*jparams GDFormInput__m_onDownKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormInputDesc) m90onDownKeyEvent9019090pO90rV*(l90keyInteger: Object);
BEGIN
END m90onDownKeyEvent9019090pO90rV;
(*jparams GDFormInput__m_onDownKey_1__pO_rV Integer*)
PROCEDURE (VAR this: GDFormInputDesc) m90onDownKey9019090pO90rV*(l90keyInteger90j1: Object);
BEGIN
END m90onDownKey9019090pO90rV;
(*jparams GDFormInput__m_onUpGameKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormInputDesc) m90onUpGameKeyEvent9019090pO90rV*(l90gameKeyEvent: Object);
BEGIN
END m90onUpGameKeyEvent9019090pO90rV;
(*jparams GDFormInput__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDFormInputDesc) m90onMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onMotionGestureEvent9019090pO90rV;
(*jparams GDFormInput__m_onScrolledMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDFormInputDesc) m90onScrolledMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onScrolledMotionGestureEvent9019090pO90rV;
PROCEDURE (VAR this: GDFormInputDesc) m90keyPressed9019090pI90rV*(l90keyCode: INTEGER);
BEGIN
END m90keyPressed9019090pI90rV;
PROCEDURE (VAR this: GDFormInputDesc) m90keyReleased9019090pI90rV*(l90keyCode: INTEGER);
BEGIN
END m90keyReleased9019090pI90rV;
PROCEDURE (VAR this: GDFormInputDesc) m90keyPressedByDevice9029090pII90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER);
BEGIN
END m90keyPressedByDevice9029090pII90rV;
PROCEDURE (VAR this: GDFormInputDesc) m90keyReleasedByDevice9029090pII90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER);
BEGIN
END m90keyReleasedByDevice9029090pII90rV;
PROCEDURE (VAR this: GDFormInputDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDForm extends Object implements RawKeyEventListener DownKeyEventListenerInterface*)
TYPE
  GDForm* = POINTER TO GDFormDesc;
  GDFormDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDForm9090sinit: BOOLEAN;
PROCEDURE GDForm9090clinit*();
BEGIN
    IF GDForm9090sinit THEN RETURN END;
    GDForm9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDForm9090clinit;
PROCEDURE GDForm9090initFields*(this: GDForm);
BEGIN
END GDForm9090initFields;
PROCEDURE GDForm9090init9009090p*(this: GDForm);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDForm9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDForm9090init9009090p;
PROCEDURE GDForm9090new9009090p*(): Object;
  VAR this: GDForm;
BEGIN
    GDForm9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDForm9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDForm9090new9009090p;
PROCEDURE (VAR this: GDFormDesc) m90onEventRaw9039090pIIZ90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER; l90repeated: BOOLEAN);
BEGIN
END m90onEventRaw9039090pIIZ90rV;
PROCEDURE (VAR this: GDFormDesc) m90submit9009090p90rV*();
BEGIN
END m90submit9009090p90rV;
PROCEDURE (VAR this: GDFormDesc) m90open9009090p90rV*();
BEGIN
END m90open9009090p90rV;
PROCEDURE (VAR this: GDFormDesc) m90close9009090p90rV*();
BEGIN
END m90close9009090p90rV;
(*jparams GDForm__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDFormDesc) m90onMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onMotionGestureEvent9019090pO90rV;
(*jparams GDForm__m_onPressGameKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormDesc) m90onPressGameKeyEvent9019090pO90rV*(l90gameKeyEvent: Object);
BEGIN
END m90onPressGameKeyEvent9019090pO90rV;
(*jparams GDForm__m_onDownGameKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormDesc) m90onDownGameKeyEvent9019090pO90rV*(l90gameKeyEvent: Object);
BEGIN
END m90onDownGameKeyEvent9019090pO90rV;
(*jparams GDForm__m_onDownKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormDesc) m90onDownKeyEvent9019090pO90rV*(l90keyInteger: Object);
BEGIN
END m90onDownKeyEvent9019090pO90rV;
(*jparams GDForm__m_onDownKey_1__pO_rV Integer*)
PROCEDURE (VAR this: GDFormDesc) m90onDownKey9019090pO90rV*(l90keyInteger90j1: Object);
BEGIN
END m90onDownKey9019090pO90rV;
(*jparams GDForm__m_onUpGameKeyEvent_1__pO_rV GameKeyEvent*)
PROCEDURE (VAR this: GDFormDesc) m90onUpGameKeyEvent9019090pO90rV*(l90gameKeyEvent: Object);
BEGIN
END m90onUpGameKeyEvent9019090pO90rV;
(*jparams GDForm__m_onEvent_1__pO_rV AllBinaryEventObject*)
PROCEDURE (VAR this: GDFormDesc) m90onEvent9019090pO90rV*(l90eventObject: Object);
BEGIN
END m90onEvent9019090pO90rV;
(*jparams GDForm__m_append_1__pO_rI GDGameLayer*)
PROCEDURE (VAR this: GDFormDesc) m90append9019090pO90rI*(l90gameLayerAsItem: Object): INTEGER;
BEGIN
        RETURN (-1);
    RETURN 0;
END m90append9019090pO90rI;
PROCEDURE (VAR this: GDFormDesc) m90delete9019090pI90rV*(l90itemNum: INTEGER);
BEGIN
END m90delete9019090pI90rV;
PROCEDURE (VAR this: GDFormDesc) m90deleteAll9009090p90rV*();
BEGIN
END m90deleteAll9009090p90rV;
PROCEDURE (VAR this: GDFormDesc) m90get9019090pI90rO*(l90itemNum: INTEGER): Object;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90get9019090pI90rO;
PROCEDURE (VAR this: GDFormDesc) m90getHeight9009090p90rI*(): INTEGER;
BEGIN
        RETURN (-1);
    RETURN 0;
END m90getHeight9009090p90rI;
PROCEDURE (VAR this: GDFormDesc) m90getWidth9009090p90rI*(): INTEGER;
BEGIN
        RETURN (-1);
    RETURN 0;
END m90getWidth9009090p90rI;
(*jparams GDForm__m_insert_2__pIO_rV _,GDGameLayer*)
PROCEDURE (VAR this: GDFormDesc) m90insert9029090pIO90rV*(l90itemNum: INTEGER; l90gameLayerAsItem: Object);
BEGIN
END m90insert9029090pIO90rV;
(*jparams GDForm__m_set_2__pIO_rV _,GDGameLayer*)
PROCEDURE (VAR this: GDFormDesc) m90set9029090pIO90rV*(l90itemNum: INTEGER; l90gameLayerAsItem: Object);
BEGIN
END m90set9029090pIO90rV;
(*jparams GDForm__m_setItemStateListener_1__pO_rV GDGameLayerItemStateListener*)
PROCEDURE (VAR this: GDFormDesc) m90setItemStateListener9019090pO90rV*(l90iListener: Object);
BEGIN
END m90setItemStateListener9019090pO90rV;
PROCEDURE (VAR this: GDFormDesc) m90size9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90size9009090p90rI;
(*jparams GDForm__m_fireItemStateListener_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDFormDesc) m90fireItemStateListener9019090pO90rV*(l90gameLayerAsItem: Object);
BEGIN
END m90fireItemStateListener9019090pO90rV;
PROCEDURE (VAR this: GDFormDesc) m90fireItemStateListener9009090p90rV*();
BEGIN
END m90fireItemStateListener9009090p90rV;
PROCEDURE (VAR this: GDFormDesc) m90hideNotify9009090p90rV*();
BEGIN
END m90hideNotify9009090p90rV;
PROCEDURE (VAR this: GDFormDesc) m90keyPressed9019090pI90rV*(l90keyCode: INTEGER);
BEGIN
END m90keyPressed9019090pI90rV;
PROCEDURE (VAR this: GDFormDesc) m90keyReleased9019090pI90rV*(l90keyCode: INTEGER);
BEGIN
END m90keyReleased9019090pI90rV;
PROCEDURE (VAR this: GDFormDesc) m90keyRepeated9019090pI90rV*(l90keyCode: INTEGER);
BEGIN
END m90keyRepeated9019090pI90rV;
PROCEDURE (VAR this: GDFormDesc) m90keyPressedByDevice9029090pII90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER);
BEGIN
END m90keyPressedByDevice9029090pII90rV;
PROCEDURE (VAR this: GDFormDesc) m90keyReleasedByDevice9029090pII90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER);
BEGIN
END m90keyReleasedByDevice9029090pII90rV;
PROCEDURE (VAR this: GDFormDesc) m90showNotify9009090p90rV*();
BEGIN
END m90showNotify9009090p90rV;
PROCEDURE (VAR this: GDFormDesc) m90traverse9039090pIII90rI*(l90keyCode: INTEGER; l90top: INTEGER; l90bottom: INTEGER): INTEGER;
BEGIN
        RETURN (-1);
    RETURN 0;
END m90traverse9039090pIII90rI;
PROCEDURE (VAR this: GDFormDesc) m90getTopVisibleIndex9019090pI90rI*(l90top: INTEGER): INTEGER;
BEGIN
        RETURN (-1);
    RETURN 0;
END m90getTopVisibleIndex9019090pI90rI;
PROCEDURE (VAR this: GDFormDesc) m90getBottomVisibleIndex9019090pI90rI*(l90bottom: INTEGER): INTEGER;
BEGIN
        RETURN (-1);
    RETURN 0;
END m90getBottomVisibleIndex9019090pI90rI;
PROCEDURE (VAR this: GDFormDesc) m90getHeightToItem9019090pI90rI*(l90itemIndex: INTEGER): INTEGER;
BEGIN
        RETURN (-1);
    RETURN 0;
END m90getHeightToItem9019090pI90rI;
PROCEDURE (VAR this: GDFormDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;


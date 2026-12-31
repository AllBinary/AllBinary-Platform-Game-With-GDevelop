(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.gesture.observer*)

(*jclass GDMotionGestureEventListener extends Object implements BaseMotionGestureEventListener*)
TYPE
  GDMotionGestureEventListener* = POINTER TO GDMotionGestureEventListenerDesc;
  GDMotionGestureEventListenerDesc* = RECORD (ObjectDesc)
    f90initialized*: BOOLEAN;
  END;
VAR
  GDMotionGestureEventListener9090sinit: BOOLEAN;
  GDMotionGestureEventListener9090sv90NULL90GD90MOTION90GESTURE90EVENT90LISTENER*: Object;
PROCEDURE GDMotionGestureEventListener9090sget90NULL90GD90MOTION90GESTURE90EVENT90LISTENER*(): Object; BEGIN GDMotionGestureEventListener9090clinit(); RETURN GDMotionGestureEventListener9090sv90NULL90GD90MOTION90GESTURE90EVENT90LISTENER END GDMotionGestureEventListener9090sget90NULL90GD90MOTION90GESTURE90EVENT90LISTENER;
PROCEDURE GDMotionGestureEventListener9090sset90NULL90GD90MOTION90GESTURE90EVENT90LISTENER*(v: Object): Object; BEGIN GDMotionGestureEventListener9090clinit(); GDMotionGestureEventListener9090sv90NULL90GD90MOTION90GESTURE90EVENT90LISTENER := v; RETURN v END GDMotionGestureEventListener9090sset90NULL90GD90MOTION90GESTURE90EVENT90LISTENER;
PROCEDURE GDMotionGestureEventListener9090clinit*();
BEGIN
    IF GDMotionGestureEventListener9090sinit THEN RETURN END;
    GDMotionGestureEventListener9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDMotionGestureEventListener9090sv90NULL90GD90MOTION90GESTURE90EVENT90LISTENER := GDMotionGestureEventListener9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDMotionGestureEventListener9090clinit;
PROCEDURE GDMotionGestureEventListener9090initFields*(this: GDMotionGestureEventListener);
BEGIN
    this.f90initialized := FALSE;
END GDMotionGestureEventListener9090initFields;
PROCEDURE GDMotionGestureEventListener9090init9009090p*(this: GDMotionGestureEventListener);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDMotionGestureEventListener9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDMotionGestureEventListener9090init9009090p;
PROCEDURE GDMotionGestureEventListener9090new9009090p*(): Object;
  VAR this: GDMotionGestureEventListener;
BEGIN
    GDMotionGestureEventListener9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDMotionGestureEventListener9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDMotionGestureEventListener9090new9009090p;
(*jparams GDMotionGestureEventListener__m_onEvent_1__pO_rV AllBinaryEventObject*)
PROCEDURE (VAR this: GDMotionGestureEventListenerDesc) m90onEvent9019090pO90rV*(l90eventObject: Object);
BEGIN
END m90onEvent9019090pO90rV;
(*jparams GDMotionGestureEventListener__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDMotionGestureEventListenerDesc) m90onMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onMotionGestureEvent9019090pO90rV;
(*jparams GDMotionGestureEventListener__m_onScrolledMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDMotionGestureEventListenerDesc) m90onScrolledMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onScrolledMotionGestureEvent9019090pO90rV;


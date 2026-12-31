(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.input.motion.gesture.observer*)

(*jclass GDGameMotionGestureListener extends Object implements MotionGestureEventListener*)
TYPE
  GDGameMotionGestureListener* = POINTER TO GDGameMotionGestureListenerDesc;
  GDGameMotionGestureListenerDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90rectangleCollisionUtil*: Object;
    f90gameLayerDraggedList*: Object;
  END;
VAR
  GDGameMotionGestureListener9090sinit: BOOLEAN;
PROCEDURE GDGameMotionGestureListener9090clinit*();
BEGIN
    IF GDGameMotionGestureListener9090sinit THEN RETURN END;
    GDGameMotionGestureListener9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameMotionGestureListener9090clinit;
PROCEDURE GDGameMotionGestureListener9090initFields*(this: GDGameMotionGestureListener);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameLayerDraggedList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameMotionGestureListener9090initFields;
PROCEDURE GDGameMotionGestureListener9090init9009090p*(this: GDGameMotionGestureListener);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameMotionGestureListener9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDGameMotionGestureListener9090init9009090p;
PROCEDURE GDGameMotionGestureListener9090new9009090p*(): Object;
  VAR this: GDGameMotionGestureListener;
BEGIN
    GDGameMotionGestureListener9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameMotionGestureListener9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameMotionGestureListener9090new9009090p;
(*jparams GDGameMotionGestureListener__m_onEvent_1__pO_rV AllBinaryEventObject*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onEvent9019090pO90rV*(l90eventObject: Object);
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jgetf90NOT90IMPLEMENTED9090cCommonStrings(this.f90commonStrings), this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90onEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onUpMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onUpMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onUpMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onDownMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onDownMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onDownMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onLeftMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onLeftMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onLeftMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onRightMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onRightMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onRightMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onDiagonalDownRightMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onDiagonalDownRightMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onDiagonalDownRightMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onDiagonalDownLeftMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onDiagonalDownLeftMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onDiagonalDownLeftMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onDiagonalUpRightMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onDiagonalUpRightMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onDiagonalUpRightMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onDiagonalUpLeftMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onDiagonalUpLeftMotionGestureEvent9019090pO90rV*(l90ev: Object);
BEGIN
        GDGameMotionGestureListener9090u90onMotionGestureEvent9019090hO(this.jself, l90ev);
        IF jr90exc # NIL THEN RETURN END;
END m90onDiagonalUpLeftMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onScrolledMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onScrolledMotionGestureEvent9019090pO90rV*(l90motionGestureEvent: Object);
BEGIN
END m90onScrolledMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onPressedMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onPressedMotionGestureEvent9019090pO90rV*(l90ev: Object);
  VAR
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90point: Object;
    l90size: INTEGER;
    l90draggableGameLayer: Object;
    l90index: INTEGER;
BEGIN
        l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
        IF jr90exc # NIL THEN RETURN END;
        l90point := jm90getCurrentPoint9009090h9090cMotionGestureEvent(l90ev);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90getSize9009090h9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        LOOP
            IF ~((l90index < l90size)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            IF (~(jisa90CollidableDestroyableDamageableLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90index)))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90draggableGameLayer := jcast90CollidableDestroyableDamageableLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90index));
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90size9009090h9090cBasicArrayList(this.f90gameLayerDraggedList) = 0) THEN
                IF jgetf90isDraggable9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer) THEN
                    IF jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(this.f90rectangleCollisionUtil, jm90getXP9009090h9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), jm90getYP9009090h9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), jm90getX29009090h9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), jm90getY29009090h9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), jm90getX9009090h9090cGPoint(l90point), jm90getY9009090h9090cGPoint(l90point)) THEN
                        jr90setget(jgetf90isDropped9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), FALSE);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90isDragged9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), TRUE);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90add9019090hO9090cBasicArrayList(this.f90gameLayerDraggedList, l90draggableGameLayer);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90index := l90index + 1;
        END;
END m90onPressedMotionGestureEvent9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_released_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90released9019090pO90rV*(l90ev: Object);
  VAR
    l90size: INTEGER;
    l90draggableGameLayer: Object;
    l90index: INTEGER;
    l90stringBuffer: Object;
    l90e: Object;
    jres90N75321: Object;
    jexc90N75321: Object;
    jtbrk90N75321: BOOLEAN;
    jtcont90N75321: BOOLEAN;
  PROCEDURE jtry90N75321();
  BEGIN
            l90size := jm90size9009090h9090cBasicArrayList(this.f90gameLayerDraggedList);
            IF jr90exc # NIL THEN RETURN END;
            
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90draggableGameLayer := jcast90CollidableDestroyableDamageableLayer(jm90get9019090hI9090cBasicArrayList(this.f90gameLayerDraggedList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90isDragged9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90isDropped9090cCollidableDestroyableDamageableLayer(l90draggableGameLayer), TRUE);
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cBasicArrayList(this.f90gameLayerDraggedList);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N75321;
BEGIN
        jtbrk90N75321 := FALSE; jtcont90N75321 := FALSE; jres90N75321 := NIL;
        jtry90N75321(); jres90N75321 := jr90takeExc();
        IF jres90N75321 # NIL THEN
            jexc90N75321 := jr90excObj(jres90N75321);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N75321) THEN
                l90e := jexc90N75321;
            l90stringBuffer := StringMaker9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jm90toString9019090hO9090cStringUtil(StringUtil9090s90getInstance9009090h(), jm90getMotionGesture9009090h9090cMotionGestureEvent(l90ev)));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(l90stringBuffer), this.jself, jr90str("release"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N75321);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90released9019090pO90rV;
(*jparams GDGameMotionGestureListener__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (VAR this: GDGameMotionGestureListenerDesc) m90onMotionGestureEvent9019090pO90rV*(l90ev: Object);
  VAR
    l90motionGestureInput: Object;
    l90stringBuffer: Object;
    l90e: Object;
    jres90N759924: Object;
    jexc90N759924: Object;
    jtbrk90N759924: BOOLEAN;
    jtcont90N759924: BOOLEAN;
  PROCEDURE jtry90N759924();
  BEGIN
            l90motionGestureInput := jm90getMotionGesture9009090h9090cMotionGestureEvent(l90ev);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90motionGestureInput = jgetf90PRESSED9090cTouchMotionGestureFactory(TouchMotionGestureFactory9090s90getInstance9009090h())) THEN
                GDGameMotionGestureListener9090u90onPressedMotionGestureEvent9019090hO(this.jself, l90ev);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (l90motionGestureInput = jgetf90RELEASED9090cTouchMotionGestureFactory(TouchMotionGestureFactory9090s90getInstance9009090h())) THEN
                GDGameMotionGestureListener9090u90released9019090hO(this.jself, l90ev);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N759924;
BEGIN
        jtbrk90N759924 := FALSE; jtcont90N759924 := FALSE; jres90N759924 := NIL;
        jtry90N759924(); jres90N759924 := jr90takeExc();
        IF jres90N759924 # NIL THEN
            jexc90N759924 := jr90excObj(jres90N759924);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N759924) THEN
                l90e := jexc90N759924;
            l90stringBuffer := StringMaker9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jm90toString9019090hO9090cStringUtil(StringUtil9090s90getInstance9009090h(), jm90getMotionGesture9009090h9090cMotionGestureEvent(l90ev)));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(l90stringBuffer), this.jself, jr90str("onMotionGestureEvent"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N759924);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90onMotionGestureEvent9019090pO90rV;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDSoftJoystickAnimationBehavior extends GDAnimationBehaviorBase*)
TYPE
  GDSoftJoystickAnimationBehavior* = POINTER TO GDSoftJoystickAnimationBehaviorDesc;
  GDSoftJoystickAnimationBehaviorDesc* = RECORD (GDAnimationBehaviorBaseDesc)
    f90touchMotionGestureFactory*: Object;
    f90initialX*: INTEGER;
    f90initialY*: INTEGER;
  END;
VAR
  GDSoftJoystickAnimationBehavior9090sinit: BOOLEAN;
PROCEDURE GDSoftJoystickAnimationBehavior9090clinit*();
BEGIN
    IF GDSoftJoystickAnimationBehavior9090sinit THEN RETURN END;
    GDSoftJoystickAnimationBehavior9090sinit := TRUE;
    GDAnimationBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSoftJoystickAnimationBehavior9090clinit;
PROCEDURE GDSoftJoystickAnimationBehavior9090initFields*(this: GDSoftJoystickAnimationBehavior);
BEGIN
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSoftJoystickAnimationBehavior9090initFields;
PROCEDURE GDSoftJoystickAnimationBehavior9090init9009090p*(this: GDSoftJoystickAnimationBehavior);
BEGIN
    GDAnimationBehaviorBase9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSoftJoystickAnimationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSoftJoystickAnimationBehavior9090init9009090p;
PROCEDURE GDSoftJoystickAnimationBehavior9090new9009090p*(): Object;
  VAR this: GDSoftJoystickAnimationBehavior;
BEGIN
    GDSoftJoystickAnimationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSoftJoystickAnimationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSoftJoystickAnimationBehavior9090new9009090p;
(*jparams GDSoftJoystickAnimationBehavior__m_init_2__pOAO_rAO GDObject,_*)
PROCEDURE (VAR this: GDSoftJoystickAnimationBehaviorDesc) m90init9029090pOAO90rAO*(l90gdObject: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray): JObjArray;
  VAR
    l90indexedAnimationArray: JObjArray;
    l90simultaneousCompoundIndexedAnimation: Object;
    l90animation: Object;
BEGIN
        l90indexedAnimationArray := jr90toObjArray(GDSoftJoystickAnimationBehavior9090super90init9029090hOAO(this.jself, l90gdObject, l90animationInterfaceFactoryInterfaceArray));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90simultaneousCompoundIndexedAnimation := jcast90SimultaneousCompoundIndexedAnimation(l90indexedAnimationArray.a[0]);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90animation := jr90elemObjArray(jm90getAnimationInterfaceArray9009090h9090cSimultaneousCompoundIndexedAnimation(l90simultaneousCompoundIndexedAnimation), 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90isFingerControls9009090h9090cGDConfig(GDConfig9090s90getInstance9009090h()) THEN
            jm90setDx9019090hI9090cAnimation(l90animation, jr90ishr(jgetf90width9090cGDObject(l90gdObject), 2));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setDy9019090hI9090cAnimation(l90animation, jr90ishr(jgetf90height9090cGDObject(l90gdObject), 2));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90initialX := jm90getDx9009090h9090cAnimation(l90animation);
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90initialY := jm90getDy9009090h9090cAnimation(l90animation);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90indexedAnimationArray;
    RETURN NIL;
END m90init9029090pOAO90rAO;
(*jparams GDSoftJoystickAnimationBehavior__m_set_2__pOO_rV GDGameLayer,GDObject*)
PROCEDURE (VAR this: GDSoftJoystickAnimationBehaviorDesc) m90set9029090pOO90rV*(l90gameLayer: Object; l90gdObject: Object);
  VAR
    l90simultaneousCompoundIndexedAnimation: Object;
    l90animation: Object;
    l90softJoystickInterface: Object;
    l90point: Object;
BEGIN
        l90simultaneousCompoundIndexedAnimation := jcast90SimultaneousCompoundIndexedAnimation(jr90elemObjArray(jm90getIndexedAnimationInterfaceArray9009090h9090cGDGameLayer(l90gameLayer), 0));
        IF jr90exc # NIL THEN RETURN END;
        l90animation := jr90elemObjArray(jm90getAnimationInterfaceArray9009090h9090cSimultaneousCompoundIndexedAnimation(l90simultaneousCompoundIndexedAnimation), 1);
        IF jr90exc # NIL THEN RETURN END;
        l90softJoystickInterface := jcast90SoftJoystickInterface(l90gdObject);
        IF jr90exc # NIL THEN RETURN END;
        l90point := jm90getPoint9009090h9090cSoftJoystickInterface(l90softJoystickInterface);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90point = jgetf90ZERO90ZERO9090cPointFactory(PointFactory9090s90getInstance9009090h())) THEN
            jm90setDx9019090hI9090cAnimation(l90animation, this.f90initialX);
            IF jr90exc # NIL THEN RETURN END;
            jm90setDy9019090hI9090cAnimation(l90animation, this.f90initialY);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90setDx9019090hI9090cAnimation(l90animation, ((jm90getX9009090h9090cGPoint(l90point) - jm90getXP9009090h9090cGDGameLayer(l90gameLayer)) - (jr90ishr(jm90getWidth9009090h9090cGDGameLayer(l90gameLayer), 2))));
            IF jr90exc # NIL THEN RETURN END;
            jm90setDy9019090hI9090cAnimation(l90animation, ((jm90getY9009090h9090cGPoint(l90point) - jm90getYP9009090h9090cGDGameLayer(l90gameLayer)) - (jr90ishr(jm90getHeight9009090h9090cGDGameLayer(l90gameLayer), 2))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90set9029090pOO90rV;


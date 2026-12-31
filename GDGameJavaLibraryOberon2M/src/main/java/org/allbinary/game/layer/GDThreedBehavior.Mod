(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDThreedBehavior extends GDTwodBehavior*)
TYPE
  GDThreedBehavior* = POINTER TO GDThreedBehaviorDesc;
  GDThreedBehaviorDesc* = RECORD (GDTwodBehaviorDesc)
    f90rotationAnimationInterfaceArray*: JObjArray;
    f90rotationRemainderZ*: REAL;
  END;
VAR
  GDThreedBehavior9090sinit: BOOLEAN;
PROCEDURE GDThreedBehavior9090clinit*();
BEGIN
    IF GDThreedBehavior9090sinit THEN RETURN END;
    GDThreedBehavior9090sinit := TRUE;
    GDTwodBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDThreedBehavior9090clinit;
PROCEDURE GDThreedBehavior9090initFields*(this: GDThreedBehavior);
BEGIN
END GDThreedBehavior9090initFields;
PROCEDURE GDThreedBehavior9090init9029090pOAO*(this: GDThreedBehavior; l90animationBehavior: Object; l90rotationAnimationInterfaceArray: JObjArray);
BEGIN
        GDTwodBehavior9090init9019090hO(this, l90animationBehavior);
        IF jr90exc # NIL THEN RETURN END;
        GDThreedBehavior9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90rotationAnimationInterfaceArray := l90rotationAnimationInterfaceArray;
END GDThreedBehavior9090init9029090pOAO;
PROCEDURE GDThreedBehavior9090new9029090pOAO*(l90animationBehavior: Object; l90rotationAnimationInterfaceArray: JObjArray): Object;
  VAR this: GDThreedBehavior;
BEGIN
    GDThreedBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDThreedBehavior9090init9029090pOAO(this, l90animationBehavior, l90rotationAnimationInterfaceArray);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDThreedBehavior9090new9029090pOAO;
(*jparams GDThreedBehavior__m_reset_2__pOO_rV GDGameLayer,GDObject*)
PROCEDURE (VAR this: GDThreedBehaviorDesc) m90reset9029090pOO90rV*(l90gameLayer: Object; l90gdObject: Object);
BEGIN
        GDThreedBehavior9090super90reset9029090hOO(this.jself, l90gameLayer, l90gdObject);
        IF jr90exc # NIL THEN RETURN END;
        this.f90rotationRemainderZ := 0.0E0;
END m90reset9029090pOO90rV;
(*jparams GDThreedBehavior__m_updateRotation_2__pOJ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDThreedBehaviorDesc) m90updateRotation9029090pOJ90rV*(l90gameLayer: Object; l90timeDelta: LONGINT);
  VAR
    l90gdObject: Object;
    l90newPortion: REAL;
    l90angleAdjustment: INTEGER;
BEGIN
        GDThreedBehavior9090super90updateRotation9029090hOJ(this.jself, l90gameLayer, l90timeDelta);
        IF jr90exc # NIL THEN RETURN END;
        l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
        IF jr90exc # NIL THEN RETURN END;
        l90newPortion := (((jgetf90rotationZP9090cGDObject(l90gdObject) * jr90d2f(jr90d(jr90d2f(l90timeDelta)))) / 1000.0E0));
        IF jr90exc # NIL THEN RETURN END;
        this.f90rotationRemainderZ := (this.f90rotationRemainderZ + l90newPortion);
        IF jr90exc # NIL THEN RETURN END;
        l90angleAdjustment := jr90i16(jr90d2i(this.f90rotationRemainderZ));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90angleAdjustment # 0) THEN
            jr90setget(jgetf90angleP9090cGDObject(l90gdObject), jr90i16(((jgetf90angleP9090cGDObject(l90gdObject) + l90angleAdjustment))));
            IF jr90exc # NIL THEN RETURN END;
            GDThreedBehavior9090u90setRotationZ9029090hOI(this.jself, l90gdObject, l90angleAdjustment);
            IF jr90exc # NIL THEN RETURN END;
            this.f90rotationRemainderZ := (this.f90rotationRemainderZ - jr90d2f(jr90d(jr90d2f(l90angleAdjustment))));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateRotation9029090pOJ90rV;
(*jparams GDThreedBehavior__m_setRotationZ_2__pOI_rV GDObject,_*)
PROCEDURE (VAR this: GDThreedBehaviorDesc) m90setRotationZ9029090pOI90rV*(l90gdObject: Object; l90angleAdjustment: INTEGER);
  VAR
    l90rotationAnimation: Object;
    l90value: INTEGER;
BEGIN
        l90rotationAnimation := this.f90rotationAnimationInterfaceArray.a[jgetf90animation9090cGDObject(l90gdObject)];
        IF jr90exc # NIL THEN RETURN END;
        IF (l90angleAdjustment > 0) THEN
            l90value := l90angleAdjustment;
            WHILE (l90value > 0) DO
                IF jr90exc # NIL THEN RETURN END;
                jm90nextRotationZ9009090h9090cRotationAnimation(l90rotationAnimation);
                IF jr90exc # NIL THEN RETURN END;
                l90value := jr90i16(l90value - 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90value := l90angleAdjustment;
            WHILE (l90value < 0) DO
                IF jr90exc # NIL THEN RETURN END;
                jm90previousRotationZ9009090h9090cRotationAnimation(l90rotationAnimation);
                IF jr90exc # NIL THEN RETURN END;
                l90value := jr90i16(l90value + 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setRotationZ9029090pOI90rV;


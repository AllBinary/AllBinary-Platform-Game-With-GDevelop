(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDTwodBehavior extends Object*)
TYPE
  GDTwodBehavior* = POINTER TO GDTwodBehaviorDesc;
  GDTwodBehaviorDesc* = RECORD (ObjectDesc)
    f90animationBehavior*: Object;
    f90rotationRemainder*: REAL;
  END;
VAR
  GDTwodBehavior9090sinit: BOOLEAN;
PROCEDURE GDTwodBehavior9090clinit*();
BEGIN
    IF GDTwodBehavior9090sinit THEN RETURN END;
    GDTwodBehavior9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTwodBehavior9090clinit;
PROCEDURE GDTwodBehavior9090initFields*(this: GDTwodBehavior);
BEGIN
END GDTwodBehavior9090initFields;
PROCEDURE GDTwodBehavior9090init9019090pO*(this: GDTwodBehavior; l90animationBehavior: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTwodBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90animationBehavior := l90animationBehavior;
END GDTwodBehavior9090init9019090pO;
PROCEDURE GDTwodBehavior9090new9019090pO*(l90animationBehavior: Object): Object;
  VAR this: GDTwodBehavior;
BEGIN
    GDTwodBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTwodBehavior9090init9019090pO(this, l90animationBehavior);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTwodBehavior9090new9019090pO;
(*jparams GDTwodBehavior__m_process_2__pOO_rV GDObject,RotationAnimation*)
PROCEDURE (VAR this: GDTwodBehaviorDesc) m90process9029090pOO90rV*(l90gdObject: Object; l90rotationAnimation: Object);
BEGIN
END m90process9029090pOO90rV;
(*jparams GDTwodBehavior__m_reset_2__pOO_rV GDGameLayer,GDObject*)
PROCEDURE (VAR this: GDTwodBehaviorDesc) m90reset9029090pOO90rV*(l90gameLayer: Object; l90gdObject: Object);
BEGIN
        this.f90rotationRemainder := 0.0E0;
        jm90set9029090hOO9090cGDAnimationBehaviorBase(this.f90animationBehavior, l90gameLayer, l90gdObject);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9029090pOO90rV;
(*jparams GDTwodBehavior__m_updateRotation_2__pOJ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDTwodBehaviorDesc) m90updateRotation9029090pOJ90rV*(l90gameLayer: Object; l90timeDelta: LONGINT);
  VAR
    l90gdObject: Object;
    l90newPortion: REAL;
    l90angleAdjustment: INTEGER;
    l90adjustedAngle2: INTEGER;
BEGIN
        l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
        IF jr90exc # NIL THEN RETURN END;
        l90newPortion := (((jgetf90rotationP9090cGDObject(l90gdObject) * jr90d2f(jr90d(jr90d2f(l90timeDelta)))) / 1000.0E0));
        IF jr90exc # NIL THEN RETURN END;
        this.f90rotationRemainder := (this.f90rotationRemainder + l90newPortion);
        IF jr90exc # NIL THEN RETURN END;
        l90angleAdjustment := jr90i16(jr90d2i(this.f90rotationRemainder));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90angleAdjustment # 0) THEN
            l90adjustedAngle2 := (jgetf90angleP9090cGDObject(l90gdObject) + l90angleAdjustment);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90adjustedAngle2 > 359) DO
                IF jr90exc # NIL THEN RETURN END;
                l90adjustedAngle2 := (l90adjustedAngle2 - 360);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90adjustedAngle2 < 0) DO
                IF jr90exc # NIL THEN RETURN END;
                l90adjustedAngle2 := (l90adjustedAngle2 + 360);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90setAngle9019090hI9090cGDObject(l90gdObject, jr90i16(l90adjustedAngle2));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90angleP9090cGDObject(l90gdObject), jr90i16(l90adjustedAngle2));
            IF jr90exc # NIL THEN RETURN END;
            jm90setRotation9029090hOI9090cGDAnimationBehaviorBase(GDTwodBehavior9090u90getAnimationBehavior9009090h(this.jself), l90gameLayer, l90angleAdjustment);
            IF jr90exc # NIL THEN RETURN END;
            this.f90rotationRemainder := (this.f90rotationRemainder - jr90d2f(jr90d(jr90d2f(l90angleAdjustment))));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateRotation9029090pOJ90rV;
PROCEDURE (VAR this: GDTwodBehaviorDesc) m90getAnimationBehavior9009090p90rO*(): Object;
BEGIN
        RETURN this.f90animationBehavior;
    RETURN NIL;
END m90getAnimationBehavior9009090p90rO;


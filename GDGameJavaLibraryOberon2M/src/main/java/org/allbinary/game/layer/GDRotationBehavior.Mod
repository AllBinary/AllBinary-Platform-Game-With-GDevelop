(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDRotationBehavior extends GDAnimationBehaviorBase*)
TYPE
  GDRotationBehavior* = POINTER TO GDRotationBehaviorDesc;
  GDRotationBehaviorDesc* = RECORD (GDAnimationBehaviorBaseDesc)
    f90frameUtil*: Object;
    f90rotationAnimationInterfaceArrayP*: JObjArray;
  END;
VAR
  GDRotationBehavior9090sinit: BOOLEAN;
PROCEDURE GDRotationBehavior9090clinit*();
BEGIN
    IF GDRotationBehavior9090sinit THEN RETURN END;
    GDRotationBehavior9090sinit := TRUE;
    GDAnimationBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRotationBehavior9090clinit;
PROCEDURE GDRotationBehavior9090initFields*(this: GDRotationBehavior);
BEGIN
    this.f90frameUtil := FrameUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rotationAnimationInterfaceArrayP := jgetf90NULL90ROTATION90ANIMATION90ARRAY9090cNullRotationAnimationFactory(NullRotationAnimationFactory9090s90getFactoryInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDRotationBehavior9090initFields;
PROCEDURE GDRotationBehavior9090init9009090p*(this: GDRotationBehavior);
BEGIN
    GDAnimationBehaviorBase9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRotationBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRotationBehavior9090init9009090p;
PROCEDURE GDRotationBehavior9090new9009090p*(): Object;
  VAR this: GDRotationBehavior;
BEGIN
    GDRotationBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRotationBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRotationBehavior9090new9009090p;
(*jparams GDRotationBehavior__m_init_2__pOAO_rAO GDObject,_*)
PROCEDURE (VAR this: GDRotationBehaviorDesc) m90init9029090pOAO90rAO*(l90gdObject: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray): JObjArray;
  VAR
    l90size: INTEGER;
    l90initIndexedAnimationInterfaceArray: JObjArray;
    l90commonStrings: Object;
    l90e: Object;
    l90index: INTEGER;
    jres90N79999990: Object;
    jexc90N79999990: Object;
    jtbrk90N79999990: BOOLEAN;
    jtcont90N79999990: BOOLEAN;
  PROCEDURE jtry90N79999990();
  BEGIN
                l90initIndexedAnimationInterfaceArray.a[l90index] := jcast90RotationAnimation(jm90getInstance9019090hI9090cAnimationInterfaceFactoryInterface(l90animationInterfaceFactoryInterfaceArray.a[l90index], 0));
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N79999990;
BEGIN
        l90size := jr90alen(l90animationInterfaceFactoryInterfaceArray);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90initIndexedAnimationInterfaceArray := jr90newObjArray(l90size);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jtbrk90N79999990 := FALSE; jtcont90N79999990 := FALSE; jres90N79999990 := NIL;
            jtry90N79999990(); jres90N79999990 := jr90takeExc();
            IF jres90N79999990 # NIL THEN
                jexc90N79999990 := jr90excObj(jres90N79999990);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jisa90Exception(jexc90N79999990) THEN
                    l90e := jexc90N79999990;
                l90commonStrings := CommonStrings9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), jm90toString9009090h9090cAnimationInterfaceFactoryInterface(l90animationInterfaceFactoryInterfaceArray.a[l90index])), jr90str(" index: ")), l90index)), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings), l90e);
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cGDObject(l90gdObject), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings), l90e);
                IF jr90exc # NIL THEN RETURN NIL END;
                ELSE
                    jr90throw(jres90N79999990);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90rotationAnimationInterfaceArrayP := l90initIndexedAnimationInterfaceArray;
        RETURN l90initIndexedAnimationInterfaceArray;
    RETURN NIL;
END m90init9029090pOAO90rAO;
PROCEDURE (VAR this: GDRotationBehaviorDesc) m90setAnimationArray9019090pAO90rV*(l90rotationAnimationInterfaceArray: JObjArray);
BEGIN
        this.f90rotationAnimationInterfaceArrayP := jr90toObjArray(l90rotationAnimationInterfaceArray);
        IF jr90exc # NIL THEN RETURN END;
END m90setAnimationArray9019090pAO90rV;
PROCEDURE (VAR this: GDRotationBehaviorDesc) m90getRotationAnimationInterfaceArray9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90rotationAnimationInterfaceArrayP;
    RETURN NIL;
END m90getRotationAnimationInterfaceArray9009090p90rAO;
(*jparams GDRotationBehavior__m_set_2__pOO_rV GDGameLayer,GDObject*)
PROCEDURE (VAR this: GDRotationBehaviorDesc) m90set9029090pOO90rV*(l90gameLayer: Object; l90gdObject: Object);
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        l90size := jr90alen(this.f90rotationAnimationInterfaceArrayP);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90setFrame9019090hI9090cRotationAnimation(this.f90rotationAnimationInterfaceArrayP.a[l90index], jm90getFrameForAngle9029090hII9090cFrameUtil(this.f90frameUtil, jr90i16(0), 1));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90set9029090pOO90rV;
(*jparams GDRotationBehavior__m_setRotation_2__pOI_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDRotationBehaviorDesc) m90setRotation9029090pOI90rV*(l90gameLayer: Object; l90angleAdjustment: INTEGER);
  VAR
    l90gdObject: Object;
    l90rotationAnimation: Object;
    l90value: INTEGER;
BEGIN
        l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
        IF jr90exc # NIL THEN RETURN END;
        
        l90rotationAnimation := this.f90rotationAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(l90gdObject)];
        IF jr90exc # NIL THEN RETURN END;
        IF (l90angleAdjustment > 0) THEN
            l90value := l90angleAdjustment;
            WHILE (l90value > 0) DO
                IF jr90exc # NIL THEN RETURN END;
                jm90nextRotation9009090h9090cRotationAnimation(l90rotationAnimation);
                IF jr90exc # NIL THEN RETURN END;
                l90value := jr90i16(l90value - 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90value := l90angleAdjustment;
            WHILE (l90value < 0) DO
                IF jr90exc # NIL THEN RETURN END;
                jm90previousRotation9009090h9090cRotationAnimation(l90rotationAnimation);
                IF jr90exc # NIL THEN RETURN END;
                l90value := jr90i16(l90value + 1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setRotation9029090pOI90rV;
(*jparams GDRotationBehavior__m_toString_2__pOO_rV GDObject,StringMaker*)
PROCEDURE (VAR this: GDRotationBehaviorDesc) m90toString9029090pOO90rV*(l90gdObject: Object; l90stringBuffer: Object);
  VAR
    l90rotationAnimation: Object;
BEGIN
        l90rotationAnimation := this.f90rotationAnimationInterfaceArrayP.a[jgetf90animation9090cGDObject(l90gdObject)];
        IF jr90exc # NIL THEN RETURN END;
        jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuffer, jgetf90ANGLE9090cGraphicsStrings(GraphicsStrings9090s90getInstance9009090h())), jm90getAngle9009090h9090cAngleInfo(jm90getAngleInfoP9009090h9090cRotationAnimation(l90rotationAnimation)));
        IF jr90exc # NIL THEN RETURN END;
END m90toString9029090pOO90rV;


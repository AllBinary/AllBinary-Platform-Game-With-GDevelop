(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDAnimationBehaviorBase extends Object*)
TYPE
  GDAnimationBehaviorBase* = POINTER TO GDAnimationBehaviorBaseDesc;
  GDAnimationBehaviorBaseDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
  END;
VAR
  GDAnimationBehaviorBase9090sinit: BOOLEAN;
  GDAnimationBehaviorBase9090sv90instance*: Object;
PROCEDURE GDAnimationBehaviorBase9090sget90instance*(): Object; BEGIN GDAnimationBehaviorBase9090clinit(); RETURN GDAnimationBehaviorBase9090sv90instance END GDAnimationBehaviorBase9090sget90instance;
PROCEDURE GDAnimationBehaviorBase9090sset90instance*(v: Object): Object; BEGIN GDAnimationBehaviorBase9090clinit(); GDAnimationBehaviorBase9090sv90instance := v; RETURN v END GDAnimationBehaviorBase9090sset90instance;
PROCEDURE GDAnimationBehaviorBase9090clinit*();
BEGIN
    IF GDAnimationBehaviorBase9090sinit THEN RETURN END;
    GDAnimationBehaviorBase9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDAnimationBehaviorBase9090sv90instance := GDAnimationBehaviorBase9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDAnimationBehaviorBase9090clinit;
PROCEDURE GDAnimationBehaviorBase9090initFields*(this: GDAnimationBehaviorBase);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDAnimationBehaviorBase9090initFields;
PROCEDURE GDAnimationBehaviorBase9090init9009090p*(this: GDAnimationBehaviorBase);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDAnimationBehaviorBase9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDAnimationBehaviorBase9090init9009090p;
PROCEDURE GDAnimationBehaviorBase9090new9009090p*(): Object;
  VAR this: GDAnimationBehaviorBase;
BEGIN
    GDAnimationBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAnimationBehaviorBase9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAnimationBehaviorBase9090new9009090p;
PROCEDURE GDAnimationBehaviorBase9090s90getInstance9009090p*(): Object;
BEGIN
    GDAnimationBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDAnimationBehaviorBase9090sget90instance();
    RETURN NIL;
END GDAnimationBehaviorBase9090s90getInstance9009090p;
(*jparams GDAnimationBehaviorBase__m_init_2__pOAO_rAO GDObject,_*)
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90init9029090pOAO90rAO*(l90gdObject: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray): JObjArray;
  VAR
    l90size: INTEGER;
    l90initIndexedAnimationInterfaceArray: JObjArray;
    l90commonStrings: Object;
    l90e: Object;
    l90index: INTEGER;
    jres90N799522: Object;
    jexc90N799522: Object;
    jtbrk90N799522: BOOLEAN;
    jtcont90N799522: BOOLEAN;
  PROCEDURE jtry90N799522();
  BEGIN
                l90initIndexedAnimationInterfaceArray.a[l90index] := jcast90IndexedAnimation(jm90getInstance9019090hI9090cAnimationInterfaceFactoryInterface(l90animationInterfaceFactoryInterfaceArray.a[l90index], jm90hashCode9009090h9090cGDObject(l90gdObject)));
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N799522;
BEGIN
        l90size := jr90alen(l90animationInterfaceFactoryInterfaceArray);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90initIndexedAnimationInterfaceArray := jr90newObjArray(l90size);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jtbrk90N799522 := FALSE; jtcont90N799522 := FALSE; jres90N799522 := NIL;
            jtry90N799522(); jres90N799522 := jr90takeExc();
            IF jres90N799522 # NIL THEN
                jexc90N799522 := jr90excObj(jres90N799522);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jisa90Exception(jexc90N799522) THEN
                    l90e := jexc90N799522;
                l90commonStrings := CommonStrings9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), jm90toString9009090h9090cAnimationInterfaceFactoryInterface(l90animationInterfaceFactoryInterfaceArray.a[l90index])), jr90str(" index: ")), l90index)), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings), l90e);
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cGDObject(l90gdObject), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings), l90e);
                IF jr90exc # NIL THEN RETURN NIL END;
                ELSE
                    jr90throw(jres90N799522);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90initIndexedAnimationInterfaceArray;
    RETURN NIL;
END m90init9029090pOAO90rAO;
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90setAnimationArray9019090pAO90rV*(l90rotationAnimationInterfaceArray: JObjArray);
BEGIN
END m90setAnimationArray9019090pAO90rV;
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90hasFocus9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90hasFocus9009090p90rZ;
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90setFocus9019090pZ90rV*(l90focused: BOOLEAN);
BEGIN
END m90setFocus9019090pZ90rV;
(*jparams GDAnimationBehaviorBase__m_add_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90add9019090pO90rV*(l90gameLayer: Object);
BEGIN
END m90add9019090pO90rV;
(*jparams GDAnimationBehaviorBase__m_set_2__pOO_rV GDGameLayer,GDObject*)
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90set9029090pOO90rV*(l90gameLayer: Object; l90gdObject: Object);
BEGIN
END m90set9029090pOO90rV;
(*jparams GDAnimationBehaviorBase__m_setRotation_2__pOI_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90setRotation9029090pOI90rV*(l90gameLayer: Object; l90angleAdjustment: INTEGER);
BEGIN
END m90setRotation9029090pOI90rV;
(*jparams GDAnimationBehaviorBase__m_animate_3__pOAOJ_rV GDObject,_,_*)
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90animate9039090pOAOJ90rV*(l90gdObject: Object; l90initIndexedAnimationInterfaceArray: JObjArray; l90timeDelta: LONGINT);
BEGIN
END m90animate9039090pOAOJ90rV;
(*jparams GDAnimationBehaviorBase__m_toString_2__pOO_rV GDObject,StringMaker*)
PROCEDURE (VAR this: GDAnimationBehaviorBaseDesc) m90toString9029090pOO90rV*(l90gdObject: Object; l90stringBuffer: Object);
BEGIN
END m90toString9029090pOO90rV;


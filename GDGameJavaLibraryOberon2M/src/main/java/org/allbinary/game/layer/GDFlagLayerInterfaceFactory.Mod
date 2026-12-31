(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDFlagLayerInterfaceFactory extends Object implements LayerInterfaceFactoryInterface*)
TYPE
  GDFlagLayerInterfaceFactory* = POINTER TO GDFlagLayerInterfaceFactoryDesc;
  GDFlagLayerInterfaceFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90index*: INTEGER;
  END;
VAR
  GDFlagLayerInterfaceFactory9090sinit: BOOLEAN;
  GDFlagLayerInterfaceFactory9090sv90instance*: Object;
  GDFlagLayerInterfaceFactory9090sv90NAME*: Object;
PROCEDURE GDFlagLayerInterfaceFactory9090sget90instance*(): Object; BEGIN GDFlagLayerInterfaceFactory9090clinit(); RETURN GDFlagLayerInterfaceFactory9090sv90instance END GDFlagLayerInterfaceFactory9090sget90instance;
PROCEDURE GDFlagLayerInterfaceFactory9090sset90instance*(v: Object): Object; BEGIN GDFlagLayerInterfaceFactory9090clinit(); GDFlagLayerInterfaceFactory9090sv90instance := v; RETURN v END GDFlagLayerInterfaceFactory9090sset90instance;
PROCEDURE GDFlagLayerInterfaceFactory9090sget90NAME*(): Object; BEGIN GDFlagLayerInterfaceFactory9090clinit(); RETURN GDFlagLayerInterfaceFactory9090sv90NAME END GDFlagLayerInterfaceFactory9090sget90NAME;
PROCEDURE GDFlagLayerInterfaceFactory9090sset90NAME*(v: Object): Object; BEGIN GDFlagLayerInterfaceFactory9090clinit(); GDFlagLayerInterfaceFactory9090sv90NAME := v; RETURN v END GDFlagLayerInterfaceFactory9090sset90NAME;
PROCEDURE GDFlagLayerInterfaceFactory9090clinit*();
BEGIN
    IF GDFlagLayerInterfaceFactory9090sinit THEN RETURN END;
    GDFlagLayerInterfaceFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDFlagLayerInterfaceFactory9090sv90instance := GDFlagLayerInterfaceFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDFlagLayerInterfaceFactory9090sv90NAME := jr90str("GDFlagLayerInterfaceFactory");
    IF jr90exc # NIL THEN RETURN END;
END GDFlagLayerInterfaceFactory9090clinit;
PROCEDURE GDFlagLayerInterfaceFactory9090initFields*(this: GDFlagLayerInterfaceFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90index := 0;
END GDFlagLayerInterfaceFactory9090initFields;
PROCEDURE GDFlagLayerInterfaceFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDFlagLayerInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDFlagLayerInterfaceFactory9090sget90instance();
    RETURN NIL;
END GDFlagLayerInterfaceFactory9090s90getInstance9009090p;
PROCEDURE GDFlagLayerInterfaceFactory9090init9009090p*(this: GDFlagLayerInterfaceFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFlagLayerInterfaceFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDFlagLayerInterfaceFactory9090init9009090p;
PROCEDURE GDFlagLayerInterfaceFactory9090new9009090p*(): Object;
  VAR this: GDFlagLayerInterfaceFactory;
BEGIN
    GDFlagLayerInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFlagLayerInterfaceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFlagLayerInterfaceFactory9090new9009090p;
(*jparams GDFlagLayerInterfaceFactory__m_getNextInstance_4__pOIII_rO ABHashtable,_,_,_*)
PROCEDURE (VAR this: GDFlagLayerInterfaceFactoryDesc) m90getNextInstance9049090pOIII90rO*(l90hashtable: Object; l90x: INTEGER; l90y: INTEGER; l90z: INTEGER): Object;
  VAR
    l90gameLayerList: Object;
    l90gameLayerDestroyedList: Object;
    l90behaviorList: Object;
    l90groupInterface: JObjArray;
    l90animationInterfaceFactoryInterfaceArray: JObjArray;
    l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray;
    l90layerInfo: Object;
    l90rectangleArrayOfArrays: JObjArray;
    l90gameLayerFactory: Object;
    l90gdObject: Object;
    l90layer: Object;
BEGIN
        l90gameLayerList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gameLayerDestroyedList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90behaviorList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90groupInterface := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90animationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, NullRotationAnimationFactory9090s90getFactoryInstance9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
        l90proceduralAnimationInterfaceFactoryInterfaceArray := jr90putObj(jr90newObjArray(1), 0, NullRotationAnimationFactory9090s90getFactoryInstance9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
        l90layerInfo := RectangleFactory9090sget90SINGLETON();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90rectangleArrayOfArrays := RectangleFactory9090sget90ARRAY90OF90ARRAYS();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gameLayerFactory := GDGameLayerFactory9090new90109090hOOAOOAOAOOAO2OZ(l90gameLayerList, l90gameLayerDestroyedList, l90groupInterface, l90behaviorList, l90animationInterfaceFactoryInterfaceArray, l90proceduralAnimationInterfaceFactoryInterfaceArray, l90layerInfo, l90rectangleArrayOfArrays, GDRotationBehaviorFactory9090s90getInstance9009090h(), FALSE);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gdObject := GDObject9090new9049090hIITT(0, 0, GDFlagLayerInterfaceFactory9090sget90NAME(), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90set9049090hTIII9090cGDObject(l90gdObject, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90x, l90y, l90z);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90layer := jm90create9069090hITOFFO9090cGDGameLayerFactory(l90gameLayerFactory, (-1), GDFlagLayerInterfaceFactory9090sget90NAME(), l90gdObject, 0.0E0, 0.0E0, GDConditionWithGroupActions9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90layer, jcast90AllBinaryGameLayerManager(jm90get9019090hO9090cABHashtable(l90hashtable, AllBinaryGameLayerManager9090sget90ID())));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90layer;
    RETURN NIL;
END m90getNextInstance9049090pOIII90rO;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDGameLayerFactory extends Object*)
TYPE
  GDGameLayerFactory* = POINTER TO GDGameLayerFactoryDesc;
  GDGameLayerFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90behaviorList*: Object;
    f90groupInterface*: JObjArray;
    f90animationInterfaceFactoryInterfaceArray*: JObjArray;
    f90proceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray;
    f90layerInfo*: Object;
    f90rectangleArrayOfArrays*: JObjArray;
    f90animationBehaviorFactory*: Object;
    f90gameLayerList*: Object;
    f90gameLayerDestroyedList*: Object;
    f90resetAnimationBehavior*: BOOLEAN;
  END;
VAR
  GDGameLayerFactory9090sinit: BOOLEAN;
PROCEDURE GDGameLayerFactory9090clinit*();
BEGIN
    IF GDGameLayerFactory9090sinit THEN RETURN END;
    GDGameLayerFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameLayerFactory9090clinit;
PROCEDURE GDGameLayerFactory9090initFields*(this: GDGameLayerFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameLayerFactory9090initFields;
PROCEDURE GDGameLayerFactory9090init90109090pOOAOOAOAOOAO2OZ*(this: GDGameLayerFactory; l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90groupInterface: JObjArray; l90behaviorList: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90animationBehaviorFactory: Object; l90resetAnimationBehavior: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayerFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90groupInterface := l90groupInterface;
        this.f90behaviorList := l90behaviorList;
        this.f90animationInterfaceFactoryInterfaceArray := l90animationInterfaceFactoryInterfaceArray;
        this.f90proceduralAnimationInterfaceFactoryInterfaceArray := l90proceduralAnimationInterfaceFactoryInterfaceArray;
        this.f90layerInfo := l90layerInfo;
        this.f90rectangleArrayOfArrays := l90rectangleArrayOfArrays;
        this.f90animationBehaviorFactory := l90animationBehaviorFactory;
        this.f90gameLayerList := l90gameLayerList;
        this.f90gameLayerDestroyedList := l90gameLayerDestroyedList;
        this.f90resetAnimationBehavior := l90resetAnimationBehavior;
END GDGameLayerFactory9090init90109090pOOAOOAOAOOAO2OZ;
PROCEDURE GDGameLayerFactory9090new90109090pOOAOOAOAOOAO2OZ*(l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90groupInterface: JObjArray; l90behaviorList: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90animationBehaviorFactory: Object; l90resetAnimationBehavior: BOOLEAN): Object;
  VAR this: GDGameLayerFactory;
BEGIN
    GDGameLayerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameLayerFactory9090init90109090pOOAOOAOAOOAO2OZ(this, l90gameLayerList, l90gameLayerDestroyedList, l90groupInterface, l90behaviorList, l90animationInterfaceFactoryInterfaceArray, l90proceduralAnimationInterfaceFactoryInterfaceArray, l90layerInfo, l90rectangleArrayOfArrays, l90animationBehaviorFactory, l90resetAnimationBehavior);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameLayerFactory9090new90109090pOOAOOAOAOOAO2OZ;
(*jparams GDGameLayerFactory__m_create_6__pITOFFO_rO _,String,GDObject,_,_,GDConditionWithGroupActions*)
PROCEDURE (VAR this: GDGameLayerFactoryDesc) m90create9069090pITOFFO90rO*(l90layoutIndex: INTEGER; l90name: Object; l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL; l90collidableBehavior: Object): Object;
  VAR
    l90animationName: Object;
    l90rectangle: Object;
    l90gameLayer: Object;
  PROCEDURE jif90N81845(): Object;
  BEGIN
    IF (jr90alen(this.f90animationInterfaceFactoryInterfaceArray) > 0) THEN RETURN jm90toString9009090h9090cAnimationInterfaceFactoryInterface(this.f90animationInterfaceFactoryInterfaceArray.a[0]) ELSE RETURN jr90str("empty") END;
  END jif90N81845;
BEGIN
        IF (~jm90startsWith9019090hT9090cString(l90name, jgetf90name9090cGDObject(l90gdObject))) THEN
            l90animationName := jif90N81845();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9049090hTOTO9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), l90name), jr90str(" GDObject name: ")), jgetf90name9090cGDObject(l90gdObject)), jr90str(" animationInterfaceFactoryInterfaceArray size: ")), jr90alen(this.f90animationInterfaceFactoryInterfaceArray)), jr90str(" animationInterfaceFactoryInterfaceArray[0]: ")), l90animationName)), this.jself, jr90str("create"), Exception9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(PointFactory9090s90getInstance9009090h()), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(this.f90layerInfo)))) * l90scaleX))), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(this.f90layerInfo)))) * l90scaleY))));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90updateScale9029090hFF9090cGDObject(l90gdObject, l90scaleX, l90scaleY);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gameLayer := GDGameLayer9090new90169090hOOOOOOAOTAOAOOAO2OOOZ(jm90getInstance9019090hI9090cNullAnimationFactory(NullAnimationFactory9090s90getFactoryInstance9009090h(), 0), this.f90gameLayerList, this.f90gameLayerDestroyedList, this.f90behaviorList, VelocityProperties9090new9029090hII(9600, 9600), RemoteInfo9090sget90REMOTE90INFO(), this.f90groupInterface, l90name, this.f90animationInterfaceFactoryInterfaceArray, this.f90proceduralAnimationInterfaceFactoryInterfaceArray, l90rectangle, this.f90rectangleArrayOfArrays, ViewPosition9090s90getInstanceD9009090h(), l90gdObject, jm90create9009090h9090cGDAnimationBehaviorBaseFactory(this.f90animationBehaviorFactory), this.f90resetAnimationBehavior);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90gameLayer;
    RETURN NIL;
END m90create9069090pITOFFO90rO;


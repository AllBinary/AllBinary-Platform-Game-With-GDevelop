(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDGameLayerManager extends AllBinaryGameLayerManager implements GeographicMapCompositeInterface*)
TYPE
  GDGameLayerManager* = POINTER TO GDGameLayerManagerDesc;
  GDGameLayerManagerDesc* = RECORD (AllBinaryGameLayerManagerDesc)
    f90geographicMapInterfaceArray*: JObjArray;
    f90geographicMapCellTypeArray*: JObjArray;
    f90layout*: INTEGER;
  END;
VAR
  GDGameLayerManager9090sinit: BOOLEAN;
  GDGameLayerManager9090sv90MAX90LEVEL*: INTEGER;
PROCEDURE GDGameLayerManager9090sget90MAX90LEVEL*(): INTEGER; BEGIN GDGameLayerManager9090clinit(); RETURN GDGameLayerManager9090sv90MAX90LEVEL END GDGameLayerManager9090sget90MAX90LEVEL;
PROCEDURE GDGameLayerManager9090sset90MAX90LEVEL*(v: INTEGER): INTEGER; BEGIN GDGameLayerManager9090clinit(); GDGameLayerManager9090sv90MAX90LEVEL := v; RETURN v END GDGameLayerManager9090sset90MAX90LEVEL;
PROCEDURE GDGameLayerManager9090clinit*();
BEGIN
    IF GDGameLayerManager9090sinit THEN RETURN END;
    GDGameLayerManager9090sinit := TRUE;
    AllBinaryGameLayerManager9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayerManager9090sv90MAX90LEVEL := 7;
END GDGameLayerManager9090clinit;
PROCEDURE GDGameLayerManager9090initFields*(this: GDGameLayerManager);
BEGIN
    this.f90geographicMapInterfaceArray := BasicGeographicMap9090sget90NULL90BASIC90GEOGRAPHIC90MAP90ARRAY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90geographicMapCellTypeArray := GeographicMapCellType9090sget90NULL90GEOGRAPHIC90MAP90CELL90TYPE90ARRAY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layout := 0;
END GDGameLayerManager9090initFields;
PROCEDURE GDGameLayerManager9090init9039090pOOO*(this: GDGameLayerManager; l90backgroundBasicColor: Object; l90foregroundBasicColor: Object; l90gameInfo: Object);
BEGIN
        AllBinaryGameLayerManager9090init9039090hOOO(this, l90backgroundBasicColor, l90foregroundBasicColor, l90gameInfo);
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayerManager9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameLayerManager9090init9039090pOOO;
PROCEDURE GDGameLayerManager9090new9039090pOOO*(l90backgroundBasicColor: Object; l90foregroundBasicColor: Object; l90gameInfo: Object): Object;
  VAR this: GDGameLayerManager;
BEGIN
    GDGameLayerManager9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameLayerManager9090init9039090pOOO(this, l90backgroundBasicColor, l90foregroundBasicColor, l90gameInfo);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameLayerManager9090new9039090pOOO;
(*jparams GDGameLayerManager__m_remove_1__pO_rV AllBinaryLayer*)
PROCEDURE (VAR this: GDGameLayerManagerDesc) m90remove9019090pO90rV*(l90layerInterface: Object);
BEGIN
        IF (l90layerInterface = NIL) THEN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("Remove: null"), this.jself, jr90str("remove"));
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameLayerManager9090super90remove9019090hO(this.jself, l90layerInterface);
        IF jr90exc # NIL THEN RETURN END;
END m90remove9019090pO90rV;
PROCEDURE (VAR this: GDGameLayerManagerDesc) m90getGeographicMapInterface9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90geographicMapInterfaceArray;
    RETURN NIL;
END m90getGeographicMapInterface9009090p90rAO;
PROCEDURE (VAR this: GDGameLayerManagerDesc) m90setGeographicMapInterface9019090pAO90rV*(l90geographicMapInterfaceArray: JObjArray);
  VAR
    l90commonStrings: Object;
    l90geographicMapEventHandler: Object;
BEGIN
        l90commonStrings := CommonStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(jgetf90START9090cCommonStrings(l90commonStrings), jr90strO(this.jself)), this.jself, jgetf90PROCESS9090cCommonStrings(l90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90geographicMapInterfaceArray := l90geographicMapInterfaceArray;
        this.f90geographicMapCellTypeArray := jr90newObjArray(jr90alen(this.f90geographicMapInterfaceArray));
        IF jr90exc # NIL THEN RETURN END;
        l90geographicMapEventHandler := GeographicMapEventHandler9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90fireEvent9009090h9090cGeographicMapEventHandler(l90geographicMapEventHandler);
        IF jr90exc # NIL THEN RETURN END;
        jm90removeAllListeners9009090h9090cGeographicMapEventHandler(l90geographicMapEventHandler);
        IF jr90exc # NIL THEN RETURN END;
END m90setGeographicMapInterface9019090pAO90rV;
PROCEDURE (VAR this: GDGameLayerManagerDesc) m90geographicMapCellTypeArray9009090p90rAO*(): JObjArray;
BEGIN
        RETURN this.f90geographicMapCellTypeArray;
    RETURN NIL;
END m90geographicMapCellTypeArray9009090p90rAO;


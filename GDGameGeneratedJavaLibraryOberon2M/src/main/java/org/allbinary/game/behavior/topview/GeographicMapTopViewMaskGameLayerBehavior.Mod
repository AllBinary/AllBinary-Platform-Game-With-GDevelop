(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.behavior.topview*)

(*jclass GeographicMapTopViewMaskGameLayerBehavior extends GeographicMapTopViewLayerBehavior*)
TYPE
  GeographicMapTopViewMaskGameLayerBehavior* = POINTER TO GeographicMapTopViewMaskGameLayerBehaviorDesc;
  GeographicMapTopViewMaskGameLayerBehaviorDesc* = RECORD (GeographicMapTopViewLayerBehaviorDesc)
    f90logUtil*: Object;
    f90gravityUtil*: Object;
    f90geographicMapBehavior*: Object;
    f90unsafeGeographicMapCellPositionList*: Object;
    f90unsafePossibleGeographicMapCellPositionList*: Object;
    f90autoStepBlocks*: BOOLEAN;
  END;
VAR
  GeographicMapTopViewMaskGameLayerBehavior9090sinit: BOOLEAN;
PROCEDURE GeographicMapTopViewMaskGameLayerBehavior9090clinit*();
BEGIN
    IF GeographicMapTopViewMaskGameLayerBehavior9090sinit THEN RETURN END;
    GeographicMapTopViewMaskGameLayerBehavior9090sinit := TRUE;
    GeographicMapTopViewLayerBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GeographicMapTopViewMaskGameLayerBehavior9090clinit;
PROCEDURE GeographicMapTopViewMaskGameLayerBehavior9090initFields*(this: GeographicMapTopViewMaskGameLayerBehavior);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gravityUtil := GravityUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90geographicMapBehavior := MultiGeographicMapBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90unsafeGeographicMapCellPositionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90unsafePossibleGeographicMapCellPositionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GeographicMapTopViewMaskGameLayerBehavior9090initFields;
PROCEDURE GeographicMapTopViewMaskGameLayerBehavior9090init9039090pIZI*(this: GeographicMapTopViewMaskGameLayerBehavior; l90maxGravityActionIndex: INTEGER; l90autoStepBlocks: BOOLEAN; l90offsetY: INTEGER);
BEGIN
        GeographicMapTopViewLayerBehavior9090init9019090hI(this, l90maxGravityActionIndex);
        IF jr90exc # NIL THEN RETURN END;
        GeographicMapTopViewMaskGameLayerBehavior9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90autoStepBlocks := l90autoStepBlocks;
END GeographicMapTopViewMaskGameLayerBehavior9090init9039090pIZI;
PROCEDURE GeographicMapTopViewMaskGameLayerBehavior9090new9039090pIZI*(l90maxGravityActionIndex: INTEGER; l90autoStepBlocks: BOOLEAN; l90offsetY: INTEGER): Object;
  VAR this: GeographicMapTopViewMaskGameLayerBehavior;
BEGIN
    GeographicMapTopViewMaskGameLayerBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GeographicMapTopViewMaskGameLayerBehavior9090init9039090pIZI(this, l90maxGravityActionIndex, l90autoStepBlocks, l90offsetY);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GeographicMapTopViewMaskGameLayerBehavior9090new9039090pIZI;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_gravity_4__pOAOAOO_rV VelocityProperties,_,_,GeographicMapCellPosition*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90gravity9049090pOAOAOO90rV*(l90velocityProperties: Object; l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90geographicMapCellPosition: Object);
  VAR
    l90hasSolidBlock: BOOLEAN;
BEGIN
        IF (l90geographicMapCellPosition # SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
            jm90getCellTypeAt9039090hAOAOO9090cMultiGeographicMapBehavior(this.f90geographicMapBehavior, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90geographicMapCellPosition);
            IF jr90exc # NIL THEN RETURN END;
            l90hasSolidBlock := GeographicMapTopViewMaskGameLayerBehavior9090u90hasSolidBlock9029090hAOAO(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray);
            IF jr90exc # NIL THEN RETURN END;
            IF (~l90hasSolidBlock) THEN
                jm90process9029090hOI9090cGravityUtil(this.f90gravityUtil, l90velocityProperties, jgetf90GAME90GRAVITY90VELOCITY9090cGravityUtil(this.f90gravityUtil));
                IF jr90exc # NIL THEN RETURN END;
                jm90limitXYToForwardAndReverseMaxVelocity9009090h9090cVelocityProperties(l90velocityProperties);
                IF jr90exc # NIL THEN RETURN END;
                GeographicMapTopViewMaskGameLayerBehavior9090u90gravity9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90gravity9049090pOAOAOO90rV;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_get_5__pAOOOII_rO _,BasicArrayList,AllBinaryLayer,_,_*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90get9059090pAOOOII90rO*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellPositionList: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER): Object;
  VAR
    l90customGameLayer: Object;
    l90frame: INTEGER;
    l90maskRectangle: Object;
    l90maskPoint: Object;
    l90viewPosition: Object;
    l90viewX: INTEGER;
    l90viewY: INTEGER;
    l90xCellPosition: INTEGER;
    l90yCellPosition: INTEGER;
    l90x2CellPosition: INTEGER;
    l90y2CellPosition: INTEGER;
BEGIN
        l90customGameLayer := jcast90GDCustomGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90frame := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90customGameLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90maskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90customGameLayer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90customGameLayer)))), l90frame);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90maskPoint := jm90getPoint9009090h9090cRectangle(l90maskRectangle);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewPosition := jm90getViewPosition9009090h9090cGDCustomGameLayer(l90customGameLayer);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewX := jm90getX9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewY := jm90getY9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90xCellPosition := ((l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint)) + (-l90x));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90yCellPosition := ((l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)) + (-l90y));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90x2CellPosition := (((l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint)) + (-l90x)) + jm90getWidth9009090h9090cRectangle(l90maskRectangle));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90y2CellPosition := (((l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)) + (-l90y)) + jm90getHeight9009090h9090cRectangle(l90maskRectangle));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90getCellPositionAtNoThrow9059090hIIIIO9090cBasicGeographicMap(l90geographicMapInterfaceArray.a[0], l90xCellPosition, l90yCellPosition, l90x2CellPosition, l90y2CellPosition, l90geographicMapCellPositionList);
    RETURN NIL;
END m90get9059090pAOOOII90rO;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_getLeftPosition_2__pAOO_rO _,AllBinaryLayer*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90getLeftPosition9029090pAOO90rO*(l90geographicMapInterfaceArray: JObjArray; l90layer: Object): Object;
  VAR
    l90customGameLayer: Object;
    l90frame: INTEGER;
    l90maskRectangle: Object;
    l90maskPoint: Object;
    l90viewPosition: Object;
    l90viewX: INTEGER;
    l90viewY: INTEGER;
    l90xCellPosition: INTEGER;
    l90yCellPosition: INTEGER;
BEGIN
        l90customGameLayer := jcast90GDCustomGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90frame := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90customGameLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90maskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90customGameLayer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90customGameLayer)))), l90frame);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90maskPoint := jm90getPoint9009090h9090cRectangle(l90maskRectangle);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewPosition := jm90getViewPosition9009090h9090cGDCustomGameLayer(l90customGameLayer);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewX := jm90getX9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewY := jm90getY9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90xCellPosition := (l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90yCellPosition := ((l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)) + jm90getHeight9009090h9090cRectangle(l90maskRectangle));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90getCellPositionAtXYNoThrow9029090hII9090cBasicGeographicMap(l90geographicMapInterfaceArray.a[0], l90xCellPosition, l90yCellPosition);
    RETURN NIL;
END m90getLeftPosition9029090pAOO90rO;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_getRightPosition_2__pAOO_rO _,AllBinaryLayer*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90getRightPosition9029090pAOO90rO*(l90geographicMapInterfaceArray: JObjArray; l90layer: Object): Object;
  VAR
    l90customGameLayer: Object;
    l90frame: INTEGER;
    l90maskRectangle: Object;
    l90maskPoint: Object;
    l90viewPosition: Object;
    l90viewX: INTEGER;
    l90viewY: INTEGER;
    l90xCellPosition: INTEGER;
    l90yCellPosition: INTEGER;
BEGIN
        l90customGameLayer := jcast90GDCustomGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90frame := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDCustomGameLayer(l90customGameLayer));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90maskRectangle := jr90elemObjArray(jr90toObjArray(jr90elemObjArray(jgetf90rectangleArrayOfArrays9090cGDCustomGameLayer(l90customGameLayer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDCustomGameLayer(l90customGameLayer)))), l90frame);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90maskPoint := jm90getPoint9009090h9090cRectangle(l90maskRectangle);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewPosition := jm90getViewPosition9009090h9090cGDCustomGameLayer(l90customGameLayer);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewX := jm90getX9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90viewY := jm90getY9009090h9090cViewPositionBase(l90viewPosition);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90xCellPosition := ((l90viewX + jm90getX9009090h9090cGPoint(l90maskPoint)) + jm90getWidth9009090h9090cRectangle(l90maskRectangle));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90yCellPosition := ((l90viewY + jm90getY9009090h9090cGPoint(l90maskPoint)) + jm90getHeight9009090h9090cRectangle(l90maskRectangle));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90getCellPositionAtXYNoThrow9029090hII9090cBasicGeographicMap(l90geographicMapInterfaceArray.a[0], l90xCellPosition, l90yCellPosition);
    RETURN NIL;
END m90getRightPosition9029090pAOO90rO;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6__pAOAOOOII_rO _,_,VelocityProperties,AllBinaryLayer,_,_*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation9069090pAOAOOOII90rO*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90velocityProperties: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER): Object;
  VAR
    l90geographicMapCellPositionList: Object;
    l90geographicMapCellPosition: Object;
BEGIN
        l90geographicMapCellPositionList := this.f90unsafeGeographicMapCellPositionList;
        GeographicMapTopViewMaskGameLayerBehavior9090u90get9059090hAOOOII(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellPositionList, l90layer, l90x, l90y);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90geographicMapCellPosition := GeographicMapTopViewMaskGameLayerBehavior9090u90getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap9059090hAOAOOOO(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90geographicMapCellPositionList, l90velocityProperties, l90layer);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90geographicMapCellPosition = SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
            RETURN SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90geographicMapCellPosition;
    RETURN NIL;
END m90getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation9069090pAOAOOOII90rO;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5__pAOAOOOO_rO _,_,BasicArrayList,VelocityProperties,AllBinaryLayer*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap9059090pAOAOOOO90rO*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90geographicMapCellPositionList: Object; l90velocityProperties: Object; l90layer: Object): Object;
  VAR
    l90size: INTEGER;
    l90possibleStepGeographicMapCellPosition: Object;
    l90tiledLayer: Object;
    l90hasSolidBlock: BOOLEAN;
    l90hasOffMap: BOOLEAN;
    l90index: INTEGER;
BEGIN
        jm90clear9009090h9090cBasicArrayList(this.f90unsafePossibleGeographicMapCellPositionList);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90size9009090h9090cBasicArrayList(l90geographicMapCellPositionList) > 0) THEN
            l90size := jm90size9009090h9090cBasicArrayList(l90geographicMapCellPositionList);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90possibleStepGeographicMapCellPosition := jcast90GeographicMapCellPosition(jm90get9019090hI9090cBasicArrayList(l90geographicMapCellPositionList, l90index));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90tiledLayer := jm90getAllBinaryTiledLayer9009090h9090cBasicGeographicMap(l90geographicMapInterfaceArray.a[0]);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF ((((jm90getColumn9009090h9090cGeographicMapCellPosition(l90possibleStepGeographicMapCellPosition) > 0) & (jm90getRow9009090h9090cGeographicMapCellPosition(l90possibleStepGeographicMapCellPosition) > 0)) & (jm90getColumn9009090h9090cGeographicMapCellPosition(l90possibleStepGeographicMapCellPosition) < jm90getColumns9009090h9090cAllBinaryTiledLayer(l90tiledLayer))) & (jm90getRow9009090h9090cGeographicMapCellPosition(l90possibleStepGeographicMapCellPosition) < jm90getRows9009090h9090cAllBinaryTiledLayer(l90tiledLayer))) THEN
                    jm90getCellTypeAt9039090hAOAOO9090cMultiGeographicMapBehavior(this.f90geographicMapBehavior, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90possibleStepGeographicMapCellPosition);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90hasSolidBlock := GeographicMapTopViewMaskGameLayerBehavior9090u90hasSolidBlock9029090hAOAO(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90hasOffMap := GeographicMapTopViewMaskGameLayerBehavior9090u90isOffMap9029090hAOAO(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (l90hasSolidBlock OR l90hasOffMap) THEN
                        RETURN SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
                    ELSE
                        jm90add9019090hO9090cBasicArrayList(this.f90unsafePossibleGeographicMapCellPositionList, l90possibleStepGeographicMapCellPosition);
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jm90size9009090h9090cBasicArrayList(this.f90unsafePossibleGeographicMapCellPositionList) > 0) THEN
                RETURN jcast90GeographicMapCellPosition(jm90get9019090hI9090cBasicArrayList(this.f90unsafePossibleGeographicMapCellPositionList, 0));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
    RETURN NIL;
END m90getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap9059090pAOAOOOO90rO;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_moveAndLand_7__pAOAOOOOII_rV _,_,GeographicMapCellPosition,VelocityProperties,AllBinaryLayer,_,_*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90moveAndLand9079090pAOAOOOOII90rV*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90geographicMapCellPosition: Object; l90velocityProperties: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90topViewCharacterInterface: Object;
BEGIN
        IF (l90geographicMapCellPosition # SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
            l90topViewCharacterInterface := (jcast90TopViewCharacterInterface(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            jm90terrainMove9049090hAOAOII9090cTopViewCharacterInterface(l90topViewCharacterInterface, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90x, l90y);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90moveAndLand9079090pAOAOOOOII90rV;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_move_6__pAOAOOOII_rZ _,_,VelocityProperties,AllBinaryLayer,_,_*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90move9069090pAOAOOOII90rZ*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90velocityProperties: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90geographicMapCellPosition: Object;
BEGIN
        l90geographicMapCellPosition := GeographicMapTopViewMaskGameLayerBehavior9090u90getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation9069090hAOAOOOII(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90velocityProperties, l90layer, l90x, l90y);
        IF jr90exc # NIL THEN RETURN FALSE END;
        GeographicMapTopViewMaskGameLayerBehavior9090u90moveAndLand9079090hAOAOOOOII(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90geographicMapCellPosition, l90velocityProperties, l90layer, l90x, l90y);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90geographicMapCellPosition = SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
            RETURN FALSE;
        ELSE
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90move9069090pAOAOOOII90rZ;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_left_4__pAOAOOO_rV _,_,VelocityProperties,AllBinaryLayer*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90left9049090pAOAOOO90rV*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90velocityProperties: Object; l90layer: Object);
  VAR
    l90geographicMapCellPosition: Object;
    l90possibleStepGeographicMapCellPosition: Object;
    l90hasSolidBlock: BOOLEAN;
    l90topViewCharacterInterface: Object;
BEGIN
        l90geographicMapCellPosition := GeographicMapTopViewMaskGameLayerBehavior9090u90getLeftPosition9029090hAOO(this.jself, l90geographicMapInterfaceArray, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90geographicMapCellPosition # SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
            l90possibleStepGeographicMapCellPosition := jm90getAt9029090hII9090cBasicGeographicMapCellPositionFactory(jm90getGeographicMapCellPositionFactory9009090h9090cBasicGeographicMap(l90geographicMapInterfaceArray.a[0]), jm90getColumn9009090h9090cGeographicMapCellPosition(l90geographicMapCellPosition), (jm90getRow9009090h9090cGeographicMapCellPosition(l90geographicMapCellPosition) - 1));
            IF jr90exc # NIL THEN RETURN END;
            jm90getCellTypeAt9039090hAOAOO9090cMultiGeographicMapBehavior(this.f90geographicMapBehavior, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90possibleStepGeographicMapCellPosition);
            IF jr90exc # NIL THEN RETURN END;
            l90hasSolidBlock := GeographicMapTopViewMaskGameLayerBehavior9090u90hasSolidBlock9029090hAOAO(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray);
            IF jr90exc # NIL THEN RETURN END;
            l90topViewCharacterInterface := (jcast90TopViewCharacterInterface(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            IF l90hasSolidBlock THEN
                IF this.f90autoStepBlocks THEN
                    jm90leftp9009090h9090cTopViewCharacterInterface(l90topViewCharacterInterface);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90setint9019090hI9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(l90velocityProperties), 0);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            ELSE
                jm90leftp9009090h9090cTopViewCharacterInterface(l90topViewCharacterInterface);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90left9049090pAOAOOO90rV;
(*jparams GeographicMapTopViewMaskGameLayerBehavior__m_right_4__pAOAOOO_rV _,_,VelocityProperties,AllBinaryLayer*)
PROCEDURE (VAR this: GeographicMapTopViewMaskGameLayerBehaviorDesc) m90right9049090pAOAOOO90rV*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90velocityProperties: Object; l90layer: Object);
  VAR
    l90geographicMapCellPosition: Object;
    l90possibleStepGeographicMapCellPosition: Object;
    l90hasSolidBlock: BOOLEAN;
    l90topViewCharacterInterface: Object;
BEGIN
        l90geographicMapCellPosition := GeographicMapTopViewMaskGameLayerBehavior9090u90getRightPosition9029090hAOO(this.jself, l90geographicMapInterfaceArray, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90geographicMapCellPosition # SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
            l90possibleStepGeographicMapCellPosition := jm90getAt9029090hII9090cBasicGeographicMapCellPositionFactory(jm90getGeographicMapCellPositionFactory9009090h9090cBasicGeographicMap(l90geographicMapInterfaceArray.a[0]), jm90getColumn9009090h9090cGeographicMapCellPosition(l90geographicMapCellPosition), (jm90getRow9009090h9090cGeographicMapCellPosition(l90geographicMapCellPosition) - 1));
            IF jr90exc # NIL THEN RETURN END;
            jm90getCellTypeAt9039090hAOAOO9090cMultiGeographicMapBehavior(this.f90geographicMapBehavior, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray, l90possibleStepGeographicMapCellPosition);
            IF jr90exc # NIL THEN RETURN END;
            l90hasSolidBlock := GeographicMapTopViewMaskGameLayerBehavior9090u90hasSolidBlock9029090hAOAO(this.jself, l90geographicMapInterfaceArray, l90geographicMapCellTypeArray);
            IF jr90exc # NIL THEN RETURN END;
            l90topViewCharacterInterface := (jcast90TopViewCharacterInterface(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            IF l90hasSolidBlock THEN
                IF this.f90autoStepBlocks THEN
                    jm90rightp9009090h9090cTopViewCharacterInterface(l90topViewCharacterInterface);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90setint9019090hI9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(l90velocityProperties), 0);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            ELSE
                jm90rightp9009090h9090cTopViewCharacterInterface(l90topViewCharacterInterface);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90right9049090pAOAOOO90rV;


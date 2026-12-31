(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.map*)

(*jclass GDGeographicMap extends RaceTrackGeographicMap*)
TYPE
  GDGeographicMap* = POINTER TO GDGeographicMapDesc;
  GDGeographicMapDesc* = RECORD (RaceTrackGeographicMapDesc)
    f90map*: Object;
    f90animationTileIndexArray*: JIntArray;
    f90startTimeFrameArray*: JLongArray;
    f90currentFrameArray*: JIntArray;
    f90animationArray*: JObjArray;
  END;
VAR
  GDGeographicMap9090sinit: BOOLEAN;
PROCEDURE GDGeographicMap9090clinit*();
BEGIN
    IF GDGeographicMap9090sinit THEN RETURN END;
    GDGeographicMap9090sinit := TRUE;
    RaceTrackGeographicMap9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGeographicMap9090clinit;
PROCEDURE GDGeographicMap9090initFields*(this: GDGeographicMap);
BEGIN
END GDGeographicMap9090initFields;
PROCEDURE GDGeographicMap9090init90109090pOOAIOOOOOOO*(this: GDGeographicMap; l90tiledLayerFactoryInterface: Object; l90tileLayer: Object; l90cellTypeIdToGeographicMapCellType: JIntArray; l90map: Object; l90tileSetImage: Object; l90geographicMapCellTypeFactory: Object; l90foregroundColor: Object; l90backgroundColor: Object; l90debugColor: Object; l90customMapGeneratorBaseFactory: Object);
  VAR
    l90tileList: Object;
    l90size: INTEGER;
BEGIN
        RaceTrackGeographicMap9090init9079090hOOOOOOO(this, RaceTrackInfo9090new9089090hOTOOOIII(jm90getAt9019090hI9090cSmallIntegerSingletonFactory(SmallIntegerSingletonFactory9090s90getInstance9009090h(), jm90getId9009090h9090cTileLayer(l90tileLayer)), jm90toString9009090h9090cInteger(jm90getAt9019090hI9090cSmallIntegerSingletonFactory(SmallIntegerSingletonFactory9090s90getInstance9009090h(), jm90getId9009090h9090cTileLayer(l90tileLayer))), RaceTrackFrictionProperties9090new9029090hII(0, 0), l90foregroundColor, l90backgroundColor, 0, 0, 0), RaceTrackData9090new9079090hOIIIIAIAI2(jm90getAt9019090hI9090cSmallIntegerSingletonFactory(SmallIntegerSingletonFactory9090s90getInstance9009090h(), 0), jm90getTileWidth9009090h9090cTiledMap(l90map), jm90getTileHeight9009090h9090cTiledMap(l90map), jr90idiv(jm90getTileWidth9009090h9090cTiledMap(l90map), 4), jr90idiv(jm90getTileHeight9009090h9090cTiledMap(l90map), 4), l90cellTypeIdToGeographicMapCellType, jm90getMapArray9009090h9090cTileLayer(l90tileLayer)), l90tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory9090new9009090h(), GeographicMapCellPositionBaseFactory9090new9009090h(), l90geographicMapCellTypeFactory, l90customMapGeneratorBaseFactory);
        IF jr90exc # NIL THEN RETURN END;
        GDGeographicMap9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90map := l90map;
        l90tileList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        GDGeographicMap9090u90createAnimationTiles9019090hO(this, l90tileList);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(l90tileList);
        IF jr90exc # NIL THEN RETURN END;
        this.f90animationTileIndexArray := jr90newIntArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        this.f90startTimeFrameArray := jr90newLongArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        this.f90currentFrameArray := jr90newIntArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        this.f90animationArray := jr90newObjArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        GDGeographicMap9090u90setAnimations9019090hO(this, l90tileList);
        IF jr90exc # NIL THEN RETURN END;
END GDGeographicMap9090init90109090pOOAIOOOOOOO;
PROCEDURE GDGeographicMap9090new90109090pOOAIOOOOOOO*(l90tiledLayerFactoryInterface: Object; l90tileLayer: Object; l90cellTypeIdToGeographicMapCellType: JIntArray; l90map: Object; l90tileSetImage: Object; l90geographicMapCellTypeFactory: Object; l90foregroundColor: Object; l90backgroundColor: Object; l90debugColor: Object; l90customMapGeneratorBaseFactory: Object): Object;
  VAR this: GDGeographicMap;
BEGIN
    GDGeographicMap9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGeographicMap9090init90109090pOOAIOOOOOOO(this, l90tiledLayerFactoryInterface, l90tileLayer, l90cellTypeIdToGeographicMapCellType, l90map, l90tileSetImage, l90geographicMapCellTypeFactory, l90foregroundColor, l90backgroundColor, l90debugColor, l90customMapGeneratorBaseFactory);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGeographicMap9090new90109090pOOAIOOOOOOO;
PROCEDURE (VAR this: GDGeographicMapDesc) m90getMap9009090p90rO*(): Object;
BEGIN
        RETURN this.f90map;
    RETURN NIL;
END m90getMap9009090p90rO;
(*jparams GDGeographicMap__m_createAnimationTiles_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDGeographicMapDesc) m90createAnimationTiles9019090pO90rV*(l90tileList: Object);
  VAR
    l90tileSetList: Object;
    l90size: INTEGER;
    l90tileSet: Object;
    l90tile: Object;
    l90animation: Object;
    l90tileCount: INTEGER;
    l90index2: INTEGER;
    l90index: INTEGER;
BEGIN
        l90tileSetList := jm90getTileSets9009090h9090cTiledMap(this.f90map);
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(l90tileSetList);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90size > 0) THEN
            
            
            
            
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90tileSet := jcast90TileSet(jm90get9019090hI9090cBasicArrayList(l90tileSetList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                l90tileCount := jm90getTilecount9009090h9090cTileSet(l90tileSet);
                IF jr90exc # NIL THEN RETURN END;
                l90index2 := 0;
            WHILE (l90index2 < l90tileCount) DO
                IF jr90exc # NIL THEN RETURN END;
                    l90tile := jm90getTile9019090hI9090cTileSet(l90tileSet, l90index2);
                    IF jr90exc # NIL THEN RETURN END;
                    l90animation := jm90getAnimation9009090h9090cTile(l90tile);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (l90animation # MapeditorAnimation9090sget90NULL90ANIMATION()) THEN
                        jm90add9019090hO9090cBasicArrayList(l90tileList, l90tile);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                l90index2 := l90index2 + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90createAnimationTiles9019090pO90rV;
(*jparams GDGeographicMap__m_setAnimations_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDGeographicMapDesc) m90setAnimations9019090pO90rV*(l90tileList: Object);
  VAR
    l90features: Object;
    l90openGLFeatureFactory: Object;
    l90size: INTEGER;
    l90animationTileIndex: INTEGER;
    l90CREATING90ANIMATION90TILE: Object;
    l90tile: Object;
    l90animation: Object;
    l90allBinaryJ2METiledLayer: Object;
    l90tiledLayer: Object;
    l90index: INTEGER;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(l90tileList);
        IF jr90exc # NIL THEN RETURN END;
        
        l90CREATING90ANIMATION90TILE := jr90str("Creating AnimationTile: ");
        IF jr90exc # NIL THEN RETURN END;
        
        
        l90allBinaryJ2METiledLayer := jcast90AllBinaryJ2METiledLayer(GDGeographicMap9090u90getAllBinaryTiledLayer9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
        l90tiledLayer := jm90getTiledLayer9009090h9090cAllBinaryJ2METiledLayer(l90allBinaryJ2METiledLayer);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90tile := jcast90Tile(jm90get9019090hI9090cBasicArrayList(l90tileList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90animationTileIndex := jm90createAnimatedTile9019090hI9090cTiledLayer(l90tiledLayer, jm90getId9009090h9090cTile(l90tile));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(l90CREATING90ANIMATION90TILE, jr90strI(l90animationTileIndex)), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90animation := jm90getAnimation9009090h9090cTile(l90tile);
            IF jr90exc # NIL THEN RETURN END;
            this.f90animationArray.a[l90index] := l90animation;
            this.f90animationTileIndexArray.a[l90index] := l90animationTileIndex;
            jm90updateCells9039090hAI2II9090cAllBinaryJ2METiledLayer(l90allBinaryJ2METiledLayer, jm90getMapArray9009090h9090cTileLayer((jcast90TileLayer(jm90getLayer9019090hI9090cTiledMap(this.f90map, 0)))), jm90getTileid9009090h9090cMapeditorFrame((jcast90MapeditorFrame(jm90get9019090hI9090cBasicArrayList(jm90getFrame9009090h9090cMapeditorAnimation(l90animation), 0)))), l90animationTileIndex);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setAnimations9019090pO90rV;
PROCEDURE (VAR this: GDGeographicMapDesc) m90update9009090p90rV*();
  VAR
    l90features: Object;
    l90openGLFeatureFactory: Object;
    l90startTime: LONGINT;
    l90size: INTEGER;
    l90animation: Object;
    l90frame: Object;
    l90tiledLayer: Object;
    l90index: INTEGER;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90startTime := jgetf90startTime9090cGameTickTimeDelayHelper(GameTickTimeDelayHelperFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90size := jr90alen(this.f90animationArray);
        IF jr90exc # NIL THEN RETURN END;
        
        
        l90tiledLayer := jm90getTiledLayer9009090h9090cAllBinaryJ2METiledLayer((jcast90AllBinaryJ2METiledLayer(GDGeographicMap9090u90getAllBinaryTiledLayer9009090h(this.jself))));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90animation := jcast90MapeditorAnimation(this.f90animationArray.a[l90index]);
            IF jr90exc # NIL THEN RETURN END;
            l90frame := jcast90MapeditorFrame(jm90get9019090hI9090cBasicArrayList(jm90getFrame9009090h9090cMapeditorAnimation(l90animation), this.f90currentFrameArray.a[l90index]));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90startTime - this.f90startTimeFrameArray.a[l90index]) > jm90getDuration9009090h9090cMapeditorFrame(l90frame)) THEN
                this.f90startTimeFrameArray.a[l90index] := l90startTime;
                jm90setAnimatedTile9029090hII9090cTiledLayer(l90tiledLayer, this.f90animationTileIndexArray.a[l90index], jm90getTileid9009090h9090cMapeditorFrame(l90frame));
                IF jr90exc # NIL THEN RETURN END;
                IF ((this.f90currentFrameArray.a[l90index] + 1) < jm90size9009090h9090cBasicArrayList(jm90getFrame9009090h9090cMapeditorAnimation(l90animation))) THEN
                    this.f90currentFrameArray.a[l90index] := this.f90currentFrameArray.a[l90index] + 1;
                ELSE
                    this.f90currentFrameArray.a[l90index] := 0;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90update9009090p90rV;
PROCEDURE (VAR this: GDGeographicMapDesc) m90reset9009090p90rV*();
  VAR
    l90allBinaryTiledLayer: Object;
    l90lastHeight: INTEGER;
    l90y: INTEGER;
BEGIN
        l90allBinaryTiledLayer := GDGeographicMap9090u90getAllBinaryTiledLayer9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        l90lastHeight := jm90getLastHeight9009090h9090cGameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90y := ((-l90lastHeight) + jm90getHeight9009090h9090cAllBinaryTiledLayer(l90allBinaryTiledLayer));
        IF jr90exc # NIL THEN RETURN END;
        jm90setPosition9039090hIII9090cAllBinaryTiledLayer(l90allBinaryTiledLayer, 0, (-l90y), jm90getZP9009090h9090cAllBinaryTiledLayer(l90allBinaryTiledLayer));
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDGeographicMapDesc) m90getCellPositionAtXY9029090pII90rO*(l90x: INTEGER; l90y: INTEGER): Object;
  VAR
    l90allBinaryTiledLayer: Object;
BEGIN
        l90allBinaryTiledLayer := GDGeographicMap9090u90getAllBinaryTiledLayer9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGeographicMap9090super90getCellPositionAtXY9029090hII(this.jself, (l90x + jm90getXP9009090h9090cAllBinaryTiledLayer(l90allBinaryTiledLayer)), (l90y + jm90getYP9009090h9090cAllBinaryTiledLayer(l90allBinaryTiledLayer)));
    RETURN NIL;
END m90getCellPositionAtXY9029090pII90rO;
PROCEDURE (VAR this: GDGeographicMapDesc) m90getCellPositionAtXYNoThrow9029090pII90rO*(l90x: INTEGER; l90y: INTEGER): Object;
  VAR
    l90allBinaryTiledLayer: Object;
BEGIN
        l90allBinaryTiledLayer := GDGeographicMap9090u90getAllBinaryTiledLayer9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGeographicMap9090super90getCellPositionAtXYNoThrow9029090hII(this.jself, (l90x + jm90getXP9009090h9090cAllBinaryTiledLayer(l90allBinaryTiledLayer)), (l90y + jm90getYP9009090h9090cAllBinaryTiledLayer(l90allBinaryTiledLayer)));
    RETURN NIL;
END m90getCellPositionAtXYNoThrow9029090pII90rO;


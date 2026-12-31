(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.map*)

(*jclass GDTiledLayerFactory extends Object implements AllBinaryTiledLayerFactoryInterface*)
TYPE
  GDTiledLayerFactory* = POINTER TO GDTiledLayerFactoryDesc;
  GDTiledLayerFactoryDesc* = RECORD (ObjectDesc)
    f90tileLayer*: Object;
    f90map*: Object;
    f90tileSetImage*: Object;
    f90debugColor*: Object;
    f90useAsMiniAllBinaryTiledLayerLateInit*: Object;
  END;
VAR
  GDTiledLayerFactory9090sinit: BOOLEAN;
PROCEDURE GDTiledLayerFactory9090clinit*();
BEGIN
    IF GDTiledLayerFactory9090sinit THEN RETURN END;
    GDTiledLayerFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTiledLayerFactory9090clinit;
PROCEDURE GDTiledLayerFactory9090initFields*(this: GDTiledLayerFactory);
BEGIN
END GDTiledLayerFactory9090initFields;
PROCEDURE GDTiledLayerFactory9090init9059090pOAIOOO*(this: GDTiledLayerFactory; l90tileLayer: Object; l90cellTypeIdToGeographicMapCellType: JIntArray; l90map: Object; l90tileSetImage: Object; l90debugColor: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTiledLayerFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90tileLayer := l90tileLayer;
        this.f90map := l90map;
        this.f90tileSetImage := l90tileSetImage;
        this.f90debugColor := l90debugColor;
END GDTiledLayerFactory9090init9059090pOAIOOO;
PROCEDURE GDTiledLayerFactory9090new9059090pOAIOOO*(l90tileLayer: Object; l90cellTypeIdToGeographicMapCellType: JIntArray; l90map: Object; l90tileSetImage: Object; l90debugColor: Object): Object;
  VAR this: GDTiledLayerFactory;
BEGIN
    GDTiledLayerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTiledLayerFactory9090init9059090pOAIOOO(this, l90tileLayer, l90cellTypeIdToGeographicMapCellType, l90map, l90tileSetImage, l90debugColor);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTiledLayerFactory9090new9059090pOAIOOO;
(*jparams GDTiledLayerFactory__m_getInstance_2__pOO_rO RaceTrackInfo,RaceTrackData*)
PROCEDURE (VAR this: GDTiledLayerFactoryDesc) m90getInstance9029090pOO90rO*(l90raceTrackInfo: Object; l90raceTrackData: Object): Object;
BEGIN
        this.f90useAsMiniAllBinaryTiledLayerLateInit := PlacementAllBinaryJ2METiledLayer9090new9049090hOOAI2I(jm90getAt9019090hI9090cSmallIntegerSingletonFactory(SmallIntegerSingletonFactory9090s90getInstance9009090h(), (-1)), TiledLayer9090new9059090hIIOII(jm90getWidth9009090h9090cTiledMap(this.f90map), jm90getHeight9009090h9090cTiledMap(this.f90map), this.f90tileSetImage, (jm90getTileWidth9009090h9090cTiledMap(this.f90map)), (jm90getTileHeight9009090h9090cTiledMap(this.f90map))), jm90getMapArray9009090h9090cTileLayer(this.f90tileLayer), jm90intValue9009090h9090cBasicColor(this.f90debugColor));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.f90useAsMiniAllBinaryTiledLayerLateInit;
    RETURN NIL;
END m90getInstance9029090pOO90rO;
(*jparams GDTiledLayerFactory__m_getMiniInstance_1__pO_rO RaceTrackData*)
PROCEDURE (VAR this: GDTiledLayerFactoryDesc) m90getMiniInstance9019090pO90rO*(l90raceTrackData: Object): Object;
BEGIN
        RETURN this.f90useAsMiniAllBinaryTiledLayerLateInit;
    RETURN NIL;
END m90getMiniInstance9019090pO90rO;


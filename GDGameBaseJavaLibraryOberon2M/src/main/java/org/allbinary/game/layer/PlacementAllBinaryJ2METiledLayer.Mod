(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass PlacementAllBinaryJ2METiledLayer extends AllBinaryJ2METiledLayer*)
TYPE
  PlacementAllBinaryJ2METiledLayer* = POINTER TO PlacementAllBinaryJ2METiledLayerDesc;
  PlacementAllBinaryJ2METiledLayerDesc* = RECORD (AllBinaryJ2METiledLayerDesc)
    f90colorArray*: JIntArray;
  END;
VAR
  PlacementAllBinaryJ2METiledLayer9090sinit: BOOLEAN;
PROCEDURE PlacementAllBinaryJ2METiledLayer9090clinit*();
BEGIN
    IF PlacementAllBinaryJ2METiledLayer9090sinit THEN RETURN END;
    PlacementAllBinaryJ2METiledLayer9090sinit := TRUE;
    AllBinaryJ2METiledLayer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END PlacementAllBinaryJ2METiledLayer9090clinit;
PROCEDURE PlacementAllBinaryJ2METiledLayer9090initFields*(this: PlacementAllBinaryJ2METiledLayer);
BEGIN
    this.f90colorArray := jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(4), 0, jm90intValue9009090h9090cBasicColor(jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()))), 1, jm90intValue9009090h9090cBasicColor(jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()))), 2, jm90intValue9009090h9090cBasicColor(jgetf90YELLOW9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()))), 3, jm90intValue9009090h9090cBasicColor(jgetf90BLUE9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())));
    IF jr90exc # NIL THEN RETURN END;
END PlacementAllBinaryJ2METiledLayer9090initFields;
PROCEDURE PlacementAllBinaryJ2METiledLayer9090init9049090pOOAI2I*(this: PlacementAllBinaryJ2METiledLayer; l90dataId: Object; l90tiledLayer: Object; l90i90Map2DArray: JObjArray; l90debugColor: INTEGER);
BEGIN
        AllBinaryJ2METiledLayer9090init9049090hOOAI2I(this, l90dataId, l90tiledLayer, l90i90Map2DArray, l90debugColor);
        IF jr90exc # NIL THEN RETURN END;
        PlacementAllBinaryJ2METiledLayer9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END PlacementAllBinaryJ2METiledLayer9090init9049090pOOAI2I;
PROCEDURE PlacementAllBinaryJ2METiledLayer9090new9049090pOOAI2I*(l90dataId: Object; l90tiledLayer: Object; l90i90Map2DArray: JObjArray; l90debugColor: INTEGER): Object;
  VAR this: PlacementAllBinaryJ2METiledLayer;
BEGIN
    PlacementAllBinaryJ2METiledLayer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    PlacementAllBinaryJ2METiledLayer9090init9049090pOOAI2I(this, l90dataId, l90tiledLayer, l90i90Map2DArray, l90debugColor);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END PlacementAllBinaryJ2METiledLayer9090new9049090pOOAI2I;
PROCEDURE (VAR this: PlacementAllBinaryJ2METiledLayerDesc) m90setPosition9039090pIII90rV*(l90x: INTEGER; l90y: INTEGER; l90z: INTEGER);
BEGIN
        PlacementAllBinaryJ2METiledLayer9090super90setPosition9039090hIII(this.jself, l90x, l90y, l90z);
        IF jr90exc # NIL THEN RETURN END;
END m90setPosition9039090pIII90rV;
(*jparams PlacementAllBinaryJ2METiledLayer__m_paint_1__pO_rV Graphics*)
PROCEDURE (VAR this: PlacementAllBinaryJ2METiledLayerDesc) m90paint9019090pO90rV*(l90graphics: Object);
BEGIN
        PlacementAllBinaryJ2METiledLayer9090super90paint9019090hO(this.jself, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9019090pO90rV;
(*jparams PlacementAllBinaryJ2METiledLayer__m_paintPlacementDebug_1__pO_rV Graphics*)
PROCEDURE (VAR this: PlacementAllBinaryJ2METiledLayerDesc) m90paintPlacementDebug9019090pO90rV*(l90graphics: Object);
BEGIN
END m90paintPlacementDebug9019090pO90rV;


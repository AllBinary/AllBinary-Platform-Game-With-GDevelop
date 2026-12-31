(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.behavior*)

(*jclass PathFindingBehavior extends GDBehavior*)
TYPE
  PathFindingBehavior* = POINTER TO PathFindingBehaviorDesc;
  PathFindingBehaviorDesc* = RECORD (GDBehaviorDesc)
  END;
VAR
  PathFindingBehavior9090sinit: BOOLEAN;
  PathFindingBehavior9090sv90instance*: Object;
PROCEDURE PathFindingBehavior9090sget90instance*(): Object; BEGIN PathFindingBehavior9090clinit(); RETURN PathFindingBehavior9090sv90instance END PathFindingBehavior9090sget90instance;
PROCEDURE PathFindingBehavior9090sset90instance*(v: Object): Object; BEGIN PathFindingBehavior9090clinit(); PathFindingBehavior9090sv90instance := v; RETURN v END PathFindingBehavior9090sset90instance;
PROCEDURE PathFindingBehavior9090clinit*();
BEGIN
    IF PathFindingBehavior9090sinit THEN RETURN END;
    PathFindingBehavior9090sinit := TRUE;
    GDBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    PathFindingBehavior9090sv90instance := PathFindingBehavior9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END PathFindingBehavior9090clinit;
PROCEDURE PathFindingBehavior9090initFields*(this: PathFindingBehavior);
BEGIN
END PathFindingBehavior9090initFields;
PROCEDURE PathFindingBehavior9090s90getInstance9009090p*(): Object;
BEGIN
    PathFindingBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN PathFindingBehavior9090sget90instance();
    RETURN NIL;
END PathFindingBehavior9090s90getInstance9009090p;
PROCEDURE PathFindingBehavior9090init9009090p*(this: PathFindingBehavior);
BEGIN
    GDBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    PathFindingBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END PathFindingBehavior9090init9009090p;
PROCEDURE PathFindingBehavior9090new9009090p*(): Object;
  VAR this: PathFindingBehavior;
BEGIN
    PathFindingBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    PathFindingBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END PathFindingBehavior9090new9009090p;
(*jparams PathFindingBehavior__m_process_3__pOIO_rZ BasicArrayList,_,Graphics*)
PROCEDURE (VAR this: PathFindingBehaviorDesc) m90process9039090pOIO90rZ*(l90gameLayerList: Object; l90index: INTEGER; l90graphics: Object): BOOLEAN;
  VAR
    l90gameLayer: Object;
    l90gdObject: Object;
BEGIN
        l90gameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gameLayerList, l90index));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90gdObject = NIL) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90process9039090pOIO90rZ;
(*jparams PathFindingBehavior__m_setTarget_4__pOOII_rV GDGameLayer,GDGameLayer,_,_*)
PROCEDURE (VAR this: PathFindingBehaviorDesc) m90setTarget9049090pOOII90rV*(l90sourceGameLayer: Object; l90targetGameLayer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90pathFindingLayerInterface: Object;
BEGIN
        jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90targetGameLayer, jgetf90allBinaryGameLayerManagerP9090cGDGameLayer(l90sourceGameLayer));
        IF jr90exc # NIL THEN RETURN END;
        l90pathFindingLayerInterface := (jcast90PathFindingLayerInterface(l90sourceGameLayer));
        IF jr90exc # NIL THEN RETURN END;
        jm90setTarget9019090hO9090cPathFindingLayerInterface(l90pathFindingLayerInterface, jcast90PathFindingLayerInterface(l90targetGameLayer));
        IF jr90exc # NIL THEN RETURN END;
END m90setTarget9049090pOOII90rV;


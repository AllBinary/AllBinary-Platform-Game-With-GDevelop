(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.behavior*)

(*jclass DestroyOutsideBehavior extends GDBehavior*)
TYPE
  DestroyOutsideBehavior* = POINTER TO DestroyOutsideBehaviorDesc;
  DestroyOutsideBehaviorDesc* = RECORD (GDBehaviorDesc)
    f90gdUtil*: Object;
  END;
VAR
  DestroyOutsideBehavior9090sinit: BOOLEAN;
PROCEDURE DestroyOutsideBehavior9090clinit*();
BEGIN
    IF DestroyOutsideBehavior9090sinit THEN RETURN END;
    DestroyOutsideBehavior9090sinit := TRUE;
    GDBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END DestroyOutsideBehavior9090clinit;
PROCEDURE DestroyOutsideBehavior9090initFields*(this: DestroyOutsideBehavior);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END DestroyOutsideBehavior9090initFields;
PROCEDURE DestroyOutsideBehavior9090init9009090p*(this: DestroyOutsideBehavior);
BEGIN
    GDBehavior9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    DestroyOutsideBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END DestroyOutsideBehavior9090init9009090p;
PROCEDURE DestroyOutsideBehavior9090new9009090p*(): Object;
  VAR this: DestroyOutsideBehavior;
BEGIN
    DestroyOutsideBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    DestroyOutsideBehavior9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END DestroyOutsideBehavior9090new9009090p;
(*jparams DestroyOutsideBehavior__m_process_3__pOIO_rZ BasicArrayList,_,Graphics*)
PROCEDURE (VAR this: DestroyOutsideBehaviorDesc) m90process9039090pOIO90rZ*(l90gameLayerList: Object; l90index: INTEGER; l90graphics: Object): BOOLEAN;
BEGIN
        RETURN DestroyOutsideBehavior9090u90process9049090hOIOI(this.jself, l90gameLayerList, l90index, l90graphics, 0);
    RETURN FALSE;
END m90process9039090pOIO90rZ;
(*jparams DestroyOutsideBehavior__m_process_4__pOIOD_rZ BasicArrayList,_,Graphics,_*)
PROCEDURE (VAR this: DestroyOutsideBehaviorDesc) m90process9049090pOIOD90rZ*(l90gameLayerList: Object; l90index: INTEGER; l90graphics: Object; l90border: LONGREAL): BOOLEAN;
BEGIN
        RETURN DestroyOutsideBehavior9090u90process9069090hOIODII(this.jself, l90gameLayerList, l90index, l90graphics, l90border, DestroyOutsideBehavior9090u90SceneWindowWidth9009090h(this.jself), DestroyOutsideBehavior9090u90SceneWindowHeight9009090h(this.jself));
    RETURN FALSE;
END m90process9049090pOIOD90rZ;
(*jparams DestroyOutsideBehavior__m_process_6__pOIODII_rZ BasicArrayList,_,Graphics,_,_,_*)
PROCEDURE (VAR this: DestroyOutsideBehaviorDesc) m90process9069090pOIODII90rZ*(l90gameLayerList: Object; l90index: INTEGER; l90graphics: Object; l90border: LONGREAL; l90sceneWidth: INTEGER; l90sceneHeight: INTEGER): BOOLEAN;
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
        IF (jr90d(jr90d(jgetf90xP9090cGDObject(l90gdObject))) > (jr90d(jr90d((l90sceneWidth + jm90Width9019090hO9090cGDObject(l90gdObject, l90graphics)))) + l90border)) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jr90d(jr90d(jgetf90yP9090cGDObject(l90gdObject))) > (jr90d(jr90d((l90sceneHeight + jm90Height9019090hO9090cGDObject(l90gdObject, l90graphics)))) + l90border)) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jr90d(jr90d((jgetf90yP9090cGDObject(l90gdObject) + jm90Height9019090hO9090cGDObject(l90gdObject, l90graphics)))) < (-l90border)) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jr90d(jr90d((jgetf90xP9090cGDObject(l90gdObject) + jm90Width9019090hO9090cGDObject(l90gdObject, l90graphics)))) < (-l90border)) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90process9069090pOIODII90rZ;
PROCEDURE (VAR this: DestroyOutsideBehaviorDesc) m90SceneWindowWidth9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90SceneWindowWidth9009090h9090cGDUtil(this.f90gdUtil);
    RETURN 0;
END m90SceneWindowWidth9009090p90rI;
PROCEDURE (VAR this: DestroyOutsideBehaviorDesc) m90SceneWindowHeight9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90SceneWindowHeight9009090h9090cGDUtil(this.f90gdUtil);
    RETURN 0;
END m90SceneWindowHeight9009090p90rI;


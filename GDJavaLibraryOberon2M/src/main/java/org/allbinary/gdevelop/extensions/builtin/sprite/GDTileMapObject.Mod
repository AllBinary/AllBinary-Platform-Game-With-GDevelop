(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDTileMapObject extends GDObject*)
TYPE
  GDTileMapObject* = POINTER TO GDTileMapObjectDesc;
  GDTileMapObjectDesc* = RECORD (GDObjectDesc)
    f90content*: Object;
  END;
VAR
  GDTileMapObject9090sinit: BOOLEAN;
PROCEDURE GDTileMapObject9090clinit*();
BEGIN
    IF GDTileMapObject9090sinit THEN RETURN END;
    GDTileMapObject9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTileMapObject9090clinit;
PROCEDURE GDTileMapObject9090initFields*(this: GDTileMapObject);
BEGIN
END GDTileMapObject9090initFields;
PROCEDURE GDTileMapObject9090init9029090pTO*(this: GDTileMapObject; l90type: Object; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
    l90contentJSONObject: Object;
BEGIN
        GDObject9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDTileMapObject9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90contentJSONObject := jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90CONTENT9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90content := GDContent9090new9019090hO(l90contentJSONObject);
        IF jr90exc # NIL THEN RETURN END;
END GDTileMapObject9090init9029090pTO;
PROCEDURE GDTileMapObject9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDTileMapObject;
BEGIN
    GDTileMapObject9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTileMapObject9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTileMapObject9090new9029090pTO;


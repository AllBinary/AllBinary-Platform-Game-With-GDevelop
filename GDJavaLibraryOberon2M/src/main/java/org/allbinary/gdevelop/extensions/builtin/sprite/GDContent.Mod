(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDContent extends Object*)
TYPE
  GDContent* = POINTER TO GDContentDesc;
  GDContentDesc* = RECORD (ObjectDesc)
    f90tilemapJsonFile*: Object;
    f90tilesetJsonFile*: Object;
    f90tilemapAtlasImage*: Object;
    f90displayMode*: Object;
    f90layerIndex*: INTEGER;
    f90levelIndex*: INTEGER;
    f90animationSpeedScale*: Object;
    f90animationFps*: Object;
    f90directionList*: Object;
  END;
VAR
  GDContent9090sinit: BOOLEAN;
PROCEDURE GDContent9090clinit*();
BEGIN
    IF GDContent9090sinit THEN RETURN END;
    GDContent9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDContent9090clinit;
PROCEDURE GDContent9090initFields*(this: GDContent);
BEGIN
    this.f90directionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDContent9090initFields;
PROCEDURE GDContent9090init9019090pO*(this: GDContent; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
    l90levelIndex: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDContent9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90tilemapJsonFile := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TILEMAP90JSON90FILE9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90tilesetJsonFile := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TILESET90JSON90FILE9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90tilemapAtlasImage := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TILEMAP90ATLAS90IMAGE9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90displayMode := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90DISPLAY90MODE9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90layerIndex := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90LAYER90INDEX9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90levelIndex := 0;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90LEVEL90INDEX9090cGDProjectStrings(l90projectStrings)) THEN
            l90levelIndex := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90LEVEL90INDEX9090cGDProjectStrings(l90projectStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90levelIndex := l90levelIndex;
        this.f90animationSpeedScale := Double9090s90valueOf9019090hD(jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90ANIMATION90SPEED90SCALE9090cGDProjectStrings(l90projectStrings)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90animationFps := Double9090s90valueOf9019090hD(jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90ANIMATION90FPS9090cGDProjectStrings(l90projectStrings)));
        IF jr90exc # NIL THEN RETURN END;
END GDContent9090init9019090pO;
PROCEDURE GDContent9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDContent;
BEGIN
    GDContent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDContent9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDContent9090new9019090pO;


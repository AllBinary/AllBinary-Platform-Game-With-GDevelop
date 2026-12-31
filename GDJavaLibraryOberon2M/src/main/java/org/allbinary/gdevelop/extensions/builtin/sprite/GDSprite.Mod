(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDSprite extends Object*)
TYPE
  GDSprite* = POINTER TO GDSpriteDesc;
  GDSpriteDesc* = RECORD (ObjectDesc)
    f90hasCustomCollisionMask*: BOOLEAN;
    f90imageAsString*: Object;
    f90pointList*: Object;
    f90originPoint*: Object;
    f90centerPoint*: Object;
    f90polygon2dList*: Object;
  END;
VAR
  GDSprite9090sinit: BOOLEAN;
PROCEDURE GDSprite9090clinit*();
BEGIN
    IF GDSprite9090sinit THEN RETURN END;
    GDSprite9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSprite9090clinit;
PROCEDURE GDSprite9090initFields*(this: GDSprite);
BEGIN
    this.f90pointList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90polygon2dList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSprite9090initFields;
PROCEDURE GDSprite9090init9019090pO*(this: GDSprite; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
    l90jsonArray: Object;
    l90size: INTEGER;
    l90index: INTEGER;
    l90polygon2dJSONArray: Object;
    l90size2: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSprite9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90hasCustomCollisionMask := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90HAS90CUSTOM90COLLISION90MASK9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90imageAsString := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90IMAGE9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90jsonArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90POINTS9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90jsonArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90pointList, GDPoint9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90jsonArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90originPoint := GDPoint9090new9019090hO(jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90ORIGIN90POINTS9090cGDProjectStrings(l90projectStrings)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90centerPoint := GDPoint9090new9019090hO(jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90CENTER90POINTS9090cGDProjectStrings(l90projectStrings)));
        IF jr90exc # NIL THEN RETURN END;
        l90polygon2dJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90CUSTOM90COLLISION90MASK9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size2 := jm90length9009090h9090cJSONArray(l90polygon2dJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size2) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90polygon2dList, GDPolygon2d9090new9019090hO(jm90getJSONArray9019090hI9090cJSONArray(l90polygon2dJSONArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDSprite9090init9019090pO;
PROCEDURE GDSprite9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDSprite;
BEGIN
    GDSprite9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSprite9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSprite9090new9019090pO;


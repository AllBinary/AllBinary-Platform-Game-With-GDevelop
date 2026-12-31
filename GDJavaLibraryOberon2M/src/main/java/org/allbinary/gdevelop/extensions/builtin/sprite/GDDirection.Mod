(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDDirection extends Object*)
TYPE
  GDDirection* = POINTER TO GDDirectionDesc;
  GDDirectionDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90looping*: BOOLEAN;
    f90timeBetweenFrames*: INTEGER;
    f90spriteList*: Object;
  END;
VAR
  GDDirection9090sinit: BOOLEAN;
PROCEDURE GDDirection9090clinit*();
BEGIN
    IF GDDirection9090sinit THEN RETURN END;
    GDDirection9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDDirection9090clinit;
PROCEDURE GDDirection9090initFields*(this: GDDirection);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90spriteList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDDirection9090initFields;
PROCEDURE GDDirection9090init9019090pO*(this: GDDirection; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
    l90jsonArray: Object;
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDDirection9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90looping := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90LOOPING9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90timeBetweenFrames := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90TIME90BETWEEN90FRAMES9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90jsonArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90SPRITES9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90jsonArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90spriteList, GDSprite9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90jsonArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDDirection9090init9019090pO;
PROCEDURE GDDirection9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDDirection;
BEGIN
    GDDirection9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDirection9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDirection9090new9019090pO;


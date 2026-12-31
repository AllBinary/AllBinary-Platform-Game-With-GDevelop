(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDSpriteObject extends GDObject*)
TYPE
  GDSpriteObject* = POINTER TO GDSpriteObjectDesc;
  GDSpriteObjectDesc* = RECORD (GDObjectDesc)
    f90animationList*: Object;
  END;
VAR
  GDSpriteObject9090sinit: BOOLEAN;
PROCEDURE GDSpriteObject9090clinit*();
BEGIN
    IF GDSpriteObject9090sinit THEN RETURN END;
    GDSpriteObject9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSpriteObject9090clinit;
PROCEDURE GDSpriteObject9090initFields*(this: GDSpriteObject);
BEGIN
    this.f90animationList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSpriteObject9090initFields;
PROCEDURE GDSpriteObject9090init9029090pTO*(this: GDSpriteObject; l90type: Object; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
    l90jsonArray: Object;
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        GDObject9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDSpriteObject9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90jsonArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90ANIMATIONS9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90jsonArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90animationList, GDAnimation9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90jsonArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDSpriteObject9090init9029090pTO;
PROCEDURE GDSpriteObject9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDSpriteObject;
BEGIN
    GDSpriteObject9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSpriteObject9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSpriteObject9090new9029090pTO;


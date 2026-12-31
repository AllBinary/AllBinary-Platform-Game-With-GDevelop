(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDAnimation extends Object*)
TYPE
  GDAnimation* = POINTER TO GDAnimationDesc;
  GDAnimationDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90useMultipleDirections*: BOOLEAN;
    f90directionList*: Object;
  END;
VAR
  GDAnimation9090sinit: BOOLEAN;
PROCEDURE GDAnimation9090clinit*();
BEGIN
    IF GDAnimation9090sinit THEN RETURN END;
    GDAnimation9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDAnimation9090clinit;
PROCEDURE GDAnimation9090initFields*(this: GDAnimation);
BEGIN
    this.f90directionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDAnimation9090initFields;
PROCEDURE GDAnimation9090init9019090pO*(this: GDAnimation; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
    l90jsonArray: Object;
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDAnimation9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90useMultipleDirections := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90USE90MULTIPLE90DIRECTIONS9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90jsonArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90DIRECTIONS9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90jsonArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90directionList, GDDirection9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90jsonArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDAnimation9090init9019090pO;
PROCEDURE GDAnimation9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDAnimation;
BEGIN
    GDAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAnimation9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAnimation9090new9019090pO;


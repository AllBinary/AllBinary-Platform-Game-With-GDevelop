(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDPolygon2d extends Object*)
TYPE
  GDPolygon2d* = POINTER TO GDPolygon2dDesc;
  GDPolygon2dDesc* = RECORD (ObjectDesc)
    f90pointList*: Object;
  END;
VAR
  GDPolygon2d9090sinit: BOOLEAN;
PROCEDURE GDPolygon2d9090clinit*();
BEGIN
    IF GDPolygon2d9090sinit THEN RETURN END;
    GDPolygon2d9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPolygon2d9090clinit;
PROCEDURE GDPolygon2d9090initFields*(this: GDPolygon2d);
BEGIN
    this.f90pointList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPolygon2d9090initFields;
PROCEDURE GDPolygon2d9090init9019090pO*(this: GDPolygon2d; l90jsonArray: Object);
  VAR
    l90pointFactory: Object;
    l90projectStrings: Object;
    l90size: INTEGER;
    l90jsonObject: Object;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPolygon2d9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90pointFactory := PointFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90jsonArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90jsonObject := jm90getJSONObject9019090hI9090cJSONArray(l90jsonArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90pointList, jm90createXY9029090hII9090cPointFactory(l90pointFactory, jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90X9090cGDProjectStrings(l90projectStrings)), jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90Y9090cGDProjectStrings(l90projectStrings))));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDPolygon2d9090init9019090pO;
PROCEDURE GDPolygon2d9090new9019090pO*(l90jsonArray: Object): Object;
  VAR this: GDPolygon2d;
BEGIN
    GDPolygon2d9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPolygon2d9090init9019090pO(this, l90jsonArray);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPolygon2d9090new9019090pO;


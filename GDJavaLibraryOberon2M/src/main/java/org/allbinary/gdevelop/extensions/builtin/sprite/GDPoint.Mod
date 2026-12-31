(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDPoint extends Object*)
TYPE
  GDPoint* = POINTER TO GDPointDesc;
  GDPointDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90name*: Object;
    f90automatic*: BOOLEAN;
    f90x*: INTEGER;
    f90y*: INTEGER;
  END;
VAR
  GDPoint9090sinit: BOOLEAN;
PROCEDURE GDPoint9090clinit*();
BEGIN
    IF GDPoint9090sinit THEN RETURN END;
    GDPoint9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPoint9090clinit;
PROCEDURE GDPoint9090initFields*(this: GDPoint);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPoint9090initFields;
PROCEDURE GDPoint9090init9019090pO*(this: GDPoint; l90jsonObject: Object);
  VAR
    l90projectStrings: Object;
    l90automatic: BOOLEAN;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPoint9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90projectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90automatic := FALSE;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90AUTOMATIC9090cGDProjectStrings(l90projectStrings)) THEN
            l90automatic := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90AUTOMATIC9090cGDProjectStrings(l90projectStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90automatic := l90automatic;
        this.f90x := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90X9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90y := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90Y9090cGDProjectStrings(l90projectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDPoint9090init9019090pO;
PROCEDURE GDPoint9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDPoint;
BEGIN
    GDPoint9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPoint9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPoint9090new9019090pO;


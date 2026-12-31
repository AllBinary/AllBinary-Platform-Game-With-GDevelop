(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDCamera extends Object*)
TYPE
  GDCamera* = POINTER TO GDCameraDesc;
  GDCameraDesc* = RECORD (ObjectDesc)
    f90defaultSize*: BOOLEAN;
    f90defaultViewport*: BOOLEAN;
    f90x1*: LONGREAL;
    f90y1*: LONGREAL;
    f90x2*: LONGREAL;
    f90y2*: LONGREAL;
    f90width*: LONGREAL;
    f90height*: LONGREAL;
  END;
VAR
  GDCamera9090sinit: BOOLEAN;
PROCEDURE GDCamera9090clinit*();
BEGIN
    IF GDCamera9090sinit THEN RETURN END;
    GDCamera9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCamera9090clinit;
PROCEDURE GDCamera9090initFields*(this: GDCamera);
BEGIN
END GDCamera9090initFields;
PROCEDURE GDCamera9090init9019090pO*(this: GDCamera; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDCamera9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90defaultSize := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90DEFAULT90SIZE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90defaultViewport := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90DEFAULT90VIEWPORT9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90WIDTH9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90HEIGHT9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90x1 := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90VIEWPORT90LEFT9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90y1 := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90VIEWPORT90TOP9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90x2 := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90VIEWPORT90RIGHT9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90y2 := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90VIEWPORT90BOTTOM9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDCamera9090init9019090pO;
PROCEDURE GDCamera9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDCamera;
BEGIN
    GDCamera9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCamera9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCamera9090new9019090pO;


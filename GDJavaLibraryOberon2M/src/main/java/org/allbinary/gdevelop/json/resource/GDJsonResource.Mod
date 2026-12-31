(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDJsonResource extends GDResource*)
TYPE
  GDJsonResource* = POINTER TO GDJsonResourceDesc;
  GDJsonResourceDesc* = RECORD (GDResourceDesc)
    f90disablePreload*: BOOLEAN;
  END;
VAR
  GDJsonResource9090sinit: BOOLEAN;
PROCEDURE GDJsonResource9090clinit*();
BEGIN
    IF GDJsonResource9090sinit THEN RETURN END;
    GDJsonResource9090sinit := TRUE;
    GDResource9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDJsonResource9090clinit;
PROCEDURE GDJsonResource9090initFields*(this: GDJsonResource);
BEGIN
END GDJsonResource9090initFields;
PROCEDURE GDJsonResource9090init9029090pTO*(this: GDJsonResource; l90kind: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
        GDResource9090init9029090hTO(this, l90kind, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDJsonResource9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90disablePreload := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90DISABLE90PRELOAD9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDJsonResource9090init9029090pTO;
PROCEDURE GDJsonResource9090new9029090pTO*(l90kind: Object; l90jsonObject: Object): Object;
  VAR this: GDJsonResource;
BEGIN
    GDJsonResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDJsonResource9090init9029090pTO(this, l90kind, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDJsonResource9090new9029090pTO;


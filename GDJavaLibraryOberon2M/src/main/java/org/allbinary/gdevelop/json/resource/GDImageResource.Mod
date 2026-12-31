(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDImageResource extends GDResource*)
TYPE
  GDImageResource* = POINTER TO GDImageResourceDesc;
  GDImageResourceDesc* = RECORD (GDResourceDesc)
    f90smooth*: BOOLEAN;
  END;
VAR
  GDImageResource9090sinit: BOOLEAN;
PROCEDURE GDImageResource9090clinit*();
BEGIN
    IF GDImageResource9090sinit THEN RETURN END;
    GDImageResource9090sinit := TRUE;
    GDResource9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDImageResource9090clinit;
PROCEDURE GDImageResource9090initFields*(this: GDImageResource);
BEGIN
END GDImageResource9090initFields;
PROCEDURE GDImageResource9090init9029090pTO*(this: GDImageResource; l90kind: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
        GDResource9090init9029090hTO(this, l90kind, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDImageResource9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90smooth := jm90optBoolean9029090hTZ9090cJSONObject(l90jsonObject, jgetf90SMOOTHED9090cGDProjectStrings(l90gdProjectStrings), FALSE);
        IF jr90exc # NIL THEN RETURN END;
END GDImageResource9090init9029090pTO;
PROCEDURE GDImageResource9090new9029090pTO*(l90kind: Object; l90jsonObject: Object): Object;
  VAR this: GDImageResource;
BEGIN
    GDImageResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDImageResource9090init9029090pTO(this, l90kind, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDImageResource9090new9029090pTO;


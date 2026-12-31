(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDAudioResource extends GDResource*)
TYPE
  GDAudioResource* = POINTER TO GDAudioResourceDesc;
  GDAudioResourceDesc* = RECORD (GDResourceDesc)
    f90preloadAsSound*: BOOLEAN;
    f90preloadAsMusic*: BOOLEAN;
  END;
VAR
  GDAudioResource9090sinit: BOOLEAN;
PROCEDURE GDAudioResource9090clinit*();
BEGIN
    IF GDAudioResource9090sinit THEN RETURN END;
    GDAudioResource9090sinit := TRUE;
    GDResource9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDAudioResource9090clinit;
PROCEDURE GDAudioResource9090initFields*(this: GDAudioResource);
BEGIN
END GDAudioResource9090initFields;
PROCEDURE GDAudioResource9090init9029090pTO*(this: GDAudioResource; l90kind: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
        GDResource9090init9029090hTO(this, l90kind, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDAudioResource9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90preloadAsSound := (jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90PRELOAD90AS90SOUND9090cGDProjectStrings(l90gdProjectStrings)) & jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90PRELOAD90AS90SOUND9090cGDProjectStrings(l90gdProjectStrings)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90preloadAsMusic := (jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90PRELOAD90AS90MUSIC9090cGDProjectStrings(l90gdProjectStrings)) & jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90PRELOAD90AS90MUSIC9090cGDProjectStrings(l90gdProjectStrings)));
        IF jr90exc # NIL THEN RETURN END;
END GDAudioResource9090init9029090pTO;
PROCEDURE GDAudioResource9090new9029090pTO*(l90kind: Object; l90jsonObject: Object): Object;
  VAR this: GDAudioResource;
BEGIN
    GDAudioResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAudioResource9090init9029090pTO(this, l90kind, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAudioResource9090new9029090pTO;


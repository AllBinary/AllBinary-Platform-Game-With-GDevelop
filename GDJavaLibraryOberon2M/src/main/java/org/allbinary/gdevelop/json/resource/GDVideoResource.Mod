(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDVideoResource extends GDResource*)
TYPE
  GDVideoResource* = POINTER TO GDVideoResourceDesc;
  GDVideoResourceDesc* = RECORD (GDResourceDesc)
  END;
VAR
  GDVideoResource9090sinit: BOOLEAN;
PROCEDURE GDVideoResource9090clinit*();
BEGIN
    IF GDVideoResource9090sinit THEN RETURN END;
    GDVideoResource9090sinit := TRUE;
    GDResource9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDVideoResource9090clinit;
PROCEDURE GDVideoResource9090initFields*(this: GDVideoResource);
BEGIN
END GDVideoResource9090initFields;
PROCEDURE GDVideoResource9090init9029090pTO*(this: GDVideoResource; l90kind: Object; l90jsonObject: Object);
BEGIN
        GDResource9090init9029090hTO(this, l90kind, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDVideoResource9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDVideoResource9090init9029090pTO;
PROCEDURE GDVideoResource9090new9029090pTO*(l90kind: Object; l90jsonObject: Object): Object;
  VAR this: GDVideoResource;
BEGIN
    GDVideoResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDVideoResource9090init9029090pTO(this, l90kind, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDVideoResource9090new9029090pTO;


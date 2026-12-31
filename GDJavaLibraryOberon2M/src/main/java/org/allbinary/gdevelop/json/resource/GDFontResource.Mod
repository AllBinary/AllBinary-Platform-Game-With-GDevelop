(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDFontResource extends GDResource*)
TYPE
  GDFontResource* = POINTER TO GDFontResourceDesc;
  GDFontResourceDesc* = RECORD (GDResourceDesc)
  END;
VAR
  GDFontResource9090sinit: BOOLEAN;
PROCEDURE GDFontResource9090clinit*();
BEGIN
    IF GDFontResource9090sinit THEN RETURN END;
    GDFontResource9090sinit := TRUE;
    GDResource9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDFontResource9090clinit;
PROCEDURE GDFontResource9090initFields*(this: GDFontResource);
BEGIN
END GDFontResource9090initFields;
PROCEDURE GDFontResource9090init9029090pTO*(this: GDFontResource; l90kind: Object; l90jsonObject: Object);
BEGIN
        GDResource9090init9029090hTO(this, l90kind, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDFontResource9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDFontResource9090init9029090pTO;
PROCEDURE GDFontResource9090new9029090pTO*(l90kind: Object; l90jsonObject: Object): Object;
  VAR this: GDFontResource;
BEGIN
    GDFontResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFontResource9090init9029090pTO(this, l90kind, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFontResource9090new9029090pTO;


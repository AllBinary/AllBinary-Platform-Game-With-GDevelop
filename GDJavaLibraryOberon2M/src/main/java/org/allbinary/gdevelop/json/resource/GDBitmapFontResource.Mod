(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDBitmapFontResource extends GDResource*)
TYPE
  GDBitmapFontResource* = POINTER TO GDBitmapFontResourceDesc;
  GDBitmapFontResourceDesc* = RECORD (GDResourceDesc)
  END;
VAR
  GDBitmapFontResource9090sinit: BOOLEAN;
PROCEDURE GDBitmapFontResource9090clinit*();
BEGIN
    IF GDBitmapFontResource9090sinit THEN RETURN END;
    GDBitmapFontResource9090sinit := TRUE;
    GDResource9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDBitmapFontResource9090clinit;
PROCEDURE GDBitmapFontResource9090initFields*(this: GDBitmapFontResource);
BEGIN
END GDBitmapFontResource9090initFields;
PROCEDURE GDBitmapFontResource9090init9029090pTO*(this: GDBitmapFontResource; l90kind: Object; l90jsonObject: Object);
BEGIN
        GDResource9090init9029090hTO(this, l90kind, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDBitmapFontResource9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDBitmapFontResource9090init9029090pTO;
PROCEDURE GDBitmapFontResource9090new9029090pTO*(l90kind: Object; l90jsonObject: Object): Object;
  VAR this: GDBitmapFontResource;
BEGIN
    GDBitmapFontResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBitmapFontResource9090init9029090pTO(this, l90kind, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBitmapFontResource9090new9029090pTO;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDPlatforms extends Object*)
TYPE
  GDPlatforms* = POINTER TO GDPlatformsDesc;
  GDPlatformsDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDPlatforms9090sinit: BOOLEAN;
PROCEDURE GDPlatforms9090clinit*();
BEGIN
    IF GDPlatforms9090sinit THEN RETURN END;
    GDPlatforms9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPlatforms9090clinit;
PROCEDURE GDPlatforms9090initFields*(this: GDPlatforms);
BEGIN
END GDPlatforms9090initFields;
PROCEDURE GDPlatforms9090init9009090p*(this: GDPlatforms);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPlatforms9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPlatforms9090init9009090p;
PROCEDURE GDPlatforms9090new9009090p*(): Object;
  VAR this: GDPlatforms;
BEGIN
    GDPlatforms9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPlatforms9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPlatforms9090new9009090p;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDExternalEvents extends Object*)
TYPE
  GDExternalEvents* = POINTER TO GDExternalEventsDesc;
  GDExternalEventsDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDExternalEvents9090sinit: BOOLEAN;
PROCEDURE GDExternalEvents9090clinit*();
BEGIN
    IF GDExternalEvents9090sinit THEN RETURN END;
    GDExternalEvents9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExternalEvents9090clinit;
PROCEDURE GDExternalEvents9090initFields*(this: GDExternalEvents);
BEGIN
END GDExternalEvents9090initFields;
PROCEDURE GDExternalEvents9090init9009090p*(this: GDExternalEvents);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDExternalEvents9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDExternalEvents9090init9009090p;
PROCEDURE GDExternalEvents9090new9009090p*(): Object;
  VAR this: GDExternalEvents;
BEGIN
    GDExternalEvents9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExternalEvents9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExternalEvents9090new9009090p;


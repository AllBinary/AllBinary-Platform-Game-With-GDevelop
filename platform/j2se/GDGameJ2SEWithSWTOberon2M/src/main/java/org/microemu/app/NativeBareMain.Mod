(* Generated Code Do Not Modify *)
(*jpackage org.microemu.app*)

(*jclass NativeBareMain extends Object*)
TYPE
  NativeBareMain* = POINTER TO NativeBareMainDesc;
  NativeBareMainDesc* = RECORD (ObjectDesc)
  END;
VAR
  NativeBareMain9090sinit: BOOLEAN;
PROCEDURE NativeBareMain9090clinit*();
BEGIN
    IF NativeBareMain9090sinit THEN RETURN END;
    NativeBareMain9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END NativeBareMain9090clinit;
PROCEDURE NativeBareMain9090initFields*(this: NativeBareMain);
BEGIN
END NativeBareMain9090initFields;
PROCEDURE NativeBareMain9090init9009090p*(this: NativeBareMain);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    NativeBareMain9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END NativeBareMain9090init9009090p;
PROCEDURE NativeBareMain9090new9009090p*(): Object;
  VAR this: NativeBareMain;
BEGIN
    NativeBareMain9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    NativeBareMain9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END NativeBareMain9090new9009090p;
PROCEDURE NativeBareMain9090s90main9019090pAT*(l90args: JObjArray);
BEGIN
    NativeBareMain9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        BareMain9090s90main29079090hATTTIIZZ(l90args, jr90str("GDGameDesktopMIDlet"), jr90str("/gd_icon.ico"), 1280, 720, FALSE, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END NativeBareMain9090s90main9019090pAT;


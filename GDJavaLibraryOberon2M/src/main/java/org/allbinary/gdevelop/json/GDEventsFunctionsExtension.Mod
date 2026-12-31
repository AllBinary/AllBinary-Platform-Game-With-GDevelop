(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDEventsFunctionsExtension extends Object*)
TYPE
  GDEventsFunctionsExtension* = POINTER TO GDEventsFunctionsExtensionDesc;
  GDEventsFunctionsExtensionDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDEventsFunctionsExtension9090sinit: BOOLEAN;
PROCEDURE GDEventsFunctionsExtension9090clinit*();
BEGIN
    IF GDEventsFunctionsExtension9090sinit THEN RETURN END;
    GDEventsFunctionsExtension9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDEventsFunctionsExtension9090clinit;
PROCEDURE GDEventsFunctionsExtension9090initFields*(this: GDEventsFunctionsExtension);
BEGIN
END GDEventsFunctionsExtension9090initFields;
PROCEDURE GDEventsFunctionsExtension9090init9009090p*(this: GDEventsFunctionsExtension);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEventsFunctionsExtension9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDEventsFunctionsExtension9090init9009090p;
PROCEDURE GDEventsFunctionsExtension9090new9009090p*(): Object;
  VAR this: GDEventsFunctionsExtension;
BEGIN
    GDEventsFunctionsExtension9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEventsFunctionsExtension9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEventsFunctionsExtension9090new9009090p;


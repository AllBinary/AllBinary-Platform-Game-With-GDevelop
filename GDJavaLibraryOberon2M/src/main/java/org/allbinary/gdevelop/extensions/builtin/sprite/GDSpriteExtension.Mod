(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.sprite*)

(*jclass GDSpriteExtension extends Object*)
TYPE
  GDSpriteExtension* = POINTER TO GDSpriteExtensionDesc;
  GDSpriteExtensionDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDSpriteExtension9090sinit: BOOLEAN;
PROCEDURE GDSpriteExtension9090clinit*();
BEGIN
    IF GDSpriteExtension9090sinit THEN RETURN END;
    GDSpriteExtension9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSpriteExtension9090clinit;
PROCEDURE GDSpriteExtension9090initFields*(this: GDSpriteExtension);
BEGIN
END GDSpriteExtension9090initFields;
PROCEDURE GDSpriteExtension9090init9009090p*(this: GDSpriteExtension);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSpriteExtension9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSpriteExtension9090init9009090p;
PROCEDURE GDSpriteExtension9090new9009090p*(): Object;
  VAR this: GDSpriteExtension;
BEGIN
    GDSpriteExtension9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSpriteExtension9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSpriteExtension9090new9009090p;


(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDExtensionSound extends CompositeSound*)
TYPE
  GDExtensionSound* = POINTER TO GDExtensionSoundDesc;
  GDExtensionSoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDExtensionSound9090sinit: BOOLEAN;
PROCEDURE GDExtensionSound9090clinit*();
BEGIN
    IF GDExtensionSound9090sinit THEN RETURN END;
    GDExtensionSound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExtensionSound9090clinit;
PROCEDURE GDExtensionSound9090initFields*(this: GDExtensionSound);
BEGIN
END GDExtensionSound9090initFields;
PROCEDURE GDExtensionSound9090init9019090pT*(this: GDExtensionSound; l90fileName: Object);
BEGIN
        CompositeSound9090init9019090hT(this, jr90concat(jr90str("resource:/wav/"), l90fileName));
        IF jr90exc # NIL THEN RETURN END;
        GDExtensionSound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDExtensionSound9090init9019090pT;
PROCEDURE GDExtensionSound9090new9019090pT*(l90fileName: Object): Object;
  VAR this: GDExtensionSound;
BEGIN
    GDExtensionSound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExtensionSound9090init9019090pT(this, l90fileName);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExtensionSound9090new9019090pT;


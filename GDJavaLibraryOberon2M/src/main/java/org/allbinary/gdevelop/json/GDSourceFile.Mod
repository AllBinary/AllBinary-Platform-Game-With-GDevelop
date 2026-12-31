(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDSourceFile extends Object*)
TYPE
  GDSourceFile* = POINTER TO GDSourceFileDesc;
  GDSourceFileDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDSourceFile9090sinit: BOOLEAN;
PROCEDURE GDSourceFile9090clinit*();
BEGIN
    IF GDSourceFile9090sinit THEN RETURN END;
    GDSourceFile9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSourceFile9090clinit;
PROCEDURE GDSourceFile9090initFields*(this: GDSourceFile);
BEGIN
END GDSourceFile9090initFields;
PROCEDURE GDSourceFile9090init9009090p*(this: GDSourceFile);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSourceFile9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSourceFile9090init9009090p;
PROCEDURE GDSourceFile9090new9009090p*(): Object;
  VAR this: GDSourceFile;
BEGIN
    GDSourceFile9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSourceFile9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSourceFile9090new9009090p;


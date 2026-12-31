(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.configuration.persistance*)

(*jclass GDStructure extends Object*)
TYPE
  GDStructure* = POINTER TO GDStructureDesc;
  GDStructureDesc* = RECORD (ObjectDesc)
    f90Size*: INTEGER;
  END;
VAR
  GDStructure9090sinit: BOOLEAN;
  GDStructure9090sv90instance*: Object;
PROCEDURE GDStructure9090sget90instance*(): Object; BEGIN GDStructure9090clinit(); RETURN GDStructure9090sv90instance END GDStructure9090sget90instance;
PROCEDURE GDStructure9090sset90instance*(v: Object): Object; BEGIN GDStructure9090clinit(); GDStructure9090sv90instance := v; RETURN v END GDStructure9090sset90instance;
PROCEDURE GDStructure9090clinit*();
BEGIN
    IF GDStructure9090sinit THEN RETURN END;
    GDStructure9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDStructure9090sv90instance := GDStructure9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDStructure9090clinit;
PROCEDURE GDStructure9090initFields*(this: GDStructure);
BEGIN
    this.f90Size := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDStructure9090initFields;
PROCEDURE GDStructure9090init9009090p*(this: GDStructure);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDStructure9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDStructure9090init9009090p;
PROCEDURE GDStructure9090new9009090p*(): Object;
  VAR this: GDStructure;
BEGIN
    GDStructure9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDStructure9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDStructure9090new9009090p;
PROCEDURE GDStructure9090s90getInstance9009090p*(): Object;
BEGIN
    GDStructure9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDStructure9090sget90instance();
    RETURN NIL;
END GDStructure9090s90getInstance9009090p;
PROCEDURE (VAR this: GDStructureDesc) m90getJSONType9009090p90rI*(): INTEGER;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90getJSONType9009090p90rI;
PROCEDURE (VAR this: GDStructureDesc) m90toJSONAsString9009090p90rT*(): Object;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90toJSONAsString9009090p90rT;


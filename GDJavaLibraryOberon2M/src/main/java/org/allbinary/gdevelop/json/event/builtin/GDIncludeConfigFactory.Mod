(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDIncludeConfigFactory extends Object*)
TYPE
  GDIncludeConfigFactory* = POINTER TO GDIncludeConfigFactoryDesc;
  GDIncludeConfigFactoryDesc* = RECORD (ObjectDesc)
    f90INCLUDE90ALL*: INTEGER;
    f90INCLUDE90EVENTS90GROUP*: INTEGER;
  END;
VAR
  GDIncludeConfigFactory9090sinit: BOOLEAN;
  GDIncludeConfigFactory9090sv90instance*: Object;
PROCEDURE GDIncludeConfigFactory9090sget90instance*(): Object; BEGIN GDIncludeConfigFactory9090clinit(); RETURN GDIncludeConfigFactory9090sv90instance END GDIncludeConfigFactory9090sget90instance;
PROCEDURE GDIncludeConfigFactory9090sset90instance*(v: Object): Object; BEGIN GDIncludeConfigFactory9090clinit(); GDIncludeConfigFactory9090sv90instance := v; RETURN v END GDIncludeConfigFactory9090sset90instance;
PROCEDURE GDIncludeConfigFactory9090clinit*();
BEGIN
    IF GDIncludeConfigFactory9090sinit THEN RETURN END;
    GDIncludeConfigFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDIncludeConfigFactory9090sv90instance := GDIncludeConfigFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDIncludeConfigFactory9090clinit;
PROCEDURE GDIncludeConfigFactory9090initFields*(this: GDIncludeConfigFactory);
BEGIN
    this.f90INCLUDE90ALL := 0;
    this.f90INCLUDE90EVENTS90GROUP := 1;
END GDIncludeConfigFactory9090initFields;
PROCEDURE GDIncludeConfigFactory9090init9009090p*(this: GDIncludeConfigFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDIncludeConfigFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDIncludeConfigFactory9090init9009090p;
PROCEDURE GDIncludeConfigFactory9090new9009090p*(): Object;
  VAR this: GDIncludeConfigFactory;
BEGIN
    GDIncludeConfigFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDIncludeConfigFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDIncludeConfigFactory9090new9009090p;
PROCEDURE GDIncludeConfigFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDIncludeConfigFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDIncludeConfigFactory9090sget90instance();
    RETURN NIL;
END GDIncludeConfigFactory9090s90getInstance9009090p;


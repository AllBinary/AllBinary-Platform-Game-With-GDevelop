(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDStrings extends Object*)
TYPE
  GDStrings* = POINTER TO GDStringsDesc;
  GDStringsDesc* = RECORD (ObjectDesc)
    f90CANVAS90NEW*: Object;
    f90SCENE90NEW*: Object;
    f90LONG90RUNNING90WHILE90LOOP*: Object;
  END;
VAR
  GDStrings9090sinit: BOOLEAN;
  GDStrings9090sv90instance*: Object;
PROCEDURE GDStrings9090sget90instance*(): Object; BEGIN GDStrings9090clinit(); RETURN GDStrings9090sv90instance END GDStrings9090sget90instance;
PROCEDURE GDStrings9090sset90instance*(v: Object): Object; BEGIN GDStrings9090clinit(); GDStrings9090sv90instance := v; RETURN v END GDStrings9090sset90instance;
PROCEDURE GDStrings9090clinit*();
BEGIN
    IF GDStrings9090sinit THEN RETURN END;
    GDStrings9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDStrings9090sv90instance := GDStrings9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDStrings9090clinit;
PROCEDURE GDStrings9090initFields*(this: GDStrings);
BEGIN
    this.f90CANVAS90NEW := jr90str("Canvas is to new to process this action: ");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCENE90NEW := jr90str("Scene is to new to process this action: ");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LONG90RUNNING90WHILE90LOOP := jr90str(" Long Running While Loop: ");
    IF jr90exc # NIL THEN RETURN END;
END GDStrings9090initFields;
PROCEDURE GDStrings9090init9009090p*(this: GDStrings);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDStrings9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDStrings9090init9009090p;
PROCEDURE GDStrings9090new9009090p*(): Object;
  VAR this: GDStrings;
BEGIN
    GDStrings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDStrings9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDStrings9090new9009090p;
PROCEDURE GDStrings9090s90getInstance9009090p*(): Object;
BEGIN
    GDStrings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDStrings9090sget90instance();
    RETURN NIL;
END GDStrings9090s90getInstance9009090p;


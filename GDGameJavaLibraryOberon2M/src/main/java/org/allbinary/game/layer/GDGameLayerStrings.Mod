(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDGameLayerStrings extends Object*)
TYPE
  GDGameLayerStrings* = POINTER TO GDGameLayerStringsDesc;
  GDGameLayerStringsDesc* = RECORD (ObjectDesc)
    f90ADD90FORCE90AL*: Object;
    f90LENGTH*: Object;
    f90MULTIPLE90TIMES*: Object;
  END;
VAR
  GDGameLayerStrings9090sinit: BOOLEAN;
  GDGameLayerStrings9090sv90instance*: Object;
PROCEDURE GDGameLayerStrings9090sget90instance*(): Object; BEGIN GDGameLayerStrings9090clinit(); RETURN GDGameLayerStrings9090sv90instance END GDGameLayerStrings9090sget90instance;
PROCEDURE GDGameLayerStrings9090sset90instance*(v: Object): Object; BEGIN GDGameLayerStrings9090clinit(); GDGameLayerStrings9090sv90instance := v; RETURN v END GDGameLayerStrings9090sset90instance;
PROCEDURE GDGameLayerStrings9090clinit*();
BEGIN
    IF GDGameLayerStrings9090sinit THEN RETURN END;
    GDGameLayerStrings9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayerStrings9090sv90instance := GDGameLayerStrings9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameLayerStrings9090clinit;
PROCEDURE GDGameLayerStrings9090initFields*(this: GDGameLayerStrings);
BEGIN
    this.f90ADD90FORCE90AL := jr90str("AddForceUsingPolarCoordinates");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LENGTH := jr90str("length: ");
    IF jr90exc # NIL THEN RETURN END;
    this.f90MULTIPLE90TIMES := jr90str("Attempting to add to cache more than 1 time: ");
    IF jr90exc # NIL THEN RETURN END;
END GDGameLayerStrings9090initFields;
PROCEDURE GDGameLayerStrings9090init9009090p*(this: GDGameLayerStrings);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameLayerStrings9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameLayerStrings9090init9009090p;
PROCEDURE GDGameLayerStrings9090new9009090p*(): Object;
  VAR this: GDGameLayerStrings;
BEGIN
    GDGameLayerStrings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameLayerStrings9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameLayerStrings9090new9009090p;
PROCEDURE GDGameLayerStrings9090s90getInstance9009090p*(): Object;
BEGIN
    GDGameLayerStrings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameLayerStrings9090sget90instance();
    RETURN NIL;
END GDGameLayerStrings9090s90getInstance9009090p;


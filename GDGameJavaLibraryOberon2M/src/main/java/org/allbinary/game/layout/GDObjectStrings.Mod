(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDObjectStrings extends Object*)
TYPE
  GDObjectStrings* = POINTER TO GDObjectStringsDesc;
  GDObjectStringsDesc* = RECORD (ObjectDesc)
    f90GDOBJECT*: Object;
    f90NAME*: Object;
    f90GD90GAME90LAYER90WAS90NULL*: Object;
    f90CALLING90GDNODE*: Object;
  END;
VAR
  GDObjectStrings9090sinit: BOOLEAN;
  GDObjectStrings9090sv90instance*: Object;
PROCEDURE GDObjectStrings9090sget90instance*(): Object; BEGIN GDObjectStrings9090clinit(); RETURN GDObjectStrings9090sv90instance END GDObjectStrings9090sget90instance;
PROCEDURE GDObjectStrings9090sset90instance*(v: Object): Object; BEGIN GDObjectStrings9090clinit(); GDObjectStrings9090sv90instance := v; RETURN v END GDObjectStrings9090sset90instance;
PROCEDURE GDObjectStrings9090clinit*();
BEGIN
    IF GDObjectStrings9090sinit THEN RETURN END;
    GDObjectStrings9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDObjectStrings9090sv90instance := GDObjectStrings9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDObjectStrings9090clinit;
PROCEDURE GDObjectStrings9090initFields*(this: GDObjectStrings);
BEGIN
    this.f90GDOBJECT := jr90str("GDObject");
    IF jr90exc # NIL THEN RETURN END;
    this.f90NAME := jr90str("name");
    IF jr90exc # NIL THEN RETURN END;
    this.f90GD90GAME90LAYER90WAS90NULL := jr90str("GDGameLayer was null");
    IF jr90exc # NIL THEN RETURN END;
    this.f90CALLING90GDNODE := jr90str(" calling GDNode: ");
    IF jr90exc # NIL THEN RETURN END;
END GDObjectStrings9090initFields;
PROCEDURE GDObjectStrings9090init9009090p*(this: GDObjectStrings);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDObjectStrings9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDObjectStrings9090init9009090p;
PROCEDURE GDObjectStrings9090new9009090p*(): Object;
  VAR this: GDObjectStrings;
BEGIN
    GDObjectStrings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDObjectStrings9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDObjectStrings9090new9009090p;
PROCEDURE GDObjectStrings9090s90getInstance9009090p*(): Object;
BEGIN
    GDObjectStrings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDObjectStrings9090sget90instance();
    RETURN NIL;
END GDObjectStrings9090s90getInstance9009090p;


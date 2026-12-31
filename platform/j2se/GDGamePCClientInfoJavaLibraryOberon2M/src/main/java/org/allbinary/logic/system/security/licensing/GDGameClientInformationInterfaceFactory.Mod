(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.logic.system.security.licensing*)

(*jclass GDGameClientInformationInterfaceFactory extends ClientInformationFactory*)
TYPE
  GDGameClientInformationInterfaceFactory* = POINTER TO GDGameClientInformationInterfaceFactoryDesc;
  GDGameClientInformationInterfaceFactoryDesc* = RECORD (ClientInformationFactoryDesc)
  END;
VAR
  GDGameClientInformationInterfaceFactory9090sinit: BOOLEAN;
  GDGameClientInformationInterfaceFactory9090sv90instance*: Object;
PROCEDURE GDGameClientInformationInterfaceFactory9090sget90instance*(): Object; BEGIN GDGameClientInformationInterfaceFactory9090clinit(); RETURN GDGameClientInformationInterfaceFactory9090sv90instance END GDGameClientInformationInterfaceFactory9090sget90instance;
PROCEDURE GDGameClientInformationInterfaceFactory9090sset90instance*(v: Object): Object; BEGIN GDGameClientInformationInterfaceFactory9090clinit(); GDGameClientInformationInterfaceFactory9090sv90instance := v; RETURN v END GDGameClientInformationInterfaceFactory9090sset90instance;
PROCEDURE GDGameClientInformationInterfaceFactory9090clinit*();
BEGIN
    IF GDGameClientInformationInterfaceFactory9090sinit THEN RETURN END;
    GDGameClientInformationInterfaceFactory9090sinit := TRUE;
    ClientInformationFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameClientInformationInterfaceFactory9090sv90instance := GDGameClientInformationInterfaceFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameClientInformationInterfaceFactory9090clinit;
PROCEDURE GDGameClientInformationInterfaceFactory9090initFields*(this: GDGameClientInformationInterfaceFactory);
BEGIN
END GDGameClientInformationInterfaceFactory9090initFields;
PROCEDURE GDGameClientInformationInterfaceFactory9090init9009090p*(this: GDGameClientInformationInterfaceFactory);
BEGIN
    ClientInformationFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameClientInformationInterfaceFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameClientInformationInterfaceFactory9090init9009090p;
PROCEDURE GDGameClientInformationInterfaceFactory9090new9009090p*(): Object;
  VAR this: GDGameClientInformationInterfaceFactory;
BEGIN
    GDGameClientInformationInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameClientInformationInterfaceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameClientInformationInterfaceFactory9090new9009090p;
PROCEDURE GDGameClientInformationInterfaceFactory9090s90getFactoryInstance9009090p*(): Object;
BEGIN
    GDGameClientInformationInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameClientInformationInterfaceFactory9090sget90instance();
    RETURN NIL;
END GDGameClientInformationInterfaceFactory9090s90getFactoryInstance9009090p;
PROCEDURE (VAR this: GDGameClientInformationInterfaceFactoryDesc) m90getInstance9009090p90rO*(): Object;
BEGIN
        RETURN GDGamePCClientInformation9090sget90instance();
    RETURN NIL;
END m90getInstance9009090p90rO;


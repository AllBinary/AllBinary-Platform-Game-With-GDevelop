(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.logic.system.security.licensing*)

(*jclass GDGamePCClientInformation extends AbeClientInformation*)
TYPE
  GDGamePCClientInformation* = POINTER TO GDGamePCClientInformationDesc;
  GDGamePCClientInformationDesc* = RECORD (AbeClientInformationDesc)
  END;
VAR
  GDGamePCClientInformation9090sinit: BOOLEAN;
  GDGamePCClientInformation9090sv90instance*: Object;
  GDGamePCClientInformation9090sv90PC90DESC*: Object;
PROCEDURE GDGamePCClientInformation9090sget90instance*(): Object; BEGIN GDGamePCClientInformation9090clinit(); RETURN GDGamePCClientInformation9090sv90instance END GDGamePCClientInformation9090sget90instance;
PROCEDURE GDGamePCClientInformation9090sset90instance*(v: Object): Object; BEGIN GDGamePCClientInformation9090clinit(); GDGamePCClientInformation9090sv90instance := v; RETURN v END GDGamePCClientInformation9090sset90instance;
PROCEDURE GDGamePCClientInformation9090sget90PC90DESC*(): Object; BEGIN GDGamePCClientInformation9090clinit(); RETURN GDGamePCClientInformation9090sv90PC90DESC END GDGamePCClientInformation9090sget90PC90DESC;
PROCEDURE GDGamePCClientInformation9090sset90PC90DESC*(v: Object): Object; BEGIN GDGamePCClientInformation9090clinit(); GDGamePCClientInformation9090sv90PC90DESC := v; RETURN v END GDGamePCClientInformation9090sset90PC90DESC;
PROCEDURE GDGamePCClientInformation9090clinit*();
BEGIN
    IF GDGamePCClientInformation9090sinit THEN RETURN END;
    GDGamePCClientInformation9090sinit := TRUE;
    AbeClientInformation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGamePCClientInformation9090sv90instance := GDGamePCClientInformation9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDGamePCClientInformation9090sv90PC90DESC := jr90str("PC");
    IF jr90exc # NIL THEN RETURN END;
END GDGamePCClientInformation9090clinit;
PROCEDURE GDGamePCClientInformation9090initFields*(this: GDGamePCClientInformation);
BEGIN
END GDGamePCClientInformation9090initFields;
PROCEDURE GDGamePCClientInformation9090init9009090p*(this: GDGamePCClientInformation);
BEGIN
        AbeClientInformation9090init9049090hTTTT(this, jr90concat(jm90getName9009090h9090cSoftwareInformation(GDGameSoftwareInfo9090s90getInstance9009090h()), GDGamePCClientInformation9090sget90PC90DESC()), jm90getVersion9009090h9090cSoftwareInformation(GDGameSoftwareInfo9090s90getInstance9009090h()), jr90concat(jr90concat(jr90concat(jm90getName9009090h9090cSoftwareInformation(GDGameSoftwareInfo9090s90getInstance9009090h()), GDGamePCClientInformation9090sget90PC90DESC()), jgetf90SPACE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), jm90getVersion9009090h9090cSoftwareInformation(GDGameSoftwareInfo9090s90getInstance9009090h())), jm90toShortString9009090h9090cSoftwareInformation(GDGameSoftwareInfo9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGamePCClientInformation9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGamePCClientInformation9090init9009090p;
PROCEDURE GDGamePCClientInformation9090new9009090p*(): Object;
  VAR this: GDGamePCClientInformation;
BEGIN
    GDGamePCClientInformation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGamePCClientInformation9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGamePCClientInformation9090new9009090p;


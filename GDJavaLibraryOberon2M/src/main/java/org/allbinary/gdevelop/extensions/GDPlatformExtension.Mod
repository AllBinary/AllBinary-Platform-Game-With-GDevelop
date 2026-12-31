(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions*)

(*jclass GDPlatformExtension extends GDBehaviorMetadata*)
TYPE
  GDPlatformExtension* = POINTER TO GDPlatformExtensionDesc;
  GDPlatformExtensionDesc* = RECORD (GDBehaviorMetadataDesc)
    f90NAMESPACE90SEP*: Object;
  END;
VAR
  GDPlatformExtension9090sinit: BOOLEAN;
  GDPlatformExtension9090sv90instance*: Object;
PROCEDURE GDPlatformExtension9090sget90instance*(): Object; BEGIN GDPlatformExtension9090clinit(); RETURN GDPlatformExtension9090sv90instance END GDPlatformExtension9090sget90instance;
PROCEDURE GDPlatformExtension9090sset90instance*(v: Object): Object; BEGIN GDPlatformExtension9090clinit(); GDPlatformExtension9090sv90instance := v; RETURN v END GDPlatformExtension9090sset90instance;
PROCEDURE GDPlatformExtension9090clinit*();
BEGIN
    IF GDPlatformExtension9090sinit THEN RETURN END;
    GDPlatformExtension9090sinit := TRUE;
    GDBehaviorMetadata9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDPlatformExtension9090sv90instance := GDPlatformExtension9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformExtension9090clinit;
PROCEDURE GDPlatformExtension9090initFields*(this: GDPlatformExtension);
BEGIN
    this.f90NAMESPACE90SEP := jr90str("::");
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformExtension9090initFields;
PROCEDURE GDPlatformExtension9090s90getInstance9009090p*(): Object;
BEGIN
    GDPlatformExtension9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDPlatformExtension9090sget90instance();
    RETURN NIL;
END GDPlatformExtension9090s90getInstance9009090p;
PROCEDURE GDPlatformExtension9090init9009090p*(this: GDPlatformExtension);
BEGIN
        GDBehaviorMetadata9090init90109090hTTTTTTTTOO(this, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), GDProjectBehavior9090sget90NULL90GDBEHAVIOR(), GDProjectBehaviorsSharedData9090sget90NULL90GDBEHAVIORSHAREDDATA());
        IF jr90exc # NIL THEN RETURN END;
        GDPlatformExtension9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDPlatformExtension9090init9009090p;
PROCEDURE GDPlatformExtension9090new9009090p*(): Object;
  VAR this: GDPlatformExtension;
BEGIN
    GDPlatformExtension9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPlatformExtension9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPlatformExtension9090new9009090p;


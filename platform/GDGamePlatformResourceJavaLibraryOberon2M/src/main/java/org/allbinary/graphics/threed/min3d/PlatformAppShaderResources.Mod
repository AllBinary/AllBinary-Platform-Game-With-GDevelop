(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.graphics.threed.min3d*)

(*jclass PlatformAppShaderResources extends Object*)
TYPE
  PlatformAppShaderResources* = POINTER TO PlatformAppShaderResourcesDesc;
  PlatformAppShaderResourcesDesc* = RECORD (ObjectDesc)
  END;
VAR
  PlatformAppShaderResources9090sinit: BOOLEAN;
  PlatformAppShaderResources9090sv90instance*: Object;
PROCEDURE PlatformAppShaderResources9090sget90instance*(): Object; BEGIN PlatformAppShaderResources9090clinit(); RETURN PlatformAppShaderResources9090sv90instance END PlatformAppShaderResources9090sget90instance;
PROCEDURE PlatformAppShaderResources9090sset90instance*(v: Object): Object; BEGIN PlatformAppShaderResources9090clinit(); PlatformAppShaderResources9090sv90instance := v; RETURN v END PlatformAppShaderResources9090sset90instance;
PROCEDURE PlatformAppShaderResources9090clinit*();
BEGIN
    IF PlatformAppShaderResources9090sinit THEN RETURN END;
    PlatformAppShaderResources9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    PlatformAppShaderResources9090sv90instance := PlatformAppShaderResources9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END PlatformAppShaderResources9090clinit;
PROCEDURE PlatformAppShaderResources9090initFields*(this: PlatformAppShaderResources);
BEGIN
END PlatformAppShaderResources9090initFields;
PROCEDURE PlatformAppShaderResources9090init9009090p*(this: PlatformAppShaderResources);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    PlatformAppShaderResources9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END PlatformAppShaderResources9090init9009090p;
PROCEDURE PlatformAppShaderResources9090new9009090p*(): Object;
  VAR this: PlatformAppShaderResources;
BEGIN
    PlatformAppShaderResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    PlatformAppShaderResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END PlatformAppShaderResources9090new9009090p;
PROCEDURE PlatformAppShaderResources9090s90getInstance9009090p*(): Object;
BEGIN
    PlatformAppShaderResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN PlatformAppShaderResources9090sget90instance();
    RETURN NIL;
END PlatformAppShaderResources9090s90getInstance9009090p;
PROCEDURE (VAR this: PlatformAppShaderResourcesDesc) m90add9009090p90rV*();
BEGIN
END m90add9009090p90rV;


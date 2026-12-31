(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDDirectories extends Object*)
TYPE
  GDDirectories* = POINTER TO GDDirectoriesDesc;
  GDDirectoriesDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDDirectories9090sinit: BOOLEAN;
  GDDirectories9090sv90OK*: Object;
  GDDirectories9090sv90ERROR*: Object;
  GDDirectories9090sv90service*: Object;
PROCEDURE GDDirectories9090sget90OK*(): Object; BEGIN GDDirectories9090clinit(); RETURN GDDirectories9090sv90OK END GDDirectories9090sget90OK;
PROCEDURE GDDirectories9090sset90OK*(v: Object): Object; BEGIN GDDirectories9090clinit(); GDDirectories9090sv90OK := v; RETURN v END GDDirectories9090sset90OK;
PROCEDURE GDDirectories9090sget90ERROR*(): Object; BEGIN GDDirectories9090clinit(); RETURN GDDirectories9090sv90ERROR END GDDirectories9090sget90ERROR;
PROCEDURE GDDirectories9090sset90ERROR*(v: Object): Object; BEGIN GDDirectories9090clinit(); GDDirectories9090sv90ERROR := v; RETURN v END GDDirectories9090sset90ERROR;
PROCEDURE GDDirectories9090sget90service*(): Object; BEGIN GDDirectories9090clinit(); RETURN GDDirectories9090sv90service END GDDirectories9090sget90service;
PROCEDURE GDDirectories9090sset90service*(v: Object): Object; BEGIN GDDirectories9090clinit(); GDDirectories9090sv90service := v; RETURN v END GDDirectories9090sset90service;
PROCEDURE GDDirectories9090clinit*();
BEGIN
    IF GDDirectories9090sinit THEN RETURN END;
    GDDirectories9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDDirectories9090sv90OK := jr90str("ok");
    IF jr90exc # NIL THEN RETURN END;
    GDDirectories9090sv90ERROR := jr90str("error");
    IF jr90exc # NIL THEN RETURN END;
    GDDirectories9090sv90service := GDDirectories9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDDirectories9090clinit;
PROCEDURE GDDirectories9090initFields*(this: GDDirectories);
BEGIN
END GDDirectories9090initFields;
PROCEDURE GDDirectories9090init9009090p*(this: GDDirectories);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDDirectories9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDDirectories9090init9009090p;
PROCEDURE GDDirectories9090new9009090p*(): Object;
  VAR this: GDDirectories;
BEGIN
    GDDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDirectories9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDirectories9090new9009090p;
(*jparams GDDirectories__s_install_1__pO GDDirectories*)
PROCEDURE GDDirectories9090s90install9019090pO*(l90service: Object);
BEGIN
    GDDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDDirectories9090sget90service(), l90service);
        IF jr90exc # NIL THEN RETURN END;
END GDDirectories9090s90install9019090pO;
PROCEDURE GDDirectories9090s90getInstance9009090p*(): Object;
BEGIN
    GDDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDDirectories9090sget90service();
    RETURN NIL;
END GDDirectories9090s90getInstance9009090p;
PROCEDURE (VAR this: GDDirectoriesDesc) m90desktopPath9009090p90rT*(): Object;
BEGIN
        RETURN FileSystem9090s90DesktopPath9009090h();
    RETURN NIL;
END m90desktopPath9009090p90rT;
PROCEDURE (VAR this: GDDirectoriesDesc) m90documentsPath9009090p90rT*(): Object;
BEGIN
        RETURN jr90str("");
    RETURN NIL;
END m90documentsPath9009090p90rT;
(*jparams GDDirectories__m_makeDirectory_1__pT_rZ String*)
PROCEDURE (VAR this: GDDirectoriesDesc) m90makeDirectory9019090pT90rZ*(l90path: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90makeDirectory9019090pT90rZ;


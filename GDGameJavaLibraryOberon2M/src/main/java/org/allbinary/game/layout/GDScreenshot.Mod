(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDScreenshot extends Object*)
TYPE
  GDScreenshot* = POINTER TO GDScreenshotDesc;
  GDScreenshotDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDScreenshot9090sinit: BOOLEAN;
  GDScreenshot9090sv90backend*: Object;
PROCEDURE GDScreenshot9090sget90backend*(): Object; BEGIN GDScreenshot9090clinit(); RETURN GDScreenshot9090sv90backend END GDScreenshot9090sget90backend;
PROCEDURE GDScreenshot9090sset90backend*(v: Object): Object; BEGIN GDScreenshot9090clinit(); GDScreenshot9090sv90backend := v; RETURN v END GDScreenshot9090sset90backend;
PROCEDURE GDScreenshot9090clinit*();
BEGIN
    IF GDScreenshot9090sinit THEN RETURN END;
    GDScreenshot9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDScreenshot9090sv90backend := GDScreenshot9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDScreenshot9090clinit;
PROCEDURE GDScreenshot9090initFields*(this: GDScreenshot);
BEGIN
END GDScreenshot9090initFields;
PROCEDURE GDScreenshot9090init9009090p*(this: GDScreenshot);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDScreenshot9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDScreenshot9090init9009090p;
PROCEDURE GDScreenshot9090new9009090p*(): Object;
  VAR this: GDScreenshot;
BEGIN
    GDScreenshot9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDScreenshot9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDScreenshot9090new9009090p;
(*jparams GDScreenshot__s_install_1__pO GDScreenshot*)
PROCEDURE GDScreenshot9090s90install9019090pO*(l90service: Object);
BEGIN
    GDScreenshot9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDScreenshot9090sget90backend(), l90service);
        IF jr90exc # NIL THEN RETURN END;
END GDScreenshot9090s90install9019090pO;
PROCEDURE GDScreenshot9090s90getInstance9009090p*(): Object;
BEGIN
    GDScreenshot9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDScreenshot9090sget90backend();
    RETURN NIL;
END GDScreenshot9090s90getInstance9009090p;
PROCEDURE (VAR this: GDScreenshotDesc) m90desktopPath9009090p90rT*(): Object;
BEGIN
        RETURN jm90getPath9009090h9090cFile(File9090new9029090hTT(System9090s90getProperty9019090hT(jr90str("user.home")), jr90str("Desktop")));
    RETURN NIL;
END m90desktopPath9009090p90rT;
(*jparams GDScreenshot__m_save_1__pT_rV String*)
PROCEDURE (VAR this: GDScreenshotDesc) m90save9019090pT90rV*(l90filename: Object);
BEGIN
        jr90throw(UnsupportedOperationException9090new9019090hT(jr90str("No screenshot backend installed")));
        IF jr90exc # NIL THEN RETURN END;
END m90save9019090pT90rV;


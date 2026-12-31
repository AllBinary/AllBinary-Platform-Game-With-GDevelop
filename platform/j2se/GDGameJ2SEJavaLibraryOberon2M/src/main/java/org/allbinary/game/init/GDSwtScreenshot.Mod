(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDSwtScreenshot extends GDScreenshot*)
TYPE
  GDSwtScreenshot* = POINTER TO GDSwtScreenshotDesc;
  GDSwtScreenshotDesc* = RECORD (GDScreenshotDesc)
  END;
VAR
  GDSwtScreenshot9090sinit: BOOLEAN;
PROCEDURE GDSwtScreenshot9090clinit*();
BEGIN
    IF GDSwtScreenshot9090sinit THEN RETURN END;
    GDSwtScreenshot9090sinit := TRUE;
    GDScreenshot9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSwtScreenshot9090clinit;
PROCEDURE GDSwtScreenshot9090initFields*(this: GDSwtScreenshot);
BEGIN
END GDSwtScreenshot9090initFields;
PROCEDURE GDSwtScreenshot9090init9009090p*(this: GDSwtScreenshot);
BEGIN
    GDScreenshot9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSwtScreenshot9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSwtScreenshot9090init9009090p;
PROCEDURE GDSwtScreenshot9090new9009090p*(): Object;
  VAR this: GDSwtScreenshot;
BEGIN
    GDSwtScreenshot9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSwtScreenshot9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtScreenshot9090new9009090p;
(*jparams GDSwtScreenshot__m_save_1__pT_rV String*)
PROCEDURE (VAR this: GDSwtScreenshotDesc) m90save9019090pT90rV*(l90filename: Object);
  VAR
    l90target: Object;
    l90display: Object;
    l90loader: Object;
BEGIN
        l90target := jm90normalize9009090h(jm90toAbsolutePath9009090h(Paths9090s90get9019090hT(l90filename)));
        IF jr90exc # NIL THEN RETURN END;
        l90display := EclipseDisplay9090s90getDefault9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90loader := ImageLoader9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90syncExec9019090hO9090cEclipseDisplay(l90display, GDSwtScreenshot9019090anew(this.jself, l90loader));
        IF jr90exc # NIL THEN RETURN END;
        Files9090s90createDirectories9019090hU(jm90getParent9009090h9090cPath(l90target));
        IF jr90exc # NIL THEN RETURN END;
        jm90save9029090hTI9090cImageLoader(l90loader, jm90toString9009090h9090cPath(l90target), SWT9090sget90IMAGE90PNG());
        IF jr90exc # NIL THEN RETURN END;
END m90save9019090pT90rV;

(*jclass GDSwtScreenshot_1 extends Runnable*)
(*jouter GDSwtScreenshot_1 GDSwtScreenshot inner*)
TYPE
  GDSwtScreenshot901* = POINTER TO GDSwtScreenshot901Desc;
  GDSwtScreenshot901Desc* = RECORD (RunnableDesc)
    f90jouter90GDSwtScreenshot901*: Object;
    f90c90loader*: Object;
  END;
VAR
  GDSwtScreenshot9019090sinit: BOOLEAN;
PROCEDURE GDSwtScreenshot9019090clinit*(); BEGIN END GDSwtScreenshot9019090clinit;
PROCEDURE GDSwtScreenshot9019090initFields*(this: GDSwtScreenshot901);
BEGIN
END GDSwtScreenshot9019090initFields;
PROCEDURE GDSwtScreenshot9019090anew*(l90jouter: Object; c90loader: Object): Object;
  VAR this: GDSwtScreenshot901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDSwtScreenshot901 := l90jouter;
    this.f90c90loader := c90loader;
    Runnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDSwtScreenshot9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtScreenshot9019090anew;
PROCEDURE (VAR this: GDSwtScreenshot901Desc) m90run9009090p90rV*();
  VAR
    l90device: Object;
    l90frame: Object;
BEGIN
                l90device := jcast90SwtDeviceDisplay(jm90getDeviceDisplay9009090h9090cDevice(DeviceFactory9090s90getDevice9009090h()));
                IF jr90exc # NIL THEN RETURN END;
                l90frame := jm90getDisplayImage9009090h9090cSwtDeviceDisplay(l90device);
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90frame = NIL) OR jm90isDisposed9009090h9090cImage(jgetf90image9090cSwtMutableImage(l90frame))) THEN
                    jr90throw(IllegalStateException9090new9019090hT(jr90str("No game frame available")));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90data9090cImageLoader(this.f90c90loader), jr90putObj(jr90newObjArray(1), 0, jm90getImageData9009090h9090cImage(jgetf90image9090cSwtMutableImage(l90frame))));
                IF jr90exc # NIL THEN RETURN END;
END m90run9009090p90rV;


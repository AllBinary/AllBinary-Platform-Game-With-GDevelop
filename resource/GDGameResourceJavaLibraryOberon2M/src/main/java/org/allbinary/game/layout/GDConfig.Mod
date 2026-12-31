(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDConfig extends Object*)
TYPE
  GDConfig* = POINTER TO GDConfigDesc;
  GDConfigDesc* = RECORD (ObjectDesc)
    f90fingerControls*: BOOLEAN;
    f90exactText*: BOOLEAN;
  END;
VAR
  GDConfig9090sinit: BOOLEAN;
  GDConfig9090sv90instance*: Object;
PROCEDURE GDConfig9090sget90instance*(): Object; BEGIN GDConfig9090clinit(); RETURN GDConfig9090sv90instance END GDConfig9090sget90instance;
PROCEDURE GDConfig9090sset90instance*(v: Object): Object; BEGIN GDConfig9090clinit(); GDConfig9090sv90instance := v; RETURN v END GDConfig9090sset90instance;
PROCEDURE GDConfig9090clinit*();
BEGIN
    IF GDConfig9090sinit THEN RETURN END;
    GDConfig9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDConfig9090sv90instance := GDConfig9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDConfig9090clinit;
PROCEDURE GDConfig9090initFields*(this: GDConfig);
BEGIN
END GDConfig9090initFields;
PROCEDURE GDConfig9090init9009090p*(this: GDConfig);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDConfig9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDConfig9090init9009090p;
PROCEDURE GDConfig9090new9009090p*(): Object;
  VAR this: GDConfig;
BEGIN
    GDConfig9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDConfig9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDConfig9090new9009090p;
PROCEDURE GDConfig9090s90getInstance9009090p*(): Object;
BEGIN
    GDConfig9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDConfig9090sget90instance();
    RETURN NIL;
END GDConfig9090s90getInstance9009090p;
PROCEDURE (VAR this: GDConfigDesc) m90getScale9009090p90rF*(): REAL;
BEGIN
        IF AndroidUtil9090s90isAndroid9009090h() THEN
            RETURN 0.75E0;
        ELSE
            RETURN 1.0E0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0E0;
END m90getScale9009090p90rF;
PROCEDURE (VAR this: GDConfigDesc) m90getScale29009090p90rF*(): REAL;
BEGIN
        IF AndroidUtil9090s90isAndroid9009090h() THEN
            RETURN 0.75E0;
        ELSE
            RETURN 2.0E0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0E0;
END m90getScale29009090p90rF;
PROCEDURE (VAR this: GDConfigDesc) m90getInverseScale9009090p90rF*(): REAL;
BEGIN
        IF AndroidUtil9090s90isAndroid9009090h() THEN
            RETURN 1.0E0;
        ELSE
            RETURN 0.75E0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0E0;
END m90getInverseScale9009090p90rF;
PROCEDURE (VAR this: GDConfigDesc) m90getScaleHack9009090p90rI*(): INTEGER;
BEGIN
        IF (SWTUtil9090sget90isSWT() OR AndroidUtil9090s90isAndroid9009090h()) THEN
            RETURN 2;
        ELSE
            RETURN 3;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90getScaleHack9009090p90rI;
PROCEDURE (VAR this: GDConfigDesc) m90getFontScale9019090pF90rF*(l90fontSize: REAL): REAL;
BEGIN
        IF AndroidUtil9090s90isAndroid9009090h() THEN
            RETURN l90fontSize;
        ELSE
            RETURN (l90fontSize / jr90d2f(jr90d(2.0E0)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0E0;
END m90getFontScale9019090pF90rF;
PROCEDURE (VAR this: GDConfigDesc) m90getGameScale9039090pFFF90rF*(l90androidScale: REAL; l90htmlScale: REAL; l90j2seScale: REAL): REAL;
BEGIN
        IF AndroidUtil9090s90isAndroid9009090h() THEN
            RETURN l90androidScale;
        ELSE
            IF J2MEUtil9090s90isHTML9009090h() THEN
                RETURN l90htmlScale;
            ELSE
                RETURN l90j2seScale;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0E0;
END m90getGameScale9039090pFFF90rF;
PROCEDURE (VAR this: GDConfigDesc) m90setFingerControls9019090pZ90rV*(l90fingerControls: BOOLEAN);
BEGIN
        this.f90fingerControls := l90fingerControls;
END m90setFingerControls9019090pZ90rV;
PROCEDURE (VAR this: GDConfigDesc) m90isFingerControls9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90fingerControls;
    RETURN FALSE;
END m90isFingerControls9009090p90rZ;
PROCEDURE (VAR this: GDConfigDesc) m90setExactText9019090pZ90rV*(l90exactText: BOOLEAN);
BEGIN
        this.f90exactText := l90exactText;
END m90setExactText9019090pZ90rV;
PROCEDURE (VAR this: GDConfigDesc) m90getTextScale9019090pF90rF*(l90layoutScale: REAL): REAL;
  PROCEDURE jif90N67680(): REAL;
  BEGIN
    IF this.f90exactText THEN RETURN 1.0E0 ELSE RETURN GDConfig9090u90getScaleThreed9019090hF(this.jself, l90layoutScale) END;
  END jif90N67680;
BEGIN
        RETURN jif90N67680();
    RETURN 0.0E0;
END m90getTextScale9019090pF90rF;
PROCEDURE (VAR this: GDConfigDesc) m90getScaleThreed9019090pF90rF*(l90layoutScale: REAL): REAL;
  VAR
    l90features: Object;
    l90openGLFeatureFactory: Object;
    l90isThreed: BOOLEAN;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90isThreed := FALSE;
        IF (jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) THEN
            l90isThreed := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (AndroidUtil9090s90isAndroid9009090h() & l90isThreed) THEN
            RETURN l90layoutScale;
        ELSE
            RETURN 1.0E0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
    RETURN 0.0E0;
END m90getScaleThreed9019090pF90rF;


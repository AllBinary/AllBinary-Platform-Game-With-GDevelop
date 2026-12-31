(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDUtil extends Object*)
TYPE
  GDUtil* = POINTER TO GDUtilDesc;
  GDUtilDesc* = RECORD (ObjectDesc)
    f90commonSeps*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90randomFactory*: Object;
    f90gameGlobalsFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90globalsGameTickTimeDelayHelper*: Object;
    f90adaptResolution*: BOOLEAN;
    f90resizeMode*: Object;
    f90resolutionWidth*: INTEGER;
    f90resolutionHeight*: INTEGER;
    f90currentSceneName*: Object;
    f90fStringMaker*: Object;
  END;
VAR
  GDUtil9090sinit: BOOLEAN;
  GDUtil9090sv90instance*: Object;
PROCEDURE GDUtil9090sget90instance*(): Object; BEGIN GDUtil9090clinit(); RETURN GDUtil9090sv90instance END GDUtil9090sget90instance;
PROCEDURE GDUtil9090sset90instance*(v: Object): Object; BEGIN GDUtil9090clinit(); GDUtil9090sv90instance := v; RETURN v END GDUtil9090sset90instance;
PROCEDURE GDUtil9090clinit*();
BEGIN
    IF GDUtil9090sinit THEN RETURN END;
    GDUtil9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDUtil9090sv90instance := GDUtil9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDUtil9090clinit;
PROCEDURE GDUtil9090initFields*(this: GDUtil);
BEGIN
    this.f90commonSeps := CommonSeps9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90randomFactory := MyRandomFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globalsGameTickTimeDelayHelper := GameTickTimeDelayHelper9090new9019090hJ(System9090s90currentTimeMillis9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90resizeMode := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentSceneName := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90fStringMaker := StringMaker9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDUtil9090initFields;
PROCEDURE GDUtil9090init9009090p*(this: GDUtil);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDUtil9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDUtil9090init9009090p;
PROCEDURE GDUtil9090new9009090p*(): Object;
  VAR this: GDUtil;
BEGIN
    GDUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDUtil9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDUtil9090new9009090p;
PROCEDURE GDUtil9090s90getInstance9009090p*(): Object;
BEGIN
    GDUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDUtil9090sget90instance();
    RETURN NIL;
END GDUtil9090s90getInstance9009090p;
PROCEDURE (VAR this: GDUtilDesc) m90TimeDelta9009090p90rD*(): LONGREAL;
BEGIN
        RETURN (jr90d(jr90d(jgetf90timeDelta9090cGameTickTimeDelayHelper(this.f90globalsGameTickTimeDelayHelper))) * 0.001D0);
    RETURN 0.0D0;
END m90TimeDelta9009090p90rD;
PROCEDURE (VAR this: GDUtilDesc) m90setAdaptResolution9039090pZII90rV*(l90enabled: BOOLEAN; l90projectWidth: INTEGER; l90projectHeight: INTEGER);
BEGIN
        IF (l90enabled & (this.f90resolutionWidth = 0)) THEN
            GDUtil9090u90setResolution9029090hII(this.jself, l90projectWidth, l90projectHeight);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90adaptResolution := l90enabled;
END m90setAdaptResolution9039090pZII90rV;
(*jparams GDUtil__m_setResizeMode_1__pT_rV String*)
PROCEDURE (VAR this: GDUtilDesc) m90setResizeMode9019090pT90rV*(l90mode: Object);
BEGIN
        this.f90resizeMode := l90mode;
END m90setResizeMode9019090pT90rV;
PROCEDURE (VAR this: GDUtilDesc) m90mouseInsideCanvas9009090p90rZ*(): BOOLEAN;
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        l90x := GDUtil9090u90MouseX9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90y := GDUtil9090u90MouseY9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((((l90x >= 0) & (l90y >= 0)) & (l90x < GDUtil9090u90ScreenWidth9009090h(this.jself))) & (l90y < jm90getLastHeight9009090h9090cGameTickDisplayInfoSingleton(this.f90gameTickDisplayInfoSingleton)));
    RETURN FALSE;
END m90mouseInsideCanvas9009090p90rZ;
PROCEDURE (VAR this: GDUtilDesc) m90setResolution9029090pII90rV*(l90width: INTEGER; l90height: INTEGER);
BEGIN
        IF ((l90width > 0) & (l90height > 0)) THEN
            this.f90resolutionWidth := l90width;
            this.f90resolutionHeight := l90height;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setResolution9029090pII90rV;
PROCEDURE (VAR this: GDUtilDesc) m90resetResolution9009090p90rV*();
BEGIN
        this.f90adaptResolution := FALSE;
        this.f90resizeMode := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90resolutionWidth := 0;
        this.f90resolutionHeight := 0;
END m90resetResolution9009090p90rV;
PROCEDURE (VAR this: GDUtilDesc) m90ScreenWidth9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getLastWidth9009090h9090cGameTickDisplayInfoSingleton(this.f90gameTickDisplayInfoSingleton);
    RETURN 0;
END m90ScreenWidth9009090p90rI;
(*jparams GDUtil__m_setCurrentSceneName_1__pT_rV String*)
PROCEDURE (VAR this: GDUtilDesc) m90setCurrentSceneName9019090pT90rV*(l90name: Object);
BEGIN
        this.f90currentSceneName := l90name;
END m90setCurrentSceneName9019090pT90rV;
PROCEDURE (VAR this: GDUtilDesc) m90CurrentSceneName9009090p90rT*(): Object;
BEGIN
        RETURN this.f90currentSceneName;
    RETURN NIL;
END m90CurrentSceneName9009090p90rT;
PROCEDURE (VAR this: GDUtilDesc) m90SceneWindowWidth9009090p90rI*(): INTEGER;
  VAR
    l90physical: INTEGER;
    l90other: INTEGER;
  PROCEDURE jif90N74708(): INTEGER;
  BEGIN
    IF (this.f90resolutionWidth > 0) THEN RETURN this.f90resolutionWidth ELSE RETURN l90physical END;
  END jif90N74708;
BEGIN
        l90physical := jm90getLastWidth9009090h9090cGameTickDisplayInfoSingleton(this.f90gameTickDisplayInfoSingleton);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90other := jm90getLastHeight9009090h9090cGameTickDisplayInfoSingleton(this.f90gameTickDisplayInfoSingleton);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((((this.f90adaptResolution & (this.f90resolutionHeight > 0)) & (l90physical > 0)) & (l90other > 0)) & ((jm90equals9019090hT9090cString(jr90str("adaptWidth"), this.f90resizeMode) OR ((jm90equals9019090hT9090cString(jr90str("scaleOuter"), this.f90resizeMode) & ((l90physical * this.f90resolutionHeight) > (l90other * this.f90resolutionWidth))))))) THEN
            RETURN jr90l2i((jr90ldiv((this.f90resolutionHeight * l90physical), l90other)));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jif90N74708();
    RETURN 0;
END m90SceneWindowWidth9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90getWindowHeightScale9019090pI90rF*(l90designHeight: INTEGER): REAL;
  VAR
    l90height: INTEGER;
  PROCEDURE jif90N74830(): REAL;
  BEGIN
    IF (l90height > 0) THEN RETURN ((jr90d2f(l90height)) / jr90d2f(jr90d(jr90d2f(l90designHeight)))) ELSE RETURN 1.0E0 END;
  END jif90N74830;
BEGIN
        l90height := jm90getLastHeight9009090h9090cGameTickDisplayInfoSingleton(this.f90gameTickDisplayInfoSingleton);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N74830();
    RETURN 0.0E0;
END m90getWindowHeightScale9019090pI90rF;
PROCEDURE (VAR this: GDUtilDesc) m90SceneWindowHeight9009090p90rI*(): INTEGER;
  VAR
    l90physical: INTEGER;
    l90other: INTEGER;
  PROCEDURE jif90N753399(): INTEGER;
  BEGIN
    IF (this.f90resolutionHeight > 0) THEN RETURN this.f90resolutionHeight ELSE RETURN l90physical END;
  END jif90N753399;
BEGIN
        l90physical := jm90getLastHeight9009090h9090cGameTickDisplayInfoSingleton(this.f90gameTickDisplayInfoSingleton);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90other := jm90getLastWidth9009090h9090cGameTickDisplayInfoSingleton(this.f90gameTickDisplayInfoSingleton);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((((this.f90adaptResolution & (this.f90resolutionWidth > 0)) & (l90physical > 0)) & (l90other > 0)) & ((jm90equals9019090hT9090cString(jr90str("adaptHeight"), this.f90resizeMode) OR ((jm90equals9019090hT9090cString(jr90str("scaleOuter"), this.f90resizeMode) & ((l90physical * this.f90resolutionWidth) > (l90other * this.f90resolutionHeight))))))) THEN
            RETURN jr90l2i((jr90ldiv((this.f90resolutionWidth * l90physical), l90other)));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jif90N753399();
    RETURN 0;
END m90SceneWindowHeight9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90createTint9019090pI90rO*(l90argb: INTEGER): Object;
BEGIN
        RETURN jm90createInstanceA9029090hII9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h(), jr90bandI(l90argb, (-16777216)), jr90bandI(l90argb, 16777215));
    RETURN NIL;
END m90createTint9019090pI90rO;
PROCEDURE (VAR this: GDUtilDesc) m90RandomInRange9029090pII90rI*(l90a: INTEGER; l90b: INTEGER): INTEGER;
BEGIN
        RETURN (Math9090s90min9029090hII(l90a, l90b) + GDUtil9090u90Random9019090hI(this.jself, Math9090s90abs9019090hI((l90b - l90a))));
    RETURN 0;
END m90RandomInRange9029090pII90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderLeft9009090p90rI*(): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraX9029090hTI(this.jself, jr90str(""), 0) - jr90idiv(GDUtil9090u90SceneWindowWidth9009090h(this.jself), 2));
    RETURN 0;
END m90CameraBorderLeft9009090p90rI;
(*jparams GDUtil__m_CameraBorderLeft_1__pT_rI String*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderLeft9019090pT90rI*(l90layer: Object): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraBorderLeft9029090hTI(this.jself, l90layer, 0);
    RETURN 0;
END m90CameraBorderLeft9019090pT90rI;
(*jparams GDUtil__m_CameraBorderTop_1__pT_rI String*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderTop9019090pT90rI*(l90layer: Object): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraBorderTop9029090hTI(this.jself, l90layer, 0);
    RETURN 0;
END m90CameraBorderTop9019090pT90rI;
(*jparams GDUtil__m_CameraBorderBottom_1__pT_rI String*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderBottom9019090pT90rI*(l90layer: Object): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraBorderBottom9029090hTI(this.jself, l90layer, 0);
    RETURN 0;
END m90CameraBorderBottom9019090pT90rI;
(*jparams GDUtil__m_CameraZoom_2__pTI_rD String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraZoom9029090pTI90rD*(l90layer: Object; l90camera: INTEGER): LONGREAL;
  PROCEDURE jif90N76027(): LONGREAL;
  BEGIN
    IF GDSceneGlobals9090s90hasCurrent9009090h() THEN RETURN jm90cameraZoom9019090hT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90layer) ELSE RETURN 1.0D0 END;
  END jif90N76027;
BEGIN
        RETURN jif90N76027();
    RETURN 0.0D0;
END m90CameraZoom9029090pTI90rD;
(*jparams GDUtil__m_CameraBorderLeft_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderLeft9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraX9029090hTI(this.jself, l90layer, l90camera) - jr90idiv(GDUtil9090u90SceneWindowWidth9009090h(this.jself), 2));
    RETURN 0;
END m90CameraBorderLeft9029090pTI90rI;
(*jparams GDUtil__m_CameraBorderTop_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderTop9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraY9029090hTI(this.jself, l90layer, l90camera) - jr90idiv(GDUtil9090u90SceneWindowHeight9009090h(this.jself), 2));
    RETURN 0;
END m90CameraBorderTop9029090pTI90rI;
(*jparams GDUtil__m_CameraBorderRight_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderRight9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraBorderLeft9029090hTI(this.jself, l90layer, l90camera) + GDUtil9090u90SceneWindowWidth9009090h(this.jself));
    RETURN 0;
END m90CameraBorderRight9029090pTI90rI;
(*jparams GDUtil__m_CameraBorderBottom_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderBottom9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraBorderTop9029090hTI(this.jself, l90layer, l90camera) + GDUtil9090u90SceneWindowHeight9009090h(this.jself));
    RETURN 0;
END m90CameraBorderBottom9029090pTI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderTop9009090p90rI*(): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraY9029090hTI(this.jself, jr90str(""), 0) - jr90idiv(GDUtil9090u90SceneWindowHeight9009090h(this.jself), 2));
    RETURN 0;
END m90CameraBorderTop9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderRight9009090p90rI*(): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraBorderLeft9009090h(this.jself) + GDUtil9090u90SceneWindowWidth9009090h(this.jself));
    RETURN 0;
END m90CameraBorderRight9009090p90rI;
(*jparams GDUtil__m_CameraBorderRight_1__pT_rI String*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderRight9019090pT90rI*(l90layer: Object): INTEGER;
  VAR
    l90width: INTEGER;
BEGIN
        l90width := GDUtil9090u90SceneWindowWidth9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN ((GDUtil9090u90CameraX9029090hTI(this.jself, l90layer, 0) - jr90idiv(l90width, 2)) + l90width);
    RETURN 0;
END m90CameraBorderRight9019090pT90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraBorderBottom9009090p90rI*(): INTEGER;
BEGIN
        RETURN (GDUtil9090u90CameraBorderTop9009090h(this.jself) + GDUtil9090u90SceneWindowHeight9009090h(this.jself));
    RETURN 0;
END m90CameraBorderBottom9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CursorX9009090p90rI*(): INTEGER;
BEGIN
        RETURN (GDUtil9090u90MouseX9009090h(this.jself) + GDUtil9090u90CameraBorderLeft9009090h(this.jself));
    RETURN 0;
END m90CursorX9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CursorY9009090p90rI*(): INTEGER;
BEGIN
        RETURN (GDUtil9090u90MouseY9009090h(this.jself) + GDUtil9090u90CameraBorderTop9009090h(this.jself));
    RETURN 0;
END m90CursorY9009090p90rI;
(*jparams GDUtil__m_CursorX_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CursorX9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90MouseX9009090h(this.jself) + GDUtil9090u90CameraBorderLeft9029090hTI(this.jself, l90layer, l90camera));
    RETURN 0;
END m90CursorX9029090pTI90rI;
(*jparams GDUtil__m_CursorY_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CursorY9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90MouseY9009090h(this.jself) + GDUtil9090u90CameraBorderTop9029090hTI(this.jself, l90layer, l90camera));
    RETURN 0;
END m90CursorY9029090pTI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90Random9019090pI90rI*(l90range: INTEGER): INTEGER;
BEGIN
        RETURN jm90getAbsoluteNextInt9019090hI9090cMyRandomFactory(this.f90randomFactory, (l90range + 1));
    RETURN 0;
END m90Random9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90DistanceBetweenPositions9049090pDDDD90rD*(l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90otherX: LONGREAL; l90otherY: LONGREAL): LONGREAL;
  VAR
    l90dx: LONGREAL;
    l90dy: LONGREAL;
BEGIN
        l90dx := (l90otherX - l90x90j1);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90dy := (l90otherY - l90y90j1);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90sqrt9019090hD(((l90dx * l90dx) + (l90dy * l90dy)));
    RETURN 0.0D0;
END m90DistanceBetweenPositions9049090pDDDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90lerp9039090pIID90rI*(l90start: INTEGER; l90end: INTEGER; l90fraction: LONGREAL): INTEGER;
BEGIN
        RETURN jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90start)) + (((jr90d(l90end) - jr90d(jr90d(l90start)))) * l90fraction))));
    RETURN 0;
END m90lerp9039090pIID90rI;
PROCEDURE (VAR this: GDUtilDesc) m90RandomWithStep9039090pDDD90rD*(l90min: LONGREAL; l90max: LONGREAL; l90step: LONGREAL): LONGREAL;
  VAR
    l90intervals: LONGREAL;
    l90choices: LONGREAL;
BEGIN
        IF ((l90max <= l90min) OR (l90step <= jr90d(0.0D0))) THEN
            RETURN l90min;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90intervals := (((l90max - l90min)) / l90step);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90choices := (Math9090s90floor9019090hU((l90intervals + Math9090s90ulp9019090hD(l90intervals))) + jr90d(1.0D0));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90min9029090hDD(l90max, (l90min + (Math9090s90floor9019090hD((Math9090s90random9009090h() * l90choices)) * l90step)));
    RETURN 0.0D0;
END m90RandomWithStep9039090pDDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90RandomWithStep9039090pIII90rI*(l90min90j1: INTEGER; l90max90j1: INTEGER; l90step90j1: INTEGER): INTEGER;
  VAR
    l90stride: LONGINT;
    l90choices90j1: LONGINT;
BEGIN
        IF (l90max90j1 <= l90min90j1) THEN
            RETURN l90min90j1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90stride := Math9090s90max9029090hII(1, l90step90j1);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90choices90j1 := (jr90ldiv(((l90max90j1 - l90min90j1)), l90stride) + 1);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90choices90j1 <= Integer9090sget90MAX90VALUE()) THEN
            RETURN jr90l2i(((l90min90j1 + (GDUtil9090u90Random9019090hI(this.jself, (jr90l2i(l90choices90j1) - 1)) * l90stride))));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90l2i(((l90min90j1 + (jr90d2l(((Math9090s90random9009090h() * jr90d(jr90d(l90choices90j1))))) * l90stride))));
    RETURN 0;
END m90RandomWithStep9039090pIII90rI;
PROCEDURE (VAR this: GDUtilDesc) m90RandomFloat9019090pD90rF*(l90range90j1: LONGREAL): REAL;
BEGIN
        IF (l90range90j1 <= jr90d(0.0D0)) THEN
            RETURN 0.0E0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN GDUtil9090u90Random9019090hD(this.jself, l90range90j1);
    RETURN 0.0E0;
END m90RandomFloat9019090pD90rF;
PROCEDURE (VAR this: GDUtilDesc) m90Random9019090pD90rF*(l90range90j1: LONGREAL): REAL;
BEGIN
        RETURN ((jr90d2f(jm90getAbsoluteNextInt9019090hI9090cMyRandomFactory(this.f90randomFactory, jr90d2i(((l90range90j1 * jr90d(1000.0D0))))))) / jr90d2f(jr90d(1000.0E0)));
    RETURN 0.0E0;
END m90Random9019090pD90rF;
PROCEDURE (VAR this: GDUtilDesc) m90RandomFloatInRange9029090pDD90rF*(l90min: LONGREAL; l90max: LONGREAL): REAL;
  VAR
    l90next: LONGREAL;
    l90nextF: REAL;
    l90nextI: INTEGER;
    l90random: INTEGER;
    l90randomF: REAL;
    l90result: REAL;
BEGIN
        l90next := ((l90max - l90min));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90nextF := (jr90d2f(l90next) * jr90d2f(jr90d(1000.0E0)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90nextI := Math9090s90round9019090hF(l90nextF);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90random := jm90getAbsoluteNextInt9019090hI9090cMyRandomFactory(this.f90randomFactory, l90nextI);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90randomF := jr90d2f(l90random);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90result := (jr90d2f(l90min) + ((l90randomF / jr90d2f(jr90d(1000.0E0)))));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90result;
    RETURN 0.0E0;
END m90RandomFloatInRange9029090pDD90rF;
PROCEDURE (VAR this: GDUtilDesc) m90RandomFloatInRange9029090pFF90rF*(l90min90j2: REAL; l90max90j2: REAL): REAL;
  VAR
    l90nextF: REAL;
    l90nextI: INTEGER;
    l90random: INTEGER;
    l90randomF: REAL;
    l90result: REAL;
BEGIN
        l90nextF := (((l90max90j2 - l90min90j2)) * jr90d2f(jr90d(1000.0E0)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90nextI := Math9090s90round9019090hF(l90nextF);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90random := jm90getAbsoluteNextInt9019090hI9090cMyRandomFactory(this.f90randomFactory, l90nextI);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90randomF := jr90d2f(l90random);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90result := (l90min90j2 + ((l90randomF / jr90d2f(jr90d(1000.0E0)))));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90result;
    RETURN 0.0E0;
END m90RandomFloatInRange9029090pFF90rF;
PROCEDURE (VAR this: GDUtilDesc) m90Variable9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90Variable9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90Variable9019090pF90rF*(l90value90j1: REAL): REAL;
BEGIN
        RETURN l90value90j1;
    RETURN 0.0E0;
END m90Variable9019090pF90rF;
PROCEDURE (VAR this: GDUtilDesc) m90Variable9019090pD90rD*(l90value90j2: LONGREAL): LONGREAL;
BEGIN
        RETURN l90value90j2;
    RETURN 0.0D0;
END m90Variable9019090pD90rD;
(*jparams GDUtil__m_Variable_1__pT_rT String*)
PROCEDURE (VAR this: GDUtilDesc) m90Variable9019090pT90rT*(l90value90j3: Object): Object;
BEGIN
        RETURN l90value90j3;
    RETURN NIL;
END m90Variable9019090pT90rT;
(*jparams GDUtil__m_VariableString_1__pT_rT String*)
PROCEDURE (VAR this: GDUtilDesc) m90VariableString9019090pT90rT*(l90string: Object): Object;
BEGIN
        RETURN l90string;
    RETURN NIL;
END m90VariableString9019090pT90rT;
(*jparams GDUtil__m_VariableString_1__pO_rT Object*)
PROCEDURE (VAR this: GDUtilDesc) m90VariableString9019090pO90rT*(l90anyType: Object): Object;
BEGIN
        RETURN jm90toString9009090h9090cObject(l90anyType);
    RETURN NIL;
END m90VariableString9019090pO90rT;
PROCEDURE (VAR this: GDUtilDesc) m90VariableString9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90VariableString9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90VariableChildCount9019090pAT90rI*(l90array: JObjArray): INTEGER;
BEGIN
        RETURN jr90alen(l90array);
    RETURN 0;
END m90VariableChildCount9019090pAT90rI;
PROCEDURE (VAR this: GDUtilDesc) m90VariableChildCount9019090pAI90rI*(l90array90j1: JIntArray): INTEGER;
BEGIN
        RETURN jr90alen(l90array90j1);
    RETURN 0;
END m90VariableChildCount9019090pAI90rI;
(*jparams GDUtil__m_GlobalVariable_1__pT_rT String*)
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariable9019090pT90rT*(l90value90j3: Object): Object;
BEGIN
        RETURN l90value90j3;
    RETURN NIL;
END m90GlobalVariable9019090pT90rT;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariable9019090pF90rF*(l90value90j1: REAL): REAL;
BEGIN
        RETURN l90value90j1;
    RETURN 0.0E0;
END m90GlobalVariable9019090pF90rF;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariable9019090pJ90rJ*(l90value90j4: LONGINT): LONGINT;
BEGIN
        RETURN l90value90j4;
    RETURN 0;
END m90GlobalVariable9019090pJ90rJ;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariable9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90GlobalVariable9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariableString9019090pI90rT*(l90value: INTEGER): Object;
BEGIN
        RETURN Integer9090s90toString9019090hI(l90value);
    RETURN NIL;
END m90GlobalVariableString9019090pI90rT;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariableString9019090pJ90rT*(l90value90j4: LONGINT): Object;
BEGIN
        RETURN Long9090s90toString9019090hJ(l90value90j4);
    RETURN NIL;
END m90GlobalVariableString9019090pJ90rT;
(*jparams GDUtil__m_GlobalVariableString_1__pT_rT String*)
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariableString9019090pT90rT*(l90value90j3: Object): Object;
BEGIN
        RETURN l90value90j3;
    RETURN NIL;
END m90GlobalVariableString9019090pT90rT;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariableChildCount9019090pAT90rI*(l90array: JObjArray): INTEGER;
BEGIN
        RETURN jr90alen(l90array);
    RETURN 0;
END m90GlobalVariableChildCount9019090pAT90rI;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariableChildCount9019090pAI90rI*(l90array90j1: JIntArray): INTEGER;
BEGIN
        RETURN jr90alen(l90array90j1);
    RETURN 0;
END m90GlobalVariableChildCount9019090pAI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVariableChildCount9019090pAJ90rI*(l90array90j2: JLongArray): INTEGER;
BEGIN
        RETURN jr90alen(l90array90j2);
    RETURN 0;
END m90GlobalVariableChildCount9019090pAJ90rI;
(*jparams GDUtil__m_GlobalVarToJSON_1__pT_rT String*)
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVarToJSON9019090pT90rT*(l90value90j3: Object): Object;
BEGIN
        RETURN l90value90j3;
    RETURN NIL;
END m90GlobalVarToJSON9019090pT90rT;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVarToJSON9019090pI90rT*(l90value: INTEGER): Object;
BEGIN
        RETURN Integer9090s90toString9019090hI(l90value);
    RETURN NIL;
END m90GlobalVarToJSON9019090pI90rT;
PROCEDURE (VAR this: GDUtilDesc) m90GlobalVarToJSON9019090pJ90rT*(l90value90j4: LONGINT): Object;
BEGIN
        RETURN Long9090s90toString9019090hJ(l90value90j4);
    RETURN NIL;
END m90GlobalVarToJSON9019090pJ90rT;
(*jparams GDUtil__m_ToJSONType_1__pO_rI GDStructure*)
PROCEDURE (VAR this: GDUtilDesc) m90ToJSONType9019090pO90rI*(l90value90j5: Object): INTEGER;
BEGIN
        RETURN jm90getJSONType9009090h9090cGDStructure(l90value90j5);
    RETURN 0;
END m90ToJSONType9019090pO90rI;
(*jparams GDUtil__m_ToJSON_1__pO_rT GDStructure*)
PROCEDURE (VAR this: GDUtilDesc) m90ToJSON9019090pO90rT*(l90value90j5: Object): Object;
BEGIN
        RETURN jm90toJSONAsString9009090h9090cGDStructure(l90value90j5);
    RETURN NIL;
END m90ToJSON9019090pO90rT;
(*jparams GDUtil__m_ToJSON_1__pT_rT String*)
PROCEDURE (VAR this: GDUtilDesc) m90ToJSON9019090pT90rT*(l90value90j3: Object): Object;
BEGIN
        RETURN l90value90j3;
    RETURN NIL;
END m90ToJSON9019090pT90rT;
PROCEDURE (VAR this: GDUtilDesc) m90ToJSON9019090pI90rT*(l90value: INTEGER): Object;
BEGIN
        RETURN Integer9090s90toString9019090hI(l90value);
    RETURN NIL;
END m90ToJSON9019090pI90rT;
PROCEDURE (VAR this: GDUtilDesc) m90ToJSON9019090pJ90rT*(l90value90j4: LONGINT): Object;
BEGIN
        RETURN Long9090s90toString9019090hJ(l90value90j4);
    RETURN NIL;
END m90ToJSON9019090pJ90rT;
PROCEDURE (VAR this: GDUtilDesc) m90SceneInstancesCount9019090pI90rI*(l90size: INTEGER): INTEGER;
BEGIN
        RETURN l90size;
    RETURN 0;
END m90SceneInstancesCount9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90MouseX9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getX9009090h9090cGPoint(jgetf90point9090cGameGlobalsFactory(this.f90gameGlobalsFactory));
    RETURN 0;
END m90MouseX9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90MouseY9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90getY9009090h9090cGPoint(jgetf90point9090cGameGlobalsFactory(this.f90gameGlobalsFactory));
    RETURN 0;
END m90MouseY9009090p90rI;
(*jparams GDUtil__m_MouseX_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90MouseX9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
  VAR
    l90zoom: LONGREAL;
    l90offset: INTEGER;
  PROCEDURE jif90N82086(): LONGREAL;
  BEGIN
    IF GDSceneGlobals9090s90hasCurrent9009090h() THEN RETURN jm90cameraZoom9019090hT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90layer) ELSE RETURN 1.0D0 END;
  END jif90N82086;
BEGIN
        l90zoom := jif90N82086();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90offset := (GDUtil9090u90MouseX9009090h(this.jself) - jr90idiv(GDUtil9090u90SceneWindowWidth9009090h(this.jself), 2));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (GDUtil9090u90CameraX9029090hTI(this.jself, l90layer, l90camera) + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90offset)) / l90zoom))));
    RETURN 0;
END m90MouseX9029090pTI90rI;
(*jparams GDUtil__m_MouseY_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90MouseY9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
  VAR
    l90zoom: LONGREAL;
    l90offset: INTEGER;
  PROCEDURE jif90N824099(): LONGREAL;
  BEGIN
    IF GDSceneGlobals9090s90hasCurrent9009090h() THEN RETURN jm90cameraZoom9019090hT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90layer) ELSE RETURN 1.0D0 END;
  END jif90N824099;
BEGIN
        l90zoom := jif90N824099();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90offset := (GDUtil9090u90MouseY9009090h(this.jself) - jr90idiv(GDUtil9090u90SceneWindowHeight9009090h(this.jself), 2));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (GDUtil9090u90CameraY9029090hTI(this.jself, l90layer, l90camera) + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90offset)) / l90zoom))));
    RETURN 0;
END m90MouseY9029090pTI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraCenterX9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraX9029090hTI(this.jself, jr90str(""), 0);
    RETURN 0;
END m90CameraCenterX9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraCenterY9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraY9029090hTI(this.jself, jr90str(""), 0);
    RETURN 0;
END m90CameraCenterY9009090p90rI;
(*jparams GDUtil__m_CameraCenterX_1__pT_rI String*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraCenterX9019090pT90rI*(l90layer: Object): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraX9029090hTI(this.jself, l90layer, 0);
    RETURN 0;
END m90CameraCenterX9019090pT90rI;
(*jparams GDUtil__m_CameraCenterY_1__pT_rI String*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraCenterY9019090pT90rI*(l90layer: Object): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraY9029090hTI(this.jself, l90layer, 0);
    RETURN 0;
END m90CameraCenterY9019090pT90rI;
(*jparams GDUtil__m_CameraCenterX_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraCenterX9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraX9029090hTI(this.jself, l90layer, l90camera);
    RETURN 0;
END m90CameraCenterX9029090pTI90rI;
(*jparams GDUtil__m_CameraCenterY_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraCenterY9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraY9029090hTI(this.jself, l90layer, l90camera);
    RETURN 0;
END m90CameraCenterY9029090pTI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraX9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraX9029090hTI(this.jself, jr90str(""), 0);
    RETURN 0;
END m90CameraX9009090p90rI;
(*jparams GDUtil__m_CameraX_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraX9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
  PROCEDURE jif90N83260(): INTEGER;
  BEGIN
    IF GDSceneGlobals9090s90hasCurrent9009090h() THEN RETURN jm90cameraLeft9019090hT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90layer) ELSE RETURN 0 END;
  END jif90N83260;
BEGIN
        RETURN ((jif90N83260()) + jr90idiv(GDUtil9090u90SceneWindowWidth9009090h(this.jself), 2));
    RETURN 0;
END m90CameraX9029090pTI90rI;
(*jparams GDUtil__m_CameraY_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraY9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
  PROCEDURE jif90N83433(): INTEGER;
  BEGIN
    IF GDSceneGlobals9090s90hasCurrent9009090h() THEN RETURN jm90cameraTop9019090hT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90layer) ELSE RETURN 0 END;
  END jif90N83433;
BEGIN
        RETURN ((jif90N83433()) + jr90idiv(GDUtil9090u90SceneWindowHeight9009090h(this.jself), 2));
    RETURN 0;
END m90CameraY9029090pTI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraWidth9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraWidth9029090hTI(this.jself, jr90str(""), 0);
    RETURN 0;
END m90CameraWidth9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90CameraHeight9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDUtil9090u90CameraHeight9029090hTI(this.jself, jr90str(""), 0);
    RETURN 0;
END m90CameraHeight9009090p90rI;
(*jparams GDUtil__m_CameraWidth_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraWidth9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN GDUtil9090u90SceneWindowWidth9009090h(this.jself);
    RETURN 0;
END m90CameraWidth9029090pTI90rI;
(*jparams GDUtil__m_CameraHeight_2__pTI_rI String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90CameraHeight9029090pTI90rI*(l90layer: Object; l90camera: INTEGER): INTEGER;
BEGIN
        RETURN GDUtil9090u90SceneWindowHeight9009090h(this.jself);
    RETURN 0;
END m90CameraHeight9029090pTI90rI;
(*jparams GDUtil__m_TimerElapsedTime_1__pO_rJ TimeDelayHelper*)
PROCEDURE (VAR this: GDUtilDesc) m90TimerElapsedTime9019090pO90rJ*(l90timeDelayHelper: Object): LONGINT;
BEGIN
        RETURN jr90ldiv(jm90getElapsed9019090hJ9090cTimeDelayHelper(l90timeDelayHelper, jgetf90lastStartTime9090cGameTickTimeDelayHelper(this.f90globalsGameTickTimeDelayHelper)), 1000);
    RETURN 0;
END m90TimerElapsedTime9019090pO90rJ;
PROCEDURE (VAR this: GDUtilDesc) m90GetArgumentAsNumber9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90GetArgumentAsNumber9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90trunc9019090pD90rI*(l90value90j2: LONGREAL): INTEGER;
BEGIN
        RETURN jr90d2i(l90value90j2);
    RETURN 0;
END m90trunc9019090pD90rI;
PROCEDURE (VAR this: GDUtilDesc) m90floor9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90floor9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90floor9019090pJ90rF*(l90value90j4: LONGINT): REAL;
BEGIN
        RETURN jr90d2f(l90value90j4);
    RETURN 0.0E0;
END m90floor9019090pJ90rF;
PROCEDURE (VAR this: GDUtilDesc) m90floor9019090pF90rF*(l90value90j1: REAL): REAL;
BEGIN
        RETURN jr90d2f(Math9090s90floor9019090hD(jr90d(l90value90j1)));
    RETURN 0.0E0;
END m90floor9019090pF90rF;
PROCEDURE (VAR this: GDUtilDesc) m90floor9019090pD90rI*(l90value90j2: LONGREAL): INTEGER;
BEGIN
        RETURN jr90d2i(Math9090s90floor9019090hD(l90value90j2));
    RETURN 0;
END m90floor9019090pD90rI;
PROCEDURE (VAR this: GDUtilDesc) m90mod9029090pDD90rF*(l90value90j2: LONGREAL; l90mod: LONGREAL): REAL;
BEGIN
        RETURN jr90d2f((jr90drem(l90value90j2, l90mod)));
    RETURN 0.0E0;
END m90mod9029090pDD90rF;
PROCEDURE (VAR this: GDUtilDesc) m90mod9029090pII90rI*(l90value: INTEGER; l90mod90j1: INTEGER): INTEGER;
BEGIN
        RETURN jr90irem(l90value, l90mod90j1);
    RETURN 0;
END m90mod9029090pII90rI;
PROCEDURE (VAR this: GDUtilDesc) m90XFromAngleAndDistance9029090pDD90rD*(l90degrees: LONGREAL; l90distance: LONGREAL): LONGREAL;
BEGIN
        RETURN (l90distance * Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(l90degrees)));
    RETURN 0.0D0;
END m90XFromAngleAndDistance9029090pDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90YFromAngleAndDistance9029090pDD90rD*(l90degrees: LONGREAL; l90distance: LONGREAL): LONGREAL;
BEGIN
        RETURN (l90distance * Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(l90degrees)));
    RETURN 0.0D0;
END m90YFromAngleAndDistance9029090pDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90AngleDifference9029090pDD90rD*(l90first: LONGREAL; l90second: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90IEEEremainder9029090hDD((l90first - l90second), 360.0D0);
    RETURN 0.0D0;
END m90AngleDifference9029090pDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90AngleBetweenPositions9049090pDDDD90rD*(l90x1: LONGREAL; l90y1: LONGREAL; l90x2: LONGREAL; l90y2: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD((l90y2 - l90y1), (l90x2 - l90x1)));
    RETURN 0.0D0;
END m90AngleBetweenPositions9049090pDDDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90clamp9039090pIII90rI*(l90value: INTEGER; l90minimum: INTEGER; l90maximum: INTEGER): INTEGER;
BEGIN
        RETURN Math9090s90min9029090hII(l90maximum, Math9090s90max9029090hII(l90minimum, l90value));
    RETURN 0;
END m90clamp9039090pIII90rI;
PROCEDURE (VAR this: GDUtilDesc) m90round9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90round9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90round9019090pJ90rJ*(l90value90j4: LONGINT): LONGINT;
BEGIN
        RETURN l90value90j4;
    RETURN 0;
END m90round9019090pJ90rJ;
PROCEDURE (VAR this: GDUtilDesc) m90round9019090pD90rJ*(l90value90j2: LONGREAL): LONGINT;
BEGIN
        RETURN Math9090s90round9019090hD(l90value90j2);
    RETURN 0;
END m90round9019090pD90rJ;
PROCEDURE (VAR this: GDUtilDesc) m90round9019090pF90rF*(l90value90j1: REAL): REAL;
BEGIN
        RETURN jr90d2f(Math9090s90round9019090hF(l90value90j1));
    RETURN 0.0E0;
END m90round9019090pF90rF;
PROCEDURE (VAR this: GDUtilDesc) m90abs9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN Math9090s90abs9019090hI(l90value);
    RETURN 0;
END m90abs9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90abs9019090pD90rD*(l90value90j2: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90abs9019090hD(l90value90j2);
    RETURN 0.0D0;
END m90abs9019090pD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90abs9019090pF90rF*(l90value90j1: REAL): REAL;
BEGIN
        RETURN Math9090s90abs9019090hF(l90value90j1);
    RETURN 0.0E0;
END m90abs9019090pF90rF;
PROCEDURE (VAR this: GDUtilDesc) m90log29019090pI90rD*(l90value: INTEGER): LONGREAL;
BEGIN
        RETURN Math9090s90log9019090hD(jr90d(l90value));
    RETURN 0.0D0;
END m90log29019090pI90rD;
PROCEDURE (VAR this: GDUtilDesc) m90sqrt9019090pD90rD*(l90value90j2: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90sqrt9019090hD(l90value90j2);
    RETURN 0.0D0;
END m90sqrt9019090pD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90sin9019090pD90rD*(l90angle: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90sin9019090hD(l90angle);
    RETURN 0.0D0;
END m90sin9019090pD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90cos9019090pD90rD*(l90angle: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90cos9019090hD(l90angle);
    RETURN 0.0D0;
END m90cos9019090pD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90min9029090pDD90rD*(l90first: LONGREAL; l90second: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90min9029090hDD(l90first, l90second);
    RETURN 0.0D0;
END m90min9029090pDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90max9029090pDD90rD*(l90first: LONGREAL; l90second: LONGREAL): LONGREAL;
BEGIN
        RETURN Math9090s90max9029090hDD(l90first, l90second);
    RETURN 0.0D0;
END m90max9029090pDD90rD;
PROCEDURE (VAR this: GDUtilDesc) m90min9029090pII90rI*(l90min90j1: INTEGER; l90max90j1: INTEGER): INTEGER;
BEGIN
        RETURN Math9090s90min9029090hII(l90min90j1, l90max90j1);
    RETURN 0;
END m90min9029090pII90rI;
PROCEDURE (VAR this: GDUtilDesc) m90max9029090pII90rI*(l90min90j1: INTEGER; l90max90j1: INTEGER): INTEGER;
BEGIN
        RETURN Math9090s90max9029090hII(l90min90j1, l90max90j1);
    RETURN 0;
END m90max9029090pII90rI;
PROCEDURE (VAR this: GDUtilDesc) m90ceil9019090pD90rI*(l90value90j2: LONGREAL): INTEGER;
BEGIN
        RETURN jr90d2i(Math9090s90ceil9019090hD(l90value90j2));
    RETURN 0;
END m90ceil9019090pD90rI;
PROCEDURE (VAR this: GDUtilDesc) m90ToRad9019090pD90rD*(l90angdeg: LONGREAL): LONGREAL;
BEGIN
        RETURN l90angdeg;
    RETURN 0.0D0;
END m90ToRad9019090pD90rD;
(*jparams GDUtil__m_Time_1__pT_rJ String*)
PROCEDURE (VAR this: GDUtilDesc) m90Time9019090pT90rJ*(l90field: Object): LONGINT;
  VAR
    l90now: Object;
    jsw90N86850: Object;
    jswcont90N86850: BOOLEAN;
BEGIN
        l90now := Date9090new9009090h();
        IF jr90exc # NIL THEN RETURN 0 END;
        jswcont90N86850 := FALSE;
        jsw90N86850 := l90field;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N86850 = jr90str("timestamp")) THEN
                RETURN jm90getTime9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("hour")) THEN
                RETURN jm90getHours9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("min")) THEN
                RETURN jm90getMinutes9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("sec")) THEN
                RETURN jm90getSeconds9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("mday")) THEN
                RETURN jm90getDate9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("mon")) THEN
                RETURN jm90getMonth9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("year")) THEN
                RETURN jm90getYear9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("wday")) THEN
                RETURN jm90getDay9009090h9090cDate(l90now);
            ELSIF (jsw90N86850 = jr90str("yday")) THEN
                RETURN jr90ldiv(((jm90getTime9009090h9090cDate(l90now) - jm90getTime9009090h9090cDate(Date9090new9039090hUII(jm90getYear9009090h9090cDate(l90now), 0, 0)))), jr90long(86400000));
            ELSE
                RETURN 0;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            EXIT;
        END;
    RETURN 0;
END m90Time9019090pT90rJ;
PROCEDURE (VAR this: GDUtilDesc) m90TimeFromStart9009090p90rJ*(): LONGINT;
BEGIN
        RETURN jr90ldiv(jm90getTimeFromStart9009090h9090cGameTickTimeDelayHelper(this.f90globalsGameTickTimeDelayHelper), 100);
    RETURN 0;
END m90TimeFromStart9009090p90rJ;
PROCEDURE (VAR this: GDUtilDesc) m90NewLine9009090p90rT*(): Object;
BEGIN
        RETURN jgetf90NEW90LINE9090cCommonSeps(this.f90commonSeps);
    RETURN NIL;
END m90NewLine9009090p90rT;
PROCEDURE (VAR this: GDUtilDesc) m90LastTouchId9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90LastTouchId9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90LastEndedTouchId9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90LastEndedTouchId9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90StartedTouchCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90startedTouches9009090h9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()));
    RETURN 0;
END m90StartedTouchCount9009090p90rI;
PROCEDURE (VAR this: GDUtilDesc) m90StartedTouchId9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        RETURN jm90startedId9019090hI9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90index);
    RETURN 0;
END m90StartedTouchId9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90TouchX9019090pI90rI*(l90touchId: INTEGER): INTEGER;
BEGIN
        RETURN jm90touchCoordinate9029090hIZ9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90touchId, TRUE);
    RETURN 0;
END m90TouchX9019090pI90rI;
PROCEDURE (VAR this: GDUtilDesc) m90TouchY9019090pI90rI*(l90touchId: INTEGER): INTEGER;
BEGIN
        RETURN jm90touchCoordinate9029090hIZ9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90touchId, FALSE);
    RETURN 0;
END m90TouchY9019090pI90rI;
(*jparams GDUtil__m_TouchX_3__pITI_rI _,String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90TouchX9039090pITI90rI*(l90touchId: INTEGER; l90name: Object; l90unknown: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90TouchX9019090hI(this.jself, l90touchId) + jm90cameraLeft9019090hT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90name));
    RETURN 0;
END m90TouchX9039090pITI90rI;
(*jparams GDUtil__m_TouchY_3__pITI_rI _,String,_*)
PROCEDURE (VAR this: GDUtilDesc) m90TouchY9039090pITI90rI*(l90touchId: INTEGER; l90name: Object; l90unknown: INTEGER): INTEGER;
BEGIN
        RETURN (GDUtil9090u90TouchY9019090hI(this.jself, l90touchId) + jm90cameraTop9019090hT9090cGDInstructionState(jgetf90instructions9090cGDSceneGlobals(GDSceneGlobals9090s90current9009090h()), l90name));
    RETURN 0;
END m90TouchY9039090pITI90rI;
(*jparams GDUtil__m_ToNumber_1__pT_rF String*)
PROCEDURE (VAR this: GDUtilDesc) m90ToNumber9019090pT90rF*(l90string: Object): REAL;
BEGIN
        RETURN Float9090s90parseFloat9019090hT(l90string);
    RETURN 0.0E0;
END m90ToNumber9019090pT90rF;
(*jparams GDUtil__m_StrLength_1__pT_rI String*)
PROCEDURE (VAR this: GDUtilDesc) m90StrLength9019090pT90rI*(l90string: Object): INTEGER;
BEGIN
        RETURN jm90length9009090h9090cString(l90string);
    RETURN 0;
END m90StrLength9019090pT90rI;
(*jparams GDUtil__m_StrFind_2__pTT_rI String,String*)
PROCEDURE (VAR this: GDUtilDesc) m90StrFind9029090pTT90rI*(l90string: Object; l90key: Object): INTEGER;
BEGIN
        RETURN jm90indexOf9019090hT9090cString(l90string, l90key);
    RETURN 0;
END m90StrFind9029090pTT90rI;
(*jparams GDUtil__m_StrReplaceAll_3__pTTT_rT String,String,String*)
PROCEDURE (VAR this: GDUtilDesc) m90StrReplaceAll9039090pTTT90rT*(l90string: Object; l90find: Object; l90replace: Object): Object;
BEGIN
        RETURN jm90replace9029090hTT9090cString(l90string, l90find, l90replace);
    RETURN NIL;
END m90StrReplaceAll9039090pTTT90rT;
(*jparams GDUtil__m_SubStr_3__pTII_rT String,_,_*)
PROCEDURE (VAR this: GDUtilDesc) m90SubStr9039090pTII90rT*(l90string: Object; l90startIndex: INTEGER; l90endIndex: INTEGER): Object;
BEGIN
        RETURN jm90substring9029090hII9090cString(l90string, l90startIndex, l90endIndex);
    RETURN NIL;
END m90SubStr9039090pTII90rT;
(*jparams GDUtil__m_ToString_1__pT_rT String*)
PROCEDURE (VAR this: GDUtilDesc) m90ToString9019090pT90rT*(l90value90j3: Object): Object;
BEGIN
        RETURN l90value90j3;
    RETURN NIL;
END m90ToString9019090pT90rT;
PROCEDURE (VAR this: GDUtilDesc) m90ToString9019090pI90rT*(l90value: INTEGER): Object;
BEGIN
        IF (GDUtil9090u90abs9019090hI(this.jself, l90value) > 499) THEN
            RETURN Integer9090s90toString9019090hI(l90value);
        ELSE
            RETURN jm90getString9019090hI9090cSmallIntegerSingletonFactory(this.f90smallIntegerSingletonFactory, l90value);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90ToString9019090pI90rT;
PROCEDURE (VAR this: GDUtilDesc) m90ToString9019090pJ90rT*(l90value90j4: LONGINT): Object;
BEGIN
        RETURN Long9090s90toString9019090hJ(l90value90j4);
    RETURN NIL;
END m90ToString9019090pJ90rT;
PROCEDURE (VAR this: GDUtilDesc) m90LargeNumberToString9019090pJ90rT*(l90value90j4: LONGINT): Object;
BEGIN
        RETURN Long9090s90toString9019090hJ(l90value90j4);
    RETURN NIL;
END m90LargeNumberToString9019090pJ90rT;
PROCEDURE (VAR this: GDUtilDesc) m90LargeNumberToString9019090pF90rT*(l90value90j1: REAL): Object;
BEGIN
        RETURN Long9090s90toString9019090hJ(jr90d2l(l90value90j1));
    RETURN NIL;
END m90LargeNumberToString9019090pF90rT;
PROCEDURE (VAR this: GDUtilDesc) m90ToString9019090pF90rT*(l90value90j1: REAL): Object;
BEGIN
        jm90delete9029090hII9090cStringMaker(this.f90fStringMaker, 0, jm90length9009090h9090cStringMaker(this.f90fStringMaker));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(jm90appendfloat9019090hF9090cStringMaker(this.f90fStringMaker, l90value90j1));
    RETURN NIL;
END m90ToString9019090pF90rT;
PROCEDURE (VAR this: GDUtilDesc) m90ToNotString9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90ToNotString9019090pI90rI;


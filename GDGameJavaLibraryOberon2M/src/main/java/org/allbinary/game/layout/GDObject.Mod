(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDObject extends Object*)
TYPE
  GDObject* = POINTER TO GDObjectDesc;
  GDObjectDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90noDecimalTrigTable*: Object;
    f90initialVariables*: Object;
    f90name*: Object;
    f90type*: Object;
    f90behaviorArray*: JObjArray;
    f90isBehaviorEnabledArray*: JBoolArray;
    f90hasBehaviorArray*: JBoolArray;
    f90offsetBehavior*: Object;
    f90xP*: INTEGER;
    f90yP*: INTEGER;
    f90zOrder*: INTEGER;
    f90placementDepthBase*: INTEGER;
    f90gdLayerName*: Object;
    f90sharedFrame*: JObjArray;
    f90rotationP*: REAL;
    f90rotationZP*: REAL;
    f90angleP*: INTEGER;
    f90movement90angle*: INTEGER;
    f90scaleX*: REAL;
    f90scaleY*: REAL;
    f90initScaleX*: REAL;
    f90initScaleY*: REAL;
    f90customScale*: REAL;
    f90maskAnchorX*: LONGREAL;
    f90maskAnchorY*: LONGREAL;
    f90animation*: INTEGER;
    f90video*: Object;
    f90turrets*: JObjArray;
    f90timeScale*: REAL;
    f90animationMixingDuration*: REAL;
    f90opacity*: REAL;
    f90basicColor*: Object;
    f90widthAtInitialScale*: INTEGER;
    f90heightAtInitialScale*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90halfWidth*: INTEGER;
    f90halfHeight*: INTEGER;
    f90updateSinceSetAngle*: BOOLEAN;
    f90forceAngle*: INTEGER;
    f90remainderX*: LONGREAL;
    f90remainderY*: LONGREAL;
    f90centeredParts*: JObjArray;
    f90animationParts*: JObjArray;
    f90orbitSurface*: BOOLEAN;
    f90boxOriginX*: LONGREAL;
    f90boxOriginY*: LONGREAL;
    f90centerAtOrigin*: BOOLEAN;
    f90offsetX*: REAL;
    f90offsetY*: REAL;
  END;
VAR
  GDObject9090sinit: BOOLEAN;
  GDObject9090sv90NO90SHARED90FRAME*: JObjArray;
  GDObject9090sv90NO90TURRETS*: JObjArray;
  GDObject9090sv90NO90PARTS*: JObjArray;
  GDObject9090sv90NO90ANIMATION90PARTS*: JObjArray;
PROCEDURE GDObject9090sget90NO90SHARED90FRAME*(): JObjArray; BEGIN GDObject9090clinit(); RETURN GDObject9090sv90NO90SHARED90FRAME END GDObject9090sget90NO90SHARED90FRAME;
PROCEDURE GDObject9090sset90NO90SHARED90FRAME*(v: JObjArray): JObjArray; BEGIN GDObject9090clinit(); GDObject9090sv90NO90SHARED90FRAME := v; RETURN v END GDObject9090sset90NO90SHARED90FRAME;
PROCEDURE GDObject9090sget90NO90TURRETS*(): JObjArray; BEGIN GDObject9090clinit(); RETURN GDObject9090sv90NO90TURRETS END GDObject9090sget90NO90TURRETS;
PROCEDURE GDObject9090sset90NO90TURRETS*(v: JObjArray): JObjArray; BEGIN GDObject9090clinit(); GDObject9090sv90NO90TURRETS := v; RETURN v END GDObject9090sset90NO90TURRETS;
PROCEDURE GDObject9090sget90NO90PARTS*(): JObjArray; BEGIN GDObject9090clinit(); RETURN GDObject9090sv90NO90PARTS END GDObject9090sget90NO90PARTS;
PROCEDURE GDObject9090sset90NO90PARTS*(v: JObjArray): JObjArray; BEGIN GDObject9090clinit(); GDObject9090sv90NO90PARTS := v; RETURN v END GDObject9090sset90NO90PARTS;
PROCEDURE GDObject9090sget90NO90ANIMATION90PARTS*(): JObjArray; BEGIN GDObject9090clinit(); RETURN GDObject9090sv90NO90ANIMATION90PARTS END GDObject9090sget90NO90ANIMATION90PARTS;
PROCEDURE GDObject9090sset90NO90ANIMATION90PARTS*(v: JObjArray): JObjArray; BEGIN GDObject9090clinit(); GDObject9090sv90NO90ANIMATION90PARTS := v; RETURN v END GDObject9090sset90NO90ANIMATION90PARTS;
PROCEDURE GDObject9090clinit*();
BEGIN
    IF GDObject9090sinit THEN RETURN END;
    GDObject9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDObject9090sv90NO90SHARED90FRAME := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDObject9090sv90NO90TURRETS := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDObject9090sv90NO90PARTS := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDObject9090sv90NO90ANIMATION90PARTS := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDObject9090clinit;
PROCEDURE GDObject9090initFields*(this: GDObject);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90noDecimalTrigTable := NoDecimalTrigTable9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90initialVariables := GDInitialVariables9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90behaviorArray := jr90newObjArray(jgetf90MAX9090cGDBehaviorUtil(GDBehaviorUtil9090s90getInstance9009090h()));
    IF jr90exc # NIL THEN RETURN END;
    this.f90isBehaviorEnabledArray := jr90newBoolArray(10);
    IF jr90exc # NIL THEN RETURN END;
    this.f90hasBehaviorArray := jr90newBoolArray(10);
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdLayerName := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90sharedFrame := GDObject9090sget90NO90SHARED90FRAME();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleX := 1.0E0;
    this.f90scaleY := 1.0E0;
    this.f90initScaleX := 1.0E0;
    this.f90initScaleY := 1.0E0;
    this.f90customScale := 1.0E0;
    this.f90video := GDVideoTimeline9090sget90EMPTY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90turrets := GDObject9090sget90NO90TURRETS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90timeScale := 1.0E0;
    this.f90opacity := 255.0E0;
    this.f90basicColor := jgetf90NULL90COLOR9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90forceAngle := 0;
    this.f90centeredParts := GDObject9090sget90NO90PARTS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationParts := GDObject9090sget90NO90ANIMATION90PARTS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90offsetX := jm90getInverseScale9009090h9090cGDConfig(GDConfig9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90offsetY := 1.00E0;
END GDObject9090initFields;
(*jparams GDObject__m_configureTurret_7__pTDDDDDZ_rV String,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDObjectDesc) m90configureTurret9079090pTDDDDDZ90rV*(l90name: Object; l90minimum: LONGREAL; l90maximum: LONGREAL; l90speedMax: LONGREAL; l90acceleration: LONGREAL; l90deceleration: LONGREAL; l90rotate: BOOLEAN);
  VAR
    l90configured: JObjArray;
BEGIN
        l90configured := jr90newObjArray((jr90alen(this.f90turrets) + 1));
        IF jr90exc # NIL THEN RETURN END;
        System9090s90arraycopy9059090hAOIAOII(this.f90turrets, 0, l90configured, 0, jr90alen(this.f90turrets));
        IF jr90exc # NIL THEN RETURN END;
        l90configured.a[jr90alen(this.f90turrets)] := GDTurret9090new9079090hTDDDDDZ(l90name, l90minimum, l90maximum, l90speedMax, l90acceleration, l90deceleration, l90rotate);
        IF jr90exc # NIL THEN RETURN END;
        this.f90turrets := l90configured;
END m90configureTurret9079090pTDDDDDZ90rV;
(*jparams GDObject__m_turret_1__pT_rO String*)
PROCEDURE (VAR this: GDObjectDesc) m90turret9019090pT90rO*(l90name: Object): Object;
  VAR
    l90turret: Object;
    jfi90N84683: INTEGER;
    jfit90N84683: JObjArray;
BEGIN
        jfit90N84683 := this.f90turrets;
        jfi90N84683 := 0;
        LOOP
            IF jfi90N84683 >= jfit90N84683.jlen THEN EXIT END;
            l90turret := jfit90N84683.a[jfi90N84683]; jfi90N84683 := jfi90N84683 + 1;
            IF jm90equals9019090hT9090cString(jgetf90name9090cGDTurret(l90turret), l90name) THEN
                RETURN l90turret;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unknown turret "), l90name)));
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90turret9019090pT90rO;
PROCEDURE (VAR this: GDObjectDesc) m90configureClip9059090pIIDZD90rV*(l90frames: INTEGER; l90strip: INTEGER; l90rate: LONGREAL; l90loop: BOOLEAN; l90volume: LONGREAL);
BEGIN
        this.f90video := GDVideoTimeline9090new9059090hIIDZD(l90frames, l90strip, l90rate, l90loop, l90volume);
        IF jr90exc # NIL THEN RETURN END;
END m90configureClip9059090pIIDZD90rV;
PROCEDURE GDObject9090init9049090pIITT*(this: GDObject; l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object);
  VAR
    l90features: Object;
    l90openGLFeatureFactory: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDObject9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90name := l90name;
        this.f90type := l90type;
        GDObject9090u90updateSize9029090hII(this, l90width, l90height);
        IF jr90exc # NIL THEN RETURN END;
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) THEN
            this.f90offsetBehavior := BaseOffsetBehavior9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90offsetBehavior := OffsetBehavior9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDObject9090init9049090pIITT;
PROCEDURE GDObject9090new9049090pIITT*(l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object): Object;
  VAR this: GDObject;
BEGIN
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDObject9090init9049090pIITT(this, l90width, l90height, l90name, l90type);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDObject9090new9049090pIITT;
(*jparams GDObject__m_set_4__pTDDI_rV String,_,_,_*)
PROCEDURE (VAR this: GDObjectDesc) m90set9049090pTDDI90rV*(l90unknown: Object; l90x: LONGREAL; l90y: LONGREAL; l90zOrder: INTEGER);
BEGIN
        GDObject9090u90set9049090hTIII(this.jself, l90unknown, jr90d2i(l90x), jr90d2i(l90y), l90zOrder);
        IF jr90exc # NIL THEN RETURN END;
END m90set9049090pTDDI90rV;
(*jparams GDObject__m_set_4__pTIII_rV String,_,_,_*)
PROCEDURE (VAR this: GDObjectDesc) m90set9049090pTIII90rV*(l90unknown: Object; l90x90j1: INTEGER; l90y90j1: INTEGER; l90zOrder: INTEGER);
BEGIN
        this.f90xP := l90x90j1;
        this.f90yP := l90y90j1;
        this.f90remainderX := 0.0D0;
        this.f90remainderY := 0.0D0;
        this.f90zOrder := l90zOrder;
        this.f90placementDepthBase := 0;
END m90set9049090pTIII90rV;
PROCEDURE (VAR this: GDObjectDesc) m90updateScale9029090pFF90rV*(l90scaleX: REAL; l90scaleY: REAL);
BEGIN
        this.f90initScaleX := l90scaleX;
        this.f90initScaleY := l90scaleY;
        GDObject9090u90updateSize9029090hII(this.jself, jr90d2i(((jr90d2f(jr90d(jr90d2f(this.f90width))) * l90scaleX))), jr90d2i(((jr90d2f(jr90d(jr90d2f(this.f90height))) * l90scaleY))));
        IF jr90exc # NIL THEN RETURN END;
END m90updateScale9029090pFF90rV;
PROCEDURE (VAR this: GDObjectDesc) m90updateSize9029090pII90rV*(l90width: INTEGER; l90height: INTEGER);
BEGIN
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90halfWidth := jr90idiv(l90width, 2);
        IF jr90exc # NIL THEN RETURN END;
        this.f90halfHeight := jr90idiv(l90height, 2);
        IF jr90exc # NIL THEN RETURN END;
END m90updateSize9029090pII90rV;
(*jparams GDObject__m_hasEffect_1__pT_rZ String*)
PROCEDURE (VAR this: GDObjectDesc) m90hasEffect9019090pT90rZ*(l90name: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90hasEffect9019090pT90rZ;
PROCEDURE (VAR this: GDObjectDesc) m90usesMultipleDirections9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90usesMultipleDirections9009090p90rZ;
PROCEDURE (VAR this: GDObjectDesc) m90Direction9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDObject9090u90directionOrAngle9009090h(this.jself);
    RETURN 0;
END m90Direction9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90Animation9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90animation;
    RETURN 0;
END m90Animation9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90directionOrAngle9009090p90rI*(): INTEGER;
  VAR
    l90angle: INTEGER;
    l90normalized: INTEGER;
BEGIN
        l90angle := GDObject9090u90Angle9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF GDObject9090u90usesMultipleDirections9009090h(this.jself) THEN
            l90normalized := jr90irem((((jr90irem(l90angle, 360)) + 360)), 360);
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN jr90irem((jr90idiv(((l90normalized + 22)), 45)), 8);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90angle;
    RETURN 0;
END m90directionOrAngle9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90ForceAngle9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90forceAngle;
    RETURN 0;
END m90ForceAngle9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90animationFrameCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90animationFrameCount9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90setAnimationByIndex9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
BEGIN
        RETURN GDObject9090u90setAnimation9019090hO(this.jself, GDObject9090u90getAnimationFromIndex9019090hI(this.jself, l90index));
    RETURN FALSE;
END m90setAnimationByIndex9019090pI90rZ;
PROCEDURE (VAR this: GDObjectDesc) m90getAnimationFromIndex9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
        RETURN jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    RETURN NIL;
END m90getAnimationFromIndex9019090pI90rT;
(*jparams GDObject__m_getAnimation_1__pT_rT String*)
PROCEDURE (VAR this: GDObjectDesc) m90getAnimation9019090pT90rT*(l90animationName: Object): Object;
BEGIN
        jr90throw(RuntimeException9090new9009090h());
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90getAnimation9019090pT90rT;
(*jparams GDObject__m_setAnimation_1__pT_rZ String*)
PROCEDURE (VAR this: GDObjectDesc) m90setAnimation9019090pT90rZ*(l90animationName: Object): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90setAnimation9019090pT90rZ;
(*jparams GDObject__m_Width_1__pO_rI Graphics*)
PROCEDURE (VAR this: GDObjectDesc) m90Width9019090pO90rI*(l90graphicsCanBeNull: Object): INTEGER;
BEGIN
        RETURN this.f90width;
    RETURN 0;
END m90Width9019090pO90rI;
(*jparams GDObject__m_Height_1__pO_rI Graphics*)
PROCEDURE (VAR this: GDObjectDesc) m90Height9019090pO90rI*(l90graphicsCanBeNull: Object): INTEGER;
BEGIN
        RETURN this.f90height;
    RETURN 0;
END m90Height9019090pO90rI;
PROCEDURE (VAR this: GDObjectDesc) m90addX9019090pD90rV*(l90change: LONGREAL);
  VAR
    l90delta: INTEGER;
BEGIN
        this.f90remainderX := (this.f90remainderX + l90change);
        IF jr90exc # NIL THEN RETURN END;
        l90delta := jr90l2i(Math9090s90round9019090hD(this.f90remainderX));
        IF jr90exc # NIL THEN RETURN END;
        this.f90remainderX := (this.f90remainderX - jr90d(jr90d(l90delta)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90xP := (this.f90xP + l90delta);
        IF jr90exc # NIL THEN RETURN END;
END m90addX9019090pD90rV;
PROCEDURE (VAR this: GDObjectDesc) m90setX9019090pD90rV*(l90x: LONGREAL);
BEGIN
        GDObject9090u90setX9019090hI(this.jself, jr90d2i(l90x));
        IF jr90exc # NIL THEN RETURN END;
END m90setX9019090pD90rV;
PROCEDURE (VAR this: GDObjectDesc) m90setX9019090pI90rV*(l90x90j1: INTEGER);
BEGIN
        this.f90xP := l90x90j1;
END m90setX9019090pI90rV;
PROCEDURE (VAR this: GDObjectDesc) m90addY9019090pD90rV*(l90change: LONGREAL);
  VAR
    l90delta: INTEGER;
BEGIN
        this.f90remainderY := (this.f90remainderY + l90change);
        IF jr90exc # NIL THEN RETURN END;
        l90delta := jr90l2i(Math9090s90round9019090hD(this.f90remainderY));
        IF jr90exc # NIL THEN RETURN END;
        this.f90remainderY := (this.f90remainderY - jr90d(jr90d(l90delta)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90yP := (this.f90yP + l90delta);
        IF jr90exc # NIL THEN RETURN END;
END m90addY9019090pD90rV;
PROCEDURE (VAR this: GDObjectDesc) m90setY9019090pD90rV*(l90y: LONGREAL);
BEGIN
        GDObject9090u90setY9019090hI(this.jself, jr90d2i(l90y));
        IF jr90exc # NIL THEN RETURN END;
END m90setY9019090pD90rV;
PROCEDURE (VAR this: GDObjectDesc) m90setY9019090pI90rV*(l90y90j1: INTEGER);
BEGIN
        this.f90yP := l90y90j1;
END m90setY9019090pI90rV;
PROCEDURE (VAR this: GDObjectDesc) m90X9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90xP;
    RETURN 0;
END m90X9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90Y9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90yP;
    RETURN 0;
END m90Y9009090p90rI;
(*jparams GDObject__m_AngleToObject_1__pO_rI GDObject*)
PROCEDURE (VAR this: GDObjectDesc) m90AngleToObject9019090pO90rI*(l90other: Object): INTEGER;
BEGIN
        RETURN GDObject9090u90AngleToPosition9029090hII(this.jself, jm90CenterX9009090h9090cGDObject(l90other), jm90CenterY9009090h9090cGDObject(l90other));
    RETURN 0;
END m90AngleToObject9019090pO90rI;
PROCEDURE (VAR this: GDObjectDesc) m90AngleToPosition9029090pII90rI*(l90x90j1: INTEGER; l90y90j1: INTEGER): INTEGER;
BEGIN
        RETURN jr90l2i(Math9090s90round9019090hD(Math9090s90toDegrees9019090hD(Math9090s90atan29029090hII((l90y90j1 - GDObject9090u90CenterY9009090h(this.jself)), (l90x90j1 - GDObject9090u90CenterX9009090h(this.jself))))));
    RETURN 0;
END m90AngleToPosition9029090pII90rI;
PROCEDURE (VAR this: GDObjectDesc) m90BoundingBoxLeft9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDObject9090u90X9009090h(this.jself);
    RETURN 0;
END m90BoundingBoxLeft9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90BoundingBoxBottom9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDObject9090u90Y29009090h(this.jself);
    RETURN 0;
END m90BoundingBoxBottom9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90BoundingBoxTop9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDObject9090u90Y9009090h(this.jself);
    RETURN 0;
END m90BoundingBoxTop9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90XFromAngleAndDistance9029090pDD90rD*(l90degrees: LONGREAL; l90distance: LONGREAL): LONGREAL;
BEGIN
        RETURN (jr90d(jr90d(GDObject9090u90CenterX9009090h(this.jself))) + (l90distance * Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(l90degrees))));
    RETURN 0.0D0;
END m90XFromAngleAndDistance9029090pDD90rD;
PROCEDURE (VAR this: GDObjectDesc) m90YFromAngleAndDistance9029090pDD90rD*(l90degrees: LONGREAL; l90distance: LONGREAL): LONGREAL;
BEGIN
        RETURN (jr90d(jr90d(GDObject9090u90CenterY9009090h(this.jself))) + (l90distance * Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(l90degrees))));
    RETURN 0.0D0;
END m90YFromAngleAndDistance9029090pDD90rD;
PROCEDURE (VAR this: GDObjectDesc) m90BoundingBoxCenterX9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDObject9090u90CenterX9009090h(this.jself);
    RETURN 0;
END m90BoundingBoxCenterX9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90BoundingBoxCenterY9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDObject9090u90CenterY9009090h(this.jself);
    RETURN 0;
END m90BoundingBoxCenterY9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90BoundingBoxRight9009090p90rI*(): INTEGER;
BEGIN
        RETURN GDObject9090u90X29009090h(this.jself);
    RETURN 0;
END m90BoundingBoxRight9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90ScaleX9009090p90rF*(): REAL;
BEGIN
        RETURN this.f90scaleX;
    RETURN 0.0E0;
END m90ScaleX9009090p90rF;
PROCEDURE (VAR this: GDObjectDesc) m90ScaleY9009090p90rF*(): REAL;
BEGIN
        RETURN this.f90scaleY;
    RETURN 0.0E0;
END m90ScaleY9009090p90rF;
PROCEDURE (VAR this: GDObjectDesc) m90collisionParts9009090p90rAD2*(): JObjArray;
  PROCEDURE jif90N8997997(): JObjArray;
  BEGIN
    IF ((this.f90animation >= 0) & (this.f90animation < jr90alen(this.f90animationParts))) THEN RETURN jr90toObjArray(this.f90animationParts.a[this.f90animation]) ELSE RETURN this.f90centeredParts END;
  END jif90N8997997;
BEGIN
        RETURN jif90N8997997();
    RETURN NIL;
END m90collisionParts9009090p90rAD2;
(*jparams GDObject__m_intersectsCenteredParts_1__pO_rZ GDObject*)
PROCEDURE (VAR this: GDObjectDesc) m90intersectsCenteredParts9019090pO90rZ*(l90box: Object): BOOLEAN;
  VAR
    l90cx: LONGREAL;
    l90cy: LONGREAL;
    l90halfWidth90j1: LONGREAL;
    l90halfHeight90j1: LONGREAL;
    l90separated: BOOLEAN;
    l90next: INTEGER;
    l90nx: LONGREAL;
    l90ny: LONGREAL;
    l90radius: LONGREAL;
    l90min: LONGREAL;
    l90max: LONGREAL;
    l90distance: LONGREAL;
    l90point: INTEGER;
    l90edge: INTEGER;
    l90vertices: JDoubleArray;
    jfi90N990525: INTEGER;
    jfit90N990525: JObjArray;
    jbrk90N990560: BOOLEAN;
  PROCEDURE ^ jif90N990586(): INTEGER;
  PROCEDURE ^ jif90N9906799(): LONGREAL;
  PROCEDURE ^ jif90N990765(): INTEGER;
  PROCEDURE ^ jif90N990831(): LONGREAL;
  PROCEDURE ^ jif90N99089999(): INTEGER;
  PROCEDURE jif90N990586(): INTEGER;
  BEGIN
    IF ((l90edge + 2) = jr90alen(l90vertices)) THEN RETURN 0 ELSE RETURN (l90edge + 2) END;
  END jif90N990586;
  PROCEDURE jif90N9906799(): LONGREAL;
  BEGIN
    IF (l90edge < 0) THEN RETURN (jif90N990765()) ELSE RETURN (l90vertices.a[(l90next + 1)] - l90vertices.a[(l90edge + 1)]) END;
  END jif90N9906799;
  PROCEDURE jif90N990765(): INTEGER;
  BEGIN
    IF (l90edge = (-4)) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N990765;
  PROCEDURE jif90N990831(): LONGREAL;
  BEGIN
    IF (l90edge < 0) THEN RETURN (jif90N99089999()) ELSE RETURN (l90vertices.a[l90edge] - l90vertices.a[l90next]) END;
  END jif90N990831;
  PROCEDURE jif90N99089999(): INTEGER;
  BEGIN
    IF (l90edge = (-2)) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N99089999;
BEGIN
        IF ((this.f90scaleX = jr90d2f(jr90d(0.0E0))) OR (this.f90scaleY = jr90d2f(jr90d(0.0E0)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cx := (((((jr90d(jm90X9009090h9090cGDObject(l90box)) + (jr90d(jgetf90width9090cGDObject(l90box)) * 0.5D0)) - (jgetf90boxOriginX9090cGDObject(l90box) * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(l90box)))) - jr90d(GDObject9090u90X9009090h(this.jself)))) / this.f90scaleX);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cy := (((((jr90d(jm90Y9009090h9090cGDObject(l90box)) + (jr90d(jgetf90height9090cGDObject(l90box)) * 0.5D0)) - (jgetf90boxOriginY9090cGDObject(l90box) * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(l90box)))) - jr90d(GDObject9090u90Y9009090h(this.jself)))) / this.f90scaleY);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90halfWidth90j1 := Math9090s90abs9019090hD(((jr90d(jgetf90width9090cGDObject(l90box)) * 0.5D0) / this.f90scaleX));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90halfHeight90j1 := Math9090s90abs9019090hD(((jr90d(jgetf90height9090cGDObject(l90box)) * 0.5D0) / this.f90scaleY));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N990525 := GDObject9090u90collisionParts9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N990525 := 0;
        LOOP
            IF jfi90N990525 >= jfit90N990525.jlen THEN EXIT END;
            l90vertices := jr90toDoubleArray(jfit90N990525.a[jfi90N990525]); jfi90N990525 := jfi90N990525 + 1;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90separated := FALSE;
            l90edge := (-4);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jbrk90N990560 := FALSE;
            LOOP
                IF ~((l90edge < jr90alen(l90vertices))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                l90next := jif90N990586();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90nx := jif90N9906799();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90ny := jif90N990831();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90nx = jr90d(0.0D0)) & (l90ny = jr90d(0.0D0))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90radius := ((l90halfWidth90j1 * Math9090s90abs9019090hD(l90nx)) + (l90halfHeight90j1 * Math9090s90abs9019090hD(l90ny)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90min := Double9090sget90POSITIVE90INFINITY();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90max := Double9090sget90NEGATIVE90INFINITY();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90point := 0;
            WHILE (l90point < jr90alen(l90vertices)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                    l90distance := ((((l90vertices.a[l90point] - l90cx)) * l90nx) + (((l90vertices.a[(l90point + 1)] - l90cy)) * l90ny));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90min := Math9090s90min9029090hDD(l90min, l90distance);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90max := Math9090s90max9029090hDD(l90max, l90distance);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                l90point := (l90point + 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90min > l90radius) OR (l90max < (-l90radius))) THEN
                    l90separated := TRUE;
                    jbrk90N990560 := TRUE; EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                IF jbrk90N990560 THEN EXIT END;
                l90edge := (l90edge + 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF (~l90separated) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90intersectsCenteredParts9019090pO90rZ;
PROCEDURE (VAR this: GDObjectDesc) m90rotateAboutOrigin9029090pDD90rV*(l90originX: LONGREAL; l90originY: LONGREAL);
  VAR
    l90radians: LONGREAL;
    l90cosine: LONGREAL;
    l90sine: LONGREAL;
    l90x: LONGREAL;
    l90y: LONGREAL;
BEGIN
        this.f90centerAtOrigin := TRUE;
        l90radians := Math9090s90toRadians9019090hI(GDObject9090u90Angle9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
        l90cosine := Math9090s90cos9019090hD(l90radians);
        IF jr90exc # NIL THEN RETURN END;
        l90sine := Math9090s90sin9019090hD(l90radians);
        IF jr90exc # NIL THEN RETURN END;
        l90x := ((jr90d(jr90d(this.f90width)) * 0.5D0) - l90originX);
        IF jr90exc # NIL THEN RETURN END;
        l90y := ((jr90d(jr90d(this.f90height)) * 0.5D0) - l90originY);
        IF jr90exc # NIL THEN RETURN END;
        this.f90boxOriginX := ((jr90d(jr90d(this.f90width)) * 0.5D0) - (((l90x * l90cosine) - (l90y * l90sine))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90boxOriginY := ((jr90d(jr90d(this.f90height)) * 0.5D0) - (((l90x * l90sine) + (l90y * l90cosine))));
        IF jr90exc # NIL THEN RETURN END;
END m90rotateAboutOrigin9029090pDD90rV;
PROCEDURE (VAR this: GDObjectDesc) m90CenterX9009090p90rI*(): INTEGER;
  PROCEDURE jif90N992456(): INTEGER;
  BEGIN
    IF this.f90centerAtOrigin THEN RETURN GDObject9090u90X9009090h(this.jself) ELSE RETURN ((GDObject9090u90X9009090h(this.jself) + jr90idiv(this.f90width, 2)) - jr90d2i(((jr90d(jr90d(this.f90width)) * this.f90maskAnchorX)))) END;
  END jif90N992456;
BEGIN
        RETURN jif90N992456();
    RETURN 0;
END m90CenterX9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90CenterY9009090p90rI*(): INTEGER;
  PROCEDURE jif90N9925992(): INTEGER;
  BEGIN
    IF this.f90centerAtOrigin THEN RETURN GDObject9090u90Y9009090h(this.jself) ELSE RETURN ((GDObject9090u90Y9009090h(this.jself) + jr90idiv(this.f90height, 2)) - jr90d2i(((jr90d(jr90d(this.f90height)) * this.f90maskAnchorY)))) END;
  END jif90N9925992;
BEGIN
        RETURN jif90N9925992();
    RETURN 0;
END m90CenterY9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90X29009090p90rI*(): INTEGER;
BEGIN
        RETURN (this.f90xP + this.f90width);
    RETURN 0;
END m90X29009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90Y29009090p90rI*(): INTEGER;
BEGIN
        RETURN (this.f90yP + this.f90height);
    RETURN 0;
END m90Y29009090p90rI;
(*jparams GDObject__m_PointX_1__pO_rI GPoint*)
PROCEDURE (VAR this: GDObjectDesc) m90PointX9019090pO90rI*(l90point90j1: Object): INTEGER;
  VAR
    l90adjustedAngle: INTEGER;
    l90x90j1: INTEGER;
BEGIN
        l90adjustedAngle := this.f90angleP;
        WHILE (l90adjustedAngle > 359) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90adjustedAngle := (l90adjustedAngle - 360);
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        WHILE (l90adjustedAngle < 0) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90adjustedAngle := (l90adjustedAngle + 360);
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90x90j1 := jr90idiv(jr90l2i(((jm90cos9019090hI9090cNoDecimalTrigTable(this.f90noDecimalTrigTable, l90adjustedAngle) * (((jm90getX9009090h9090cGPoint(l90point90j1) - this.f90halfWidth) - (jr90idiv(this.f90halfWidth, 2))))))), jgetf90SCALE9090cNoDecimalTrigTable(this.f90noDecimalTrigTable));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90d2i((((jr90d2f(jr90d(jr90d2f(this.f90xP))) + ((jr90d2f(jr90d(jr90d2f(l90x90j1))) * this.f90offsetX))) + jr90d2f(jr90d(jm90PointX9019090hI9090cBaseOffsetBehavior(this.f90offsetBehavior, this.f90halfWidth))))));
    RETURN 0;
END m90PointX9019090pO90rI;
(*jparams GDObject__m_PointY_1__pO_rI GPoint*)
PROCEDURE (VAR this: GDObjectDesc) m90PointY9019090pO90rI*(l90point90j1: Object): INTEGER;
  VAR
    l90adjustedAngle: INTEGER;
    l90y90j1: INTEGER;
BEGIN
        l90adjustedAngle := this.f90angleP;
        WHILE (l90adjustedAngle > 359) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90adjustedAngle := (l90adjustedAngle - 360);
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        WHILE (l90adjustedAngle < 0) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90adjustedAngle := (l90adjustedAngle + 360);
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (jm90getX9009090h9090cGPoint(l90point90j1) > this.f90halfWidth) THEN
            l90y90j1 := jr90idiv(jr90l2i(((jm90sin9019090hI9090cNoDecimalTrigTable(this.f90noDecimalTrigTable, l90adjustedAngle) * ((jm90getY9009090h9090cGPoint(l90point90j1) - (jr90idiv(this.f90halfHeight, 2))))))), jgetf90SCALE9090cNoDecimalTrigTable(this.f90noDecimalTrigTable));
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN jr90d2i((((jr90d2f(jr90d(jr90d2f(this.f90yP))) + ((jr90d2f(jr90d(jr90d2f(l90y90j1))) * this.f90offsetY))) + jr90d2f(jr90d(jm90PointY9019090hI9090cBaseOffsetBehavior(this.f90offsetBehavior, this.f90halfHeight))))));
        ELSE
            l90y90j1 := jr90idiv(jr90l2i(((jm90sin9019090hI9090cNoDecimalTrigTable(this.f90noDecimalTrigTable, l90adjustedAngle) * (-((jm90getY9009090h9090cGPoint(l90point90j1) - (jr90idiv(this.f90halfHeight, 2)))))))), jgetf90SCALE9090cNoDecimalTrigTable(this.f90noDecimalTrigTable));
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN jr90d2i((((jr90d2f(jr90d(jr90d2f(this.f90yP))) + ((jr90d2f(jr90d(jr90d2f(l90y90j1))) * this.f90offsetY))) + jr90d2f(jr90d(jm90PointY9019090hI9090cBaseOffsetBehavior(this.f90offsetBehavior, this.f90halfHeight))))));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
    RETURN 0;
END m90PointY9019090pO90rI;
PROCEDURE (VAR this: GDObjectDesc) m90setAngle9019090pI90rV*(l90angle90j1: INTEGER);
BEGIN
        this.f90angleP := l90angle90j1;
END m90setAngle9019090pI90rV;
(*jparams GDObject__m_setAngle_2__pIO_rV _,GDGameLayer*)
PROCEDURE (VAR this: GDObjectDesc) m90setAngle9029090pIO90rV*(l90angle90j1: INTEGER; l90gameLayer: Object);
  VAR
    l90adjustedAngle90j1: INTEGER;
    l90change90j1: INTEGER;
BEGIN
        this.f90updateSinceSetAngle := FALSE;
        l90adjustedAngle90j1 := l90angle90j1;
        WHILE (l90adjustedAngle90j1 > 359) DO
            IF jr90exc # NIL THEN RETURN END;
            l90adjustedAngle90j1 := jr90i16((l90adjustedAngle90j1 - 360));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90adjustedAngle90j1 < 0) DO
            IF jr90exc # NIL THEN RETURN END;
            l90adjustedAngle90j1 := jr90i16((l90adjustedAngle90j1 + 360));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90change90j1 := jr90i16(((l90adjustedAngle90j1 - this.f90angleP)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90angleP := l90adjustedAngle90j1;
        jm90setRotation9019090hI9090cGDGameLayer(l90gameLayer, l90change90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90setAngle9029090pIO90rV;
(*jparams GDObject__m_Angle_1__pO_rI GDGameLayer*)
PROCEDURE (VAR this: GDObjectDesc) m90Angle9019090pO90rI*(l90gameLayer: Object): INTEGER;
BEGIN
        RETURN this.f90angleP;
    RETURN 0;
END m90Angle9019090pO90rI;
PROCEDURE (VAR this: GDObjectDesc) m90Angle9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90angleP;
    RETURN 0;
END m90Angle9009090p90rI;
PROCEDURE (VAR this: GDObjectDesc) m90Variable9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90Variable9019090pI90rI;
PROCEDURE (VAR this: GDObjectDesc) m90Variable9019090pF90rF*(l90value90j1: REAL): REAL;
BEGIN
        RETURN l90value90j1;
    RETURN 0.0E0;
END m90Variable9019090pF90rF;
PROCEDURE (VAR this: GDObjectDesc) m90VariableChildCount9019090pAI90rI*(l90array: JIntArray): INTEGER;
BEGIN
        RETURN jr90alen(l90array);
    RETURN 0;
END m90VariableChildCount9019090pAI90rI;
PROCEDURE (VAR this: GDObjectDesc) m90VariableChildCount9019090pAT90rI*(l90array90j1: JObjArray): INTEGER;
BEGIN
        RETURN jr90alen(l90array90j1);
    RETURN 0;
END m90VariableChildCount9019090pAT90rI;
PROCEDURE (VAR this: GDObjectDesc) m90ObjectName9009090p90rT*(): Object;
BEGIN
        RETURN this.f90name;
    RETURN NIL;
END m90ObjectName9009090p90rT;
PROCEDURE (VAR this: GDObjectDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDObjectDesc) m90getBehavior9019090pI90rO*(l90index: INTEGER): Object;
BEGIN
        RETURN jcast90GDBehavior(this.f90behaviorArray.a[l90index]);
    RETURN NIL;
END m90getBehavior9019090pI90rO;
PROCEDURE (VAR this: GDObjectDesc) m90toShortString9009090p90rT*(): Object;
  VAR
    l90commonSeps: Object;
    l90gdObjectStrings: Object;
    l90positionStrings: Object;
    l90commonLabels: Object;
    l90stringBuilder: Object;
BEGIN
        l90commonSeps := CommonSeps9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gdObjectStrings := GDObjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90positionStrings := PositionStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90commonLabels := CommonLabels9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90stringBuilder := StringMaker9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90GDOBJECT9090cGDObjectStrings(l90gdObjectStrings)), jgetf90COLON9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), this.f90name), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90X90LABEL9090cPositionStrings(l90positionStrings)), this.f90xP), jgetf90Y90LABEL9090cPositionStrings(l90positionStrings)), this.f90yP), jgetf90WIDTH90LABEL9090cCommonLabels(l90commonLabels)), this.f90width), jgetf90HEIGHT90LABEL9090cCommonLabels(l90commonLabels)), this.f90height));
    RETURN NIL;
END m90toShortString9009090p90rT;
PROCEDURE (VAR this: GDObjectDesc) m90toString9009090p90rT*(): Object;
  VAR
    l90commonSeps: Object;
    l90graphicsStrings: Object;
    l90positionStrings: Object;
    l90commonLabels: Object;
    l90gdObjectStrings: Object;
    l90stringBuilder: Object;
BEGIN
        l90commonSeps := CommonSeps9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90graphicsStrings := GraphicsStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90positionStrings := PositionStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90commonLabels := CommonLabels9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gdObjectStrings := GDObjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90stringBuilder := StringMaker9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(jm90appendfloat9019090hF9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendfloat9019090hF9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90GDOBJECT9090cGDObjectStrings(l90gdObjectStrings)), jgetf90COLON9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), this.f90name), GDObject9090u90hashCode9009090h(this.jself)), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90X90LABEL9090cPositionStrings(l90positionStrings)), this.f90xP), jgetf90Y90LABEL9090cPositionStrings(l90positionStrings)), this.f90yP), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90Z90LABEL9090cPositionStrings(l90positionStrings)), this.f90zOrder), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90WIDTH90LABEL9090cCommonLabels(l90commonLabels)), this.f90width), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90HEIGHT90LABEL9090cCommonLabels(l90commonLabels)), this.f90height), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90WIDTH90LABEL9090cCommonLabels(l90commonLabels)), this.f90halfWidth), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90HEIGHT90LABEL9090cCommonLabels(l90commonLabels)), this.f90halfHeight), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90ANIMATION9090cGraphicsStrings(l90graphicsStrings)), this.f90animation), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90ANGLE9090cGraphicsStrings(l90graphicsStrings)), jgetf90COLON9090cCommonSeps(l90commonSeps)), this.f90angleP), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90MOVEMENT90ANGLE9090cGraphicsStrings(l90graphicsStrings)), jgetf90COLON9090cCommonSeps(l90commonSeps)), this.f90movement90angle), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90ROTATION9090cGraphicsStrings(l90graphicsStrings)), jgetf90COLON9090cCommonSeps(l90commonSeps)), this.f90rotationP), jgetf90SPACE9090cCommonSeps(l90commonSeps)), jgetf90OPACITY9090cGraphicsStrings(l90graphicsStrings)), jgetf90COLON9090cCommonSeps(l90commonSeps)), this.f90opacity));
    RETURN NIL;
END m90toString9009090p90rT;


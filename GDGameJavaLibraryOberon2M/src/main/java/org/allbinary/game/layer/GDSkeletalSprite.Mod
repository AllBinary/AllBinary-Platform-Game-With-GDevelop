(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDSkeletalSprite extends Object*)
TYPE
  GDSkeletalSprite* = POINTER TO GDSkeletalSpriteDesc;
  GDSkeletalSpriteDesc* = RECORD (ObjectDesc)
    f90fractionalMillis*: LONGREAL;
    f90horizontalAnchor*: REAL;
    f90verticalAnchor*: REAL;
  END;
VAR
  GDSkeletalSprite9090sinit: BOOLEAN;
  GDSkeletalSprite9090sv90EMPTY*: Object;
  GDSkeletalSprite9090sv90FACTORIES*: Object;
PROCEDURE GDSkeletalSprite9090sget90EMPTY*(): Object; BEGIN GDSkeletalSprite9090clinit(); RETURN GDSkeletalSprite9090sv90EMPTY END GDSkeletalSprite9090sget90EMPTY;
PROCEDURE GDSkeletalSprite9090sset90EMPTY*(v: Object): Object; BEGIN GDSkeletalSprite9090clinit(); GDSkeletalSprite9090sv90EMPTY := v; RETURN v END GDSkeletalSprite9090sset90EMPTY;
PROCEDURE GDSkeletalSprite9090sget90FACTORIES*(): Object; BEGIN GDSkeletalSprite9090clinit(); RETURN GDSkeletalSprite9090sv90FACTORIES END GDSkeletalSprite9090sget90FACTORIES;
PROCEDURE GDSkeletalSprite9090sset90FACTORIES*(v: Object): Object; BEGIN GDSkeletalSprite9090clinit(); GDSkeletalSprite9090sv90FACTORIES := v; RETURN v END GDSkeletalSprite9090sset90FACTORIES;
PROCEDURE GDSkeletalSprite9090clinit*();
BEGIN
    IF GDSkeletalSprite9090sinit THEN RETURN END;
    GDSkeletalSprite9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSkeletalSprite9090sv90EMPTY := GDSkeletalSprite9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDSkeletalSprite9090sv90FACTORIES := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSkeletalSprite9090clinit;
PROCEDURE GDSkeletalSprite9090initFields*(this: GDSkeletalSprite);
BEGIN
END GDSkeletalSprite9090initFields;
PROCEDURE GDSkeletalSprite9090init9009090p*(this: GDSkeletalSprite);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSkeletalSprite9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSkeletalSprite9090init9009090p;
PROCEDURE GDSkeletalSprite9090new9009090p*(): Object;
  VAR this: GDSkeletalSprite;
BEGIN
    GDSkeletalSprite9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSkeletalSprite9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSkeletalSprite9090new9009090p;
PROCEDURE (VAR this: GDSkeletalSpriteDesc) m90offsetX9019090pI90rI*(l90width: INTEGER): INTEGER;
BEGIN
        RETURN Math9090s90round9019090hF((jr90d2f(jr90d(jr90d2f(l90width))) * this.f90horizontalAnchor));
    RETURN 0;
END m90offsetX9019090pI90rI;
PROCEDURE (VAR this: GDSkeletalSpriteDesc) m90offsetY9019090pI90rI*(l90height: INTEGER): INTEGER;
BEGIN
        RETURN Math9090s90round9019090hF((jr90d2f(jr90d(jr90d2f(l90height))) * this.f90verticalAnchor));
    RETURN 0;
END m90offsetY9019090pI90rI;
PROCEDURE (VAR this: GDSkeletalSpriteDesc) m90scaledMillis9029090pJF90rJ*(l90elapsed: LONGINT; l90speed: REAL): LONGINT;
  VAR
    l90scaled: LONGREAL;
    l90whole: LONGINT;
BEGIN
        IF ((l90elapsed <= 0) OR (l90speed = jr90d2f(jr90d(0.0E0)))) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90scaled := (this.f90fractionalMillis + (jr90d(l90elapsed) * Math9090s90abs9019090hD(jr90d(l90speed))));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90whole := jr90d2l(l90scaled);
        IF jr90exc # NIL THEN RETURN 0 END;
        this.f90fractionalMillis := (l90scaled - jr90d(jr90d(l90whole)));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90whole;
    RETURN 0;
END m90scaledMillis9029090pJF90rJ;
(*jparams GDSkeletalSprite__s_register_2__pTO String,Factory*)
PROCEDURE GDSkeletalSprite9090s90register9029090pTO*(l90key: Object; l90factory: Object);
BEGIN
    GDSkeletalSprite9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTO9090cHashMap(GDSkeletalSprite9090sget90FACTORIES(), l90key, l90factory);
        IF jr90exc # NIL THEN RETURN END;
END GDSkeletalSprite9090s90register9029090pTO;
(*jparams GDSkeletalSprite__s_update_3__pOTJ GDGameLayer,String,_*)
PROCEDURE GDSkeletalSprite9090s90update9039090pOTJ*(l90layer: Object; l90key: Object; l90millis: LONGINT);
  VAR
    l90factory: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90clip: Object;
    l90pixels: JIntArray;
    l90first: Object;
  PROCEDURE jif90N83403(): LONGINT;
  BEGIN
    IF jgetf90animationPaused9090cGDGameLayer(l90layer) THEN RETURN 0 ELSE RETURN jm90scaledMillis9029090hJF9090cGDSkeletalSprite(jgetf90skeleton9090cGDGameLayer(l90layer), l90millis, jgetf90timeScale9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) END;
  END jif90N83403;
BEGIN
    GDSkeletalSprite9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90skeleton9090cGDGameLayer(l90layer) = GDSkeletalSprite9090sget90EMPTY()) THEN
            l90factory := jm90get9019090hT9090cHashMap(GDSkeletalSprite9090sget90FACTORIES(), l90key);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90factory = NIL) THEN
                jr90throw(IllegalStateException9090new9019090hT(jr90concat(jr90str("Missing skeletal sprite factory "), l90key)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90width := jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            l90height := jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90width <= 0) OR (l90height <= 0)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90skeleton9090cGDGameLayer(l90layer), jm90create9029090hII9090cFactory(l90factory, l90width, l90height));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90clip := jm90getAnimationFromIndex9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
        IF jr90exc # NIL THEN RETURN END;
        jm90setMixDuration9019090hF9090cGDSkeletalSprite(jgetf90skeleton9090cGDGameLayer(l90layer), jgetf90animationMixingDuration9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
        IF jr90exc # NIL THEN RETURN END;
        l90pixels := jm90advance9029090hTJ9090cGDSkeletalSprite(jgetf90skeleton9090cGDGameLayer(l90layer), l90clip, jif90N83403());
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(l90pixels) # 0) THEN
            IF (jr90alen(jgetf90worldImage9090cGDGameLayer(l90layer)) = 0) THEN
                l90first := Image9090s90createRGBImage9049090hAIIIZ(l90pixels, jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), TRUE);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90worldImage9090cGDGameLayer(l90layer), jr90putObj(jr90newObjArray(1), 0, GDWorldImage9090new9019090hO(l90first)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90setFrame9019090hAI9090cGDWorldImage(jr90elemObjArray(jgetf90worldImage9090cGDGameLayer(l90layer), 0), l90pixels);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDSkeletalSprite9090s90update9039090pOTJ;
PROCEDURE (VAR this: GDSkeletalSpriteDesc) m90setMixDuration9019090pF90rV*(l90seconds: REAL);
BEGIN
END m90setMixDuration9019090pF90rV;
(*jparams GDSkeletalSprite__m_advance_2__pTJ_rAI String,_*)
PROCEDURE (VAR this: GDSkeletalSpriteDesc) m90advance9029090pTJ90rAI*(l90clip: Object; l90millis: LONGINT): JIntArray;
BEGIN
        RETURN jr90newIntArray(0);
    RETURN NIL;
END m90advance9029090pTJ90rAI;

(*jclass Factory extends Object*)
(*jouter Factory GDSkeletalSprite static*)
TYPE
  Factory* = POINTER TO FactoryDesc;
  FactoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  Factory9090sinit: BOOLEAN;
PROCEDURE Factory9090clinit*();
BEGIN
    IF Factory9090sinit THEN RETURN END;
    Factory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Factory9090clinit;
PROCEDURE Factory9090initFields*(this: Factory);
BEGIN
END Factory9090initFields;
PROCEDURE Factory9090init9009090p*(this: Factory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Factory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Factory9090init9009090p;
PROCEDURE Factory9090new9009090p*(): Object;
  VAR this: Factory;
BEGIN
    Factory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Factory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Factory9090new9009090p;
PROCEDURE (VAR this: FactoryDesc) m90create9029090pII90rO*(l90width: INTEGER; l90height: INTEGER): Object;
BEGIN
            RETURN GDSkeletalSprite9090sget90EMPTY();
    RETURN NIL;
END m90create9029090pII90rO;

(*jclass Texture extends Object*)
(*jouter Texture GDSkeletalSprite static*)
TYPE
  Texture* = POINTER TO TextureDesc;
  TextureDesc* = RECORD (ObjectDesc)
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90pixels*: JIntArray;
  END;
VAR
  Texture9090sinit: BOOLEAN;
PROCEDURE Texture9090clinit*();
BEGIN
    IF Texture9090sinit THEN RETURN END;
    Texture9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Texture9090clinit;
PROCEDURE Texture9090initFields*(this: Texture);
BEGIN
END Texture9090initFields;
PROCEDURE Texture9090init9019090pT*(this: Texture; l90asset: Object);
  VAR
    l90source: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Texture9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            l90source := GDWorldImage9090s90load9019090hT(l90asset);
            IF jr90exc # NIL THEN RETURN END;
            this.f90width := jm90getWidth9009090h9090cImage(l90source);
            IF jr90exc # NIL THEN RETURN END;
            this.f90height := jm90getHeight9009090h9090cImage(l90source);
            IF jr90exc # NIL THEN RETURN END;
            this.f90pixels := jr90newIntArray((this.f90width * this.f90height));
            IF jr90exc # NIL THEN RETURN END;
            jm90getRGB9079090hAIIIIIII9090cImage(l90source, this.f90pixels, 0, this.f90width, 0, 0, this.f90width, this.f90height);
            IF jr90exc # NIL THEN RETURN END;
END Texture9090init9019090pT;
PROCEDURE Texture9090new9019090pT*(l90asset: Object): Object;
  VAR this: Texture;
BEGIN
    Texture9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Texture9090init9019090pT(this, l90asset);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Texture9090new9019090pT;


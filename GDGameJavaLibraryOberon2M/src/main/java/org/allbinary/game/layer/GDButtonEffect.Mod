(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDButtonEffect extends Object*)
TYPE
  GDButtonEffect* = POINTER TO GDButtonEffectDesc;
  GDButtonEffectDesc* = RECORD (ObjectDesc)
    f90mode*: Object;
    f90state*: Object;
    f90target*: Object;
    f90easing*: Object;
    f90start*: LONGINT;
    f90duration*: LONGINT;
    f90from*: LONGREAL;
    f90to*: LONGREAL;
    f90value*: LONGREAL;
    f90color*: INTEGER;
    f90fromColor*: INTEGER;
    f90toColor*: INTEGER;
    f90source*: JIntArray;
    f90output*: JIntArray;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90drawWidth*: INTEGER;
    f90drawHeight*: INTEGER;
    f90thickness*: INTEGER;
    f90edge*: INTEGER;
    f90outlined*: BOOLEAN;
    f90outline*: JIntArray;
  END;
VAR
  GDButtonEffect9090sinit: BOOLEAN;
  GDButtonEffect9090sv90EMPTY*: Object;
PROCEDURE GDButtonEffect9090sget90EMPTY*(): Object; BEGIN GDButtonEffect9090clinit(); RETURN GDButtonEffect9090sv90EMPTY END GDButtonEffect9090sget90EMPTY;
PROCEDURE GDButtonEffect9090sset90EMPTY*(v: Object): Object; BEGIN GDButtonEffect9090clinit(); GDButtonEffect9090sv90EMPTY := v; RETURN v END GDButtonEffect9090sset90EMPTY;
PROCEDURE GDButtonEffect9090clinit*();
BEGIN
    IF GDButtonEffect9090sinit THEN RETURN END;
    GDButtonEffect9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDButtonEffect9090sv90EMPTY := GDButtonEffect9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDButtonEffect9090clinit;
PROCEDURE GDButtonEffect9090initFields*(this: GDButtonEffect);
BEGIN
    this.f90mode := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90state := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90target := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90easing := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90color := 16777215;
    this.f90source := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90output := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90outline := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDButtonEffect9090initFields;
PROCEDURE GDButtonEffect9090init9009090p*(this: GDButtonEffect);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDButtonEffect9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDButtonEffect9090init9009090p;
PROCEDURE GDButtonEffect9090new9009090p*(): Object;
  VAR this: GDButtonEffect;
BEGIN
    GDButtonEffect9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDButtonEffect9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDButtonEffect9090new9009090p;
PROCEDURE GDButtonEffect9090init9049090pTTIT*(this: GDButtonEffect; l90mode: Object; l90asset: Object; l90thickness: INTEGER; l90outline90j1: Object);
  VAR
    l90image: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDButtonEffect9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90mode := l90mode;
        this.f90thickness := l90thickness;
        IF (~jm90isEmpty9009090h9090cString(l90outline90j1)) THEN
            this.f90edge := GDRichText9090s90rgb9019090hT(l90outline90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90endsWith9019090hT9090cString(l90mode, jr90str("ButtonAnimationName")) OR jm90endsWith9019090hT9090cString(l90mode, jr90str("ButtonAngleTween"))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90image := GDWorldImage9090s90load9019090hT(l90asset);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := jm90getWidth9009090h9090cImage(l90image);
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := jm90getHeight9009090h9090cImage(l90image);
        IF jr90exc # NIL THEN RETURN END;
        this.f90source := jr90newIntArray((this.f90width * this.f90height));
        IF jr90exc # NIL THEN RETURN END;
        jm90getRGB9079090hAIIIIIII9090cImage(l90image, this.f90source, 0, this.f90width, 0, 0, this.f90width, this.f90height);
        IF jr90exc # NIL THEN RETURN END;
END GDButtonEffect9090init9049090pTTIT;
PROCEDURE GDButtonEffect9090new9049090pTTIT*(l90mode: Object; l90asset: Object; l90thickness: INTEGER; l90outline90j1: Object): Object;
  VAR this: GDButtonEffect;
BEGIN
    GDButtonEffect9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDButtonEffect9090init9049090pTTIT(this, l90mode, l90asset, l90thickness, l90outline90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDButtonEffect9090new9049090pTTIT;
PROCEDURE (VAR this: GDButtonEffectDesc) m90target9009090p90rT*(): Object;
BEGIN
        RETURN this.f90target;
    RETURN NIL;
END m90target9009090p90rT;
PROCEDURE (VAR this: GDButtonEffectDesc) m90value9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90value;
    RETURN 0.0D0;
END m90value9009090p90rD;
PROCEDURE (VAR this: GDButtonEffectDesc) m90color9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90color;
    RETURN 0;
END m90color9009090p90rI;
PROCEDURE (VAR this: GDButtonEffectDesc) m90ease9019090pD90rD*(l90t: LONGREAL): LONGREAL;
  VAR
    l90shift: LONGREAL;
    l90bump: LONGREAL;
  PROCEDURE ^ jif90N830799(): LONGREAL;
  PROCEDURE ^ jif90N83322(): LONGREAL;
  PROCEDURE ^ jif90N83351(): LONGREAL;
  PROCEDURE ^ jif90N83506(): LONGREAL;
  PROCEDURE ^ jif90N83526(): LONGREAL;
  PROCEDURE jif90N830799(): LONGREAL;
  BEGIN
    IF (l90t < 0.5D0) THEN RETURN ((jr90d(2.0D0) * l90t) * l90t) ELSE RETURN (jr90d(1.0D0) - ((jr90d(2.0D0) * ((jr90d(1.0D0) - l90t))) * ((jr90d(1.0D0) - l90t)))) END;
  END jif90N830799;
  PROCEDURE jif90N83322(): LONGREAL;
  BEGIN
    IF (l90t < (jr90d(2.0D0) / 2.75D0)) THEN RETURN 1.5D0 ELSE RETURN jif90N83351() END;
  END jif90N83322;
  PROCEDURE jif90N83351(): LONGREAL;
  BEGIN
    IF (l90t < (2.5D0 / 2.75D0)) THEN RETURN 2.25D0 ELSE RETURN 2.625D0 END;
  END jif90N83351;
  PROCEDURE jif90N83506(): LONGREAL;
  BEGIN
    IF (l90shift = 1.5D0) THEN RETURN 0.75D0 ELSE RETURN jif90N83526() END;
  END jif90N83506;
  PROCEDURE jif90N83526(): LONGREAL;
  BEGIN
    IF (l90shift = 2.25D0) THEN RETURN 0.9375D0 ELSE RETURN 0.984375D0 END;
  END jif90N83526;
BEGIN
        IF jm90equals9019090hT9090cString(jr90str("easeOutQuad"), this.f90easing) THEN
            RETURN (l90t * ((jr90d(2.0D0) - l90t)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(jr90str("easeInOutQuad"), this.f90easing) THEN
            RETURN jif90N830799();
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(jr90str("easeOutBounce"), this.f90easing) THEN
            IF (l90t < (jr90d(1.0D0) / 2.75D0)) THEN
                RETURN ((7.5625D0 * l90t) * l90t);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90shift := jif90N83322();
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90bump := (l90t - (l90shift / 2.75D0));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN (((7.5625D0 * l90bump) * l90bump) + (jif90N83506()));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90t;
    RETURN 0.0D0;
END m90ease9019090pD90rD;
(*jparams GDButtonEffect__m_update_6__pOTTJTJ_rV GDGameLayer,String,String,_,String,_*)
PROCEDURE (VAR this: GDButtonEffectDesc) m90update9069090pOTTJTJ90rV*(l90layer: Object; l90next: Object; l90requested: Object; l90now: LONGINT; l90easing: Object; l90millis: LONGINT);
  VAR
    l90changed: BOOLEAN;
    l90elapsed: LONGINT;
    l90progress: LONGREAL;
    l90a: INTEGER;
    l90b: INTEGER;
    l90shift90j1: INTEGER;
  PROCEDURE ^ jif90N83760(): LONGINT;
  PROCEDURE ^ jif90N84460(): LONGREAL;
  PROCEDURE jif90N83760(): LONGINT;
  BEGIN
    IF jm90isEmpty9009090h9090cString(this.f90state) THEN RETURN 0 ELSE RETURN l90millis END;
  END jif90N83760;
  PROCEDURE jif90N84460(): LONGREAL;
  BEGIN
    IF (this.f90duration = 0) THEN RETURN 1 ELSE RETURN GDButtonEffect9090u90ease9019090hD(this.jself, (jr90d(l90elapsed) / jr90d(jr90d(this.f90duration)))) END;
  END jif90N84460;
BEGIN
        l90changed := (~jm90equals9019090hT9090cString(l90next, this.f90state));
        IF jr90exc # NIL THEN RETURN END;
        IF l90changed THEN
            this.f90duration := jif90N83760();
            IF jr90exc # NIL THEN RETURN END;
            this.f90state := l90next;
            this.f90start := l90now;
            this.f90easing := l90easing;
            this.f90target := l90requested;
            IF jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonAnimationName")) THEN
                IF ((~jm90isEmpty9009090h9090cString(l90requested)) & jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jm90getAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90requested))) THEN
                    jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonColorTintTween")) THEN
                this.f90fromColor := this.f90color;
                this.f90toColor := GDRichText9090s90rgb9019090hT(l90requested);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (~jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonObjectEffects"))) THEN
                this.f90from := this.f90value;
                this.f90to := Double9090s90parseDouble9019090hT(l90requested);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (this.f90duration = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90elapsed := Math9090s90max9029090hIJ(0, (l90now - this.f90start));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90elapsed >= this.f90duration) THEN
            this.f90duration := 0;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90progress := jif90N84460();
        IF jr90exc # NIL THEN RETURN END;
        this.f90value := (this.f90from + (((this.f90to - this.f90from)) * l90progress));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonAngleTween")) THEN
            jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(jr90l2i(Math9090s90round9019090hD(this.f90value))), l90layer);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonScaleTween")) THEN
            jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2f(this.f90value));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2f(this.f90value));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonColorTintTween")) THEN
            this.f90color := 0;
            l90shift90j1 := 0;
            WHILE (l90shift90j1 <= 16) DO
                IF jr90exc # NIL THEN RETURN END;
                l90a := jr90bandI((jr90iushr(this.f90fromColor, l90shift90j1)), 255);
                IF jr90exc # NIL THEN RETURN END;
                l90b := jr90bandI((jr90iushr(this.f90toColor, l90shift90j1)), 255);
                IF jr90exc # NIL THEN RETURN END;
                this.f90color := jr90borI(this.f90color, jr90ishl(jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90a)) + (jr90d(jr90d(((l90b - l90a)))) * l90progress)))), l90shift90j1));
                IF jr90exc # NIL THEN RETURN END;
                l90shift90j1 := (l90shift90j1 + 8);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDButtonEffect9090u90rasterize9019090hO(this.jself, l90layer);
        IF jr90exc # NIL THEN RETURN END;
END m90update9069090pOTTJTJ90rV;
(*jparams GDButtonEffect__m_rasterize_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDButtonEffectDesc) m90rasterize9019090pO90rV*(l90layer: Object);
  VAR
    l90scale: BOOLEAN;
    l90count: INTEGER;
    l90grey: BOOLEAN;
    l90brightness: LONGREAL;
    l90red: LONGREAL;
    l90green: LONGREAL;
    l90blue: LONGREAL;
    l90row: INTEGER;
    l90px: INTEGER;
    l90r: INTEGER;
    l90g: INTEGER;
    l90b: INTEGER;
    l90rgb: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90i: INTEGER;
  PROCEDURE ^ jif90N85602(): INTEGER;
  PROCEDURE ^ jif90N85735(): INTEGER;
  PROCEDURE ^ jif90N86046(): LONGREAL;
  PROCEDURE ^ jif90N86886(): INTEGER;
  PROCEDURE jif90N85602(): INTEGER;
  BEGIN
    IF l90scale THEN RETURN jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90width)) * this.f90value))) ELSE RETURN jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N85602;
  PROCEDURE jif90N85735(): INTEGER;
  BEGIN
    IF l90scale THEN RETURN jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90height)) * this.f90value))) ELSE RETURN jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N85735;
  PROCEDURE jif90N86046(): LONGREAL;
  BEGIN
    IF jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonObjectEffectTween")) THEN RETURN this.f90value ELSE RETURN 1 END;
  END jif90N86046;
  PROCEDURE jif90N86886(): INTEGER;
  BEGIN
    IF l90grey THEN RETURN ((jr90idiv(((((l90r * 299) + (l90g * 587)) + (l90b * 114))), 1000)) * 65793) ELSE RETURN jr90borI(jr90borI(jr90ishl(l90r, 16), jr90ishl(l90g, 8)), l90b) END;
  END jif90N86886;
BEGIN
        IF (jr90alen(this.f90source) = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jm90endsWith9019090hT9090cString(this.f90mode, jr90str("ButtonScaleTween"));
        IF jr90exc # NIL THEN RETURN END;
        this.f90drawWidth := Math9090s90max9029090hII(1, jif90N85602());
        IF jr90exc # NIL THEN RETURN END;
        this.f90drawHeight := Math9090s90max9029090hII(1, jif90N85735());
        IF jr90exc # NIL THEN RETURN END;
        l90count := (this.f90drawWidth * this.f90drawHeight);
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90output) < l90count) THEN
            this.f90output := jr90newIntArray(l90count);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90grey := jm90equals9019090hT9090cString(jr90str("BlackAndWhite"), this.f90target);
        IF jr90exc # NIL THEN RETURN END;
        l90brightness := jif90N86046();
        IF jr90exc # NIL THEN RETURN END;
        l90red := ((jr90d(jr90d((jr90bandI(jr90ishr(this.f90color, 16), 255)))) * l90brightness) / jr90d(255.0D0));
        IF jr90exc # NIL THEN RETURN END;
        l90green := ((jr90d(jr90d((jr90bandI(jr90ishr(this.f90color, 8), 255)))) * l90brightness) / jr90d(255.0D0));
        IF jr90exc # NIL THEN RETURN END;
        l90blue := ((jr90d(jr90d((jr90bandI(this.f90color, 255)))) * l90brightness) / jr90d(255.0D0));
        IF jr90exc # NIL THEN RETURN END;
        l90y := 0;
        WHILE (l90y < this.f90drawHeight) DO
            IF jr90exc # NIL THEN RETURN END;
            l90row := ((jr90idiv((l90y * this.f90height), this.f90drawHeight)) * this.f90width);
            IF jr90exc # NIL THEN RETURN END;
            l90x := 0;
        WHILE (l90x < this.f90drawWidth) DO
            IF jr90exc # NIL THEN RETURN END;
                l90px := this.f90source.a[(l90row + jr90idiv((l90x * this.f90width), this.f90drawWidth))];
                IF jr90exc # NIL THEN RETURN END;
                l90r := Math9090s90min9029090hII(255, jr90d2i(((jr90d(jr90d((jr90bandI(jr90ishr(l90px, 16), 255)))) * l90red))));
                IF jr90exc # NIL THEN RETURN END;
                l90g := Math9090s90min9029090hII(255, jr90d2i(((jr90d(jr90d((jr90bandI(jr90ishr(l90px, 8), 255)))) * l90green))));
                IF jr90exc # NIL THEN RETURN END;
                l90b := Math9090s90min9029090hII(255, jr90d2i(((jr90d(jr90d((jr90bandI(l90px, 255)))) * l90blue))));
                IF jr90exc # NIL THEN RETURN END;
                l90rgb := jif90N86886();
                IF jr90exc # NIL THEN RETURN END;
                this.f90output.a[((l90y * this.f90drawWidth) + l90x)] := jr90borI((jr90bandI(l90px, (-16777216))), l90rgb);
                IF jr90exc # NIL THEN RETURN END;
            l90x := l90x + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90y := l90y + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90outlined := jm90equals9019090hT9090cString(jr90str("Outline"), this.f90target);
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90outlined THEN
            IF (jr90alen(this.f90outline) # l90count) THEN
                this.f90outline := jr90newIntArray(l90count);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < l90count) DO
                IF jr90exc # NIL THEN RETURN END;
                this.f90outline.a[l90i] := jr90borI((jr90bandI(this.f90output.a[l90i], (-16777216))), this.f90edge);
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90rasterize9019090pO90rV;
(*jparams GDButtonEffect__m_paint_3__pOII_rZ Graphics,_,_*)
PROCEDURE (VAR this: GDButtonEffectDesc) m90paint9039090pOII90rZ*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90step: INTEGER;
BEGIN
        IF (jr90alen(this.f90output) = 0) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF this.f90outlined THEN
            l90step := 0;
            WHILE (l90step < 16) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90dx := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90thickness)) * Math9090s90cos9019090hD(((jr90d(jr90d(l90step)) * Math9090sget90PI()) / jr90d(8.0D0))))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90dy := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90thickness)) * Math9090s90sin9019090hD(((jr90d(jr90d(l90step)) * Math9090sget90PI()) / jr90d(8.0D0))))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90outline, 0, this.f90drawWidth, (l90x + l90dx), (l90y + l90dy), this.f90drawWidth, this.f90drawHeight, TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90step := l90step + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90output, 0, this.f90drawWidth, l90x, l90y, this.f90drawWidth, this.f90drawHeight, TRUE);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90paint9039090pOII90rZ;


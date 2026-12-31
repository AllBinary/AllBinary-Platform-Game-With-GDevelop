(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDParticleEmitter extends Object*)
TYPE
  GDParticleEmitter* = POINTER TO GDParticleEmitterDesc;
  GDParticleEmitterDesc* = RECORD (ObjectDesc)
    f90particles*: JObjArray;
    f90random*: Object;
    f90count*: INTEGER;
    f90remaining*: INTEGER;
    f90credit*: LONGREAL;
    f90flow*: LONGREAL;
    f90autoDestroy*: BOOLEAN;
    f90radius*: LONGREAL;
    f90angle*: LONGREAL;
    f90arc*: LONGREAL;
    f90force*: LONGREAL;
    f90forceRange*: LONGREAL;
    f90lifetime*: LONGREAL;
    f90lifeRange*: LONGREAL;
    f90gravityX*: LONGREAL;
    f90gravityY*: LONGREAL;
    f90start*: JIntArray;
    f90end*: JIntArray;
    f90additive*: BOOLEAN;
    f90line*: BOOLEAN;
    f90width*: LONGREAL;
    f90height*: LONGREAL;
    f90initialSize*: LONGREAL;
    f90sizeChange*: LONGREAL;
    f90texture*: JIntArray;
    f90textureWidth*: INTEGER;
    f90textureHeight*: INTEGER;
    f90pixels*: JIntArray;
    f90disk*: BOOLEAN;
    f90minSpin*: LONGREAL;
    f90spinRange*: LONGREAL;
  END;
VAR
  GDParticleEmitter9090sinit: BOOLEAN;
PROCEDURE GDParticleEmitter9090clinit*();
BEGIN
    IF GDParticleEmitter9090sinit THEN RETURN END;
    GDParticleEmitter9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDParticleEmitter9090clinit;
PROCEDURE GDParticleEmitter9090initFields*(this: GDParticleEmitter);
BEGIN
    this.f90random := Random9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90texture := jr90putInt(jr90newIntArray(1), 0, (-1));
    IF jr90exc # NIL THEN RETURN END;
    this.f90textureWidth := 1;
    this.f90textureHeight := 1;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDParticleEmitter9090initFields;
PROCEDURE GDParticleEmitter9090init90229090pIIDZDDDDDDDDDAIAIZZDDDDT*(this: GDParticleEmitter; l90capacity: INTEGER; l90tank: INTEGER; l90flow: LONGREAL; l90autoDestroy: BOOLEAN; l90radius: LONGREAL; l90fromAngle: LONGREAL; l90toAngle: LONGREAL; l90minForce: LONGREAL; l90maxForce: LONGREAL; l90minLife: LONGREAL; l90maxLife: LONGREAL; l90gravityX: LONGREAL; l90gravityY: LONGREAL; l90start: JIntArray; l90end: JIntArray; l90additive: BOOLEAN; l90line: BOOLEAN; l90width: LONGREAL; l90height: LONGREAL; l90initialSize: LONGREAL; l90finalSize: LONGREAL; l90resource: Object);
  VAR
    l90image: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDParticleEmitter9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90particles := jr90newObjArray(Math9090s90max9029090hII(1, l90capacity));
        IF jr90exc # NIL THEN RETURN END;
        this.f90flow := l90flow;
        this.f90autoDestroy := l90autoDestroy;
        this.f90radius := l90radius;
        this.f90angle := l90fromAngle;
        this.f90arc := (l90toAngle - l90fromAngle);
        IF jr90exc # NIL THEN RETURN END;
        this.f90force := l90minForce;
        this.f90forceRange := (l90maxForce - l90minForce);
        IF jr90exc # NIL THEN RETURN END;
        this.f90lifetime := l90minLife;
        this.f90lifeRange := (l90maxLife - l90minLife);
        IF jr90exc # NIL THEN RETURN END;
        this.f90gravityX := l90gravityX;
        this.f90gravityY := l90gravityY;
        this.f90start := l90start;
        this.f90end := l90end;
        this.f90additive := l90additive;
        this.f90line := l90line;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90initialSize := (l90initialSize * 0.01D0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sizeChange := (((l90finalSize - l90initialSize)) * 0.01D0);
        IF jr90exc # NIL THEN RETURN END;
        IF ((~l90line) & (~jm90isEmpty9009090h9090cString(l90resource))) THEN
            l90image := GDWorldImage9090s90load9019090hT(l90resource);
            IF jr90exc # NIL THEN RETURN END;
            this.f90textureWidth := jm90getWidth9009090h9090cImage(l90image);
            IF jr90exc # NIL THEN RETURN END;
            this.f90textureHeight := jm90getHeight9009090h9090cImage(l90image);
            IF jr90exc # NIL THEN RETURN END;
            this.f90texture := jr90newIntArray((this.f90textureWidth * this.f90textureHeight));
            IF jr90exc # NIL THEN RETURN END;
            jm90getRGB9079090hAIIIIIII9090cImage(l90image, this.f90texture, 0, this.f90textureWidth, 0, 0, this.f90textureWidth, this.f90textureHeight);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90remaining := l90tank;
END GDParticleEmitter9090init90229090pIIDZDDDDDDDDDAIAIZZDDDDT;
PROCEDURE GDParticleEmitter9090new90229090pIIDZDDDDDDDDDAIAIZZDDDDT*(l90capacity: INTEGER; l90tank: INTEGER; l90flow: LONGREAL; l90autoDestroy: BOOLEAN; l90radius: LONGREAL; l90fromAngle: LONGREAL; l90toAngle: LONGREAL; l90minForce: LONGREAL; l90maxForce: LONGREAL; l90minLife: LONGREAL; l90maxLife: LONGREAL; l90gravityX: LONGREAL; l90gravityY: LONGREAL; l90start: JIntArray; l90end: JIntArray; l90additive: BOOLEAN; l90line: BOOLEAN; l90width: LONGREAL; l90height: LONGREAL; l90initialSize: LONGREAL; l90finalSize: LONGREAL; l90resource: Object): Object;
  VAR this: GDParticleEmitter;
BEGIN
    GDParticleEmitter9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDParticleEmitter9090init90229090pIIDZDDDDDDDDDAIAIZZDDDDT(this, l90capacity, l90tank, l90flow, l90autoDestroy, l90radius, l90fromAngle, l90toAngle, l90minForce, l90maxForce, l90minLife, l90maxLife, l90gravityX, l90gravityY, l90start, l90end, l90additive, l90line, l90width, l90height, l90initialSize, l90finalSize, l90resource);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDParticleEmitter9090new90229090pIIDZDDDDDDDDDAIAIZZDDDDT;
PROCEDURE (VAR this: GDParticleEmitterDesc) m90configureRendering9039090pZDD90rV*(l90disk: BOOLEAN; l90minSpin: LONGREAL; l90maxSpin: LONGREAL);
BEGIN
        this.f90disk := l90disk;
        this.f90minSpin := Math9090s90toRadians9019090hD(l90minSpin);
        IF jr90exc # NIL THEN RETURN END;
        this.f90spinRange := Math9090s90toRadians9019090hD((l90maxSpin - l90minSpin));
        IF jr90exc # NIL THEN RETURN END;
END m90configureRendering9039090pZDD90rV;
PROCEDURE (VAR this: GDParticleEmitterDesc) m90size9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90count;
    RETURN 0;
END m90size9009090p90rI;
PROCEDURE (VAR this: GDParticleEmitterDesc) m90emit9009090p90rV*();
  VAR
    l90particle: Object;
    l90direction: LONGREAL;
    l90speed: LONGREAL;
    l90distance: LONGREAL;
    l90bearing: LONGREAL;
BEGIN
        IF (this.f90particles.a[this.f90count] = NIL) THEN
            this.f90particles.a[this.f90count] := Particle9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90particle := this.f90particles.a[jr90postincI(this.f90count)];
        IF jr90exc # NIL THEN RETURN END;
        l90direction := Math9090s90toRadians9019090hD((this.f90angle + (this.f90arc * jm90nextDouble9009090h9090cRandom(this.f90random))));
        IF jr90exc # NIL THEN RETURN END;
        l90speed := (this.f90force + (this.f90forceRange * jm90nextDouble9009090h9090cRandom(this.f90random)));
        IF jr90exc # NIL THEN RETURN END;
        l90distance := (this.f90radius * Math9090s90sqrt9019090hD(jm90nextDouble9009090h9090cRandom(this.f90random)));
        IF jr90exc # NIL THEN RETURN END;
        l90bearing := ((jm90nextDouble9009090h9090cRandom(this.f90random) * jr90d(2.0D0)) * Math9090sget90PI());
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90x9090cParticle(l90particle), (l90distance * Math9090s90cos9019090hD(l90bearing)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90y9090cParticle(l90particle), (l90distance * Math9090s90sin9019090hD(l90bearing)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vx9090cParticle(l90particle), (l90speed * Math9090s90cos9019090hD(l90direction)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vy9090cParticle(l90particle), (l90speed * Math9090s90sin9019090hD(l90direction)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90age9090cParticle(l90particle), 0);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90spin9090cParticle(l90particle), (this.f90minSpin + (this.f90spinRange * jm90nextDouble9009090h9090cRandom(this.f90random))));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90bearing9090cParticle(l90particle), l90direction);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90life9090cParticle(l90particle), Math9090s90max9029090hDD(0.001D0, (this.f90lifetime + (this.f90lifeRange * jm90nextDouble9009090h9090cRandom(this.f90random)))));
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90remaining > 0) THEN
            this.f90remaining := this.f90remaining - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90emit9009090p90rV;
PROCEDURE (VAR this: GDParticleEmitterDesc) m90step9019090pJ90rZ*(l90elapsed: LONGINT): BOOLEAN;
  VAR
    l90seconds: LONGREAL;
    l90particle: Object;
    l90i: INTEGER;
    l90requested: INTEGER;
  PROCEDURE jif90N764998(): LONGREAL;
  BEGIN
    IF (this.f90flow < jr90d(0.0D0)) THEN RETURN jr90alen(this.f90particles) ELSE RETURN (this.f90flow * l90seconds) END;
  END jif90N764998;
BEGIN
        l90seconds := (jr90d(jr90d(l90elapsed)) * 0.001D0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := (this.f90count - 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        LOOP
            IF ~((l90i >= 0)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90particle := this.f90particles.a[l90i];
            jr90setget(jgetf90age9090cParticle(l90particle), (jgetf90age9090cParticle(l90particle) + l90seconds));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jgetf90age9090cParticle(l90particle) >= jgetf90life9090cParticle(l90particle)) THEN
                this.f90particles.a[l90i] := this.f90particles.a[jr90predecI(this.f90count)];
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90particles.a[this.f90count] := l90particle;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90x9090cParticle(l90particle), (jgetf90x9090cParticle(l90particle) + (((jgetf90vx9090cParticle(l90particle) + ((this.f90gravityX * l90seconds) * 0.5D0))) * l90seconds)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90y9090cParticle(l90particle), (jgetf90y9090cParticle(l90particle) + (((jgetf90vy9090cParticle(l90particle) + ((this.f90gravityY * l90seconds) * 0.5D0))) * l90seconds)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90vx9090cParticle(l90particle), (jgetf90vx9090cParticle(l90particle) + (this.f90gravityX * l90seconds)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90vy9090cParticle(l90particle), (jgetf90vy9090cParticle(l90particle) + (this.f90gravityY * l90seconds)));
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90i := l90i - 1;
        END;
        this.f90credit := (this.f90credit + jif90N764998());
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90requested := jr90d2i(this.f90credit);
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90credit := (this.f90credit - jr90d(jr90d(l90requested)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        WHILE (((l90i < l90requested) & (this.f90remaining # 0)) & (this.f90count < jr90alen(this.f90particles))) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDParticleEmitter9090u90emit9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((this.f90autoDestroy & (this.f90remaining = 0)) & (this.f90count = 0));
    RETURN FALSE;
END m90step9019090pJ90rZ;
PROCEDURE (VAR this: GDParticleEmitterDesc) m90channel9029090pID90rI*(l90index: INTEGER; l90t: LONGREAL): INTEGER;
BEGIN
        RETURN Math9090s90max9029090hII(0, Math9090s90min9029090hII(255, jr90d2i(((jr90d(jr90d(this.f90start.a[l90index])) + (jr90d(jr90d(((this.f90end.a[l90index] - this.f90start.a[l90index])))) * l90t))))));
    RETURN 0;
END m90channel9029090pID90rI;
PROCEDURE (VAR this: GDParticleEmitterDesc) m90blend9059090pIIIII90rV*(l90index: INTEGER; l90alpha: INTEGER; l90red: INTEGER; l90green: INTEGER; l90blue: INTEGER);
  VAR
    l90previous: INTEGER;
    l90weight: INTEGER;
    l90a: INTEGER;
    l90r: INTEGER;
    l90g: INTEGER;
    l90b: INTEGER;
  PROCEDURE jif90N77241(): INTEGER;
  BEGIN
    IF this.f90additive THEN RETURN 255 ELSE RETURN (255 - l90alpha) END;
  END jif90N77241;
BEGIN
        IF (l90alpha = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90previous := this.f90pixels.a[l90index];
        l90weight := jif90N77241();
        IF jr90exc # NIL THEN RETURN END;
        l90a := Math9090s90min9029090hII(255, (l90alpha + jr90idiv(((jr90iushr(l90previous, 24)) * l90weight), 255)));
        IF jr90exc # NIL THEN RETURN END;
        l90r := Math9090s90min9029090hII(255, jr90idiv((((l90red * l90alpha) + ((jr90bandI((jr90iushr(l90previous, 16)), 255)) * l90weight))), 255));
        IF jr90exc # NIL THEN RETURN END;
        l90g := Math9090s90min9029090hII(255, jr90idiv((((l90green * l90alpha) + ((jr90bandI((jr90iushr(l90previous, 8)), 255)) * l90weight))), 255));
        IF jr90exc # NIL THEN RETURN END;
        l90b := Math9090s90min9029090hII(255, jr90idiv((((l90blue * l90alpha) + ((jr90bandI(l90previous, 255)) * l90weight))), 255));
        IF jr90exc # NIL THEN RETURN END;
        this.f90pixels.a[l90index] := jr90borI(jr90borI(jr90borI((jr90ishl(l90a, 24)), (jr90ishl(l90r, 16))), (jr90ishl(l90g, 8))), l90b);
        IF jr90exc # NIL THEN RETURN END;
END m90blend9059090pIIIII90rV;
(*jparams GDParticleEmitter__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDParticleEmitterDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x90j1: INTEGER; l90y90j1: INTEGER);
  VAR
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90pad: INTEGER;
    l90p: Object;
    l90i: INTEGER;
    l90stride: INTEGER;
    l90rows: INTEGER;
    l90length: INTEGER;
    l90t: LONGREAL;
    l90alpha: INTEGER;
    l90red: INTEGER;
    l90green: INTEGER;
    l90blue: INTEGER;
    l90scale: LONGREAL;
    l90w: INTEGER;
    l90h: INTEGER;
    l90cx: INTEGER;
    l90cy: INTEGER;
    l90ox: INTEGER;
    l90oy: INTEGER;
    l90sy: INTEGER;
    l90sample: INTEGER;
    l90px: INTEGER;
    l90py: INTEGER;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90radius90j1: INTEGER;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90sx: INTEGER;
    l90direction: LONGREAL;
    l90k: INTEGER;
    l90j: INTEGER;
    l90extent: INTEGER;
    l90dx90j1: INTEGER;
    l90dy90j1: INTEGER;
    l90pixel: INTEGER;
  PROCEDURE jif90N82761(): LONGREAL;
  BEGIN
    IF ((jgetf90spin9090cParticle(l90p) = jr90d(0)) & (((jgetf90vx9090cParticle(l90p) # jr90d(0)) OR (jgetf90vy9090cParticle(l90p) # jr90d(0))))) THEN RETURN Math9090s90atan29029090hDD(jgetf90vy9090cParticle(l90p), jgetf90vx9090cParticle(l90p)) ELSE RETURN (jgetf90bearing9090cParticle(l90p) + (jgetf90age9090cParticle(l90p) * jgetf90spin9090cParticle(l90p))) END;
  END jif90N82761;
BEGIN
        IF (this.f90count = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90left := Integer9090sget90MAX90VALUE();
        IF jr90exc # NIL THEN RETURN END;
        l90top := Integer9090sget90MAX90VALUE();
        IF jr90exc # NIL THEN RETURN END;
        l90right := Integer9090sget90MIN90VALUE();
        IF jr90exc # NIL THEN RETURN END;
        l90bottom := Integer9090sget90MIN90VALUE();
        IF jr90exc # NIL THEN RETURN END;
        l90pad := (2 + jr90d2i(Math9090s90ceil9019090hD((((this.f90width + this.f90height)) * Math9090s90max9029090hDD(this.f90initialSize, (this.f90initialSize + this.f90sizeChange))))));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < this.f90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90p := this.f90particles.a[l90i];
            l90left := Math9090s90min9029090hII(l90left, (jr90d2i(jgetf90x9090cParticle(l90p)) - l90pad));
            IF jr90exc # NIL THEN RETURN END;
            l90right := Math9090s90max9029090hII(l90right, (jr90d2i(jgetf90x9090cParticle(l90p)) + l90pad));
            IF jr90exc # NIL THEN RETURN END;
            l90top := Math9090s90min9029090hII(l90top, (jr90d2i(jgetf90y9090cParticle(l90p)) - l90pad));
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := Math9090s90max9029090hII(l90bottom, (jr90d2i(jgetf90y9090cParticle(l90p)) + l90pad));
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90left := Math9090s90max9029090hII(l90left, (jm90getClipX9009090h9090cGraphics(l90graphics) - l90x90j1));
        IF jr90exc # NIL THEN RETURN END;
        l90top := Math9090s90max9029090hII(l90top, (jm90getClipY9009090h9090cGraphics(l90graphics) - l90y90j1));
        IF jr90exc # NIL THEN RETURN END;
        l90right := Math9090s90min9029090hII(l90right, ((jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)) - l90x90j1));
        IF jr90exc # NIL THEN RETURN END;
        l90bottom := Math9090s90min9029090hII(l90bottom, ((jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)) - l90y90j1));
        IF jr90exc # NIL THEN RETURN END;
        l90stride := (l90right - l90left);
        IF jr90exc # NIL THEN RETURN END;
        l90rows := (l90bottom - l90top);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90stride <= 0) OR (l90rows <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90length := (l90stride * l90rows);
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90pixels) < l90length) THEN
            this.f90pixels := jr90newIntArray((l90length + jr90idiv(l90length, 4)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        Arrays9090s90fill9049090hAIIII(this.f90pixels, 0, l90length, 0);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < this.f90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90p := this.f90particles.a[l90i];
            l90t := (jgetf90age9090cParticle(l90p) / jgetf90life9090cParticle(l90p));
            IF jr90exc # NIL THEN RETURN END;
            l90alpha := GDParticleEmitter9090u90channel9029090hID(this.jself, 3, l90t);
            IF jr90exc # NIL THEN RETURN END;
            l90red := GDParticleEmitter9090u90channel9029090hID(this.jself, 0, l90t);
            IF jr90exc # NIL THEN RETURN END;
            l90green := GDParticleEmitter9090u90channel9029090hID(this.jself, 1, l90t);
            IF jr90exc # NIL THEN RETURN END;
            l90blue := GDParticleEmitter9090u90channel9029090hID(this.jself, 2, l90t);
            IF jr90exc # NIL THEN RETURN END;
            l90scale := (this.f90initialSize + (l90t * this.f90sizeChange));
            IF jr90exc # NIL THEN RETURN END;
            l90w := Math9090s90max9029090hII(1, jr90l2i(Math9090s90round9019090hD((this.f90width * l90scale))));
            IF jr90exc # NIL THEN RETURN END;
            l90h := Math9090s90max9029090hII(1, jr90l2i(Math9090s90round9019090hD((this.f90height * l90scale))));
            IF jr90exc # NIL THEN RETURN END;
            l90cx := (jr90l2i(Math9090s90round9019090hD(jgetf90x9090cParticle(l90p))) - l90left);
            IF jr90exc # NIL THEN RETURN END;
            l90cy := (jr90l2i(Math9090s90round9019090hD(jgetf90y9090cParticle(l90p))) - l90top);
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90disk THEN
                l90dy90j1 := Math9090s90max9029090hII((-l90w), (-l90cy));
                IF jr90exc # NIL THEN RETURN END;
        WHILE (l90dy90j1 <= Math9090s90min9029090hII(l90w, ((l90rows - 1) - l90cy))) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90extent := jr90d2i(Math9090s90sqrt9019090hD(((jr90d(l90w) * jr90d(jr90d(l90w))) - (jr90d(l90dy90j1) * jr90d(jr90d(l90dy90j1))))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90dx90j1 := Math9090s90max9029090hII((-l90extent), (-l90cx));
                    IF jr90exc # NIL THEN RETURN END;
        WHILE (l90dx90j1 <= Math9090s90min9029090hII(l90extent, ((l90stride - 1) - l90cx))) DO
            IF jr90exc # NIL THEN RETURN END;
                        GDParticleEmitter9090u90blend9059090hIIIII(this.jself, (((((l90cy + l90dy90j1)) * l90stride) + l90cx) + l90dx90j1), l90alpha, l90red, l90green, l90blue);
                        IF jr90exc # NIL THEN RETURN END;
            l90dx90j1 := l90dx90j1 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
            l90dy90j1 := l90dy90j1 + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF this.f90line THEN
                l90direction := jif90N82761();
                IF jr90exc # NIL THEN RETURN END;
                l90cos := Math9090s90cos9019090hD(l90direction);
                IF jr90exc # NIL THEN RETURN END;
                l90sin := Math9090s90sin9019090hD(l90direction);
                IF jr90exc # NIL THEN RETURN END;
                l90j := jr90idiv((-l90w), 2);
                IF jr90exc # NIL THEN RETURN END;
        WHILE (l90j < (l90w - jr90idiv(l90w, 2))) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90k := jr90idiv((-l90h), 2);
                    IF jr90exc # NIL THEN RETURN END;
        WHILE (l90k < (l90h - jr90idiv(l90h, 2))) DO
            IF jr90exc # NIL THEN RETURN END;
                        l90px := (l90cx + jr90l2i(Math9090s90round9019090hD(((l90cos * jr90d(jr90d(l90j))) - (l90sin * jr90d(jr90d(l90k)))))));
                        IF jr90exc # NIL THEN RETURN END;
                        l90py := (l90cy + jr90l2i(Math9090s90round9019090hD(((l90sin * jr90d(jr90d(l90j))) + (l90cos * jr90d(jr90d(l90k)))))));
                        IF jr90exc # NIL THEN RETURN END;
                        IF ((((l90px >= 0) & (l90py >= 0)) & (l90px < l90stride)) & (l90py < l90rows)) THEN
                            GDParticleEmitter9090u90blend9059090hIIIII(this.jself, ((l90py * l90stride) + l90px), l90alpha, l90red, l90green, l90blue);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
            l90k := l90k + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
            l90j := l90j + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jgetf90spin9090cParticle(l90p) # jr90d(0)) THEN
                l90cos := Math9090s90cos9019090hD((jgetf90age9090cParticle(l90p) * jgetf90spin9090cParticle(l90p)));
                IF jr90exc # NIL THEN RETURN END;
                l90sin := Math9090s90sin9019090hD((jgetf90age9090cParticle(l90p) * jgetf90spin9090cParticle(l90p)));
                IF jr90exc # NIL THEN RETURN END;
                l90radius90j1 := jr90d2i(Math9090s90ceil9019090hD((Math9090s90hypot9029090hII(l90w, l90h) / jr90d(2.0D0))));
                IF jr90exc # NIL THEN RETURN END;
                l90py := Math9090s90max9029090hII(0, (l90cy - l90radius90j1));
                IF jr90exc # NIL THEN RETURN END;
        WHILE (l90py < Math9090s90min9029090hII(l90rows, (l90cy + l90radius90j1))) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90px := Math9090s90max9029090hII(0, (l90cx - l90radius90j1));
                    IF jr90exc # NIL THEN RETURN END;
        LOOP
                        IF ~((l90px < Math9090s90min9029090hII(l90stride, (l90cx + l90radius90j1)))) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        LOOP
                        l90dx := (jr90d(jr90d((l90px - l90cx))) + 0.5D0);
                        IF jr90exc # NIL THEN RETURN END;
                        l90dy := (jr90d(jr90d((l90py - l90cy))) + 0.5D0);
                        IF jr90exc # NIL THEN RETURN END;
                        l90sx := jr90d2i(Math9090s90floor9019090hD((((0.5D0 + ((((l90dx * l90cos) + (l90dy * l90sin))) / jr90d(jr90d(l90w))))) * jr90d(jr90d(this.f90textureWidth)))));
                        IF jr90exc # NIL THEN RETURN END;
                        l90sy := jr90d2i(Math9090s90floor9019090hD((((0.5D0 + ((((l90dy * l90cos) - (l90dx * l90sin))) / jr90d(jr90d(l90h))))) * jr90d(jr90d(this.f90textureHeight)))));
                        IF jr90exc # NIL THEN RETURN END;
                        IF ((((l90sx < 0) OR (l90sy < 0)) OR (l90sx >= this.f90textureWidth)) OR (l90sy >= this.f90textureHeight)) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90sample := this.f90texture.a[((l90sy * this.f90textureWidth) + l90sx)];
                        IF jr90exc # NIL THEN RETURN END;
                        GDParticleEmitter9090u90blend9059090hIIIII(this.jself, ((l90py * l90stride) + l90px), jr90idiv((l90alpha * (jr90iushr(l90sample, 24))), 255), jr90idiv((l90red * (jr90bandI((jr90iushr(l90sample, 16)), 255))), 255), jr90idiv((l90green * (jr90bandI((jr90iushr(l90sample, 8)), 255))), 255), jr90idiv((l90blue * (jr90bandI(l90sample, 255))), 255));
                        IF jr90exc # NIL THEN RETURN END;
                            EXIT;
                        END;
            l90px := l90px + 1;
                    END;
            l90py := l90py + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90ox := (l90cx - jr90idiv(l90w, 2));
                IF jr90exc # NIL THEN RETURN END;
                l90oy := (l90cy - jr90idiv(l90h, 2));
                IF jr90exc # NIL THEN RETURN END;
                l90py := Math9090s90max9029090hII(0, l90oy);
                IF jr90exc # NIL THEN RETURN END;
        WHILE (l90py < Math9090s90min9029090hII(l90rows, (l90oy + l90h))) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90sy := jr90idiv((((l90py - l90oy)) * this.f90textureHeight), l90h);
                    IF jr90exc # NIL THEN RETURN END;
                    l90px := Math9090s90max9029090hII(0, l90ox);
                    IF jr90exc # NIL THEN RETURN END;
        WHILE (l90px < Math9090s90min9029090hII(l90stride, (l90ox + l90w))) DO
            IF jr90exc # NIL THEN RETURN END;
                        l90sample := this.f90texture.a[((l90sy * this.f90textureWidth) + jr90idiv((((l90px - l90ox)) * this.f90textureWidth), l90w))];
                        IF jr90exc # NIL THEN RETURN END;
                        GDParticleEmitter9090u90blend9059090hIIIII(this.jself, ((l90py * l90stride) + l90px), jr90idiv((l90alpha * (jr90iushr(l90sample, 24))), 255), jr90idiv((l90red * (jr90bandI((jr90iushr(l90sample, 16)), 255))), 255), jr90idiv((l90green * (jr90bandI((jr90iushr(l90sample, 8)), 255))), 255), jr90idiv((l90blue * (jr90bandI(l90sample, 255))), 255));
                        IF jr90exc # NIL THEN RETURN END;
            l90px := l90px + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
            l90py := l90py + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90length) DO
            IF jr90exc # NIL THEN RETURN END;
            l90pixel := this.f90pixels.a[l90i];
            l90alpha := jr90iushr(l90pixel, 24);
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90alpha > 0) & (l90alpha < 255)) THEN
                this.f90pixels.a[l90i] := jr90borI(jr90borI(jr90borI((jr90ishl(l90alpha, 24)), (jr90ishl((jr90idiv(((jr90bandI((jr90iushr(l90pixel, 16)), 255)) * 255), l90alpha)), 16))), (jr90ishl((jr90idiv(((jr90bandI((jr90iushr(l90pixel, 8)), 255)) * 255), l90alpha)), 8))), (jr90idiv(((jr90bandI(l90pixel, 255)) * 255), l90alpha)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, l90stride, (l90x90j1 + l90left), (l90y90j1 + l90top), l90stride, l90rows, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

(*jclass Particle extends Object*)
(*jouter Particle GDParticleEmitter static*)
TYPE
  Particle* = POINTER TO ParticleDesc;
  ParticleDesc* = RECORD (ObjectDesc)
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90vx*: LONGREAL;
    f90vy*: LONGREAL;
    f90age*: LONGREAL;
    f90life*: LONGREAL;
    f90spin*: LONGREAL;
    f90bearing*: LONGREAL;
  END;
VAR
  Particle9090sinit: BOOLEAN;
PROCEDURE Particle9090clinit*();
BEGIN
    IF Particle9090sinit THEN RETURN END;
    Particle9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Particle9090clinit;
PROCEDURE Particle9090initFields*(this: Particle);
BEGIN
END Particle9090initFields;
PROCEDURE Particle9090init9009090p*(this: Particle);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Particle9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Particle9090init9009090p;
PROCEDURE Particle9090new9009090p*(): Object;
  VAR this: Particle;
BEGIN
    Particle9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Particle9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Particle9090new9009090p;


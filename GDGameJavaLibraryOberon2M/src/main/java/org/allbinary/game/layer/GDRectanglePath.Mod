(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDRectanglePath extends Object*)
TYPE
  GDRectanglePath* = POINTER TO GDRectanglePathDesc;
  GDRectanglePathDesc* = RECORD (ObjectDesc)
    f90left*: LONGREAL;
    f90right*: LONGREAL;
    f90top*: LONGREAL;
    f90bottom*: LONGREAL;
    f90horizontal*: LONGREAL;
    f90vertical*: LONGREAL;
    f90progress*: LONGREAL;
    f90easing*: Object;
    f90previousX*: INTEGER;
    f90previousY*: INTEGER;
    f90clockwise*: BOOLEAN;
  END;
VAR
  GDRectanglePath9090sinit: BOOLEAN;
  GDRectanglePath9090sv90EMPTY*: Object;
PROCEDURE GDRectanglePath9090sget90EMPTY*(): Object; BEGIN GDRectanglePath9090clinit(); RETURN GDRectanglePath9090sv90EMPTY END GDRectanglePath9090sget90EMPTY;
PROCEDURE GDRectanglePath9090sset90EMPTY*(v: Object): Object; BEGIN GDRectanglePath9090clinit(); GDRectanglePath9090sv90EMPTY := v; RETURN v END GDRectanglePath9090sset90EMPTY;
PROCEDURE GDRectanglePath9090clinit*();
BEGIN
    IF GDRectanglePath9090sinit THEN RETURN END;
    GDRectanglePath9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRectanglePath9090sv90EMPTY := GDRectanglePath9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRectanglePath9090clinit;
PROCEDURE GDRectanglePath9090initFields*(this: GDRectanglePath);
BEGIN
    this.f90easing := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDRectanglePath9090initFields;
PROCEDURE GDRectanglePath9090init9009090p*(this: GDRectanglePath);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRectanglePath9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRectanglePath9090init9009090p;
PROCEDURE GDRectanglePath9090new9009090p*(): Object;
  VAR this: GDRectanglePath;
BEGIN
    GDRectanglePath9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRectanglePath9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRectanglePath9090new9009090p;
PROCEDURE GDRectanglePath9090init9089090pODDDDZTT*(this: GDRectanglePath; l90layer: Object; l90width: LONGREAL; l90height: LONGREAL; l90horizontal: LONGREAL; l90vertical: LONGREAL; l90clockwise: BOOLEAN; l90corner: Object; l90easing: Object);
  PROCEDURE ^ jif90N787998(): LONGREAL;
  PROCEDURE ^ jif90N78877(): LONGREAL;
  PROCEDURE jif90N787998(): LONGREAL;
  BEGIN
    IF jm90contains9019090hT9090cString(l90corner, jr90str("right")) THEN RETURN l90width ELSE RETURN 0 END;
  END jif90N787998;
  PROCEDURE jif90N78877(): LONGREAL;
  BEGIN
    IF jm90startsWith9019090hT9090cString(l90corner, jr90str("Bottom")) THEN RETURN l90height ELSE RETURN 0 END;
  END jif90N78877;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRectanglePath9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90previousX := jm90getXP9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        this.f90previousY := jm90getYP9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        this.f90left := (jr90d(this.f90previousX) - (jif90N787998()));
        IF jr90exc # NIL THEN RETURN END;
        this.f90top := (jr90d(this.f90previousY) - (jif90N78877()));
        IF jr90exc # NIL THEN RETURN END;
        this.f90right := (this.f90left + l90width);
        IF jr90exc # NIL THEN RETURN END;
        this.f90bottom := (this.f90top + l90height);
        IF jr90exc # NIL THEN RETURN END;
        this.f90horizontal := Math9090s90max9029090hDD(0.001D0, l90horizontal);
        IF jr90exc # NIL THEN RETURN END;
        this.f90vertical := Math9090s90max9029090hDD(0.001D0, l90vertical);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clockwise := l90clockwise;
        this.f90easing := l90easing;
        GDRectanglePath9090u90corner9019090hT(this, l90corner);
        IF jr90exc # NIL THEN RETURN END;
END GDRectanglePath9090init9089090pODDDDZTT;
PROCEDURE GDRectanglePath9090new9089090pODDDDZTT*(l90layer: Object; l90width: LONGREAL; l90height: LONGREAL; l90horizontal: LONGREAL; l90vertical: LONGREAL; l90clockwise: BOOLEAN; l90corner: Object; l90easing: Object): Object;
  VAR this: GDRectanglePath;
BEGIN
    GDRectanglePath9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRectanglePath9090init9089090pODDDDZTT(this, l90layer, l90width, l90height, l90horizontal, l90vertical, l90clockwise, l90corner, l90easing);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRectanglePath9090new9089090pODDDDZTT;
PROCEDURE (VAR this: GDRectanglePathDesc) m90duration9009090p90rD*(): LONGREAL;
BEGIN
        RETURN (jr90d(2.0D0) * ((this.f90horizontal + this.f90vertical)));
    RETURN 0.0D0;
END m90duration9009090p90rD;
PROCEDURE (VAR this: GDRectanglePathDesc) m90nearestCorner9029090pDD90rV*(l90x: LONGREAL; l90y: LONGREAL);
  VAR
    l90rightSide: BOOLEAN;
    l90bottomSide: BOOLEAN;
  PROCEDURE ^ jif90N799732(): Object;
  PROCEDURE ^ jif90N799777(): Object;
  PROCEDURE jif90N799732(): Object;
  BEGIN
    IF l90rightSide THEN RETURN jr90str("Top-right corner") ELSE RETURN jr90str("Top-left corner") END;
  END jif90N799732;
  PROCEDURE jif90N799777(): Object;
  BEGIN
    IF l90rightSide THEN RETURN jr90str("Bottom-right corner") ELSE RETURN jr90str("Bottom-left corner") END;
  END jif90N799777;
BEGIN
        l90rightSide := (Math9090s90abs9019090hD((this.f90right - l90x)) < Math9090s90abs9019090hD((this.f90left - l90x)));
        IF jr90exc # NIL THEN RETURN END;
        l90bottomSide := (Math9090s90abs9019090hD((this.f90bottom - l90y)) < Math9090s90abs9019090hD((this.f90top - l90y)));
        IF jr90exc # NIL THEN RETURN END;
        IF l90bottomSide THEN
            GDRectanglePath9090u90corner9019090hT(this.jself, jif90N799777());
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDRectanglePath9090u90corner9019090hT(this.jself, jif90N799732());
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90nearestCorner9029090pDD90rV;
(*jparams GDRectanglePath__m_corner_1__pT_rV String*)
PROCEDURE (VAR this: GDRectanglePathDesc) m90corner9019090pT90rV*(l90corner: Object);
  VAR
    jsw90N799871: Object;
    jswcont90N799871: BOOLEAN;
BEGIN
        jswcont90N799871 := FALSE;
        jsw90N799871 := l90corner;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N799871 = jr90str("Top-right corner")) THEN
                this.f90progress := (this.f90horizontal / GDRectanglePath9090u90duration9009090h(this.jself));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N799871 = jr90str("Bottom-right corner")) THEN
                this.f90progress := 0.5D0;
                EXIT;
            ELSIF (jsw90N799871 = jr90str("Bottom-left corner")) THEN
                this.f90progress := (0.5D0 + (this.f90horizontal / GDRectanglePath9090u90duration9009090h(this.jself)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSE
                this.f90progress := 0.0D0;
            END;
            IF jr90exc # NIL THEN RETURN END;
            EXIT;
        END;
END m90corner9019090pT90rV;
PROCEDURE (VAR this: GDRectanglePathDesc) m90edge9009090p90rI*(): INTEGER;
  VAR
    l90t: LONGREAL;
BEGIN
        l90t := (this.f90progress * GDRectanglePath9090u90duration9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90t < this.f90horizontal) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90t < (this.f90horizontal + this.f90vertical)) THEN
            RETURN 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90t < ((jr90d(2.0D0) * this.f90horizontal) + this.f90vertical)) THEN
            RETURN 2;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN 3;
    RETURN 0;
END m90edge9009090p90rI;
(*jparams GDRectanglePath__m_matches_1__pT_rZ String*)
PROCEDURE (VAR this: GDRectanglePathDesc) m90matches9019090pT90rZ*(l90condition: Object): BOOLEAN;
  VAR
    l90edge: INTEGER;
    l90moving: INTEGER;
    jsw90N80540: Object;
    jswcont90N80540: BOOLEAN;
  PROCEDURE jif90N804997(): INTEGER;
  BEGIN
    IF this.f90clockwise THEN RETURN 0 ELSE RETURN 2 END;
  END jif90N804997;
BEGIN
        l90edge := GDRectanglePath9090u90edge9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90moving := jr90irem(((l90edge + (jif90N804997()))), 4);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jswcont90N80540 := FALSE;
        jsw90N80540 := l90condition;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N80540 = jr90str("IsMovingClockwise")) THEN
                RETURN this.f90clockwise;
            ELSIF (jsw90N80540 = jr90str("IsMovingRight")) THEN
                RETURN (l90moving = 0);
            ELSIF (jsw90N80540 = jr90str("IsMovingDown")) THEN
                RETURN (l90moving = 1);
            ELSIF (jsw90N80540 = jr90str("IsMovingLeft")) THEN
                RETURN (l90moving = 2);
            ELSIF (jsw90N80540 = jr90str("IsMovingUp")) THEN
                RETURN (l90moving = 3);
            ELSIF (jsw90N80540 = jr90str("IsOnTop")) THEN
                RETURN (l90edge = 0);
            ELSIF (jsw90N80540 = jr90str("IsOnRight")) THEN
                RETURN (l90edge = 1);
            ELSIF (jsw90N80540 = jr90str("IsOnBottom")) THEN
                RETURN (l90edge = 2);
            ELSIF (jsw90N80540 = jr90str("IsOnLeft")) THEN
                RETURN (l90edge = 3);
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(l90condition));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
    RETURN FALSE;
END m90matches9019090pT90rZ;
(*jparams GDRectanglePath__m_value_1__pT_rD String*)
PROCEDURE (VAR this: GDRectanglePathDesc) m90value9019090pT90rD*(l90property: Object): LONGREAL;
  VAR
    jsw90N809971: Object;
    jswcont90N809971: BOOLEAN;
BEGIN
        jswcont90N809971 := FALSE;
        jsw90N809971 := l90property;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N809971 = jr90str("HorizontalEdgeDuration")) THEN
                RETURN this.f90horizontal;
            ELSIF (jsw90N809971 = jr90str("VerticalEdgeDuration")) THEN
                RETURN this.f90vertical;
            ELSIF (jsw90N809971 = jr90str("Left")) THEN
                RETURN this.f90left;
            ELSIF (jsw90N809971 = jr90str("Right")) THEN
                RETURN this.f90right;
            ELSIF (jsw90N809971 = jr90str("Top")) THEN
                RETURN this.f90top;
            ELSIF (jsw90N809971 = jr90str("Bottom")) THEN
                RETURN this.f90bottom;
            ELSIF (jsw90N809971 = jr90str("Width")) THEN
                RETURN (this.f90right - this.f90left);
            ELSIF (jsw90N809971 = jr90str("Height")) THEN
                RETURN (this.f90bottom - this.f90top);
            ELSIF (jsw90N809971 = jr90str("LoopDuration")) THEN
                RETURN GDRectanglePath9090u90duration9009090h(this.jself);
            ELSIF (jsw90N809971 = jr90str("CurrentTime")) THEN
                RETURN (this.f90progress * GDRectanglePath9090u90duration9009090h(this.jself));
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(l90property));
                IF jr90exc # NIL THEN RETURN 0.0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            EXIT;
        END;
    RETURN 0.0D0;
END m90value9019090pT90rD;
PROCEDURE (VAR this: GDRectanglePathDesc) m90toggle9009090p90rV*();
BEGIN
        this.f90clockwise := (~this.f90clockwise);
        IF jr90exc # NIL THEN RETURN END;
END m90toggle9009090p90rV;
(*jparams GDRectanglePath__m_set_2__pTD_rV String,_*)
PROCEDURE (VAR this: GDRectanglePathDesc) m90set9029090pTD90rV*(l90property: Object; l90value: LONGREAL);
  VAR
    jsw90N814994: Object;
    jswcont90N814994: BOOLEAN;
BEGIN
        jswcont90N814994 := FALSE;
        jsw90N814994 := l90property;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N814994 = jr90str("SetLeft")) THEN
                this.f90left := l90value;
                EXIT;
            ELSIF (jsw90N814994 = jr90str("SetRight")) THEN
                this.f90right := l90value;
                EXIT;
            ELSIF (jsw90N814994 = jr90str("SetTop")) THEN
                this.f90top := l90value;
                EXIT;
            ELSIF (jsw90N814994 = jr90str("SetBottom")) THEN
                this.f90bottom := l90value;
                EXIT;
            ELSIF (jsw90N814994 = jr90str("SetHorizontalEdgeDuration")) THEN
                this.f90horizontal := Math9090s90max9029090hDD(0.001D0, l90value);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N814994 = jr90str("SetVerticalEdgeDuration")) THEN
                this.f90vertical := Math9090s90max9029090hDD(0.001D0, l90value);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(l90property));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            EXIT;
        END;
END m90set9029090pTD90rV;
PROCEDURE (VAR this: GDRectanglePathDesc) m90ease9019090pD90rD*(l90t: LONGREAL): LONGREAL;
  VAR
    l90s: LONGREAL;
    l90x: LONGREAL;
  PROCEDURE ^ jif90N82151(): LONGREAL;
  PROCEDURE ^ jif90N82230(): LONGREAL;
  PROCEDURE ^ jif90N82477(): LONGREAL;
  PROCEDURE jif90N82151(): LONGREAL;
  BEGIN
    IF (l90t < 0.5D0) THEN RETURN (jr90d(2.0D0) * l90t) ELSE RETURN ((jr90d(2.0D0) * l90t) - jr90d(2.0D0)) END;
  END jif90N82151;
  PROCEDURE jif90N82230(): LONGREAL;
  BEGIN
    IF (l90t < 0.5D0) THEN RETURN (((l90x * l90x) * (((((l90s + jr90d(1.0D0))) * l90x) - l90s))) / jr90d(2.0D0)) ELSE RETURN (((((l90x * l90x) * (((((l90s + jr90d(1.0D0))) * l90x) + l90s))) + jr90d(2.0D0))) / jr90d(2.0D0)) END;
  END jif90N82230;
  PROCEDURE jif90N82477(): LONGREAL;
  BEGIN
    IF (l90t < 0.5D0) THEN RETURN ((jr90d(2.0D0) * l90t) * l90t) ELSE RETURN (jr90d(1.0D0) - ((jr90d(2.0D0) * ((jr90d(1.0D0) - l90t))) * ((jr90d(1.0D0) - l90t)))) END;
  END jif90N82477;
BEGIN
        IF jm90equals9019090hT9090cString(jr90str("easeInOutSine"), this.f90easing) THEN
            RETURN (((jr90d(1.0D0) - Math9090s90cos9019090hD((Math9090sget90PI() * l90t)))) * 0.5D0);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(jr90str("easeInOutBack"), this.f90easing) THEN
            l90s := (1.70158D0 * 1.525D0);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90x := jif90N82151();
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN jif90N82230();
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equals9019090hT9090cString(jr90str("easeInOutQuad"), this.f90easing) THEN
            RETURN jif90N82477();
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90t;
    RETURN 0.0D0;
END m90ease9019090pD90rD;
(*jparams GDRectanglePath__m_step_2__pOJ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDRectanglePathDesc) m90step9029090pOJ90rV*(l90layer: Object; l90millis: LONGINT);
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90time: LONGREAL;
    l90edge: INTEGER;
    l90x: LONGREAL;
    l90y: LONGREAL;
    l90width: LONGREAL;
    l90height: LONGREAL;
    jsw90N83212: INTEGER;
    jswcont90N83212: BOOLEAN;
  PROCEDURE jif90N84032(): INTEGER;
  BEGIN
    IF this.f90clockwise THEN RETURN 1 ELSE RETURN (-1) END;
  END jif90N84032;
BEGIN
        IF (this.jself = GDRectanglePath9090sget90EMPTY()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90dx := (jm90getXP9009090h9090cGDGameLayer(l90layer) - this.f90previousX);
        IF jr90exc # NIL THEN RETURN END;
        l90dy := (jm90getYP9009090h9090cGDGameLayer(l90layer) - this.f90previousY);
        IF jr90exc # NIL THEN RETURN END;
        this.f90left := (this.f90left + jr90d(jr90d(l90dx)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90right := (this.f90right + jr90d(jr90d(l90dx)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90top := (this.f90top + jr90d(jr90d(l90dy)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90bottom := (this.f90bottom + jr90d(jr90d(l90dy)));
        IF jr90exc # NIL THEN RETURN END;
        l90time := (GDRectanglePath9090u90duration9009090h(this.jself) * this.f90progress);
        IF jr90exc # NIL THEN RETURN END;
        l90edge := GDRectanglePath9090u90edge9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        l90x := this.f90left;
        l90y := this.f90top;
        l90width := (this.f90right - this.f90left);
        IF jr90exc # NIL THEN RETURN END;
        l90height := (this.f90bottom - this.f90top);
        IF jr90exc # NIL THEN RETURN END;
        jswcont90N83212 := FALSE;
        jsw90N83212 := l90edge;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N83212 = 0) THEN
                l90x := (l90x + (l90width * GDRectanglePath9090u90ease9019090hD(this.jself, (l90time / this.f90horizontal))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N83212 = 1) THEN
                l90x := this.f90right;
                l90y := (l90y + (l90height * GDRectanglePath9090u90ease9019090hD(this.jself, (((l90time - this.f90horizontal)) / this.f90vertical))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N83212 = 2) THEN
                l90y := this.f90bottom;
                l90x := (this.f90right - (l90width * GDRectanglePath9090u90ease9019090hD(this.jself, ((((l90time - this.f90horizontal) - this.f90vertical)) / this.f90horizontal))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N83212 = 3) THEN
                l90y := (this.f90bottom - (l90height * GDRectanglePath9090u90ease9019090hD(this.jself, ((((l90time - (jr90d(2.0D0) * this.f90horizontal)) - this.f90vertical)) / this.f90vertical))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSE
                jr90throw(IllegalStateException9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            EXIT;
        END;
        this.f90previousX := jr90l2i(Math9090s90round9019090hD(l90x));
        IF jr90exc # NIL THEN RETURN END;
        this.f90previousY := jr90l2i(Math9090s90round9019090hD(l90y));
        IF jr90exc # NIL THEN RETURN END;
        jm90setX9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), this.f90previousX);
        IF jr90exc # NIL THEN RETURN END;
        jm90setY9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), this.f90previousY);
        IF jr90exc # NIL THEN RETURN END;
        jm90updatePosition9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        this.f90progress := (this.f90progress + (jr90d(jr90d(((jif90N84032()) * l90millis))) / ((jr90d(1000.0D0) * GDRectanglePath9090u90duration9009090h(this.jself)))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90progress := (this.f90progress - Math9090s90floor9019090hD(this.f90progress));
        IF jr90exc # NIL THEN RETURN END;
END m90step9029090pOJ90rV;


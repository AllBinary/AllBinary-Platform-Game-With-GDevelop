(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDStrokeSurface extends Object*)
TYPE
  GDStrokeSurface* = POINTER TO GDStrokeSurfaceDesc;
  GDStrokeSurfaceDesc* = RECORD (ObjectDesc)
    f90stride*: INTEGER;
    f90rows*: INTEGER;
    f90pixels*: JIntArray;
    f90left*: INTEGER;
    f90top*: INTEGER;
    f90right*: INTEGER;
    f90bottom*: INTEGER;
    f90color*: INTEGER;
  END;
VAR
  GDStrokeSurface9090sinit: BOOLEAN;
  GDStrokeSurface9090sv90EMPTY*: Object;
PROCEDURE GDStrokeSurface9090sget90EMPTY*(): Object; BEGIN GDStrokeSurface9090clinit(); RETURN GDStrokeSurface9090sv90EMPTY END GDStrokeSurface9090sget90EMPTY;
PROCEDURE GDStrokeSurface9090sset90EMPTY*(v: Object): Object; BEGIN GDStrokeSurface9090clinit(); GDStrokeSurface9090sv90EMPTY := v; RETURN v END GDStrokeSurface9090sset90EMPTY;
PROCEDURE GDStrokeSurface9090clinit*();
BEGIN
    IF GDStrokeSurface9090sinit THEN RETURN END;
    GDStrokeSurface9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDStrokeSurface9090sv90EMPTY := GDStrokeSurface9090new9029090hII(0, 0);
    IF jr90exc # NIL THEN RETURN END;
END GDStrokeSurface9090clinit;
PROCEDURE GDStrokeSurface9090initFields*(this: GDStrokeSurface);
BEGIN
    this.f90color := (-16777216);
    IF jr90exc # NIL THEN RETURN END;
END GDStrokeSurface9090initFields;
PROCEDURE GDStrokeSurface9090init9029090pII*(this: GDStrokeSurface; l90width: INTEGER; l90height: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDStrokeSurface9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90stride := l90width;
        this.f90rows := l90height;
        this.f90pixels := jr90newIntArray((l90width * l90height));
        IF jr90exc # NIL THEN RETURN END;
        this.f90left := l90width;
        this.f90top := l90height;
END GDStrokeSurface9090init9029090pII;
PROCEDURE GDStrokeSurface9090new9029090pII*(l90width: INTEGER; l90height: INTEGER): Object;
  VAR this: GDStrokeSurface;
BEGIN
    GDStrokeSurface9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDStrokeSurface9090init9029090pII(this, l90width, l90height);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDStrokeSurface9090new9029090pII;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90width9009090p90rI*(): INTEGER;
BEGIN
        RETURN Math9090s90max9029090hII(0, (this.f90right - this.f90left));
    RETURN 0;
END m90width9009090p90rI;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90height9009090p90rI*(): INTEGER;
BEGIN
        RETURN Math9090s90max9029090hII(0, (this.f90bottom - this.f90top));
    RETURN 0;
END m90height9009090p90rI;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90left9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90left;
    RETURN 0;
END m90left9009090p90rI;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90top9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90top;
    RETURN 0;
END m90top9009090p90rI;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90setColor9019090pI90rV*(l90rgb: INTEGER);
BEGIN
        IF (this.jself # GDStrokeSurface9090sget90EMPTY()) THEN
            this.f90color := jr90borI((-16777216), l90rgb);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setColor9019090pI90rV;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90clear9009090p90rV*();
  VAR
    l90y: INTEGER;
BEGIN
        IF (GDStrokeSurface9090u90width9009090h(this.jself) = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90y := this.f90top;
        WHILE (l90y < this.f90bottom) DO
            IF jr90exc # NIL THEN RETURN END;
            Arrays9090s90fill9049090hAIIII(this.f90pixels, ((l90y * this.f90stride) + this.f90left), ((l90y * this.f90stride) + this.f90right), 0);
            IF jr90exc # NIL THEN RETURN END;
            l90y := l90y + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90left := this.f90stride;
        this.f90right := 0;
        this.f90top := this.f90rows;
        this.f90bottom := 0;
END m90clear9009090p90rV;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90stroke9059090pDDDDD90rV*(l90x1: LONGREAL; l90y1: LONGREAL; l90x2: LONGREAL; l90y2: LONGREAL; l90diameter: LONGREAL);
  VAR
    l90radius: LONGREAL;
    l90minX: INTEGER;
    l90minY: INTEGER;
    l90maxX: INTEGER;
    l90maxY: INTEGER;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90squared: LONGREAL;
    l90t: LONGREAL;
    l90rx: LONGREAL;
    l90ry: LONGREAL;
    l90x: INTEGER;
    l90y: INTEGER;
  PROCEDURE jif90N709910(): LONGREAL;
  BEGIN
    IF (l90squared = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, ((((((jr90d(jr90d(l90x)) - l90x1)) * l90dx) + (((jr90d(jr90d(l90y)) - l90y1)) * l90dy))) / l90squared))) END;
  END jif90N709910;
BEGIN
        IF ((l90diameter <= jr90d(0.0D0)) OR (this.jself = GDStrokeSurface9090sget90EMPTY())) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90radius := Math9090s90max9029090hDD(0.5D0, (l90diameter / jr90d(2.0D0)));
        IF jr90exc # NIL THEN RETURN END;
        l90minX := Math9090s90max9029090hII(0, jr90d2i(Math9090s90floor9019090hD((Math9090s90min9029090hDD(l90x1, l90x2) - l90radius))));
        IF jr90exc # NIL THEN RETURN END;
        l90minY := Math9090s90max9029090hII(0, jr90d2i(Math9090s90floor9019090hD((Math9090s90min9029090hDD(l90y1, l90y2) - l90radius))));
        IF jr90exc # NIL THEN RETURN END;
        l90maxX := Math9090s90min9029090hII((this.f90stride - 1), jr90d2i(Math9090s90ceil9019090hD((Math9090s90max9029090hDD(l90x1, l90x2) + l90radius))));
        IF jr90exc # NIL THEN RETURN END;
        l90maxY := Math9090s90min9029090hII((this.f90rows - 1), jr90d2i(Math9090s90ceil9019090hD((Math9090s90max9029090hDD(l90y1, l90y2) + l90radius))));
        IF jr90exc # NIL THEN RETURN END;
        l90dx := (l90x2 - l90x1);
        IF jr90exc # NIL THEN RETURN END;
        l90dy := (l90y2 - l90y1);
        IF jr90exc # NIL THEN RETURN END;
        l90squared := ((l90dx * l90dx) + (l90dy * l90dy));
        IF jr90exc # NIL THEN RETURN END;
        l90y := l90minY;
        WHILE (l90y <= l90maxY) DO
            IF jr90exc # NIL THEN RETURN END;
            l90x := l90minX;
        WHILE (l90x <= l90maxX) DO
            IF jr90exc # NIL THEN RETURN END;
                l90t := jif90N709910();
                IF jr90exc # NIL THEN RETURN END;
                l90rx := ((jr90d(jr90d(l90x)) - l90x1) - (l90t * l90dx));
                IF jr90exc # NIL THEN RETURN END;
                l90ry := ((jr90d(jr90d(l90y)) - l90y1) - (l90t * l90dy));
                IF jr90exc # NIL THEN RETURN END;
                IF (((l90rx * l90rx) + (l90ry * l90ry)) <= (l90radius * l90radius)) THEN
                    this.f90pixels.a[((l90y * this.f90stride) + l90x)] := this.f90color;
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90left := Math9090s90min9029090hII(this.f90left, l90x);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90top := Math9090s90min9029090hII(this.f90top, l90y);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90right := Math9090s90max9029090hII(this.f90right, (l90x + 1));
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90bottom := Math9090s90max9029090hII(this.f90bottom, (l90y + 1));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90x := l90x + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90y := l90y + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stroke9059090pDDDDD90rV;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90pixel9029090pII90rI*(l90x: INTEGER; l90y: INTEGER): INTEGER;
BEGIN
        IF ((((l90x < this.f90left) OR (l90x >= this.f90right)) OR (l90y < this.f90top)) OR (l90y >= this.f90bottom)) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN this.f90pixels.a[((l90y * this.f90stride) + l90x)];
    RETURN 0;
END m90pixel9029090pII90rI;
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90snapshot9009090p90rO*(): Object;
  VAR
    l90image: Object;
    l90row: INTEGER;
BEGIN
        IF (GDStrokeSurface9090u90width9009090h(this.jself) = 0) THEN
            RETURN GDStrokeSurface9090sget90EMPTY();
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90image := GDStrokeSurface9090new9029090hII(GDStrokeSurface9090u90width9009090h(this.jself), GDStrokeSurface9090u90height9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90left9090cGDStrokeSurface(l90image), 0);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90top9090cGDStrokeSurface(l90image), 0);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90right9090cGDStrokeSurface(l90image), jgetf90stride9090cGDStrokeSurface(l90image));
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90bottom9090cGDStrokeSurface(l90image), jgetf90rows9090cGDStrokeSurface(l90image));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90row := 0;
        WHILE (l90row < jgetf90rows9090cGDStrokeSurface(l90image)) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            System9090s90arraycopy9059090hAIIAIII(this.f90pixels, ((((l90row + this.f90top)) * this.f90stride) + this.f90left), jgetf90pixels9090cGDStrokeSurface(l90image), (l90row * jgetf90stride9090cGDStrokeSurface(l90image)), jgetf90stride9090cGDStrokeSurface(l90image));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90image;
    RETURN NIL;
END m90snapshot9009090p90rO;
(*jparams GDStrokeSurface__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDStrokeSurfaceDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
        IF ((GDStrokeSurface9090u90width9009090h(this.jself) > 0) & (GDStrokeSurface9090u90height9009090h(this.jself) > 0)) THEN
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, ((this.f90top * this.f90stride) + this.f90left), this.f90stride, (l90x + this.f90left), (l90y + this.f90top), GDStrokeSurface9090u90width9009090h(this.jself), GDStrokeSurface9090u90height9009090h(this.jself), TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;


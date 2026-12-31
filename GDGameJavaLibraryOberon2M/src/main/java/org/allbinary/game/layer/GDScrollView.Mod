(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDScrollView extends Object*)
TYPE
  GDScrollView* = POINTER TO GDScrollViewDesc;
  GDScrollViewDesc* = RECORD (ObjectDesc)
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90track*: INTEGER;
    f90thumb*: INTEGER;
    f90stride*: INTEGER;
    f90limit*: INTEGER;
    f90pixels*: JIntArray;
    f90view*: JIntArray;
    f90pointer*: INTEGER;
    f90start*: INTEGER;
    f90initial*: INTEGER;
    f90thumbDrag*: BOOLEAN;
    f90page*: BOOLEAN;
    f90offset*: INTEGER;
  END;
VAR
  GDScrollView9090sinit: BOOLEAN;
  GDScrollView9090sv90EMPTY*: Object;
PROCEDURE GDScrollView9090sget90EMPTY*(): Object; BEGIN GDScrollView9090clinit(); RETURN GDScrollView9090sv90EMPTY END GDScrollView9090sget90EMPTY;
PROCEDURE GDScrollView9090sset90EMPTY*(v: Object): Object; BEGIN GDScrollView9090clinit(); GDScrollView9090sv90EMPTY := v; RETURN v END GDScrollView9090sset90EMPTY;
PROCEDURE GDScrollView9090clinit*();
BEGIN
    IF GDScrollView9090sinit THEN RETURN END;
    GDScrollView9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDScrollView9090sv90EMPTY := GDScrollView9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDScrollView9090clinit;
PROCEDURE GDScrollView9090initFields*(this: GDScrollView);
BEGIN
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90view := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointer := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDScrollView9090initFields;
PROCEDURE GDScrollView9090init9009090p*(this: GDScrollView);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDScrollView9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDScrollView9090init9009090p;
PROCEDURE GDScrollView9090new9009090p*(): Object;
  VAR this: GDScrollView;
BEGIN
    GDScrollView9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDScrollView9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDScrollView9090new9009090p;
PROCEDURE GDScrollView9090init9059090pTIIII*(this: GDScrollView; l90asset: Object; l90width: INTEGER; l90height: INTEGER; l90track: INTEGER; l90thumb: INTEGER);
  VAR
    l90atlas: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDScrollView9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90atlas := GDWorldImage9090s90load9019090hT(l90asset);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90track := l90track;
        this.f90thumb := l90thumb;
        this.f90stride := jm90getWidth9009090h9090cImage(l90atlas);
        IF jr90exc # NIL THEN RETURN END;
        this.f90limit := (jm90getHeight9009090h9090cImage(l90atlas) - l90height);
        IF jr90exc # NIL THEN RETURN END;
        IF (((this.f90limit < 0) OR (this.f90stride < (l90width + l90track))) OR (l90thumb > l90height)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(l90asset));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90pixels := jr90newIntArray((this.f90stride * jm90getHeight9009090h9090cImage(l90atlas)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90view := jr90newIntArray((l90width * l90height));
        IF jr90exc # NIL THEN RETURN END;
        jm90getRGB9079090hAIIIIIII9090cImage(l90atlas, this.f90pixels, 0, this.f90stride, 0, 0, this.f90stride, jm90getHeight9009090h9090cImage(l90atlas));
        IF jr90exc # NIL THEN RETURN END;
END GDScrollView9090init9059090pTIIII;
PROCEDURE GDScrollView9090new9059090pTIIII*(l90asset: Object; l90width: INTEGER; l90height: INTEGER; l90track: INTEGER; l90thumb: INTEGER): Object;
  VAR this: GDScrollView;
BEGIN
    GDScrollView9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDScrollView9090init9059090pTIIII(this, l90asset, l90width, l90height, l90track, l90thumb);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDScrollView9090new9059090pTIIII;
PROCEDURE (VAR this: GDScrollViewDesc) m90position9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90offset;
    RETURN 0;
END m90position9009090p90rI;
PROCEDURE (VAR this: GDScrollViewDesc) m90range9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90limit;
    RETURN 0;
END m90range9009090p90rI;
PROCEDURE (VAR this: GDScrollViewDesc) m90thumbY9019090pI90rI*(l90position: INTEGER): INTEGER;
  PROCEDURE jif90N71745(): INTEGER;
  BEGIN
    IF (this.f90limit = 0) THEN RETURN 0 ELSE RETURN Math9090s90round9019090hF(((jr90d2f(l90position) * jr90d2f(jr90d(jr90d2f(((this.f90height - this.f90thumb)))))) / jr90d2f(jr90d(jr90d2f(this.f90limit))))) END;
  END jif90N71745;
BEGIN
        RETURN jif90N71745();
    RETURN 0;
END m90thumbY9019090pI90rI;
PROCEDURE (VAR this: GDScrollViewDesc) m90drag9059090pIIIIZ90rV*(l90id: INTEGER; l90x: INTEGER; l90y: INTEGER; l90currentY: INTEGER; l90released: BOOLEAN);
  VAR
    l90top: INTEGER;
    l90delta: INTEGER;
    l90change: INTEGER;
  PROCEDURE ^ jif90N72541(): INTEGER;
  PROCEDURE ^ jif90N72825(): INTEGER;
  PROCEDURE jif90N72541(): INTEGER;
  BEGIN
    IF this.f90thumbDrag THEN RETURN Math9090s90round9019090hF(((jr90d2f(l90delta) * jr90d2f(jr90d(jr90d2f(this.f90limit)))) / jr90d2f(jr90d(Math9090s90max9029090hII(1, (this.f90height - this.f90thumb)))))) ELSE RETURN (-l90delta) END;
  END jif90N72541;
  PROCEDURE jif90N72825(): INTEGER;
  BEGIN
    IF (l90currentY < GDScrollView9090u90thumbY9019090hI(this.jself, this.f90initial)) THEN RETURN 0 ELSE RETURN this.f90limit END;
  END jif90N72825;
BEGIN
        IF (((((this.f90limit = 0) OR (l90x < 0)) OR (l90y < 0)) OR (l90x >= this.f90width)) OR (l90y >= this.f90height)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90pointer = (-1)) THEN
            this.f90pointer := l90id;
            this.f90initial := this.f90offset;
            this.f90start := l90y;
            this.f90thumbDrag := ((this.f90track > 0) & (l90x >= (this.f90width - this.f90track)));
            IF jr90exc # NIL THEN RETURN END;
            l90top := GDScrollView9090u90thumbY9019090hI(this.jself, this.f90offset);
            IF jr90exc # NIL THEN RETURN END;
            this.f90page := (this.f90thumbDrag & (((l90y < l90top) OR (l90y >= (l90top + this.f90thumb)))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90pointer # l90id) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90page THEN
            IF l90released THEN
                this.f90offset := jif90N72825();
                IF jr90exc # NIL THEN RETURN END;
            END;
        ELSE
            l90delta := (l90currentY - this.f90start);
            IF jr90exc # NIL THEN RETURN END;
            l90change := jif90N72541();
            IF jr90exc # NIL THEN RETURN END;
            this.f90offset := Math9090s90max9029090hII(0, Math9090s90min9029090hII(this.f90limit, (this.f90initial + l90change)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF l90released THEN
            this.f90pointer := (-1);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90drag9059090pIIIIZ90rV;
PROCEDURE (VAR this: GDScrollViewDesc) m90end9009090p90rV*();
BEGIN
        this.f90pointer := (-1);
        IF jr90exc # NIL THEN RETURN END;
END m90end9009090p90rV;
(*jparams GDScrollView__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDScrollViewDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90position: INTEGER;
    l90top: INTEGER;
    l90textWidth: INTEGER;
    l90dest: INTEGER;
    l90start: INTEGER;
    l90color: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
BEGIN
        l90position := this.f90offset;
        l90top := GDScrollView9090u90thumbY9019090hI(this.jself, l90position);
        IF jr90exc # NIL THEN RETURN END;
        l90textWidth := (this.f90width - this.f90track);
        IF jr90exc # NIL THEN RETURN END;
        l90row := 0;
        LOOP
            IF ~((l90row < this.f90height)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90dest := (l90row * this.f90width);
            IF jr90exc # NIL THEN RETURN END;
            System9090s90arraycopy9059090hAIIAIII(this.f90pixels, (((l90position + l90row)) * this.f90stride), this.f90view, l90dest, l90textWidth);
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90track = 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            System9090s90arraycopy9059090hAIIAIII(this.f90pixels, ((l90row * this.f90stride) + l90textWidth), this.f90view, (l90dest + l90textWidth), this.f90track);
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90row >= l90top) & (l90row < (l90top + this.f90thumb))) THEN
                l90start := ((((l90row - l90top)) * this.f90stride) + this.f90width);
                IF jr90exc # NIL THEN RETURN END;
                l90col := 0;
        WHILE (l90col < this.f90track) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90color := this.f90pixels.a[(l90start + l90col)];
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((jr90iushr(l90color, 24)) > 127) THEN
                        this.f90view.a[((l90dest + l90textWidth) + l90col)] := l90color;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
            l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90row := l90row + 1;
        END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90view, 0, this.f90width, l90x, l90y, this.f90width, this.f90height, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;


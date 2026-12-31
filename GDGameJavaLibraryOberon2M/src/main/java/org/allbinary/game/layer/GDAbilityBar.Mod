(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDAbilityBar extends Object*)
TYPE
  GDAbilityBar* = POINTER TO GDAbilityBarDesc;
  GDAbilityBarDesc* = RECORD (ObjectDesc)
    f90slots*: Object;
    f90icons*: Object;
    f90startX*: INTEGER;
    f90startY*: INTEGER;
    f90stepX*: INTEGER;
    f90stepY*: INTEGER;
    f90size*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90stride*: INTEGER;
    f90pixels*: JIntArray;
    f90useKeys*: BOOLEAN;
    f90time*: LONGINT;
  END;
VAR
  GDAbilityBar9090sinit: BOOLEAN;
  GDAbilityBar9090sv90EMPTY*: Object;
PROCEDURE GDAbilityBar9090sget90EMPTY*(): Object; BEGIN GDAbilityBar9090clinit(); RETURN GDAbilityBar9090sv90EMPTY END GDAbilityBar9090sget90EMPTY;
PROCEDURE GDAbilityBar9090sset90EMPTY*(v: Object): Object; BEGIN GDAbilityBar9090clinit(); GDAbilityBar9090sv90EMPTY := v; RETURN v END GDAbilityBar9090sset90EMPTY;
PROCEDURE GDAbilityBar9090clinit*();
BEGIN
    IF GDAbilityBar9090sinit THEN RETURN END;
    GDAbilityBar9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDAbilityBar9090sv90EMPTY := GDAbilityBar9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDAbilityBar9090clinit;
PROCEDURE GDAbilityBar9090initFields*(this: GDAbilityBar);
BEGIN
    this.f90slots := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90icons := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDAbilityBar9090initFields;
PROCEDURE GDAbilityBar9090init9009090p*(this: GDAbilityBar);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDAbilityBar9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDAbilityBar9090init9009090p;
PROCEDURE GDAbilityBar9090new9009090p*(): Object;
  VAR this: GDAbilityBar;
BEGIN
    GDAbilityBar9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAbilityBar9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAbilityBar9090new9009090p;
PROCEDURE GDAbilityBar9090init90109090pTTIIIIIIZZ*(this: GDAbilityBar; l90atlas: Object; l90names: Object; l90width: INTEGER; l90height: INTEGER; l90x: INTEGER; l90y: INTEGER; l90size: INTEGER; l90spacing: INTEGER; l90vertical: BOOLEAN; l90keys: BOOLEAN);
  VAR
    l90icon90j1: Object;
    l90image: Object;
    jfi90N76667: INTEGER;
    jfit90N76667: Object;
  PROCEDURE ^ jif90N76543(): INTEGER;
  PROCEDURE ^ jif90N76600(): INTEGER;
  PROCEDURE jif90N76543(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN 0 ELSE RETURN (l90size + l90spacing) END;
  END jif90N76543;
  PROCEDURE jif90N76600(): INTEGER;
  BEGIN
    IF l90vertical THEN RETURN (l90size + l90spacing) ELSE RETURN 0 END;
  END jif90N76600;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDAbilityBar9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90startX := l90x;
        this.f90startY := l90y;
        this.f90size := l90size;
        this.f90stepX := jif90N76543();
        IF jr90exc # NIL THEN RETURN END;
        this.f90stepY := jif90N76600();
        IF jr90exc # NIL THEN RETURN END;
        this.f90useKeys := l90keys;
        jfit90N76667 := jm90iterator9009090h(jm90split9019090hT9090cString(l90names, jr90str(",")));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N76667 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N76667) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90icon90j1 := jm90next9009090h9090cIterator(jfit90N76667);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cArrayList(this.f90icons, l90icon90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90image := GDWorldImage9090s90load9019090hT(l90atlas);
        IF jr90exc # NIL THEN RETURN END;
        this.f90stride := jm90getWidth9009090h9090cImage(l90image);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pixels := jr90newIntArray((this.f90stride * jm90getHeight9009090h9090cImage(l90image)));
        IF jr90exc # NIL THEN RETURN END;
        jm90getRGB9079090hAIIIIIII9090cImage(l90image, this.f90pixels, 0, this.f90stride, 0, 0, this.f90stride, jm90getHeight9009090h9090cImage(l90image));
        IF jr90exc # NIL THEN RETURN END;
END GDAbilityBar9090init90109090pTTIIIIIIZZ;
PROCEDURE GDAbilityBar9090new90109090pTTIIIIIIZZ*(l90atlas: Object; l90names: Object; l90width: INTEGER; l90height: INTEGER; l90x: INTEGER; l90y: INTEGER; l90size: INTEGER; l90spacing: INTEGER; l90vertical: BOOLEAN; l90keys: BOOLEAN): Object;
  VAR this: GDAbilityBar;
BEGIN
    GDAbilityBar9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAbilityBar9090init90109090pTTIIIIIIZZ(this, l90atlas, l90names, l90width, l90height, l90x, l90y, l90size, l90spacing, l90vertical, l90keys);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAbilityBar9090new90109090pTTIIIIIIZZ;
(*jparams GDAbilityBar__m_slot_1__pT_rO String*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90slot9019090pT90rO*(l90id: Object): Object;
  VAR
    l90slot: Object;
    jfi90N77257: INTEGER;
    jfit90N77257: Object;
BEGIN
        jfit90N77257 := jm90iterator9009090h(this.f90slots);
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N77257 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N77257) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90slot := jm90next9009090h9090cIterator(jfit90N77257);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90equals9019090hT9090cString(jgetf90id9090cGDAbilityBar90Slot(l90slot), l90id) THEN
                RETURN l90slot;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unknown ability "), l90id)));
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90slot9019090pT90rO;
(*jparams GDAbilityBar__m_add_6__pTTTTDI_rV String,String,String,String,_,_*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90add9069090pTTTTDI90rV*(l90id: Object; l90name: Object; l90icon90j1: Object; l90key: Object; l90seconds: LONGREAL; l90maximum: INTEGER);
  VAR
    l90found: BOOLEAN;
    l90existing: Object;
    l90slot: Object;
    jfi90N77545: INTEGER;
    jfit90N77545: Object;
  PROCEDURE jif90N77685(): Object;
  BEGIN
    IF l90found THEN RETURN GDAbilityBar9090u90slot9019090hT(this.jself, l90id) ELSE RETURN GDAbilityBar90Slot9090new9009090h() END;
  END jif90N77685;
BEGIN
        IF (this.jself = GDAbilityBar9090sget90EMPTY()) THEN
            jr90throw(IllegalStateException9090new9019090hT(jr90str("Uninitialized ability bar")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90found := FALSE;
        jfit90N77545 := jm90iterator9009090h(this.f90slots);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N77545 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N77545) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90existing := jm90next9009090h9090cIterator(jfit90N77545);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hT9090cString(jgetf90id9090cGDAbilityBar90Slot(l90existing), l90id) THEN
                l90found := TRUE;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90slot := jif90N77685();
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90id9090cGDAbilityBar90Slot(l90slot), l90id);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90name9090cGDAbilityBar90Slot(l90slot), l90name);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90key9090cGDAbilityBar90Slot(l90slot), l90key);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90icon9090cGDAbilityBar90Slot(l90slot), jm90indexOf9019090hT9090cArrayList(this.f90icons, l90icon90j1));
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90icon9090cGDAbilityBar90Slot(l90slot) < 0) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Missing ability icon "), l90icon90j1)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90interval9090cGDAbilityBar90Slot(l90slot), Math9090s90max9029090hJU(jr90long(0), Math9090s90round9019090hD((l90seconds * jr90d(1000.0D0)))));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90maximum9090cGDAbilityBar90Slot(l90slot), Math9090s90max9029090hII(0, l90maximum));
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDAbilityBar90Slot(l90slot);
        IF jr90exc # NIL THEN RETURN END;
        IF (~l90found) THEN
            jm90add9019090hO9090cArrayList(this.f90slots, l90slot);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90add9069090pTTTTDI90rV;
PROCEDURE (VAR this: GDAbilityBarDesc) m90reset9009090p90rV*();
  VAR
    l90item: Object;
    jfi90N78355: INTEGER;
    jfit90N78355: Object;
BEGIN
        jfit90N78355 := jm90iterator9009090h(this.f90slots);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N78355 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N78355) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90item := jm90next9009090h9090cIterator(jfit90N78355);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDAbilityBar90Slot(l90item);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90reset9009090p90rV;
(*jparams GDAbilityBar__m_lock_2__pTZ_rV String,_*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90lock9029090pTZ90rV*(l90id: Object; l90locked: BOOLEAN);
BEGIN
        jr90setget(jgetf90locked9090cGDAbilityBar90Slot(GDAbilityBar9090u90slot9019090hT(this.jself, l90id)), l90locked);
        IF jr90exc # NIL THEN RETURN END;
END m90lock9029090pTZ90rV;
(*jparams GDAbilityBar__m_highlight_2__pTZ_rV String,_*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90highlight9029090pTZ90rV*(l90id: Object; l90active: BOOLEAN);
BEGIN
        jr90setget(jgetf90highlighted9090cGDAbilityBar90Slot(GDAbilityBar9090u90slot9019090hT(this.jself, l90id)), l90active);
        IF jr90exc # NIL THEN RETURN END;
END m90highlight9029090pTZ90rV;
(*jparams GDAbilityBar__m_triggered_1__pT_rZ String*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90triggered9019090pT90rZ*(l90id: Object): BOOLEAN;
BEGIN
        RETURN jgetf90triggered9090cGDAbilityBar90Slot(GDAbilityBar9090u90slot9019090hT(this.jself, l90id));
    RETURN FALSE;
END m90triggered9019090pT90rZ;
(*jparams GDAbilityBar__m_locked_1__pT_rZ String*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90locked9019090pT90rZ*(l90id: Object): BOOLEAN;
BEGIN
        RETURN jgetf90locked9090cGDAbilityBar90Slot(GDAbilityBar9090u90slot9019090hT(this.jself, l90id));
    RETURN FALSE;
END m90locked9019090pT90rZ;
(*jparams GDAbilityBar__m_charges_1__pT_rI String*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90charges9019090pT90rI*(l90id: Object): INTEGER;
BEGIN
        RETURN jgetf90charges9090cGDAbilityBar90Slot(GDAbilityBar9090u90slot9019090hT(this.jself, l90id));
    RETURN 0;
END m90charges9019090pT90rI;
PROCEDURE (VAR this: GDAbilityBarDesc) m90count9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90slots);
    RETURN 0;
END m90count9009090p90rI;
PROCEDURE (VAR this: GDAbilityBarDesc) m90key9019090pI90rT*(l90index: INTEGER): Object;
BEGIN
        RETURN jgetf90key9090cGDAbilityBar90Slot(jm90get9019090hI9090cArrayList(this.f90slots, l90index));
    RETURN NIL;
END m90key9019090pI90rT;
PROCEDURE (VAR this: GDAbilityBarDesc) m90keys9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90useKeys;
    RETURN FALSE;
END m90keys9009090p90rZ;
(*jparams GDAbilityBar__m_remaining_1__pT_rJ String*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90remaining9019090pT90rJ*(l90id: Object): LONGINT;
BEGIN
        RETURN Math9090s90max9029090hIJ(0, (jgetf90deadline9090cGDAbilityBar90Slot(GDAbilityBar9090u90slot9019090hT(this.jself, l90id)) - this.f90time));
    RETURN 0;
END m90remaining9019090pT90rJ;
PROCEDURE (VAR this: GDAbilityBarDesc) m90begin9019090pJ90rV*(l90now: LONGINT);
  VAR
    l90item: Object;
    jfi90N7992990: INTEGER;
    jfit90N7992990: Object;
BEGIN
        this.f90time := l90now;
        jfit90N7992990 := jm90iterator9009090h(this.f90slots);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N7992990 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N7992990) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90item := jm90next9009090h9090cIterator(jfit90N7992990);
            IF jr90exc # NIL THEN RETURN END;
            jm90advance9019090hJ9090cGDAbilityBar90Slot(l90item, l90now);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90begin9019090pJ90rV;
PROCEDURE (VAR this: GDAbilityBarDesc) m90input9039090pIZZ90rV*(l90index: INTEGER; l90held: BOOLEAN; l90pressed: BOOLEAN);
  VAR
    l90slot: Object;
BEGIN
        l90slot := jm90get9019090hI9090cArrayList(this.f90slots, l90index);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90pressed OR ((l90held & (~jgetf90held9090cGDAbilityBar90Slot(l90slot))))) THEN
            jm90trigger9019090hJ9090cGDAbilityBar90Slot(l90slot, this.f90time);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90held9090cGDAbilityBar90Slot(l90slot), l90held);
        IF jr90exc # NIL THEN RETURN END;
END m90input9039090pIZZ90rV;
PROCEDURE (VAR this: GDAbilityBarDesc) m90at9029090pII90rI*(l90x: INTEGER; l90y: INTEGER): INTEGER;
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90index: INTEGER;
BEGIN
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cArrayList(this.f90slots)) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90dx := ((l90x - this.f90startX) - (l90index * this.f90stepX));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90dy := ((l90y - this.f90startY) - (l90index * this.f90stepY));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((((l90dx >= 0) & (l90dx < this.f90size)) & (l90dy >= 0)) & (l90dy < this.f90size)) THEN
                RETURN l90index;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (-1);
    RETURN 0;
END m90at9029090pII90rI;
PROCEDURE (VAR this: GDAbilityBarDesc) m90click9049090pIIII90rV*(l90x1: INTEGER; l90y1: INTEGER; l90x2: INTEGER; l90y2: INTEGER);
  VAR
    l90index: INTEGER;
BEGIN
        l90index := GDAbilityBar9090u90at9029090hII(this.jself, l90x1, l90y1);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90index >= 0) & (l90index = GDAbilityBar9090u90at9029090hII(this.jself, l90x2, l90y2))) THEN
            jm90trigger9019090hJ9090cObject(jm90get9019090hI9090cArrayList(this.f90slots, l90index), this.f90time);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90click9049090pIIII90rV;
(*jparams GDAbilityBar__m_draw_5__pOIIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90draw9059090pOIIII90rV*(l90graphics: Object; l90index: INTEGER; l90x: INTEGER; l90y: INTEGER; l90rows: INTEGER);
  VAR
    l90start: INTEGER;
    l90offset: INTEGER;
BEGIN
        l90start := (this.f90size - l90rows);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90rows > 0) THEN
            l90offset := (((((this.f90height + (jr90idiv(l90index, 4) * this.f90size)) + l90start)) * this.f90stride) + (jr90irem(l90index, 4) * this.f90size));
            IF jr90exc # NIL THEN RETURN END;
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, l90offset, this.f90stride, l90x, (l90y + l90start), this.f90size, l90rows, TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90draw9059090pOIIII90rV;
(*jparams GDAbilityBar__m_label_5__pOTIII_rV Graphics,String,_,_,_*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90label9059090pOTIII90rV*(l90graphics: Object; l90value: Object; l90kind: INTEGER; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90first: INTEGER;
    l90glyph: INTEGER;
    l90offset: INTEGER;
    l90i: INTEGER;
BEGIN
        l90first := (this.f90height + (this.f90size * (jr90idiv(((jm90size9009090h9090cArrayList(this.f90icons) + 6)), 4))));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90length9009090h9090cString(l90value))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90glyph := jm90indexOf9019090hC9090cString(jr90str("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"), Character9090s90toUpperCase9019090hU(jm90charAt9019090hI9090cString(l90value, l90i)));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90glyph < 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90offset := ((((l90first + (((l90kind + jr90idiv(l90glyph, 10))) * 30))) * this.f90stride) + (jr90irem(l90glyph, 10) * 28));
            IF jr90exc # NIL THEN RETURN END;
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, l90offset, this.f90stride, (l90x + (l90i * 16)), l90y, 28, 30, TRUE);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90label9059090pOTIII90rV;
(*jparams GDAbilityBar__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDAbilityBarDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90slot: Object;
    l90left: INTEGER;
    l90top: INTEGER;
    l90remaining: LONGINT;
    l90index: INTEGER;
BEGIN
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, this.f90stride, l90x, l90y, this.f90width, this.f90height, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cArrayList(this.f90slots)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90slot := jm90get9019090hI9090cArrayList(this.f90slots, l90index);
            IF jr90exc # NIL THEN RETURN END;
            l90left := ((l90x + this.f90startX) + (l90index * this.f90stepX));
            IF jr90exc # NIL THEN RETURN END;
            l90top := ((l90y + this.f90startY) + (l90index * this.f90stepY));
            IF jr90exc # NIL THEN RETURN END;
            GDAbilityBar9090u90draw9059090hOIIII(this.jself, l90graphics, jgetf90icon9090cGDAbilityBar90Slot(l90slot), l90left, l90top, this.f90size);
            IF jr90exc # NIL THEN RETURN END;
            IF jgetf90highlighted9090cGDAbilityBar90Slot(l90slot) THEN
                GDAbilityBar9090u90draw9059090hOIIII(this.jself, l90graphics, (jm90size9009090h9090cArrayList(this.f90icons) + 1), l90left, l90top, this.f90size);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jgetf90locked9090cGDAbilityBar90Slot(l90slot) THEN
                GDAbilityBar9090u90draw9059090hOIIII(this.jself, l90graphics, jm90size9009090h9090cArrayList(this.f90icons), l90left, l90top, this.f90size);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90remaining := Math9090s90max9029090hIJ(0, (jgetf90deadline9090cGDAbilityBar90Slot(l90slot) - this.f90time));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90remaining > 0) & (jgetf90interval9090cGDAbilityBar90Slot(l90slot) > 0)) THEN
                GDAbilityBar9090u90draw9059090hOIIII(this.jself, l90graphics, (jm90size9009090h9090cArrayList(this.f90icons) + 2), l90left, l90top, jr90l2i(Math9090s90min9029090hIJ(this.f90size, jr90ldiv((l90remaining * this.f90size), jgetf90interval9090cGDAbilityBar90Slot(l90slot)))));
                IF jr90exc # NIL THEN RETURN END;
                GDAbilityBar9090u90label9059090hOTIII(this.jself, l90graphics, Long9090s90toString9019090hJ(jr90ldiv(((l90remaining + 999)), 1000)), 5, ((l90left + jr90idiv(this.f90size, 2)) - 14), ((l90top + jr90idiv(this.f90size, 2)) - 12));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90useKeys THEN
                GDAbilityBar9090u90label9059090hOTIII(this.jself, l90graphics, jgetf90key9090cGDAbilityBar90Slot(l90slot), 0, l90left, (l90top - 3));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF (jgetf90maximum9090cGDAbilityBar90Slot(l90slot) > 0) THEN
                GDAbilityBar9090u90label9059090hOTIII(this.jself, l90graphics, Integer9090s90toString9019090hI(jgetf90charges9090cGDAbilityBar90Slot(l90slot)), 4, ((l90left + this.f90size) - 29), ((l90top + this.f90size) - 31));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

(*jclass GDAbilityBar_Slot extends Object*)
(*jouter GDAbilityBar_Slot GDAbilityBar static*)
TYPE
  GDAbilityBar90Slot* = POINTER TO GDAbilityBar90SlotDesc;
  GDAbilityBar90SlotDesc* = RECORD (ObjectDesc)
    f90id*: Object;
    f90name*: Object;
    f90key*: Object;
    f90icon*: INTEGER;
    f90interval*: LONGINT;
    f90deadline*: LONGINT;
    f90maximum*: INTEGER;
    f90charges*: INTEGER;
    f90locked*: BOOLEAN;
    f90highlighted*: BOOLEAN;
    f90triggered*: BOOLEAN;
    f90held*: BOOLEAN;
  END;
VAR
  GDAbilityBar90Slot9090sinit: BOOLEAN;
PROCEDURE GDAbilityBar90Slot9090clinit*();
BEGIN
    IF GDAbilityBar90Slot9090sinit THEN RETURN END;
    GDAbilityBar90Slot9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDAbilityBar90Slot9090clinit;
PROCEDURE GDAbilityBar90Slot9090initFields*(this: GDAbilityBar90Slot);
BEGIN
    this.f90id := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90name := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90key := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDAbilityBar90Slot9090initFields;
PROCEDURE GDAbilityBar90Slot9090init9009090p*(this: GDAbilityBar90Slot);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDAbilityBar90Slot9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDAbilityBar90Slot9090init9009090p;
PROCEDURE GDAbilityBar90Slot9090new9009090p*(): Object;
  VAR this: GDAbilityBar90Slot;
BEGIN
    GDAbilityBar90Slot9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDAbilityBar90Slot9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDAbilityBar90Slot9090new9009090p;
PROCEDURE (VAR this: GDAbilityBar90SlotDesc) m90reset9009090p90rV*();
BEGIN
            this.f90deadline := 0;
            this.f90charges := this.f90maximum;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDAbilityBar90SlotDesc) m90advance9019090pJ90rV*(l90now: LONGINT);
  PROCEDURE jif90N759914(): LONGINT;
  BEGIN
    IF (this.f90charges < this.f90maximum) THEN RETURN (l90now + this.f90interval) ELSE RETURN 0 END;
  END jif90N759914;
BEGIN
            this.f90triggered := FALSE;
            IF ((this.f90deadline = 0) OR (this.f90deadline > l90now)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((this.f90maximum > 0) & (this.f90charges < this.f90maximum)) THEN
                this.f90charges := this.f90charges + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90deadline := jif90N759914();
            IF jr90exc # NIL THEN RETURN END;
END m90advance9019090pJ90rV;
PROCEDURE (VAR this: GDAbilityBar90SlotDesc) m90trigger9019090pJ90rV*(l90now: LONGINT);
  PROCEDURE jif90N76053(): BOOLEAN;
  BEGIN
    IF (this.f90maximum = 0) THEN RETURN (this.f90deadline > l90now) ELSE RETURN (this.f90charges = 0) END;
  END jif90N76053;
BEGIN
            IF ((this.f90locked OR this.f90triggered) OR (jif90N76053())) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90maximum > 0) THEN
                this.f90charges := this.f90charges - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((this.f90interval > 0) & (this.f90deadline = 0)) THEN
                this.f90deadline := (l90now + this.f90interval);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90triggered := TRUE;
END m90trigger9019090pJ90rV;


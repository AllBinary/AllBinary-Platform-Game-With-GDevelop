(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDLevelSelector extends Object*)
TYPE
  GDLevelSelector* = POINTER TO GDLevelSelectorDesc;
  GDLevelSelectorDesc* = RECORD (ObjectDesc)
    f90positions*: JIntArray;
    f90total*: INTEGER;
    f90slots*: INTEGER;
    f90atlas*: JObjArray;
    f90showStars*: BOOLEAN;
    f90stars*: JObjArray;
    f90unlocked*: INTEGER;
    f90chosen*: INTEGER;
    f90page*: INTEGER;
  END;
VAR
  GDLevelSelector9090sinit: BOOLEAN;
  GDLevelSelector9090sv90NONE*: Object;
PROCEDURE GDLevelSelector9090sget90NONE*(): Object; BEGIN GDLevelSelector9090clinit(); RETURN GDLevelSelector9090sv90NONE END GDLevelSelector9090sget90NONE;
PROCEDURE GDLevelSelector9090sset90NONE*(v: Object): Object; BEGIN GDLevelSelector9090clinit(); GDLevelSelector9090sv90NONE := v; RETURN v END GDLevelSelector9090sset90NONE;
PROCEDURE GDLevelSelector9090clinit*();
BEGIN
    IF GDLevelSelector9090sinit THEN RETURN END;
    GDLevelSelector9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDLevelSelector9090sv90NONE := GDLevelSelector9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLevelSelector9090clinit;
PROCEDURE GDLevelSelector9090initFields*(this: GDLevelSelector);
BEGIN
    this.f90stars := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDLevelSelector9090initFields;
PROCEDURE GDLevelSelector9090init9009090p*(this: GDLevelSelector);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLevelSelector9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90positions := jr90newIntArray(0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90total := 0;
        this.f90slots := 0;
        this.f90atlas := jr90newObjArray(0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90showStars := FALSE;
END GDLevelSelector9090init9009090p;
PROCEDURE GDLevelSelector9090new9009090p*(): Object;
  VAR this: GDLevelSelector;
BEGIN
    GDLevelSelector9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLevelSelector9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLevelSelector9090new9009090p;
PROCEDURE GDLevelSelector9090init9059090pTIIZAI*(this: GDLevelSelector; l90resource: Object; l90count: INTEGER; l90available: INTEGER; l90showStars: BOOLEAN; l90positions: JIntArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLevelSelector9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90positions := l90positions;
        this.f90total := l90count;
        this.f90unlocked := l90available;
        this.f90slots := (jr90idiv(jr90alen(l90positions), 2) - 3);
        IF jr90exc # NIL THEN RETURN END;
        this.f90showStars := l90showStars;
        this.f90atlas := jr90putObj(jr90newObjArray(1), 0, GDWorldImage9090s90load9019090hT(l90resource));
        IF jr90exc # NIL THEN RETURN END;
END GDLevelSelector9090init9059090pTIIZAI;
PROCEDURE GDLevelSelector9090new9059090pTIIZAI*(l90resource: Object; l90count: INTEGER; l90available: INTEGER; l90showStars: BOOLEAN; l90positions: JIntArray): Object;
  VAR this: GDLevelSelector;
BEGIN
    GDLevelSelector9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLevelSelector9090init9059090pTIIZAI(this, l90resource, l90count, l90available, l90showStars, l90positions);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLevelSelector9090new9059090pTIIZAI;
PROCEDURE (VAR this: GDLevelSelectorDesc) m90setStars9019090pAO90rV*(l90values: JObjArray);
BEGIN
        this.f90stars := l90values;
END m90setStars9019090pAO90rV;
PROCEDURE (VAR this: GDLevelSelectorDesc) m90goToLevel9019090pI90rV*(l90level: INTEGER);
BEGIN
        IF (this.f90slots > 0) THEN
            this.f90page := jr90idiv(Math9090s90max9029090hII(0, (Math9090s90min9029090hII(l90level, this.f90total) - 1)), this.f90slots);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90goToLevel9019090pI90rV;
PROCEDURE (VAR this: GDLevelSelectorDesc) m90click9029090pII90rV*(l90x: INTEGER; l90y: INTEGER);
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90size: INTEGER;
    l90level: INTEGER;
    l90i: INTEGER;
  PROCEDURE jif90N71138(): INTEGER;
  BEGIN
    IF (l90i < this.f90slots) THEN RETURN 96 ELSE RETURN 64 END;
  END jif90N71138;
BEGIN
        l90i := 0;
        LOOP
            IF ~((l90i < (this.f90slots + 2))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90dx := (l90x - this.f90positions.a[(l90i * 2)]);
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (l90y - this.f90positions.a[((l90i * 2) + 1)]);
            IF jr90exc # NIL THEN RETURN END;
            l90size := jif90N71138();
            IF jr90exc # NIL THEN RETURN END;
            IF ((((l90dx < 0) OR (l90dy < 0)) OR (l90dx >= l90size)) OR (l90dy >= l90size)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90i = this.f90slots) THEN
                this.f90page := Math9090s90max9029090hII(0, (this.f90page - 1));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (l90i > this.f90slots) THEN
                IF ((((this.f90page + 1)) * this.f90slots) < this.f90total) THEN
                    this.f90page := this.f90page + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90level := (((this.f90page * this.f90slots) + l90i) + 1);
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90level <= this.f90unlocked) & (l90level <= this.f90total)) THEN
                    this.f90chosen := l90level;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90click9029090pII90rV;
(*jparams GDLevelSelector__m_region_6__pOIIIII_rV Graphics,_,_,_,_,_*)
PROCEDURE (VAR this: GDLevelSelectorDesc) m90region9069090pOIIIII90rV*(l90graphics: Object; l90index: INTEGER; l90width: INTEGER; l90height: INTEGER; l90x: INTEGER; l90y: INTEGER);
BEGIN
        jm90drawRegion90999090hOIIIIIIII9090cGraphics(l90graphics, this.f90atlas.a[0], (jr90irem(l90index, 10) * 96), (jr90idiv(l90index, 10) * 96), l90width, l90height, 0, l90x, l90y, jr90borI(Graphics9090sget90TOP(), Graphics9090sget90LEFT()));
        IF jr90exc # NIL THEN RETURN END;
END m90region9069090pOIIIII90rV;
(*jparams GDLevelSelector__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDLevelSelectorDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90level: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90score: INTEGER;
    l90i: INTEGER;
    l90offset: INTEGER;
  PROCEDURE ^ jif90N72464(): INTEGER;
  PROCEDURE ^ jif90N72568(): INTEGER;
  PROCEDURE jif90N72464(): INTEGER;
  BEGIN
    IF (l90level <= this.f90unlocked) THEN RETURN l90level ELSE RETURN 0 END;
  END jif90N72464;
  PROCEDURE jif90N72568(): INTEGER;
  BEGIN
    IF ((l90level <= jr90alen(this.f90stars)) & jisa90Number(this.f90stars.a[(l90level - 1)])) THEN RETURN jm90intValue9009090h9090cNumber((jcast90Number(this.f90stars.a[(l90level - 1)]))) ELSE RETURN 0 END;
  END jif90N72568;
BEGIN
        l90i := 0;
        LOOP
            IF ~((l90i < this.f90slots)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90level := (((this.f90page * this.f90slots) + l90i) + 1);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90level > this.f90total) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90left := (l90x + this.f90positions.a[(2 * l90i)]);
            IF jr90exc # NIL THEN RETURN END;
            l90top := (l90y + this.f90positions.a[((2 * l90i) + 1)]);
            IF jr90exc # NIL THEN RETURN END;
            GDLevelSelector9090u90region9069090hOIIIII(this.jself, l90graphics, jif90N72464(), 96, 96, l90left, l90top);
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90showStars THEN
                l90score := jif90N72568();
                IF jr90exc # NIL THEN RETURN END;
                GDLevelSelector9090u90region9069090hOIIIII(this.jself, l90graphics, ((this.f90total + 1) + Math9090s90max9029090hII(0, Math9090s90min9029090hII(3, l90score))), 91, 35, (l90left + 2), (l90top + 98));
                IF jr90exc # NIL THEN RETURN END;
            END;
            l90i := l90i + 1;
        END;
        IF (this.f90total > this.f90slots) THEN
            GDLevelSelector9090u90region9069090hOIIIII(this.jself, l90graphics, ((this.f90total + 7) + this.f90page), 96, 40, (l90x + this.f90positions.a[(jr90alen(this.f90positions) - 2)]), (l90y + this.f90positions.a[(jr90alen(this.f90positions) - 1)]));
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < 2) DO
                IF jr90exc # NIL THEN RETURN END;
                l90offset := (2 * ((this.f90slots + l90i)));
                IF jr90exc # NIL THEN RETURN END;
                GDLevelSelector9090u90region9069090hOIIIII(this.jself, l90graphics, ((this.f90total + 5) + l90i), 64, 64, (l90x + this.f90positions.a[l90offset]), (l90y + this.f90positions.a[(l90offset + 1)]));
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;


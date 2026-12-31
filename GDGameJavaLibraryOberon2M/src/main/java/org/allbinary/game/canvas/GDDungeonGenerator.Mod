(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDDungeonGenerator extends Object*)
TYPE
  GDDungeonGenerator* = POINTER TO GDDungeonGeneratorDesc;
  GDDungeonGeneratorDesc* = RECORD (ObjectDesc)
    f90random*: Object;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90tiles*: JIntArray;
    f90rooms*: Object;
    f90steps*: INTEGER;
    f90restarts*: INTEGER;
  END;
VAR
  GDDungeonGenerator9090sinit: BOOLEAN;
  GDDungeonGenerator9090sv90CORRIDOR*: INTEGER;
  GDDungeonGenerator9090sv90FLOOR*: INTEGER;
  GDDungeonGenerator9090sv90MAX90CELLS*: INTEGER;
PROCEDURE GDDungeonGenerator9090sget90CORRIDOR*(): INTEGER; BEGIN GDDungeonGenerator9090clinit(); RETURN GDDungeonGenerator9090sv90CORRIDOR END GDDungeonGenerator9090sget90CORRIDOR;
PROCEDURE GDDungeonGenerator9090sset90CORRIDOR*(v: INTEGER): INTEGER; BEGIN GDDungeonGenerator9090clinit(); GDDungeonGenerator9090sv90CORRIDOR := v; RETURN v END GDDungeonGenerator9090sset90CORRIDOR;
PROCEDURE GDDungeonGenerator9090sget90FLOOR*(): INTEGER; BEGIN GDDungeonGenerator9090clinit(); RETURN GDDungeonGenerator9090sv90FLOOR END GDDungeonGenerator9090sget90FLOOR;
PROCEDURE GDDungeonGenerator9090sset90FLOOR*(v: INTEGER): INTEGER; BEGIN GDDungeonGenerator9090clinit(); GDDungeonGenerator9090sv90FLOOR := v; RETURN v END GDDungeonGenerator9090sset90FLOOR;
PROCEDURE GDDungeonGenerator9090sget90MAX90CELLS*(): INTEGER; BEGIN GDDungeonGenerator9090clinit(); RETURN GDDungeonGenerator9090sv90MAX90CELLS END GDDungeonGenerator9090sget90MAX90CELLS;
PROCEDURE GDDungeonGenerator9090sset90MAX90CELLS*(v: INTEGER): INTEGER; BEGIN GDDungeonGenerator9090clinit(); GDDungeonGenerator9090sv90MAX90CELLS := v; RETURN v END GDDungeonGenerator9090sset90MAX90CELLS;
PROCEDURE GDDungeonGenerator9090clinit*();
BEGIN
    IF GDDungeonGenerator9090sinit THEN RETURN END;
    GDDungeonGenerator9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDDungeonGenerator9090sv90CORRIDOR := (-1);
    IF jr90exc # NIL THEN RETURN END;
    GDDungeonGenerator9090sv90FLOOR := (-2);
    IF jr90exc # NIL THEN RETURN END;
    GDDungeonGenerator9090sv90MAX90CELLS := 65536;
END GDDungeonGenerator9090clinit;
PROCEDURE GDDungeonGenerator9090initFields*(this: GDDungeonGenerator);
BEGIN
    this.f90rooms := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDDungeonGenerator9090initFields;
PROCEDURE GDDungeonGenerator9090init9039090pIIO*(this: GDDungeonGenerator; l90width: INTEGER; l90height: INTEGER; l90random: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDDungeonGenerator9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        IF (((l90width < 3) OR (l90height < 3)) OR (l90width > jr90idiv(GDDungeonGenerator9090sget90MAX90CELLS(), l90height))) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Invalid dungeon grid")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90tiles := jr90newIntArray((l90width * l90height));
        IF jr90exc # NIL THEN RETURN END;
        this.f90random := l90random;
END GDDungeonGenerator9090init9039090pIIO;
PROCEDURE GDDungeonGenerator9090new9039090pIIO*(l90width: INTEGER; l90height: INTEGER; l90random: Object): Object;
  VAR this: GDDungeonGenerator;
BEGIN
    GDDungeonGenerator9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDungeonGenerator9090init9039090pIIO(this, l90width, l90height, l90random);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDungeonGenerator9090new9039090pIIO;
PROCEDURE (VAR this: GDDungeonGeneratorDesc) m90range9029090pII90rI*(l90min: INTEGER; l90max: INTEGER): INTEGER;
BEGIN
        RETURN (l90min + jm90nextInt9019090hI9090cRandom(this.f90random, Math9090s90max9029090hII(1, ((l90max - l90min) + 1))));
    RETURN 0;
END m90range9029090pII90rI;
PROCEDURE (VAR this: GDDungeonGeneratorDesc) m90free9049090pIIII90rZ*(l90x: INTEGER; l90y: INTEGER; l90w: INTEGER; l90h: INTEGER): BOOLEAN;
  VAR
    l90col: INTEGER;
    l90row: INTEGER;
BEGIN
        l90row := (l90y - 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        WHILE (l90row <= (l90y + l90h)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90col := (l90x - 1);
            IF jr90exc # NIL THEN RETURN FALSE END;
        WHILE (l90col <= (l90x + l90w)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90tiles.a[((l90row * this.f90width) + l90col)] # 0) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90col := l90col + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90free9049090pIIII90rZ;
PROCEDURE (VAR this: GDDungeonGeneratorDesc) m90rooms90999090pIIIIIIIZI90rV*(l90count: INTEGER; l90minW: INTEGER; l90maxW: INTEGER; l90minH: INTEGER; l90maxH: INTEGER; l90attempts: INTEGER; l90thickness: INTEGER; l90loop: BOOLEAN; l90extra: INTEGER);
  VAR
    l90w: INTEGER;
    l90h: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
    l90attempt: INTEGER;
    l90size: INTEGER;
    l90i: INTEGER;
    l90start: INTEGER;
BEGIN
        IF ((l90minW > (this.f90width - 2)) OR (l90minH > (this.f90height - 2))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90attempt := 0;
        LOOP
            IF ~(((l90attempt < l90attempts) & (jm90size9009090h9090cArrayList(this.f90rooms) < l90count))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90w := GDDungeonGenerator9090u90range9029090hII(this.jself, Math9090s90max9029090hII(1, l90minW), Math9090s90min9029090hII((this.f90width - 2), l90maxW));
            IF jr90exc # NIL THEN RETURN END;
            l90h := GDDungeonGenerator9090u90range9029090hII(this.jself, Math9090s90max9029090hII(1, l90minH), Math9090s90min9029090hII((this.f90height - 2), l90maxH));
            IF jr90exc # NIL THEN RETURN END;
            l90x := GDDungeonGenerator9090u90range9029090hII(this.jself, 1, ((this.f90width - l90w) - 1));
            IF jr90exc # NIL THEN RETURN END;
            l90y := GDDungeonGenerator9090u90range9029090hII(this.jself, 1, ((this.f90height - l90h) - 1));
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDDungeonGenerator9090u90free9049090hIIII(this.jself, l90x, l90y, l90w, l90h)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hAI9090cArrayList(this.f90rooms, jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(4), 0, l90x), 1, l90y), 2, l90w), 3, l90h));
            IF jr90exc # NIL THEN RETURN END;
            l90row := l90y;
        WHILE (l90row < (l90y + l90h)) DO
            IF jr90exc # NIL THEN RETURN END;
                l90col := l90x;
        WHILE (l90col < (l90x + l90w)) DO
            IF jr90exc # NIL THEN RETURN END;
                    this.f90tiles.a[((l90row * this.f90width) + l90col)] := jm90size9009090h9090cArrayList(this.f90rooms);
                    IF jr90exc # NIL THEN RETURN END;
            l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90attempt := l90attempt + 1;
        END;
        l90size := jm90size9009090h9090cArrayList(this.f90rooms);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90size < 2) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 1;
        WHILE (l90i < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            GDDungeonGenerator9090u90join9039090hIII(this.jself, (l90i - 1), l90i, l90thickness);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (l90loop & (l90size > 2)) THEN
            GDDungeonGenerator9090u90join9039090hIII(this.jself, (l90size - 1), 0, l90thickness);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90extra) DO
            IF jr90exc # NIL THEN RETURN END;
            l90start := jm90nextInt9019090hI9090cRandom(this.f90random, l90size);
            IF jr90exc # NIL THEN RETURN END;
            GDDungeonGenerator9090u90join9039090hIII(this.jself, l90start, jr90irem(((l90start + GDDungeonGenerator9090u90range9029090hII(this.jself, 1, (l90size - 1)))), l90size), l90thickness);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90rooms90999090pIIIIIIIZI90rV;
PROCEDURE (VAR this: GDDungeonGeneratorDesc) m90join9039090pIII90rV*(l90from: INTEGER; l90to: INTEGER; l90thickness: INTEGER);
  VAR
    l90a: JIntArray;
    l90b: JIntArray;
    l90x: INTEGER;
    l90y: INTEGER;
    l90targetX: INTEGER;
    l90targetY: INTEGER;
    l90horizontal: BOOLEAN;
    l90size: INTEGER;
    l90cell: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
  PROCEDURE ^ jif90N997318(): INTEGER;
  PROCEDURE ^ jif90N997380(): INTEGER;
  PROCEDURE jif90N997318(): INTEGER;
  BEGIN
    IF (l90y < l90targetY) THEN RETURN 1 ELSE RETURN (-1) END;
  END jif90N997318;
  PROCEDURE jif90N997380(): INTEGER;
  BEGIN
    IF (l90x < l90targetX) THEN RETURN 1 ELSE RETURN (-1) END;
  END jif90N997380;
BEGIN
        l90a := jr90toIntArray(jm90get9019090hI9090cArrayList(this.f90rooms, l90from));
        IF jr90exc # NIL THEN RETURN END;
        l90b := jr90toIntArray(jm90get9019090hI9090cArrayList(this.f90rooms, l90to));
        IF jr90exc # NIL THEN RETURN END;
        l90x := (l90a.a[0] + jr90idiv(l90a.a[2], 2));
        IF jr90exc # NIL THEN RETURN END;
        l90y := (l90a.a[1] + jr90idiv(l90a.a[3], 2));
        IF jr90exc # NIL THEN RETURN END;
        l90targetX := (l90b.a[0] + jr90idiv(l90b.a[2], 2));
        IF jr90exc # NIL THEN RETURN END;
        l90targetY := (l90b.a[1] + jr90idiv(l90b.a[3], 2));
        IF jr90exc # NIL THEN RETURN END;
        l90horizontal := jm90nextBoolean9009090h9090cRandom(this.f90random);
        IF jr90exc # NIL THEN RETURN END;
        l90size := Math9090s90max9029090hII(1, Math9090s90min9029090hII(l90thickness, Math9090s90min9029090hII(this.f90width, this.f90height)));
        IF jr90exc # NIL THEN RETURN END;
        WHILE ((l90x # l90targetX) OR (l90y # l90targetY)) DO
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90x # l90targetX) & ((l90horizontal OR (l90y = l90targetY)))) THEN
                l90x := (l90x + jif90N997380());
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90y := (l90y + jif90N997318());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := Math9090s90max9029090hII(1, (l90y - jr90idiv(l90size, 2)));
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90row < Math9090s90min9029090hII((this.f90height - 1), (l90y + jr90idiv(((l90size + 1)), 2)))) DO
                IF jr90exc # NIL THEN RETURN END;
                l90col := Math9090s90max9029090hII(1, (l90x - jr90idiv(l90size, 2)));
                IF jr90exc # NIL THEN RETURN END;
            WHILE (l90col < Math9090s90min9029090hII((this.f90width - 1), (l90x + jr90idiv(((l90size + 1)), 2)))) DO
                IF jr90exc # NIL THEN RETURN END;
                    l90cell := ((l90row * this.f90width) + l90col);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (this.f90tiles.a[l90cell] = 0) THEN
                        this.f90tiles.a[l90cell] := GDDungeonGenerator9090sget90CORRIDOR();
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90steps := this.f90steps + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90join9039090pIII90rV;
PROCEDURE (VAR this: GDDungeonGeneratorDesc) m90cave9039090pDII90rV*(l90fraction: LONGREAL; l90brush: INTEGER; l90border: INTEGER);
  VAR
    l90margin: INTEGER;
    l90target: INTEGER;
    l90frontier: JIntArray;
    l90queued: JBoolArray;
    l90center: INTEGER;
    l90head: INTEGER;
    l90active: INTEGER;
    l90carved: INTEGER;
    l90retraced: INTEGER;
    l90directions: JIntArray;
    l90size: INTEGER;
    l90index: INTEGER;
    l90previous: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90cell: INTEGER;
    l90next: INTEGER;
    l90nx: INTEGER;
    l90ny: INTEGER;
    l90delta: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
    jfi90N9999714: INTEGER;
    jfit90N9999714: JIntArray;
  PROCEDURE jif90N100631(): INTEGER;
  BEGIN
    IF (l90previous = l90carved) THEN RETURN (l90retraced + 1) ELSE RETURN 0 END;
  END jif90N100631;
BEGIN
        l90margin := Math9090s90max9029090hII(1, l90border);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90margin > jr90idiv(((Math9090s90min9029090hII(this.f90width, this.f90height) - 1)), 2)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90target := Math9090s90min9029090hII((((this.f90width - (2 * l90margin))) * ((this.f90height - (2 * l90margin)))), jr90l2i(Math9090s90round9019090hD((Math9090s90min9029090hID(1, l90fraction) * jr90d(jr90alen(this.f90tiles))))));
        IF jr90exc # NIL THEN RETURN END;
        l90frontier := jr90newIntArray(jr90alen(this.f90tiles));
        IF jr90exc # NIL THEN RETURN END;
        l90queued := jr90newBoolArray(jr90alen(this.f90tiles));
        IF jr90exc # NIL THEN RETURN END;
        l90center := ((jr90idiv(this.f90height, 2) * this.f90width) + jr90idiv(this.f90width, 2));
        IF jr90exc # NIL THEN RETURN END;
        l90head := l90center;
        l90frontier.a[0] := l90head;
        l90queued.a[l90head] := TRUE;
        l90active := 1;
        l90carved := 0;
        l90retraced := 0;
        l90directions := jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(4), 0, 1), 1, (-1)), 2, this.f90width), 3, (-this.f90width));
        IF jr90exc # NIL THEN RETURN END;
        l90size := Math9090s90max9029090hII(1, Math9090s90min9029090hII(l90brush, Math9090s90min9029090hII(this.f90width, this.f90height)));
        IF jr90exc # NIL THEN RETURN END;
        LOOP
            IF ~(((l90carved < l90target) & (l90active > 0))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            IF (l90retraced >= (l90size * 4)) THEN
                l90index := jm90nextInt9019090hI9090cRandom(this.f90random, l90active);
                IF jr90exc # NIL THEN RETURN END;
                l90head := l90frontier.a[l90index];
                l90frontier.a[l90index] := l90frontier.a[jr90predecI(l90active)];
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90tiles.a[l90head] # 0) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                this.f90restarts := this.f90restarts + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90previous := l90carved;
            l90x := jr90irem(l90head, this.f90width);
            IF jr90exc # NIL THEN RETURN END;
            l90y := jr90idiv(l90head, this.f90width);
            IF jr90exc # NIL THEN RETURN END;
            l90row := Math9090s90max9029090hII(l90margin, (l90y - jr90idiv(l90size, 2)));
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90row < Math9090s90min9029090hII((this.f90height - l90margin), (l90y + jr90idiv(((l90size + 1)), 2)))) DO
                IF jr90exc # NIL THEN RETURN END;
                l90col := Math9090s90max9029090hII(l90margin, (l90x - jr90idiv(l90size, 2)));
                IF jr90exc # NIL THEN RETURN END;
            LOOP
                    IF ~((l90col < Math9090s90min9029090hII((this.f90width - l90margin), (l90x + jr90idiv(((l90size + 1)), 2))))) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                    l90cell := ((l90row * this.f90width) + l90col);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (this.f90tiles.a[l90cell] # 0) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90tiles.a[l90cell] := GDDungeonGenerator9090sget90FLOOR();
                    IF jr90exc # NIL THEN RETURN END;
                    l90carved := l90carved + 1;
                    jfit90N9999714 := l90directions;
                    jfi90N9999714 := 0;
                    LOOP
                        IF jfi90N9999714 >= jfit90N9999714.jlen THEN EXIT END;
                        l90delta := jfit90N9999714.a[jfi90N9999714]; jfi90N9999714 := jfi90N9999714 + 1;
                        l90next := (l90cell + l90delta);
                        IF jr90exc # NIL THEN RETURN END;
                        l90nx := jr90irem(l90next, this.f90width);
                        IF jr90exc # NIL THEN RETURN END;
                        l90ny := jr90idiv(l90next, this.f90width);
                        IF jr90exc # NIL THEN RETURN END;
                        IF ((((((~l90queued.a[l90next]) & (this.f90tiles.a[l90next] = 0)) & (l90nx >= l90margin)) & (l90nx < (this.f90width - l90margin))) & (l90ny >= l90margin)) & (l90ny < (this.f90height - l90margin))) THEN
                            l90frontier.a[jr90postincI(l90active)] := l90next;
                            IF jr90exc # NIL THEN RETURN END;
                            l90queued.a[l90next] := TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                        EXIT;
                    END;
                l90col := l90col + 1;
                END;
                l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90steps := this.f90steps + 1;
            l90retraced := jif90N100631();
            IF jr90exc # NIL THEN RETURN END;
            l90next := (l90head + l90directions.a[jm90nextInt9019090hI9090cRandom(this.f90random, 4)]);
            IF jr90exc # NIL THEN RETURN END;
            IF ((((jr90irem(l90next, this.f90width) < l90margin) OR (jr90irem(l90next, this.f90width) >= (this.f90width - l90margin))) OR (jr90idiv(l90next, this.f90width) < l90margin)) OR (jr90idiv(l90next, this.f90width) >= (this.f90height - l90margin))) THEN
                l90head := l90center;
                this.f90restarts := this.f90restarts + 1;
            ELSE
                l90head := l90next;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
END m90cave9039090pDII90rV;
PROCEDURE (VAR this: GDDungeonGeneratorDesc) m90neighbors9019090pI90rI*(l90cell: INTEGER): INTEGER;
  VAR
    l90count: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90adjacent: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
BEGIN
        l90count := 0;
        l90dy := (-1);
        IF jr90exc # NIL THEN RETURN 0 END;
        WHILE (l90dy <= 1) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90dx := (-1);
            IF jr90exc # NIL THEN RETURN 0 END;
        LOOP
                IF ~((l90dx <= 1)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN 0 END;
                LOOP
                l90x := (jr90irem(l90cell, this.f90width) + l90dx);
                IF jr90exc # NIL THEN RETURN 0 END;
                l90y := (jr90idiv(l90cell, this.f90width) + l90dy);
                IF jr90exc # NIL THEN RETURN 0 END;
                IF (((((((l90dx = 0) & (l90dy = 0))) OR (l90x < 0)) OR (l90y < 0)) OR (l90x >= this.f90width)) OR (l90y >= this.f90height)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
                l90adjacent := this.f90tiles.a[((l90y * this.f90width) + l90x)];
                IF jr90exc # NIL THEN RETURN 0 END;
                IF (l90adjacent # 0) THEN
                    l90count := l90count + 1;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
                    EXIT;
                END;
            l90dx := l90dx + 1;
            END;
            l90dy := l90dy + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90count;
    RETURN 0;
END m90neighbors9019090pI90rI;
PROCEDURE (VAR this: GDDungeonGeneratorDesc) m90entrance9019090pI90rZ*(l90cell: INTEGER): BOOLEAN;
BEGIN
        RETURN ((this.f90tiles.a[l90cell] = GDDungeonGenerator9090sget90CORRIDOR()) & (((((this.f90tiles.a[(l90cell - 1)] > 0) OR (this.f90tiles.a[(l90cell + 1)] > 0)) OR (this.f90tiles.a[(l90cell - this.f90width)] > 0)) OR (this.f90tiles.a[(l90cell + this.f90width)] > 0))));
    RETURN FALSE;
END m90entrance9019090pI90rZ;
(*jparams GDDungeonGenerator__s_enabled_1__pT String*)
PROCEDURE GDDungeonGenerator9090s90enabled9019090pT*(l90value: Object): BOOLEAN;
BEGIN
    GDDungeonGenerator9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), l90value) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("true"), l90value)) OR jm90equals9019090hT9090cString(jr90str("1"), l90value));
    RETURN FALSE;
END GDDungeonGenerator9090s90enabled9019090pT;
(*jparams GDDungeonGenerator__s_generate_4__pOZOO GDInstruction,_,HashMap,HashMap*)
PROCEDURE GDDungeonGenerator9090s90generate9049090pOZOO*(l90call: Object; l90cave: BOOLEAN; l90objects: Object; l90images: Object): BOOLEAN;
  VAR
    l90tile: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90map: Object;
    l90layer: Object;
    l90clear: BOOLEAN;
    l90floor: Object;
    l90wall: Object;
    l90state: Object;
    l90preview: LONGREAL;
    l90bounds: JIntArray;
    l90room: Object;
    l90i: INTEGER;
    l90kind: INTEGER;
    l90name: Object;
    l90item: Object;
    l90cell: INTEGER;
  PROCEDURE ^ jif90N102782(): INTEGER;
  PROCEDURE ^ jif90N102874(): INTEGER;
  PROCEDURE ^ jif90N103002(): INTEGER;
  PROCEDURE ^ jif90N105757(): INTEGER;
  PROCEDURE jif90N102782(): INTEGER;
  BEGIN
    IF l90cave THEN RETURN 6 ELSE RETURN 8 END;
  END jif90N102782;
  PROCEDURE jif90N102874(): INTEGER;
  BEGIN
    IF l90cave THEN RETURN 11 ELSE RETURN 19 END;
  END jif90N102874;
  PROCEDURE jif90N103002(): INTEGER;
  BEGIN
    IF l90cave THEN RETURN 12 ELSE RETURN 20 END;
  END jif90N103002;
  PROCEDURE jif90N105757(): INTEGER;
  BEGIN
    IF jm90entrance9019090hI9090cGDDungeonGenerator(l90map, l90cell) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N105757;
BEGIN
    GDDungeonGenerator9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90tile := jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90width := jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90height := jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 3));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((((l90tile <= 0) OR (l90width < 3)) OR (l90height < 3)) OR (l90width > jr90idiv(GDDungeonGenerator9090sget90MAX90CELLS(), l90height))) OR (l90tile > jr90idiv(Integer9090sget90MAX90VALUE(), Math9090s90max9029090hII(l90width, l90height)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90map := GDDungeonGenerator9090new9039090hIIO(l90width, l90height, jgetf90instanceRandom9090cGDInstructionState(jgetf90state9090cGDInstruction(l90call)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90layer := GDInstructionOperands9090s90unquote9019090hT(jm90p9019090hI9090cGDInstruction(l90call, jif90N102782()));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90clear := GDDungeonGenerator9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90call, jif90N102874()));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90floor := jm90p9019090hI9090cGDInstruction(l90call, 5);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90wall := jm90p9019090hI9090cGDInstruction(l90call, jif90N103002());
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((~jm90containsKey9019090hT9090cHashMap(l90objects, l90floor)) OR (((~l90cave) & (~jm90containsKey9019090hT9090cHashMap(l90objects, jm90p9019090hI9090cGDInstruction(l90call, 6)))))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF l90cave THEN
            jm90cave9039090hDII9090cGDDungeonGenerator(l90map, jm90n9019090hI9090cGDInstruction(l90call, 8), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 9)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 10)));
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
            jm90rooms90999090hIIIIIIIZI9090cGDDungeonGenerator(l90map, jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 7)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 9)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 10)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 11)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 12)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 15)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 17)), GDDungeonGenerator9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90call, 16)), jr90d2i(jm90n9019090hI9090cGDInstruction(l90call, 18)));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90call), jgetf90scene9090cGDInstruction(l90call), jr90str("__DungeonGenerator.StepsTaken"), jgetf90steps9090cGDDungeonGenerator(l90map));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90call), jgetf90scene9090cGDInstruction(l90call), jr90str("__DungeonGenerator.WalkerRestarts"), jgetf90restarts9090cGDDungeonGenerator(l90map));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90state := jgetf90state9090cGDInstruction(l90call);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90add9019090hT9090cHashSet(jgetf90dungeonLayers9090cGDInstructionState(l90state), l90layer) THEN
            jm90centerWorldView9039090hTII9090cGDInstructionState(l90state, l90layer, jr90idiv((((l90width * l90tile) - jm90SceneWindowWidth9009090h9090cGDUtil(jgetf90util9090cGDInstruction(l90call)))), 2), jr90idiv((((l90height * l90tile) - jm90SceneWindowHeight9009090h9090cGDUtil(jgetf90util9090cGDInstruction(l90call)))), 2));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90preview := jm90numericVariable9029090hOT9090cGDInstruction(l90call, jgetf90scene9090cGDInstruction(l90call), jr90str("ZoomTarget"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90preview > jr90d(0.0D0)) THEN
                jm90setCameraZoom9029090hTD9090cGDInstructionState(l90state, l90layer, l90preview);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(jgetf90rooms9090cGDDungeonGenerator(l90map))) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90bounds := jr90toIntArray(jm90get9019090hI9090cArrayList(jgetf90rooms9090cGDDungeonGenerator(l90map), l90i));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90room := GDDungeonGenerator9090s90place9089090hOOOTIIII(l90state, jm90get9019090hT9090cHashMap(l90objects, l90floor), jm90get9019090hT9090cHashMap(l90images, l90floor), l90layer, (l90tile * l90bounds.a[0]), (l90tile * l90bounds.a[1]), (l90tile * l90bounds.a[2]), (l90tile * l90bounds.a[3]));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90room), jr90str("__DungeonGenerator.RoomID"), (l90i + 1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90room), jr90str("__DungeonGenerator.RoomWidth"), l90bounds.a[2]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90room), jr90str("__DungeonGenerator.RoomHeight"), l90bounds.a[3]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTZ9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90room), jr90str("__DungeonGenerator.Visited"), TRUE);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cell := 0;
        LOOP
            IF ~((l90cell < jr90alen(jgetf90tiles9090cGDDungeonGenerator(l90map)))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90kind := jr90elemIntArray(jgetf90tiles9090cGDDungeonGenerator(l90map), l90cell);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90kind > 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            
            IF (l90kind = GDDungeonGenerator9090sget90FLOOR()) THEN
                l90name := l90floor;
            ELSIF (l90kind = GDDungeonGenerator9090sget90CORRIDOR()) THEN
                l90name := jm90p9019090hI9090cGDInstruction(l90call, 6);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF (jm90containsKey9019090hT9090cHashMap(l90objects, l90wall) & (jm90neighbors9019090hI9090cGDDungeonGenerator(l90map, l90cell) # 0)) THEN
                l90name := l90wall;
            ELSIF ((~l90clear) & jm90containsKey9019090hT9090cHashMap(l90objects, jm90p9019090hI9090cGDInstruction(l90call, 4))) THEN
                l90name := jm90p9019090hI9090cGDInstruction(l90call, 4);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90item := GDDungeonGenerator9090s90place9089090hOOOTIIII(l90state, jm90get9019090hT9090cHashMap(l90objects, l90name), jm90get9019090hT9090cHashMap(l90images, l90name), l90layer, (l90tile * (jr90irem(l90cell, l90width))), (l90tile * (jr90idiv(l90cell, l90width))), l90tile, l90tile);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90kind = GDDungeonGenerator9090sget90CORRIDOR()) THEN
                jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90item), jr90str("__DungeonGenerator.IsRoomEntrance"), jif90N105757());
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF ((l90kind = GDDungeonGenerator9090sget90FLOOR()) & GDDungeonGenerator9090s90enabled9019090hT(jm90p9019090hI9090cGDInstruction(l90call, 13))) THEN
                jm90set9039090hOTI9090cGDInstructionVariables(jgetf90variables9090cGDInstructionState(l90state), jgetf90gdObject9090cGDGameLayer(l90item), jr90str("__DungeonGenerator.Neighbors"), jm90neighbors9019090hI9090cGDDungeonGenerator(l90map, l90cell));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90cell := l90cell + 1;
        END;
        RETURN TRUE;
    RETURN FALSE;
END GDDungeonGenerator9090s90generate9049090pOZOO;
(*jparams GDDungeonGenerator__s_place_8__pOOTTIIII GDInstructionState,GDExtensionObjectList,String,String,_,_,_,_*)
PROCEDURE GDDungeonGenerator9090s90place9089090pOOTTIIII*(l90state: Object; l90factory: Object; l90image: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER): Object;
  VAR
    l90item: Object;
  PROCEDURE jif90N106145(): JObjArray;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90image) THEN RETURN GDObject9090sget90NO90SHARED90FRAME() ELSE RETURN jm90worldImage9019090hT9090cGDInstructionState(l90state, l90image) END;
  END jif90N106145;
BEGIN
    GDDungeonGenerator9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90item := jm90createSized9079090hOIITIIAO9090cGDExtensionObjectList(l90factory, l90state, l90x, l90y, l90layer, l90width, l90height, jif90N106145());
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90setTextGeometry9029090hII9090cGDGameLayer(l90item, l90width, l90height);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90viewZoom9090cGDGameLayer(l90item), jm90cameraZoom9019090hT9090cGDInstructionState(l90state, l90layer));
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90viewOriginX9090cGDGameLayer(l90item), jm90cameraLeft9019090hT9090cGDInstructionState(l90state, l90layer));
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90viewOriginY9090cGDGameLayer(l90item), jm90cameraTop9019090hT9090cGDInstructionState(l90state, l90layer));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90item;
    RETURN NIL;
END GDDungeonGenerator9090s90place9089090pOOTTIIII;


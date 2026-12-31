(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDNoise2D extends Object*)
TYPE
  GDNoise2D* = POINTER TO GDNoise2DDesc;
  GDNoise2DDesc* = RECORD (ObjectDesc)
    f90permutation*: JIntArray;
    f90seed*: INTEGER;
  END;
VAR
  GDNoise2D9090sinit: BOOLEAN;
  GDNoise2D9090sv90SKEW*: LONGREAL;
  GDNoise2D9090sv90UNSKEW*: LONGREAL;
  GDNoise2D9090sv90X*: JIntArray;
  GDNoise2D9090sv90Y*: JIntArray;
PROCEDURE GDNoise2D9090sget90SKEW*(): LONGREAL; BEGIN GDNoise2D9090clinit(); RETURN GDNoise2D9090sv90SKEW END GDNoise2D9090sget90SKEW;
PROCEDURE GDNoise2D9090sset90SKEW*(v: LONGREAL): LONGREAL; BEGIN GDNoise2D9090clinit(); GDNoise2D9090sv90SKEW := v; RETURN v END GDNoise2D9090sset90SKEW;
PROCEDURE GDNoise2D9090sget90UNSKEW*(): LONGREAL; BEGIN GDNoise2D9090clinit(); RETURN GDNoise2D9090sv90UNSKEW END GDNoise2D9090sget90UNSKEW;
PROCEDURE GDNoise2D9090sset90UNSKEW*(v: LONGREAL): LONGREAL; BEGIN GDNoise2D9090clinit(); GDNoise2D9090sv90UNSKEW := v; RETURN v END GDNoise2D9090sset90UNSKEW;
PROCEDURE GDNoise2D9090sget90X*(): JIntArray; BEGIN GDNoise2D9090clinit(); RETURN GDNoise2D9090sv90X END GDNoise2D9090sget90X;
PROCEDURE GDNoise2D9090sset90X*(v: JIntArray): JIntArray; BEGIN GDNoise2D9090clinit(); GDNoise2D9090sv90X := v; RETURN v END GDNoise2D9090sset90X;
PROCEDURE GDNoise2D9090sget90Y*(): JIntArray; BEGIN GDNoise2D9090clinit(); RETURN GDNoise2D9090sv90Y END GDNoise2D9090sget90Y;
PROCEDURE GDNoise2D9090sset90Y*(v: JIntArray): JIntArray; BEGIN GDNoise2D9090clinit(); GDNoise2D9090sv90Y := v; RETURN v END GDNoise2D9090sset90Y;
PROCEDURE GDNoise2D9090clinit*();
BEGIN
    IF GDNoise2D9090sinit THEN RETURN END;
    GDNoise2D9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDNoise2D9090sv90SKEW := (((Math9090s90sqrt9019090hI(3) - jr90d(1.0D0))) / jr90d(2.0D0));
    IF jr90exc # NIL THEN RETURN END;
    GDNoise2D9090sv90UNSKEW := (((jr90d(3.0D0) - Math9090s90sqrt9019090hI(3))) / jr90d(6.0D0));
    IF jr90exc # NIL THEN RETURN END;
    GDNoise2D9090sv90X := jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(12), 0, 1), 1, (-1)), 2, 1), 3, (-1)), 4, 1), 5, (-1)), 6, 1), 7, (-1)), 8, 0), 9, 0), 10, 0), 11, 0);
    IF jr90exc # NIL THEN RETURN END;
    GDNoise2D9090sv90Y := jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(12), 0, 1), 1, 1), 2, (-1)), 3, (-1)), 4, 0), 5, 0), 6, 0), 7, 0), 8, 1), 9, (-1)), 10, 1), 11, (-1));
    IF jr90exc # NIL THEN RETURN END;
END GDNoise2D9090clinit;
PROCEDURE GDNoise2D9090initFields*(this: GDNoise2D);
BEGIN
    this.f90permutation := jr90newIntArray(256);
    IF jr90exc # NIL THEN RETURN END;
END GDNoise2D9090initFields;
PROCEDURE GDNoise2D9090init9009090p*(this: GDNoise2D);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDNoise2D9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        GDNoise2D9090u90setSeed9019090hI(this, 0);
        IF jr90exc # NIL THEN RETURN END;
END GDNoise2D9090init9009090p;
PROCEDURE GDNoise2D9090new9009090p*(): Object;
  VAR this: GDNoise2D;
BEGIN
    GDNoise2D9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDNoise2D9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDNoise2D9090new9009090p;
PROCEDURE (VAR this: GDNoise2DDesc) m90seed9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90seed;
    RETURN 0;
END m90seed9009090p90rI;
PROCEDURE (VAR this: GDNoise2DDesc) m90setSeed9019090pI90rV*(l90seed: INTEGER);
  VAR
    l90random: Object;
    l90j: INTEGER;
    l90i: INTEGER;
BEGIN
        this.f90seed := l90seed;
        l90random := Random9090new9019090hI(l90seed);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jr90alen(this.f90permutation)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90j := jm90nextInt9019090hI9090cRandom(l90random, (l90i + 1));
            IF jr90exc # NIL THEN RETURN END;
            this.f90permutation.a[l90i] := this.f90permutation.a[l90j];
            this.f90permutation.a[l90j] := l90i;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setSeed9019090pI90rV;
PROCEDURE (VAR this: GDNoise2DDesc) m90contribution9049090pIIDD90rD*(l90i: INTEGER; l90j: INTEGER; l90x: LONGREAL; l90y: LONGREAL): LONGREAL;
  VAR
    l90weight: LONGREAL;
    l90gradient: INTEGER;
    l90square: LONGREAL;
BEGIN
        l90weight := ((0.5D0 - (l90x * l90x)) - (l90y * l90y));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90weight <= jr90d(0.0D0)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90gradient := jr90irem(this.f90permutation.a[jr90bandI(((l90i + this.f90permutation.a[jr90bandI(l90j, 255)])), 255)], jr90alen(GDNoise2D9090sget90X()));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90square := (l90weight * l90weight);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN ((l90square * l90square) * (((l90x * jr90d(jr90elemIntArray(GDNoise2D9090sget90X(), l90gradient))) + (l90y * jr90d(jr90elemIntArray(GDNoise2D9090sget90Y(), l90gradient))))));
    RETURN 0.0D0;
END m90contribution9049090pIIDD90rD;
PROCEDURE (VAR this: GDNoise2DDesc) m90value9029090pDD90rD*(l90x: LONGREAL; l90y: LONGREAL): LONGREAL;
  VAR
    l90skew: LONGREAL;
    l90i: INTEGER;
    l90j: INTEGER;
    l90unskew: LONGREAL;
    l90a: LONGREAL;
    l90b: LONGREAL;
    l90stepX: INTEGER;
    l90stepY: INTEGER;
    l90far: LONGREAL;
    l90total: LONGREAL;
  PROCEDURE jif90N679913(): INTEGER;
  BEGIN
    IF (l90a > l90b) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N679913;
BEGIN
        l90skew := (((l90x + l90y)) * GDNoise2D9090sget90SKEW());
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90i := jr90d2i(Math9090s90floor9019090hD((l90x + l90skew)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90j := jr90d2i(Math9090s90floor9019090hD((l90y + l90skew)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90unskew := (jr90d(jr90d(((l90i + l90j)))) * GDNoise2D9090sget90UNSKEW());
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90a := ((l90x - jr90d(jr90d(l90i))) + l90unskew);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90b := ((l90y - jr90d(jr90d(l90j))) + l90unskew);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90stepX := jif90N679913();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90stepY := (1 - l90stepX);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90far := ((jr90d(2.0D0) * GDNoise2D9090sget90UNSKEW()) - jr90d(1.0D0));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90total := ((GDNoise2D9090u90contribution9049090hIIDD(this.jself, l90i, l90j, l90a, l90b) + GDNoise2D9090u90contribution9049090hIIDD(this.jself, (l90i + l90stepX), (l90j + l90stepY), ((l90a - jr90d(jr90d(l90stepX))) + GDNoise2D9090sget90UNSKEW()), ((l90b - jr90d(jr90d(l90stepY))) + GDNoise2D9090sget90UNSKEW()))) + GDNoise2D9090u90contribution9049090hIIDD(this.jself, (l90i + 1), (l90j + 1), (l90a + l90far), (l90b + l90far)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90max9029090hDD((-1.0D0), Math9090s90min9029090hDD(1.0D0, (jr90d(70.0D0) * l90total)));
    RETURN 0.0D0;
END m90value9029090pDD90rD;


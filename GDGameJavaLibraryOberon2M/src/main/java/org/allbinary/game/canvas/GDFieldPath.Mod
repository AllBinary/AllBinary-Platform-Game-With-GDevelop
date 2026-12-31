(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDFieldPath extends Object*)
TYPE
  GDFieldPath* = POINTER TO GDFieldPathDesc;
  GDFieldPathDesc* = RECORD (ObjectDesc)
    f90width*: LONGREAL;
    f90height*: LONGREAL;
    f90minimumLength*: LONGREAL;
    f90x*: JDoubleArray;
    f90y*: JDoubleArray;
    f90count*: INTEGER;
    f90frame*: LONGINT;
    f90length*: LONGREAL;
    f90start*: BOOLEAN;
    f90vertex*: BOOLEAN;
    f90done*: BOOLEAN;
    f90drawing*: BOOLEAN;
    f90hitX*: LONGREAL;
    f90hitY*: LONGREAL;
  END;
VAR
  GDFieldPath9090sinit: BOOLEAN;
PROCEDURE GDFieldPath9090clinit*();
BEGIN
    IF GDFieldPath9090sinit THEN RETURN END;
    GDFieldPath9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDFieldPath9090clinit;
PROCEDURE GDFieldPath9090initFields*(this: GDFieldPath);
BEGIN
    this.f90x := jr90newDoubleArray(32);
    IF jr90exc # NIL THEN RETURN END;
    this.f90y := jr90newDoubleArray(32);
    IF jr90exc # NIL THEN RETURN END;
    this.f90frame := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDFieldPath9090initFields;
PROCEDURE GDFieldPath9090init9039090pDDD*(this: GDFieldPath; l90width: LONGREAL; l90height: LONGREAL; l90minimumLength: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFieldPath9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90width := Math9090s90max9029090hID(1, l90width);
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := Math9090s90max9029090hID(1, l90height);
        IF jr90exc # NIL THEN RETURN END;
        this.f90minimumLength := l90minimumLength;
END GDFieldPath9090init9039090pDDD;
PROCEDURE GDFieldPath9090new9039090pDDD*(l90width: LONGREAL; l90height: LONGREAL; l90minimumLength: LONGREAL): Object;
  VAR this: GDFieldPath;
BEGIN
    GDFieldPath9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFieldPath9090init9039090pDDD(this, l90width, l90height, l90minimumLength);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFieldPath9090new9039090pDDD;
PROCEDURE (VAR this: GDFieldPathDesc) m90append9029090pDD90rV*(l90x90j1: LONGREAL; l90y90j1: LONGREAL);
BEGIN
        IF (this.f90count = jr90alen(this.f90x)) THEN
            this.f90x := jr90toDoubleArray(Arrays9090s90copyOf9029090hADI(this.f90x, (this.f90count * 2)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jr90toDoubleArray(Arrays9090s90copyOf9029090hADI(this.f90y, (this.f90count * 2)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90count > 0) THEN
            this.f90length := jr90d2i((jr90d(this.f90length) + Math9090s90hypot9029090hDD((this.f90x.a[(this.f90count - 1)] - l90x90j1), (this.f90y.a[(this.f90count - 1)] - l90y90j1))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90x.a[this.f90count] := l90x90j1;
        this.f90y.a[this.f90count] := l90y90j1;
        this.f90count := this.f90count + 1;
END m90append9029090pDD90rV;
PROCEDURE (VAR this: GDFieldPathDesc) m90reset9039090pZDD90rV*(l90down: BOOLEAN; l90x90j1: LONGREAL; l90y90j1: LONGREAL);
BEGIN
        this.f90start := FALSE;
        this.f90vertex := FALSE;
        this.f90done := FALSE;
        this.f90drawing := l90down;
        this.f90count := 0;
        this.f90length := 0;
        IF l90down THEN
            GDFieldPath9090u90append9029090hDD(this.jself, l90x90j1, l90y90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90reset9039090pZDD90rV;
PROCEDURE (VAR this: GDFieldPathDesc) m90step9049090pJZDD90rZ*(l90frame: LONGINT; l90down: BOOLEAN; l90x90j1: LONGREAL; l90y90j1: LONGREAL): BOOLEAN;
  VAR
    l90last: INTEGER;
BEGIN
        IF (this.f90frame = l90frame) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90frame := l90frame;
        this.f90start := FALSE;
        this.f90vertex := FALSE;
        this.f90done := FALSE;
        IF ((~this.f90drawing) & l90down) THEN
            GDFieldPath9090u90reset9039090hZDD(this.jself, TRUE, l90x90j1, l90y90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90start := TRUE;
        ELSIF this.f90drawing THEN
            l90last := (this.f90count - 1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((Math9090s90floor9019090hD((l90x90j1 / this.f90width)) # Math9090s90floor9019090hD((this.f90x.a[l90last] / this.f90width))) OR (Math9090s90floor9019090hD((l90y90j1 / this.f90height)) # Math9090s90floor9019090hD((this.f90y.a[l90last] / this.f90height)))) THEN
                GDFieldPath9090u90append9029090hDD(this.jself, l90x90j1, l90y90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90vertex := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~l90down) THEN
                this.f90drawing := FALSE;
                this.f90done := (jr90d(jr90d(this.f90length)) >= this.f90minimumLength);
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90vertex := FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90step9049090pJZDD90rZ;
(*jparams GDFieldPath__m_condition_1__pT_rZ String*)
PROCEDURE (VAR this: GDFieldPathDesc) m90condition9019090pT90rZ*(l90type: Object): BOOLEAN;
BEGIN
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::PathIsStarted")) THEN
            RETURN this.f90start;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::VertexIsAdded")) THEN
            RETURN this.f90vertex;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::PathIsDone")) THEN
            RETURN this.f90done;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::IsDrawingPath")) THEN
            RETURN this.f90drawing;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::PathIsLongEnough")) THEN
            RETURN (jr90d(jr90d(this.f90length)) >= this.f90minimumLength);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::HasIntersection")) THEN
            RETURN GDFieldPath9090u90crossed9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90condition9019090pT90rZ;
PROCEDURE (VAR this: GDFieldPathDesc) m90crossed9009090p90rZ*(): BOOLEAN;
  VAR
    l90last: INTEGER;
    l90ax: LONGREAL;
    l90ay: LONGREAL;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90ex: LONGREAL;
    l90ey: LONGREAL;
    l90divisor: LONGREAL;
    l90ux: LONGREAL;
    l90uy: LONGREAL;
    l90t: LONGREAL;
    l90u: LONGREAL;
    l90i: INTEGER;
BEGIN
        l90last := (this.f90count - 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90last < 3) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ax := this.f90x.a[(l90last - 1)];
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ay := this.f90y.a[(l90last - 1)];
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx := (this.f90x.a[l90last] - l90ax);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy := (this.f90y.a[l90last] - l90ay);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 1;
        LOOP
            IF ~((l90i < (l90last - 1))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90ex := (this.f90x.a[l90i] - this.f90x.a[(l90i - 1)]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90ey := (this.f90y.a[l90i] - this.f90y.a[(l90i - 1)]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90divisor := ((l90dx * l90ey) - (l90dy * l90ex));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90divisor = jr90d(0.0D0)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90ux := (this.f90x.a[(l90i - 1)] - l90ax);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90uy := (this.f90y.a[(l90i - 1)] - l90ay);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90t := ((((l90ux * l90ey) - (l90uy * l90ex))) / l90divisor);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90u := ((((l90ux * l90dy) - (l90uy * l90dx))) / l90divisor);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((((l90t >= jr90d(0.0D0)) & (l90t <= jr90d(1.0D0))) & (l90u >= jr90d(0.0D0))) & (l90u <= jr90d(1.0D0))) THEN
                this.f90hitX := (l90ax + (l90t * l90dx));
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90hitY := (l90ay + (l90t * l90dy));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90crossed9009090p90rZ;
(*jparams GDFieldPath__m_intersects_3__pODD_rZ GDMarchingField,_,_*)
PROCEDURE (VAR this: GDFieldPathDesc) m90intersects9039090pODD90rZ*(l90field: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL): BOOLEAN;
  VAR
    l90px: LONGREAL;
    l90py: LONGREAL;
    l90i: INTEGER;
  PROCEDURE ^ jif90N84233(): LONGREAL;
  PROCEDURE ^ jif90N84322(): LONGREAL;
  PROCEDURE jif90N84233(): LONGREAL;
  BEGIN
    IF (l90i = this.f90count) THEN RETURN l90x90j1 ELSE RETURN this.f90x.a[l90i] END;
  END jif90N84233;
  PROCEDURE jif90N84322(): LONGREAL;
  BEGIN
    IF (l90i = this.f90count) THEN RETURN l90y90j1 ELSE RETURN this.f90y.a[l90i] END;
  END jif90N84322;
BEGIN
        l90i := 0;
        WHILE (l90i <= this.f90count) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90px := jif90N84233();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90py := jif90N84322();
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90contains9029090hDD9090cGDMarchingField(l90field, l90px, l90py) THEN
                this.f90hitX := l90px;
                this.f90hitY := l90py;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90intersects9039090pODD90rZ;
(*jparams GDFieldPath__m_deposit_1__pO_rV GDMarchingField*)
PROCEDURE (VAR this: GDFieldPathDesc) m90deposit9019090pO90rV*(l90field: Object);
  VAR
    l90i: INTEGER;
BEGIN
        l90i := 1;
        WHILE (l90i < this.f90count) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90stroke9079090hDDDDIDZ9090cGDMarchingField(l90field, this.f90x.a[(l90i - 1)], this.f90y.a[(l90i - 1)], this.f90x.a[l90i], this.f90y.a[l90i], 10, 1.5D0, FALSE);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90deposit9019090pO90rV;
(*jparams GDFieldPath__m_display_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDFieldPathDesc) m90display9039090pODD90rV*(l90layer: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL);
  VAR
    l90painter: Object;
    l90px: LONGREAL;
    l90py: LONGREAL;
    l90i: INTEGER;
  PROCEDURE ^ jif90N85122(): LONGREAL;
  PROCEDURE ^ jif90N85211(): LONGREAL;
  PROCEDURE jif90N85122(): LONGREAL;
  BEGIN
    IF (l90i = this.f90count) THEN RETURN l90x90j1 ELSE RETURN this.f90x.a[l90i] END;
  END jif90N85122;
  PROCEDURE jif90N85211(): LONGREAL;
  BEGIN
    IF (l90i = this.f90count) THEN RETURN l90y90j1 ELSE RETURN this.f90y.a[l90i] END;
  END jif90N85211;
BEGIN
        IF (~(jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer)))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90painter := jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jm90clearShapes9009090h9090cGDPrimitiveDrawing(l90painter);
        IF jr90exc # NIL THEN RETURN END;
        IF (~this.f90drawing) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 1;
        WHILE (l90i <= this.f90count) DO
            IF jr90exc # NIL THEN RETURN END;
            l90px := jif90N85122();
            IF jr90exc # NIL THEN RETURN END;
            l90py := jif90N85211();
            IF jr90exc # NIL THEN RETURN END;
            jm90draw9069090hZIIIII9090cGDPrimitiveDrawing(l90painter, FALSE, (jr90d2i(this.f90x.a[(l90i - 1)]) - jm90getXP9009090h9090cGDGameLayer(l90layer)), (jr90d2i(this.f90y.a[(l90i - 1)]) - jm90getYP9009090h9090cGDGameLayer(l90layer)), (jr90d2i(l90px) - jm90getXP9009090h9090cGDGameLayer(l90layer)), (jr90d2i(l90py) - jm90getYP9009090h9090cGDGameLayer(l90layer)), 4);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90display9039090pODD90rV;


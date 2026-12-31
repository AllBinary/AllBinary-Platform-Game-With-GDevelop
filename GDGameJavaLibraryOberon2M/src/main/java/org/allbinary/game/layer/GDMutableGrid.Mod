(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDMutableGrid extends Object*)
TYPE
  GDMutableGrid* = POINTER TO GDMutableGridDesc;
  GDMutableGridDesc* = RECORD (ObjectDesc)
    f90columns*: INTEGER;
    f90rows*: INTEGER;
    f90size*: INTEGER;
    f90stride*: INTEGER;
    f90ids*: JIntArray;
    f90source*: JIntArray;
    f90picture*: JIntArray;
    f90solid*: JBoolArray;
    f90bounds*: JIntArray;
  END;
VAR
  GDMutableGrid9090sinit: BOOLEAN;
  GDMutableGrid9090sv90EMPTY*: Object;
PROCEDURE GDMutableGrid9090sget90EMPTY*(): Object; BEGIN GDMutableGrid9090clinit(); RETURN GDMutableGrid9090sv90EMPTY END GDMutableGrid9090sget90EMPTY;
PROCEDURE GDMutableGrid9090sset90EMPTY*(v: Object): Object; BEGIN GDMutableGrid9090clinit(); GDMutableGrid9090sv90EMPTY := v; RETURN v END GDMutableGrid9090sset90EMPTY;
PROCEDURE GDMutableGrid9090clinit*();
BEGIN
    IF GDMutableGrid9090sinit THEN RETURN END;
    GDMutableGrid9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDMutableGrid9090sv90EMPTY := GDMutableGrid9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDMutableGrid9090clinit;
PROCEDURE GDMutableGrid9090initFields*(this: GDMutableGrid);
BEGIN
    this.f90ids := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90source := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90picture := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90solid := jr90newBoolArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90bounds := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDMutableGrid9090initFields;
PROCEDURE GDMutableGrid9090init9009090p*(this: GDMutableGrid);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDMutableGrid9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDMutableGrid9090init9009090p;
PROCEDURE GDMutableGrid9090new9009090p*(): Object;
  VAR this: GDMutableGrid;
BEGIN
    GDMutableGrid9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDMutableGrid9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDMutableGrid9090new9009090p;
PROCEDURE GDMutableGrid9090init9079090pOTIIITT*(this: GDMutableGrid; l90map: Object; l90resource: Object; l90columns: INTEGER; l90rows: INTEGER; l90size: INTEGER; l90cells: Object; l90collision: Object);
  VAR
    l90image: Object;
    l90token: Object;
    l90tokens: JObjArray;
    l90i: INTEGER;
    jfi90N83840: INTEGER;
    jfit90N83840: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDMutableGrid9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90columns := l90columns;
        this.f90rows := l90rows;
        this.f90size := l90size;
        l90image := GDWorldImage9090s90load9019090hT(l90resource);
        IF jr90exc # NIL THEN RETURN END;
        this.f90stride := jm90getWidth9009090h9090cImage(l90image);
        IF jr90exc # NIL THEN RETURN END;
        this.f90source := jr90newIntArray((this.f90stride * jm90getHeight9009090h9090cImage(l90image)));
        IF jr90exc # NIL THEN RETURN END;
        jm90getRGB9079090hAIIIIIII9090cImage(l90image, this.f90source, 0, this.f90stride, 0, 0, this.f90stride, jm90getHeight9009090h9090cImage(l90image));
        IF jr90exc # NIL THEN RETURN END;
        this.f90solid := jr90newBoolArray((jr90idiv(this.f90stride, l90size) * (jr90idiv(jm90getHeight9009090h9090cImage(l90image), l90size))));
        IF jr90exc # NIL THEN RETURN END;
        jfit90N83840 := jm90iterator9009090h(jm90split9019090hT9090cString(l90collision, jr90str(",")));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N83840 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N83840) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90token := jm90next9009090h9090cIterator(jfit90N83840);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cString(jm90trim9009090h9090cString(l90token))) THEN
                this.f90solid.a[Integer9090s90parseInt9019090hT(jm90trim9009090h9090cString(l90token))] := TRUE;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        this.f90picture := jr90newIntArray((((l90columns * l90rows) * l90size) * l90size));
        IF jr90exc # NIL THEN RETURN END;
        l90tokens := jr90toObjArray(jm90split9019090hT9090cString(l90cells, jr90str(",")));
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(l90tokens) # (l90columns * l90rows)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Bad grid length")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90ids := jr90newIntArray(jr90alen(l90tokens));
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jr90alen(this.f90ids)) DO
            IF jr90exc # NIL THEN RETURN END;
            this.f90ids.a[l90i] := Integer9090s90parseInt9019090hT(l90tokens.a[l90i]);
            IF jr90exc # NIL THEN RETURN END;
            GDMutableGrid9090u90copyCell9019090hI(this, l90i);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDMutableGrid9090u90rebuild9019090hO(this, l90map);
        IF jr90exc # NIL THEN RETURN END;
END GDMutableGrid9090init9079090pOTIIITT;
PROCEDURE GDMutableGrid9090new9079090pOTIIITT*(l90map: Object; l90resource: Object; l90columns: INTEGER; l90rows: INTEGER; l90size: INTEGER; l90cells: Object; l90collision: Object): Object;
  VAR this: GDMutableGrid;
BEGIN
    GDMutableGrid9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDMutableGrid9090init9079090pOTIIITT(this, l90map, l90resource, l90columns, l90rows, l90size, l90cells, l90collision);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDMutableGrid9090new9079090pOTIIITT;
PROCEDURE (VAR this: GDMutableGridDesc) m90copyCell9019090pI90rV*(l90at: INTEGER);
  VAR
    l90id: INTEGER;
    l90across: INTEGER;
    l90from: INTEGER;
    l90width: INTEGER;
    l90to: INTEGER;
    l90y: INTEGER;
BEGIN
        l90id := this.f90ids.a[l90at];
        l90across := jr90idiv(this.f90stride, this.f90size);
        IF jr90exc # NIL THEN RETURN END;
        l90from := ((((jr90idiv(l90id, l90across) * this.f90stride) + jr90irem(l90id, l90across))) * this.f90size);
        IF jr90exc # NIL THEN RETURN END;
        l90width := (this.f90columns * this.f90size);
        IF jr90exc # NIL THEN RETURN END;
        l90to := ((((jr90idiv(l90at, this.f90columns) * l90width) + jr90irem(l90at, this.f90columns))) * this.f90size);
        IF jr90exc # NIL THEN RETURN END;
        l90y := 0;
        WHILE (l90y < this.f90size) DO
            IF jr90exc # NIL THEN RETURN END;
            IF (l90id < 0) THEN
                Arrays9090s90fill9049090hAIIII(this.f90picture, (l90to + (l90y * l90width)), ((l90to + (l90y * l90width)) + this.f90size), 0);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                System9090s90arraycopy9059090hAIIAIII(this.f90source, (l90from + (l90y * this.f90stride)), this.f90picture, (l90to + (l90y * l90width)), this.f90size);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90y := l90y + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90copyCell9019090pI90rV;
(*jparams GDMutableGrid__m_rebuild_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDMutableGridDesc) m90rebuild9019090pO90rV*(l90map: Object);
  VAR
    l90rectangles: JIntArray;
    l90used: INTEGER;
    l90id: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90i: INTEGER;
    l90r: INTEGER;
BEGIN
        jm90setFrame9019090hAI9090cGDWorldImage(jr90elemObjArray(jgetf90worldImage9090cGDGameLayer(l90map), 0), this.f90picture);
        IF jr90exc # NIL THEN RETURN END;
        l90rectangles := jr90newIntArray((jr90alen(this.f90ids) * 4));
        IF jr90exc # NIL THEN RETURN END;
        l90used := 0;
        l90i := 0;
        LOOP
            IF ~((l90i < jr90alen(this.f90ids))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90id := this.f90ids.a[l90i];
            IF ((l90id < 0) OR (~this.f90solid.a[l90id])) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90x := jr90irem(l90i, this.f90columns);
            IF jr90exc # NIL THEN RETURN END;
            l90y := jr90idiv(l90i, this.f90columns);
            IF jr90exc # NIL THEN RETURN END;
            l90left := jr90idiv((l90x * jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map))), this.f90columns);
            IF jr90exc # NIL THEN RETURN END;
            l90top := jr90idiv((l90y * jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map))), this.f90rows);
            IF jr90exc # NIL THEN RETURN END;
            l90rectangles.a[jr90postincI(l90used)] := l90left;
            IF jr90exc # NIL THEN RETURN END;
            l90rectangles.a[jr90postincI(l90used)] := l90top;
            IF jr90exc # NIL THEN RETURN END;
            l90rectangles.a[jr90postincI(l90used)] := (jr90idiv((((l90x + 1)) * jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map))), this.f90columns) - l90left);
            IF jr90exc # NIL THEN RETURN END;
            l90rectangles.a[jr90postincI(l90used)] := (jr90idiv((((l90y + 1)) * jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map))), this.f90rows) - l90top);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        this.f90bounds := jr90toIntArray(Arrays9090s90copyOf9029090hAII(l90rectangles, l90used));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90tileSurfaces9090cGDGameLayer(l90map), jr90toIntArray(Arrays9090s90copyOf9029090hAII(this.f90bounds, jr90alen(this.f90bounds))));
        IF jr90exc # NIL THEN RETURN END;
        l90r := 0;
        WHILE (l90r < l90used) DO
            IF jr90exc # NIL THEN RETURN END;
            jr90asetIntArray(jgetf90tileSurfaces9090cGDGameLayer(l90map), (l90r + 2), (jr90elemIntArray(jgetf90tileSurfaces9090cGDGameLayer(l90map), (l90r + 2)) + jr90elemIntArray(jgetf90tileSurfaces9090cGDGameLayer(l90map), l90r)));
            IF jr90exc # NIL THEN RETURN END;
            jr90asetIntArray(jgetf90tileSurfaces9090cGDGameLayer(l90map), (l90r + 3), (jr90elemIntArray(jgetf90tileSurfaces9090cGDGameLayer(l90map), (l90r + 3)) + jr90elemIntArray(jgetf90tileSurfaces9090cGDGameLayer(l90map), (l90r + 1))));
            IF jr90exc # NIL THEN RETURN END;
            l90r := (l90r + 4);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90rebuild9019090pO90rV;
(*jparams GDMutableGrid__m_at_2__pOO_rI GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDMutableGridDesc) m90at9029090pOO90rI*(l90map: Object; l90cursor: Object): INTEGER;
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        l90x := (jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90cursor)) - jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90y := (jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90cursor)) - jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map)));
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((((l90x < 0) OR (l90y < 0)) OR (l90x >= jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map)))) OR (l90y >= jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map)))) THEN
            RETURN (-1);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (((jr90idiv((l90y * this.f90rows), jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map)))) * this.f90columns) + jr90idiv((l90x * this.f90columns), jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map))));
    RETURN 0;
END m90at9029090pOO90rI;
PROCEDURE (VAR this: GDMutableGridDesc) m90id9019090pI90rI*(l90cell: INTEGER): INTEGER;
  PROCEDURE jif90N87368(): INTEGER;
  BEGIN
    IF ((l90cell < 0) OR (l90cell >= jr90alen(this.f90ids))) THEN RETURN (-1) ELSE RETURN this.f90ids.a[l90cell] END;
  END jif90N87368;
BEGIN
        RETURN jif90N87368();
    RETURN 0;
END m90id9019090pI90rI;
(*jparams GDMutableGrid__m_set_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDMutableGridDesc) m90set9039090pOII90rV*(l90map: Object; l90cell: INTEGER; l90value: INTEGER);
BEGIN
        IF (((((l90cell < 0) OR (l90cell >= jr90alen(this.f90ids))) OR (l90value < (-1))) OR (l90value >= jr90alen(this.f90solid))) OR (this.f90ids.a[l90cell] = l90value)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90ids.a[l90cell] := l90value;
        GDMutableGrid9090u90copyCell9019090hI(this.jself, l90cell);
        IF jr90exc # NIL THEN RETURN END;
        GDMutableGrid9090u90rebuild9019090hO(this.jself, l90map);
        IF jr90exc # NIL THEN RETURN END;
END m90set9039090pOII90rV;
(*jparams GDMutableGrid__m_snap_3__pOOI_rV GDGameLayer,GDGameLayer,_*)
PROCEDURE (VAR this: GDMutableGridDesc) m90snap9039090pOOI90rV*(l90map: Object; l90cursor: Object; l90cell: INTEGER);
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        IF (l90cell < 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90x := (jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map)) + jr90idiv(((((2 * (jr90irem(l90cell, this.f90columns))) + 1)) * jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map))), ((2 * this.f90columns))));
        IF jr90exc # NIL THEN RETURN END;
        l90y := (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map)) + jr90idiv(((((2 * (jr90idiv(l90cell, this.f90columns))) + 1)) * jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90map))), ((2 * this.f90rows))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setPosition9039090hIII9090cGDGameLayer(l90cursor, (l90x - jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90cursor)), 2)), (l90y - jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90cursor)), 2)), jm90getZP9009090h9090cGDGameLayer(l90cursor));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateGDObject9019090hI9090cGDGameLayer(l90cursor, 0);
        IF jr90exc # NIL THEN RETURN END;
END m90snap9039090pOOI90rV;


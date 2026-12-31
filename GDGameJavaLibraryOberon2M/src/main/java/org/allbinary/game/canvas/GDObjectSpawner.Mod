(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDObjectSpawner extends Object*)
TYPE
  GDObjectSpawner* = POINTER TO GDObjectSpawnerDesc;
  GDObjectSpawnerDesc* = RECORD (ObjectDesc)
    f90children*: Object;
    f90maximum*: INTEGER;
    f90offsetX*: INTEGER;
    f90offsetY*: INTEGER;
    f90last*: LONGINT;
    f90full*: BOOLEAN;
    f90unlimited*: BOOLEAN;
    f90capacity*: INTEGER;
    f90period*: LONGREAL;
    f90spawned*: BOOLEAN;
  END;
VAR
  GDObjectSpawner9090sinit: BOOLEAN;
PROCEDURE GDObjectSpawner9090clinit*();
BEGIN
    IF GDObjectSpawner9090sinit THEN RETURN END;
    GDObjectSpawner9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDObjectSpawner9090clinit;
PROCEDURE GDObjectSpawner9090initFields*(this: GDObjectSpawner);
BEGIN
    this.f90children := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDObjectSpawner9090initFields;
PROCEDURE GDObjectSpawner9090init9009090p*(this: GDObjectSpawner);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDObjectSpawner9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDObjectSpawner9090init9009090p;
PROCEDURE GDObjectSpawner9090new9009090p*(): Object;
  VAR this: GDObjectSpawner;
BEGIN
    GDObjectSpawner9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDObjectSpawner9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDObjectSpawner9090new9009090p;
PROCEDURE (VAR this: GDObjectSpawnerDesc) m90configure9069090pDIIIIZ90rV*(l90period: LONGREAL; l90capacity: INTEGER; l90maximum: INTEGER; l90offsetX: INTEGER; l90offsetY: INTEGER; l90unlimited: BOOLEAN);
BEGIN
        this.f90period := l90period;
        this.f90capacity := l90capacity;
        this.f90maximum := l90maximum;
        this.f90offsetX := l90offsetX;
        this.f90offsetY := l90offsetY;
        this.f90unlimited := l90unlimited;
END m90configure9069090pDIIIIZ90rV;
PROCEDURE (VAR this: GDObjectSpawnerDesc) m90capacity9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90capacity;
    RETURN 0;
END m90capacity9009090p90rI;
PROCEDURE (VAR this: GDObjectSpawnerDesc) m90period9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90period;
    RETURN 0.0D0;
END m90period9009090p90rD;
PROCEDURE (VAR this: GDObjectSpawnerDesc) m90active9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90children);
    RETURN 0;
END m90active9009090p90rI;
(*jparams GDObjectSpawner__m_spawn_3__pOOO_rV GDInstructionState,GDGameLayer,GDExtensionObjectList*)
PROCEDURE (VAR this: GDObjectSpawnerDesc) m90spawn9039090pOOO90rV*(l90state: Object; l90owner: Object; l90target: Object);
  VAR
    l90now: LONGINT;
    l90child: Object;
    l90i: INTEGER;
BEGIN
        this.f90spawned := FALSE;
        l90now := jm90sceneTime9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        l90i := (jm90size9009090h9090cArrayList(this.f90children) - 1);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90i >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            l90child := jm90get9019090hI9090cArrayList(this.f90children, l90i);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90isDestroyed9009090h9090cGDGameLayer(l90child) OR (~jm90contains9019090hO9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90target), l90child))) THEN
                jm90remove9019090hI9090cArrayList(this.f90children, l90i);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90maximum > 0) & (jm90size9009090h9090cArrayList(this.f90children) >= this.f90maximum)) THEN
            this.f90full := TRUE;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90full OR (l90now < this.f90last)) THEN
            this.f90last := l90now;
            this.f90full := FALSE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((~this.f90unlimited) & (this.f90capacity <= 0))) OR (jr90d(jr90d((l90now - this.f90last))) <= (jr90d(1000.0D0) * this.f90period))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90child := jm90create9049090hOIIT9090cGDExtensionObjectList(l90target, l90state, (jm90BoundingBoxCenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90owner)) + this.f90offsetX), (jm90BoundingBoxCenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90owner)) + this.f90offsetY), jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90owner)));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90child), l90owner);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90owner), l90child);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cArrayList(this.f90children, l90child);
        IF jr90exc # NIL THEN RETURN END;
        IF (~this.f90unlimited) THEN
            this.f90capacity := this.f90capacity - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90last := l90now;
        this.f90spawned := TRUE;
END m90spawn9039090pOOO90rV;


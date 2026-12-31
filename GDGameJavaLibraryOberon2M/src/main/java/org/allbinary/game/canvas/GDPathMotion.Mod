(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPathMotion extends Object*)
TYPE
  GDPathMotion* = POINTER TO GDPathMotionDesc;
  GDPathMotionDesc* = RECORD (ObjectDesc)
    f90provider*: Object;
    f90obstacles*: Object;
    f90speedLimits*: Object;
    f90grids*: Object;
    f90routes*: Object;
    f90navigationCells*: Object;
    f90originX*: INTEGER;
    f90originY*: INTEGER;
    f90columns*: INTEGER;
    f90rows*: INTEGER;
    f90cellWidth*: INTEGER;
    f90cellHeight*: INTEGER;
    f90navigationObstacles*: Object;
  END;
VAR
  GDPathMotion9090sinit: BOOLEAN;
  GDPathMotion9090sv90GRID*: Object;
  GDPathMotion9090sv90factory*: Object;
  GDPathMotion9090sv90EMPTY*: Object;
PROCEDURE GDPathMotion9090sget90GRID*(): Object; BEGIN GDPathMotion9090clinit(); RETURN GDPathMotion9090sv90GRID END GDPathMotion9090sget90GRID;
PROCEDURE GDPathMotion9090sset90GRID*(v: Object): Object; BEGIN GDPathMotion9090clinit(); GDPathMotion9090sv90GRID := v; RETURN v END GDPathMotion9090sset90GRID;
PROCEDURE GDPathMotion9090sget90factory*(): Object; BEGIN GDPathMotion9090clinit(); RETURN GDPathMotion9090sv90factory END GDPathMotion9090sget90factory;
PROCEDURE GDPathMotion9090sset90factory*(v: Object): Object; BEGIN GDPathMotion9090clinit(); GDPathMotion9090sv90factory := v; RETURN v END GDPathMotion9090sset90factory;
PROCEDURE GDPathMotion9090sget90EMPTY*(): Object; BEGIN GDPathMotion9090clinit(); RETURN GDPathMotion9090sv90EMPTY END GDPathMotion9090sget90EMPTY;
PROCEDURE GDPathMotion9090sset90EMPTY*(v: Object): Object; BEGIN GDPathMotion9090clinit(); GDPathMotion9090sv90EMPTY := v; RETURN v END GDPathMotion9090sset90EMPTY;
PROCEDURE GDPathMotion9090clinit*();
BEGIN
    IF GDPathMotion9090sinit THEN RETURN END;
    GDPathMotion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDPathMotion9090sv90GRID := GDPathMotion9019090anew(NIL);
    IF jr90exc # NIL THEN RETURN END;
    GDPathMotion9090sv90factory := GDPathMotion9029090anew(NIL);
    IF jr90exc # NIL THEN RETURN END;
    GDPathMotion9090sv90EMPTY := GDPathMotion9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPathMotion9090clinit;
PROCEDURE GDPathMotion9090initFields*(this: GDPathMotion);
BEGIN
    this.f90provider := GDPathMotion9090sget90GRID();
    IF jr90exc # NIL THEN RETURN END;
    this.f90obstacles := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90speedLimits := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90grids := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90routes := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90navigationCells := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90navigationObstacles := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDPathMotion9090initFields;
PROCEDURE GDPathMotion9090init9009090p*(this: GDPathMotion);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPathMotion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPathMotion9090init9009090p;
PROCEDURE GDPathMotion9090new9009090p*(): Object;
  VAR this: GDPathMotion;
BEGIN
    GDPathMotion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPathMotion9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPathMotion9090new9009090p;
(*jparams GDPathMotion__s_registerNavigation_1__pO NavigationFactory*)
PROCEDURE GDPathMotion9090s90registerNavigation9019090pO*(l90factory: Object);
BEGIN
    GDPathMotion9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDPathMotion9090sget90factory(), l90factory);
        IF jr90exc # NIL THEN RETURN END;
END GDPathMotion9090s90registerNavigation9019090pO;
(*jparams GDPathMotion__m_movingAround_3__pODD_rZ GDGameLayer,_,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90movingAround9039090pODD90rZ*(l90layer: Object; l90angle: LONGREAL; l90tolerance: LONGREAL): BOOLEAN;
  VAR
    l90route: Object;
BEGIN
        l90route := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((l90route # NIL) & (jgetf90speed9090cRoute(l90route) > jr90d(0))) & (Math9090s90abs9019090hU(Math9090s90IEEEremainder9029090hDI((jgetf90heading9090cRoute(l90route) - l90angle), 360)) <= l90tolerance));
    RETURN FALSE;
END m90movingAround9039090pODD90rZ;
(*jparams GDPathMotion__m_speed_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPathMotionDesc) m90speed9019090pO90rD*(l90layer: Object): LONGREAL;
  VAR
    l90route: Object;
  PROCEDURE jif90N992725(): LONGREAL;
  BEGIN
    IF (l90route = NIL) THEN RETURN 0.0D0 ELSE RETURN jgetf90speed9090cRoute(l90route) END;
  END jif90N992725;
BEGIN
        l90route := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N992725();
    RETURN 0.0D0;
END m90speed9019090pO90rD;
(*jparams GDPathMotion__m_found_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPathMotionDesc) m90found9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90route: Object;
BEGIN
        l90route := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((((l90route # NIL) & (~jgetf90pending9090cRoute(l90route))) & (~jgetf90failedRefresh9090cRoute(l90route))) & (~jm90isEmpty9009090h9090cArrayList(jgetf90points9090cRoute(l90route))));
    RETURN FALSE;
END m90found9019090pO90rZ;
(*jparams GDPathMotion__m_paint_4__pOOII_rV GDGameLayer,Graphics,_,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90paint9049090pOOII90rV*(l90layer: Object; l90graphics: Object; l90x90j2: INTEGER; l90y90j2: INTEGER);
  VAR
    l90route: Object;
    l90previous: INTEGER;
    l90startX90j1: INTEGER;
    l90startY90j1: INTEGER;
    l90node: JIntArray;
    l90nextX: INTEGER;
    l90nextY: INTEGER;
    l90index: INTEGER;
BEGIN
        l90route := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90route = NIL) OR jgetf90pending9090cRoute(l90route)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90previous := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90graphics, 4868682);
        IF jr90exc # NIL THEN RETURN END;
        l90startX90j1 := (l90x90j2 + jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90startY90j1 := (l90y90j2 + jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90index := jgetf90next9090cRoute(l90route);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90index < jm90size9009090h9090cArrayList(jgetf90points9090cRoute(l90route))) DO
            IF jr90exc # NIL THEN RETURN END;
            l90node := jr90toIntArray(jm90get9019090hI9090cArrayList(jgetf90points9090cRoute(l90route), l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90nextX := (((l90x90j2 + l90node.a[0]) - jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) + jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2));
            IF jr90exc # NIL THEN RETURN END;
            l90nextY := (((l90y90j2 + l90node.a[1]) - jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) + jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2));
            IF jr90exc # NIL THEN RETURN END;
            jm90drawLine9049090hIIII9090cGraphics(l90graphics, l90startX90j1, l90startY90j1, l90nextX, l90nextY);
            IF jr90exc # NIL THEN RETURN END;
            jm90drawLine9049090hIIII9090cGraphics(l90graphics, l90startX90j1, (l90startY90j1 + 1), l90nextX, (l90nextY + 1));
            IF jr90exc # NIL THEN RETURN END;
            l90startX90j1 := l90nextX;
            l90startY90j1 := l90nextY;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90graphics, l90previous);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9049090pOOII90rV;
(*jparams GDPathMotion__m_limit_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDPathMotionDesc) m90limit9019090pO90rD*(l90layer: Object): LONGREAL;
BEGIN
        RETURN jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cWeakHashMap(this.f90speedLimits, l90layer, 0.0D0));
    RETURN 0.0D0;
END m90limit9019090pO90rD;
(*jparams GDPathMotion__m_setSpeedLimit_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90setSpeedLimit9029090pOD90rV*(l90layer: Object; l90limit: LONGREAL);
BEGIN
        jm90put9029090hOD9090cWeakHashMap(this.f90speedLimits, l90layer, Math9090s90max9029090hID(0, l90limit));
        IF jr90exc # NIL THEN RETURN END;
END m90setSpeedLimit9029090pOD90rV;
(*jparams GDPathMotion__m_containsObstacle_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPathMotionDesc) m90containsObstacle9019090pO90rZ*(l90obstacle: Object): BOOLEAN;
BEGIN
        RETURN ((~jm90isEmpty9009090h9090cString(this.f90navigationCells)) & jm90contains9019090hT9090cString(this.f90navigationObstacles, jr90concat(jr90concat(jr90str("|"), jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle))), jr90str("|"))));
    RETURN FALSE;
END m90containsObstacle9019090pO90rZ;
PROCEDURE (VAR this: GDPathMotionDesc) m90traversable9029090pII90rZ*(l90x90j2: INTEGER; l90y90j2: INTEGER): BOOLEAN;
BEGIN
        RETURN (GDPathMotion9090u90cost9049090hIIII(this.jself, l90x90j2, l90y90j2, 0, 0) > jr90d(0.0D0));
    RETURN FALSE;
END m90traversable9029090pII90rZ;
(*jparams GDPathMotion__m_setNavigation_8__pTIIIIIIT_rV String,_,_,_,_,_,_,String*)
PROCEDURE (VAR this: GDPathMotionDesc) m90setNavigation9089090pTIIIIIIT90rV*(l90cells: Object; l90x90j2: INTEGER; l90y90j2: INTEGER; l90width: INTEGER; l90height: INTEGER; l90cellWidth: INTEGER; l90cellHeight: INTEGER; l90obstacles90j1: Object);
BEGIN
        IF ((((((((this.f90columns = l90width) & (this.f90rows = l90height)) & (this.f90originX = l90x90j2)) & (this.f90originY = l90y90j2)) & (this.f90cellWidth = l90cellWidth)) & (this.f90cellHeight = l90cellHeight)) & jm90equals9019090hT9090cString(this.f90navigationCells, l90cells)) & jm90equals9019090hT9090cString(this.f90navigationObstacles, l90obstacles90j1)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (((jm90length9009090h9090cString(l90cells) # (l90width * l90height)) OR (l90cellWidth < 1)) OR (l90cellHeight < 1)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Invalid scene navigation dimensions")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90provider := jm90bake9039090hTII9090cNavigationFactory(GDPathMotion9090sget90factory(), l90cells, l90width, l90height);
        IF jr90exc # NIL THEN RETURN END;
        this.f90navigationCells := l90cells;
        this.f90navigationObstacles := l90obstacles90j1;
        this.f90originX := l90x90j2;
        this.f90originY := l90y90j2;
        this.f90columns := l90width;
        this.f90rows := l90height;
        this.f90cellWidth := l90cellWidth;
        this.f90cellHeight := l90cellHeight;
END m90setNavigation9089090pTIIIIIIT90rV;
(*jparams GDPathMotion__m_distanceSquared_1__pO_rI GDGameLayer*)
PROCEDURE (VAR this: GDPathMotionDesc) m90distanceSquared9019090pO90rI*(l90layer: Object): INTEGER;
  VAR
    l90route: Object;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
BEGIN
        l90route := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90route = NIL) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90dx := (jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) - jgetf90targetX9090cRoute(l90route));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90dy := (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) - jgetf90targetY9090cRoute(l90route));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90d2i((((l90dx * l90dx) + (l90dy * l90dy))));
    RETURN 0;
END m90distanceSquared9019090pO90rI;
(*jparams GDPathMotion__m_moving_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPathMotionDesc) m90moving9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (GDPathMotion9090u90found9019090hO(this.jself, l90layer) & (GDPathMotion9090u90speed9019090hO(this.jself, l90layer) > jr90d(0.0D0)));
    RETURN FALSE;
END m90moving9019090pO90rZ;
(*jparams GDPathMotion__m_reached_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDPathMotionDesc) m90reached9019090pO90rZ*(l90layer: Object): BOOLEAN;
BEGIN
        RETURN (~jm90containsKey9019090hO9090cWeakHashMap(this.f90routes, l90layer));
    RETURN FALSE;
END m90reached9019090pO90rZ;
(*jparams GDPathMotion__m_stepNavigation_12__pOOTJDDZDDTID_rV GDGameLayer,GDInstructionState,String,_,_,_,_,_,_,String,_,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90stepNavigation90129090pOOTJDDZDDTID90rV*(l90layer: Object; l90state: Object; l90behavior: Object; l90elapsed: LONGINT; l90speed: LONGREAL; l90acceleration: LONGREAL; l90rotate: BOOLEAN; l90rotation: LONGREAL; l90offset: LONGREAL; l90prefix: Object; l90directions: INTEGER; l90directionOffset: LONGREAL);
  VAR
    l90width: INTEGER;
    l90height: INTEGER;
    l90route: Object;
    l90angle: LONGREAL;
    l90direction: INTEGER;
    l90animation: Object;
BEGIN
        IF (~jm90enabled9029090hOT9090cGDInstructionState(l90state, l90layer, l90behavior)) THEN
            jm90remove9019090hO9090cWeakHashMap(this.f90routes, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90width := Math9090s90max9029090hII(1, this.f90cellWidth);
        IF jr90exc # NIL THEN RETURN END;
        l90height := Math9090s90max9029090hII(1, this.f90cellHeight);
        IF jr90exc # NIL THEN RETURN END;
        GDPathMotion9090u90step90139090hOJIIZDDZDDIII(this.jself, l90layer, l90elapsed, l90width, l90height, TRUE, l90speed, l90acceleration, l90rotate, l90rotation, l90offset, 0, this.f90originX, this.f90originY);
        IF jr90exc # NIL THEN RETURN END;
        IF (((~GDPathMotion9090u90moving9019090hO(this.jself, l90layer)) OR (l90directions <= 0)) OR jm90isEmpty9009090h9090cString(l90prefix)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90route := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90angle := (jgetf90heading9090cRoute(l90route) - l90directionOffset);
        IF jr90exc # NIL THEN RETURN END;
        l90direction := Math9090s90floorMod9029090hII(jr90l2i(Math9090s90round9019090hD(((l90angle * jr90d(jr90d(l90directions))) / 360.0D0))), l90directions);
        IF jr90exc # NIL THEN RETURN END;
        l90animation := jm90getAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90concat(l90prefix, jr90strI(l90direction)));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90animation) THEN
            jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stepNavigation90129090pOOTJDDZDDTID90rV;
PROCEDURE (VAR this: GDPathMotionDesc) m90clear9009090p90rV*();
BEGIN
        this.f90provider := GDPathMotion9090sget90GRID();
        IF jr90exc # NIL THEN RETURN END;
        this.f90navigationCells := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90obstacles);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90speedLimits);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90grids);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90routes);
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
PROCEDURE (VAR this: GDPathMotionDesc) m90beginFrame9009090p90rV*();
BEGIN
        jm90clear9009090h9090cArrayList(this.f90obstacles);
        IF jr90exc # NIL THEN RETURN END;
END m90beginFrame9009090p90rV;
(*jparams GDPathMotion__m_obstacles_3__pOZD_rV BasicArrayList,_,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90obstacles9039090pOZD90rV*(l90objects: Object; l90blocked: BOOLEAN; l90cost: LONGREAL);
  PROCEDURE jif90N9979952(): LONGREAL;
  BEGIN
    IF l90blocked THEN RETURN (-1) ELSE RETURN Math9090s90max9029090hID(1, l90cost) END;
  END jif90N9979952;
BEGIN
        jm90add9019090hO9090cArrayList(this.f90obstacles, GDPathMotion90Obstacle9090new9029090hOD(l90objects, jif90N9979952()));
        IF jr90exc # NIL THEN RETURN END;
END m90obstacles9039090pOZD90rV;
(*jparams GDPathMotion__m_destination_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90destination9039090pOII90rV*(l90layer: Object; l90x90j2: INTEGER; l90y90j2: INTEGER);
  VAR
    l90previous90j1: Object;
    l90route: Object;
    l90grid: JIntArray;
BEGIN
        l90previous90j1 := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90previous90j1 # NIL) & (jgetf90targetX9090cRoute(l90previous90j1) = l90x90j2)) & (jgetf90targetY9090cRoute(l90previous90j1) = l90y90j2)) THEN
            jr90setget(jgetf90failedRefresh9090cRoute(l90previous90j1), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90route := Route9090new9039090hOII(jgetf90gdObject9090cGDGameLayer(l90layer), l90x90j2, l90y90j2);
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90previous90j1 # NIL) & (Math9090s90round9019090hD(jgetf90x9090cRoute(l90previous90j1)) = jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) & (Math9090s90round9019090hD(jgetf90y9090cRoute(l90previous90j1)) = jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) THEN
            jr90setget(jgetf90x9090cRoute(l90route), jgetf90x9090cRoute(l90previous90j1));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90y9090cRoute(l90route), jgetf90y9090cRoute(l90previous90j1));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90speed9090cRoute(l90route), jgetf90speed9090cRoute(l90previous90j1));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90angle9090cRoute(l90route), jgetf90angle9090cRoute(l90previous90j1));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90heading9090cRoute(l90route), jgetf90heading9090cRoute(l90previous90j1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hOO9090cWeakHashMap(this.f90routes, l90layer, l90route);
        IF jr90exc # NIL THEN RETURN END;
        l90grid := jr90toIntArray(jm90get9019090hO9090cWeakHashMap(this.f90grids, l90layer));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90grid # NIL) THEN
            GDPathMotion9090u90plan9089090hOOIIZIII(this.jself, l90route, l90layer, l90grid.a[0], l90grid.a[1], (l90grid.a[2] # 0), l90grid.a[3], l90grid.a[4], l90grid.a[5]);
            IF jr90exc # NIL THEN RETURN END;
            IF ((((jm90isEmpty9009090h9090cArrayList(jgetf90points9090cRoute(l90route)) & (l90previous90j1 # NIL)) & (jgetf90next9090cRoute(l90previous90j1) < jm90size9009090h9090cArrayList(jgetf90points9090cRoute(l90previous90j1)))) & (Math9090s90round9019090hD(jgetf90x9090cRoute(l90previous90j1)) = jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) & (Math9090s90round9019090hD(jgetf90y9090cRoute(l90previous90j1)) = jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) THEN
                jr90setget(jgetf90failedRefresh9090cRoute(l90previous90j1), TRUE);
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hOO9090cWeakHashMap(this.f90routes, l90layer, l90previous90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90destination9039090pOII90rV;
PROCEDURE (VAR this: GDPathMotionDesc) m90cellCost9069090pADIIIII90rD*(l90costs: JDoubleArray; l90index: INTEGER; l90x90j2: INTEGER; l90y90j2: INTEGER; l90borderX: INTEGER; l90borderY: INTEGER): LONGREAL;
BEGIN
        IF (l90costs.a[l90index] = jr90d(0.0D0)) THEN
            l90costs.a[l90index] := GDPathMotion9090u90cost9049090hIIII(this.jself, l90x90j2, l90y90j2, l90borderX, l90borderY);
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90costs.a[l90index];
    RETURN 0.0D0;
END m90cellCost9069090pADIIIII90rD;
PROCEDURE (VAR this: GDPathMotionDesc) m90cost9049090pIIII90rD*(l90x90j2: INTEGER; l90y90j2: INTEGER; l90borderX: INTEGER; l90borderY: INTEGER): LONGREAL;
  VAR
    l90col: INTEGER;
    l90row: INTEGER;
    l90rate: LONGREAL;
    l90obstacle: Object;
    l90obj: Object;
    l90i: INTEGER;
    l90set: Object;
    jfi90N1001990: INTEGER;
    jfit90N1001990: Object;
  PROCEDURE jif90N100074(): LONGREAL;
  BEGIN
    IF (jm90charAt9019090hI9090cString(this.f90navigationCells, ((l90row * this.f90columns) + l90col)) = 49) THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N100074;
BEGIN
        IF (~jm90isEmpty9009090h9090cString(this.f90navigationCells)) THEN
            l90col := Math9090s90floorDiv9029090hII((l90x90j2 - this.f90originX), this.f90cellWidth);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90row := Math9090s90floorDiv9029090hII((l90y90j2 - this.f90originY), this.f90cellHeight);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF ((((l90col < 0) OR (l90row < 0)) OR (l90col >= this.f90columns)) OR (l90row >= this.f90rows)) THEN
                RETURN jr90d((-1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN jr90d(jif90N100074());
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90rate := 1.0D0;
        jfit90N1001990 := jm90iterator9009090h(this.f90obstacles);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jfi90N1001990 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1001990) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90set := jm90next9009090h9090cIterator(jfit90N1001990);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90i := 0;
            LOOP
                IF ~((l90i < jm90size9009090h9090cBasicArrayList(jgetf90objects9090cGDPathMotion90Obstacle(l90set)))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                LOOP
                l90obstacle := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90objects9090cGDPathMotion90Obstacle(l90set), l90i));
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF jm90isDestroyed9009090h9090cGDGameLayer(l90obstacle) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90obj := jgetf90gdObject9090cGDGameLayer(l90obstacle);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF ((((l90x90j2 >= (jm90X9009090h9090cGDObject(l90obj) - l90borderX)) & (l90x90j2 < ((jm90X9009090h9090cGDObject(l90obj) + jgetf90width9090cGDObject(l90obj)) + l90borderX))) & (l90y90j2 >= (jm90Y9009090h9090cGDObject(l90obj) - l90borderY))) & (l90y90j2 < ((jm90Y9009090h9090cGDObject(l90obj) + jgetf90height9090cGDObject(l90obj)) + l90borderY))) THEN
                    IF (jgetf90cost9090cGDPathMotion90Obstacle(l90set) < jr90d(0)) THEN
                        RETURN jr90d((-1));
                    END;
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                    l90rate := Math9090s90max9029090hDD(l90rate, jgetf90cost9090cGDPathMotion90Obstacle(l90set));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
        END;
        RETURN l90rate;
    RETURN 0.0D0;
END m90cost9049090pIIII90rD;
(*jparams GDPathMotion__m_plan_8__pOOIIZIII_rV Route,GDGameLayer,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90plan9089090pOOIIZIII90rV*(l90route: Object; l90layer: Object; l90width: INTEGER; l90height: INTEGER; l90diagonal: BOOLEAN; l90border: INTEGER; l90offsetX: INTEGER; l90offsetY: INTEGER);
  VAR
    l90obj: Object;
    l90halfWidth: INTEGER;
    l90halfHeight: INTEGER;
    l90borderX: INTEGER;
    l90borderY: INTEGER;
    l90sx: INTEGER;
    l90sy: INTEGER;
    l90tx90j1: INTEGER;
    l90ty90j1: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90cols: INTEGER;
    l90rows: INTEGER;
    l90size: INTEGER;
    l90start: INTEGER;
    l90end: INTEGER;
    l90distances: JDoubleArray;
    l90costs: JDoubleArray;
    l90parent: JIntArray;
    l90visited: JBoolArray;
    l90queue: Object;
    l90id: INTEGER;
    l90x90j2: INTEGER;
    l90y90j2: INTEGER;
    l90next: INTEGER;
    l90px: INTEGER;
    l90py: INTEGER;
    l90cost: LONGREAL;
    l90d: LONGREAL;
    l90dx90j1: INTEGER;
    l90dy90j1: INTEGER;
    l90v: INTEGER;
    jbrk90N103114: BOOLEAN;
  PROCEDURE ^ jif90N101211(): INTEGER;
  PROCEDURE ^ jif90N101323(): INTEGER;
  PROCEDURE jif90N101211(): INTEGER;
  BEGIN
    IF (jm90hasPathOrigin9009090h9090cGDGameLayer(l90layer) OR (~jm90isEmpty9009090h9090cString(this.f90navigationCells))) THEN RETURN 0 ELSE RETURN jr90idiv(jgetf90width9090cGDObject(l90obj), 2) END;
  END jif90N101211;
  PROCEDURE jif90N101323(): INTEGER;
  BEGIN
    IF (jm90hasPathOrigin9009090h9090cGDGameLayer(l90layer) OR (~jm90isEmpty9009090h9090cString(this.f90navigationCells))) THEN RETURN 0 ELSE RETURN jr90idiv(jgetf90height9090cGDObject(l90obj), 2) END;
  END jif90N101323;
BEGIN
        jr90setget(jgetf90pending9090cRoute(l90route), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        l90obj := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90provider # GDPathMotion9090sget90GRID()) THEN
            GDPathMotion9090u90findRoute9059090hIIIIO(this.jself, jm90X9009090h9090cGDObject(l90obj), jm90Y9009090h9090cGDObject(l90obj), jgetf90targetX9090cRoute(l90route), jgetf90targetY9090cRoute(l90route), jgetf90points9090cRoute(l90route));
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90halfWidth := jif90N101211();
        IF jr90exc # NIL THEN RETURN END;
        l90halfHeight := jif90N101323();
        IF jr90exc # NIL THEN RETURN END;
        l90borderX := (l90halfWidth + l90border);
        IF jr90exc # NIL THEN RETURN END;
        l90borderY := (l90halfHeight + l90border);
        IF jr90exc # NIL THEN RETURN END;
        l90sx := Math9090s90floorDiv9029090hII(((jm90X9009090h9090cGDObject(l90obj) + l90halfWidth) - l90offsetX), l90width);
        IF jr90exc # NIL THEN RETURN END;
        l90sy := Math9090s90floorDiv9029090hII(((jm90Y9009090h9090cGDObject(l90obj) + l90halfHeight) - l90offsetY), l90height);
        IF jr90exc # NIL THEN RETURN END;
        l90tx90j1 := Math9090s90floorDiv9029090hII(((jgetf90targetX9090cRoute(l90route) + l90halfWidth) - l90offsetX), l90width);
        IF jr90exc # NIL THEN RETURN END;
        l90ty90j1 := Math9090s90floorDiv9029090hII(((jgetf90targetY9090cRoute(l90route) + l90halfHeight) - l90offsetY), l90height);
        IF jr90exc # NIL THEN RETURN END;
        IF ((((l90sx # l90tx90j1) OR (l90sy # l90ty90j1))) & (GDPathMotion9090u90cost9049090hIIII(this.jself, ((l90offsetX + (l90tx90j1 * l90width)) + jr90idiv(l90width, 2)), ((l90offsetY + (l90ty90j1 * l90height)) + jr90idiv(l90height, 2)), l90borderX, l90borderY) < jr90d(0.0D0))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90left := (Math9090s90min9029090hII(l90sx, l90tx90j1) - 32);
        IF jr90exc # NIL THEN RETURN END;
        l90top := (Math9090s90min9029090hII(l90sy, l90ty90j1) - 32);
        IF jr90exc # NIL THEN RETURN END;
        l90cols := (Math9090s90abs9019090hI((l90tx90j1 - l90sx)) + 65);
        IF jr90exc # NIL THEN RETURN END;
        l90rows := (Math9090s90abs9019090hI((l90ty90j1 - l90sy)) + 65);
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90cols < 1) OR (l90rows < 1)) OR ((l90cols * l90rows) > 1000000)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size := (l90cols * l90rows);
        IF jr90exc # NIL THEN RETURN END;
        l90start := (((((l90sy - l90top)) * l90cols) + l90sx) - l90left);
        IF jr90exc # NIL THEN RETURN END;
        l90end := (((((l90ty90j1 - l90top)) * l90cols) + l90tx90j1) - l90left);
        IF jr90exc # NIL THEN RETURN END;
        l90distances := jr90newDoubleArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        l90costs := jr90newDoubleArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        l90parent := jr90newIntArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        l90visited := jr90newBoolArray(l90size);
        IF jr90exc # NIL THEN RETURN END;
        l90queue := PriorityQueue9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cPriorityQueue(l90queue, GDPathMotion90Node9090new9029090hII(l90start, 0));
        IF jr90exc # NIL THEN RETURN END;
        jbrk90N103114 := FALSE;
        LOOP
            IF ~((~jm90isEmpty9009090h9090cPriorityQueue(l90queue))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90id := jgetf90id9090cGDPathMotion90Node(jm90remove9009090h9090cPriorityQueue(l90queue));
            IF jr90exc # NIL THEN RETURN END;
            IF l90visited.a[l90id] THEN
                EXIT;
            END;
            l90visited.a[l90id] := TRUE;
            IF (l90id = l90end) THEN
                jbrk90N103114 := TRUE; EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90x90j2 := jr90irem(l90id, l90cols);
            IF jr90exc # NIL THEN RETURN END;
            l90y90j2 := jr90idiv(l90id, l90cols);
            IF jr90exc # NIL THEN RETURN END;
            l90dy90j1 := (-1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90dy90j1 <= 1) DO
                IF jr90exc # NIL THEN RETURN END;
                l90dx90j1 := (-1);
                IF jr90exc # NIL THEN RETURN END;
            LOOP
                    IF ~((l90dx90j1 <= 1)) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                    IF (((((((~l90diagonal) & ((l90dx90j1 * l90dy90j1) # 0))) OR ((l90x90j2 + l90dx90j1) < 0)) OR ((l90x90j2 + l90dx90j1) >= l90cols)) OR ((l90y90j2 + l90dy90j1) < 0)) OR ((l90y90j2 + l90dy90j1) >= l90rows)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90next := ((l90id + l90dx90j1) + (l90dy90j1 * l90cols));
                    IF jr90exc # NIL THEN RETURN END;
                    IF l90visited.a[l90next] THEN
                        EXIT;
                    END;
                    l90px := ((l90offsetX + ((((l90x90j2 + l90dx90j1) + l90left)) * l90width)) + jr90idiv(l90width, 2));
                    IF jr90exc # NIL THEN RETURN END;
                    l90py := ((l90offsetY + ((((l90y90j2 + l90dy90j1) + l90top)) * l90height)) + jr90idiv(l90height, 2));
                    IF jr90exc # NIL THEN RETURN END;
                    l90cost := GDPathMotion9090u90cellCost9069090hADIIIII(this.jself, l90costs, l90next, l90px, l90py, l90borderX, l90borderY);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90cost < jr90d(0.0D0)) OR ((((l90dx90j1 * l90dy90j1) # 0) & (((GDPathMotion9090u90cellCost9069090hADIIIII(this.jself, l90costs, (l90next - l90dx90j1), (l90px - (l90dx90j1 * l90width)), l90py, l90borderX, l90borderY) < jr90d(0.0D0)) OR (GDPathMotion9090u90cellCost9069090hADIIIII(this.jself, l90costs, (l90next - (l90dy90j1 * l90cols)), l90px, (l90py - (l90dy90j1 * l90height)), l90borderX, l90borderY) < jr90d(0.0D0))))))) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90d := (l90distances.a[l90id] + (Math9090s90hypot9029090hII((l90dx90j1 * l90width), (l90dy90j1 * l90height)) * l90cost));
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90distances.a[l90next] # jr90d(0.0D0)) & (l90distances.a[l90next] <= l90d)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90distances.a[l90next] := l90d;
                    l90parent.a[l90next] := l90id;
                    jm90add9019090hO9090cPriorityQueue(l90queue, GDPathMotion90Node9090new9029090hID(l90next, (l90d + Math9090s90hypot9029090hII((((((l90tx90j1 - l90x90j2) - l90dx90j1) - l90left)) * l90width), (((((l90ty90j1 - l90y90j2) - l90dy90j1) - l90top)) * l90height)))));
                    IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    END;
                l90dx90j1 := l90dx90j1 + 1;
                END;
                l90dy90j1 := l90dy90j1 + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jbrk90N103114 THEN EXIT END;
        END;
        IF (~l90visited.a[l90end]) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hAI9090cArrayList(jgetf90points9090cRoute(l90route), jr90putInt(jr90putInt(jr90newIntArray(2), 0, jgetf90targetX9090cRoute(l90route)), 1, jgetf90targetY9090cRoute(l90route)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90end # l90start) THEN
            l90v := l90parent.a[l90end];
            WHILE (l90v # l90start) DO
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hAI9090cArrayList(jgetf90points9090cRoute(l90route), jr90putInt(jr90putInt(jr90newIntArray(2), 0, (((l90offsetX + (((jr90irem(l90v, l90cols) + l90left)) * l90width)) + jr90idiv(l90width, 2)) - l90halfWidth)), 1, (((l90offsetY + (((jr90idiv(l90v, l90cols) + l90top)) * l90height)) + jr90idiv(l90height, 2)) - l90halfHeight)));
                IF jr90exc # NIL THEN RETURN END;
                l90v := l90parent.a[l90v];
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        Collections9090s90reverse9019090hO(jgetf90points9090cRoute(l90route));
        IF jr90exc # NIL THEN RETURN END;
END m90plan9089090pOOIIZIII90rV;
(*jparams GDPathMotion__m_findRoute_5__pIIIIO_rV _,_,_,_,ArrayList*)
PROCEDURE (VAR this: GDPathMotionDesc) m90findRoute9059090pIIIIO90rV*(l90x90j2: INTEGER; l90y90j2: INTEGER; l90tx90j1: INTEGER; l90ty90j1: INTEGER; l90points: Object);
  VAR
    l90path: JFloatArray;
    l90i: INTEGER;
BEGIN
        IF ((~GDPathMotion9090u90traversable9029090hII(this.jself, l90x90j2, l90y90j2)) OR (~GDPathMotion9090u90traversable9029090hII(this.jself, l90tx90j1, l90ty90j1))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90path := jm90findPath9049090hUUUU9090cNavigation(this.f90provider, (Math9090s90floorDiv9029090hII((l90x90j2 - this.f90originX), this.f90cellWidth) + 0.5E0), (Math9090s90floorDiv9029090hII((l90y90j2 - this.f90originY), this.f90cellHeight) + 0.5E0), (Math9090s90floorDiv9029090hII((l90tx90j1 - this.f90originX), this.f90cellWidth) + 0.5E0), (Math9090s90floorDiv9029090hII((l90ty90j1 - this.f90originY), this.f90cellHeight) + 0.5E0));
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(l90path) = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 3;
        WHILE (l90i < (jr90alen(l90path) - 3)) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hAI9090cArrayList(l90points, jr90putInt(jr90putInt(jr90newIntArray(2), 0, (this.f90originX + Math9090s90round9019090hF((l90path.a[l90i] * jr90d2f(jr90d(jr90d2f(this.f90cellWidth))))))), 1, (this.f90originY + Math9090s90round9019090hF((l90path.a[(l90i + 1)] * jr90d2f(jr90d(jr90d2f(this.f90cellHeight))))))));
            IF jr90exc # NIL THEN RETURN END;
            l90i := (l90i + 3);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hAI9090cArrayList(l90points, jr90putInt(jr90putInt(jr90newIntArray(2), 0, l90tx90j1), 1, l90ty90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90findRoute9059090pIIIIO90rV;
(*jparams GDPathMotion__m_step_13__pOJIIZDDZDDIII_rV GDGameLayer,_,_,_,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDPathMotionDesc) m90step90139090pOJIIZDDZDDIII90rV*(l90layer: Object; l90milliseconds: LONGINT; l90cellWidth: INTEGER; l90cellHeight: INTEGER; l90diagonal: BOOLEAN; l90speed: LONGREAL; l90acceleration: LONGREAL; l90rotate: BOOLEAN; l90rotationSpeed: LONGREAL; l90offset: LONGREAL; l90border: INTEGER; l90offsetX: INTEGER; l90offsetY: INTEGER);
  VAR
    l90route: Object;
    l90obj: Object;
    l90seconds: LONGREAL;
    l90limitSpeed: LONGREAL;
    l90remaining: LONGREAL;
    l90point: JIntArray;
    l90dx: LONGREAL;
    l90dy: LONGREAL;
    l90distance: LONGREAL;
    l90turn: LONGREAL;
    l90limit: LONGREAL;
  PROCEDURE ^ jif90N1069922(): INTEGER;
  PROCEDURE ^ jif90N107376(): LONGREAL;
  PROCEDURE jif90N1069922(): INTEGER;
  BEGIN
    IF l90diagonal THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N1069922;
  PROCEDURE jif90N107376(): LONGREAL;
  BEGIN
    IF (l90acceleration > jr90d(0.0D0)) THEN RETURN Math9090s90min9029090hDD(l90limitSpeed, (jgetf90speed9090cRoute(l90route) + (l90acceleration * l90seconds))) ELSE RETURN l90limitSpeed END;
  END jif90N107376;
BEGIN
        l90route := jm90get9019090hO9090cWeakHashMap(this.f90routes, l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90grids, l90layer)) THEN
            jm90put9029090hOAI9090cWeakHashMap(this.f90grids, l90layer, jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(6), 0, Math9090s90max9029090hII(1, l90cellWidth)), 1, Math9090s90max9029090hII(1, l90cellHeight)), 2, jif90N1069922()), 3, l90border), 4, l90offsetX), 5, l90offsetY));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90route = NIL) OR (l90milliseconds <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90obj := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
        IF jgetf90pending9090cRoute(l90route) THEN
            GDPathMotion9090u90plan9089090hOOIIZIII(this.jself, l90route, l90layer, Math9090s90max9029090hII(1, l90cellWidth), Math9090s90max9029090hII(1, l90cellHeight), l90diagonal, l90border, l90offsetX, l90offsetY);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90seconds := (jr90d(jr90d(l90milliseconds)) * 0.001D0);
        IF jr90exc # NIL THEN RETURN END;
        l90limitSpeed := jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cWeakHashMap(this.f90speedLimits, l90layer, l90speed));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90speed9090cRoute(l90route), jif90N107376());
        IF jr90exc # NIL THEN RETURN END;
        l90remaining := (jgetf90speed9090cRoute(l90route) * l90seconds);
        IF jr90exc # NIL THEN RETURN END;
        LOOP
            IF ~(((jgetf90next9090cRoute(l90route) < jm90size9009090h9090cArrayList(jgetf90points9090cRoute(l90route))) & (l90remaining > jr90d(0.0D0)))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90point := jr90toIntArray(jm90get9019090hI9090cArrayList(jgetf90points9090cRoute(l90route), jgetf90next9090cRoute(l90route)));
            IF jr90exc # NIL THEN RETURN END;
            l90dx := (jr90d(l90point.a[0]) - jgetf90x9090cRoute(l90route));
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (jr90d(l90point.a[1]) - jgetf90y9090cRoute(l90route));
            IF jr90exc # NIL THEN RETURN END;
            l90distance := Math9090s90hypot9029090hDD(l90dx, l90dy);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90distance > jr90d(0.0D0)) THEN
                jr90setget(jgetf90heading9090cRoute(l90route), Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90dy, l90dx)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90rotate & (l90distance > jr90d(0.0D0))) THEN
                l90turn := Math9090s90IEEEremainder9029090hDI(((jgetf90heading9090cRoute(l90route) + l90offset) - jgetf90angle9090cRoute(l90route)), 360);
                IF jr90exc # NIL THEN RETURN END;
                l90limit := (l90rotationSpeed * l90seconds);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90angle9090cRoute(l90route), (jgetf90angle9090cRoute(l90route) + Math9090s90max9029090hDD((-l90limit), Math9090s90min9029090hDD(l90turn, l90limit))));
                IF jr90exc # NIL THEN RETURN END;
                jm90setAngle9029090hIO9090cGDObject(l90obj, jr90i16(jr90l2i(Math9090s90round9019090hD(jgetf90angle9090cRoute(l90route)))), l90layer);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (l90distance <= l90remaining) THEN
                jr90setget(jgetf90x9090cRoute(l90route), l90point.a[0]);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90y9090cRoute(l90route), l90point.a[1]);
                IF jr90exc # NIL THEN RETURN END;
                l90remaining := (l90remaining - l90distance);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90next9090cRoute(l90route), jgetf90next9090cRoute(l90route) + 1);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90setget(jgetf90x9090cRoute(l90route), (jgetf90x9090cRoute(l90route) + ((l90dx * l90remaining) / l90distance)));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90y9090cRoute(l90route), (jgetf90y9090cRoute(l90route) + ((l90dy * l90remaining) / l90distance)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF (~jm90isEmpty9009090h9090cArrayList(jgetf90points9090cRoute(l90route))) THEN
            jm90setX9019090hI9090cGDObject(l90obj, jr90l2i(Math9090s90round9019090hD(jgetf90x9090cRoute(l90route))));
            IF jr90exc # NIL THEN RETURN END;
            jm90setY9019090hI9090cGDObject(l90obj, jr90l2i(Math9090s90round9019090hD(jgetf90y9090cRoute(l90route))));
            IF jr90exc # NIL THEN RETURN END;
            jm90updatePosition9009090h9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90next9090cRoute(l90route) >= jm90size9009090h9090cArrayList(jgetf90points9090cRoute(l90route))) THEN
            jm90remove9019090hO9090cWeakHashMap(this.f90routes, l90layer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90step90139090pOJIIZDDZDDIII90rV;

(*jinterface Navigation*)
(*jouter Navigation GDPathMotion static*)
(*jabstract Navigation m_findPath_4__pFFFF_rAF*)
VAR
  Navigation9090sinit: BOOLEAN;
PROCEDURE Navigation9090clinit*();
BEGIN
    IF Navigation9090sinit THEN RETURN END;
    Navigation9090sinit := TRUE;
END Navigation9090clinit;

(*jinterface NavigationFactory*)
(*jouter NavigationFactory GDPathMotion static*)
(*jabstract NavigationFactory m_bake_3__pTII_rO*)
VAR
  NavigationFactory9090sinit: BOOLEAN;
PROCEDURE NavigationFactory9090clinit*();
BEGIN
    IF NavigationFactory9090sinit THEN RETURN END;
    NavigationFactory9090sinit := TRUE;
END NavigationFactory9090clinit;

(*jclass GDPathMotion_Obstacle extends Object*)
(*jouter GDPathMotion_Obstacle GDPathMotion static*)
TYPE
  GDPathMotion90Obstacle* = POINTER TO GDPathMotion90ObstacleDesc;
  GDPathMotion90ObstacleDesc* = RECORD (ObjectDesc)
    f90objects*: Object;
    f90cost*: LONGREAL;
  END;
VAR
  GDPathMotion90Obstacle9090sinit: BOOLEAN;
PROCEDURE GDPathMotion90Obstacle9090clinit*();
BEGIN
    IF GDPathMotion90Obstacle9090sinit THEN RETURN END;
    GDPathMotion90Obstacle9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPathMotion90Obstacle9090clinit;
PROCEDURE GDPathMotion90Obstacle9090initFields*(this: GDPathMotion90Obstacle);
BEGIN
END GDPathMotion90Obstacle9090initFields;
PROCEDURE GDPathMotion90Obstacle9090init9029090pOD*(this: GDPathMotion90Obstacle; l90objects: Object; l90cost: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPathMotion90Obstacle9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90objects := l90objects;
            this.f90cost := l90cost;
END GDPathMotion90Obstacle9090init9029090pOD;
PROCEDURE GDPathMotion90Obstacle9090new9029090pOD*(l90objects: Object; l90cost: LONGREAL): Object;
  VAR this: GDPathMotion90Obstacle;
BEGIN
    GDPathMotion90Obstacle9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPathMotion90Obstacle9090init9029090pOD(this, l90objects, l90cost);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPathMotion90Obstacle9090new9029090pOD;

(*jclass GDPathMotion_Node extends Object implements Comparable*)
(*jouter GDPathMotion_Node GDPathMotion static*)
TYPE
  GDPathMotion90Node* = POINTER TO GDPathMotion90NodeDesc;
  GDPathMotion90NodeDesc* = RECORD (ObjectDesc)
    f90id*: INTEGER;
    f90score*: LONGREAL;
  END;
VAR
  GDPathMotion90Node9090sinit: BOOLEAN;
PROCEDURE GDPathMotion90Node9090clinit*();
BEGIN
    IF GDPathMotion90Node9090sinit THEN RETURN END;
    GDPathMotion90Node9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPathMotion90Node9090clinit;
PROCEDURE GDPathMotion90Node9090initFields*(this: GDPathMotion90Node);
BEGIN
END GDPathMotion90Node9090initFields;
PROCEDURE GDPathMotion90Node9090init9029090pID*(this: GDPathMotion90Node; l90id: INTEGER; l90score: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPathMotion90Node9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90id := l90id;
            this.f90score := l90score;
END GDPathMotion90Node9090init9029090pID;
PROCEDURE GDPathMotion90Node9090new9029090pID*(l90id: INTEGER; l90score: LONGREAL): Object;
  VAR this: GDPathMotion90Node;
BEGIN
    GDPathMotion90Node9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPathMotion90Node9090init9029090pID(this, l90id, l90score);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPathMotion90Node9090new9029090pID;
(*jparams GDPathMotion_Node__m_compareTo_1__pO_rI GDPathMotion_Node*)
PROCEDURE (VAR this: GDPathMotion90NodeDesc) m90compareTo9019090pO90rI*(l90other: Object): INTEGER;
BEGIN
            RETURN Double9090s90compare9029090hDD(this.f90score, jgetf90score9090cGDPathMotion90Node(l90other));
    RETURN 0;
END m90compareTo9019090pO90rI;

(*jclass Route extends Object*)
(*jouter Route GDPathMotion static*)
TYPE
  Route* = POINTER TO RouteDesc;
  RouteDesc* = RECORD (ObjectDesc)
    f90points*: Object;
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90speed*: LONGREAL;
    f90angle*: LONGREAL;
    f90heading*: LONGREAL;
    f90targetX*: INTEGER;
    f90targetY*: INTEGER;
    f90next*: INTEGER;
    f90pending*: BOOLEAN;
    f90failedRefresh*: BOOLEAN;
  END;
VAR
  Route9090sinit: BOOLEAN;
PROCEDURE Route9090clinit*();
BEGIN
    IF Route9090sinit THEN RETURN END;
    Route9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Route9090clinit;
PROCEDURE Route9090initFields*(this: Route);
BEGIN
    this.f90points := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pending := TRUE;
END Route9090initFields;
PROCEDURE Route9090init9039090pOII*(this: Route; l90anyType: Object; l90x90j2: INTEGER; l90y90j2: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Route9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90x := jr90d(jm90X9009090h9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jr90d(jm90Y9009090h9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN END;
            this.f90angle := jr90d(jm90Angle9009090h9090cGDObject(l90anyType));
            IF jr90exc # NIL THEN RETURN END;
            this.f90targetX := l90x90j2;
            this.f90targetY := l90y90j2;
END Route9090init9039090pOII;
PROCEDURE Route9090new9039090pOII*(l90anyType: Object; l90x90j2: INTEGER; l90y90j2: INTEGER): Object;
  VAR this: Route;
BEGIN
    Route9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Route9090init9039090pOII(this, l90anyType, l90x90j2, l90y90j2);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Route9090new9039090pOII;

(*jclass GDPathMotion_1 extends Navigation*)
(*jouter GDPathMotion_1 GDPathMotion inner*)
TYPE
  GDPathMotion901* = POINTER TO GDPathMotion901Desc;
  GDPathMotion901Desc* = RECORD (NavigationDesc)
    f90jouter90GDPathMotion901*: Object;
  END;
VAR
  GDPathMotion9019090sinit: BOOLEAN;
PROCEDURE GDPathMotion9019090clinit*(); BEGIN END GDPathMotion9019090clinit;
PROCEDURE GDPathMotion9019090initFields*(this: GDPathMotion901);
BEGIN
END GDPathMotion9019090initFields;
PROCEDURE GDPathMotion9019090anew*(l90jouter: Object): Object;
  VAR this: GDPathMotion901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDPathMotion901 := l90jouter;
    Navigation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDPathMotion9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPathMotion9019090anew;
PROCEDURE (VAR this: GDPathMotion901Desc) m90findPath9049090pFFFF90rAF*(l90x90j1: REAL; l90y90j1: REAL; l90tx: REAL; l90ty: REAL): JFloatArray;
BEGIN
            RETURN jr90newFloatArray(0);
    RETURN NIL;
END m90findPath9049090pFFFF90rAF;

(*jclass GDPathMotion_2 extends NavigationFactory*)
(*jouter GDPathMotion_2 GDPathMotion inner*)
TYPE
  GDPathMotion902* = POINTER TO GDPathMotion902Desc;
  GDPathMotion902Desc* = RECORD (NavigationFactoryDesc)
    f90jouter90GDPathMotion902*: Object;
  END;
VAR
  GDPathMotion9029090sinit: BOOLEAN;
PROCEDURE GDPathMotion9029090clinit*(); BEGIN END GDPathMotion9029090clinit;
PROCEDURE GDPathMotion9029090initFields*(this: GDPathMotion902);
BEGIN
END GDPathMotion9029090initFields;
PROCEDURE GDPathMotion9029090anew*(l90jouter: Object): Object;
  VAR this: GDPathMotion902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDPathMotion902 := l90jouter;
    NavigationFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDPathMotion9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPathMotion9029090anew;
(*jparams GDPathMotion_2__m_bake_3__pTII_rO String,_,_*)
PROCEDURE (VAR this: GDPathMotion902Desc) m90bake9039090pTII90rO*(l90cells: Object; l90columns: INTEGER; l90rows: INTEGER): Object;
BEGIN
            RETURN GDPathMotion9090sget90GRID();
    RETURN NIL;
END m90bake9039090pTII90rO;


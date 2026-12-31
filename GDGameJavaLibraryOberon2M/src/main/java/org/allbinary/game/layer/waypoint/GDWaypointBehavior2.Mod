(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.waypoint*)

(*jclass GDWaypointBehavior2 extends GDWaypointBehavior*)
TYPE
  GDWaypointBehavior2* = POINTER TO GDWaypointBehavior2Desc;
  GDWaypointBehavior2Desc* = RECORD (GDWaypointBehaviorDesc)
    f90unitWaypointStrings*: Object;
    f90layerDistanceUtil*: Object;
    f90pathFindingThreadPool*: Object;
    f90targetWithoutSensors*: BOOLEAN;
    f90sensorRange*: INTEGER;
    f90closeRange*: INTEGER;
    f90progressTimeDelayHelper*: Object;
    f90nextUnvisitedPathGeographicMapCellPositionP*: Object;
    f90afterNextUnvisitedPathGeographicMapCellPosition*: Object;
    f90wanderPathsList*: Object;
    f90waypointPathRunnable*: Object;
    f90waitingOnTargetPath*: BOOLEAN;
    f90waitingOnWaypointPath*: BOOLEAN;
    f90targetWithoutCachedPathLayerInterface*: Object;
    f90buildingSteeringVisitor*: Object;
  END;
VAR
  GDWaypointBehavior29090sinit: BOOLEAN;
  GDWaypointBehavior29090sv90TARGET90DISTANCE*: Object;
  GDWaypointBehavior29090sv90TARGET90LAYER*: Object;
  GDWaypointBehavior29090sv90runningWaypointPathList*: Object;
PROCEDURE GDWaypointBehavior29090sget90TARGET90DISTANCE*(): Object; BEGIN GDWaypointBehavior29090clinit(); RETURN GDWaypointBehavior29090sv90TARGET90DISTANCE END GDWaypointBehavior29090sget90TARGET90DISTANCE;
PROCEDURE GDWaypointBehavior29090sset90TARGET90DISTANCE*(v: Object): Object; BEGIN GDWaypointBehavior29090clinit(); GDWaypointBehavior29090sv90TARGET90DISTANCE := v; RETURN v END GDWaypointBehavior29090sset90TARGET90DISTANCE;
PROCEDURE GDWaypointBehavior29090sget90TARGET90LAYER*(): Object; BEGIN GDWaypointBehavior29090clinit(); RETURN GDWaypointBehavior29090sv90TARGET90LAYER END GDWaypointBehavior29090sget90TARGET90LAYER;
PROCEDURE GDWaypointBehavior29090sset90TARGET90LAYER*(v: Object): Object; BEGIN GDWaypointBehavior29090clinit(); GDWaypointBehavior29090sv90TARGET90LAYER := v; RETURN v END GDWaypointBehavior29090sset90TARGET90LAYER;
PROCEDURE GDWaypointBehavior29090sget90runningWaypointPathList*(): Object; BEGIN GDWaypointBehavior29090clinit(); RETURN GDWaypointBehavior29090sv90runningWaypointPathList END GDWaypointBehavior29090sget90runningWaypointPathList;
PROCEDURE GDWaypointBehavior29090sset90runningWaypointPathList*(v: Object): Object; BEGIN GDWaypointBehavior29090clinit(); GDWaypointBehavior29090sv90runningWaypointPathList := v; RETURN v END GDWaypointBehavior29090sset90runningWaypointPathList;
PROCEDURE GDWaypointBehavior29090clinit*();
BEGIN
    IF GDWaypointBehavior29090sinit THEN RETURN END;
    GDWaypointBehavior29090sinit := TRUE;
    GDWaypointBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDWaypointBehavior29090sv90TARGET90DISTANCE := jr90str("Target Distance");
    IF jr90exc # NIL THEN RETURN END;
    GDWaypointBehavior29090sv90TARGET90LAYER := jr90str("Target Layer");
    IF jr90exc # NIL THEN RETURN END;
    GDWaypointBehavior29090sv90runningWaypointPathList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior29090clinit;
PROCEDURE GDWaypointBehavior29090initFields*(this: GDWaypointBehavior2);
BEGIN
    this.f90unitWaypointStrings := UnitWaypointStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layerDistanceUtil := LayerDistanceUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pathFindingThreadPool := PathFindingThreadPool9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90targetWithoutSensors := TRUE;
    this.f90sensorRange := 0;
    this.f90closeRange := 0;
    this.f90nextUnvisitedPathGeographicMapCellPositionP := SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
    IF jr90exc # NIL THEN RETURN END;
    this.f90afterNextUnvisitedPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
    IF jr90exc # NIL THEN RETURN END;
    this.f90targetWithoutCachedPathLayerInterface := CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90buildingSteeringVisitor := GDWaypointBehavior290BuildingSteeringVisitor9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior29090initFields;
PROCEDURE GDWaypointBehavior29090init9029090pOO*(this: GDWaypointBehavior2; l90ownerAdvancedRTSGameLayer: Object; l90fakeWaypoint: Object);
BEGIN
        GDWaypointBehavior9090init9029090hOO(this, l90ownerAdvancedRTSGameLayer, l90fakeWaypoint);
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90progressTimeDelayHelper := TimeDelayHelper9090new9019090hI(5000);
        IF jr90exc # NIL THEN RETURN END;
        this.f90wanderPathsList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90waypointPathRunnable := WaypointPathRunnable9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior29090init9029090pOO;
PROCEDURE GDWaypointBehavior29090new9029090pOO*(l90ownerAdvancedRTSGameLayer: Object; l90fakeWaypoint: Object): Object;
  VAR this: GDWaypointBehavior2;
BEGIN
    GDWaypointBehavior29090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWaypointBehavior29090init9029090pOO(this, l90ownerAdvancedRTSGameLayer, l90fakeWaypoint);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWaypointBehavior29090new9029090pOO;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90initRange9019090pI90rV*(l90weaponRange: INTEGER);
BEGIN
        GDWaypointBehavior29090super90initRange9019090hI(this.jself, l90weaponRange);
        IF jr90exc # NIL THEN RETURN END;
        this.f90closeRange := l90weaponRange;
        this.f90sensorRange := (l90weaponRange * 4);
        IF jr90exc # NIL THEN RETURN END;
        jm90initRange9039090hOII(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.f90closeRange, this.f90sensorRange);
        IF jr90exc # NIL THEN RETURN END;
END m90initRange9019090pI90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90isRunning9009090p90rZ*(): BOOLEAN;
BEGIN
        IF jm90isRunning9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isRunning9009090p90rZ;
(*jparams GDWaypointBehavior2__m_processTick_1__pO_rV AllBinaryLayerManager*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90processTick9019090pO90rV*(l90allBinaryLayerManager: Object);
BEGIN
        IF (this.f90waypointPathsListP = GDWaypointBehavior9090sget90DEFAULT()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) & (jm90getTotalVisited9009090h9090cGeographicMapCellHistory(GDWaypointBehavior29090u90getCurrentGeographicMapCellHistory9009090h(this.jself)) > jm90getTotalNotVisited9009090h9090cGeographicMapCellHistory(GDWaypointBehavior29090u90getCurrentGeographicMapCellHistory9009090h(this.jself)))) THEN
            GDWaypointBehavior29090u90updatePathOnTargetMove9019090hT(this.jself, jgetf90VISITED90MOST90OF90THE90PATH9090cUnitWaypointStrings(this.f90unitWaypointStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isRunning9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable) THEN
            IF (this.f90waypointPathsListP # GDWaypointBehavior29090sget90runningWaypointPathList()) THEN
                jm90setRunning9019090hZ9090cWaypointPathRunnableBase(this.f90waypointPathRunnable, FALSE);
                IF jr90exc # NIL THEN RETURN END;
                IF this.f90waitingOnTargetPath THEN
                    GDWaypointBehavior29090u90setTargetPath9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF this.f90waitingOnWaypointPath THEN
                    GDWaypointBehavior29090u90setWaypointPath9019090hO(this.jself, jm90getTargetLayer9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jr90throw(Exception9090new9019090hT(jr90str("Should not happen")));
                    IF jr90exc # NIL THEN RETURN END;
                END;
            ELSE
                GDWaypointBehavior29090u90updatePathOnTargetMove9019090hT(this.jself, jgetf90RETURNING90AS90WAYPOINT90PATH90LIST9090cUnitWaypointStrings(this.f90unitWaypointStrings));
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90processTargetList9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isRunning9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable)) THEN
            GDWaypointBehavior29090u90processWaypoint9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isRunning9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable)) THEN
            GDWaypointBehavior29090u90processTargeting9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isRunning9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable)) THEN
            GDWaypointBehavior29090u90teleportIfNoProgress9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90processTick9019090pO90rV;
(*jparams GDWaypointBehavior2__m_onEnemyMovement_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90onEnemyMovement9019090pO90rV*(l90layerInterface: Object);
  VAR
    l90anotherTargetDistance: INTEGER;
BEGIN
        l90anotherTargetDistance := jm90getDistance9029090hOO9090cLayerDistanceUtil(this.f90layerDistanceUtil, jcast90CollidableDestroyableDamageableLayer(this.f90associatedAdvancedRTSGameLayer), jcast90CollidableDestroyableDamageableLayer(l90layerInterface));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90layerInterface = this.f90currentTargetLayerInterfaceP) THEN
            GDWaypointBehavior29090u90setCurrentTargetDistance9019090hI(this.jself, l90anotherTargetDistance);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDWaypointBehavior29090u90processPossibleTarget9029090hOI(this.jself, l90layerInterface, l90anotherTargetDistance);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90onEnemyMovement9019090pO90rV;
(*jparams GDWaypointBehavior2__m_processPossibleTarget_2__pOI_rV PathFindingLayerInterface,_*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90processPossibleTarget9029090pOI90rV*(l90layerInterface: Object; l90anotherTargetDistance: INTEGER);
  VAR
    l90isShorterThanCurrentTargetDistance: BOOLEAN;
    l90isCurrentTargetDestroyed: BOOLEAN;
BEGIN
        l90isShorterThanCurrentTargetDistance := (GDWaypointBehavior29090u90getCurrentTargetDistance9009090h(this.jself) > l90anotherTargetDistance);
        IF jr90exc # NIL THEN RETURN END;
        l90isCurrentTargetDestroyed := ((this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) & jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP));
        IF jr90exc # NIL THEN RETURN END;
        jm90processPossibleTarget9069090hOOOIZZ(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself, l90layerInterface, l90anotherTargetDistance, l90isShorterThanCurrentTargetDistance, l90isCurrentTargetDestroyed);
        IF jr90exc # NIL THEN RETURN END;
        IF ((GDWaypointBehavior29090u90isWaypointListEmptyOrOnlyTargets9009090h(this.jself) & GDWaypointBehavior29090u90isInSensorRange9029090hOI(this.jself, jcast90CollidableDestroyableDamageableLayer(l90layerInterface), l90anotherTargetDistance)) & ((l90isShorterThanCurrentTargetDistance OR l90isCurrentTargetDestroyed))) THEN
            jm90processSetTarget9049090hOOOI(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself, l90layerInterface, l90anotherTargetDistance);
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90setTargetWithDistance9029090hOI(this.jself, l90layerInterface, l90anotherTargetDistance);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (GDWaypointBehavior29090u90isCloseRange9029090hOI(this.jself, jcast90CollidableDestroyableDamageableLayer(l90layerInterface), l90anotherTargetDistance) & ((l90isShorterThanCurrentTargetDistance OR l90isCurrentTargetDestroyed))) THEN
            jm90processPossibleTargetCloser9049090hOOOI(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself, l90layerInterface, l90anotherTargetDistance);
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90setTargetWithDistance9029090hOI(this.jself, l90layerInterface, l90anotherTargetDistance);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90processPossibleTarget9029090pOI90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90teleportIfNoProgress9009090p90rV*();
  VAR
    l90geographicMapCellPosition: Object;
BEGIN
        IF GDWaypointBehavior29090u90isTrackingWaypoint9009090h(this.jself) THEN
            IF (jm90isTimeTNT9009090h9090cTimeDelayHelper(this.f90progressTimeDelayHelper) & (this.f90nextUnvisitedPathGeographicMapCellPositionP # SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION())) THEN
                jm90teleportTo9019090hO9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, this.f90nextUnvisitedPathGeographicMapCellPositionP);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isTimeTNT9009090h9090cTimeDelayHelper(GDWaypointBehavior29090u90getCompleteTimeDelayHelper9009090h(this.jself)) THEN
                l90geographicMapCellPosition := jcast90GeographicMapCellPosition(jm90get9019090hI9090cBasicArrayList(jm90getTracked9009090h9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP), (jm90getSize9009090h9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP) - 1)));
                IF jr90exc # NIL THEN RETURN END;
                jm90teleportTo9019090hO9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, l90geographicMapCellPosition);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90teleportIfNoProgress9009090p90rV;
(*jparams GDWaypointBehavior2__m_updatePathOnTargetMove_1__pT_rV String*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90updatePathOnTargetMove9019090pT90rV*(l90reason: Object);
  VAR
    l90currentTargetLayerInterface: Object;
    l90geographicMapCellPosition: Object;
BEGIN
        l90currentTargetLayerInterface := this.f90currentTargetLayerInterfaceP;
        IF (l90currentTargetLayerInterface # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) THEN
            l90geographicMapCellPosition := jm90getCurrentGeographicMapCellPosition9009090h9090cPathFindingLayerInterface((jcast90PathFindingLayerInterface(l90currentTargetLayerInterface)));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90geographicMapCellPosition = SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90currentTargetGeographicMapCellPosition # l90geographicMapCellPosition) THEN
                jm90targetMovedSoRetarget9019090hO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior29090u90setWaypointPathsList9019090hO(this.jself, GDWaypointBehavior9090sget90DEFAULT());
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior29090u90setTarget9019090hO(this.jself, jcast90PathFindingLayerInterface(l90currentTargetLayerInterface));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90throw(RuntimeException9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updatePathOnTargetMove9019090pT90rV;
(*jparams GDWaypointBehavior2__m_setTarget_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90setTarget9019090pO90rV*(l90layerInterface: Object);
  VAR
    l90anotherTargetDistance: INTEGER;
BEGIN
        l90anotherTargetDistance := jm90getDistance9029090hOO9090cLayerDistanceUtil(this.f90layerDistanceUtil, jcast90AllBinaryLayer(this.f90associatedAdvancedRTSGameLayer), jcast90AllBinaryLayer(l90layerInterface));
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setTargetWithDistance9029090hOI(this.jself, l90layerInterface, l90anotherTargetDistance);
        IF jr90exc # NIL THEN RETURN END;
END m90setTarget9019090pO90rV;
(*jparams GDWaypointBehavior2__m_setTargetWithDistance_2__pOI_rV PathFindingLayerInterface,_*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90setTargetWithDistance9029090pOI90rV*(l90layerInterface: Object; l90anotherTargetDistance: INTEGER);
  VAR
    l90geographicMapCellPosition: Object;
    l90pathFindingLayerInterface: Object;
    l90waypoint: Object;
    l90list: Object;
BEGIN
        jm90setTarget9049090hOOOI(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself, l90layerInterface, l90anotherTargetDistance);
        IF jr90exc # NIL THEN RETURN END;
        jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90TARGET9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        jm90setLoad9019090hI9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, 0);
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setCurrentTargetDistance9019090hI(this.jself, l90anotherTargetDistance);
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setCurrentTargetLayerInterface9019090hO(this.jself, jcast90CollidableDestroyableDamageableLayer(l90layerInterface));
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setTrackingWaypoint9019090hZ(this.jself, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(this.f90targetListP);
        IF jr90exc # NIL THEN RETURN END;
        IF ((~GDWaypointBehavior29090u90isCloseRange9029090hOI(this.jself, jcast90CollidableDestroyableDamageableLayer(l90layerInterface), l90anotherTargetDistance)) & GDWaypointBehavior29090u90canInsertWaypoint9029090hIO(this.jself, 0, this.f90currentTargetLayerInterfaceP)) THEN
            l90geographicMapCellPosition := jm90getCurrentGeographicMapCellPosition9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90geographicMapCellPosition = SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90pathFindingLayerInterface := (jcast90PathFindingLayerInterface(this.f90currentTargetLayerInterfaceP));
            IF jr90exc # NIL THEN RETURN END;
            l90waypoint := jm90getWaypoint9009090h(jm90getWaypointBehavior9009090h9090cPathFindingLayerInterface(l90pathFindingLayerInterface));
            IF jr90exc # NIL THEN RETURN END;
            l90list := jm90getPathsListFromCacheOnly9019090hO9090cWaypointBase(l90waypoint, l90geographicMapCellPosition);
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90setWaypointPathsList9019090hO(this.jself, l90list);
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90waypointPathsListP = jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h())) THEN
                this.f90targetWithoutCachedPathLayerInterface := this.f90currentTargetLayerInterfaceP;
            ELSIF (jm90size9009090h9090cBasicArrayList(this.f90waypointPathsListP) # 0) THEN
                GDWaypointBehavior29090u90setTargetPath9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setTargetWithDistance9029090pOI90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90setTargetPath9009090p90rV*();
BEGIN
        IF (this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) THEN
            IF jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP) THEN
                jm90setTargetPath9019090hO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90KILL9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90ORANGE9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior29090u90clearTarget9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90currentTargetLayerInterfaceP = jm90getTargetLayer9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable)) THEN
                jm90setTargetPathIgnoreNewPath9029090hOO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself);
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior29090u90insertWaypoint9029090hIO(this.jself, 0, this.f90currentTargetLayerInterfaceP);
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior29090u90setRandomGeographicMapCellHistory9019090hO(this.jself, this.f90waypointPathsListP);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setTargetPath9009090p90rV;
(*jparams GDWaypointBehavior2__m_setGeographicMapCellHistoryPath_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90setGeographicMapCellHistoryPath9019090pO90rV*(l90geographicMapCellPositionBasicArrayList: Object);
BEGIN
        GDWaypointBehavior29090u90setCurrentPathGeographicMapCellPosition9019090hO(this.jself, SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION());
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setNextUnvisitedPathGeographicMapCellPosition9019090hO(this.jself, SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION());
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090super90setGeographicMapCellHistoryPath9019090hO(this.jself, l90geographicMapCellPositionBasicArrayList);
        IF jr90exc # NIL THEN RETURN END;
END m90setGeographicMapCellHistoryPath9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90processWaypoint9009090p90rV*();
  VAR
    l90size: INTEGER;
    l90targetLayer: Object;
    l90geographicMapCellPosition: Object;
    l90list: Object;
    l90oldWaypointLayer: Object;
BEGIN
        l90size := jm90size9009090h9090cBasicArrayList(this.f90targetListP);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90size > 0) THEN
            l90targetLayer := jcast90PathFindingLayerInterface(jm90get9019090hI9090cBasicArrayList(this.f90targetListP, 0));
            IF jr90exc # NIL THEN RETURN END;
            jm90processWaypoint9049090hOOOI(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself, l90targetLayer, l90size);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cPathFindingLayerInterface(l90targetLayer) THEN
                jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90WAYPOINT90DESTROYED90SHORT9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90YELLOW9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior29090u90removeWaypoint9029090hOT(this.jself, l90targetLayer, jgetf90WAYPOINT90DESTROYED9090cUnitWaypointStrings(this.f90unitWaypointStrings));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90geographicMapCellPosition := jm90getCurrentGeographicMapCellPosition9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90geographicMapCellPosition = SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
                    RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF GDWaypointBehavior29090u90isTrackingWaypoint9009090h(this.jself) THEN
                    jm90processWaypointTracked9029090hOO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself);
                    IF jr90exc # NIL THEN RETURN END;
                    IF GDWaypointBehavior29090u90visitIfAtMidPoint9019090hO(this.jself, l90geographicMapCellPosition) THEN
                        jm90processWaypointTrackedVisit9029090hOO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90geographicMapCellPosition);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    IF (jm90isAllVisited29009090h9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP) & (this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h())) THEN
                        l90oldWaypointLayer := jcast90PathFindingLayerInterface(this.f90currentTargetLayerInterfaceP);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90visit9019090hO(jm90getWaypoint9009090h(jm90getWaypointBehavior9009090h9090cPathFindingLayerInterface(l90oldWaypointLayer)), this.f90associatedAdvancedRTSGameLayer);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90ALL90VISITED90SHORT9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
                        IF jr90exc # NIL THEN RETURN END;
                        GDWaypointBehavior29090u90updatePathOnTargetMove9019090hT(this.jself, jgetf9090ALL90VISITED90SHORT9090cUnitWaypointStrings(this.f90unitWaypointStrings));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF ((this.f90currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) OR this.f90waypointOverridesAttacking) THEN
                    l90list := jm90getPathsListFromCacheOnly9019090hO(jm90getWaypoint9009090h(jm90getWaypointBehavior9009090h9090cPathFindingLayerInterface(l90targetLayer)), l90geographicMapCellPosition);
                    IF jr90exc # NIL THEN RETURN END;
                    GDWaypointBehavior29090u90setWaypointPathsList9019090hO(this.jself, l90list);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (this.f90waypointPathsListP = jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h())) THEN
                        this.f90waitingOnWaypointPath := TRUE;
                        jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90THINKING9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
                        IF jr90exc # NIL THEN RETURN END;
                        GDWaypointBehavior29090u90runWaypointPathTask9019090hO(this.jself, l90targetLayer);
                        IF jr90exc # NIL THEN RETURN END;
                        RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    GDWaypointBehavior29090u90setWaypointPath9019090hO(this.jself, l90targetLayer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90processWaypoint9009090p90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90wander9009090p90rV*();
BEGIN
        IF jm90isAllVisited29009090h9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP) THEN
            jm90wander9019090hO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90WANDERING9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cBasicArrayList(this.f90wanderPathsList);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hU9090cBasicArrayList(this.f90wanderPathsList, jm90getSurroundingGeographicMapCellPositionList9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer));
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90setRandomGeographicMapCellHistory9019090hO(this.jself, this.f90wanderPathsList);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90visitIfAtMidPoint9019090hO(this.jself, GDWaypointBehavior29090u90getCurrentPathGeographicMapCellPosition9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90updateCurrentPathGeographicMapCellPosition9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90trackTo9019090hT9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, jgetf90NEXT90PATH90NODE9090cUnitWaypointStrings(this.f90unitWaypointStrings));
        IF jr90exc # NIL THEN RETURN END;
END m90wander9009090p90rV;
(*jparams GDWaypointBehavior2__m_visitIfAtMidPoint_1__pO_rZ GeographicMapCellPosition*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90visitIfAtMidPoint9019090pO90rZ*(l90geographicMapCellPosition: Object): BOOLEAN;
  VAR
    l90unitLayer: Object;
    l90point: Object;
    l90afterNextPoint: Object;
    l90beyondMidPoint: BOOLEAN;
BEGIN
        l90unitLayer := jcast90CollidableDestroyableDamageableLayer(this.f90associatedAdvancedRTSGameLayer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((l90geographicMapCellPosition # SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) & (this.f90nextUnvisitedPathGeographicMapCellPositionP = l90geographicMapCellPosition)) THEN
            l90point := jm90getMidPoint9009090h9090cGeographicMapCellPosition(l90geographicMapCellPosition);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90afterNextPoint := jm90getMidPoint9009090h9090cGeographicMapCellPosition(this.f90afterNextUnvisitedPathGeographicMapCellPosition);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90beyondMidPoint := TRUE;
            IF (jm90getColumn9009090h9090cGeographicMapCellPosition(l90geographicMapCellPosition) = jm90getColumn9009090h9090cGeographicMapCellPosition(this.f90afterNextUnvisitedPathGeographicMapCellPosition)) THEN
            ELSIF (jm90getX9009090h9090cGPoint(l90point) < jm90getX9009090h9090cGPoint(l90afterNextPoint)) THEN
                IF ((jm90getXP9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer) + jm90getHalfWidth9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer)) < jm90getX9009090h9090cGPoint(l90point)) THEN
                    l90beyondMidPoint := FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                IF ((jm90getXP9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer) + jm90getHalfWidth9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer)) > jm90getX9009090h9090cGPoint(l90point)) THEN
                    l90beyondMidPoint := FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90getRow9009090h9090cGeographicMapCellPosition(l90geographicMapCellPosition) = jm90getRow9009090h9090cGeographicMapCellPosition(this.f90afterNextUnvisitedPathGeographicMapCellPosition)) THEN
            ELSIF (jm90getY9009090h9090cGPoint(l90point) < jm90getY9009090h9090cGPoint(l90afterNextPoint)) THEN
                IF ((jm90getYP9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer) + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer)) < jm90getY9009090h9090cGPoint(l90point)) THEN
                    l90beyondMidPoint := FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                IF ((jm90getYP9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer) + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(l90unitLayer)) > jm90getY9009090h9090cGPoint(l90point)) THEN
                    l90beyondMidPoint := FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF l90beyondMidPoint THEN
                RETURN jm90visit9019090hO9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP, l90geographicMapCellPosition);
            END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90visitIfAtMidPoint9019090pO90rZ;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90processTargetList9009090p90rV*();
  VAR
    l90layerInterface: Object;
    l90index: INTEGER;
BEGIN
        l90index := (jm90size9009090h9090cBasicArrayList(GDWaypointBehavior29090u90getPossibleTargetList9009090h(this.jself)) - 1);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90index >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            l90layerInterface := jcast90PathFindingLayerInterface(jm90get9019090hI9090cBasicArrayList(GDWaypointBehavior29090u90getPossibleTargetList9009090h(this.jself), l90index));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cPathFindingLayerInterface(l90layerInterface) THEN
                jm90remove9019090hO9090cBasicArrayList(GDWaypointBehavior29090u90getPossibleTargetList9009090h(this.jself), l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                GDWaypointBehavior29090u90onEnemyMovement9019090hO(this.jself, l90layerInterface);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90targetWithoutCachedPathLayerInterface # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) THEN
            this.f90waitingOnTargetPath := TRUE;
            jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90THINKING90ABOUT90TARGET9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90runWaypointPathTask9019090hO(this.jself, jcast90PathFindingLayerInterface(this.f90currentTargetLayerInterfaceP));
            IF jr90exc # NIL THEN RETURN END;
            this.f90targetWithoutCachedPathLayerInterface := CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(GDWaypointBehavior29090u90getPossibleTargetList9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
END m90processTargetList9009090p90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90processTargeting9009090p90rV*();
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90associatedAdvancedRTSGameLayer2: Object;
    l90point: Object;
    l90geographicMapCompositeInterface: Object;
    l90geographicMapInterface: Object;
    l90tiledLayer: Object;
BEGIN
        IF ((this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) & (((GDWaypointBehavior29090u90isInSensorRange9029090hOI(this.jself, this.f90currentTargetLayerInterfaceP, GDWaypointBehavior29090u90getCurrentTargetDistance9009090h(this.jself)) OR GDWaypointBehavior29090u90isTrackingWaypoint9009090h(this.jself)) OR this.f90targetWithoutSensors))) THEN
            IF jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP) THEN
                jm90targetDestroyed9019090hO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90KILL9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90ORANGE9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior29090u90clearTarget9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90dx := 0;
            l90dy := 0;
            l90associatedAdvancedRTSGameLayer2 := jcast90CollidableDestroyableDamageableLayer(this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
            IF GDWaypointBehavior29090u90isTrackingWaypoint9009090h(this.jself) THEN
                GDWaypointBehavior29090u90updateCurrentPathGeographicMapCellPosition9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
                l90point := jm90getMidPoint9009090h9090cGeographicMapCellPosition(this.f90nextUnvisitedPathGeographicMapCellPositionP);
                IF jr90exc # NIL THEN RETURN END;
                l90geographicMapCompositeInterface := jcast90GeographicMapCompositeInterface(jgetf90allBinaryGameLayerManagerP9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2));
                IF jr90exc # NIL THEN RETURN END;
                l90geographicMapInterface := jr90elemObjArray(jm90getGeographicMapInterface9009090h9090cGeographicMapCompositeInterface(l90geographicMapCompositeInterface), 0);
                IF jr90exc # NIL THEN RETURN END;
                l90tiledLayer := jm90getAllBinaryTiledLayer9009090h9090cBasicGeographicMap(l90geographicMapInterface);
                IF jr90exc # NIL THEN RETURN END;
                l90dx := (((jm90getXP9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2) + jm90getHalfWidth9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2)) - jm90getX9009090h9090cGPoint(l90point)) + jm90getXP9009090h9090cAllBinaryTiledLayer(l90tiledLayer));
                IF jr90exc # NIL THEN RETURN END;
                l90dy := (((jm90getYP9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2) + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2)) - jm90getY9009090h9090cGPoint(l90point)) + jm90getYP9009090h9090cAllBinaryTiledLayer(l90tiledLayer));
                IF jr90exc # NIL THEN RETURN END;
                jm90processTargeting9039090hOII(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90dx, l90dy);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90processTargetingNonWayPoint9039090hOII(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90dx, l90dy);
                IF jr90exc # NIL THEN RETURN END;
                l90dx := (((jm90getXP9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2) + jm90getHalfWidth9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2))) - ((jm90getXP9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP) + jm90getHalfWidth9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP))));
                IF jr90exc # NIL THEN RETURN END;
                l90dy := (((jm90getYP9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2) + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(l90associatedAdvancedRTSGameLayer2))) - ((jm90getYP9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP) + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP))));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90trackToDXY9029090hII9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, l90dx, l90dy);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            IF jm90isShowMoreCaptionStates9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer) THEN
                jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90STOP9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90YELLOW9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90allStop9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90processTargeting9009090p90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90updateCurrentPathGeographicMapCellPosition9009090p90rV*();
BEGIN
        GDWaypointBehavior29090u90setLastPathGeographicMapCellPosition9019090hO(this.jself, GDWaypointBehavior29090u90getCurrentPathGeographicMapCellPosition9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setCurrentPathGeographicMapCellPosition9019090hU(this.jself, jm90getCurrentGeographicMapCellPosition9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer));
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setNextUnvisitedPathGeographicMapCellPosition9019090hO(this.jself, jm90getFirstUnvisited9009090h9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP));
        IF jr90exc # NIL THEN RETURN END;
        this.f90afterNextUnvisitedPathGeographicMapCellPosition := jm90getAfterIfNotLast9019090hO9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP, this.f90nextUnvisitedPathGeographicMapCellPositionP);
        IF jr90exc # NIL THEN RETURN END;
        IF (GDWaypointBehavior29090u90getCurrentPathGeographicMapCellPosition9009090h(this.jself) # this.f90nextUnvisitedPathGeographicMapCellPositionP) THEN
            jm90setStartTimeTNT9009090h9090cTimeDelayHelper(this.f90progressTimeDelayHelper);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateCurrentPathGeographicMapCellPosition9009090p90rV;
(*jparams GDWaypointBehavior2__m_setWaypointPath_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90setWaypointPath9019090pO90rV*(l90waypointLayer: Object);
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(this.f90waypointPathsListP) # 0) THEN
            GDWaypointBehavior29090u90setCurrentTargetLayerInterface9019090hO(this.jself, jcast90CollidableDestroyableDamageableLayer(l90waypointLayer));
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90setCurrentTargetDistance9019090hI(this.jself, Integer9090sget90MAX90VALUE());
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90setRandomGeographicMapCellHistory9019090hO(this.jself, this.f90waypointPathsListP);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90visit9019090hO(jm90getWaypoint9009090h(jm90getWaypointBehavior9009090h9090cPathFindingLayerInterface(l90waypointLayer)), this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90ALREADY90THERE90SHORT9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90YELLOW9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90updatePathOnTargetMove9019090hT(this.jself, jgetf9090ALREADY90THERE90SHORT9090cUnitWaypointStrings(this.f90unitWaypointStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setWaypointPath9019090pO90rV;
(*jparams GDWaypointBehavior2__m_runWaypointPathTask_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90runWaypointPathTask9019090pO90rV*(l90waypointLayer: Object);
BEGIN
        GDWaypointBehavior29090u90setWaypointPathsList9019090hO(this.jself, GDWaypointBehavior29090sget90runningWaypointPathList());
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isRunning9009090h9090cWaypointPathRunnableBase(this.f90waypointPathRunnable) THEN
            jr90throw(Exception9090new9019090hT(jr90str("Should never be running here")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setRunning9019090hZ9090cWaypointPathRunnableBase(this.f90waypointPathRunnable, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setUnitLayer9019090hO9090cWaypointPathRunnableBase(this.f90waypointPathRunnable, this.f90associatedAdvancedRTSGameLayer);
        IF jr90exc # NIL THEN RETURN END;
        jm90setTargetLayer9019090hO9090cWaypointPathRunnableBase(this.f90waypointPathRunnable, l90waypointLayer);
        IF jr90exc # NIL THEN RETURN END;
        jm90runTaskWithPriority9019090hO9090cThreadPool(this.f90pathFindingThreadPool, this.f90waypointPathRunnable);
        IF jr90exc # NIL THEN RETURN END;
END m90runWaypointPathTask9019090pO90rV;
(*jparams GDWaypointBehavior2__m_removeWaypoint_2__pOT_rV PathFindingLayerInterface,String*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90removeWaypoint9029090pOT90rV*(l90waypointLayer: Object; l90reason: Object);
BEGIN
        jm90removeWaypoint9049090hOOOT(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself, l90waypointLayer, l90reason);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hO9090cBasicArrayList(this.f90targetListP, l90waypointLayer);
        IF jr90exc # NIL THEN RETURN END;
        jm90removeWaypointList9039090hOOO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself, this.f90targetListP);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90currentTargetLayerInterfaceP = l90waypointLayer) THEN
            jm90removeWaypointClear9019090hO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior29090u90clearTarget9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90removeWaypoint9029090pOT90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90clearTarget9009090p90rV*();
BEGIN
        jm90clearTarget9019090hO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setCurrentTargetLayerInterface9019090hO(this.jself, CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setTrackingWaypoint9019090hZ(this.jself, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90setCurrentTargetDistance9019090hI(this.jself, Integer9090sget90MAX90VALUE());
        IF jr90exc # NIL THEN RETURN END;
        jm90fireEvent9019090hU9090cTrackingEventHandler(TrackingEventHandler9090s90getInstance9009090h(), jm90getTrackingEvent9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer));
        IF jr90exc # NIL THEN RETURN END;
END m90clearTarget9009090p90rV;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90isWaypointListEmptyOrOnlyTargets9009090p90rZ*(): BOOLEAN;
  VAR
    l90list: Object;
    l90layerInterface: Object;
    l90index: INTEGER;
BEGIN
        l90list := this.f90targetListP;
        IF (jm90size9009090h9090cBasicArrayList(l90list) = 0) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90index := (jm90size9009090h9090cBasicArrayList(l90list) - 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        WHILE (l90index >= 0) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layerInterface := jcast90PathFindingLayerInterface(jm90get9019090hI9090cBasicArrayList(l90list, l90index));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isWaypointListEmptyOrOnlyTargets9009090h9090cPathFindingLayerInterface(l90layerInterface) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := l90index - 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90isWaypointListEmptyOrOnlyTargets9009090p90rZ;
(*jparams GDWaypointBehavior2__m_isCloseRange_2__pOI_rZ CollidableDestroyableDamageableLayer,_*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90isCloseRange9029090pOI90rZ*(l90layerInterface90j1: Object; l90targetDistance: INTEGER): BOOLEAN;
BEGIN
        RETURN (l90targetDistance < (this.f90closeRange + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(l90layerInterface90j1)));
    RETURN FALSE;
END m90isCloseRange9029090pOI90rZ;
(*jparams GDWaypointBehavior2__m_isInSensorRange_2__pOI_rZ CollidableDestroyableDamageableLayer,_*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90isInSensorRange9029090pOI90rZ*(l90layerInterface90j1: Object; l90targetDistance: INTEGER): BOOLEAN;
BEGIN
        RETURN (l90targetDistance < (this.f90sensorRange + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(l90layerInterface90j1)));
    RETURN FALSE;
END m90isInSensorRange9029090pOI90rZ;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90getCurrentTargetingStateString9009090p90rT*(): Object;
  VAR
    l90stringBuffer: Object;
BEGIN
        l90stringBuffer := StringMaker9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) THEN
            jm90append9019090hT9090cStringMaker(l90stringBuffer, GDWaypointBehavior29090sget90TARGET90LAYER());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jgetf90SPACE9090cCommonSeps(CommonSeps9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jm90getName9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jr90str(" with"));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jgetf90SPACE9090cCommonSeps(CommonSeps9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, GDWaypointBehavior29090sget90TARGET90DISTANCE());
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jgetf90SPACE9090cCommonSeps(CommonSeps9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90appendint9019090hI9090cStringMaker(l90stringBuffer, GDWaypointBehavior29090u90getCurrentTargetDistance9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(l90stringBuffer);
    RETURN NIL;
END m90getCurrentTargetingStateString9009090p90rT;
(*jparams GDWaypointBehavior2__m_addWaypointFromUser_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90addWaypointFromUser9019090pO90rV*(l90advancedRTSGameLayer: Object);
BEGIN
        IF jm90isDestroyed9009090h9090cPathFindingLayerInterface(l90advancedRTSGameLayer) THEN
            jr90throw(Exception9090new9019090hT(jr90concat(jr90str("Trying to add a dead: "), jr90strO(l90advancedRTSGameLayer))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addWaypointFromUser9029090hOO(jm90getWaypoint2LogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90advancedRTSGameLayer);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(this.f90targetListP);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(this.f90targetListP, l90advancedRTSGameLayer);
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior29090u90clearTarget9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90addWaypointFromUser9019090pO90rV;
(*jparams GDWaypointBehavior2__m_addBuildingChase_2__pOO_rV AllBinaryLayer,GeographicMapCellPosition*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90addBuildingChase9029090pOO90rV*(l90allbinaryLayer: Object; l90cellPosition: Object);
BEGIN
        IF (~jm90contains9019090hO(jm90getList9009090h9090cGDWaypointBehavior290BuildingSteeringVisitor(this.f90buildingSteeringVisitor), l90allbinaryLayer)) THEN
            jm90add9019090hO(jm90getList9009090h9090cGDWaypointBehavior290BuildingSteeringVisitor(this.f90buildingSteeringVisitor), l90allbinaryLayer);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO(jm90getPositionList9009090h9090cGDWaypointBehavior290BuildingSteeringVisitor(this.f90buildingSteeringVisitor), l90cellPosition);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90contains9019090hO9090cBasicArrayList(GDWaypointBehavior29090u90getSteeringVisitorList9009090h(this.jself), this.f90buildingSteeringVisitor)) THEN
            jm90add9019090hO9090cBasicArrayList(GDWaypointBehavior29090u90getSteeringVisitorList9009090h(this.jself), this.f90buildingSteeringVisitor);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addBuildingChase9029090pOO90rV;
(*jparams GDWaypointBehavior2__m_buildingChase_2__pOO_rZ AllBinaryLayer,GeographicMapCellPosition*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90buildingChase9029090pOO90rZ*(l90allbinaryLayer: Object; l90cellPosition: Object): BOOLEAN;
BEGIN
        RETURN jm90buildingChase9029090hOO9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, l90allbinaryLayer, l90cellPosition);
    RETURN FALSE;
END m90buildingChase9029090pOO90rZ;
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90getNextUnvisitedPathGeographicMapCellPosition9009090p90rO*(): Object;
BEGIN
        RETURN this.f90nextUnvisitedPathGeographicMapCellPositionP;
    RETURN NIL;
END m90getNextUnvisitedPathGeographicMapCellPosition9009090p90rO;
(*jparams GDWaypointBehavior2__m_setNextUnvisitedPathGeographicMapCellPosition_1__pO_rV GeographicMapCellPosition*)
PROCEDURE (VAR this: GDWaypointBehavior2Desc) m90setNextUnvisitedPathGeographicMapCellPosition9019090pO90rV*(l90nextUnvisitedPathGeographicMapCellPosition: Object);
BEGIN
        jm90setNextUnvisitedPathGeographicMapCellPosition9039090hOOO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.f90nextUnvisitedPathGeographicMapCellPositionP, l90nextUnvisitedPathGeographicMapCellPosition);
        IF jr90exc # NIL THEN RETURN END;
        this.f90nextUnvisitedPathGeographicMapCellPositionP := l90nextUnvisitedPathGeographicMapCellPosition;
END m90setNextUnvisitedPathGeographicMapCellPosition9019090pO90rV;

(*jclass GDWaypointBehavior2_BuildingSteeringVisitor extends SteeringVisitor*)
(*jouter GDWaypointBehavior2_BuildingSteeringVisitor GDWaypointBehavior2 inner*)
TYPE
  GDWaypointBehavior290BuildingSteeringVisitor* = POINTER TO GDWaypointBehavior290BuildingSteeringVisitorDesc;
  GDWaypointBehavior290BuildingSteeringVisitorDesc* = RECORD (SteeringVisitorDesc)
    f90jouter90GDWaypointBehavior290BuildingSteeringVisitor*: Object;
    f90positionList*: Object;
  END;
VAR
  GDWaypointBehavior290BuildingSteeringVisitor9090sinit: BOOLEAN;
PROCEDURE GDWaypointBehavior290BuildingSteeringVisitor9090clinit*();
BEGIN
    IF GDWaypointBehavior290BuildingSteeringVisitor9090sinit THEN RETURN END;
    GDWaypointBehavior290BuildingSteeringVisitor9090sinit := TRUE;
    SteeringVisitor9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior290BuildingSteeringVisitor9090clinit;
PROCEDURE GDWaypointBehavior290BuildingSteeringVisitor9090initFields*(this: GDWaypointBehavior290BuildingSteeringVisitor);
BEGIN
    this.f90positionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior290BuildingSteeringVisitor9090initFields;
PROCEDURE GDWaypointBehavior290BuildingSteeringVisitor9090init9019090pO*(this: GDWaypointBehavior290BuildingSteeringVisitor; l90jouter: Object);
BEGIN
    this.f90jouter90GDWaypointBehavior290BuildingSteeringVisitor := l90jouter;
    SteeringVisitor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDWaypointBehavior290BuildingSteeringVisitor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior290BuildingSteeringVisitor9090init9019090pO;
PROCEDURE GDWaypointBehavior290BuildingSteeringVisitor9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GDWaypointBehavior290BuildingSteeringVisitor;
BEGIN
    GDWaypointBehavior290BuildingSteeringVisitor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWaypointBehavior290BuildingSteeringVisitor9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWaypointBehavior290BuildingSteeringVisitor9090new9019090pO;
(*jparams GDWaypointBehavior2_BuildingSteeringVisitor__m_visit_1__pO_rO Object*)
PROCEDURE (VAR this: GDWaypointBehavior290BuildingSteeringVisitorDesc) m90visit9019090pO90rO*(l90anyType: Object): Object;
  VAR
    l90allbinaryLayer: Object;
    l90cellPosition: Object;
    l90clear: BOOLEAN;
    l90commonStrings: Object;
    l90logUtil: Object;
    l90e: Object;
    jres90N9907992: Object;
    jexc90N9907992: Object;
    jtbrk90N9907992: BOOLEAN;
    jtcont90N9907992: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N9907992();
  BEGIN
                IF (jm90size9009090h(GDWaypointBehavior290BuildingSteeringVisitor9090u90getList9009090h(this.jself)) > 0) THEN
                    l90allbinaryLayer := jcast90AllBinaryLayer(jm90get9019090hI(GDWaypointBehavior290BuildingSteeringVisitor9090u90getList9009090h(this.jself), 0));
                    IF jr90exc # NIL THEN RETURN END;
                    l90cellPosition := jcast90GeographicMapCellPosition(jm90get9019090hI9090cBasicArrayList(GDWaypointBehavior290BuildingSteeringVisitor9090u90getPositionList9009090h(this.jself), 0));
                    IF jr90exc # NIL THEN RETURN END;
                    l90clear := jm90buildingChase9029090hOO(this.f90jouter90GDWaypointBehavior290BuildingSteeringVisitor, l90allbinaryLayer, l90cellPosition);
                    IF jr90exc # NIL THEN RETURN END;
                    IF l90clear THEN
                        jm90clear9009090h(GDWaypointBehavior290BuildingSteeringVisitor9090u90getList9009090h(this.jself));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90clear9009090h9090cBasicArrayList(this.f90positionList);
                        IF jr90exc # NIL THEN RETURN END;
                        jretv := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h()); jret := TRUE; RETURN;
                    END;
                    jretv := Boolean9090s90valueOf9019090hZ(FALSE); jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jretv := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h()); jret := TRUE; RETURN;
  END jtry90N9907992;
BEGIN
            jtbrk90N9907992 := FALSE; jtcont90N9907992 := FALSE; jres90N9907992 := NIL;
            jtry90N9907992(); jres90N9907992 := jr90takeExc();
            IF jres90N9907992 # NIL THEN
                jexc90N9907992 := jr90excObj(jres90N9907992);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jisa90Exception(jexc90N9907992) THEN
                    l90e := jexc90N9907992;
                l90commonStrings := CommonStrings9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN NIL END;
                l90logUtil := LogUtil9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9049090hTOTU9090cLogUtil(l90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this.jself, jr90str("visit"), l90e);
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
                ELSE
                    jr90throw(jres90N9907992);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jret THEN RETURN jretv END;
    RETURN NIL;
END m90visit9019090pO90rO;
PROCEDURE (VAR this: GDWaypointBehavior290BuildingSteeringVisitorDesc) m90getPositionList9009090p90rO*(): Object;
BEGIN
            RETURN this.f90positionList;
    RETURN NIL;
END m90getPositionList9009090p90rO;


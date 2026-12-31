(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.waypoint*)

(*jclass GDWaypointBehavior extends WaypointBehaviorBase implements WaypointEventListenerInterface*)
TYPE
  GDWaypointBehavior* = POINTER TO GDWaypointBehaviorDesc;
  GDWaypointBehaviorDesc* = RECORD (WaypointBehaviorBaseDesc)
    f90logUtil*: Object;
    f90unitWaypointStrings*: Object;
    f90longWeaponRange*: INTEGER;
    f90sensorAction*: Object;
    f90completeTimeDelayHelper*: Object;
    f90currentGeographicMapCellHistoryP*: Object;
    f90lastPathGeographicMapCellPosition*: Object;
    f90currentPathGeographicMapCellPosition*: Object;
    f90FAKE90WAYPOINT90LAYER*: Object;
    f90targetListP*: Object;
    f90moving*: BOOLEAN;
    f90movingFromStopped*: BOOLEAN;
    f90waypointPathsListP*: Object;
    f90possibleTargetList*: Object;
    f90currentTargetDistance*: INTEGER;
    f90currentTargetLayerInterfaceP*: Object;
    f90currentTargetGeographicMapCellPosition*: Object;
    f90trackingWaypoint*: BOOLEAN;
    f90associatedAdvancedRTSGameLayer*: Object;
    f90repeatedToLong*: Object;
  END;
VAR
  GDWaypointBehavior9090sinit: BOOLEAN;
  GDWaypointBehavior9090sv90DEFAULT*: Object;
PROCEDURE GDWaypointBehavior9090sget90DEFAULT*(): Object; BEGIN GDWaypointBehavior9090clinit(); RETURN GDWaypointBehavior9090sv90DEFAULT END GDWaypointBehavior9090sget90DEFAULT;
PROCEDURE GDWaypointBehavior9090sset90DEFAULT*(v: Object): Object; BEGIN GDWaypointBehavior9090clinit(); GDWaypointBehavior9090sv90DEFAULT := v; RETURN v END GDWaypointBehavior9090sset90DEFAULT;
PROCEDURE GDWaypointBehavior9090clinit*();
BEGIN
    IF GDWaypointBehavior9090sinit THEN RETURN END;
    GDWaypointBehavior9090sinit := TRUE;
    WaypointBehaviorBase9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDWaypointBehavior9090sv90DEFAULT := ImmutableBasicArrayList9090new9029090hTI(jr90str("DefaultAndImmutable"), 0);
    IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior9090clinit;
PROCEDURE GDWaypointBehavior9090initFields*(this: GDWaypointBehavior);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90unitWaypointStrings := UnitWaypointStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90longWeaponRange := 0;
    this.f90sensorAction := jgetf90ATTACK9090cSensorActionFactory(SensorActionFactory9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
    IF jr90exc # NIL THEN RETURN END;
    this.f90moving := FALSE;
    this.f90movingFromStopped := FALSE;
    this.f90waypointPathsListP := jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentTargetDistance := Integer9090sget90MAX90VALUE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentTargetLayerInterfaceP := CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentTargetGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
    IF jr90exc # NIL THEN RETURN END;
    this.f90repeatedToLong := TimeDelayHelper9090new9019090hI(22000);
    IF jr90exc # NIL THEN RETURN END;
END GDWaypointBehavior9090initFields;
PROCEDURE GDWaypointBehavior9090init9029090pOO*(this: GDWaypointBehavior; l90associatedAdvancedRTSGameLayer: Object; l90fakeWaypoint: Object);
BEGIN
    WaypointBehaviorBase9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDWaypointBehavior9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90associatedAdvancedRTSGameLayer := l90associatedAdvancedRTSGameLayer;
        this.f90completeTimeDelayHelper := TimeDelayHelper9090new9019090hI(30000);
        IF jr90exc # NIL THEN RETURN END;
        this.f90targetListP := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90possibleTargetList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior9090u90setWaypointPathsList9019090hO(this, GDWaypointBehavior9090sget90DEFAULT());
        IF jr90exc # NIL THEN RETURN END;
        this.f90currentGeographicMapCellHistoryP := GeographicMapCellHistory9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90FAKE90WAYPOINT90LAYER := l90fakeWaypoint;
END GDWaypointBehavior9090init9029090pOO;
PROCEDURE GDWaypointBehavior9090new9029090pOO*(l90associatedAdvancedRTSGameLayer: Object; l90fakeWaypoint: Object): Object;
  VAR this: GDWaypointBehavior;
BEGIN
    GDWaypointBehavior9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWaypointBehavior9090init9029090pOO(this, l90associatedAdvancedRTSGameLayer, l90fakeWaypoint);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWaypointBehavior9090new9029090pOO;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90initRange9019090pI90rV*(l90weaponRange: INTEGER);
BEGIN
        this.f90longWeaponRange := jr90idiv(l90weaponRange, 2);
        IF jr90exc # NIL THEN RETURN END;
END m90initRange9019090pI90rV;
(*jparams GDWaypointBehavior__m_onEvent_1__pO_rV AllBinaryEventObject*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90onEvent9019090pO90rV*(l90eventObject: Object);
BEGIN
        ForcedLogUtil9090s90log9029090hTO(jgetf90PERFORMANCE90MESSAGE9090cEventStrings(EventStrings9090s90getInstance9009090h()), this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90onEvent9019090pO90rV;
(*jparams GDWaypointBehavior__m_onWaypointEvent_1__pO_rV RTSLayerEvent*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90onWaypointEvent9019090pO90rV*(l90event: Object);
  VAR
    l90advancedRTSGameLayer: Object;
BEGIN
        l90advancedRTSGameLayer := jcast90PathFindingLayerInterface(jm90getRtsLayer9009090h9090cRTSLayerEvent(l90event));
        IF jr90exc # NIL THEN RETURN END;
        jm90onWaypointEvent9029090hOO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90advancedRTSGameLayer);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isSelected9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer) THEN
            GDWaypointBehavior9090u90addWaypointFromUser9019090hO(this.jself, l90advancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jm90shouldAddWaypointFromBuilding9009090h9090cPathFindingLayerInterface(l90advancedRTSGameLayer) THEN
            GDWaypointBehavior9090u90addWaypointFromBuilding9019090hO(this.jself, l90advancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90onWaypointEvent9019090pO90rV;
(*jparams GDWaypointBehavior__m_addWaypointFromUser_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90addWaypointFromUser9019090pO90rV*(l90advancedRTSGameLayer: Object);
BEGIN
END m90addWaypointFromUser9019090pO90rV;
(*jparams GDWaypointBehavior__m_addWaypointFromBuilding_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90addWaypointFromBuilding9019090pO90rV*(l90advancedRTSGameLayer: Object);
BEGIN
        IF ((l90advancedRTSGameLayer = jm90getWaypointLayer9009090h9090cPrimaryWaypointHelper(PrimaryWaypointHelper9090s90getInstance9009090h())) OR (jm90getParentLayer9009090h9090cPathFindingLayerInterface(l90advancedRTSGameLayer) = jm90getParentLayer9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer))) THEN
            IF (~jm90contains9019090hO9090cBasicArrayList(this.f90targetListP, l90advancedRTSGameLayer)) THEN
                jm90addWaypointFromBuilding9029090hOO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90advancedRTSGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isDestroyed9009090h9090cPathFindingLayerInterface(l90advancedRTSGameLayer) THEN
                    jr90throw(Exception9090new9019090hT(jr90concat(jr90str("Trying to add a dead: "), jr90strO(l90advancedRTSGameLayer))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(this.f90targetListP, l90advancedRTSGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90addWaypointFromBuildingList9039090hOOO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90advancedRTSGameLayer, this.f90targetListP);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addWaypointFromBuilding9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90isWaypointListEmptyOrOnlyTargets9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN FALSE;
    RETURN FALSE;
END m90isWaypointListEmptyOrOnlyTargets9009090p90rZ;
(*jparams GDWaypointBehavior__m_insertWaypoint_2__pIO_rZ _,CollidableDestroyableDamageableLayer*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90insertWaypoint9029090pIO90rZ*(l90index: INTEGER; l90rtsLayer: Object): BOOLEAN;
BEGIN
        IF GDWaypointBehavior9090u90canInsertWaypoint9029090hIO(this.jself, l90index, l90rtsLayer) THEN
            jm90insertWaypoint9049090hOIOT(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90index, l90rtsLayer, GDWaypointBehavior9090u90getName9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cCollidableDestroyableDamageableLayer(l90rtsLayer) THEN
                jr90throw(Exception9090new9019090hT(jr90concat(jr90str("Trying to add a dead: "), jr90strO(l90rtsLayer))));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90addAt9029090hIO9090cBasicArrayList(this.f90targetListP, l90index, l90rtsLayer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90insertWaypointList9059090hOIOTO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90index, l90rtsLayer, GDWaypointBehavior9090u90getName9009090h(this.jself), this.f90targetListP);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90insertWaypoint9029090pIO90rZ;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90move9009090p90rV*();
BEGIN
        IF GDWaypointBehavior9090u90isMoving9009090h(this.jself) THEN
            GDWaypointBehavior9090u90setMovingFromStopped9019090hZ(this.jself, FALSE);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDWaypointBehavior9090u90setMovingFromStopped9019090hZ(this.jself, TRUE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior9090u90setMoving9019090hZ(this.jself, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90move9009090p90rV;
(*jparams GDWaypointBehavior__m_setRandomGeographicMapCellHistory_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setRandomGeographicMapCellHistory9019090pO90rV*(l90pathsList: Object);
  VAR
    l90size: INTEGER;
    l90geographicMapCellPositionBasicArrayList: Object;
BEGIN
        IF (l90pathsList = jm90getImmutableInstance9009090h9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h())) THEN
            jm90setRandomGeographicMapCellHistory9019090hO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(l90pathsList);
        IF jr90exc # NIL THEN RETURN END;
        jm90setRandomGeographicMapCellHistoryList9029090hOO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, l90pathsList);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90size > 0) THEN
            l90geographicMapCellPositionBasicArrayList := jcast90BasicArrayList(jm90getRandom9019090hO9090cBasicArrayListUtil(BasicArrayListUtil9090s90getInstance9009090h(), l90pathsList));
            IF jr90exc # NIL THEN RETURN END;
            GDWaypointBehavior9090u90setGeographicMapCellHistoryPath9019090hO(this.jself, l90geographicMapCellPositionBasicArrayList);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setRandomGeographicMapCellHistory9019090pO90rV;
(*jparams GDWaypointBehavior__m_setGeographicMapCellHistoryPath_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setGeographicMapCellHistoryPath9019090pO90rV*(l90geographicMapCellPositionBasicArrayList: Object);
BEGIN
        this.f90lastPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isShowMoreCaptionStates9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer) THEN
            jm90update9029090hTO(jm90getCaptionAnimationHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), jgetf90PATHING9090cUnitWaypointStrings(this.f90unitWaypointStrings), jgetf90GREEN9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90init9009090h9090cGeographicMapCellHistory(this.f90currentGeographicMapCellHistoryP);
        IF jr90exc # NIL THEN RETURN END;
        jm90init9029090hOO9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, this.f90currentGeographicMapCellHistoryP, l90geographicMapCellPositionBasicArrayList);
        IF jr90exc # NIL THEN RETURN END;
        GDWaypointBehavior9090u90setTrackingWaypoint9019090hZ(this.jself, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setStartTimeTNT9009090h9090cTimeDelayHelper(GDWaypointBehavior9090u90getCompleteTimeDelayHelper9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
END m90setGeographicMapCellHistoryPath9019090pO90rV;
(*jparams GDWaypointBehavior__m_canInsertWaypoint_2__pIO_rZ _,CollidableDestroyableDamageableLayer*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90canInsertWaypoint9029090pIO90rZ*(l90index: INTEGER; l90rtsLayer: Object): BOOLEAN;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(this.f90targetListP) > 4) THEN
        ELSIF jm90contains9019090hO9090cBasicArrayList(this.f90targetListP, l90rtsLayer) THEN
        ELSE
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90canInsertWaypoint9029090pIO90rZ;
(*jparams GDWaypointBehavior__m_addBuildingChase_2__pOO_rV AllBinaryLayer,GeographicMapCellPosition*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90addBuildingChase9029090pOO90rV*(l90allbinaryLayer: Object; l90cellPosition: Object);
BEGIN
END m90addBuildingChase9029090pOO90rV;
(*jparams GDWaypointBehavior__m_moveAwayFromBuilding_1__pO_rV PathFindingLayerInterface*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90moveAwayFromBuilding9019090pO90rV*(l90buildingLayer: Object);
  VAR
    l90geographicMapCellPosition: Object;
    l90list: Object;
    l90pathsList: Object;
BEGIN
        l90geographicMapCellPosition := jm90getCurrentGeographicMapCellPosition9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90geographicMapCellPosition = SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90list := jm90getOccupyingGeographicMapCellPositionList9009090h9090cGeographicMapCellPositionAreaBase(jm90getGeographicMapCellPositionArea9009090h9090cPathFindingLayerInterface(l90buildingLayer));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cBasicArrayList(l90list, l90geographicMapCellPosition) THEN
            IF GDWaypointBehavior9090u90insertWaypoint9029090hIO(this.jself, 0, this.f90FAKE90WAYPOINT90LAYER) THEN
                jm90moveAwayFromBuilding9019090hO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                GDWaypointBehavior9090u90setCurrentTargetLayerInterface9019090hO(this.jself, jcast90CollidableDestroyableDamageableLayer(this.f90FAKE90WAYPOINT90LAYER));
                IF jr90exc # NIL THEN RETURN END;
                l90pathsList := jm90getMoveOutOfBuildAreaPath9019090hO9090cPathFindingLayerInterface(l90buildingLayer, l90geographicMapCellPosition);
                IF jr90exc # NIL THEN RETURN END;
                jm90setClosestGeographicMapCellHistory9019090hO9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer, l90pathsList);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90moveAwayFromBuilding9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90needToMove9009090p90rZ*(): BOOLEAN;
  VAR
    l90message: Object;
BEGIN
        jm90needToMove9029090hOO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.jself);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((GDWaypointBehavior9090u90isTrackingWaypoint9009090h(this.jself) OR (this.f90sensorAction = jgetf90EVADE9090cSensorActionFactory(SensorActionFactory9090s90getInstance9009090h()))) OR (((this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) & (GDWaypointBehavior9090u90getCurrentTargetDistance9009090h(this.jself) >= (this.f90longWeaponRange + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP)))))) THEN
            jm90setStartTimeTNT9009090h9090cTimeDelayHelper(this.f90repeatedToLong);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isTimeTNT9009090h9090cTimeDelayHelper(this.f90repeatedToLong) THEN
            l90message := jr90concat(jr90str("Repeating too long: "), GDWaypointBehavior9090u90getMovementLogicAsString9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN FALSE END;
            ForcedLogUtil9090s90log9029090hTO(l90message, this.f90associatedAdvancedRTSGameLayer);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90needToMove9009090p90rZ;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getMovementLogicAsString9009090p90rT*(): Object;
  VAR
    l90stringBuffer: Object;
BEGIN
        l90stringBuffer := StringMaker9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuffer, jr90str("isTrackingWaypoint: "));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90appendboolean9019090hZ9090cStringMaker(l90stringBuffer, GDWaypointBehavior9090u90isTrackingWaypoint9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuffer, jr90str(" sensorAction: "));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuffer, jgetf90name9090cSensorAction(this.f90sensorAction));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuffer, jr90str(" getCurrentTargetLayerInterface: "));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90append9019090hT9090cStringMaker(l90stringBuffer, jm90toString9019090hO9090cStringUtil(StringUtil9090s90getInstance9009090h(), this.f90currentTargetLayerInterfaceP));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) THEN
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jr90str(" Target Range: "));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90appendint9019090hI9090cStringMaker(l90stringBuffer, GDWaypointBehavior9090u90getCurrentTargetDistance9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90append9019090hT9090cStringMaker(l90stringBuffer, jr90str(" >= "));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90appendint9019090hI9090cStringMaker(l90stringBuffer, (this.f90longWeaponRange + jm90getHalfHeight9009090h9090cCollidableDestroyableDamageableLayer(this.f90currentTargetLayerInterfaceP)));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringMaker(l90stringBuffer);
    RETURN NIL;
END m90getMovementLogicAsString9009090p90rT;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90isMovingFromStopped9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90movingFromStopped;
    RETURN FALSE;
END m90isMovingFromStopped9009090p90rZ;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setMovingFromStopped9019090pZ90rV*(l90movingFromStopped: BOOLEAN);
BEGIN
        this.f90movingFromStopped := l90movingFromStopped;
END m90setMovingFromStopped9019090pZ90rV;
(*jparams GDWaypointBehavior__m_setWaypointPathsList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setWaypointPathsList9019090pO90rV*(l90waypointPathsList: Object);
BEGIN
        this.f90waypointPathsListP := l90waypointPathsList;
END m90setWaypointPathsList9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getWaypointPathsList9009090p90rO*(): Object;
BEGIN
        RETURN this.f90waypointPathsListP;
    RETURN NIL;
END m90getWaypointPathsList9009090p90rO;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90isMoving9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90moving;
    RETURN FALSE;
END m90isMoving9009090p90rZ;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setMoving9019090pZ90rV*(l90moving: BOOLEAN);
BEGIN
        this.f90moving := l90moving;
END m90setMoving9019090pZ90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90isTrackingWaypoint9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90trackingWaypoint;
    RETURN FALSE;
END m90isTrackingWaypoint9009090p90rZ;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getPossibleTargetList9009090p90rO*(): Object;
BEGIN
        RETURN this.f90possibleTargetList;
    RETURN NIL;
END m90getPossibleTargetList9009090p90rO;
(*jparams GDWaypointBehavior__m_setLastPathGeographicMapCellPosition_1__pO_rV GeographicMapCellPosition*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setLastPathGeographicMapCellPosition9019090pO90rV*(l90lastPathGeographicMapCellPosition: Object);
BEGIN
        this.f90lastPathGeographicMapCellPosition := l90lastPathGeographicMapCellPosition;
END m90setLastPathGeographicMapCellPosition9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getLastPathGeographicMapCellPosition9009090p90rO*(): Object;
BEGIN
        RETURN this.f90lastPathGeographicMapCellPosition;
    RETURN NIL;
END m90getLastPathGeographicMapCellPosition9009090p90rO;
(*jparams GDWaypointBehavior__m_setCurrentPathGeographicMapCellPosition_1__pO_rV GeographicMapCellPosition*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setCurrentPathGeographicMapCellPosition9019090pO90rV*(l90currentPathGeographicMapCellPosition: Object);
BEGIN
        jm90setCurrentPathGeographicMapCellPosition9039090hOOO(jm90getWaypointLogHelper9009090h9090cPathFindingLayerInterface(this.f90associatedAdvancedRTSGameLayer), this.f90associatedAdvancedRTSGameLayer, this.f90currentPathGeographicMapCellPosition, l90currentPathGeographicMapCellPosition);
        IF jr90exc # NIL THEN RETURN END;
        this.f90currentPathGeographicMapCellPosition := l90currentPathGeographicMapCellPosition;
END m90setCurrentPathGeographicMapCellPosition9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getCurrentPathGeographicMapCellPosition9009090p90rO*(): Object;
BEGIN
        RETURN this.f90currentPathGeographicMapCellPosition;
    RETURN NIL;
END m90getCurrentPathGeographicMapCellPosition9009090p90rO;
(*jparams GDWaypointBehavior__m_setSensorAction_1__pO_rV SensorAction*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setSensorAction9019090pO90rV*(l90sensorAction: Object);
BEGIN
        this.f90sensorAction := l90sensorAction;
END m90setSensorAction9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getSensorAction9009090p90rO*(): Object;
BEGIN
        RETURN this.f90sensorAction;
    RETURN NIL;
END m90getSensorAction9009090p90rO;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getTargetList9009090p90rO*(): Object;
BEGIN
        RETURN this.f90targetListP;
    RETURN NIL;
END m90getTargetList9009090p90rO;
(*jparams GDWaypointBehavior__m_setCurrentTargetLayerInterface_1__pO_rV CollidableDestroyableDamageableLayer*)
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setCurrentTargetLayerInterface9019090pO90rV*(l90currentTargetLayerInterface: Object);
BEGIN
        this.f90currentTargetLayerInterfaceP := l90currentTargetLayerInterface;
        IF (this.f90currentTargetLayerInterfaceP # CollidableDestroyableDamageableLayer9090s90getNullInstance9009090h()) THEN
            this.f90currentTargetGeographicMapCellPosition := jm90getCurrentGeographicMapCellPosition9009090h9090cPathFindingLayerInterface((jcast90PathFindingLayerInterface(this.f90currentTargetLayerInterfaceP)));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90currentTargetGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory9090sget90NULL90GEOGRAPHIC90MAP90CELL90POSITION();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setCurrentTargetLayerInterface9019090pO90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getCurrentTargetLayerInterface9009090p90rO*(): Object;
BEGIN
        RETURN this.f90currentTargetLayerInterfaceP;
    RETURN NIL;
END m90getCurrentTargetLayerInterface9009090p90rO;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setCurrentTargetDistance9019090pI90rV*(l90currentTargetDistance: INTEGER);
BEGIN
        this.f90currentTargetDistance := l90currentTargetDistance;
END m90setCurrentTargetDistance9019090pI90rV;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getCurrentTargetDistance9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90currentTargetDistance;
    RETURN 0;
END m90getCurrentTargetDistance9009090p90rI;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getCompleteTimeDelayHelper9009090p90rO*(): Object;
BEGIN
        RETURN this.f90completeTimeDelayHelper;
    RETURN NIL;
END m90getCompleteTimeDelayHelper9009090p90rO;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90getCurrentGeographicMapCellHistory9009090p90rO*(): Object;
BEGIN
        RETURN this.f90currentGeographicMapCellHistoryP;
    RETURN NIL;
END m90getCurrentGeographicMapCellHistory9009090p90rO;
PROCEDURE (VAR this: GDWaypointBehaviorDesc) m90setTrackingWaypoint9019090pZ90rV*(l90trackingWaypoint: BOOLEAN);
BEGIN
        this.f90trackingWaypoint := l90trackingWaypoint;
END m90setTrackingWaypoint9019090pZ90rV;


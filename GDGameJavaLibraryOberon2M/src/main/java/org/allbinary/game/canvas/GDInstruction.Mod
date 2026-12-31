(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDInstruction extends GDInstructionOperands*)
TYPE
  GDInstruction* = POINTER TO GDInstructionDesc;
  GDInstructionDesc* = RECORD (GDInstructionOperandsDesc)
    f90type*: Object;
    f90parameters*: JObjArray;
    f90inverted*: BOOLEAN;
    f90channels*: JObjArray;
    f90creationBindings*: Object;
    f90orbitDefaults*: Object;
    f90namedObjects*: Object;
    f90dungeonImages*: Object;
    f90sliceImages*: Object;
    f90recolorImages*: JObjArray;
    f90recolorNames*: JObjArray;
    f90targetCollision*: INTEGER;
    f90maskAnchorX*: LONGREAL;
    f90maskAnchorY*: LONGREAL;
    f90collisionContext*: JObjArray;
    f90createSource*: JObjArray;
    f90collisionActionOffset*: INTEGER;
    f90choiceBounds*: JIntArray;
    f90choiceName*: Object;
    f90selectionBoxes*: JObjArray;
    f90boxColor*: INTEGER;
    f90drawingStyle*: BOOLEAN;
    f90roomView*: BOOLEAN;
    f90initialMotionSetting*: LONGREAL;
    f90floodTiles*: JObjArray;
    f90bubble*: Object;
    f90bubbleText*: JObjArray;
    f90bubbleInitial*: JObjArray;
    f90resultNode*: INTEGER;
    f90saveBindings*: Object;
    f90sceneConditionArguments*: INTEGER;
    f90noticeDistance*: LONGREAL;
    f90noticeSeconds*: LONGREAL;
    f90directoryResult*: Object;
    f90testerControls*: JObjArray;
    f90testerWidth*: INTEGER;
    f90testerHeight*: INTEGER;
    f90testerSceneWidth*: INTEGER;
    f90testerSceneHeight*: INTEGER;
    f90absorptionSource*: INTEGER;
    f90absorptionTarget*: INTEGER;
    f90numberFilters*: Object;
    f90stringFilters*: Object;
    f90captionFilters*: Object;
    f90behaviorExpressions*: Object;
    f90behaviorAction*: BOOLEAN;
    f90behaviorDefaults*: JObjArray;
    f90accumulatedForce*: BOOLEAN;
    f90healthDefaults*: JObjArray;
    f90swipeSeconds*: LONGREAL;
    f90swipeDistance*: LONGREAL;
    f90pointerFilter*: BOOLEAN;
    f90buttonFilter*: Object;
    f90buttonInverted*: BOOLEAN;
    f90originX*: LONGREAL;
    f90originY*: LONGREAL;
    f90objectSlot*: INTEGER;
    f90createdOrbitTarget*: BOOLEAN;
    f90fieldCellWidth*: INTEGER;
    f90fieldCellHeight*: INTEGER;
    f90newestStackMember*: BOOLEAN;
    f90platformCollisionSelection*: BOOLEAN;
    f90collisionSlot*: INTEGER;
    f90iteratedCollisionTarget*: BOOLEAN;
    f90pairSelection*: BOOLEAN;
    f90movingPair*: BOOLEAN;
    f90pairFrame*: LONGINT;
    f90previousPairX*: INTEGER;
    f90previousPairY*: INTEGER;
    f90unlinkOnDelete*: BOOLEAN;
    f90cameraPointer*: INTEGER;
    f90previousPointerX*: INTEGER;
    f90previousPointerY*: INTEGER;
    f90distanceTargets*: BOOLEAN;
    f90spawnTarget*: JObjArray;
    f90rayMasks*: JObjArray;
  END;
VAR
  GDInstruction9090sinit: BOOLEAN;
  GDInstruction9090sv90NO90PICK*: JObjArray;
  GDInstruction9090sv90NO90ORBIT*: Object;
  GDInstruction9090sv90NO90RECOLOR90IMAGES*: JObjArray;
  GDInstruction9090sv90NO90RECOLOR90NAMES*: JObjArray;
  GDInstruction9090sv90NO90SAVE90BINDINGS*: Object;
  GDInstruction9090sv90NO90TESTER90CONTROLS*: JObjArray;
  GDInstruction9090sv90NO90DEFAULTS*: JObjArray;
  GDInstruction9090sv90NO90HEALTH90DEFAULTS*: JObjArray;
  GDInstruction9090sv90NO90CONTACT*: JDoubleArray;
  GDInstruction9090sv90BOMB90CELL*: INTEGER;
  GDInstruction9090sv90BOMB90CLEARANCE*: INTEGER;
  GDInstruction9090sv90BOMB90DEPTH*: INTEGER;
  GDInstruction9090sv90NO90MASKS*: JObjArray;
PROCEDURE GDInstruction9090sget90NO90PICK*(): JObjArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90PICK END GDInstruction9090sget90NO90PICK;
PROCEDURE GDInstruction9090sset90NO90PICK*(v: JObjArray): JObjArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90PICK := v; RETURN v END GDInstruction9090sset90NO90PICK;
PROCEDURE GDInstruction9090sget90NO90ORBIT*(): Object; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90ORBIT END GDInstruction9090sget90NO90ORBIT;
PROCEDURE GDInstruction9090sset90NO90ORBIT*(v: Object): Object; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90ORBIT := v; RETURN v END GDInstruction9090sset90NO90ORBIT;
PROCEDURE GDInstruction9090sget90NO90RECOLOR90IMAGES*(): JObjArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90RECOLOR90IMAGES END GDInstruction9090sget90NO90RECOLOR90IMAGES;
PROCEDURE GDInstruction9090sset90NO90RECOLOR90IMAGES*(v: JObjArray): JObjArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90RECOLOR90IMAGES := v; RETURN v END GDInstruction9090sset90NO90RECOLOR90IMAGES;
PROCEDURE GDInstruction9090sget90NO90RECOLOR90NAMES*(): JObjArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90RECOLOR90NAMES END GDInstruction9090sget90NO90RECOLOR90NAMES;
PROCEDURE GDInstruction9090sset90NO90RECOLOR90NAMES*(v: JObjArray): JObjArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90RECOLOR90NAMES := v; RETURN v END GDInstruction9090sset90NO90RECOLOR90NAMES;
PROCEDURE GDInstruction9090sget90NO90SAVE90BINDINGS*(): Object; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90SAVE90BINDINGS END GDInstruction9090sget90NO90SAVE90BINDINGS;
PROCEDURE GDInstruction9090sset90NO90SAVE90BINDINGS*(v: Object): Object; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90SAVE90BINDINGS := v; RETURN v END GDInstruction9090sset90NO90SAVE90BINDINGS;
PROCEDURE GDInstruction9090sget90NO90TESTER90CONTROLS*(): JObjArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90TESTER90CONTROLS END GDInstruction9090sget90NO90TESTER90CONTROLS;
PROCEDURE GDInstruction9090sset90NO90TESTER90CONTROLS*(v: JObjArray): JObjArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90TESTER90CONTROLS := v; RETURN v END GDInstruction9090sset90NO90TESTER90CONTROLS;
PROCEDURE GDInstruction9090sget90NO90DEFAULTS*(): JObjArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90DEFAULTS END GDInstruction9090sget90NO90DEFAULTS;
PROCEDURE GDInstruction9090sset90NO90DEFAULTS*(v: JObjArray): JObjArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90DEFAULTS := v; RETURN v END GDInstruction9090sset90NO90DEFAULTS;
PROCEDURE GDInstruction9090sget90NO90HEALTH90DEFAULTS*(): JObjArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90HEALTH90DEFAULTS END GDInstruction9090sget90NO90HEALTH90DEFAULTS;
PROCEDURE GDInstruction9090sset90NO90HEALTH90DEFAULTS*(v: JObjArray): JObjArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90HEALTH90DEFAULTS := v; RETURN v END GDInstruction9090sset90NO90HEALTH90DEFAULTS;
PROCEDURE GDInstruction9090sget90NO90CONTACT*(): JDoubleArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90CONTACT END GDInstruction9090sget90NO90CONTACT;
PROCEDURE GDInstruction9090sset90NO90CONTACT*(v: JDoubleArray): JDoubleArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90CONTACT := v; RETURN v END GDInstruction9090sset90NO90CONTACT;
PROCEDURE GDInstruction9090sget90BOMB90CELL*(): INTEGER; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90BOMB90CELL END GDInstruction9090sget90BOMB90CELL;
PROCEDURE GDInstruction9090sset90BOMB90CELL*(v: INTEGER): INTEGER; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90BOMB90CELL := v; RETURN v END GDInstruction9090sset90BOMB90CELL;
PROCEDURE GDInstruction9090sget90BOMB90CLEARANCE*(): INTEGER; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90BOMB90CLEARANCE END GDInstruction9090sget90BOMB90CLEARANCE;
PROCEDURE GDInstruction9090sset90BOMB90CLEARANCE*(v: INTEGER): INTEGER; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90BOMB90CLEARANCE := v; RETURN v END GDInstruction9090sset90BOMB90CLEARANCE;
PROCEDURE GDInstruction9090sget90BOMB90DEPTH*(): INTEGER; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90BOMB90DEPTH END GDInstruction9090sget90BOMB90DEPTH;
PROCEDURE GDInstruction9090sset90BOMB90DEPTH*(v: INTEGER): INTEGER; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90BOMB90DEPTH := v; RETURN v END GDInstruction9090sset90BOMB90DEPTH;
PROCEDURE GDInstruction9090sget90NO90MASKS*(): JObjArray; BEGIN GDInstruction9090clinit(); RETURN GDInstruction9090sv90NO90MASKS END GDInstruction9090sget90NO90MASKS;
PROCEDURE GDInstruction9090sset90NO90MASKS*(v: JObjArray): JObjArray; BEGIN GDInstruction9090clinit(); GDInstruction9090sv90NO90MASKS := v; RETURN v END GDInstruction9090sset90NO90MASKS;
PROCEDURE GDInstruction9090clinit*();
BEGIN
    IF GDInstruction9090sinit THEN RETURN END;
    GDInstruction9090sinit := TRUE;
    GDInstructionOperands9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90PICK := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90ORBIT := Orbit9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90RECOLOR90IMAGES := jr90newObjArray2(0, 0);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90RECOLOR90NAMES := jr90newObjArray2(0, 0);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90SAVE90BINDINGS := Definition9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90TESTER90CONTROLS := jr90newObjArray2(0, 0);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90DEFAULTS := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90HEALTH90DEFAULTS := jr90newObjArray2(0, 0);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90NO90CONTACT := jr90newDoubleArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090sv90BOMB90CELL := 48;
    GDInstruction9090sv90BOMB90CLEARANCE := 59;
    GDInstruction9090sv90BOMB90DEPTH := 10;
    GDInstruction9090sv90NO90MASKS := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090clinit;
PROCEDURE GDInstruction9090initFields*(this: GDInstruction);
BEGIN
    this.f90creationBindings := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90orbitDefaults := GDInstruction9090sget90NO90ORBIT();
    IF jr90exc # NIL THEN RETURN END;
    this.f90namedObjects := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dungeonImages := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90sliceImages := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90recolorImages := GDInstruction9090sget90NO90RECOLOR90IMAGES();
    IF jr90exc # NIL THEN RETURN END;
    this.f90recolorNames := GDInstruction9090sget90NO90RECOLOR90NAMES();
    IF jr90exc # NIL THEN RETURN END;
    this.f90targetCollision := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90collisionContext := GDInstruction9090sget90NO90PICK();
    IF jr90exc # NIL THEN RETURN END;
    this.f90createSource := GDInstruction9090sget90NO90PICK();
    IF jr90exc # NIL THEN RETURN END;
    this.f90collisionActionOffset := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90choiceBounds := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90choiceName := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90selectionBoxes := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90floodTiles := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90bubble := GDChatBubble9090sget90NONE();
    IF jr90exc # NIL THEN RETURN END;
    this.f90bubbleText := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90bubbleInitial := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90resultNode := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90saveBindings := GDInstruction9090sget90NO90SAVE90BINDINGS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90sceneConditionArguments := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90directoryResult := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90testerControls := GDInstruction9090sget90NO90TESTER90CONTROLS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90absorptionSource := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90absorptionTarget := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90numberFilters := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringFilters := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90captionFilters := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90behaviorExpressions := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90behaviorDefaults := GDInstruction9090sget90NO90DEFAULTS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90healthDefaults := GDInstruction9090sget90NO90HEALTH90DEFAULTS();
    IF jr90exc # NIL THEN RETURN END;
    this.f90buttonFilter := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectSlot := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90collisionSlot := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90pairFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90cameraPointer := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90spawnTarget := jr90newObjArray(1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90rayMasks := GDInstruction9090sget90NO90MASKS();
    IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090initFields;
PROCEDURE GDInstruction9090init9069090pOOAOTZAT*(this: GDInstruction; l90scene: Object; l90game: Object; l90channels: JObjArray; l90type: Object; l90inverted: BOOLEAN; l90parameters: JObjArray);
BEGIN
        GDInstructionOperands9090init9029090hOO(this, l90scene, l90game);
        IF jr90exc # NIL THEN RETURN END;
        GDInstruction9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90type := l90type;
        IF (((((jm90equals9019090hT9090cString(jr90str("DialogueTree::KeyPressed"), l90type) OR jm90equals9019090hT9090cString(jr90str("DialogueTree::KeyReleased"), l90type)) OR jm90equals9019090hT9090cString(jr90str("KeyFromTextPressed"), l90type)) OR jm90equals9019090hT9090cString(jr90str("KeyFromTextReleased"), l90type)) OR jm90equals9019090hT9090cString(jr90str("AnyKeyPressed"), l90type)) OR jm90equals9019090hT9090cString(jr90str("AnyKeyReleased"), l90type)) THEN
            GDGameInputProcessor9090s90registerLetterInput9019090hO(l90scene);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90inverted := l90inverted;
        this.f90channels := l90channels;
        this.f90parameters := l90parameters;
END GDInstruction9090init9069090pOOAOTZAT;
PROCEDURE GDInstruction9090new9069090pOOAOTZAT*(l90scene: Object; l90game: Object; l90channels: JObjArray; l90type: Object; l90inverted: BOOLEAN; l90parameters: JObjArray): Object;
  VAR this: GDInstruction;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInstruction9090init9069090pOOAOTZAT(this, l90scene, l90game, l90channels, l90type, l90inverted, l90parameters);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstruction9090new9069090pOOAOTZAT;
(*jparams GDInstruction__m_withDungeonObject_3__pTTO_rO String,String,GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionDesc) m90withDungeonObject9039090pTTO90rO*(l90name: Object; l90image: Object; l90binding: Object): Object;
BEGIN
        jm90put9029090hTT9090cHashMap(this.f90dungeonImages, l90name, l90image);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDInstruction9090u90withNamedObject9029090hTO(this.jself, l90name, l90binding);
    RETURN NIL;
END m90withDungeonObject9039090pTTO90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withRecolorFrames9019090pAT290rO*(l90names: JObjArray): Object;
BEGIN
        this.f90recolorNames := l90names;
        RETURN this.jself;
    RETURN NIL;
END m90withRecolorFrames9019090pAT290rO;
(*jparams GDInstruction__m_recolor_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90recolor9019090pO90rV*(l90layer: Object);
  VAR
    l90images: JObjArray;
    l90names90j1: JObjArray;
    l90j: INTEGER;
    l90i: INTEGER;
    l90from: INTEGER;
    l90to: INTEGER;
  PROCEDURE jif90N114648(): INTEGER;
  BEGIN
    IF jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 3), jr90str("RandomColor::")) THEN RETURN jm90Random9019090hI9090cGDUtil(this.f90util, 16777215) ELSE RETURN GDInstruction9090s90tintColor9019090hO(GDInstruction9090u90s9019090hI(this.jself, 3)) END;
  END jif90N114648;
BEGIN
        IF (jr90alen(this.f90recolorImages) = 0) THEN
            IF (jr90alen(this.f90recolorNames) = 0) THEN
                jr90throw(IllegalStateException9090new9019090hT(jr90concat(jr90str("Missing Recolorizer frames "), jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90images := jr90newObjArray(jr90alen(this.f90recolorNames));
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < jr90alen(this.f90recolorNames)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90names90j1 := jr90toObjArray(this.f90recolorNames.a[l90i]);
                IF jr90exc # NIL THEN RETURN END;
                IF (jr90alen(l90names90j1) = 0) THEN
                    jr90throw(IllegalStateException9090new9019090hT(jr90concat(jr90str("Empty Recolorizer animation "), jr90strI(l90i))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90images.a[l90i] := jr90newObjArray(jr90alen(l90names90j1));
                IF jr90exc # NIL THEN RETURN END;
                l90j := 0;
            WHILE (l90j < jr90alen(l90names90j1)) DO
                IF jr90exc # NIL THEN RETURN END;
                    l90images.a[l90i](JObjArray).a[l90j] := jr90elemObjArray(jm90worldImage9019090hT9090cGDInstructionState(this.f90state, l90names90j1.a[l90j]), 0);
                    IF jr90exc # NIL THEN RETURN END;
                l90j := l90j + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90recolorImages := l90images;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90from := GDInstruction9090s90tintColor9019090hO(GDInstruction9090u90s9019090hI(this.jself, 2));
        IF jr90exc # NIL THEN RETURN END;
        l90to := jif90N114648();
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90recolorizer9090cGDGameLayer(l90layer), GDRecolorizer9090new9039090hOAO2O(jgetf90recolorizer9090cGDGameLayer(l90layer), this.f90recolorImages, Rule9090new9059090hIIDDD(l90from, l90to, GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6))));
        IF jr90exc # NIL THEN RETURN END;
END m90recolor9019090pO90rV;
(*jparams GDInstruction__m_withSliceSource_2__pTT_rO String,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90withSliceSource9029090pTT90rO*(l90name: Object; l90resource: Object): Object;
BEGIN
        jm90put9029090hTT9090cHashMap(this.f90sliceImages, l90name, l90resource);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withSliceSource9029090pTT90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90sliceObjects9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90factory: Object;
    l90source: Object;
    l90path: Object;
    l90image90j1: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90columns: INTEGER;
    l90rows: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90pixels: JIntArray;
    l90surface: JObjArray;
    l90created: BOOLEAN;
    l90h: INTEGER;
    l90scan: INTEGER;
    l90w: INTEGER;
    l90pixel: INTEGER;
    l90part: Object;
    l90x: INTEGER;
    l90y: INTEGER;
  PROCEDURE jif90N115865(): INTEGER;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 6)) THEN RETURN 4 ELSE RETURN 6 END;
  END jif90N115865;
BEGIN
        l90factory := jm90get9019090hO9090cHashMap(this.f90namedObjects, GDInstruction9090u90p9019090hI(this.jself, 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90factory = NIL) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90source := GDInstruction9090u90sourceLayer9019090hO(this.jself, this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((l90source = NIL) OR (~jm90isVisible9009090h9090cGDGameLayer(l90source))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90path := jm90get9019090hT9090cHashMap(this.f90sliceImages, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((l90path = NIL) OR jm90isEmpty9009090h9090cString(l90path)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90image90j1 := GDWorldImage9090s90load9019090hT(l90path);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90width := jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90height := jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90columns := Math9090s90max9029090hII(1, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90rows := Math9090s90max9029090hII(1, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, jif90N115865())));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx := Math9090s90max9029090hIU(1, Math9090s90round9019090hF((jr90d2f(l90width) / jr90d2f(jr90d(jr90d2f(l90columns))))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy := Math9090s90max9029090hIU(1, Math9090s90round9019090hF((jr90d2f(l90height) / jr90d2f(jr90d(jr90d2f(l90rows))))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90pixels := jr90newIntArray((jm90getWidth9009090h9090cImage(l90image90j1) * jm90getHeight9009090h9090cImage(l90image90j1)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90getRGB9079090hAIIIIIII9090cImage(l90image90j1, l90pixels, 0, jm90getWidth9009090h9090cImage(l90image90j1), 0, 0, jm90getWidth9009090h9090cImage(l90image90j1), jm90getHeight9009090h9090cImage(l90image90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90surface := jr90putObj(jr90newObjArray(1), 0, GDWorldImage9090new9019090hO(Image9090s90createRGBImage9049090hAIIIZ(jr90putInt(jr90newIntArray(1), 0, (-1)), 1, 1, TRUE)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90created := FALSE;
        l90y := 0;
        WHILE (l90y < l90height) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90h := Math9090s90min9029090hII((l90height - l90y), l90dy);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90scan := (jr90idiv((((l90y + jr90idiv(l90h, 2))) * jm90getHeight9009090h9090cImage(l90image90j1)), l90height) * jm90getWidth9009090h9090cImage(l90image90j1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90x := 0;
        LOOP
                IF ~((l90x < l90width)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                l90w := Math9090s90min9029090hII((l90width - l90x), l90dx);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90pixel := l90pixels.a[(l90scan + jr90idiv((((l90x + jr90idiv(l90w, 2))) * jm90getWidth9009090h9090cImage(l90image90j1)), l90width))];
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((jr90iushr(l90pixel, 24)) = 0) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90part := jm90create9049090hOIIT9090cGDExtensionObjectList(l90factory, this.f90state, (jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)) + l90x), (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)) + l90y), jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90updateSize9029090hII9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90part), l90w, l90h);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90updateSize9009090h9090cGDGameLayer(l90part);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jr90setget(jgetf90worldImage9090cGDGameLayer(l90part), l90surface);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jr90setget(jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90part)), jm90createTint9019090hI9090cGDUtil(this.f90util, l90pixel));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90setBasicColor9019090hO9090cGDGameLayer(l90part, jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90part)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90part), l90source);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90source), l90part);
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90part);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90created := TRUE;
                    EXIT;
                END;
            l90x := (l90x + l90dx);
            IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            l90y := (l90y + l90dy);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN l90created;
    RETURN FALSE;
END m90sliceObjects9019090pAO90rZ;
(*jparams GDInstruction__m_withNamedObject_2__pTO_rO String,GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionDesc) m90withNamedObject9029090pTO90rO*(l90name: Object; l90binding: Object): Object;
BEGIN
        jm90put9029090hTO9090cHashMap(this.f90namedObjects, l90name, l90binding);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withNamedObject9029090pTO90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withMaskAnchor9029090pDD90rO*(l90x90j1: LONGREAL; l90y90j1: LONGREAL): Object;
BEGIN
        this.f90maskAnchorX := l90x90j1;
        this.f90maskAnchorY := l90y90j1;
        RETURN this.jself;
    RETURN NIL;
END m90withMaskAnchor9029090pDD90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withCreateSource9019090pAO90rO*(l90context: JObjArray): Object;
BEGIN
        this.f90createSource := l90context;
        RETURN this.jself;
    RETURN NIL;
END m90withCreateSource9019090pAO90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withCollisionActionContext9029090pAOI90rO*(l90context: JObjArray; l90secondOffset: INTEGER): Object;
BEGIN
        this.f90collisionContext := l90context;
        this.f90collisionActionOffset := l90secondOffset;
        RETURN this.jself;
    RETURN NIL;
END m90withCollisionActionContext9029090pAOI90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withCollisionTargets9029090pIAO90rO*(l90node: INTEGER; l90context: JObjArray): Object;
BEGIN
        this.f90targetCollision := l90node;
        this.f90collisionContext := l90context;
        RETURN this.jself;
    RETURN NIL;
END m90withCollisionTargets9029090pIAO90rO;
(*jparams GDInstruction__m_withChoices_2__pTAI_rO String,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withChoices9029090pTAI90rO*(l90name: Object; l90bounds: JIntArray): Object;
BEGIN
        this.f90choiceName := l90name;
        this.f90choiceBounds := l90bounds;
        RETURN this.jself;
    RETURN NIL;
END m90withChoices9029090pTAI90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withDrawingStyle9009090p90rO*(): Object;
BEGIN
        this.f90drawingStyle := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withDrawingStyle9009090p90rO;
(*jparams GDInstruction__m_withSelectionBox_2__pOI_rO GDExtensionObjectList,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withSelectionBox9029090pOI90rO*(l90binding: Object; l90color: INTEGER): Object;
BEGIN
        this.f90selectionBoxes := jr90putObj(jr90newObjArray(1), 0, l90binding);
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90boxColor := l90color;
        RETURN this.jself;
    RETURN NIL;
END m90withSelectionBox9029090pOI90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90gridCell9009090p90rZ*(): BOOLEAN;
  VAR
    l90snap: BOOLEAN;
    l90remove: BOOLEAN;
    l90cursorIndex: INTEGER;
    l90maps: Object;
    l90map: Object;
    l90cursor: Object;
    l90cell: INTEGER;
  PROCEDURE jif90N1199216(): INTEGER;
  BEGIN
    IF (l90snap OR l90remove) THEN RETURN 1 ELSE RETURN 3 END;
  END jif90N1199216;
BEGIN
        l90snap := jm90equals9019090hT9090cString(this.f90type, jr90str("TileMapTools::SnapOnTile"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90remove := jm90equals9019090hT9090cString(this.f90type, jr90str("TileMapTools::RemoveTileAtObject"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cursorIndex := jif90N1199216();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, l90cursorIndex), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90maps := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, (l90cursorIndex + 1)), l90maps);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90isEmpty9009090h9090cArrayList(l90maps) OR jm90isEmpty9009090h9090cArrayList(this.f90selection)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90map := jm90get9019090hI9090cArrayList(l90maps, 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cursor := GDInstruction9090u90sourceLayer9019090hO(this.jself, this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cell := jm90at9029090hOO9090cGDMutableGrid(jgetf90grid9090cGDGameLayer(l90map), l90map, l90cursor);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF l90snap THEN
            jm90snap9039090hOOI9090cGDMutableGrid(jgetf90grid9090cGDGameLayer(l90map), l90map, l90cursor, l90cell);
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSIF l90remove THEN
            jm90set9039090hOII9090cGDMutableGrid(jgetf90grid9090cGDGameLayer(l90map), l90map, l90cell, (-1));
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSIF jm90equals9019090hT9090cString(this.f90type, jr90str("TileMapTools::TileIdAtObject")) THEN
            RETURN (this.f90inverted # (((l90cell >= 0) & GDInstruction9090u90matches9029090hII(this.jself, jm90id9019090hI9090cGDMutableGrid(jgetf90grid9090cGDGameLayer(l90map), l90cell), 1))));
        ELSE
            jm90set9039090hOII9090cGDMutableGrid(jgetf90grid9090cGDGameLayer(l90map), l90map, l90cell, jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jm90id9019090hI9090cGDMutableGrid(jgetf90grid9090cGDGameLayer(l90map), l90cell), 1)));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90gridCell9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90withMotionSetting9019090pD90rO*(l90initial: LONGREAL): Object;
BEGIN
        this.f90initialMotionSetting := l90initial;
        RETURN this.jself;
    RETURN NIL;
END m90withMotionSetting9019090pD90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withRoomView9009090p90rO*(): Object;
BEGIN
        this.f90roomView := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withRoomView9009090p90rO;
(*jparams GDInstruction__m_withFloodTiles_1__pO_rO GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionDesc) m90withFloodTiles9019090pO90rO*(l90tiles: Object): Object;
BEGIN
        this.f90floodTiles := jr90putObj(jr90newObjArray(1), 0, l90tiles);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withFloodTiles9019090pO90rO;
(*jparams GDInstruction__m_withBubbleText_2__pOT_rO GDExtensionObjectList,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90withBubbleText9029090pOT90rO*(l90binding: Object; l90initial90j1: Object): Object;
  VAR
    l90count: INTEGER;
    l90labels: JObjArray;
    l90initialValues: JObjArray;
BEGIN
        l90count := jr90alen(this.f90bubbleText);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90labels := jr90newObjArray((l90count + 1));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90initialValues := jr90newObjArray((l90count + 1));
        IF jr90exc # NIL THEN RETURN NIL END;
        System9090s90arraycopy9059090hAOIAOII(this.f90bubbleText, 0, l90labels, 0, l90count);
        IF jr90exc # NIL THEN RETURN NIL END;
        System9090s90arraycopy9059090hATIATII(this.f90bubbleInitial, 0, l90initialValues, 0, l90count);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90labels.a[l90count] := l90binding;
        l90initialValues.a[l90count] := l90initial90j1;
        this.f90bubbleText := l90labels;
        this.f90bubbleInitial := l90initialValues;
        RETURN this.jself;
    RETURN NIL;
END m90withBubbleText9029090pOT90rO;
(*jparams GDInstruction__m_withBubbleColor_2__pTT_rO String,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90withBubbleColor9029090pTT90rO*(l90background: Object; l90tag: Object): Object;
BEGIN
        this.f90bubble := GDChatBubble9090new9029090hTT(l90background, l90tag);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withBubbleColor9029090pTT90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90bubbleString9019090pI90rT*(l90index: INTEGER): Object;
  VAR
    l90label: Object;
    l90layer: Object;
BEGIN
        IF (l90index >= jr90alen(this.f90bubbleText)) THEN
            RETURN jr90str("");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90label := this.f90bubbleText.a[l90index];
        IF (jm90size9009090h9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90label)) = 0) THEN
            l90layer := jm90create9049090hOIIO9090cGDExtensionObjectList(l90label, this.f90state, 0, 0, GDInstruction9090u90s9019090hI(this.jself, 5));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setText9019090hT9090cGDGameLayer(l90layer, this.f90bubbleInitial.a[l90index]);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90label), 0));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90index = 0) THEN
            jr90setget(jgetf90chatBubble9090cGDGameLayer(l90layer), this.f90bubble);
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            jm90nameLayer9019090hO9090cGDChatBubble(this.f90bubble, l90layer);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setX9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), ((-jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) - 32));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90updatePosition9009090h9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90Text9009090h9090cGDGameLayer(l90layer);
    RETURN NIL;
END m90bubbleString9019090pI90rT;
(*jparams GDInstruction__m_withSatellite_1__pO_rO GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionDesc) m90withSatellite9019090pO90rO*(l90binding: Object): Object;
BEGIN
        jm90add9019090hO9090cArrayList(this.f90creationBindings, l90binding);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withSatellite9019090pO90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withOrbit9089090pDDDDDDDZ90rO*(l90quantity: LONGREAL; l90speed: LONGREAL; l90radiusX: LONGREAL; l90radiusY: LONGREAL; l90spin: LONGREAL; l90offset: LONGREAL; l90depth: LONGREAL; l90fillGap: BOOLEAN): Object;
  VAR
    l90defaults: Object;
BEGIN
        l90defaults := Orbit9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90quantity9090cOrbit(l90defaults), l90quantity);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90speed9090cOrbit(l90defaults), l90speed);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90radiusX9090cOrbit(l90defaults), l90radiusX);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90radiusY9090cOrbit(l90defaults), l90radiusY);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90spin9090cOrbit(l90defaults), l90spin);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90angle9090cOrbit(l90defaults), l90offset);
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90depth9090cOrbit(l90defaults), jr90d2i(l90depth));
        IF jr90exc # NIL THEN RETURN NIL END;
        jr90setget(jgetf90fillGap9090cOrbit(l90defaults), l90fillGap);
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90orbitDefaults := l90defaults;
        RETURN this.jself;
    RETURN NIL;
END m90withOrbit9089090pDDDDDDDZ90rO;
(*jparams GDInstruction__m_orbit_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90orbit9019090pO90rV*(l90layer: Object);
  VAR
    l90behaviors: Object;
    l90name: Object;
    l90defaults: Object;
    l90initial90j2: Object;
    l90orbit: Object;
    jsw90N123518: Object;
    jswcont90N123518: BOOLEAN;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(jgetf90orbits9090cGDInstructionState(this.f90state), l90layer)) THEN
            jm90put9029090hOO9090cWeakHashMap(jgetf90orbits9090cGDInstructionState(this.f90state), l90layer, HashMap9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90behaviors := jm90get9019090hO9090cWeakHashMap(jgetf90orbits9090cGDInstructionState(this.f90state), l90layer);
        IF jr90exc # NIL THEN RETURN END;
        l90name := GDInstruction9090u90p9019090hI(this.jself, 1);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hT9090cHashMap(l90behaviors, l90name)) THEN
            l90defaults := this.f90orbitDefaults;
            l90initial90j2 := Orbit9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90quantity9090cOrbit(l90initial90j2), jgetf90quantity9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90speed9090cOrbit(l90initial90j2), jgetf90speed9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90radiusX9090cOrbit(l90initial90j2), jgetf90radiusX9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90radiusY9090cOrbit(l90initial90j2), jgetf90radiusY9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90spin9090cOrbit(l90initial90j2), jgetf90spin9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90angle9090cOrbit(l90initial90j2), jgetf90angle9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90depth9090cOrbit(l90initial90j2), jgetf90depth9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90fillGap9090cOrbit(l90initial90j2), jgetf90fillGap9090cOrbit(l90defaults));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTO9090cHashMap(l90behaviors, l90name, l90initial90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90orbit := jm90get9019090hT9090cHashMap(l90behaviors, l90name);
        IF jr90exc # NIL THEN RETURN END;
        jswcont90N123518 := FALSE;
        jsw90N123518 := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN END;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N123518 = jr90str("SetRadiusX")) THEN
                jr90setget(jgetf90radiusX9090cOrbit(l90orbit), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90radiusX9090cOrbit(l90orbit), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N123518 = jr90str("SetRadiusY")) THEN
                jr90setget(jgetf90radiusY9090cOrbit(l90orbit), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90radiusY9090cOrbit(l90orbit), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N123518 = jr90str("SetQuantity")) THEN
                jr90setget(jgetf90quantity9090cOrbit(l90orbit), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90quantity9090cOrbit(l90orbit), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N123518 = jr90str("SetOrbitAngularSpeed")) THEN
                jr90setget(jgetf90speed9090cOrbit(l90orbit), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90speed9090cOrbit(l90orbit), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N123518 = jr90str("SetSpiningSpeed")) THEN
                jr90setget(jgetf90spin9090cOrbit(l90orbit), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90spin9090cOrbit(l90orbit), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N123518 = jr90str("AnimateOrbitingObjects")) THEN
                IF (~jm90isEmpty9009090h9090cArrayList(this.f90creationBindings)) THEN
                    jm90animate9049090hOOOD9090cOrbit(l90orbit, this.f90state, l90layer, jm90get9019090hI9090cArrayList(this.f90creationBindings, 0), jm90TimeDelta9009090h9090cGDUtil(this.f90util));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(this.f90type));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            EXIT;
        END;
END m90orbit9019090pO90rV;
(*jparams GDInstruction__m_withJoystick_1__pO_rO GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionDesc) m90withJoystick9019090pO90rO*(l90binding: Object): Object;
BEGIN
        jm90add9019090hO9090cArrayList(this.f90creationBindings, l90binding);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withJoystick9019090pO90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withPoint9029090pII90rO*(l90x: INTEGER; l90y: INTEGER): Object;
BEGIN
        this.f90pointOffsetX := l90x;
        this.f90pointOffsetY := l90y;
        RETURN this.jself;
    RETURN NIL;
END m90withPoint9029090pII90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withInstanceFilters9029090pIAI90rO*(l90outputNode: INTEGER; l90inputs: JIntArray): Object;
  VAR
    l90combined: JIntArray;
BEGIN
        IF (l90outputNode >= 0) THEN
            this.f90resultNode := l90outputNode;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jr90alen(this.f90instanceFilters) = 0) THEN
            this.f90instanceFilters := l90inputs;
        ELSIF (jr90alen(l90inputs) > 0) THEN
            l90combined := jr90newIntArray((jr90alen(this.f90instanceFilters) + jr90alen(l90inputs)));
            IF jr90exc # NIL THEN RETURN NIL END;
            System9090s90arraycopy9059090hAIIAIII(this.f90instanceFilters, 0, l90combined, 0, jr90alen(this.f90instanceFilters));
            IF jr90exc # NIL THEN RETURN NIL END;
            System9090s90arraycopy9059090hAIIAIII(l90inputs, 0, l90combined, jr90alen(this.f90instanceFilters), jr90alen(l90inputs));
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90instanceFilters := l90combined;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withInstanceFilters9029090pIAI90rO;
(*jparams GDInstruction__m_withPositionFilter_5__pTZTTZ_rO String,_,String,String,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withPositionFilter9059090pTZTTZ90rO*(l90target: Object; l90horizontal: BOOLEAN; l90op: Object; l90threshold: Object; l90inverted: BOOLEAN): Object;
BEGIN
        GDInstruction9090u90addPositionFilter9059090hTZTTZ(this.jself, l90target, l90horizontal, l90op, l90threshold, l90inverted);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withPositionFilter9059090pTZTTZ90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90parameterCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90alen(this.f90parameters);
    RETURN 0;
END m90parameterCount9009090p90rI;
PROCEDURE (VAR this: GDInstructionDesc) m90p9019090pI90rT*(l90index: INTEGER): Object;
  VAR
    l90value: Object;
  PROCEDURE jif90N125267(): Object;
  BEGIN
    IF (l90index < jr90alen(this.f90parameters)) THEN RETURN this.f90parameters.a[l90index] ELSE RETURN jr90str("") END;
  END jif90N125267;
BEGIN
        l90value := jif90N125267();
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90isEmpty9009090h9090cString(l90value) & (l90index < jr90alen(this.f90behaviorDefaults))) THEN
            RETURN this.f90behaviorDefaults.a[l90index];
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90value;
    RETURN NIL;
END m90p9019090pI90rT;
PROCEDURE (VAR this: GDInstructionDesc) m90n9019090pI90rD*(l90index: INTEGER): LONGREAL;
BEGIN
        RETURN GDInstruction9090u90number9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, l90index));
    RETURN 0.0D0;
END m90n9019090pI90rD;
PROCEDURE (VAR this: GDInstructionDesc) m90s9019090pI90rT*(l90index: INTEGER): Object;
  VAR
    l90expression: Object;
    l90comma: INTEGER;
    l90source90j1: Object;
    l90path: Object;
    l90layers: Object;
    l90anyType: Object;
    l90wrapper: Object;
    l90encoded: Object;
BEGIN
        l90expression := GDInstruction9090u90p9019090hI(this.jself, l90index);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (((jm90startsWith9019090hT9090cString(l90expression, jr90str("ObjectVarToJSON(")) OR jm90startsWith9019090hT9090cString(l90expression, jr90str("this.gdUtil.ObjectVarToJSON(")))) & jm90endsWith9019090hT9090cString(l90expression, jr90str(")"))) THEN
            l90comma := jm90indexOf9019090hC9090cString(l90expression, 44);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90comma > 0) THEN
                l90source90j1 := GDInstruction9090u90structurePath9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, (jm90indexOf9019090hC9090cString(l90expression, 40) + 1), l90comma));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90path := GDInstruction9090u90structurePath9019090hT(this.jself, jm90substring9029090hII9090cString(l90expression, (l90comma + 1), (jm90length9009090h9090cString(l90expression) - 1)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90layers := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN NIL END;
                GDInstruction9090u90collect9029090hTO(this.jself, l90source90j1, l90layers);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jm90isEmpty9009090h9090cArrayList(l90layers) THEN
                    RETURN jr90str("");
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90anyType := jgetf90gdObject9090cGDGameLayer(GDInstruction9090u90sourceLayer9019090hO(this.jself, l90layers));
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, l90path)) THEN
                    RETURN jr90str("");
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90wrapper := JSONArray9090new9009090h();
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9019090hO9090cJSONArray(l90wrapper, GDInstruction9090u90storageJson9019090hO(this.jself, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, l90path)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90encoded := jm90toString9009090h9090cJSONArray(l90wrapper);
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN jm90substring9029090hII9090cString(l90encoded, 1, (jm90length9009090h9090cString(l90encoded) - 1));
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDInstruction9090u90text9019090hT(this.jself, l90expression);
    RETURN NIL;
END m90s9019090pI90rT;
PROCEDURE (VAR this: GDInstructionDesc) m90executeAwaited9019090pAO90rZ*(l90continuation: JObjArray): BOOLEAN;
BEGIN
        jm90request9079090hOOOOOOAO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 0), GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90s9019090hI(this.jself, 3), GDInstruction9090u90p9019090hI(this.jself, 4), GDInstruction9090u90p9019090hI(this.jself, 5), l90continuation);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90executeAwaited9019090pAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90execute9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN GDInstruction9090u90execute9029090hIAO(this.jself, (-1), GDInstruction9090sget90NO90PICK());
    RETURN FALSE;
END m90execute9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90executeIndex9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
BEGIN
        RETURN GDInstruction9090u90execute9029090hIAO(this.jself, l90index, GDInstruction9090sget90NO90PICK());
    RETURN FALSE;
END m90executeIndex9019090pI90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90executePicked9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
BEGIN
        RETURN GDInstruction9090u90execute9029090hIAO(this.jself, (-1), l90picked);
    RETURN FALSE;
END m90executePicked9019090pAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90executeLinkSource9029090pAOI90rZ*(l90picked: JObjArray; l90slot: INTEGER): BOOLEAN;
BEGIN
        IF ((((l90slot < 0) OR (l90slot >= jr90alen(l90picked))) OR (l90picked.a[l90slot] = NIL)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90picked.a[l90slot])) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN GDInstruction9090u90execute9029090hIAO(this.jself, (-1), jr90putObj(jr90newObjArray(1), 0, l90picked.a[l90slot]));
    RETURN FALSE;
END m90executeLinkSource9029090pAOI90rZ;
(*jparams GDInstruction__m_linkCreated_2__pOO_rZ GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90linkCreated9029090pOO90rZ*(l90created90j1: Object; l90source: Object): BOOLEAN;
BEGIN
        IF ((((l90created90j1 = NIL) OR (l90source = NIL)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90created90j1)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90source)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090s90link9029090hOO(l90created90j1, l90source);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90linkCreated9029090pOO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90scaleCreatedText9019090pAO90rZ*(l90created90j2: JObjArray): BOOLEAN;
  VAR
    l90layer: Object;
    jfi90N127704: INTEGER;
    jfit90N127704: JObjArray;
BEGIN
        this.f90context := GDInstruction9090sget90NO90PICK();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90clear9009090h9090cArrayList(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N127704 := l90created90j2;
        jfi90N127704 := 0;
        LOOP
            IF jfi90N127704 >= jfit90N127704.jlen THEN EXIT END;
            l90layer := jfit90N127704.a[jfi90N127704]; jfi90N127704 := jfi90N127704 + 1;
            IF ((l90layer # NIL) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90layer))) THEN
                jm90add9019090hO9090cArrayList(this.f90selection, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        this.f90selected := 0;
        WHILE (this.f90selected < jm90size9009090h9090cArrayList(this.f90selection)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDInstruction9090u90change9019090hO(this.jself, jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected));
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90selected := this.f90selected + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (~jm90isEmpty9009090h9090cArrayList(this.f90selection));
    RETURN FALSE;
END m90scaleCreatedText9019090pAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90executeExtension9059090pATAOAIAJAF90rZ*(l90names90j1: JObjArray; l90objects: JObjArray; l90ints: JIntArray; l90longs: JLongArray; l90floats: JFloatArray): BOOLEAN;
  VAR
    l90first: INTEGER;
    l90argument: Object;
    l90length: INTEGER;
    l90copy: Object;
    l90i: INTEGER;
  PROCEDURE jif90N128117(): INTEGER;
  BEGIN
    IF ((jr90alen(l90names90j1) > 0) & jm90isEmpty9009090h9090cString(l90names90j1.a[0])) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N128117;
BEGIN
        jm90clear9009090h9090cHashMap(this.f90arguments);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90first := jif90N128117();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("BuiltinAsync::ResolveAsyncEventsFunction")) THEN
            IF ((((l90first = 1) & (l90objects # NIL)) & (jr90alen(l90objects) > 0)) & jisa90Runnable(l90objects.a[0])) THEN
                jm90run9009090h9090cRunnable((jcast90Runnable(l90objects.a[0])));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := l90first;
        WHILE (l90i < jr90alen(l90names90j1)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (((l90objects # NIL) & (l90i < jr90alen(l90objects))) & (l90objects.a[l90i] # NIL)) THEN
                l90argument := l90objects.a[l90i];
                IF (jm90equals9019090hT9090cString(this.f90type, jr90str("CopyArgumentToVariable2")) & jm90isArray9009090h(jr90classOf(l90argument))) THEN
                    l90length := Array9090s90getLength9019090hO(l90argument);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90copy := Array9090s90newInstance9029090hUI(jm90getComponentType9009090h(jr90classOf(l90argument)), l90length);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    System9090s90arraycopy9059090hOIOII(l90argument, 0, l90copy, 0, l90length);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90put9029090hTO9090cHashMap(this.f90arguments, l90names90j1.a[l90i], l90copy);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSE
                    jm90put9029090hTO9090cHashMap(this.f90arguments, l90names90j1.a[l90i], l90argument);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF ((l90ints # NIL) & (l90i < jr90alen(l90ints))) THEN
                jm90put9029090hTI9090cHashMap(this.f90arguments, l90names90j1.a[l90i], l90ints.a[l90i]);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF ((l90floats # NIL) & (l90i < jr90alen(l90floats))) THEN
                jm90put9029090hTF9090cHashMap(this.f90arguments, l90names90j1.a[l90i], l90floats.a[l90i]);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF ((l90longs # NIL) & (l90i < jr90alen(l90longs))) THEN
                jm90put9029090hTJ9090cHashMap(this.f90arguments, l90names90j1.a[l90i], l90longs.a[l90i]);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN GDInstruction9090u90execute9009090h(this.jself);
    RETURN FALSE;
END m90executeExtension9059090pATAOAIAJAF90rZ;
(*jparams GDInstruction__m_storagePicked_2__pOAO_rZ Object,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90storagePicked9029090pOAO90rZ*(l90client: Object; l90layers90j1: JObjArray): BOOLEAN;
  VAR
    jres90N12996099: Object;
    jexc90N12996099: Object;
    jtbrk90N12996099: BOOLEAN;
    jtcont90N12996099: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N12996099();
  BEGIN
            jretv := GDInstruction9090u90storage9019090hO(this.jself, jcast90AbeClientInformationInterface(l90client)); jret := TRUE; RETURN;
  END jtry90N12996099;
BEGIN
        this.f90context := l90layers90j1;
        jtbrk90N12996099 := FALSE; jtcont90N12996099 := FALSE; jres90N12996099 := NIL;
        jtry90N12996099(); jres90N12996099 := jr90takeExc();
        IF jres90N12996099 # NIL THEN
            jexc90N12996099 := jr90excObj(jres90N12996099);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF TRUE THEN
            this.f90context := GDInstruction9090sget90NO90PICK();
            IF jr90exc # NIL THEN RETURN FALSE END;
                jr90throw(jres90N12996099);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
        END;
            this.f90context := GDInstruction9090sget90NO90PICK();
            IF jr90exc # NIL THEN RETURN FALSE END;
        IF jret THEN RETURN jretv END;
    RETURN FALSE;
END m90storagePicked9029090pOAO90rZ;
(*jparams GDInstruction__m_storageExists_1__pO_rZ Object*)
PROCEDURE (VAR this: GDInstructionDesc) m90storageExists9019090pO90rZ*(l90client: Object): BOOLEAN;
BEGIN
        RETURN GDInstruction9090u90storagePicked9029090hOAO(this.jself, l90client, GDInstruction9090sget90NO90PICK());
    RETURN FALSE;
END m90storageExists9019090pO90rZ;
(*jparams GDInstruction__m_withSavedVariable_2__pTZ_rO String,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withSavedVariable9029090pTZ90rO*(l90name: Object; l90global: BOOLEAN): Object;
BEGIN
        IF (this.f90saveBindings = GDInstruction9090sget90NO90SAVE90BINDINGS()) THEN
            this.f90saveBindings := Definition9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90variable9029090hTZ9090cDefinition(this.f90saveBindings, l90name, l90global);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withSavedVariable9029090pTZ90rO;
(*jparams GDInstruction__m_withSavedSprite_4__pTOZT_rO String,GDExtensionObjectList,_,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90withSavedSprite9049090pTOZT90rO*(l90name: Object; l90factory: Object; l90standard: BOOLEAN; l90profiles: Object): Object;
BEGIN
        IF (this.f90saveBindings = GDInstruction9090sget90NO90SAVE90BINDINGS()) THEN
            this.f90saveBindings := Definition9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90anyType9049090hTOZT9090cDefinition(this.f90saveBindings, l90name, l90factory, l90standard, l90profiles);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withSavedSprite9049090pTOZT90rO;
(*jparams GDInstruction__m_storage_1__pO_rZ AbeClientInformationInterface*)
PROCEDURE (VAR this: GDInstructionDesc) m90storage9019090pO90rZ*(l90client90j1: Object): BOOLEAN;
  VAR
    l90cache: BOOLEAN;
    l90record: Object;
    l90current: Object;
    l90key: Object;
    l90split: INTEGER;
    l90group: Object;
    l90text: Object;
    l90serialized: Object;
    l90path: Object;
BEGIN
        IF (jm90equals9019090hT9090cString(jr90str("SaveState::CreateGameSaveStateInStorage"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("SaveState::RestoreGameSaveStateFromStorage"), this.f90type)) THEN
            jm90run9089090hOOOOOOZO9090cGDSceneSave(jgetf90saves9090cGDInstructionState(this.f90state), this.f90state, this.f90scene, this.f90game, this.f90saveBindings, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), jm90equals9019090hT9090cString(jr90str("SaveState::CreateGameSaveStateInStorage"), this.f90type), l90client90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("DeleteFichier"), this.f90type) THEN
            jm90deleteStorage9029090hOO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 0), l90client90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cache := jm90equals9019090hT9090cString(this.f90type, jr90str("LoadFile"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90record := jm90load9039090hOOZ9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 0), l90client90j1, l90cache);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("GroupExists"), this.f90type) THEN
            l90current := l90record;
            l90key := GDInstruction9090u90s9019090hI(this.jself, 1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            WHILE (~jm90has9019090hT9090cJSONObject(l90current, l90key)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90split := jm90indexOf9019090hC9090cString(l90key, 47);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90split < 0) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90group := jm90substring9029090hII9090cString(l90key, 0, l90split);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((~jm90has9019090hT9090cJSONObject(l90current, l90group)) OR (~(jisa90JSONObject(jm90get9019090hT9090cJSONObject(l90current, l90group))))) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90current := jm90getJSONObject9019090hT9090cJSONObject(l90current, l90group);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90key := jm90substring9019090hI9090cString(l90key, (l90split + 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("EcrireFichierExp"), this.f90type) THEN
            jm90storeValue9059090hOOODO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 0), l90record, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2), l90client90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("EcrireFichierTxt"), this.f90type) THEN
            l90text := GDInstruction9090u90p9019090hI(this.jself, 2);
            IF jr90exc # NIL THEN RETURN FALSE END;
            
            IF (((jm90startsWith9019090hT9090cString(l90text, jr90str("ToJSON(")) OR jm90startsWith9019090hT9090cString(l90text, jr90str("this.gdUtil.ToJSON(")))) & jm90endsWith9019090hT9090cString(l90text, jr90str(")"))) THEN
                l90path := GDInstruction9090u90structurePath9019090hT(this.jself, jm90substring9029090hII9090cString(l90text, (jm90indexOf9019090hC9090cString(l90text, 40) + 1), (jm90length9009090h9090cString(l90text) - 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90serialized := jm90toString9009090h9090cObject(GDInstruction9090u90storageJson9019090hO(this.jself, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90path), l90path)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                l90serialized := GDInstruction9090u90s9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90storeValue9059090hOOOTO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 0), l90record, GDInstruction9090u90s9019090hI(this.jself, 1), l90serialized, l90client90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (l90cache OR GDInstruction9090u90readNumber9029090hOO(this.jself, l90record, GDInstruction9090u90s9019090hI(this.jself, 1)));
    RETURN FALSE;
END m90storage9019090pO90rZ;
(*jparams GDInstruction__m_storageJson_1__pO_rO Object*)
PROCEDURE (VAR this: GDInstructionDesc) m90storageJson9019090pO90rO*(l90value90j1: Object): Object;
  VAR
    l90fields: Object;
    l90entry: Object;
    l90items: Object;
    l90index: INTEGER;
    l90key: Object;
    l90field: Object;
    l90member: Object;
    jfi90N132431: INTEGER;
    jfit90N132431: Object;
    jfi90N1329946: INTEGER;
    jfit90N1329946: Object;
    jfi90N133435: INTEGER;
    jfit90N133435: JObjArray;
BEGIN
        IF (l90value90j1 = NIL) THEN
            RETURN Integer9090s90valueOf9019090hI(0);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90Map(l90value90j1) THEN
            l90fields := JSONObject9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jfit90N132431 := jm90iterator9009090h(jm90entrySet9009090h9090cMap((jcast90Map(l90value90j1))));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N132431 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N132431) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90entry := jm90next9009090h9090cIterator(jfit90N132431);
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9029090hTO9090cJSONObject(l90fields, jm90toString9009090h9090cObject(jm90getKey9009090h9090cMap90Entry(l90entry)), GDInstruction9090u90storageJson9019090hO(this.jself, jm90getValue9009090h9090cMap90Entry(l90entry)));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            RETURN l90fields;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90isArray9009090h(jr90classOf(l90value90j1)) THEN
            l90items := JSONArray9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := 0;
            WHILE (l90index < Array9090s90getLength9019090hO(l90value90j1)) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9019090hO9090cJSONArray(l90items, GDInstruction9090u90storageJson9019090hU(this.jself, Array9090s90get9029090hOI(l90value90j1, l90index)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN l90items;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90GDStructure(l90value90j1) THEN
            l90fields := JSONObject9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jfit90N1329946 := jm90iterator9009090h(jm90getDeclaredFields9009090h(jr90classOf(l90value90j1)));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N1329946 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1329946) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                LOOP
                    l90field := jm90next9009090h9090cIterator(jfit90N1329946);
                    IF jr90exc # NIL THEN RETURN NIL END;
                l90key := jm90getName9009090h9090cField(l90field);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF ((((~Modifier9090s90isPublic9019090hU(jm90getModifiers9009090h9090cField(l90field))) OR Modifier9090s90isStatic9019090hU(jm90getModifiers9009090h9090cField(l90field))) OR jm90isSynthetic9009090h9090cField(l90field)) OR ((jm90endsWith9019090hT9090cString(l90key, jr90str("Index")) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90value90j1, jm90substring9029090hII9090cString(l90key, 0, (jm90length9009090h9090cString(l90key) - 5)))))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                IF ((~jm90endsWith9019090hT9090cString(l90key, jr90str("JSONObject"))) & (~jm90endsWith9019090hT9090cString(l90key, jr90str("JSONArray")))) THEN
                    jm90put9029090hTO9090cJSONObject(l90fields, l90key, GDInstruction9090u90storageJson9019090hO(this.jself, jm90get9019090hO9090cField(l90field, l90value90j1)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                    EXIT;
                END;
            END;
            jfit90N133435 := jm90structureKeys9029090hOAT9090cGDInstructionVariables(this.f90variables, l90value90j1, jr90newObjArray(0));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N133435 := 0;
            LOOP
                IF jfi90N133435 >= jfit90N133435.jlen THEN EXIT END;
                l90member := jfit90N133435.a[jfi90N133435]; jfi90N133435 := jfi90N133435 + 1;
                IF (~jm90has9019090hT9090cJSONObject(l90fields, l90member)) THEN
                    jm90put9029090hTO9090cJSONObject(l90fields, l90member, GDInstruction9090u90storageJson9019090hO(this.jself, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90value90j1, l90member)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            RETURN l90fields;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90value90j1;
    RETURN NIL;
END m90storageJson9019090pO90rO;
(*jparams GDInstruction__m_readNumber_2__pOT_rZ JSONObject,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90readNumber9029090pOT90rZ*(l90record: Object; l90path: Object): BOOLEAN;
  VAR
    l90current: Object;
    l90key: Object;
    l90slash: INTEGER;
    l90segment: Object;
    l90value90j1: Object;
    l90number: LONGREAL;
    l90invalid: Object;
    jres90N1347299: Object;
    jexc90N1347299: Object;
    jtbrk90N1347299: BOOLEAN;
    jtcont90N1347299: BOOLEAN;
  PROCEDURE jtry90N1347299();
  BEGIN
            l90number := Double9090s90parseDouble9019090hT(jm90toString9009090h9090cObject(l90value90j1));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N1347299;
BEGIN
        l90current := l90record;
        l90key := l90path;
        WHILE (~jm90has9019090hT9090cJSONObject(l90current, l90key)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90slash := jm90indexOf9019090hC9090cString(l90key, 47);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90slash < 0) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90segment := jm90substring9029090hII9090cString(l90key, 0, l90slash);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((~jm90has9019090hT9090cJSONObject(l90current, l90segment)) OR (~(jisa90JSONObject(jm90get9019090hT9090cJSONObject(l90current, l90segment))))) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90current := jm90getJSONObject9019090hT9090cJSONObject(l90current, l90segment);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90key := jm90substring9019090hI9090cString(l90key, (l90slash + 1));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jisa90JSONObject(jm90get9019090hT9090cJSONObject(l90current, l90key)) THEN
            l90current := jm90getJSONObject9019090hT9090cJSONObject(l90current, l90key);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90key := jr90str("value");
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90has9019090hT9090cJSONObject(l90current, l90key)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90value90j1 := jm90get9019090hT9090cJSONObject(l90current, l90key);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(jr90str("ReadStringFromStorage"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("LireFichierTxt"), this.f90type)) THEN
            jm90set9039090hOOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 3)), GDInstruction9090u90p9019090hI(this.jself, 3), jm90toString9009090h9090cObject(l90value90j1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((~(jisa90Number(l90value90j1))) & (~(jisa90String(l90value90j1)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        
        jtbrk90N1347299 := FALSE; jtcont90N1347299 := FALSE; jres90N1347299 := NIL;
        jtry90N1347299(); jres90N1347299 := jr90takeExc();
        IF jres90N1347299 # NIL THEN
            jexc90N1347299 := jr90excObj(jres90N1347299);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90NumberFormatException(jexc90N1347299) THEN
                l90invalid := jexc90N1347299;
            RETURN FALSE;
            ELSE
                jr90throw(jres90N1347299);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF (Double9090s90isNaN9019090hD(l90number) OR Double9090s90isInfinite9019090hD(l90number)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOOD9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 3), l90number);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90readNumber9029090pOT90rZ;
(*jparams GDInstruction__s_copyValue_1__pO Object*)
PROCEDURE GDInstruction9090s90copyValue9019090pO*(l90source90j2: Object): Object;
  VAR
    l90result: Object;
    l90values: Object;
    l90key90j1: Object;
    l90copy90j1: Object;
    l90child: Object;
    l90length: INTEGER;
    l90component: Object;
    l90copy: Object;
    l90i: INTEGER;
    jfi90N135235: INTEGER;
    jfit90N135235: Object;
    jfi90N1354799: INTEGER;
    jfit90N1354799: Object;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90Map(l90source90j2) THEN
            l90result := HashMap9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            l90values := jcast90Map(l90source90j2);
            IF jr90exc # NIL THEN RETURN NIL END;
            jfit90N135235 := jm90iterator9009090h(jm90keySet9009090h9090cMap(l90values));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N135235 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N135235) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90key90j1 := jm90next9009090h9090cIterator(jfit90N135235);
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90put9029090hTO9090cHashMap(l90result, jm90toString9009090h9090cObject(l90key90j1), GDInstruction9090s90copyValue9019090hO(jm90get9019090hO9090cMap(l90values, l90key90j1)));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            RETURN l90result;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90ArrayList(l90source90j2) THEN
            l90copy90j1 := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jfit90N1354799 := jm90iterator9009090h(jcast90ArrayList(l90source90j2));
            IF jr90exc # NIL THEN RETURN NIL END;
            jfi90N1354799 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1354799) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90child := jm90next9009090h9090cIterator(jfit90N1354799);
                IF jr90exc # NIL THEN RETURN NIL END;
                jm90add9019090hO9090cArrayList(l90copy90j1, GDInstruction9090s90copyValue9019090hO(l90child));
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            RETURN l90copy90j1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90isArray9009090h(jr90classOf(l90source90j2)) THEN
            l90length := Array9090s90getLength9019090hO(l90source90j2);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90component := jm90getComponentType9009090h(jr90classOf(l90source90j2));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90copy := Array9090s90newInstance9029090hOI(l90component, l90length);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90isPrimitive9009090h9090cClass(l90component) THEN
                System9090s90arraycopy9059090hOIOII(l90source90j2, 0, l90copy, 0, l90length);
                IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                l90i := 0;
                WHILE (l90i < l90length) DO
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90child := Array9090s90get9029090hOI(l90source90j2, l90i);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (l90child # NIL) THEN
                        Array9090s90set9039090hOIO(l90copy, l90i, GDInstruction9090s90copyValue9019090hO(l90child));
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN l90copy;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90source90j2;
    RETURN NIL;
END GDInstruction9090s90copyValue9019090pO;
(*jparams GDInstruction__m_copyToArgument_2__pTT_rZ String,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90copyToArgument9029090pTT90rZ*(l90argument90j1: Object; l90source90j1: Object): BOOLEAN;
  VAR
    l90target90j1: Object;
    l90owner: Object;
    l90copy: Object;
    l90path: Object;
    l90destination: Object;
    l90destination90j1: Object;
  PROCEDURE jif90N136382(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("CopyVariableToArgument")) THEN RETURN this.f90scene ELSE RETURN GDInstruction9090u90owner9019090hT(this.jself, l90source90j1) END;
  END jif90N136382;
BEGIN
        l90target90j1 := jm90get9019090hT9090cHashMap(this.f90arguments, GDInstructionOperands9090s90unquote9019090hT(l90argument90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90target90j1 = NIL) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90owner := jif90N136382();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90source90j1)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90copy := GDInstruction9090s90copyValue9019090hO(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90source90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jisa90String(l90target90j1) THEN
            l90path := jcast90String(l90target90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90path), l90path, l90copy);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jisa90Map(l90target90j1) & jisa90Map(l90copy)) THEN
            l90destination := jcast90Map(l90target90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90clear9009090h9090cMap(l90destination);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90putAll9019090hO9090cMap(l90destination, jcast90Map(l90copy));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jisa90ArrayList(l90target90j1) & jisa90ArrayList(l90copy)) THEN
            l90destination90j1 := jcast90ArrayList(l90target90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90clear9009090h9090cArrayList(l90destination90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90addAll9019090hO9090cArrayList(l90destination90j1, jcast90ArrayList(l90copy));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jr90classOf(l90target90j1) = jr90classOf(l90copy)) & jm90isArray9009090h(jr90classOf(l90target90j1))) & (Array9090s90getLength9019090hO(l90target90j1) = Array9090s90getLength9019090hO(l90copy))) THEN
            System9090s90arraycopy9059090hOIOIU(l90copy, 0, l90target90j1, 0, Array9090s90getLength9019090hO(l90copy));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90copyToArgument9029090pTT90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90adjusted9019090pD90rD*(l90original: LONGREAL): LONGREAL;
BEGIN
        RETURN GDInstruction9090u90adjusted9029090hDI(this.jself, l90original, 2);
    RETURN 0.0D0;
END m90adjusted9019090pD90rD;
PROCEDURE (VAR this: GDInstructionDesc) m90adjusted9029090pDI90rD*(l90original: LONGREAL; l90operator: INTEGER): LONGREAL;
  VAR
    l90delta: LONGREAL;
    jsw90N1376997: Object;
    jswcont90N1376997: BOOLEAN;
  PROCEDURE jif90N137864(): LONGREAL;
  BEGIN
    IF (l90delta = jr90d(0.0D0)) THEN RETURN l90original ELSE RETURN (l90original / l90delta) END;
  END jif90N137864;
BEGIN
        l90delta := GDInstruction9090u90n9019090hI(this.jself, (l90operator + 1));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jswcont90N1376997 := FALSE;
        jsw90N1376997 := GDInstruction9090u90p9019090hI(this.jself, l90operator);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N1376997 = jr90str("+")) THEN
                RETURN (l90original + l90delta);
            ELSIF (jsw90N1376997 = jr90str("-")) THEN
                RETURN (l90original - l90delta);
            ELSIF (jsw90N1376997 = jr90str("*")) THEN
                RETURN (l90original * l90delta);
            ELSIF (jsw90N1376997 = jr90str("/")) THEN
                RETURN jif90N137864();
            ELSIF (jsw90N1376997 = jr90str("=")) THEN
                RETURN l90delta;
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Audio operator "), GDInstruction9090u90p9019090hI(this.jself, l90operator))));
                IF jr90exc # NIL THEN RETURN 0.0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            EXIT;
        END;
    RETURN 0.0D0;
END m90adjusted9029090pDI90rD;
PROCEDURE (VAR this: GDInstructionDesc) m90adjustAudioChannel9009090p90rZ*(): BOOLEAN;
  VAR
    l90index: INTEGER;
    l90channel: Object;
    l90music: Object;
    l90volume: LONGREAL;
    l90rounded: INTEGER;
    l90position: LONGREAL;
  PROCEDURE jif90N138170(): Object;
  BEGIN
    IF ((jm90equals9019090hT9090cString(jr90str("ModPlayingOffsetSoundChannel"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("SetSoundChannelPitch"), this.f90type)) OR jm90equals9019090hT9090cString(jr90str("SetSoundChannelVolume"), this.f90type)) THEN RETURN jgetf90soundChannels9090cGDGlobals(this.f90game) ELSE RETURN jgetf90musicChannels9090cGDGlobals(this.f90game) END;
  END jif90N138170;
BEGIN
        l90index := jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90channel := jm90get9019090hI((jif90N138170()), l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90channel = NIL) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(jr90str("ModPitchMusicChannel"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("SetSoundChannelPitch"), this.f90type)) THEN
            GDGlobals9090s90applyPitch9029090hOD(jgetf90player9090cChannel(l90channel), GDInstruction9090u90adjusted9019090hD(this.jself, GDGlobals9090s90pitch9019090hO(l90channel)));
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSIF jm90startsWith9019090hT9090cString(this.f90type, jr90str("ModPlayingOffset")) THEN
            l90position := GDInstruction9090u90adjusted9019090hD(this.jself, (jr90d(jr90d(jm90getMediaTime9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90channel)))) / 1000000.0D0));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90setMediaTime9019090hJ9090cPlayerComposite(jgetf90player9090cChannel(l90channel), jr90d2l(((Math9090s90max9029090hID(0, l90position) * jr90d(1000000)))));
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
            l90music := l90channel;
            l90volume := Math9090s90max9029090hID(0, Math9090s90min9029090hID(100, GDInstruction9090u90adjusted9019090hD(this.jself, (jr90d(jr90d(jgetf90volume9090cChannel(l90music))) + jgetf90volumeFraction9090cChannel(l90music)))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90rounded := jr90l2i(Math9090s90round9019090hD(l90volume));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90rounded # jgetf90volume9090cChannel(l90music)) THEN
                jm90setVolume9019090hI9090cChannel(l90music, l90rounded);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90volume9090cChannel(l90music), l90rounded);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90volumeFraction9090cChannel(l90music), (l90volume - jr90d(jr90d(l90rounded))));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90adjustAudioChannel9009090p90rZ;
(*jparams GDInstruction__m_toggle_2__pOT_rV Object,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90toggle9029090pOT90rV*(l90owner: Object; l90path: Object);
BEGIN
        jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, l90owner, l90path, (~jm90equals9019090hO(TRUE, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90path))));
        IF jr90exc # NIL THEN RETURN END;
END m90toggle9029090pOT90rV;
PROCEDURE (VAR this: GDInstructionDesc) m90matches9029090pDI90rZ*(l90left: LONGREAL; l90op90j1: INTEGER): BOOLEAN;
BEGIN
        RETURN GDInstructionOperands9090s90compare9039090hDOD(l90left, GDInstruction9090u90p9019090hI(this.jself, l90op90j1), GDInstruction9090u90n9019090hI(this.jself, (l90op90j1 + 1)));
    RETURN FALSE;
END m90matches9029090pDI90rZ;
(*jparams GDInstruction__m_readStructure_2__pOO_rV Object,JSONObject*)
PROCEDURE (VAR this: GDInstructionDesc) m90readStructure9029090pOO90rV*(l90destination90j2: Object; l90source90j3: Object);
  VAR
    l90child90j1: Object;
    l90value90j1: Object;
    l90nested: Object;
    l90key90j1: Object;
    jfi90N1399524: INTEGER;
    jfit90N1399524: JObjArray;
BEGIN
        jfit90N1399524 := jm90keysAsArray9009090h9090cJSONObject(l90source90j3);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N1399524 := 0;
        LOOP
            IF jfi90N1399524 >= jfit90N1399524.jlen THEN EXIT END;
            LOOP
                l90key90j1 := jfit90N1399524.a[jfi90N1399524]; jfi90N1399524 := jfi90N1399524 + 1;
            l90child90j1 := jm90toString9009090h9090cObject(l90key90j1);
            IF jr90exc # NIL THEN RETURN END;
            l90value90j1 := jm90get9019090hT9090cJSONObject(l90source90j3, l90child90j1);
            IF jr90exc # NIL THEN RETURN END;
            IF (jisa90JSONObject(l90value90j1) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90destination90j2, l90child90j1)) THEN
                l90nested := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90destination90j2, l90child90j1);
                IF jr90exc # NIL THEN RETURN END;
                IF (((~(jisa90String(l90nested))) & (~(jisa90Number(l90nested)))) & (~(jisa90Boolean(l90nested)))) THEN
                    GDInstruction9090u90readStructure9029090hOO(this.jself, l90nested, jcast90JSONObject(l90value90j1));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, l90destination90j2, l90child90j1, GDInstruction9090u90jsonValue9019090hO(this.jself, l90value90j1));
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
END m90readStructure9029090pOO90rV;
(*jparams GDInstruction__m_jsonValue_1__pO_rO Object*)
PROCEDURE (VAR this: GDInstructionDesc) m90jsonValue9019090pO90rO*(l90item: Object): Object;
  VAR
    l90structure: Object;
    l90array: Object;
    l90values90j1: JObjArray;
    l90i: INTEGER;
BEGIN
        IF (l90item = JSONObject9090sget90NULL()) THEN
            RETURN jr90str("");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90JSONObject(l90item) THEN
            l90structure := HashMap9090new9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            GDInstruction9090u90readStructure9029090hOO(this.jself, l90structure, jcast90JSONObject(l90item));
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN l90structure;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jisa90JSONArray(l90item) THEN
            l90array := jcast90JSONArray(l90item);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90values90j1 := jr90newObjArray(jm90length9009090h9090cJSONArray(l90array));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90i := 0;
            WHILE (l90i < jm90length9009090h9090cJSONArray(l90array)) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90values90j1.a[l90i] := GDInstruction9090u90jsonValue9019090hO(this.jself, jm90get9019090hI9090cJSONArray(l90array, l90i));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN l90values90j1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90item;
    RETURN NIL;
END m90jsonValue9019090pO90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90followGroup9009090p90rZ*(): BOOLEAN;
  VAR
    l90layerName: Object;
    l90left: LONGREAL;
    l90top: LONGREAL;
    l90right: LONGREAL;
    l90bottom: LONGREAL;
    l90anyType: Object;
    l90layer: Object;
    l90width90j1: LONGREAL;
    l90height90j1: LONGREAL;
    l90wrapper90j1: BOOLEAN;
    l90maximum: LONGREAL;
    l90speed: LONGREAL;
    l90ratio: LONGREAL;
    l90screenWidth: INTEGER;
    l90screenHeight: INTEGER;
    l90targetZoom: LONGREAL;
    jfi90N141070: INTEGER;
    jfit90N141070: Object;
  PROCEDURE ^ jif90N141805(): INTEGER;
  PROCEDURE ^ jif90N1418699(): INTEGER;
  PROCEDURE ^ jif90N1419921(): LONGREAL;
  PROCEDURE ^ jif90N14209999(): LONGREAL;
  PROCEDURE jif90N141805(): INTEGER;
  BEGIN
    IF l90wrapper90j1 THEN RETURN 5 ELSE RETURN 4 END;
  END jif90N141805;
  PROCEDURE jif90N1418699(): INTEGER;
  BEGIN
    IF l90wrapper90j1 THEN RETURN 8 ELSE RETURN 5 END;
  END jif90N1418699;
  PROCEDURE jif90N1419921(): LONGREAL;
  BEGIN
    IF (l90speed > jr90d(0.0D0)) THEN RETURN l90speed ELSE RETURN 0.05D0 END;
  END jif90N1419921;
  PROCEDURE jif90N14209999(): LONGREAL;
  BEGIN
    IF (l90maximum = jr90d(0.0D0)) THEN RETURN 1 ELSE RETURN l90maximum END;
  END jif90N14209999;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90layerName := jgetf90gdLayerName(jgetf90gdObject9090cObject(jm90get9019090hI9090cArrayList(this.f90selection, 0)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90left := Double9090sget90POSITIVE90INFINITY();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90top := Double9090sget90POSITIVE90INFINITY();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90right := Double9090sget90NEGATIVE90INFINITY();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90bottom := Double9090sget90NEGATIVE90INFINITY();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N141070 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N141070 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N141070) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N141070);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90left := Math9090s90min9029090hDD(l90left, GDInstructionOperands9090s90property9029090hOT(l90anyType, jr90str("BoundingBoxLeft")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90top := Math9090s90min9029090hDD(l90top, GDInstructionOperands9090s90property9029090hOT(l90anyType, jr90str("BoundingBoxTop")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90right := Math9090s90max9029090hDD(l90right, GDInstructionOperands9090s90property9029090hOT(l90anyType, jr90str("BoundingBoxRight")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90bottom := Math9090s90max9029090hDD(l90bottom, GDInstructionOperands9090s90property9029090hOT(l90anyType, jr90str("BoundingBoxBottom")));
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        IF (~Double9090s90isFinite9019090hD(l90left)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90width90j1 := ((l90right - l90left) + (jr90d(2.0D0) * GDInstruction9090u90n9019090hI(this.jself, 2)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90height90j1 := ((l90bottom - l90top) + (jr90d(2.0D0) * GDInstruction9090u90n9019090hI(this.jself, 3)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90wrapper90j1 := jm90equals9019090hT9090cString(this.f90type, jr90str("FollowObjectsWithCamera::FollowObjectsWithCamera"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90maximum := GDInstruction9090u90n9019090hI(this.jself, jif90N141805());
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90speed := GDInstruction9090u90n9019090hI(this.jself, jif90N1418699());
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90ratio := jif90N1419921();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90screenWidth := jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90screenHeight := jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90targetZoom := Math9090s90min9029090hDD(jif90N14209999(), Math9090s90min9029090hDD((jr90d(l90screenWidth) / Math9090s90max9029090hID(1, l90width90j1)), (jr90d(l90screenHeight) / Math9090s90max9029090hID(1, l90height90j1))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, this.f90scene, jr90str("__FollowObjects.CameraWidth"), l90width90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, this.f90scene, jr90str("__FollowObjects.CameraHeight"), l90height90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, this.f90scene, jr90str("__FollowObjects.CameraZoom"), l90targetZoom);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90easeView9059090hTDDDD9090cGDInstructionState(this.f90state, l90layerName, ((((l90left + l90right) - jr90d(jr90d(l90screenWidth)))) / jr90d(2.0D0)), ((((l90top + l90bottom) - jr90d(jr90d(l90screenHeight)))) / jr90d(2.0D0)), l90targetZoom, l90ratio);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90followGroup9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90copyView9009090p90rZ*(): BOOLEAN;
  VAR
    l90source90j1: Object;
    l90destination90j3: Object;
    l90left90j1: INTEGER;
    l90top90j1: INTEGER;
  PROCEDURE ^ jif90N142711(): INTEGER;
  PROCEDURE ^ jif90N142823(): INTEGER;
  PROCEDURE jif90N142711(): INTEGER;
  BEGIN
    IF GDInstruction9090u90copySetting9019090hI(this.jself, 5) THEN RETURN jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90source90j1) ELSE RETURN jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90destination90j3) END;
  END jif90N142711;
  PROCEDURE jif90N142823(): INTEGER;
  BEGIN
    IF GDInstruction9090u90copySetting9019090hI(this.jself, 6) THEN RETURN jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90source90j1) ELSE RETURN jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90destination90j3) END;
  END jif90N142823;
BEGIN
        l90source90j1 := GDInstruction9090u90s9019090hI(this.jself, 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90destination90j3 := GDInstruction9090u90s9019090hI(this.jself, 3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90left90j1 := jif90N142711();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90top90j1 := jif90N142823();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, l90destination90j3, l90left90j1, l90top90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF GDInstruction9090u90copySetting9019090hI(this.jself, 7) THEN
            jm90setCameraZoom9029090hTD9090cGDInstructionState(this.f90state, l90destination90j3, jm90cameraZoom9019090hT9090cGDInstructionState(this.f90state, l90source90j1));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF GDInstruction9090u90copySetting9019090hI(this.jself, 8) THEN
            jm90put9029090hTD9090cHashMap(jgetf90cameraAngles9090cGDInstructionState(this.f90state), l90destination90j3, jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(jgetf90cameraAngles9090cGDInstructionState(this.f90state), l90source90j1, 0.0D0)));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90copyView9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90copySetting9019090pI90rZ*(l90index: INTEGER): BOOLEAN;
  VAR
    l90flag: Object;
BEGIN
        l90flag := GDInstruction9090u90p9019090hI(this.jself, l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((jm90isEmpty9009090h9090cString(l90flag) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), l90flag)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("true"), l90flag)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("oui"), l90flag));
    RETURN FALSE;
END m90copySetting9019090pI90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90travel9029090pIAO90rZ*(l90index: INTEGER; l90picked: JObjArray): BOOLEAN;
  VAR
    l90actor: Object;
    l90minimum: INTEGER;
    l90maximum90j1: INTEGER;
    l90distance: INTEGER;
    l90spread: INTEGER;
    l90direction: LONGREAL;
  PROCEDURE ^ jif90N144018(): INTEGER;
  PROCEDURE ^ jif90N144051(): INTEGER;
  PROCEDURE jif90N144018(): INTEGER;
  BEGIN
    IF (l90minimum = 0) THEN RETURN 100 ELSE RETURN l90minimum END;
  END jif90N144018;
  PROCEDURE jif90N144051(): INTEGER;
  BEGIN
    IF (l90maximum90j1 = 0) THEN RETURN 200 ELSE RETURN l90maximum90j1 END;
  END jif90N144051;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90selected := 0;
        LOOP
            IF ~((this.f90selected < jm90size9009090h9090cArrayList(this.f90selection))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90actor := jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((l90index >= 0) & (l90index # this.f90selected)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jr90alen(l90picked) > 0) & (l90actor # GDInstruction9090u90sourceLayerForTravel9019090hAO(this.jself, l90picked))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jm90speed9019090hO9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90actor) > jr90d(0.0D0)) OR jm90found9019090hO9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90actor)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90minimum := jr90d2i(Math9090s90abs9019090hD(GDInstruction9090u90n9019090hI(this.jself, 3)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90maximum90j1 := jr90d2i(Math9090s90abs9019090hD(GDInstruction9090u90n9019090hI(this.jself, 4)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90distance := jm90RandomInRange9029090hII9090cGDUtil(this.f90util, jif90N144018(), jif90N144051());
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90spread := jr90d2i(((jr90d(180.0D0) * ((jr90d(1.0D0) - GDInstruction9090u90n9019090hI(this.jself, 6))))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90direction := Math9090s90toRadians9019090hD((GDInstruction9090u90n9019090hI(this.jself, 5) + jr90d(jr90d(jm90RandomInRange9029090hII9090cGDUtil(this.f90util, (-l90spread), l90spread)))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90destination9039090hOII9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90actor, (jm90getXP9009090h9090cGDGameLayer(l90actor) + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90distance)) * Math9090s90cos9019090hD(l90direction))))), (jm90getYP9009090h9090cGDGameLayer(l90actor) + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90distance)) * Math9090s90sin9019090hD(l90direction))))));
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            this.f90selected := this.f90selected + 1;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90travel9029090pIAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90sourceLayerForTravel9019090pAO90rO*(l90picked: JObjArray): Object;
  VAR
    l90layer: Object;
    jfi90N1446990: INTEGER;
    jfit90N1446990: JObjArray;
BEGIN
        jfit90N1446990 := l90picked;
        jfi90N1446990 := 0;
        LOOP
            IF jfi90N1446990 >= jfit90N1446990.jlen THEN EXIT END;
            l90layer := jfit90N1446990.a[jfi90N1446990]; jfi90N1446990 := jfi90N1446990 + 1;
            IF ((l90layer # NIL) & jm90contains9019090hO9090cArrayList(this.f90selection, l90layer)) THEN
                RETURN l90layer;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
    RETURN NIL;
END m90sourceLayerForTravel9019090pAO90rO;
(*jparams GDInstruction__m_withSceneCondition_2__pOI_rO GDNode,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withSceneCondition9029090pOI90rO*(l90node90j1: Object; l90count: INTEGER): Object;
BEGIN
        jm90put9029090hTO9090cHashMap(this.f90behaviorExpressions, this.f90type, l90node90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90sceneConditionArguments := l90count;
        RETURN this.jself;
    RETURN NIL;
END m90withSceneCondition9029090pOI90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90evaluateSceneCondition9029090pIAO90rZ*(l90index: INTEGER; l90picked: JObjArray): BOOLEAN;
  VAR
    l90node90j1: Object;
    l90layer: Object;
    l90i: INTEGER;
BEGIN
        l90node90j1 := jm90get9019090hT9090cHashMap(this.f90behaviorExpressions, this.f90type);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (this.f90sceneConditionArguments = 0) THEN
            jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90node90j1, jr90newObjArray(1), jr90newIntArray(1), jr90newLongArray(1), jr90newFloatArray(1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (this.f90inverted # jm90equals9019090hO(TRUE, jm90getReturnValue9009090h9090cGDNode(l90node90j1)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cArrayList(this.f90selection))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90layer := jm90get9019090hI9090cArrayList(this.f90selection, l90i);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((l90index >= 0) & (l90index # l90i)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jr90alen(l90picked) > 0) & (GDInstruction9090u90sourceLayer9019090hO(this.jself, this.f90selection) # l90layer)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90node90j1, jr90putObj(jr90putObj(jr90newObjArray(2), 0, jr90str("")), 1, l90layer), jr90newIntArray(2), jr90newLongArray(2), jr90newFloatArray(2));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hO(TRUE, jm90getReturnValue9009090h9090cGDNode(l90node90j1)) THEN
                RETURN (~this.f90inverted);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        RETURN this.f90inverted;
    RETURN FALSE;
END m90evaluateSceneCondition9029090pIAO90rZ;
(*jparams GDInstruction__m_withSettingsClient_1__pO_rO AbeClientInformationInterface*)
PROCEDURE (VAR this: GDInstructionDesc) m90withSettingsClient9019090pO90rO*(l90client90j1: Object): Object;
BEGIN
        jm90bind9019090hO9090cValues(jgetf90dialogs9090cGDInstructionState(this.f90state), l90client90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withSettingsClient9019090pO90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withFloatingLabel9029090pDD90rO*(l90distance90j1: LONGREAL; l90seconds: LONGREAL): Object;
BEGIN
        this.f90noticeDistance := l90distance90j1;
        this.f90noticeSeconds := l90seconds;
        RETURN this.jself;
    RETURN NIL;
END m90withFloatingLabel9029090pDD90rO;
(*jparams GDInstruction__m_afterDirectoryCreation_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionDesc) m90afterDirectoryCreation9019090pT90rO*(l90result90j1: Object): Object;
BEGIN
        this.f90directoryResult := l90result90j1;
        RETURN this.jself;
    RETURN NIL;
END m90afterDirectoryCreation9019090pT90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90transition9019090pZ90rZ*(l90start: BOOLEAN): BOOLEAN;
  VAR
    l90matched: BOOLEAN;
    l90color90j1: Object;
    l90layer: Object;
    jfi90N1464992: INTEGER;
    jfit90N1464992: Object;
  PROCEDURE ^ jif90N1467399(): INTEGER;
  PROCEDURE ^ jif90N146844(): INTEGER;
  PROCEDURE jif90N1467399(): INTEGER;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90color90j1) THEN RETURN 0 ELSE RETURN GDRichText9090s90rgb9019090hT(l90color90j1) END;
  END jif90N1467399;
  PROCEDURE jif90N146844(): INTEGER;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 6)) THEN RETURN 255 ELSE RETURN jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 6)) END;
  END jif90N146844;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90matched := FALSE;
        jfit90N1464992 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N1464992 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1464992) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N1464992);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~l90start) THEN
                l90matched := (l90matched OR ((jr90alen(jgetf90transition9090cGDGameLayer(l90layer)) # 0) & jm90ended9009090h9090cGDFlashTransition(jr90elemObjArray(jgetf90transition9090cGDGameLayer(l90layer), 0))));
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF ((jr90alen(jgetf90transition9090cGDGameLayer(l90layer)) = 0) OR jm90ended9009090h9090cGDFlashTransition(jr90elemObjArray(jgetf90transition9090cGDGameLayer(l90layer), 0))) THEN
                l90color90j1 := GDInstruction9090u90s9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jr90setget(jgetf90transition9090cGDGameLayer(l90layer), jr90putObj(jr90newObjArray(1), 0, GDFlashTransition9090new9069090hOIDOOI(this.f90state, jif90N1467399(), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), GDInstruction9090u90s9019090hI(this.jself, 5), jif90N146844())));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90matched := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN (this.f90inverted # l90matched);
    RETURN FALSE;
END m90transition9019090pZ90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90dialogueBox9009090p90rZ*(): BOOLEAN;
  VAR
    l90operation: Object;
    l90frame: LONGINT;
    l90matches: BOOLEAN;
    l90box: Object;
    l90layer: Object;
    jfi90N147382: INTEGER;
    jfit90N147382: Object;
    jsw90N147525: Object;
    jswcont90N147525: BOOLEAN;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90operation := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(this.f90state);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90matches := FALSE;
        jfit90N147382 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N147382 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N147382) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N147382);
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90box := jgetf90dialogueBox9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90box = GDDialogueBox9090sget90EMPTY()) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90input9029090hOO9090cGDDialogueBox(l90box, this.f90state, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jswcont90N147525 := FALSE;
            jsw90N147525 := l90operation;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N147525 = jr90str("IsOpen")) THEN
                    l90matches := (l90matches OR jm90isOpen9009090h9090cGDDialogueBox(l90box));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("IsTyping")) THEN
                    l90matches := (l90matches OR jm90typing9009090h9090cGDDialogueBox(l90box));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("IsWaitingForChoice")) THEN
                    l90matches := (l90matches OR jm90waiting9009090h9090cGDDialogueBox(l90box));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("WasFinished")) THEN
                    l90matches := (l90matches OR jm90finished9019090hJ9090cGDDialogueBox(l90box, l90frame));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("HasJustAdvanced")) THEN
                    l90matches := (l90matches OR jm90advanced9019090hJ9090cGDDialogueBox(l90box, l90frame));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("WasTypedCharacter")) THEN
                    l90matches := (l90matches OR jm90typed9019090hJ9090cGDDialogueBox(l90box, l90frame));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("WasChoicePicked")) THEN
                    l90matches := (l90matches OR jm90chose9019090hJ9090cGDDialogueBox(l90box, l90frame));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("IsChoicePicked")) THEN
                    l90matches := (l90matches OR (jm90chose9019090hJ9090cGDDialogueBox(l90box, l90frame) & jm90equals9019090hO9090cString(jm90picked9019090hJ9090cGDDialogueBox(l90box, l90frame), GDInstruction9090u90s9019090hI(this.jself, 1))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N147525 := TRUE; EXIT;
                ELSIF (jsw90N147525 = jr90str("Open")) THEN
                    jm90open9019090hO9090cGDDialogueBox(l90box, this.f90state);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("Close")) THEN
                    jm90close9019090hO9090cGDDialogueBox(l90box, this.f90state);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("Clear")) THEN
                    jm90clear9009090h9090cGDDialogueBox(l90box);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("SkipTyping")) THEN
                    jm90skip9009090h9090cGDDialogueBox(l90box);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("Advance")) THEN
                    jm90advance9019090hO9090cGDDialogueBox(l90box, this.f90state);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("AddLine")) OR (jsw90N147525 = jr90str("ShowLine")) THEN
                    jm90addLine9059090hOOOOZ9090cGDDialogueBox(l90box, this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90s9019090hI(this.jself, 3), jm90equals9019090hT9090cString(l90operation, jr90str("ShowLine")));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("AddChoice")) THEN
                    jm90addChoice9029090hOO9090cGDDialogueBox(l90box, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("SetTypingSpeed")) THEN
                    jm90setSpeed9019090hD9090cGDDialogueBox(l90box, GDInstruction9090u90n9019090hI(this.jself, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("SetShouldPauseGame")) THEN
                    jm90setPause9029090hOZ9090cGDDialogueBox(l90box, this.f90state, (jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N147525 = jr90str("SetShouldShowPortrait")) THEN
                    jm90setPortrait9019090hZ9090cGDDialogueBox(l90box, (jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSE
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jswcont90N147525 THEN EXIT END;
            l90matches := TRUE;
                EXIT;
            END;
        END;
        RETURN (this.f90inverted # l90matches);
    RETURN FALSE;
END m90dialogueBox9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90withGamepadTester9059090pAT2IIII90rO*(l90controls: JObjArray; l90width: INTEGER; l90height: INTEGER; l90sceneWidth: INTEGER; l90sceneHeight: INTEGER): Object;
BEGIN
        this.f90testerControls := l90controls;
        this.f90testerWidth := l90width;
        this.f90testerHeight := l90height;
        this.f90testerSceneWidth := l90sceneWidth;
        this.f90testerSceneHeight := l90sceneHeight;
        RETURN this.jself;
    RETURN NIL;
END m90withGamepadTester9059090pAT2IIII90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90weaponHud9009090p90rZ*(): BOOLEAN;
  VAR
    l90operation: Object;
    l90matched: BOOLEAN;
    l90hud: Object;
    l90layer: Object;
    jfi90N1499680: INTEGER;
    jfit90N1499680: Object;
    jsw90N1499781: Object;
    jswcont90N1499781: BOOLEAN;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90operation := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90matched := FALSE;
        jfit90N1499680 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N1499680 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1499680) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N1499680);
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90hud := jgetf90weaponHud9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90hud = GDWeaponHud9090sget90EMPTY()) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jswcont90N1499781 := FALSE;
            jsw90N1499781 := l90operation;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1499781 = jr90str("WasWeaponChanged")) THEN
                    l90matched := (l90matched OR jm90changed9029090hOO9090cGDWeaponHud(l90hud, this.f90state, l90layer));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N1499781 := TRUE; EXIT;
                ELSIF (jsw90N1499781 = jr90str("SetSlot")) THEN
                    jm90setSlot9069090hIOIIIZ9090cGDWeaponHud(l90hud, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), GDInstruction9090u90s9019090hI(this.jself, 3), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 5)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 6)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 7)), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 8)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 8))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1499781 = jr90str("SelectSlot")) THEN
                    jm90select9029090hIJ9090cGDWeaponHud(l90hud, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), jm90frameIndex9009090h9090cGDInstructionState(this.f90state));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1499781 = jr90str("SetAmmo")) THEN
                    jm90ammo9039090hIII9090cGDWeaponHud(l90hud, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1499781 = jr90str("SetReloadTimeLeft")) THEN
                    jm90reload9029090hDD9090cGDWeaponHud(l90hud, GDInstruction9090u90n9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1499781 = jr90str("TriggerFireFlash")) OR (jsw90N1499781 = jr90str("TriggerEmptyFlash")) THEN
                    jm90flash9029090hJZ9090cGDWeaponHud(l90hud, System9090s90currentTimeMillis9009090h(), jm90equals9019090hT9090cString(l90operation, jr90str("TriggerEmptyFlash")));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSE
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jswcont90N1499781 THEN EXIT END;
            l90matched := TRUE;
                EXIT;
            END;
        END;
        RETURN (this.f90inverted # l90matched);
    RETURN FALSE;
END m90weaponHud9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90upgradePicker9009090p90rZ*(): BOOLEAN;
  VAR
    l90operation: Object;
    l90frame: LONGINT;
    l90matches: BOOLEAN;
    l90picker: Object;
    l90layer: Object;
    jfi90N1508499: INTEGER;
    jfit90N1508499: Object;
    jsw90N15099992: Object;
    jswcont90N15099992: BOOLEAN;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90operation := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(this.f90state);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90matches := FALSE;
        jfit90N1508499 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N1508499 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1508499) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N1508499);
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90picker := jgetf90upgradePicker9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90picker = GDUpgradePicker9090sget90EMPTY()) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90input9029090hOO9090cGDUpgradePicker(l90picker, this.f90state, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jswcont90N15099992 := FALSE;
            jsw90N15099992 := l90operation;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N15099992 = jr90str("IsOpen")) THEN
                    l90matches := (l90matches OR jm90isOpen9009090h9090cGDUpgradePicker(l90picker));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N15099992 := TRUE; EXIT;
                ELSIF (jsw90N15099992 = jr90str("WasCardPicked")) THEN
                    l90matches := (l90matches OR jm90wasPicked9019090hJ9090cGDUpgradePicker(l90picker, l90frame));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N15099992 := TRUE; EXIT;
                ELSIF (jsw90N15099992 = jr90str("IsCardPicked")) THEN
                    l90matches := (l90matches OR jm90picked9029090hJO9090cGDUpgradePicker(l90picker, l90frame, GDInstruction9090u90s9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N15099992 := TRUE; EXIT;
                ELSIF (jsw90N15099992 = jr90str("WasRerolled")) THEN
                    l90matches := (l90matches OR jm90rerolled9019090hJ9090cGDUpgradePicker(l90picker, l90frame));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N15099992 := TRUE; EXIT;
                ELSIF (jsw90N15099992 = jr90str("Clear")) THEN
                    jm90clear9009090h9090cGDUpgradePicker(l90picker);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N15099992 = jr90str("AddCard")) THEN
                    jm90add9079090hOOOOOOO9090cGDUpgradePicker(l90picker, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90s9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), GDInstruction9090u90s9019090hI(this.jself, 5), GDInstruction9090u90s9019090hI(this.jself, 6), GDInstruction9090u90s9019090hI(this.jself, 7));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N15099992 = jr90str("SetTitle")) THEN
                    jr90setget(jgetf90title9090cGDUpgradePicker(l90picker), GDInstruction9090u90s9019090hI(this.jself, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N15099992 = jr90str("SetSubtitle")) THEN
                    jr90setget(jgetf90subtitle9090cGDUpgradePicker(l90picker), GDInstruction9090u90s9019090hI(this.jself, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N15099992 = jr90str("SetRerollText")) THEN
                    jr90setget(jgetf90rerollText9090cGDUpgradePicker(l90picker), GDInstruction9090u90s9019090hI(this.jself, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N15099992 = jr90str("SetRerollCount")) THEN
                    jr90setget(jgetf90rerolls9090cGDUpgradePicker(l90picker), Math9090s90max9029090hII(0, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N15099992 = jr90str("Open")) THEN
                    jm90open9019090hO9090cGDUpgradePicker(l90picker, this.f90state);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N15099992 = jr90str("Close")) THEN
                    jm90close9019090hO9090cGDUpgradePicker(l90picker, this.f90state);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSE
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jswcont90N15099992 THEN EXIT END;
            l90matches := TRUE;
                EXIT;
            END;
        END;
        RETURN (this.f90inverted # l90matches);
    RETURN FALSE;
END m90upgradePicker9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90inventory9009090p90rZ*(): BOOLEAN;
  VAR
    l90op: Object;
    l90matched: BOOLEAN;
    l90shop: Object;
    l90source90j1: Object;
    l90values90j2: Object;
    l90row: Object;
    l90i: INTEGER;
    l90path: Object;
    l90id: Object;
    l90item90j1: Object;
    l90layer: Object;
    jfi90N152170: INTEGER;
    jfit90N152170: Object;
    jsw90N152313: Object;
    jswcont90N152313: BOOLEAN;
    jsw90N154457: Object;
    jswcont90N154457: BOOLEAN;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90op := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90matched := FALSE;
        jfit90N152170 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N152170 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N152170) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N152170);
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90shop := jgetf90shop9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90shop = GDShopDialog9090sget90EMPTY()) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90input9029090hOO9090cGDShopDialog(l90shop, this.f90state, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jswcont90N152313 := FALSE;
            jsw90N152313 := l90op;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N152313 = jr90str("IsOpen")) THEN
                    l90matched := (l90matched OR jm90isVisible9009090h9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N152313 := TRUE; EXIT;
                ELSIF (jsw90N152313 = jr90str("IsItemBought")) THEN
                    l90matched := (l90matched OR (~jm90isEmpty9009090h9090cString(jm90bought9009090h9090cGDShopDialog(l90shop))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N152313 := TRUE; EXIT;
                ELSIF (jsw90N152313 = jr90str("WasItemBought")) THEN
                    l90matched := (l90matched OR jm90equals9019090hO9090cString(jm90bought9009090h9090cGDShopDialog(l90shop), GDInstruction9090u90s9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N152313 := TRUE; EXIT;
                ELSIF (jsw90N152313 = jr90str("IsPurchaseFailed")) THEN
                    l90matched := (l90matched OR (~jm90isEmpty9009090h9090cString(jm90failure9009090h9090cGDShopDialog(l90shop))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N152313 := TRUE; EXIT;
                ELSIF (jsw90N152313 = jr90str("WasClosed")) THEN
                    l90matched := (l90matched OR jm90closed9019090hJ9090cGDShopDialog(l90shop, jm90frameIndex9009090h9090cGDInstructionState(this.f90state)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N152313 := TRUE; EXIT;
                ELSIF (jsw90N152313 = jr90str("IsItemLocked")) THEN
                    l90matched := (l90matched OR (jm90known9019090hO9090cGDShopDialog(l90shop, GDInstruction9090u90s9019090hI(this.jself, 1)) & jgetf90locked9090cItem(jm90item9019090hO9090cGDShopDialog(l90shop, GDInstruction9090u90s9019090hI(this.jself, 1)))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N152313 := TRUE; EXIT;
                ELSIF (jsw90N152313 = jr90str("Open")) THEN
                    jm90open9029090hOJ9090cGDShopDialog(l90shop, l90layer, jm90frameIndex9009090h9090cGDInstructionState(this.f90state));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N152313 = jr90str("Amount")) THEN
                    l90matched := (l90matched OR GDInstruction9090u90matches9029090hII(this.jself, jm90amount9009090h9090cGDShopDialog(l90shop), 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N152313 := TRUE; EXIT;
                ELSIF (jsw90N152313 = jr90str("SetAmount")) THEN
                    jm90amount9019090hI9090cGDShopDialog(l90shop, jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jm90amount9009090h9090cGDShopDialog(l90shop), 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N152313 = jr90str("SetAmountInstantly")) THEN
                    jm90amount9019090hI9090cGDShopDialog(l90shop, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N152313 = jr90str("SetMoney")) THEN
                    jm90money9029090hOI9090cGDShopDialog(l90shop, GDInstruction9090u90s9019090hI(this.jself, 1), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N152313 = jr90str("AddItem")) THEN
                    jm90add9069090hOOOIOO9090cGDShopDialog(l90shop, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90s9019090hI(this.jself, 3), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)), GDInstruction9090u90s9019090hI(this.jself, 5), GDInstruction9090u90s9019090hI(this.jself, 6));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N152313 = jr90str("AddItemsFromVariable")) THEN
                    l90source90j1 := GDInstruction9090u90p9019090hI(this.jself, 1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90values90j2 := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90source90j1), l90source90j1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90i := 0;
                    WHILE jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90values90j2, Integer9090s90toString9019090hI(l90i)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90row := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90values90j2, Integer9090s90toString9019090hI(l90i));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90add9069090hTTTITT9090cGDShopDialog(l90shop, jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90row, jr90str("Id"))), jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90row, jr90str("Title"))), jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90row, jr90str("Description"))), jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, l90row, jr90str("Price"))), jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90row, jr90str("Icon"))), jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90row, jr90str("Category"))));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90i := l90i + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N152313 = jr90str("SaveToVariable")) OR (jsw90N152313 = jr90str("LoadFromVariable")) THEN
                    l90path := jr90concat(GDInstruction9090u90p9019090hI(this.jself, 1), jr90str(".ShopInventory"));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90equals9019090hT9090cString(jr90str("SaveToVariable"), l90op) THEN
                        jm90set9039090hOTT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90path), l90path, jm90save9009090h9090cGDShopDialog(l90shop));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    ELSIF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90path), l90path) THEN
                        jm90load9019090hT9090cGDShopDialog(l90shop, jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90path), l90path)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSE
                    l90id := GDInstruction9090u90s9019090hI(this.jself, 1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90known9019090hT9090cGDShopDialog(l90shop, l90id)) THEN
                        jswcont90N152313 := TRUE; EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90item90j1 := jm90item9019090hT9090cGDShopDialog(l90shop, l90id);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N154457 := FALSE;
                    jsw90N154457 := l90op;
                    LOOP
                        IF FALSE THEN
                        ELSIF (jsw90N154457 = jr90str("SetItemMaxLevel")) THEN
                            jr90setget(jgetf90max9090cGDShopDialog90Item(l90item90j1), Math9090s90max9029090hII(0, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2))));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        ELSIF (jsw90N154457 = jr90str("SetItemLevel")) THEN
                            jr90setget(jgetf90level9090cGDShopDialog90Item(l90item90j1), Math9090s90max9029090hII(0, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2))));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        ELSIF (jsw90N154457 = jr90str("SetItemPriceMultiplier")) THEN
                            jr90setget(jgetf90multiplier9090cGDShopDialog90Item(l90item90j1), Math9090s90max9029090hID(0, GDInstruction9090u90n9019090hI(this.jself, 2)));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        ELSIF (jsw90N154457 = jr90str("SetItemCurrency")) THEN
                            jr90setget(jgetf90currency9090cGDShopDialog90Item(l90item90j1), GDInstruction9090u90s9019090hI(this.jself, 2));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        ELSIF (jsw90N154457 = jr90str("SetItemCanBeEquipped")) THEN
                            jr90setget(jgetf90equip9090cGDShopDialog90Item(l90item90j1), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2))));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        ELSIF (jsw90N154457 = jr90str("EquipItem")) THEN
                            jm90equip9019090hO9090cGDShopDialog(l90shop, l90item90j1);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        ELSIF (jsw90N154457 = jr90str("LockItem")) THEN
                            jr90setget(jgetf90locked9090cGDShopDialog90Item(l90item90j1), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2))));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jr90setget(jgetf90lockReason9090cGDShopDialog90Item(l90item90j1), GDInstruction9090u90s9019090hI(this.jself, 3));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        ELSE
                            RETURN FALSE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jswcont90N152313 THEN EXIT END;
            l90matched := TRUE;
                EXIT;
            END;
        END;
        RETURN (this.f90inverted # l90matched);
    RETURN FALSE;
END m90inventory9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90dialog9009090p90rZ*(): BOOLEAN;
  VAR
    l90operation: Object;
    l90matched: BOOLEAN;
    l90dialog: Object;
    l90layer: Object;
    jfi90N155748: INTEGER;
    jfit90N155748: Object;
    jsw90N1558991: Object;
    jswcont90N1558991: BOOLEAN;
BEGIN
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("SettingsDialog::IsToggleOn")) THEN
            RETURN (this.f90inverted # ((jm90number9019090hO9090cValues(jgetf90dialogs9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1)) >= 0.5D0)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("SettingsDialog::ChoiceValue")) THEN
            RETURN (this.f90inverted # GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(jm90label9019090hO9090cValues(jgetf90dialogs9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 3)), GDInstruction9090u90s9019090hI(this.jself, 2)), GDInstruction9090u90p9019090hI(this.jself, 1), 0));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90operation := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90matched := FALSE;
        jfit90N155748 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N155748 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N155748) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N155748);
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90dialog := jgetf90dialog9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90dialog = GDSettingsDialog9090sget90EMPTY()) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90input9029090hOO9090cGDSettingsDialog(l90dialog, this.f90state, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jswcont90N1558991 := FALSE;
            jsw90N1558991 := l90operation;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1558991 = jr90str("AddSlider")) THEN
                    jm90slider90999090hOOODDDDOO9090cGDSettingsDialog(l90dialog, this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6), GDInstruction9090u90s9019090hI(this.jself, 7), GDInstruction9090u90s9019090hI(this.jself, 8));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1558991 = jr90str("AddChoice")) THEN
                    jm90choice9069090hOOOOIO9090cGDSettingsDialog(l90dialog, this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90s9019090hI(this.jself, 3), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)), GDInstruction9090u90s9019090hI(this.jself, 5));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1558991 = jr90str("AddToggle")) THEN
                    jm90toggle9059090hOOOZO9090cGDSettingsDialog(l90dialog, this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), (jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 3)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 3))), GDInstruction9090u90s9019090hI(this.jself, 4));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1558991 = jr90str("SetDescription")) THEN
                    jm90describe9029090hOO9090cGDSettingsDialog(l90dialog, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1558991 = jr90str("Open")) THEN
                    jm90open9029090hOO9090cGDSettingsDialog(l90dialog, this.f90state, l90layer);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                ELSIF (jsw90N1558991 = jr90str("IsOpen")) THEN
                    l90matched := (l90matched OR jm90isVisible9009090h9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N1558991 := TRUE; EXIT;
                ELSIF (jsw90N1558991 = jr90str("WasClosed")) THEN
                    l90matched := (l90matched OR jm90wasClosed9019090hJ9090cGDSettingsDialog(l90dialog, jm90frameIndex9009090h9090cGDInstructionState(this.f90state)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N1558991 := TRUE; EXIT;
                ELSIF (jsw90N1558991 = jr90str("WasAnySettingChanged")) THEN
                    l90matched := (l90matched OR jm90changed9019090hJ9090cGDSettingsDialog(l90dialog, jm90frameIndex9009090h9090cGDInstructionState(this.f90state)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N1558991 := TRUE; EXIT;
                ELSIF (jsw90N1558991 = jr90str("IsSelectionMoved")) THEN
                    l90matched := (l90matched OR jm90moved9019090hJ9090cGDSettingsDialog(l90dialog, jm90frameIndex9009090h9090cGDInstructionState(this.f90state)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N1558991 := TRUE; EXIT;
                ELSIF (jsw90N1558991 = jr90str("IsButtonClicked")) THEN
                    l90matched := (l90matched OR jm90clicked9019090hO9090cGDSettingsDialog(l90dialog, GDInstruction9090u90s9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jswcont90N1558991 := TRUE; EXIT;
                ELSE
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jswcont90N1558991 THEN EXIT END;
            l90matched := TRUE;
                EXIT;
            END;
        END;
        RETURN (this.f90inverted # l90matched);
    RETURN FALSE;
END m90dialog9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90withAbsorptionSlots9029090pII90rO*(l90source90j4: INTEGER; l90target90j2: INTEGER): Object;
BEGIN
        this.f90absorptionSource := l90source90j4;
        this.f90absorptionTarget := l90target90j2;
        RETURN this.jself;
    RETURN NIL;
END m90withAbsorptionSlots9029090pII90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90execute9029090pIAO90rZ*(l90index: INTEGER; l90picked: JObjArray): BOOLEAN;
  VAR
    l90operation: Object;
    l90key: Object;
    l90value90j2: LONGREAL;
    l90bird: Object;
    l90radius: LONGREAL;
    l90weight: LONGREAL;
    l90obstacles: Object;
    l90obstacle: Object;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90target90j3: Object;
    l90accepted: BOOLEAN;
    l90gameOver: Object;
    l90dialogLayer: Object;
    l90matched: BOOLEAN;
    l90layer: Object;
    l90label90j1: Object;
    l90name: Object;
    l90check: BOOLEAN;
    l90clicked: BOOLEAN;
    l90menu: Object;
    l90choice: Object;
    l90pending: BOOLEAN;
    l90unit: Object;
    l90candidate: Object;
    l90i: INTEGER;
    l90requested: Object;
    l90created90j1: Object;
    l90boxes: Object;
    l90painter: Object;
    l90triggers: Object;
    l90save: BOOLEAN;
    l90exists: BOOLEAN;
    l90horizontal90j1: Object;
    l90vertical: Object;
    l90selectedOwner: BOOLEAN;
    l90owner90j2: Object;
    l90owner90j1: Object;
    l90present: BOOLEAN;
    l90x: INTEGER;
    l90y: INTEGER;
    l90targets: Object;
    l90copies: Object;
    l90rectangle: Object;
    l90masks: Object;
    l90masked: Object;
    l90painters: Object;
    l90sceneFlag: BOOLEAN;
    l90flagValue: Object;
    l90actualFlag: BOOLEAN;
    l90targetLayer: Object;
    l90owner: Object;
    l90children: Object;
    l90destination90j3: Object;
    l90globalFlag: Object;
    l90activeFlag: BOOLEAN;
    l90button: Object;
    l90otherButton: Object;
    l90playback: Object;
    l90channel: Object;
    l90music: Object;
    l90created: BOOLEAN;
    l90angleLayer: Object;
    l90previousAngle: LONGREAL;
    l90angleValue: LONGREAL;
    l90channel90j1: INTEGER;
    l90soundIndex: INTEGER;
    l90reference: Object;
    l90left: LONGREAL;
    l90stringField: Object;
    l90stringOwner: Object;
    l90currentText: Object;
    l90serialized: Object;
    l90parsed: Object;
    l90destinationPath: Object;
    l90destinationOwner: Object;
    l90globalTextPath: Object;
    l90fieldDot: INTEGER;
    l90rootField: Object;
    l90textPath: Object;
    l90textPrefix: Object;
    l90numericPath: Object;
    l90next: LONGREAL;
    l90accumulate: BOOLEAN;
    l90stored: LONGREAL;
    l90prior: LONGREAL;
    l90result90j2: LONGREAL;
    l90written: LONGREAL;
    l90field90j1: Object;
    l90root: Object;
    l90priorChildValue: LONGREAL;
    l90path: Object;
    l90variableOwner: Object;
    l90oldValue: LONGREAL;
    l90previous: LONGREAL;
    l90operand: LONGREAL;
    l90horizontal: BOOLEAN;
    l90touchScreenFactory: Object;
    l90end: INTEGER;
    l90animationIndex: INTEGER;
    l90frame90j1: INTEGER;
    l90player: Object;
    l90controllerPlayer: LONGREAL;
    l90controllerType: Object;
    l90controllerName: Object;
    l90length: INTEGER;
    l90offset90j1: INTEGER;
    l90requireHit: BOOLEAN;
    l90pointX: LONGREAL;
    l90pointY: LONGREAL;
    l90matchRequired: BOOLEAN;
    l90visibleOnly: BOOLEAN;
    l90joystickPressed: BOOLEAN;
    l90joystick: Object;
    l90swipe: Object;
    l90booleanOwner: Object;
    l90current90j1: BOOLEAN;
    l90variable: Object;
    l90value: Object;
    l90item90j2: Object;
    l90itemCount: Object;
    l90first: INTEGER;
    l90parents: Object;
    l90matches90j1: Object;
    l90found: BOOLEAN;
    l90attached: BOOLEAN;
    l90parent: Object;
    l90child90j2: Object;
    l90destinationsForDistance: Object;
    l90distanceLimit: LONGREAL;
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
    l90to90j1: Object;
    l90from90j1: Object;
    l90sources: Object;
    l90source: Object;
    l90linked: Object;
    l90foundLink: BOOLEAN;
    l90linkedPartners: Object;
    l90partner: Object;
    l90selectedOwner90j1: Object;
    l90linkedOwner: Object;
    l90partners: Object;
    l90nearest: Object;
    l90second: Object;
    l90first90j1: Object;
    l90sprites: Object;
    l90focus: Object;
    l90camera: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90left90j1: INTEGER;
    l90top90j1: INTEGER;
    l90physicsTarget: BOOLEAN;
    l90sign: INTEGER;
    l90scale: LONGREAL;
    l90layerScale: LONGREAL;
    jfi90N158645: INTEGER;
    jfit90N158645: Object;
    jfi90N15990099: INTEGER;
    jfit90N15990099: Object;
    jfi90N1599017: INTEGER;
    jfit90N1599017: Object;
    jfi90N1599447: INTEGER;
    jfit90N1599447: Object;
    jfi90N1599813: INTEGER;
    jfit90N1599813: Object;
    jfi90N160076: INTEGER;
    jfit90N160076: Object;
    jfi90N1609943: INTEGER;
    jfit90N1609943: Object;
    jfi90N162181: INTEGER;
    jfit90N162181: Object;
    jfi90N1629945: INTEGER;
    jfit90N1629945: Object;
    jfi90N163255: INTEGER;
    jfit90N163255: JObjArray;
    jfi90N166817: INTEGER;
    jfit90N166817: JObjArray;
    jfi90N1669934: INTEGER;
    jfit90N1669934: Object;
    jfi90N167786: INTEGER;
    jfit90N167786: Object;
    jfi90N168402: INTEGER;
    jfit90N168402: Object;
    jfi90N16990699: INTEGER;
    jfit90N16990699: Object;
    jfi90N1699418: INTEGER;
    jfit90N1699418: Object;
    jfi90N1709975: INTEGER;
    jfit90N1709975: Object;
    jfi90N174082: INTEGER;
    jfit90N174082: Object;
    jfi90N174311: INTEGER;
    jfit90N174311: Object;
    jfi90N174361: INTEGER;
    jfit90N174361: Object;
    jfi90N174565: INTEGER;
    jfit90N174565: Object;
    jfi90N187833: INTEGER;
    jfit90N187833: Object;
    jfi90N19919922: INTEGER;
    jfit90N19919922: Object;
    jfi90N19924996: INTEGER;
    jfit90N19924996: Object;
    jfi90N1992850: INTEGER;
    jfit90N1992850: Object;
    jfi90N1993500: INTEGER;
    jfit90N1993500: Object;
    jfi90N1997352: INTEGER;
    jfit90N1997352: Object;
    jfi90N19999256: INTEGER;
    jfit90N19999256: Object;
    jfi90N19999322: INTEGER;
    jfit90N19999322: Object;
    jfi90N199995990: INTEGER;
    jfit90N199995990: Object;
    jfi90N199995998: INTEGER;
    jfit90N199995998: Object;
    jfi90N2000991: INTEGER;
    jfit90N2000991: Object;
    jfi90N2001299: INTEGER;
    jfit90N2001299: Object;
    jfi90N201527: INTEGER;
    jfit90N201527: Object;
    jfi90N201566: INTEGER;
    jfit90N201566: Object;
    jfi90N202052: INTEGER;
    jfit90N202052: Object;
    jfi90N202060: INTEGER;
    jfit90N202060: Object;
    jfi90N202302: INTEGER;
    jfit90N202302: JObjArray;
    jfi90N202473: INTEGER;
    jfit90N202473: Object;
    jfi90N203415: INTEGER;
    jfit90N203415: Object;
    jfi90N203423: INTEGER;
    jfit90N203423: Object;
    jsw90N16389999: Object;
    jswcont90N16389999: BOOLEAN;
    jsw90N178077: Object;
    jswcont90N178077: BOOLEAN;
    jsw90N183282: Object;
    jswcont90N183282: BOOLEAN;
    jsw90N185468: Object;
    jswcont90N185468: BOOLEAN;
  PROCEDURE ^ jif90N166522(): INTEGER;
  PROCEDURE ^ jif90N166533(): INTEGER;
  PROCEDURE ^ jif90N167533(): INTEGER;
  PROCEDURE ^ jif90N167617(): INTEGER;
  PROCEDURE ^ jif90N170052(): INTEGER;
  PROCEDURE ^ jif90N1701995(): BOOLEAN;
  PROCEDURE ^ jif90N170555(): Object;
  PROCEDURE ^ jif90N170715(): Object;
  PROCEDURE ^ jif90N1717699(): Object;
  PROCEDURE ^ jif90N173483(): BOOLEAN;
  PROCEDURE ^ jif90N175024(): Object;
  PROCEDURE ^ jif90N175177(): LONGREAL;
  PROCEDURE ^ jif90N1759901(): LONGREAL;
  PROCEDURE ^ jif90N1761299(): LONGREAL;
  PROCEDURE ^ jif90N1763998(): Object;
  PROCEDURE ^ jif90N1769951(): INTEGER;
  PROCEDURE ^ jif90N177013(): INTEGER;
  PROCEDURE ^ jif90N1804990(): LONGREAL;
  PROCEDURE ^ jif90N180775(): Object;
  PROCEDURE ^ jif90N1809922(): Object;
  PROCEDURE ^ jif90N1811899(): Object;
  PROCEDURE ^ jif90N181518(): Object;
  PROCEDURE ^ jif90N1819921(): Object;
  PROCEDURE ^ jif90N182450(): Object;
  PROCEDURE ^ jif90N1829978(): LONGREAL;
  PROCEDURE ^ jif90N183165(): LONGREAL;
  PROCEDURE ^ jif90N184384(): LONGREAL;
  PROCEDURE ^ jif90N185003(): LONGREAL;
  PROCEDURE ^ jif90N186121(): INTEGER;
  PROCEDURE ^ jif90N1888993(): LONGREAL;
  PROCEDURE ^ jif90N19929988(): BOOLEAN;
  PROCEDURE ^ jif90N199619999(): BOOLEAN;
  PROCEDURE ^ jif90N19963399(): LONGREAL;
  PROCEDURE ^ jif90N19969933(): Object;
  PROCEDURE ^ jif90N19988997(): INTEGER;
  PROCEDURE ^ jif90N203675(): Object;
  PROCEDURE ^ jif90N20399699(): Object;
  PROCEDURE ^ jif90N204558(): Object;
  PROCEDURE ^ jif90N2071199(): INTEGER;
  PROCEDURE jif90N166522(): INTEGER;
  BEGIN
    IF l90save THEN RETURN 4 ELSE RETURN jif90N166533() END;
  END jif90N166522;
  PROCEDURE jif90N166533(): INTEGER;
  BEGIN
    IF l90exists THEN RETURN 2 ELSE RETURN 3 END;
  END jif90N166533;
  PROCEDURE jif90N167533(): INTEGER;
  BEGIN
    IF l90present THEN RETURN jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, l90owner90j1, l90horizontal90j1)) ELSE RETURN 0 END;
  END jif90N167533;
  PROCEDURE jif90N167617(): INTEGER;
  BEGIN
    IF l90present THEN RETURN jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, l90owner90j1, l90vertical)) ELSE RETURN 0 END;
  END jif90N167617;
  PROCEDURE jif90N170052(): INTEGER;
  BEGIN
    IF l90sceneFlag THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N170052;
  PROCEDURE jif90N1701995(): BOOLEAN;
  BEGIN
    IF jisa90Number(l90flagValue) THEN RETURN (jm90doubleValue9009090h9090cNumber((jcast90Number(l90flagValue))) # jr90d(0.0D0)) ELSE RETURN jm90equals9019090hO(TRUE, l90flagValue) END;
  END jif90N1701995;
  PROCEDURE jif90N170555(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("PushNumber")) THEN RETURN GDInstruction9090u90owner9019090hT(this.jself, l90name) ELSE RETURN this.f90scene END;
  END jif90N170555;
  PROCEDURE jif90N170715(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("GlobalVariablePushString")) THEN RETURN this.f90game ELSE RETURN GDInstruction9090u90owner9019090hT(this.jself, l90name) END;
  END jif90N170715;
  PROCEDURE jif90N1717699(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("GlobalVariableRemoveAt")) THEN RETURN this.f90game ELSE RETURN this.f90scene END;
  END jif90N1717699;
  PROCEDURE jif90N173483(): BOOLEAN;
  BEGIN
    IF jisa90Number(l90globalFlag) THEN RETURN (jm90doubleValue9009090h9090cNumber((jcast90Number(l90globalFlag))) # jr90d(0.0D0)) ELSE RETURN jm90equals9019090hO(TRUE, l90globalFlag) END;
  END jif90N173483;
  PROCEDURE jif90N175024(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("SoundChannelPlayingOffset"), this.f90type) THEN RETURN jgetf90soundChannels9090cGDGlobals(this.f90game) ELSE RETURN jgetf90musicChannels9090cGDGlobals(this.f90game) END;
  END jif90N175024;
  PROCEDURE jif90N175177(): LONGREAL;
  BEGIN
    IF (l90playback = NIL) THEN RETURN 0 ELSE RETURN (jr90d(jr90d(jm90getMediaTime9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90playback)))) / 1000000.0D0) END;
  END jif90N175177;
  PROCEDURE jif90N1759901(): LONGREAL;
  BEGIN
    IF (l90channel = NIL) THEN RETURN 0 ELSE RETURN (jr90d(jr90d(jgetf90volume9090cChannel(l90channel))) + jgetf90volumeFraction9090cChannel(l90channel)) END;
  END jif90N1759901;
  PROCEDURE jif90N1761299(): LONGREAL;
  BEGIN
    IF (l90music = NIL) THEN RETURN 0 ELSE RETURN (jr90d(jr90d(jgetf90volume9090cChannel(l90music))) + jgetf90volumeFraction9090cChannel(l90music)) END;
  END jif90N1761299;
  PROCEDURE jif90N1763998(): Object;
  BEGIN
    IF l90created THEN RETURN GDDirectories9090sget90OK() ELSE RETURN GDDirectories9090sget90ERROR() END;
  END jif90N1763998;
  PROCEDURE jif90N1769951(): INTEGER;
  BEGIN
    IF (jr90alen(this.f90parameters) >= 4) THEN RETURN jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)) ELSE RETURN 0 END;
  END jif90N1769951;
  PROCEDURE jif90N177013(): INTEGER;
  BEGIN
    IF (jr90alen(this.f90parameters) >= 4) THEN RETURN jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)) ELSE RETURN 0 END;
  END jif90N177013;
  PROCEDURE jif90N1804990(): LONGREAL;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90reference) THEN RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90reference)))) ELSE RETURN 0 END;
  END jif90N1804990;
  PROCEDURE jif90N180775(): Object;
  BEGIN
    IF jm90contains9019090hT9090cString(l90name, jr90str("].")) THEN RETURN GDInstruction9090u90structurePath9019090hT(this.jself, l90name) ELSE RETURN l90name END;
  END jif90N180775;
  PROCEDURE jif90N1809922(): Object;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90stringOwner, l90stringField) THEN RETURN jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90stringOwner, l90stringField)) ELSE RETURN jr90str("") END;
  END jif90N1809922;
  PROCEDURE jif90N1811899(): Object;
  BEGIN
    IF jm90contains9019090hT9090cString(l90name, jr90str("].")) THEN RETURN GDInstruction9090u90structurePath9019090hT(this.jself, l90name) ELSE RETURN l90name END;
  END jif90N1811899;
  PROCEDURE jif90N181518(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("JSONToVariableStructure2")) THEN RETURN this.f90scene ELSE RETURN this.f90game END;
  END jif90N181518;
  PROCEDURE jif90N1819921(): Object;
  BEGIN
    IF (l90fieldDot > 0) THEN RETURN jm90substring9029090hII9090cString(l90globalTextPath, 0, l90fieldDot) ELSE RETURN l90globalTextPath END;
  END jif90N1819921;
  PROCEDURE jif90N182450(): Object;
  BEGIN
    IF (jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 1)) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90textPath)) THEN RETURN String9090s90valueOf9019090hO(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90textPath)) ELSE RETURN jr90str("") END;
  END jif90N182450;
  PROCEDURE jif90N1829978(): LONGREAL;
  BEGIN
    IF (jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 1)) OR (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90numericPath))) THEN RETURN 0 ELSE RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90numericPath)))) END;
  END jif90N1829978;
  PROCEDURE jif90N183165(): LONGREAL;
  BEGIN
    IF l90accumulate THEN RETURN (l90stored + jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(jgetf90sceneFractions9090cGDInstructionState(this.f90state), l90numericPath, 0.0D0))) ELSE RETURN l90stored END;
  END jif90N183165;
  PROCEDURE jif90N184384(): LONGREAL;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN 0 ELSE RETURN GDInstruction9090u90numericVariable9029090hOT(this.jself, l90root, l90field90j1) END;
  END jif90N184384;
  PROCEDURE jif90N185003(): LONGREAL;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN 0 ELSE RETURN GDInstruction9090u90numericVariable9029090hOT(this.jself, l90variableOwner, l90path) END;
  END jif90N185003;
  PROCEDURE jif90N186121(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90cameraLeft9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 4)) ELSE RETURN jm90cameraTop9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 4)) END;
  END jif90N186121;
  PROCEDURE jif90N1888993(): LONGREAL;
  BEGIN
    IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("MovementX")) THEN RETURN jgetf90dx9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)) ELSE RETURN jgetf90dy9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)) END;
  END jif90N1888993;
  PROCEDURE jif90N19929988(): BOOLEAN;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("NoJoystickPressed"), this.f90type) THEN RETURN (~l90joystickPressed) ELSE RETURN l90joystickPressed END;
  END jif90N19929988;
  PROCEDURE jif90N199619999(): BOOLEAN;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("Toggle"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN (~l90current90j1) ELSE RETURN Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)) END;
  END jif90N199619999;
  PROCEDURE jif90N19963399(): LONGREAL;
  BEGIN
    IF Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN 1.0D0 ELSE RETURN 0.0D0 END;
  END jif90N19963399;
  PROCEDURE jif90N19969933(): Object;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, l90variable) THEN RETURN String9090s90valueOf9019090hO(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, l90variable)) ELSE RETURN jm90getOrDefault9029090hTT9090cHashMap(jgetf90implicitStructureStrings9090cGDGlobals(this.f90game), l90variable, jr90str("")) END;
  END jif90N19969933;
  PROCEDURE jif90N19988997(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("Sticker::IsStuck")) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N19988997;
  PROCEDURE jif90N203675(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN l90name ELSE RETURN GDInstruction9090u90p9019090hI(this.jself, 1) END;
  END jif90N203675;
  PROCEDURE jif90N20399699(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN l90name ELSE RETURN GDInstruction9090u90p9019090hI(this.jself, 1) END;
  END jif90N20399699;
  PROCEDURE jif90N204558(): Object;
  BEGIN
    IF this.f90createdOrbitTarget THEN RETURN jm90get9019090hI9090cArrayList(l90sprites, (jm90size9009090h9090cArrayList(l90sprites) - 1)) ELSE RETURN GDInstruction9090u90sourceLayer9019090hO(this.jself, l90sprites) END;
  END jif90N204558;
  PROCEDURE jif90N2071199(): INTEGER;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("-"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N2071199;
BEGIN
        this.f90context := l90picked;
        jm90clear9009090h9090cArrayList(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90selected := 0;
        IF ((~jm90isEmpty9009090h9090cString(this.f90directoryResult)) & (~jm90equals9019090hO9090cString(GDDirectories9090sget90OK(), jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, this.f90directoryResult)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90equals9019090hT9090cString(this.f90type, jr90str("Absorbus::PlaceImage")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Absorbus::RemoveWithImage"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Absorbus::Absorb"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Absorbus::AreGoingNearer"))) THEN
            RETURN (this.f90inverted # GDAbsorbus9090s90execute9059090hOTAOII(this.jself, this.f90type, l90picked, this.f90absorptionSource, this.f90absorptionTarget));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("JointConnector::")) THEN
            RETURN GDJointConnector9090s90execute9049090hOTAOI(this.jself, this.f90type, l90picked, l90index);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(this.f90type, jr90str("DungeonGenerator::GenerateDungeonRooms")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DungeonGenerator::GenerateDungeonCave"))) THEN
            RETURN GDDungeonGenerator9090s90generate9049090hOUOO(this.jself, jm90endsWith9019090hT9090cString(this.f90type, jr90str("Cave")), this.f90namedObjects, this.f90dungeonImages);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("DungeonGenerator::IsRoomEntrance")) THEN
            GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (this.f90inverted # (((~jm90isEmpty9009090h9090cArrayList(this.f90selection)) & (GDInstruction9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(GDInstruction9090u90sourceLayer9019090hO(this.jself, this.f90selection)), jr90str("__DungeonGenerator.IsRoomEntrance")) # jr90d(0.0D0)))));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("DialogueTree::")) THEN
            RETURN (this.f90inverted # jm90execute9039090hOTJ9090cGDDialogueTree(jgetf90dialogue9090cGDInstructionState(this.f90state), this.jself, jm90substring9019090hI9090cString(this.f90type, jm90length9009090h9090cString(jr90str("DialogueTree::"))), jm90frameIndex9009090h9090cGDInstructionState(this.f90state)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("BoidsMovement::BoidsMovement::")) THEN
            l90operation := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(jr90str("MoveToObject"), l90operation) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90target90j3 := jm90get9019090hI9090cArrayList(this.f90selection, 0);
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90weight := GDInstruction9090u90n9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N1599813 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N1599813 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N1599813) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90bird := jm90next9009090h9090cIterator(jfit90N1599813);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90seek9039090hOOD9090cGDFlock(jgetf90flock9090cGDInstructionState(this.f90state), l90bird, l90target90j3, l90weight);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
            ELSIF jm90equals9019090hT9090cString(jr90str("MoveToPosition"), l90operation) THEN
                l90x90j1 := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90y90j1 := GDInstruction9090u90n9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90weight := GDInstruction9090u90n9019090hI(this.jself, 4);
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N1599447 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N1599447 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N1599447) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90bird := jm90next9009090h9090cIterator(jfit90N1599447);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90seek9049090hODDD9090cGDFlock(jgetf90flock9090cGDInstructionState(this.f90state), l90bird, l90x90j1, l90y90j1, l90weight);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
            ELSIF jm90equals9019090hT9090cString(jr90str("AvoidObject"), l90operation) THEN
                l90radius := GDInstruction9090u90n9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90weight := GDInstruction9090u90n9019090hI(this.jself, 4);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90obstacles := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90obstacles);
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N15990099 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N15990099 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N15990099) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90bird := jm90next9009090h9090cIterator(jfit90N15990099);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N1599017 := jm90iterator9009090h(l90obstacles);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N1599017 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N1599017) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90obstacle := jm90next9009090h9090cIterator(jfit90N1599017);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (l90bird # l90obstacle) THEN
                            jm90avoid9059090hOIIDD9090cGDFlock(jgetf90flock9090cGDInstructionState(this.f90state), l90bird, jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle)), jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle)), l90radius, l90weight);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                END;
            ELSIF jm90startsWith9019090hT9090cString(l90operation, jr90str("Set")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90key := jm90substring9019090hI9090cString(l90operation, 3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90value90j2 := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N158645 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N158645 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N158645) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90bird := jm90next9009090h9090cIterator(jfit90N158645);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90set9039090hOTD9090cGDFlock(jgetf90flock9090cGDInstructionState(this.f90state), l90bird, l90key, l90value90j2);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(this.f90type, jr90str("GameOverDialog::GameOverDialog::SetScore")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("GameOverDialog::GameOverDialog::IsRetryClicked"))) THEN
            GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90accepted := FALSE;
            jfit90N160076 := jm90iterator9009090h(this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N160076 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N160076) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90dialogLayer := jm90next9009090h9090cIterator(jfit90N160076);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                l90gameOver := jgetf90gameOverDialog9090cGDGameLayer(l90dialogLayer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90gameOver = GDGameOverDialog9090sget90EMPTY()) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("::SetScore")) THEN
                    jm90setScore9019090hI9090cGDGameOverDialog(l90gameOver, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90accepted := TRUE;
                ELSE
                    l90accepted := (l90accepted OR jm90retryClicked9029090hOO9090cGDGameOverDialog(l90gameOver, this.f90state, l90dialogLayer));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
            RETURN (this.f90inverted # l90accepted);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jgetf90enabled9090cGDQuestUI(jgetf90quests9090cGDInstructionState(this.f90state)) & (((((((jm90startsWith9019090hT9090cString(this.f90type, jr90str("InventoryUI::")) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("Objectives::"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("ObjectiveMarker::"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("PauseMenu::PauseDialog::"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Inventories::SetItemCount"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Inventories::SetIsItemEquipped"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Inventories::RemoveItem"))))) THEN
            RETURN (this.f90inverted # jm90process9029090hOT9090cGDQuestUI(jgetf90quests9090cGDInstructionState(this.f90state), this.jself, this.f90type));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("CharacterSelector::CharacterSelector::")) THEN
            GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90operation := jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90matched := FALSE;
            jfit90N1609943 := jm90iterator9009090h(this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N1609943 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1609943) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90layer := jm90next9009090h9090cIterator(jfit90N1609943);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jgetf90characterSelector9090cGDGameLayer(l90layer) # GDCharacterSelector9090sget90EMPTY()) THEN
                    l90matched := (l90matched OR jm90process9039090hOOT9090cGDCharacterSelector(jgetf90characterSelector9090cGDGameLayer(l90layer), this.jself, l90layer, l90operation));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            RETURN (this.f90inverted # l90matched);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("WeaponHUD::WeaponHUD::")) THEN
            RETURN GDInstruction9090u90weaponHud9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("UpgradePicker::UpgradePicker::")) THEN
            RETURN GDInstruction9090u90upgradePicker9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("DialogueBox::DialogueBox::")) THEN
            RETURN GDInstruction9090u90dialogueBox9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) THEN
            RETURN GDInstruction9090u90transition9019090hZ(this.jself, TRUE);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) THEN
            RETURN GDInstruction9090u90transition9019090hZ(this.jself, FALSE);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90startsWith9019090hT9090cString(this.f90type, jr90str("Shop::ShopDialog::")) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("Shop::CurrencyCounter::"))) THEN
            RETURN GDInstruction9090u90inventory9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("FloatingText::FloatingText::SetText")) THEN
            GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 0), this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90label90j1 := jm90get9019090hI9090cArrayList(this.f90selection, (jm90size9009090h9090cArrayList(this.f90selection) - 1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90floatingLabel9090cGDGameLayer(l90label90j1), GDInstruction9090u90s9019090hI(this.jself, 2));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90start9089090hOTZDTJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90label90j1, jr90str("Notice"), FALSE, (jr90d(jr90d(jm90getYP9009090h9090cGDGameLayer(l90label90j1))) - this.f90noticeDistance), jr90str("easeOutQuad"), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(((jr90d(1000.0D0) * this.f90noticeSeconds))), TRUE);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90startsWith9019090hT9090cString(this.f90type, jr90str("SettingsDialog::")) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("PauseMenu::PauseDialog::"))) THEN
            RETURN GDInstruction9090u90dialog9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("TitleMenu::TitleMenu::")) THEN
            l90name := GDInstruction9090u90p9019090hI(this.jself, 0);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDInstruction9090u90collect9029090hTO(this.jself, l90name, this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90check := jm90endsWith9019090hT9090cString(this.f90type, jr90str("::WasAnyButtonClicked"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90clicked := FALSE;
            jfit90N162181 := jm90iterator9009090h(this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N162181 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N162181) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90layer := jm90next9009090h9090cIterator(jfit90N162181);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                l90menu := jgetf90titleMenu9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90menu = GDTitleMenu9090sget90EMPTY()) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90check & jm90input9029090hOO9090cGDTitleMenu(l90menu, this.f90state, l90layer)) THEN
                    jm90put9029090hTT9090cHashMap(jgetf90titleClicks9090cGDInstructionState(this.f90state), l90name, jm90clicked9009090h9090cGDTitleMenu(l90menu));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90clicked := TRUE;
                ELSIF jm90endsWith9019090hT9090cString(this.f90type, jr90str("::SetButtonEnabled")) THEN
                    jm90enable9029090hOZ9090cGDTitleMenu(l90menu, GDInstruction9090u90s9019090hI(this.jself, 1), (jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equalsIgnoreCase9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 2))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSIF (jm90endsWith9019090hT9090cString(this.f90type, jr90str("::ShowMenu")) OR jm90endsWith9019090hT9090cString(this.f90type, jr90str("::HideMenu"))) THEN
                    jm90show9029090hOU9090cGDTitleMenu(l90menu, l90layer, jm90endsWith9019090hT9090cString(this.f90type, jr90str("::ShowMenu")));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
            IF (l90check & (~l90clicked)) THEN
                jm90remove9019090hT9090cHashMap(jgetf90titleClicks9090cGDInstructionState(this.f90state), l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN ((~l90check) OR (this.f90inverted # l90clicked));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jr90alen(this.f90choiceBounds) > 0) THEN
            GDInstruction9090u90collect9029090hTO(this.jself, this.f90choiceName, this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N1629945 := jm90iterator9009090h(this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N1629945 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1629945) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90choice := jm90next9009090h9090cIterator(jfit90N1629945);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90choiceClicked9029090hOAI9090cGDInstructionState(this.f90state, l90choice, this.f90choiceBounds) THEN
                    RETURN (~this.f90inverted);
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            RETURN this.f90inverted;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(jr90str("RTSUnitSelection::IsSelected"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("RTSUnitSelection::IsPreSelected"), this.f90type)) THEN
            GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90pending := jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsPreSelected"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N163255 := l90picked;
            jfi90N163255 := 0;
            LOOP
                IF jfi90N163255 >= jfit90N163255.jlen THEN EXIT END;
                l90unit := jfit90N163255.a[jfi90N163255]; jfi90N163255 := jfi90N163255 + 1;
                IF ((l90unit # NIL) & jm90contains9019090hO9090cArrayList(this.f90selection, l90unit)) THEN
                    RETURN (this.f90inverted # jm90contains9029090hOZ9090cGDRtsSelection(jgetf90unitSelection9090cGDInstructionState(this.f90state), l90unit, l90pending));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            l90i := 0;
            LOOP
                IF ~((l90i < jm90size9009090h9090cArrayList(this.f90selection))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                l90candidate := jm90get9019090hI9090cArrayList(this.f90selection, l90i);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90index >= 0) & (l90i # l90index)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90inverted # jm90contains9029090hOZ9090cGDRtsSelection(jgetf90unitSelection9090cGDInstructionState(this.f90state), l90candidate, l90pending)) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("TileMapTools::TileIdAtObject")) THEN
            RETURN GDInstruction9090u90gridCell9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (this.f90sceneConditionArguments >= 0) THEN
            RETURN GDInstruction9090u90evaluateSceneCondition9029090hIAO(this.jself, l90index, l90picked);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90name := GDInstruction9090u90p9019090hI(this.jself, 0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jswcont90N16389999 := FALSE;
        jsw90N16389999 := this.f90type;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N16389999 = jr90str("ObjectSlicer::SliceObjectIntoPieces")) THEN
                RETURN GDInstruction9090u90sliceObjects9019090hAO(this.jself, l90picked);
            ELSIF (jsw90N16389999 = jr90str("CreateByName")) THEN
                IF TRUE THEN
                    l90requested := GDInstruction9090u90s9019090hI(this.jself, 2);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90containsKey9019090hT9090cHashMap(this.f90namedObjects, l90requested)) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90created90j1 := jm90create9049090hOIIO9090cGDExtensionObjectList(jm90get9019090hT9090cHashMap(this.f90namedObjects, l90requested), this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)), GDInstruction9090u90s9019090hI(this.jself, 5));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90created90j1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("TileMapTools::SnapOnTile")) OR (jsw90N16389999 = jr90str("TileMapTools::SetTileIdAtObject")) OR (jsw90N16389999 = jr90str("TileMapTools::RemoveTileAtObject")) THEN
                RETURN GDInstruction9090u90gridCell9009090h(this.jself);
            ELSIF (jsw90N16389999 = jr90str("RTSUnitSelection::RTSUnitSelection")) THEN
                IF TRUE THEN
                    IF (jr90alen(this.f90selectionBoxes) = 0) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90boxes := this.f90selectionBoxes.a[0];
                    IF (jm90size9009090h9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90boxes)) = 0) THEN
                        jm90create9049090hOIIO9090cGDExtensionObjectList(l90boxes, this.f90state, 0, 0, GDInstruction9090u90s9019090hI(this.jself, 3));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90painter := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90boxes), 0));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90painter)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90setPosition9039090hIII9090cGDGameLayer(l90painter, jm90getXP9009090h9090cGDGameLayer(l90painter), jm90getYP9009090h9090cGDGameLayer(l90painter), jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90painter)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90updateDepth9019090hO9090cGDInstructionState(this.f90state, l90painter);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90update90999090hOOOIIOOOI9090cGDRtsSelection(jgetf90unitSelection9090cGDInstructionState(this.f90state), this.f90state, this.f90selection, l90painter, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util), GDInstruction9090u90p9019090hI(this.jself, 7), GDInstruction9090u90p9019090hI(this.jself, 5), GDInstruction9090u90p9019090hI(this.jself, 6), this.f90boxColor);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("RoomBasedCameraMovement::ActiveRoomChanged")) THEN
                RETURN (this.f90inverted # jgetf90changed9090cGDRoomCamera(jgetf90roomCamera9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("RoomBasedCameraMovement::IsCameraMoving")) THEN
                RETURN (this.f90inverted # jgetf90moving9090cGDRoomCamera(jgetf90roomCamera9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("RoomBasedCameraMovement::IsCameraZooming")) THEN
                RETURN (this.f90inverted # jgetf90zooming9090cGDRoomCamera(jgetf90roomCamera9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("RoomBasedCameraMovement::MoveCameraToActiveRoom")) THEN
                IF TRUE THEN
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90triggers := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90triggers);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isEmpty9009090h9090cArrayList(l90triggers) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90follow90109090hOOUODDDDII9090cGDRoomCamera(jgetf90roomCamera9090cGDInstructionState(this.f90state), this.f90state, this.f90selection, jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(l90triggers, 0)), GDInstruction9090u90s9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6), GDInstruction9090u90n9019090hI(this.jself, 7), jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util), jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("Noise::Create")) THEN
                jm90putIfAbsent9029090hOD9090cHashMap(jgetf90noiseFrequencies9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1), 1.0D0);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Noise::SetSeed")) THEN
                jm90setSeed9019090hI9090cGDNoise2D(jgetf90noise9090cGDInstructionState(this.f90state), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Noise::SetFrequency")) THEN
                jm90put9029090hOD9090cHashMap(jgetf90noiseFrequencies9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Noise::SetOctaves")) THEN
                jm90put9029090hOI9090cHashMap(jgetf90noiseOctaves9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 2), Math9090s90max9029090hII(1, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Noise::SetPersistence")) THEN
                jm90put9029090hOD9090cHashMap(jgetf90noisePersistence9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Noise::SetLacunarity")) THEN
                jm90put9029090hOD9090cHashMap(jgetf90noiseLacunarity9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Checkpoints::SaveCheckpoint")) OR (jsw90N16389999 = jr90str("Checkpoints::CheckpointExist")) OR (jsw90N16389999 = jr90str("Checkpoints::LoadCheckpoint")) THEN
                IF TRUE THEN
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90save := jm90endsWith9019090hT9090cString(this.f90type, jr90str("::SaveCheckpoint"));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90exists := jm90endsWith9019090hT9090cString(this.f90type, jr90str("::CheckpointExist"));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
                        RETURN (l90exists & this.f90inverted);
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90key := GDInstruction9090u90s9019090hI(this.jself, jif90N166522());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90horizontal90j1 := jr90concat(jr90str("__Checkpoints.Position.X"), l90key);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90vertical := jr90concat(jr90str("__Checkpoints.Position.Y"), l90key);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90save THEN
                        l90x90j1 := GDInstruction9090u90n9019090hI(this.jself, 2);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90y90j1 := GDInstruction9090u90n9019090hI(this.jself, 3);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90selectedOwner := FALSE;
                        jfit90N166817 := this.f90context;
                        jfi90N166817 := 0;
                        LOOP
                            IF jfi90N166817 >= jfit90N166817.jlen THEN EXIT END;
                            l90candidate := jfit90N166817.a[jfi90N166817]; jfi90N166817 := jfi90N166817 + 1;
                            IF jm90contains9019090hO9090cArrayList(this.f90selection, l90candidate) THEN
                                l90selectedOwner := TRUE;
                                EXIT;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        jfit90N1669934 := jm90iterator9009090h(this.f90selection);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jfi90N1669934 := 0;
                        LOOP
                            IF ~jm90hasNext9009090h9090cIterator(jfit90N1669934) THEN EXIT END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            LOOP
                                l90owner90j2 := jm90next9009090h9090cIterator(jfit90N1669934);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90selectedOwner & (l90owner90j2 # GDInstruction9090u90sourceLayer9019090hO(this.jself, this.f90selection))) THEN
                                EXIT;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90owner90j2), l90horizontal90j1, l90x90j1);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90owner90j2), l90vertical, l90y90j1);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                                EXIT;
                            END;
                        END;
                        RETURN TRUE;
                    END;
                    l90owner90j1 := jgetf90gdObject9090cGDGameLayer(GDInstruction9090u90sourceLayer9019090hO(this.jself, this.f90selection));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90present := (jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner90j1, l90horizontal90j1) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner90j1, l90vertical));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90exists THEN
                        RETURN (this.f90inverted # l90present);
                    END;
                    IF ((~l90present) & ((jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 4)) OR jm90equalsIgnoreCase9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 4))))) THEN
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90x := jif90N167533();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90y := jif90N167617();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90targets := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90targets);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N167786 := jm90iterator9009090h(l90targets);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N167786 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N167786) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90target90j3 := jm90next9009090h9090cIterator(jfit90N167786);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90setPosition9039090hIII9090cGDGameLayer(l90target90j3, l90x, l90y, jm90getZP9009090h9090cGDGameLayer(l90target90j3));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90updateGDObject9019090hI9090cGDGameLayer(l90target90j3, 0);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")) THEN
                IF TRUE THEN
                    l90copies := jm90get9019090hO9090cHashMap(this.f90namedObjects, GDInstruction9090u90p9019090hI(this.jself, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90copies = NIL) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90createGrid90109090hOIIDDDDOOI9090cGDExtensionObjectList(l90copies, this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6), GDInstruction9090u90n9019090hI(this.jself, 7), GDInstruction9090u90s9019090hI(this.jself, 8), GDInstruction9090u90s9019090hI(this.jself, 9), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 10)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("RectangularFloodFill::RectangularFloodFill")) THEN
                IF TRUE THEN
                    IF (jr90alen(this.f90floodTiles) = 0) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N168402 := jm90iterator9009090h(this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N168402 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N168402) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90rectangle := jm90next9009090h9090cIterator(jfit90N168402);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90fill9069090hOODDOI9090cGDExtensionObjectList(this.f90floodTiles.a[0], this.f90state, jgetf90gdObject9090cGDGameLayer(l90rectangle), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90s9019090hI(this.jself, 5), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 6)));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("ChatBubble::ChatBubble::DrawChatBubble")) OR (jsw90N16389999 = jr90str("ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")) THEN
                GDInstruction9090u90collect9029090hTO(this.jself, l90name, this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jm90isEmpty9009090h9090cArrayList(this.f90selection) OR (this.f90bubble = GDChatBubble9090sget90NONE())) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90update9049090hIIOO9090cGDChatBubble(this.f90bubble, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), GDInstruction9090u90bubbleString9019090hI(this.jself, 0), GDInstruction9090u90bubbleString9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SpriteMasking::Mask")) THEN
                l90masks := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90masks);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isEmpty9009090h9090cArrayList(l90masks) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N16990699 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N16990699 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N16990699) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90masked := jm90next9009090h9090cIterator(jfit90N16990699);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90clipToSprite9039090hODD9090cGDGameLayer(l90masked, jm90get9019090hI9090cArrayList(l90masks, 0), this.f90maskAnchorX, this.f90maskAnchorY);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN (~jm90isEmpty9009090h9090cArrayList(this.f90selection));
            ELSIF (jsw90N16389999 = jr90str("SpriteMasking::MaskWithShapePainter")) THEN
                l90painters := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90painters);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isEmpty9009090h9090cArrayList(l90painters) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N1699418 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N1699418 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N1699418) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90masked := jm90next9009090h9090cIterator(jfit90N1699418);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90setget(jgetf90fieldMask9090cGDGameLayer(l90masked), jgetf90field9090cGDGameLayer(jm90get9019090hI9090cArrayList(l90painters, 0)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN (~jm90isEmpty9009090h9090cArrayList(this.f90selection));
            ELSIF (jsw90N16389999 = jr90str("CurvedMovement::CreatePathFromSvg")) THEN
                jm90create9029090hOO9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("CurvedMovement::ScalePath")) THEN
                jm90scale9039090hODD9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetSceneVariableAsBoolean")) THEN
                l90sceneFlag := Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90name) & jisa90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90name))) THEN
                    jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, this.f90scene, l90name, jif90N170052());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSE
                    jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, this.f90scene, l90name, l90sceneFlag);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SceneVariableAsBoolean")) THEN
                l90flagValue := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90actualFlag := jif90N1701995();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # ((l90actualFlag = Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)))));
            ELSIF (jsw90N16389999 = jr90str("ToggleSceneVariableAsBoolean")) THEN
                GDInstruction9090u90toggle9029090hOT(this.jself, this.f90scene, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ToggleGlobalVariableAsBoolean")) THEN
                GDInstruction9090u90toggle9029090hOT(this.jself, this.f90game, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("PushNumber")) OR (jsw90N16389999 = jr90str("SceneVariablePushNumber")) THEN
                jm90resize9059090hOTIDZ9090cGDInstructionVariables(this.f90variables, jif90N170555(), l90name, 0, GDInstruction9090u90n9019090hI(this.jself, 1), TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("GlobalVariablePushString")) OR (jsw90N16389999 = jr90str("PushString")) THEN
                jm90pushString9039090hOTO9090cGDInstructionVariables(this.f90variables, jif90N170715(), l90name, GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ArrayTools::AppendAll")) THEN
                jm90appendAll9039090hOOO9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 1), GDInstruction9090u90p9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ArrayTools::ObjectShuffle")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N1709975 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N1709975 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N1709975) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90targetLayer := jm90next9009090h9090cIterator(jfit90N1709975);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90reorder9039090hOOZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90targetLayer), GDInstruction9090u90p9019090hI(this.jself, 2), TRUE);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ArrayTools::Shuffle")) OR (jsw90N16389999 = jr90str("ArrayTools::Sort")) THEN
                jm90reorder9039090hOOZ9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 1), jm90equals9019090hT9090cString(this.f90type, jr90str("ArrayTools::Shuffle")));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("VariableClearChildren")) OR (jsw90N16389999 = jr90str("ClearVariableChildren")) THEN
                l90owner := GDInstruction9090u90owner9019090hT(this.jself, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90children := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90owner, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jr90isArray(l90children) THEN
                    jm90set9039090hOTAT29090cGDInstructionVariables(this.f90variables, l90owner, l90name, jr90newObjArray2(0, 0));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSIF ((l90children # NIL) & jm90isArray9009090h(jr90classOf(l90children))) THEN
                    jm90set9039090hOTU9090cGDInstructionVariables(this.f90variables, l90owner, l90name, Array9090s90newInstance9029090hUI(jm90getComponentType9009090h(jr90classOf(l90children)), 0));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSIF jisa90HashMap(l90children) THEN
                    jm90clear9009090h9090cHashMap((jcast90HashMap(l90children)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SceneVariableRemoveAt")) OR (jsw90N16389999 = jr90str("GlobalVariableRemoveAt")) THEN
                jm90removeAt9039090hOTI9090cGDInstructionVariables(this.f90variables, jif90N1717699(), l90name, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SceneVariableChildCount")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, jm90count9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90name), 1));
            ELSIF (jsw90N16389999 = jr90str("RemoveVariableAt")) THEN
                jm90resize9059090hOTIIZ9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), l90name, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), 0, FALSE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("VariableRemoveChild")) THEN
                jm90removeChild9039090hOTO9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), l90name, GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("VariableChildExists2")) THEN
                RETURN (this.f90inverted # jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), jr90concat(jr90concat(l90name, jr90str(".")), GDInstruction9090u90s9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("VariableChildCount")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, jm90count9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), l90name), 1));
            ELSIF (jsw90N16389999 = jr90str("CompareArgumentAsNumber")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, GDInstruction9090u90number9019090hT(this.jself, GDInstructionOperands9090s90unquote9019090hT(l90name)), 1));
            ELSIF (jsw90N16389999 = jr90str("CopyVariableToArgument")) OR (jsw90N16389999 = jr90str("CopyVariableToArgument2")) THEN
                RETURN GDInstruction9090u90copyToArgument9029090hTT(this.jself, l90name, GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("CopyArgumentToVariable2")) THEN
                l90key := GDInstructionOperands9090s90unquote9019090hT(l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90containsKey9019090hT9090cHashMap(this.f90arguments, l90key)) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90destination90j3 := GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90destination90j3), l90destination90j3, GDInstruction9090s90copyValue9019090hO(jm90get9019090hT9090cHashMap(this.f90arguments, l90key)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SendAsyncRequest")) THEN
                jm90request9079090hOOOOOOAO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 0), GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90s9019090hI(this.jself, 3), GDInstruction9090u90p9019090hI(this.jself, 4), GDInstruction9090u90p9019090hI(this.jself, 5), jr90newObjArray(0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("UnloadFile")) THEN
                jm90unloadStorage9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SpatialSound::SetSoundPosition")) THEN
                jm90positionSound9049090hIDDD9090cGDGlobals(this.f90game, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SpatialSound::SetListenerPosition")) THEN
                jm90moveListener9039090hDDD9090cGDGlobals(this.f90game, GDInstruction9090u90n9019090hI(this.jself, 0), GDInstruction9090u90n9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("GlobalVariableAsBoolean")) THEN
                l90globalFlag := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90activeFlag := jif90N173483();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # ((l90activeFlag = Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)))));
            ELSIF (jsw90N16389999 = jr90str("SetGlobalVariableAsBoolean")) THEN
                jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, this.f90game, l90name, Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("GlobalVolume")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jm90masterVolume9009090h9090cGDGlobals(this.f90game), 1));
            ELSIF (jsw90N16389999 = jr90str("Toolbar::SelectedTool")) THEN
                RETURN (this.f90inverted # GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(jgetf90selectedTool9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 2)), GDInstruction9090u90p9019090hI(this.jself, 1), 0));
            ELSIF (jsw90N16389999 = jr90str("Toolbar::SetTool")) THEN
                jr90setget(jgetf90selectedTool9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N174082 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N174082 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N174082) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90button := jm90next9009090h9090cIterator(jfit90N174082);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90setSwitch9029090hOZ9090cGDInstructionState(this.f90state, l90button, jm90equals9019090hO9090cString(jgetf90selectedTool9090cGDInstructionState(this.f90state), jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90button), jr90str("BuildingName"))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Toolbar::UpdateToolSelection")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N174311 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N174311 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N174311) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90button := jm90next9009090h9090cIterator(jfit90N174311);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90justSwitched9029090hOZ9090cGDInstructionState(this.f90state, l90button, TRUE) THEN
                        jfit90N174361 := jm90iterator9009090h(this.f90selection);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jfi90N174361 := 0;
                        LOOP
                            IF ~jm90hasNext9009090h9090cIterator(jfit90N174361) THEN EXIT END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90otherButton := jm90next9009090h9090cIterator(jfit90N174361);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90otherButton # l90button) THEN
                                jm90setSwitch9029090hOZ9090cGDInstructionState(this.f90state, l90otherButton, FALSE);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                jr90setget(jgetf90selectedTool9090cGDInstructionState(this.f90state), jr90str("None"));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N174565 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N174565 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N174565) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90button := jm90next9009090h9090cIterator(jfit90N174565);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90checked9019090hO9090cGDInstructionState(this.f90state, l90button) THEN
                        jr90setget(jgetf90selectedTool9090cGDInstructionState(this.f90state), String9090s90valueOf9019090hO(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90button), jr90str("BuildingName"))));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetGlobalVolume")) OR (jsw90N16389999 = jr90str("ModGlobalVolume")) THEN
                jm90setMasterVolume9019090hD9090cGDGlobals(this.f90game, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90masterVolume9009090h9090cGDGlobals(this.f90game), 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetSoundChannelPitch")) OR (jsw90N16389999 = jr90str("SetSoundChannelVolume")) OR (jsw90N16389999 = jr90str("SetMusicChannelVolume")) OR (jsw90N16389999 = jr90str("ModVolumeMusicCanal")) OR (jsw90N16389999 = jr90str("ModPitchMusicChannel")) OR (jsw90N16389999 = jr90str("ModPlayingOffsetMusicChannel")) OR (jsw90N16389999 = jr90str("ModPlayingOffsetSoundChannel")) THEN
                RETURN GDInstruction9090u90adjustAudioChannel9009090h(this.jself);
            ELSIF (jsw90N16389999 = jr90str("SoundChannelPlayingOffset")) OR (jsw90N16389999 = jr90str("MusicChannelPlayingOffset")) THEN
                l90playback := jm90get9019090hI((jif90N175024()), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jif90N175177(), 2));
            ELSIF (jsw90N16389999 = jr90str("SoundChannelPitch")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, GDGlobals9090s90pitch9019090hO(jm90get9019090hI9090cHashMap(jgetf90soundChannels9090cGDGlobals(this.f90game), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)))), 2));
            ELSIF (jsw90N16389999 = jr90str("StopSoundChannel")) THEN
                jm90stopSoundChannel9019090hI9090cGDGlobals(this.f90game, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("StopMusicChannel")) THEN
                jm90stopMusicChannel9019090hI9090cGDGlobals(this.f90game, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("UnloadAllAudio")) THEN
                jm90unloadAllAudio9019090hAO9090cGDGlobals(this.f90game, this.f90channels);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("MusicPlaying")) THEN
                RETURN (this.f90inverted # jm90musicPlaying9019090hI9090cGDGlobals(this.f90game, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("MusicPaused")) THEN
                RETURN (this.f90inverted # jm90musicPaused9019090hI9090cGDGlobals(this.f90game, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("SoundChannelVolume")) THEN
                IF TRUE THEN
                    l90channel := jm90get9019090hI9090cHashMap(jgetf90soundChannels9090cGDGlobals(this.f90game), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jif90N1759901(), 2));
                END;
            ELSIF (jsw90N16389999 = jr90str("MusicChannelVolume")) OR (jsw90N16389999 = jr90str("MusicCanalVolume")) THEN
                l90music := jm90get9019090hI9090cHashMap(jgetf90musicChannels9090cGDGlobals(this.f90game), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jif90N1761299(), 2));
            ELSIF (jsw90N16389999 = jr90str("FileSystem::MakeDirectory")) OR (jsw90N16389999 = jr90str("FileSystem.MakeDirectory")) THEN
                IF TRUE THEN
                    l90created := jm90makeDirectory9019090hO9090cGDDirectories(GDDirectories9090s90getInstance9009090h(), GDInstruction9090u90s9019090hI(this.jself, 0));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 1))) THEN
                        jm90set9039090hOOT9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 1), jif90N1763998());
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN l90created;
                END;
            ELSIF (jsw90N16389999 = jr90str("Screenshot::TakeScreenshot")) THEN
                jm90save9019090hO9090cGDScreenshot(GDScreenshot9090s90getInstance9009090h(), GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ShowLayer")) OR (jsw90N16389999 = jr90str("HideLayer")) THEN
                jm90setLayerVisible9029090hOZ9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), jm90equals9019090hT9090cString(this.f90type, jr90str("ShowLayer")));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("LayerVisible")) THEN
                RETURN (this.f90inverted # jm90layerVisible9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("SetWindowTitle")) THEN
                jm90setTitle9019090hO9090cCanvas(jgetf90abCanvas9090cABToGBUtil(ABToGBUtil9090s90getInstance9009090h()), GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetAdaptGameResolutionAtRuntime")) THEN
                jm90setAdaptResolution9039090hZII9090cGDUtil(this.f90util, ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 1))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1))), jif90N1769951(), jif90N177013());
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetGameResolutionResizeMode")) THEN
                jm90setResizeMode9019090hO9090cGDUtil(this.f90util, GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("HideCursor")) OR (jsw90N16389999 = jr90str("CacheSouris")) THEN
                jm90setVisible9019090hZ9090cGDPointer(GDPointer9090s90getInstance9009090h(), FALSE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ShowCursor")) OR (jsw90N16389999 = jr90str("MontreSouris")) THEN
                jm90setVisible9019090hZ9090cGDPointer(GDPointer9090s90getInstance9009090h(), TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("IsMouseInsideCanvas")) THEN
                RETURN (this.f90inverted # jm90mouseInsideCanvas9009090h9090cGDUtil(this.f90util));
            ELSIF (jsw90N16389999 = jr90str("CameraBorderLeft")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, jm90cameraLeft9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)), 3));
            ELSIF (jsw90N16389999 = jr90str("CameraBorderTop")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, jm90cameraTop9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)), 3));
            ELSIF (jsw90N16389999 = jr90str("CameraBorderRight")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, (jm90cameraLeft9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)) + jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util)), 3));
            ELSIF (jsw90N16389999 = jr90str("CameraBorderBottom")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, (jm90cameraTop9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)) + jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util)), 3));
            ELSIF (jsw90N16389999 = jr90str("CameraAngle")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cHashMap(jgetf90cameraAngles9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 3), 0.0D0)), 1));
            ELSIF (jsw90N16389999 = jr90str("SetCameraAngle")) OR (jsw90N16389999 = jr90str("RotateCamera")) THEN
                l90angleLayer := GDInstruction9090u90s9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90previousAngle := jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(jgetf90cameraAngles9090cGDInstructionState(this.f90state), l90angleLayer, 0.0D0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90angleValue := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jswcont90N178077 := FALSE;
                jsw90N178077 := GDInstruction9090u90p9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N178077 = jr90str("+")) THEN
                        l90angleValue := (l90previousAngle + l90angleValue);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N178077 = jr90str("-")) THEN
                        l90angleValue := (l90previousAngle - l90angleValue);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N178077 = jr90str("*")) THEN
                        l90angleValue := (l90previousAngle * l90angleValue);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N178077 = jr90str("/")) THEN
                        IF (l90angleValue = jr90d(0.0D0)) THEN
                            RETURN FALSE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90angleValue := (l90previousAngle / l90angleValue);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N178077 = jr90str("=")) OR (jsw90N178077 = jr90str("")) THEN
                        EXIT;
                    ELSE
                        jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Camera rotation operator "), GDInstruction9090u90p9019090hI(this.jself, 1))));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                jm90put9029090hTD9090cHashMap(jgetf90cameraAngles9090cGDInstructionState(this.f90state), l90angleLayer, l90angleValue);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetGameResolutionSize")) THEN
                jm90setResolution9029090hII9090cGDUtil(this.f90util, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("FollowObjectsWithCamera::FollowObjectsWithCamera")) OR (jsw90N16389999 = jr90str("FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")) THEN
                RETURN GDInstruction9090u90followGroup9009090h(this.jself);
            ELSIF (jsw90N16389999 = jr90str("CopyCameraSettings::CopyCameraSettings")) THEN
                RETURN GDInstruction9090u90copyView9009090h(this.jself);
            ELSIF (jsw90N16389999 = jr90str("TravelToRandomPositions::TravelToRandomPositions")) THEN
                RETURN GDInstruction9090u90travel9029090hIAO(this.jself, l90index, l90picked);
            ELSIF (jsw90N16389999 = jr90str("Tween::TweenSceneVariableNumber3")) THEN
                jm90startSceneVariable9089090hOOOTDOJU9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), this.f90scene, this.f90variables, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2)), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), Math9090s90round9019090hD((jr90d(1000.0D0) * GDInstruction9090u90n9019090hI(this.jself, 5))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Tween::TweenCameraPosition")) THEN
                jm90startCamera9079090hOOODDOU9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 4), (GDInstruction9090u90n9019090hI(this.jself, 2) - (jr90d(jr90d(jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util))) / 2.0D0)), (GDInstruction9090u90n9019090hI(this.jself, 3) - (jr90d(jr90d(jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util))) / 2.0D0)), GDInstruction9090u90s9019090hI(this.jself, 6), Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, 5)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ZoomCamera")) THEN
                jm90setCameraZoom9029090hOD9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetCameraCenterX")) THEN
                RETURN GDInstruction9090u90moveCamera9019090hZ(this.jself, TRUE);
            ELSIF (jsw90N16389999 = jr90str("SetCameraCenterY")) THEN
                RETURN GDInstruction9090u90moveCamera9019090hZ(this.jself, FALSE);
            ELSIF (jsw90N16389999 = jr90str("ClampCamera")) THEN
                GDInstruction9090u90clampCamera9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("DragCameraWithPointer::DragCameraWithPointer")) THEN
                GDInstruction9090u90dragCamera9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("PauseMusicChannel")) OR (jsw90N16389999 = jr90str("ResumeMusicChannel")) OR (jsw90N16389999 = jr90str("RePlaySoundCanal")) OR (jsw90N16389999 = jr90str("PauseSoundCanal")) OR (jsw90N16389999 = jr90str("FadeMusicVolume")) OR (jsw90N16389999 = jr90str("FadeSoundVolume")) THEN
                l90channel90j1 := jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90channel90j1 >= 0) THEN
                    jm90channel9059090hOITID9090cGDInstructionState(this.f90state, this.f90game, l90channel90j1, this.f90type, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), GDInstruction9090u90n9019090hI(this.jself, 3));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("MouseX")) OR (jsw90N16389999 = jr90str("CursorX")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, (jm90MouseX9009090h9090cGDUtil(this.f90util) + jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hOI9090cHashMap(jgetf90cameraX9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 3), 0))), 1));
            ELSIF (jsw90N16389999 = jr90str("MouseY")) OR (jsw90N16389999 = jr90str("SourisY")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, (jm90MouseY9009090h9090cGDUtil(this.f90util) + jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hOI9090cHashMap(jgetf90cameraY9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 3), 0))), 1));
            ELSIF (jsw90N16389999 = jr90str("SoundPaused")) THEN
                RETURN (this.f90inverted # jm90soundPaused9019090hI9090cGDGlobals(this.f90game, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("SoundStopped")) THEN
                RETURN (this.f90inverted # jm90soundStopped9019090hI9090cGDGlobals(this.f90game, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("SoundPlaying")) THEN
                l90soundIndex := jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # (((~jm90soundPaused9019090hI9090cGDGlobals(this.f90game, l90soundIndex)) & (~jm90soundStopped9019090hI9090cGDGlobals(this.f90game, l90soundIndex)))));
            ELSIF (jsw90N16389999 = jr90str("VarScene")) THEN
                IF jm90contains9019090hT9090cString(l90name, jr90str("[")) THEN
                    l90reference := GDInstruction9090u90structurePath9019090hT(this.jself, l90name);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90left := jif90N1804990();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, l90left, 1));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF (jsw90N16389999 = jr90str("NumberVariable")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, GDInstruction9090u90number9019090hT(this.jself, l90name), 1));
            ELSIF (jsw90N16389999 = jr90str("StringVariable")) THEN
                l90stringField := jif90N180775();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90stringOwner := GDInstruction9090u90owner9019090hT(this.jself, l90stringField);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90currentText := jif90N1809922();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(l90currentText, GDInstruction9090u90s9019090hI(this.jself, 2)), GDInstruction9090u90p9019090hI(this.jself, 1), 0));
            ELSIF (jsw90N16389999 = jr90str("SetStringVariable")) THEN
                jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), jif90N1811899(), GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("JSONToVariableStructure2")) OR (jsw90N16389999 = jr90str("JSONToGlobalVariableStructure")) THEN
                l90serialized := GDInstruction9090u90s9019090hI(this.jself, 0);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isEmpty9009090h9090cString(l90serialized) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90parsed := JSONObject9090new9019090hT(l90serialized);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90destinationPath := GDInstruction9090u90p9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90destinationOwner := jif90N181518();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90destinationOwner, l90destinationPath) THEN
                    GDInstruction9090u90readStructure9029090hOO(this.jself, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90destinationOwner, l90destinationPath), l90parsed);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSE
                    jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, l90destinationOwner, l90destinationPath, GDInstruction9090u90jsonValue9019090hO(this.jself, l90parsed));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ModVarGlobalTxt")) THEN
                l90globalTextPath := GDInstruction9090u90structurePath9019090hT(this.jself, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90fieldDot := jm90indexOf9019090hC9090cString(l90globalTextPath, 46);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90rootField := jif90N1819921();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jm90containsKey9019090hT9090cHashMap(jgetf90implicitStructureStrings9090cGDGlobals(this.f90game), l90globalTextPath) OR (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90game, l90rootField))) THEN
                    jm90put9029090hTO9090cHashMap(jgetf90implicitStructureStrings9090cGDGlobals(this.f90game), l90globalTextPath, GDInstruction9090u90s9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, this.f90game, l90globalTextPath, GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ModVarGlobal")) THEN
                jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, this.f90game, l90name, GDInstruction9090u90adjusted9029090hDI(this.jself, GDInstruction9090u90numericVariable9029090hOT(this.jself, this.f90game, l90name), 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ModVarSceneTxt")) THEN
                l90textPath := GDInstruction9090u90structurePath9019090hT(this.jself, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90textPrefix := jif90N182450();
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90set9039090hOTT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90textPath, jr90concat(l90textPrefix, GDInstruction9090u90s9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ModVarScene")) THEN
                l90numericPath := GDInstruction9090u90structurePath9019090hT(this.jself, l90name);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90next := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90accumulate := (jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 2), jr90str("TimeDelta(")) & ((jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR jm90equals9019090hO9090cString(jr90str("-"), GDInstruction9090u90p9019090hI(this.jself, 1)))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90stored := jif90N1829978();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90prior := jif90N183165();
                IF jr90exc # NIL THEN RETURN FALSE END;
                
                jswcont90N183282 := FALSE;
                jsw90N183282 := GDInstruction9090u90p9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N183282 = jr90str("+")) THEN
                        l90result90j2 := (l90prior + l90next);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N183282 = jr90str("-")) THEN
                        l90result90j2 := (l90prior - l90next);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N183282 = jr90str("*")) THEN
                        l90result90j2 := (l90prior * l90next);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N183282 = jr90str("/")) THEN
                        l90result90j2 := (l90prior / l90next);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSE
                        l90result90j2 := l90next;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, this.f90scene, l90numericPath, l90result90j2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 2), jr90str(".DraggableSliderControl::")) OR (((jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 1)) & ((jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 2), jr90str("/")) OR jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 2), jr90str("ExtendedMath::"))))) & (l90result90j2 # Math9090s90rint9019090hD(l90result90j2))))) THEN
                    jm90put9029090hTD9090cHashMap(jgetf90sliderNumbers9090cGDInstructionState(this.f90state), l90numericPath, l90result90j2);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSE
                    jm90remove9019090hT9090cHashMap(jgetf90sliderNumbers9090cGDInstructionState(this.f90state), l90numericPath);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF l90accumulate THEN
                    l90written := jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90numericPath))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90put9029090hTD9090cHashMap(jgetf90sceneFractions9090cGDInstructionState(this.f90state), l90numericPath, (l90result90j2 - l90written));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSE
                    jm90remove9019090hT9090cHashMap(jgetf90sceneFractions9090cGDInstructionState(this.f90state), l90numericPath);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SetNumberVariable")) THEN
                IF (jm90contains9019090hT9090cString(l90name, jr90str("].")) & (jm90indexOf9019090hC9090cString(l90name, 91) > 0)) THEN
                    l90field90j1 := GDInstruction9090u90structurePath9019090hT(this.jself, l90name);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90root := GDInstruction9090u90owner9019090hT(this.jself, l90field90j1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90priorChildValue := jif90N184384();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, l90root, l90field90j1, GDInstruction9090u90adjusted9029090hDI(this.jself, l90priorChildValue, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((((jm90contains9019090hT9090cString(l90name, jr90str(".")) & (~jm90startsWith9019090hT9090cString(l90name, jr90str("this.")))) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), jm90substring9029090hII9090cString(l90name, 0, jm90indexOf9019090hC9090cString(l90name, 46))))) OR ((((jm90indexOf9019090hC9090cString(l90name, 91) > 0) & jm90endsWith9019090hT9090cString(l90name, jr90str("]"))) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), jm90substring9029090hII9090cString(l90name, 0, jm90indexOf9019090hC9090cString(l90name, 91)))))) THEN
                    l90path := GDInstruction9090u90structurePath9019090hT(this.jself, l90name);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90variableOwner := GDInstruction9090u90owner9019090hT(this.jself, l90path);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90oldValue := jif90N185003();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, l90variableOwner, l90path, GDInstruction9090u90adjusted9029090hDI(this.jself, l90oldValue, 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 1)) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), l90name)) THEN
                    jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90name), l90name, GDInstruction9090u90n9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90previous := jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, 0.0D0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90operand := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jswcont90N185468 := FALSE;
                jsw90N185468 := GDInstruction9090u90p9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N185468 = jr90str("+")) THEN
                        jm90put9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, (l90previous + l90operand));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N185468 = jr90str("-")) THEN
                        jm90put9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, (l90previous - l90operand));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N185468 = jr90str("*")) THEN
                        jm90put9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, (l90previous * l90operand));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSIF (jsw90N185468 = jr90str("/")) THEN
                        jm90put9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, (l90previous / l90operand));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    ELSE
                        jm90put9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, l90operand);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("PinchGesture::IsPinching")) THEN
                RETURN (this.f90inverted # jm90pinching9009090h9090cGDInstructionState(this.f90state));
            ELSIF (jsw90N16389999 = jr90str("TouchX")) OR (jsw90N16389999 = jr90str("TouchY")) THEN
                l90horizontal := jm90equals9019090hT9090cString(this.f90type, jr90str("TouchX"));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, (jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), l90horizontal) + (jif90N186121())), 2));
            ELSIF (jsw90N16389999 = jr90str("HasTouchEnded")) THEN
                RETURN (this.f90inverted # jm90ended9019090hI9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("SystemInfo::HasTouchScreen")) THEN
                l90touchScreenFactory := TouchScreenFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # ((jm90isTouch9009090h9090cTouchScreenFactory(l90touchScreenFactory) & (((~jm90isFingerControls9009090h9090cGDConfig(GDConfig9090s90getInstance9009090h())) OR (jm90getTouchScreenType9009090h9090cTouchScreenFactory(l90touchScreenFactory) # jgetf90NOTOUCH9090cTouchScreenTypesFactory(TouchScreenTypesFactory9090s90getInstance9009090h())))))));
            ELSIF (jsw90N16389999 = jr90str("SystemInfo::IsPreview")) THEN
                RETURN this.f90inverted;
            ELSIF (jsw90N16389999 = jr90str("AnyKeyReleased")) THEN
                RETURN (this.f90inverted # jm90anyKeyReleased9009090h9090cGDInstructionState(this.f90state));
            ELSIF (jsw90N16389999 = jr90str("VoiceRecognition::StartListening")) THEN
                jm90listen9019090hO9090cGDVoiceRecognition(jgetf90voiceRecognition9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("VoiceRecognition::OnSuccess")) THEN
                RETURN (this.f90inverted # jm90success9009090h9090cGDVoiceRecognition(jgetf90voiceRecognition9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("VoiceRecognition::OnError")) THEN
                RETURN (this.f90inverted # jm90failed9009090h9090cGDVoiceRecognition(jgetf90voiceRecognition9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::C_Any_Button_pressed")) THEN
                RETURN (this.f90inverted # jm90buttonHeld9029090hIT9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), jr90str("")));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::C_Button_released")) THEN
                RETURN (this.f90inverted # jm90buttonReleased9029090hIO9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), GDInstruction9090u90s9019090hI(this.jself, 2)));
            ELSIF (jsw90N16389999 = jr90str("SpriteMultitouchJoystick::StickForce")) OR (jsw90N16389999 = jr90str("SpriteMultitouchJoystick::StickAngle")) THEN
                RETURN (this.f90inverted # GDInstructionOperands9090s90compare9039090hDOD(jm90touchStick9039090hIOU9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), GDInstruction9090u90s9019090hI(this.jself, 4), jm90endsWith9019090hT9090cString(this.f90type, jr90str("StickAngle"))), GDInstruction9090u90p9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2)));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::StickForce")) THEN
                RETURN (this.f90inverted # GDInstructionOperands9090s90compare9039090hDOD(jm90stick9039090hIOZ9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), GDInstruction9090u90s9019090hI(this.jself, 4), FALSE), GDInstruction9090u90p9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2)));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::IsButtonJustPressed")) THEN
                RETURN (this.f90inverted # jm90gamepadJustPressed9029090hIO9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), GDInstruction9090u90s9019090hI(this.jself, 2)));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::C_any_button_released")) THEN
                RETURN (this.f90inverted # jm90anyGamepadButtonReleased9019090hI9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")) THEN
                RETURN (this.f90inverted # jm90touchBeganOnSide9029090hUI9090cGDInstructionState(this.f90state, jm90equalsIgnoreCase9019090hO9090cString(jr90str("Left"), GDInstruction9090u90s9019090hI(this.jself, 2)), jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util)));
            ELSIF (jsw90N16389999 = jr90str("Player::IsSteppingOnFloor")) THEN
                IF TRUE THEN
                    l90end := (jr90alen(this.f90parameters) - 1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90animationIndex := Integer9090s90parseInt9019090hO(GDInstruction9090u90p9019090hI(this.jself, l90end));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N187833 := jm90iterator9009090h(this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N187833 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N187833) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        LOOP
                            l90player := jm90next9009090h9090cIterator(jfit90N187833);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        IF ((~jm90grounded9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90player)) OR (~jm90equals9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, l90animationIndex), jm90getAnimationFromIndex9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player)))))) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90frame90j1 := jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDGameLayer(l90player));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90i := (l90animationIndex + 1);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        WHILE (l90i < l90end) DO
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (l90frame90j1 = Integer9090s90parseInt9019090hO(GDInstruction9090u90p9019090hI(this.jself, l90i))) THEN
                                RETURN (~this.f90inverted);
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90i := l90i + 1;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        END;
                    END;
                    RETURN this.f90inverted;
                END;
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::RequestPointerLock")) THEN
                jm90request9029090hII9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state), jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::ExitPointerLock")) THEN
                jm90exit9009090h9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::isPointerActuallyLocked")) THEN
                RETURN this.f90inverted;
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::isPointerLockUnavailable")) THEN
                RETURN (~this.f90inverted);
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::isPointerLocked")) OR (jsw90N16389999 = jr90str("MousePointerLock::isEmulatingPointerLock")) THEN
                RETURN (this.f90inverted # jm90active9009090h9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::IsMoving")) THEN
                jm90hover9029090hII9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state), jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # (((jgetf90dx9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)) # jr90d(0.0D0)) OR (jgetf90dy9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)) # jr90d(0.0D0)))));
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::MovementX")) OR (jsw90N16389999 = jr90str("MousePointerLock::MovementY")) THEN
                jm90hover9029090hII9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state), jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jif90N1888993(), 1));
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::TouchSpeedFactor")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jgetf90touchSpeed9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)), 1));
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::SetMovementX")) THEN
                jr90setget(jgetf90dx9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90dx9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)), 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::SetMovementY")) THEN
                jr90setget(jgetf90dy9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90dy9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)), 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("MousePointerLock::SetTouchSpeedFactor")) THEN
                jr90setget(jgetf90touchSpeed9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90touchSpeed9090cGDRelativePointer(jgetf90relativePointer9090cGDInstructionState(this.f90state)), 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("CursorMovement::CursorIsMoving")) THEN
                RETURN (this.f90inverted # jm90cursorMoving9029090hII9090cGDInstructionState(this.f90state, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util)));
            ELSIF (jsw90N16389999 = jr90str("CursorMovement::CursorStayStill")) THEN
                RETURN (this.f90inverted # jm90cursorStill9039090hIID9090cGDInstructionState(this.f90state, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util), GDInstruction9090u90n9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::C_Controller_X_is_connected")) THEN
                RETURN (this.f90inverted # (~jm90isEmpty9009090h9090cString(jm90gamepadType9019090hI9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1))))));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::C_Controller_type")) THEN
                IF TRUE THEN
                    l90controllerPlayer := GDInstruction9090u90n9019090hI(this.jself, 1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90controllerType := GDInstruction9090u90s9019090hI(this.jself, 2);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF ((((l90controllerPlayer < jr90d(1.0D0)) OR (l90controllerPlayer > jr90d(5.0D0))) OR (l90controllerPlayer # jr90d(jr90d(jr90d2i(l90controllerPlayer))))) OR jm90isEmpty9009090h9090cString(l90controllerType)) THEN
                        RETURN this.f90inverted;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90controllerName := jm90gamepadType9019090hI9090cGDInstructionState(this.f90state, jr90d2i(l90controllerPlayer));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90length := jm90length9009090h9090cString(l90controllerType);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90offset90j1 := 0;
                    WHILE (l90offset90j1 <= (jm90length9009090h9090cString(l90controllerName) - l90length)) DO
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF DesktopStringSupport9090s90region9069090hTZITII(l90controllerName, TRUE, l90offset90j1, l90controllerType, 0, l90length) THEN
                            RETURN (~this.f90inverted);
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90offset90j1 := l90offset90j1 + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN this.f90inverted;
                END;
            ELSIF (jsw90N16389999 = jr90str("Gamepads::C_Axis_pushed")) OR (jsw90N16389999 = jr90str("SpriteMultitouchJoystick::IsDirectionPushed4Way")) THEN
                RETURN (this.f90inverted # jm90held9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 3)));
            ELSIF (jsw90N16389999 = jr90str("Gamepads::C_Button_pressed")) THEN
                IF (jm90gamepadCount9009090h9090cGDInstructionState(this.f90state) > 0) THEN
                    RETURN (this.f90inverted # jm90buttonHeld9029090hIO9090cGDInstructionState(this.f90state, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)), GDInstruction9090u90s9019090hI(this.jself, 2)));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # jm90held9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 2)));
            ELSIF (jsw90N16389999 = jr90str("SpriteMultitouchJoystick::IsButtonPressed")) THEN
                RETURN (this.f90inverted # jm90held9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 2)));
            ELSIF (jsw90N16389999 = jr90str("BackButton::onBackButtonPressed")) THEN
                RETURN (this.f90inverted # jm90justPressed9019090hT9090cGDInstructionState(this.f90state, jr90str("Escape")));
            ELSIF (jsw90N16389999 = jr90str("KeyFromTextPressed")) OR (jsw90N16389999 = jr90str("KeyPressed")) THEN
                RETURN (this.f90inverted # jm90held9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("DeviceVibration::StartVibration")) THEN
                jm90start9019090hI9090cGDDeviceVibration(jgetf90vibration9090cGDInstructionState(this.f90state), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 0)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("DeviceVibration::StartVibrationPattern")) THEN
                jm90startPattern9019090hO9090cGDDeviceVibration(jgetf90vibration9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SaveState::SetVariableSaveConfiguration")) THEN
                jm90configure9039090hOZO9090cGDSceneSave(jgetf90saves9090cGDInstructionState(this.f90state), GDInstruction9090u90p9019090hI(this.jself, 1), (jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2))), GDInstruction9090u90s9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SaveState::SaveJustSucceeded")) OR (jsw90N16389999 = jr90str("SaveState::SaveJustFailed")) OR (jsw90N16389999 = jr90str("SaveState::LoadJustSucceeded")) OR (jsw90N16389999 = jr90str("SaveState::LoadJustFailed")) THEN
                RETURN (this.f90inverted # jm90completed9039090hUUJ9090cGDSceneSave(jgetf90saves9090cGDInstructionState(this.f90state), jm90startsWith9019090hT9090cString(this.f90type, jr90str("SaveState::Save")), jm90endsWith9019090hT9090cString(this.f90type, jr90str("Succeeded")), jm90frameIndex9009090h9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("SaveState::TimeSinceLastSave")) OR (jsw90N16389999 = jr90str("SaveState::TimeSinceLastLoad")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jm90elapsed9029090hUJ9090cGDSceneSave(jgetf90saves9090cGDInstructionState(this.f90state), jm90endsWith9019090hT9090cString(this.f90type, jr90str("Save")), jm90sceneTime9009090h9090cGDInstructionState(this.f90state)), 1));
            ELSIF (jsw90N16389999 = jr90str("DeviceSensors::ActivateOrientationListener")) THEN
                jm90listenForOrientation9019090hZ9090cGDInstructionState(this.f90state, TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("DeviceSensors::DeactivateOrientationListener")) THEN
                jm90listenForOrientation9019090hZ9090cGDInstructionState(this.f90state, FALSE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("DeviceSensors::OrientationSensorActive")) THEN
                RETURN (this.f90inverted # jm90orientationActive9009090h9090cGDInstructionState(this.f90state));
            ELSIF (jsw90N16389999 = jr90str("DeviceVibration::StopVibration")) THEN
                jm90stop9009090h9090cGDDeviceVibration(jgetf90vibration9090cGDInstructionState(this.f90state));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ResetTimer")) THEN
                jm90resetTimer9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("NoCollisionPoint")) OR (jsw90N16389999 = jr90str("AnyCollisionPoint")) THEN
                IF TRUE THEN
                    l90requireHit := jm90equals9019090hT9090cString(this.f90type, jr90str("AnyCollisionPoint"));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90pointX := GDInstruction9090u90n9019090hI(this.jself, 1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90pointY := GDInstruction9090u90n9019090hI(this.jself, 2);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hTO(this.jself, l90name, this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N19919922 := jm90iterator9009090h(this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N19919922 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N19919922) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90candidate := jm90next9009090h9090cIterator(jfit90N19919922);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90candidate)) & jm90contains9039090hOII9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90candidate, jr90l2i(Math9090s90round9019090hD((l90pointX + (this.f90originX * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90candidate))))))), jr90l2i(Math9090s90round9019090hD((l90pointY + (this.f90originY * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90candidate))))))))) THEN
                            RETURN (this.f90inverted # l90requireHit);
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN (this.f90inverted = l90requireHit);
                END;
            ELSIF (jsw90N16389999 = jr90str("NoCursorOnVisibleObject")) OR (jsw90N16389999 = jr90str("NoCursorOnObject")) OR (jsw90N16389999 = jr90str("CursorOnAny")) THEN
                l90matchRequired := jm90equals9019090hT9090cString(this.f90type, jr90str("CursorOnAny"));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90visibleOnly := jm90equals9019090hT9090cString(this.f90type, jr90str("NoCursorOnVisibleObject"));
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hTO(this.jself, l90name, this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N19924996 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N19924996 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N19924996) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    LOOP
                        l90candidate := jm90next9009090h9090cIterator(jfit90N19924996);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90visibleOnly & (~jm90isVisible9009090h9090cGDGameLayer(l90candidate))) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90candidate)) & jm90overPointer9039090hOII9090cGDInstructionState(this.f90state, l90candidate, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util))) THEN
                        RETURN (this.f90inverted # l90matchRequired);
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    END;
                END;
                RETURN (this.f90inverted = l90matchRequired);
            ELSIF (jsw90N16389999 = jr90str("NoJoystickPressed")) OR (jsw90N16389999 = jr90str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")) THEN
                GDInstruction9090u90collect9029090hTO(this.jself, l90name, this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90joystickPressed := FALSE;
                jfit90N1992850 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N1992850 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N1992850) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90joystick := jm90next9009090h9090cIterator(jfit90N1992850);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90joystick) THEN
                        l90joystickPressed := TRUE;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN (this.f90inverted # (jif90N19929988()));
            ELSIF (jsw90N16389999 = jr90str("MouseButtonFromTextPressed")) OR (jsw90N16389999 = jr90str("SourisBouton")) OR (jsw90N16389999 = jr90str("MouseButtonPressed")) THEN
                RETURN (this.f90inverted # jm90pointerDown9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("SwipeGesture::EnableSwipeDetection")) THEN
                jr90setget(jgetf90enabled9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state)), Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jgetf90enabled9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state))) THEN
                    jr90setget(jgetf90active9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state)), FALSE);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SwipeGesture::SetLayer")) THEN
                jr90setget(jgetf90layer9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state)), GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SwipeGesture::DrawSwipe")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jgetf90active9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state)) THEN
                    jfit90N1993500 := jm90iterator9009090h(this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N1993500 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N1993500) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90painter := jm90next9009090h9090cIterator(jfit90N1993500);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90painter)) THEN
                            l90swipe := jgetf90swipe9090cGDInstructionState(this.f90state);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jm90draw9069090hZIIIII9090cGDPrimitiveDrawing((jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90painter))), FALSE, (jgetf90x9090cSwipe(l90swipe) - jm90getXP9009090h9090cGDGameLayer(l90painter)), (jgetf90y9090cSwipe(l90swipe) - jm90getYP9009090h9090cGDGameLayer(l90painter)), (jgetf90lastX9090cSwipe(l90swipe) - jm90getXP9009090h9090cGDGameLayer(l90painter)), (jgetf90lastY9090cSwipe(l90swipe) - jm90getYP9009090h9090cGDGameLayer(l90painter)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)));
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SwipeGesture::IsSwipeInProgress")) THEN
                RETURN (this.f90inverted # jgetf90active9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state)));
            ELSIF (jsw90N16389999 = jr90str("SwipeGesture::HasSwipeJustEnded")) THEN
                RETURN (this.f90inverted # ((jm90frameIndex9009090h9090cGDInstructionState(this.f90state) = jgetf90endFrame9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state)))));
            ELSIF (jsw90N16389999 = jr90str("SwipeGesture::SwipeDirection_4way")) THEN
                RETURN (this.f90inverted # jm90direction9019090hO9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("SwipeGesture::Distance")) OR (jsw90N16389999 = jr90str("SwipeGesture::Duration")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jm90value9029090hTJ9090cSwipe(jgetf90swipe9090cGDInstructionState(this.f90state), this.f90type, jm90sceneTime9009090h9090cGDInstructionState(this.f90state)), 1));
            ELSIF (jsw90N16389999 = jr90str("AnyKeyPressed")) THEN
                RETURN (this.f90inverted # jm90anyKeyPressed9009090h9090cGDInstructionState(this.f90state));
            ELSIF (jsw90N16389999 = jr90str("NbObjet")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, GDInstruction9090u90countInstances9029090hTZ(this.jself, l90name, (jr90alen(this.f90instanceFilters) > 0)), 1));
            ELSIF (jsw90N16389999 = jr90str("KeyReleased")) THEN
                RETURN (this.f90inverted # jm90justReleased9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("MouseButtonReleased")) THEN
                RETURN (this.f90inverted # jm90pointerReleased9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("Physics2::GravityY")) THEN
                jm90changeGravityY9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), this.jself);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Physics2::PrismaticJointLimitsEnabled")) OR (jsw90N16389999 = jr90str("Physics2::PrismaticJointMotorEnabled")) OR (jsw90N16389999 = jr90str("Physics2::RevoluteJointLimitsEnabled")) OR (jsw90N16389999 = jr90str("Physics2::RevoluteJointMotorEnabled")) OR (jsw90N16389999 = jr90str("Physics2::WheelJointMotorEnabled")) THEN
                RETURN (this.f90inverted # ((jm90jointValue9029090hTI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), jm90substring9019090hI9090cString(this.f90type, jm90length9009090h9090cString(jr90str("Physics2::"))), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2))) # jr90d(0.0D0))));
            ELSIF (jsw90N16389999 = jr90str("Physics2::DistanceJointDampingRatio")) OR (jsw90N16389999 = jr90str("Physics2::DistanceJointFrequency")) OR (jsw90N16389999 = jr90str("Physics2::DistanceJointLength")) OR (jsw90N16389999 = jr90str("Physics2::EnablePrismaticJointLimits")) OR (jsw90N16389999 = jr90str("Physics2::EnablePrismaticJointMotor")) OR (jsw90N16389999 = jr90str("Physics2::EnableRevoluteJointMotor")) OR (jsw90N16389999 = jr90str("Physics2::EnableWheelJointMotor")) OR (jsw90N16389999 = jr90str("Physics2::FrictionJointMaxForce")) OR (jsw90N16389999 = jr90str("Physics2::FrictionJointMaxTorque")) OR (jsw90N16389999 = jr90str("Physics2::GearJointRatio")) OR (jsw90N16389999 = jr90str("Physics2::MotorJointAngularOffset")) OR (jsw90N16389999 = jr90str("Physics2::MotorJointCorrectionFactor")) OR (jsw90N16389999 = jr90str("Physics2::MotorJointMaxForce")) OR (jsw90N16389999 = jr90str("Physics2::MotorJointMaxTorque")) OR (jsw90N16389999 = jr90str("Physics2::MotorJointOffset")) OR (jsw90N16389999 = jr90str("Physics2::MouseJointDampingRatio")) OR (jsw90N16389999 = jr90str("Physics2::MouseJointFrequency")) OR (jsw90N16389999 = jr90str("Physics2::MouseJointMaxForce")) OR (jsw90N16389999 = jr90str("Physics2::PrismaticJointLimits")) OR (jsw90N16389999 = jr90str("Physics2::PrismaticJointMaxMotorForce")) OR (jsw90N16389999 = jr90str("Physics2::PrismaticJointMotorSpeed")) OR (jsw90N16389999 = jr90str("Physics2::RevoluteJointLimits")) OR (jsw90N16389999 = jr90str("Physics2::RevoluteJointMaxMotorTorque")) OR (jsw90N16389999 = jr90str("Physics2::RopeJointMaxLength")) OR (jsw90N16389999 = jr90str("Physics2::WeldJointDampingRatio")) OR (jsw90N16389999 = jr90str("Physics2::WeldJointFrequency")) OR (jsw90N16389999 = jr90str("Physics2::WheelJointDampingRatio")) OR (jsw90N16389999 = jr90str("Physics2::WheelJointFrequency")) OR (jsw90N16389999 = jr90str("Physics2::RevoluteJointMotorSpeed")) OR (jsw90N16389999 = jr90str("Physics2::EnableRevoluteJointLimits")) OR (jsw90N16389999 = jr90str("Physics2::WheelJointMaxMotorTorque")) OR (jsw90N16389999 = jr90str("Physics2::WheelJointMotorSpeed")) THEN
                jm90adjustJoint9029090hTO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), this.f90type, this.jself);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Physics2::Gravity")) THEN
                jm90gravity9029090hDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Physics2::TimeScale")) THEN
                jm90timeScale9019090hD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Physics2::JointReactionForce")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jm90reactionForce9019090hI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2))), 3));
            ELSIF (jsw90N16389999 = jr90str("Physics2::MouseJointTarget")) THEN
                jm90target9039090hIDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("Physics2::Remove joint")) THEN
                jm90remove9019090hI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("HasAnyTouchOrMouseStarted")) OR (jsw90N16389999 = jr90str("HasAnyTouchStarted")) THEN
                RETURN (this.f90inverted # jgetf90touchStarted9090cGDInstructionState(this.f90state));
            ELSIF (jsw90N16389999 = jr90str("KeyFromTextJustPressed")) THEN
                RETURN (this.f90inverted # jm90justPressed9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("SetBooleanVariable")) THEN
                IF jm90contains9019090hT9090cString(l90name, jr90str(".")) THEN
                    l90booleanOwner := GDInstruction9090u90owner9019090hT(this.jself, l90name);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90current90j1 := (jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90booleanOwner, l90name) & jm90equals9019090hO(TRUE, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90booleanOwner, l90name)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, l90booleanOwner, l90name, jif90N199619999());
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90put9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, jif90N19963399());
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("BooleanVariable")) THEN
                IF jm90contains9019090hT9090cString(l90name, jr90str(".")) THEN
                    l90booleanOwner := GDInstruction9090u90owner9019090hT(this.jself, l90name);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90current90j1 := (jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90booleanOwner, l90name) & jm90equals9019090hO(TRUE, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90booleanOwner, l90name)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (this.f90inverted # ((l90current90j1 = Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)))));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # ((((jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(jgetf90eventNumbers9090cGDInstructionState(this.f90state), l90name, 0.0D0)) # jr90d(0))) = Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)))));
            ELSIF (jsw90N16389999 = jr90str("VarGlobalTxt")) THEN
                IF TRUE THEN
                    l90variable := GDInstruction9090u90structurePath9019090hT(this.jself, l90name);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90value := jif90N19969933();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN (this.f90inverted # GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(l90value, GDInstruction9090u90s9019090hI(this.jself, 2)), GDInstruction9090u90p9019090hI(this.jself, 1), 0));
                END;
            ELSIF (jsw90N16389999 = jr90str("BuiltinCommonInstructions::CompareStrings")) THEN
                IF (jm90endsWith9019090hT9090cString(l90name, jr90str(".ObjectName()")) & jm90hasPointerInput9009090h9090cGDInstructionState(this.f90state)) THEN
                    GDInstruction9090u90collect9029090hTO(this.jself, jm90substring9029090hII9090cString(l90name, 0, (jm90length9009090h9090cString(l90name) - jm90length9009090h9090cString(jr90str(".ObjectName()")))), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N1997352 := jm90iterator9009090h(this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N1997352 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N1997352) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90candidate := jm90next9009090h9090cIterator(jfit90N1997352);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (((jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90candidate) OR jm90clicked9019090hO9090cGDInstructionState(this.f90state, l90candidate))) & GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90candidate)), GDInstruction9090u90s9019090hI(this.jself, 2)), GDInstruction9090u90p9019090hI(this.jself, 1), 0)) THEN
                            RETURN (~this.f90inverted);
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN this.f90inverted;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(GDInstruction9090u90s9019090hI(this.jself, 0), GDInstruction9090u90s9019090hI(this.jself, 2)), GDInstruction9090u90p9019090hI(this.jself, 1), 0));
            ELSIF (jsw90N16389999 = jr90str("TimerPaused")) THEN
                RETURN (this.f90inverted # jm90timerPaused9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("PauseTimer")) THEN
                jm90pauseTimer9029090hOZ9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("UnPauseTimer")) THEN
                jm90pauseTimer9029090hOZ9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), FALSE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("RepeatEveryXSeconds::Repeat")) THEN
                RETURN (this.f90inverted # jm90repeatEvery9029090hOD9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2)));
            ELSIF (jsw90N16389999 = jr90str("Timer")) THEN
                RETURN (this.f90inverted # ((jm90timerSeconds9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 2)) >= GDInstruction9090u90n9019090hI(this.jself, 1))));
            ELSIF (jsw90N16389999 = jr90str("KeyFromTextReleased")) THEN
                RETURN (this.f90inverted # jm90justReleased9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)));
            ELSIF (jsw90N16389999 = jr90str("CompareTimer")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jm90timerSeconds9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 1)), 2));
            ELSIF (jsw90N16389999 = jr90str("Inventories::HasItem")) THEN
                l90item90j2 := GDInstruction9090u90s9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90itemCount := jr90concat(jr90concat(jr90concat(jr90concat(jr90str("Inventories."), GDInstruction9090u90s9019090hI(this.jself, 1)), jr90str(".")), l90item90j2), jr90str(".Count"));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # ((((~jm90isEmpty9009090h9090cString(l90item90j2)) & jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90itemCount)) & (jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, this.f90scene, l90itemCount)))) > jr90d(0.0D0)))));
            ELSIF (jsw90N16389999 = jr90str("Inventories::AddItem")) OR (jsw90N16389999 = jr90str("Inventories::RemoveItem")) THEN
                RETURN jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(jm90get9019090hT9090cHashMap(this.f90behaviorExpressions, this.f90type), jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, jr90str("")), 1, GDInstruction9090u90s9019090hI(this.jself, 1)), 2, GDInstruction9090u90s9019090hI(this.jself, 2)), jr90newIntArray(3), jr90newLongArray(3), jr90newFloatArray(3));
            ELSIF (jsw90N16389999 = jr90str("Sticker::IsStuck")) OR (jsw90N16389999 = jr90str("Sticker::Sticker::IsStuck")) THEN
                IF TRUE THEN
                    l90first := jif90N19988997();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, l90first), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90parents := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, (l90first + 2)), l90parents);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (this.f90resultNode >= 0) THEN
                        l90matches90j1 := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90reset9009090h9090cGDInstanceSelection(l90matches90j1);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90found := FALSE;
                        jfit90N19999256 := jm90iterator9009090h(this.f90selection);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jfi90N19999256 := 0;
                        LOOP
                            IF ~jm90hasNext9009090h9090cIterator(jfit90N19999256) THEN EXIT END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90child90j2 := jm90next9009090h9090cIterator(jfit90N19999256);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jm90consider9019090hO9090cGDInstanceSelection(l90matches90j1, l90child90j2);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90attached := FALSE;
                            jfit90N19999322 := jm90iterator9009090h(l90parents);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            jfi90N19999322 := 0;
                            LOOP
                                IF ~jm90hasNext9009090h9090cIterator(jfit90N19999322) THEN EXIT END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90parent := jm90next9009090h9090cIterator(jfit90N19999322);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                IF jm90attached9029090hOO9090cGDInstructionState(this.f90state, l90child90j2, l90parent) THEN
                                    l90attached := TRUE;
                                    EXIT;
                                END;
                                IF jr90exc # NIL THEN RETURN FALSE END;
                            END;
                            IF (l90attached # this.f90inverted) THEN
                                jm90include9019090hO9090cGDInstanceSelection(l90matches90j1, l90child90j2);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                                l90found := TRUE;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        RETURN l90found;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N199995990 := jm90iterator9009090h(this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N199995990 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N199995990) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90child90j2 := jm90next9009090h9090cIterator(jfit90N199995990);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jfit90N199995998 := jm90iterator9009090h(l90parents);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jfi90N199995998 := 0;
                        LOOP
                            IF ~jm90hasNext9009090h9090cIterator(jfit90N199995998) THEN EXIT END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90parent := jm90next9009090h9090cIterator(jfit90N199995998);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF jm90attached9029090hOO9090cGDInstructionState(this.f90state, l90child90j2, l90parent) THEN
                                RETURN (~this.f90inverted);
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                    END;
                    RETURN this.f90inverted;
                END;
            ELSIF (jsw90N16389999 = jr90str("Distance")) THEN
                IF this.f90distanceTargets THEN
                    RETURN GDInstruction9090u90selectDistanceTargets9009090h(this.jself);
                END;
                IF (this.f90resultNode >= 0) THEN
                    RETURN GDInstruction9090u90objects9039090hTIAO(this.jself, l90name, l90index, l90picked);
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hTO(this.jself, l90name, this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90destinationsForDistance := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90destinationsForDistance);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90distanceLimit := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N2000991 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N2000991 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N2000991) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    LOOP
                        l90from90j1 := jm90next9009090h9090cIterator(jfit90N2000991);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isDestroyed9009090h9090cGDGameLayer(l90from90j1) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N2001299 := jm90iterator9009090h(l90destinationsForDistance);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N2001299 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N2001299) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        LOOP
                            l90to90j1 := jm90next9009090h9090cIterator(jfit90N2001299);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        IF ((l90from90j1 = l90to90j1) OR jm90isDestroyed9009090h9090cGDGameLayer(l90to90j1)) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90dx90j1 := jr90d((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90to90j1)) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90from90j1))));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90dy90j1 := jr90d((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90to90j1)) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90from90j1))));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (this.f90inverted # ((Math9090s90sqrt9019090hD(((l90dx90j1 * l90dx90j1) + (l90dy90j1 * l90dy90j1))) < l90distanceLimit))) THEN
                            GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90from90j1);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            RETURN TRUE;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        END;
                    END;
                        EXIT;
                    END;
                END;
                RETURN FALSE;
            ELSIF (jsw90N16389999 = jr90str("LinkTools::LinkPathFinding::MoveTo")) OR (jsw90N16389999 = jr90str("LinkTools::LinkPathFinding::ForgetPath")) OR (jsw90N16389999 = jr90str("LinkTools::LinkPathFinding::HasReachedNode")) OR (jsw90N16389999 = jr90str("LinkTools::LinkPathFinding::HasReachedDestination")) OR (jsw90N16389999 = jr90str("LinkTools::LinkPathFinding::IsMoving")) THEN
                RETURN (this.f90inverted # GDLinkedGrid9090s90pathAction9029090hOT(this.jself, jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2))));
            ELSIF (jsw90N16389999 = jr90str("LinkTools::CanReach")) THEN
                RETURN GDInstruction9090u90canReach9019090hAO(this.jself, l90picked);
            ELSIF (jsw90N16389999 = jr90str("LinkTools::CanReachWithMaxWeight")) OR (jsw90N16389999 = jr90str("LinkTools::CanReachWithMaxLength")) THEN
                RETURN (this.f90inverted # GDLinkedGrid9090s90reach9039090hOIZ(this.jself, this.f90resultNode, jm90equals9019090hT9090cString(this.f90type, jr90str("LinkTools::CanReachWithMaxWeight"))));
            ELSIF (jsw90N16389999 = jr90str("Isometry::SnapObjectToIsometricVirtualGrid")) THEN
                RETURN GDLinkedGrid9090s90snap9019090hO(this.jself);
            ELSIF (jsw90N16389999 = jr90str("LinkTools::LinkIsometricRectangularNeighbors")) THEN
                RETURN GDLinkedGrid9090s90linkIsometric9019090hO(this.jself);
            ELSIF (jsw90N16389999 = jr90str("MinesweeperFunctions::CalculateGridNeighbors")) THEN
                RETURN GDInstruction9090u90calculateGridNeighbors9009090h(this.jself);
            ELSIF (jsw90N16389999 = jr90str("LinkTools::LinkHexagonalNeighbors")) THEN
                RETURN GDInstruction9090u90linkHexagonalNeighbors9019090hAO(this.jself, l90picked);
            ELSIF (jsw90N16389999 = jr90str("LinkedObjects::PickObjectsLinkedTo")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90sources := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90sources);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((~jm90isEmpty9009090h9090cArrayList(l90sources)) & (jr90alen(l90picked) > 0)) THEN
                    l90source := GDInstruction9090u90sourceLayer9019090hO(this.jself, l90sources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90clear9009090h9090cArrayList(l90sources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90add9019090hO9090cArrayList(l90sources, l90source);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90linked := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90reset9009090h9090cGDInstanceSelection(l90linked);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90foundLink := FALSE;
                jfit90N201527 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N201527 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N201527) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90candidate := jm90next9009090h9090cIterator(jfit90N201527);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90consider9019090hO9090cGDInstanceSelection(l90linked, l90candidate);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N201566 := jm90iterator9009090h(l90sources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N201566 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N201566) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90source := jm90next9009090h9090cIterator(jfit90N201566);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF (jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90candidate), l90source) OR jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90source), l90candidate)) THEN
                            jm90include9019090hO9090cGDInstanceSelection(l90linked, l90candidate);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            IF (~l90foundLink) THEN
                                GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90candidate);
                                IF jr90exc # NIL THEN RETURN FALSE END;
                            END;
                            IF jr90exc # NIL THEN RETURN FALSE END;
                            l90foundLink := TRUE;
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                END;
                RETURN (this.f90inverted # l90foundLink);
            ELSIF (jsw90N16389999 = jr90str("LinkedObjects::RemoveLinkBetween")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90linkedPartners := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90linkedPartners);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N202052 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N202052 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N202052) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90source := jm90next9009090h9090cIterator(jfit90N202052);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N202060 := jm90iterator9009090h(l90linkedPartners);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N202060 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N202060) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90partner := jm90next9009090h9090cIterator(jfit90N202060);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90source), l90partner);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90partner), l90source);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("LinkedObjects::RemoveAllLinksOf")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N202302 := l90picked;
                jfi90N202302 := 0;
                LOOP
                    IF jfi90N202302 >= jfit90N202302.jlen THEN EXIT END;
                    l90selectedOwner90j1 := jfit90N202302.a[jfi90N202302]; jfi90N202302 := jfi90N202302 + 1;
                    IF ((l90selectedOwner90j1 # NIL) & jm90contains9019090hO9090cArrayList(this.f90selection, l90selectedOwner90j1)) THEN
                        jm90clear9009090h9090cArrayList(this.f90selection);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90add9019090hO9090cArrayList(this.f90selection, l90selectedOwner90j1);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                jfit90N202473 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N202473 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N202473) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90linkedOwner := jm90next9009090h9090cIterator(jfit90N202473);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090s90unlinkAll9019090hO(l90linkedOwner);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("RectangleMovement::MoveToNearestCorner")) OR (jsw90N16389999 = jr90str("RectangleMovement::MoveAlongBorderOfObject")) THEN
                RETURN GDInstruction9090u90followRectangleBorder9019090hAO(this.jself, l90picked);
            ELSIF (jsw90N16389999 = jr90str("LinkedObjects::LinkObjects")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90createdOrbitTarget & (jm90size9009090h9090cArrayList(this.f90selection) > 1)) THEN
                    jm90clear9009090h(jm90subList9029090hII9090cArrayList(this.f90selection, 0, (jm90size9009090h9090cArrayList(this.f90selection) - 1)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90partners := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90partners);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((jr90alen(this.f90instanceFilters) > 0) & (jr90alen(l90picked) = 1)) THEN
                    GDInstruction9090s90restrictLinkSource9029090hOO(this.f90selection, l90picked.a[0]);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090s90restrictLinkSource9029090hOO(l90partners, l90picked.a[0]);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((this.f90nearestNode >= 0) & jm90containsKey9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode)) THEN
                    l90nearest := jm90get9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90contains9019090hO9090cArrayList(this.f90selection, l90nearest) THEN
                        jm90clear9009090h9090cArrayList(this.f90selection);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90add9019090hO9090cArrayList(this.f90selection, l90nearest);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90contains9019090hO9090cArrayList(l90partners, l90nearest) THEN
                        jm90clear9009090h9090cArrayList(l90partners);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        jm90add9019090hO9090cArrayList(l90partners, l90nearest);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N203415 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N203415 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N203415) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90first90j1 := jm90next9009090h9090cIterator(jfit90N203415);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N203423 := jm90iterator9009090h(l90partners);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N203423 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N203423) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90second := jm90next9009090h9090cIterator(jfit90N203423);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        GDInstruction9090s90link9029090hOO(l90first90j1, l90second);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("CharacterMovement::ChooseAnimationDirection")) THEN
                RETURN GDInstruction9090u90objects9039090hOIAO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90index, l90picked);
            ELSIF (jsw90N16389999 = jr90str("PickRandomInstance")) OR (jsw90N16389999 = jr90str("AjoutHasard")) THEN
                RETURN GDInstruction9090u90objects9039090hOIAO(this.jself, jif90N203675(), l90index, l90picked);
            ELSIF (jsw90N16389999 = jr90str("ObjectStack::Contains")) OR (jsw90N16389999 = jr90str("ObjectStack::ContainsAt")) OR (jsw90N16389999 = jr90str("ObjectStack::HasOnTop")) OR (jsw90N16389999 = jr90str("ObjectStack::ContainsBetween")) THEN
                RETURN GDInstruction9090u90objects9039090hOIAO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 3), l90index, l90picked);
            ELSIF (jsw90N16389999 = jr90str("SnapToGrid::SnapObjectToVirtualGrid")) THEN
                RETURN GDInstruction9090u90objects9039090hOIAO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90index, l90picked);
            ELSIF (jsw90N16389999 = jr90str("AjoutObjConcern")) OR (jsw90N16389999 = jr90str("PickAllInstances")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, jif90N20399699(), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (~this.f90inverted);
            ELSIF (jsw90N16389999 = jr90str("Raycaster3D::RaycastFromCameraCenter")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90castViewRay9019090hAO(this.jself, l90picked));
            ELSIF (jsw90N16389999 = jr90str("SceneInstancesCount")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, GDInstruction9090u90countInstances9029090hOZ(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), FALSE), 2));
            ELSIF (jsw90N16389999 = jr90str("BuiltinCommonInstructions::CompareNumbers")) OR (jsw90N16389999 = jr90str("Egal")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, GDInstruction9090u90n9019090hI(this.jself, 0), 1));
            ELSIF (jsw90N16389999 = jr90str("RenderToSprite::RenderObject")) THEN
                IF TRUE THEN
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90sprites := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90sprites);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isEmpty9009090h9090cArrayList(l90sprites) THEN
                        RETURN FALSE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90target90j3 := jif90N204558();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN jm90renderStroke9029090hOO9090cGDInstructionState(this.f90state, GDInstruction9090u90sourceLayer9019090hO(this.jself, this.f90selection), l90target90j3);
                END;
            ELSIF (jsw90N16389999 = jr90str("RenderToSprite::RenderScene")) THEN
                IF TRUE THEN
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90target90j3 := GDInstruction9090u90pickedViewLayer9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jgetf90renderView9090cGDGameLayer(l90target90j3) = GDRenderView9090sget90EMPTY()) THEN
                        jr90setget(jgetf90renderView9090cGDGameLayer(l90target90j3), GDRenderView9090new9009090h());
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90capture9069090hOIIIIO9090cGDRenderView(jgetf90renderView9090cGDGameLayer(l90target90j3), jgetf90layerManager9090cGDInstructionState(this.f90state), jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, jr90str("")), jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, jr90str("")), jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util), jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util), GDInstruction9090u90p9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("FixCamera")) THEN
                IF TRUE THEN
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90focus := jgetf90gdObject9090cGDGameLayer(GDInstruction9090u90pickedViewLayer9009090h(this.jself));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90camera := GDInstruction9090u90s9019090hI(this.jself, 6);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90width := jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90height := jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90left90j1 := Math9090s90max9029090hII(jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), Math9090s90min9029090hII((jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)) - l90width), (jm90X9009090h9090cGDObject(l90focus) + jr90idiv(((jgetf90width9090cGDObject(l90focus) - l90width)), 2))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90top90j1 := Math9090s90max9029090hII(jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), Math9090s90min9029090hII((jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 5)) - l90height), (jm90Y9009090h9090cGDObject(l90focus) + jr90idiv(((jgetf90height9090cGDObject(l90focus) - l90height)), 2))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, l90camera, l90left90j1, l90top90j1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
            ELSIF (jsw90N16389999 = jr90str("CentreCamera")) OR (jsw90N16389999 = jr90str("CenterCameraOnObject")) THEN
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90isEmpty9009090h9090cArrayList(this.f90selection)) THEN
                    l90focus := jgetf90gdObject9090cObject(jm90get9019090hI9090cArrayList(this.f90selection, 0));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90camera := GDInstruction9090u90s9019090hI(this.jself, 3);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90left90j1 := ((jm90X9009090h9090cGDObject(l90focus) + jr90idiv(jgetf90width9090cGDObject(l90focus), 2)) - jr90idiv(jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util), 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90top90j1 := ((jm90Y9009090h9090cGDObject(l90focus) + jr90idiv(jgetf90height9090cGDObject(l90focus), 2)) - jr90idiv(jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util), 2));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF this.f90roomView THEN
                        jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, l90camera, l90left90j1, l90top90j1);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        RETURN TRUE;
                    END;
                    l90physicsTarget := (jm90hasPhysics9009090h9090cGDInstructionState(this.f90state) & jm90hasAnchor9029090hOT9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), jm90get9019090hI9090cArrayList(this.f90selection, 0), jr90str("Center")));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (l90physicsTarget & ((jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equalsIgnoreCase9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 2))))) THEN
                        jm90followCamera9029090hTO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90camera, jm90get9019090hI9090cArrayList(this.f90selection, 0));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (((jm90usesGroupCamera9019090hT9090cGDInstructionState(this.f90state, l90camera) OR jm90hasBodies9009090h9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state))) OR jm90usesGrid9019090hO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), jm90get9019090hI9090cArrayList(this.f90selection, 0))) OR jm90hasPhysics9009090h9090cGDInstructionState(this.f90state)) THEN
                        jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, l90camera, l90left90j1, l90top90j1);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    ELSE
                        GDInstruction9090u90setCameraOrigin9039090hTII(this.jself, l90camera, (jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90camera) + l90left90j1), (jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90camera) + l90top90j1));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("SceneJustResumed")) THEN
                RETURN (this.f90inverted # jgetf90resumed9090cGDInstructionState(this.f90state));
            ELSIF (jsw90N16389999 = jr90str("WithThreeJS::Rotate3DCameraLikeHead")) THEN
                l90sign := jif90N2071199();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN
                    jr90setget(jgetf90cameraPitch9090cGDInstructionState(this.f90state), 0.0D0);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90setget(jgetf90cameraYaw9090cGDInstructionState(this.f90state), 0.0D0);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 2))) THEN
                    jr90setget(jgetf90cameraPitch9090cGDInstructionState(this.f90state), (jgetf90cameraPitch9090cGDInstructionState(this.f90state) + (jr90d(jr90d(l90sign)) * GDInstruction9090u90n9019090hI(this.jself, 2))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 3))) THEN
                    jr90setget(jgetf90cameraYaw9090cGDInstructionState(this.f90state), (jgetf90cameraYaw9090cGDInstructionState(this.f90state) + (jr90d(jr90d(l90sign)) * GDInstruction9090u90n9019090hI(this.jself, 3))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ChangeTimeScale")) THEN
                l90scale := GDInstruction9090u90n9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90scale >= jr90d(0.0D0)) & Double9090s90isFinite9019090hD(l90scale)) THEN
                    jr90setget(jgetf90timeScale9090cGDInstructionState(this.f90state), l90scale);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("ChangeLayerTimeScale")) THEN
                l90layerScale := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90layerScale >= jr90d(0.0D0)) & Double9090s90isFinite9019090hD(l90layerScale)) THEN
                    jm90put9029090hOD9090cHashMap(jgetf90layerTimeScale9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1), l90layerScale);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N16389999 = jr90str("TimeScale")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jgetf90timeScale9090cGDInstructionState(this.f90state), 1));
            ELSIF (jsw90N16389999 = jr90str("CameraCenterX")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, (jr90d(jr90d(jm90cameraLeft9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 3)))) + (jr90d(jr90d(jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util))) / 2.0D0)), 1));
            ELSIF (jsw90N16389999 = jr90str("CameraCenterY")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, (jr90d(jr90d(jm90cameraTop9019090hO9090cGDInstructionState(this.f90state, GDInstruction9090u90s9019090hI(this.jself, 3)))) + (jr90d(jr90d(jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util))) / 2.0D0)), 1));
            ELSIF (jsw90N16389999 = jr90str("LayerTimeScale")) THEN
                RETURN (this.f90inverted # GDInstruction9090u90matches9029090hDI(this.jself, jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cHashMap(jgetf90layerTimeScale9090cGDInstructionState(this.f90state), GDInstruction9090u90s9019090hI(this.jself, 1), 1.0D0)), 2));
            ELSE
                RETURN GDInstruction9090u90objects9039090hTIAO(this.jself, l90name, l90index, l90picked);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
    RETURN FALSE;
END m90execute9029090pIAO90rZ;
(*jparams GDInstruction__m_withNumberFilter_4__pTTTZ_rO String,String,String,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withNumberFilter9049090pTTTZ90rO*(l90name: Object; l90operator90j1: Object; l90value: Object; l90inverted: BOOLEAN): Object;
BEGIN
        jm90add9019090hAT9090cArrayList(this.f90numberFilters, jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(4), 0, l90name), 1, l90operator90j1), 2, l90value), 3, Boolean9090s90toString9019090hZ(l90inverted)));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withNumberFilter9049090pTTTZ90rO;
(*jparams GDInstruction__m_matchesNumbers_1__pO_rZ GDObject*)
PROCEDURE (VAR this: GDInstructionDesc) m90matchesNumbers9019090pO90rZ*(l90anyType: Object): BOOLEAN;
  VAR
    l90value90j2: LONGREAL;
    l90filter: JObjArray;
    jfi90N208734: INTEGER;
    jfit90N208734: Object;
BEGIN
        jfit90N208734 := jm90iterator9009090h(this.f90numberFilters);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N208734 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N208734) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90filter := jr90toObjArray(jm90next9009090h9090cIterator(jfit90N208734));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90value90j2 := GDInstruction9090u90numericVariable9029090hOT(this.jself, l90anyType, l90filter.a[0]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (Boolean9090s90parseBoolean9019090hT(l90filter.a[3]) = GDInstructionOperands9090s90compare9039090hDTD(l90value90j2, l90filter.a[1], GDInstruction9090u90number9019090hT(this.jself, l90filter.a[2]))) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90matchesNumbers9019090pO90rZ;
(*jparams GDInstruction__m_withStringFilter_4__pTTTZ_rO String,String,String,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withStringFilter9049090pTTTZ90rO*(l90name: Object; l90operator90j1: Object; l90text: Object; l90inverted: BOOLEAN): Object;
BEGIN
        jm90add9019090hAT9090cArrayList(this.f90stringFilters, jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(4), 0, l90name), 1, l90operator90j1), 2, l90text), 3, Boolean9090s90toString9019090hZ(l90inverted)));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withStringFilter9049090pTTTZ90rO;
(*jparams GDInstruction__m_withCaptionFilter_3__pTTZ_rO String,String,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withCaptionFilter9039090pTTZ90rO*(l90operator90j1: Object; l90text: Object; l90inverted: BOOLEAN): Object;
BEGIN
        jm90add9019090hAT9090cArrayList(this.f90captionFilters, jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, l90operator90j1), 1, l90text), 2, Boolean9090s90toString9019090hZ(l90inverted)));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withCaptionFilter9039090pTTZ90rO;
(*jparams GDInstruction__m_matchesCaptions_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90matchesCaptions9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90comparison: INTEGER;
    l90filter: JObjArray;
    jfi90N2099627: INTEGER;
    jfit90N2099627: Object;
BEGIN
        jfit90N2099627 := jm90iterator9009090h(this.f90captionFilters);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N2099627 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N2099627) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90filter := jr90toObjArray(jm90next9009090h9090cIterator(jfit90N2099627));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90comparison := jm90compareTo9019090hT9090cString(jm90Text9009090h9090cGDGameLayer(l90layer), GDInstruction9090u90text9019090hT(this.jself, l90filter.a[1]));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (Boolean9090s90parseBoolean9019090hT(l90filter.a[2]) = GDInstructionOperands9090s90compare9039090hITI(l90comparison, l90filter.a[0], 0)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90matchesCaptions9019090pO90rZ;
(*jparams GDInstruction__m_matchesStrings_1__pO_rZ GDObject*)
PROCEDURE (VAR this: GDInstructionDesc) m90matchesStrings9019090pO90rZ*(l90anyType: Object): BOOLEAN;
  VAR
    l90stored90j1: Object;
    l90filter: JObjArray;
    jfi90N209999499: INTEGER;
    jfit90N209999499: Object;
  PROCEDURE jif90N20999975(): Object;
  BEGIN
    IF jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, l90filter.a[0]) THEN RETURN jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, l90filter.a[0])) ELSE RETURN jr90str("") END;
  END jif90N20999975;
BEGIN
        jfit90N209999499 := jm90iterator9009090h(this.f90stringFilters);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N209999499 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N209999499) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90filter := jr90toObjArray(jm90next9009090h9090cIterator(jfit90N209999499));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90stored90j1 := jif90N20999975();
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (Boolean9090s90parseBoolean9019090hT(l90filter.a[3]) = GDInstructionOperands9090s90compare9039090hITI(jm90compareTo9019090hT9090cString(l90stored90j1, GDInstruction9090u90text9019090hT(this.jself, l90filter.a[2])), l90filter.a[1], 0)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90matchesStrings9019090pO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90withAccumulatedForce9009090p90rO*(): Object;
BEGIN
        this.f90accumulatedForce := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withAccumulatedForce9009090p90rO;
(*jparams GDInstruction__m_withBehaviorAction_2__pOAT_rO GDNode,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90withBehaviorAction9029090pOAT90rO*(l90node90j1: Object; l90defaults90j1: JObjArray): Object;
BEGIN
        this.f90behaviorAction := TRUE;
        jm90put9029090hTO9090cHashMap(this.f90behaviorExpressions, this.f90type, l90node90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90behaviorDefaults := l90defaults90j1;
        RETURN this.jself;
    RETURN NIL;
END m90withBehaviorAction9029090pOAT90rO;
(*jparams GDInstruction__m_withHealthDefaults_2__pTT_rO String,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90withHealthDefaults9029090pTT90rO*(l90initial90j1: Object; l90maximum90j2: Object): Object;
BEGIN
        this.f90healthDefaults := jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, jr90str("Health")), 1, jr90str("Number")), 2, l90initial90j1)), 1, jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, jr90str("CurrentHealth")), 1, jr90str("Number")), 2, l90initial90j1)), 2, jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, jr90str("MaxHealth")), 1, jr90str("Number")), 2, l90maximum90j2));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withHealthDefaults9029090pTT90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withSwipe9029090pDD90rO*(l90seconds: LONGREAL; l90distance90j1: LONGREAL): Object;
BEGIN
        this.f90swipeSeconds := l90seconds;
        this.f90swipeDistance := l90distance90j1;
        RETURN this.jself;
    RETURN NIL;
END m90withSwipe9029090pDD90rO;
(*jparams GDInstruction__m_withBehaviorExpression_2__pTO_rO String,GDNode*)
PROCEDURE (VAR this: GDInstructionDesc) m90withBehaviorExpression9029090pTO90rO*(l90function: Object; l90node90j1: Object): Object;
BEGIN
        jm90put9029090hTO9090cHashMap(this.f90behaviorExpressions, l90function, l90node90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.jself;
    RETURN NIL;
END m90withBehaviorExpression9029090pTO90rO;
(*jparams GDInstruction__m_behaviorValue_3__pOTT_rD GDGameLayer,String,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90behaviorValue9039090pOTT90rD*(l90layer: Object; l90function: Object; l90argument90j1: Object): LONGREAL;
  VAR
    l90name: Object;
    l90elements: Object;
    l90stack: Object;
    l90expression90j1: Object;
    l90behavior: Object;
    l90arguments: JObjArray;
  PROCEDURE jif90N212757(): JObjArray;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90argument90j1) THEN RETURN jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(3), 0, jr90str("")), 1, l90layer), 2, l90behavior) ELSE RETURN jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(4), 0, jr90str("")), 1, l90layer), 2, l90behavior), 3, Double9090s90valueOf9019090hD(GDInstruction9090u90number9019090hT(this.jself, l90argument90j1))) END;
  END jif90N212757;
BEGIN
        l90name := jm90replace9029090hTT9090cString(l90function, jr90str("::this.gdUtil."), jr90str("::"));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90endsWith9019090hT9090cString(l90name, jr90str("::JoystickAngle")) THEN
            RETURN jm90joystick9029090hOZ9090cGDInstructionState(this.f90state, l90layer, TRUE);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90endsWith9019090hT9090cString(l90name, jr90str("::JoystickForce")) THEN
            RETURN jm90joystick9029090hOZ9090cGDInstructionState(this.f90state, l90layer, FALSE);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90endsWith9019090hT9090cString(l90name, jr90str(".ObjectStack::Height")) THEN
            RETURN jr90d(jm90size9009090h9090cArrayList(jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90endsWith9019090hT9090cString(l90name, jr90str(".ObjectStack::HeightOf")) THEN
            l90elements := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN 0.0 END;
            GDInstruction9090u90collect9029090hTO(this.jself, jm90trim9009090h9090cString(l90argument90j1), l90elements);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90isEmpty9009090h9090cArrayList(l90elements) THEN
                RETURN jr90d((-1));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90stack := jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF ((this.f90selected < jm90size9009090h9090cArrayList(this.f90selection)) & jm90contains9019090hO9090cArrayList(l90elements, jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected))) THEN
                RETURN jr90d(jm90indexOf9019090hO9090cArrayList(l90stack, jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected)));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            RETURN jr90d(jm90indexOf9019090hO9090cArrayList(l90stack, GDInstruction9090u90sourceLayer9019090hO(this.jself, l90elements)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90endsWith9019090hT9090cString(l90name, jr90str(".ObjectSpawner::SpawnerCapacity")) THEN
            RETURN jr90d(jgetf90capacity9090cGDObjectSpawner(jm90spawner9019090hO9090cGDInstructionState(this.f90state, l90layer)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90endsWith9019090hT9090cString(l90name, jr90str(".ObjectSpawner::SpawnPeriod")) THEN
            RETURN jgetf90period9090cGDObjectSpawner(jm90spawner9019090hO9090cGDInstructionState(this.f90state, l90layer));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (jm90endsWith9019090hT9090cString(l90name, jr90str("::AimingAngle")) OR jm90contains9019090hT9090cString(l90name, jr90str(".PlayingCard::"))) THEN
            RETURN GDInstruction9090super90behaviorValue9039090hOTT(this.jself, l90layer, l90function, l90argument90j1);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90expression90j1 := jm90get9019090hT9090cHashMap(this.f90behaviorExpressions, l90name);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90expression90j1 = NIL) THEN
            RETURN GDInstruction9090super90behaviorValue9039090hOTT(this.jself, l90layer, l90function, l90argument90j1);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90behavior := jm90substring9029090hII9090cString(l90name, (jm90indexOf9019090hC9090cString(l90name, 46) + 1), jm90indexOf9019090hT9090cString(l90name, jr90str("::")));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90arguments := jif90N212757();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90expression90j1, l90arguments, jr90newIntArray(jr90alen(l90arguments)), jr90newLongArray(jr90alen(l90arguments)), jr90newFloatArray(jr90alen(l90arguments)));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(jm90getReturnValue9009090h9090cGDNode(l90expression90j1))));
    RETURN 0.0D0;
END m90behaviorValue9039090pOTT90rD;
(*jparams GDInstruction__m_withButtonFilter_2__pTZ_rO String,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withButtonFilter9029090pTZ90rO*(l90type: Object; l90inverted: BOOLEAN): Object;
BEGIN
        this.f90buttonFilter := l90type;
        this.f90buttonInverted := l90inverted;
        RETURN this.jself;
    RETURN NIL;
END m90withButtonFilter9029090pTZ90rO;
(*jparams GDInstruction__m_buttonMatches_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90buttonMatches9029090pOT90rZ*(l90layer: Object; l90type: Object): BOOLEAN;
  VAR
    l90over: BOOLEAN;
BEGIN
        IF (~jm90layerVisible9019090hT9090cGDInstructionState(this.f90state, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::IsClicked")) THEN
            RETURN jm90clicked9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::IsPressed")) THEN
            RETURN jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::IsPressedOutside")) THEN
            RETURN jm90pressedOutside9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90over := jm90hovered9039090hOII9090cGDInstructionState(this.f90state, l90layer, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90endsWith9019090hT9090cString(l90type, jr90str("::IsHovered")) THEN
            RETURN (l90over & (~jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90layer)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((~l90over) & (~jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90layer))) & (~jm90pressedOutside9019090hO9090cGDInstructionState(this.f90state, l90layer)));
    RETURN FALSE;
END m90buttonMatches9029090pOT90rZ;
(*jparams GDInstruction__m_withPointerSelection_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionDesc) m90withPointerSelection9019090pT90rO*(l90name: Object): Object;
BEGIN
        this.f90pointerSelection := l90name;
        RETURN this.jself;
    RETURN NIL;
END m90withPointerSelection9019090pT90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withCollisionOrigin9029090pDD90rO*(l90x90j1: LONGREAL; l90y90j1: LONGREAL): Object;
BEGIN
        this.f90originX := l90x90j1;
        this.f90originY := l90y90j1;
        RETURN this.jself;
    RETURN NIL;
END m90withCollisionOrigin9029090pDD90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withPointerSource9009090p90rO*(): Object;
BEGIN
        this.f90pointerSource := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withPointerSource9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withPointerFilter9009090p90rO*(): Object;
BEGIN
        this.f90pointerFilter := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withPointerFilter9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withCreatedMarchingField9029090pII90rO*(l90width: INTEGER; l90height: INTEGER): Object;
BEGIN
        this.f90fieldCellWidth := l90width;
        this.f90fieldCellHeight := l90height;
        RETURN GDInstruction9090u90withNewestInstance9009090h(this.jself);
    RETURN NIL;
END m90withCreatedMarchingField9029090pII90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withNewestStackMember9009090p90rO*(): Object;
BEGIN
        this.f90newestStackMember := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withNewestStackMember9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withCreatedOrbitTarget9009090p90rO*(): Object;
BEGIN
        RETURN GDInstruction9090u90withNewestInstance9009090h(this.jself);
    RETURN NIL;
END m90withCreatedOrbitTarget9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withNewestInstance9009090p90rO*(): Object;
BEGIN
        this.f90createdOrbitTarget := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withNewestInstance9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withPlatformCollisionSelection9009090p90rO*(): Object;
BEGIN
        this.f90platformCollisionSelection := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withPlatformCollisionSelection9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withIteratedCollisionTarget9009090p90rO*(): Object;
BEGIN
        this.f90iteratedCollisionTarget := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withIteratedCollisionTarget9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withCollisionSlot9019090pI90rO*(l90slot: INTEGER): Object;
BEGIN
        this.f90collisionSlot := l90slot;
        RETURN this.jself;
    RETURN NIL;
END m90withCollisionSlot9019090pI90rO;
(*jparams GDInstruction__s_tileOverlap_5__pODDDD GDGameLayer,_,_,_,_*)
PROCEDURE GDInstruction9090s90tileOverlap9059090pODDDD*(l90map: Object; l90left: LONGREAL; l90top: LONGREAL; l90right: LONGREAL; l90bottom: LONGREAL): BOOLEAN;
  VAR
    l90surfaces: JIntArray;
    l90i: INTEGER;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90surfaces := jgetf90tileSurfaces9090cGDGameLayer(l90map);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        WHILE (l90i < jr90alen(l90surfaces)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((((l90right > jr90d(jr90d((jm90getXP9009090h9090cGDGameLayer(l90map) + l90surfaces.a[l90i])))) & (l90bottom > jr90d(jr90d((jm90getYP9009090h9090cGDGameLayer(l90map) + l90surfaces.a[(l90i + 1)]))))) & (l90left < jr90d(jr90d((jm90getXP9009090h9090cGDGameLayer(l90map) + l90surfaces.a[(l90i + 2)]))))) & (l90top < jr90d(jr90d((jm90getYP9009090h9090cGDGameLayer(l90map) + l90surfaces.a[(l90i + 3)]))))) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := (l90i + 4);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END GDInstruction9090s90tileOverlap9059090pODDDD;
(*jparams GDInstruction__s_intersectsTiles_2__pOO GDGameLayer,GDGameLayer*)
PROCEDURE GDInstruction9090s90intersectsTiles9029090pOO*(l90map: Object; l90other: Object): BOOLEAN;
  VAR
    l90surfaces: JIntArray;
    l90i: INTEGER;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90surfaces := jgetf90tileSurfaces9090cGDGameLayer(l90other);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90surfaces = GDGameLayer9090sget90NO90TILE90SURFACES()) THEN
            RETURN GDInstruction9090s90tileOverlap9059090hODDDD(l90map, GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90other), jr90str("BoundingBoxLeft")), GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90other), jr90str("BoundingBoxTop")), GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90other), jr90str("BoundingBoxRight")), GDInstructionOperands9090s90property9029090hOT(jgetf90gdObject9090cGDGameLayer(l90other), jr90str("BoundingBoxBottom")));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        WHILE (l90i < jr90alen(l90surfaces)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF GDInstruction9090s90tileOverlap9059090hOIIII(l90map, (jm90getXP9009090h9090cGDGameLayer(l90other) + l90surfaces.a[l90i]), (jm90getYP9009090h9090cGDGameLayer(l90other) + l90surfaces.a[(l90i + 1)]), (jm90getXP9009090h9090cGDGameLayer(l90other) + l90surfaces.a[(l90i + 2)]), (jm90getYP9009090h9090cGDGameLayer(l90other) + l90surfaces.a[(l90i + 3)])) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := (l90i + 4);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END GDInstruction9090s90intersectsTiles9029090pOO;
(*jparams GDInstruction__s_orbitContact_3__pOOAD GDObject,GDObject,_*)
PROCEDURE GDInstruction9090s90orbitContact9039090pOOAD*(l90surface90j1: Object; l90moving: Object; l90contact: JDoubleArray): BOOLEAN;
  VAR
    l90angle: LONGREAL;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
    l90c: LONGREAL;
    l90s: LONGREAL;
    l90u: LONGREAL;
    l90v: LONGREAL;
    l90along: LONGREAL;
    l90across: LONGREAL;
    l90sign90j1: LONGREAL;
  PROCEDURE ^ jif90N217833(): LONGREAL;
  PROCEDURE ^ jif90N2179926(): LONGREAL;
  PROCEDURE ^ jif90N218014(): LONGREAL;
  PROCEDURE jif90N217833(): LONGREAL;
  BEGIN
    IF (l90along < l90across) THEN RETURN l90u ELSE RETURN l90v END;
  END jif90N217833;
  PROCEDURE jif90N2179926(): LONGREAL;
  BEGIN
    IF (l90along < l90across) THEN RETURN l90cos ELSE RETURN (-l90sin) END;
  END jif90N2179926;
  PROCEDURE jif90N218014(): LONGREAL;
  BEGIN
    IF (l90along < l90across) THEN RETURN l90sin ELSE RETURN l90cos END;
  END jif90N218014;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90angle := Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(l90surface90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90cos := Math9090s90cos9019090hD(l90angle);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90sin := Math9090s90sin9019090hD(l90angle);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx90j1 := jr90d((jm90CenterX9009090h9090cGDObject(l90moving) - jm90CenterX9009090h9090cGDObject(l90surface90j1)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy90j1 := jr90d((jm90CenterY9009090h9090cGDObject(l90moving) - jm90CenterY9009090h9090cGDObject(l90surface90j1)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90c := Math9090s90abs9019090hD(l90cos);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90s := Math9090s90abs9019090hD(l90sin);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jr90d(2) * Math9090s90abs9019090hD(l90dx90j1)) > ((jr90d(jr90d(jgetf90width9090cGDObject(l90moving))) + (l90c * jr90d(jr90d(jgetf90width9090cGDObject(l90surface90j1))))) + (l90s * jr90d(jr90d(jgetf90height9090cGDObject(l90surface90j1)))))) OR ((jr90d(2) * Math9090s90abs9019090hD(l90dy90j1)) > ((jr90d(jr90d(jgetf90height9090cGDObject(l90moving))) + (l90s * jr90d(jr90d(jgetf90width9090cGDObject(l90surface90j1))))) + (l90c * jr90d(jr90d(jgetf90height9090cGDObject(l90surface90j1))))))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90u := ((l90dx90j1 * l90cos) + (l90dy90j1 * l90sin));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90v := ((l90dy90j1 * l90cos) - (l90dx90j1 * l90sin));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90along := (((((jr90d(jr90d(jgetf90width9090cGDObject(l90surface90j1))) + (l90c * jr90d(jr90d(jgetf90width9090cGDObject(l90moving))))) + (l90s * jr90d(jr90d(jgetf90height9090cGDObject(l90moving)))))) * 0.5D0) - Math9090s90abs9019090hD(l90u));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90across := (((((jr90d(jr90d(jgetf90height9090cGDObject(l90surface90j1))) + (l90s * jr90d(jr90d(jgetf90width9090cGDObject(l90moving))))) + (l90c * jr90d(jr90d(jgetf90height9090cGDObject(l90moving)))))) * 0.5D0) - Math9090s90abs9019090hD(l90v));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((l90along < jr90d(0.0D0)) OR (l90across < jr90d(0.0D0))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jr90alen(l90contact) = 3) THEN
            l90sign90j1 := Math9090s90copySign9029090hDD(1.0D0, jif90N217833());
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90contact.a[0] := (l90sign90j1 * (jif90N2179926()));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90contact.a[1] := (l90sign90j1 * (jif90N218014()));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90contact.a[2] := (Math9090s90min9029090hDD(l90along, l90across) + jr90d(1));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END GDInstruction9090s90orbitContact9039090pOOAD;
(*jparams GDInstruction__s_fieldContact_3__pOOAD GDMarchingField,GDGameLayer,_*)
PROCEDURE GDInstruction9090s90fieldContact9039090pOOAD*(l90field90j2: Object; l90body: Object; l90displacement: JDoubleArray): BOOLEAN;
  VAR
    l90left: LONGREAL;
    l90right: LONGREAL;
    l90top: LONGREAL;
    l90bottom: LONGREAL;
    l90west: LONGREAL;
    l90east: LONGREAL;
    l90north: LONGREAL;
    l90south: LONGREAL;
    l90bounds: JIntArray;
    l90x: INTEGER;
    l90y: INTEGER;
    l90endX: INTEGER;
    l90endY: INTEGER;
    l90i: INTEGER;
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
  PROCEDURE ^ jif90N2199462(): LONGREAL;
  PROCEDURE ^ jif90N2199576(): LONGREAL;
  PROCEDURE ^ jif90N21996995(): LONGREAL;
  PROCEDURE ^ jif90N21997995(): LONGREAL;
  PROCEDURE jif90N2199462(): LONGREAL;
  BEGIN
    IF (l90west < l90east) THEN RETURN (-Math9090s90ceil9019090hD(l90west)) ELSE RETURN Math9090s90ceil9019090hD(l90east) END;
  END jif90N2199462;
  PROCEDURE jif90N2199576(): LONGREAL;
  BEGIN
    IF (l90north < l90south) THEN RETURN (-Math9090s90ceil9019090hD(l90north)) ELSE RETURN Math9090s90ceil9019090hD(l90south) END;
  END jif90N2199576;
  PROCEDURE jif90N21996995(): LONGREAL;
  BEGIN
    IF (Math9090s90abs9019090hD(l90dx90j1) < Math9090s90abs9019090hD(l90dy90j1)) THEN RETURN l90dx90j1 ELSE RETURN 0 END;
  END jif90N21996995;
  PROCEDURE jif90N21997995(): LONGREAL;
  BEGIN
    IF (Math9090s90abs9019090hD(l90dx90j1) < Math9090s90abs9019090hD(l90dy90j1)) THEN RETURN 0 ELSE RETURN l90dy90j1 END;
  END jif90N21997995;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90left := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90body, jr90str("BoundingBoxLeft"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90right := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90body, jr90str("BoundingBoxRight"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90top := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90body, jr90str("BoundingBoxTop"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90bottom := GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90body, jr90str("BoundingBoxBottom"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90west := 0.0D0;
        l90east := 0.0D0;
        l90north := 0.0D0;
        l90south := 0.0D0;
        l90bounds := jm90hitboxes9009090h9090cGDMarchingField(l90field90j2);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        LOOP
            IF ~((l90i < jr90alen(l90bounds))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90x := l90bounds.a[l90i];
            l90y := l90bounds.a[(l90i + 1)];
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90endX := (l90x + l90bounds.a[(l90i + 2)]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90endY := (l90y + l90bounds.a[(l90i + 3)]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((((l90right <= jr90d(jr90d(l90x))) OR (l90left >= jr90d(jr90d(l90endX)))) OR (l90top >= jr90d(jr90d(l90endY)))) OR (l90bottom <= jr90d(jr90d(l90y)))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jr90alen(l90displacement) = 0) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90west := Math9090s90max9029090hDD(l90west, (l90right - jr90d(jr90d(l90x))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90east := Math9090s90max9029090hDD(l90east, (jr90d(jr90d(l90endX)) - l90left));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90north := Math9090s90max9029090hDD(l90north, (l90bottom - jr90d(jr90d(l90y))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90south := Math9090s90max9029090hDD(l90south, (jr90d(jr90d(l90endY)) - l90top));
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90i := (l90i + 4);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF (l90west = jr90d(0.0D0)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx90j1 := jif90N2199462();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy90j1 := jif90N2199576();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90displacement.a[0] := jif90N21996995();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90displacement.a[1] := jif90N21997995();
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END GDInstruction9090s90fieldContact9039090pOOAD;
(*jparams GDInstruction__s_intersects_2__pOO GDGameLayer,GDGameLayer*)
PROCEDURE GDInstruction9090s90intersects9029090pOO*(l90first90j1: Object; l90second: Object): BOOLEAN;
  VAR
    l90a: Object;
    l90b: Object;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((l90first90j1 = l90second) OR jm90isDestroyed9009090h9090cGDGameLayer(l90first90j1)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90second)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jgetf90field9090cGDGameLayer(l90first90j1) # GDMarchingField9090sget90EMPTY()) THEN
            RETURN GDInstruction9090s90fieldContact9039090hOOAD(jgetf90field9090cGDGameLayer(l90first90j1), l90second, GDInstruction9090sget90NO90CONTACT());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jgetf90field9090cGDGameLayer(l90second) # GDMarchingField9090sget90EMPTY()) THEN
            RETURN GDInstruction9090s90fieldContact9039090hOOAD(jgetf90field9090cGDGameLayer(l90second), l90first90j1, GDInstruction9090sget90NO90CONTACT());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90hasPathBox9009090h9090cGDGameLayer(l90first90j1) & jm90hasPathBox9009090h9090cGDGameLayer(l90second)) THEN
            RETURN jm90pathContact9019090hO9090cGDGameLayer(l90first90j1, l90second);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90a := jgetf90gdObject9090cGDGameLayer(l90first90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90b := jgetf90gdObject9090cGDGameLayer(l90second);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jgetf90orbitSurface9090cGDObject(l90b) & (jm90Angle9009090h9090cGDObject(l90a) = 0)) THEN
            RETURN GDInstruction9090s90orbitContact9039090hOOAD(l90b, l90a, GDInstruction9090sget90NO90CONTACT());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jgetf90orbitSurface9090cGDObject(l90a) & (jm90Angle9009090h9090cGDObject(l90b) = 0)) THEN
            RETURN GDInstruction9090s90orbitContact9039090hOOAD(l90a, l90b, GDInstruction9090sget90NO90CONTACT());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((((((jm90Angle9009090h9090cGDObject(l90a) = 0) & (jm90Angle9009090h9090cGDObject(l90b) = 0)) & (jgetf90width9090cGDObject(l90a) > 0)) & (jgetf90height9090cGDObject(l90a) > 0)) & (jgetf90width9090cGDObject(l90b) > 0)) & (jgetf90height9090cGDObject(l90b) > 0)) THEN
            IF ((jr90alen(jm90collisionParts9009090h9090cGDObject(l90a)) > 0) & (jr90alen(jm90collisionParts9009090h9090cGDObject(l90b)) = 0)) THEN
                RETURN jm90intersectsCenteredParts9019090hO9090cGDObject(l90a, l90b);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jr90alen(jm90collisionParts9009090h9090cGDObject(l90b)) > 0) & (jr90alen(jm90collisionParts9009090h9090cGDObject(l90a)) = 0)) THEN
                RETURN jm90intersectsCenteredParts9019090hO9090cGDObject(l90b, l90a);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((((jgetf90width9090cGDObject(l90a) > 0) & (jgetf90width9090cGDObject(l90b) > 0)) & (jgetf90height9090cGDObject(l90a) > 0)) & (jgetf90height9090cGDObject(l90b) > 0)) & (((((GDInstructionOperands9090s90property9029090hOT(l90a, jr90str("BoundingBoxRight")) < GDInstructionOperands9090s90property9029090hOT(l90b, jr90str("BoundingBoxLeft"))) OR (GDInstructionOperands9090s90property9029090hOT(l90b, jr90str("BoundingBoxRight")) < GDInstructionOperands9090s90property9029090hOT(l90a, jr90str("BoundingBoxLeft")))) OR (GDInstructionOperands9090s90property9029090hOT(l90a, jr90str("BoundingBoxBottom")) < GDInstructionOperands9090s90property9029090hOT(l90b, jr90str("BoundingBoxTop")))) OR (GDInstructionOperands9090s90property9029090hOT(l90b, jr90str("BoundingBoxBottom")) < GDInstructionOperands9090s90property9029090hOT(l90a, jr90str("BoundingBoxTop")))))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jgetf90tileSurfaces9090cGDGameLayer(l90first90j1) # GDGameLayer9090sget90NO90TILE90SURFACES()) THEN
            RETURN GDInstruction9090s90intersectsTiles9029090hOO(l90first90j1, l90second);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jgetf90tileSurfaces9090cGDGameLayer(l90second) # GDGameLayer9090sget90NO90TILE90SURFACES()) THEN
            RETURN GDInstruction9090s90intersectsTiles9029090hOO(l90second, l90first90j1);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((((jgetf90width9090cGDObject(l90b) = 0) & (jgetf90height9090cGDObject(l90b) = 0)) & (jgetf90width9090cGDObject(l90a) > 0)) & (jgetf90height9090cGDObject(l90a) > 0)) THEN
            RETURN jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90second), l90second, l90first90j1);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90isCollision9029090hOO9090cCollidableBaseBehavior(jm90getCollidableInferface9009090h9090cGDGameLayer(l90first90j1), l90first90j1, l90second);
    RETURN FALSE;
END GDInstruction9090s90intersects9029090pOO;
(*jparams GDInstruction__s_restrictLinkSource_2__pOO ArrayList,GDGameLayer*)
PROCEDURE GDInstruction9090s90restrictLinkSource9029090pOO*(l90layers: Object; l90source: Object);
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        IF jm90contains9019090hO9090cArrayList(l90layers, l90source) THEN
            jm90clear9009090h9090cArrayList(l90layers);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cArrayList(l90layers, l90source);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090s90restrictLinkSource9029090pOO;
PROCEDURE (VAR this: GDInstructionDesc) m90followRectangleBorder9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90centers: Object;
    l90chooseCorner: BOOLEAN;
    l90selectedCenter: INTEGER;
    l90distance90j1: LONGREAL;
    l90center: Object;
    l90nextDistance: LONGREAL;
    l90i: INTEGER;
    l90path90j1: Object;
    l90moving90j1: Object;
    jfi90N222636: INTEGER;
    jfit90N222636: Object;
    jbrk90N222787: BOOLEAN;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jr90alen(l90picked) = 1) THEN
            GDInstruction9090s90restrictLinkSource9029090hOO(this.f90selection, l90picked.a[0]);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90centers := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 3), l90centers);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90chooseCorner := jm90equals9019090hT9090cString(this.f90type, jr90str("RectangleMovement::MoveToNearestCorner"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N222636 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N222636 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N222636) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90moving90j1 := jm90next9009090h9090cIterator(jfit90N222636);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90isDestroyed9009090h9090cGDGameLayer(l90moving90j1) OR (jgetf90rectanglePath9090cGDGameLayer(l90moving90j1) = GDRectanglePath9090sget90EMPTY())) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90selectedCenter := (-1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90distance90j1 := Double9090sget90POSITIVE90INFINITY();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := 0;
            jbrk90N222787 := FALSE;
            LOOP
                IF ~((l90i < jm90size9009090h9090cArrayList(l90centers))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                l90center := jm90get9019090hI9090cArrayList(l90centers, l90i);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90moving90j1 = l90center) OR jm90isDestroyed9009090h9090cGDGameLayer(l90center)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90moving90j1), l90center) THEN
                    l90selectedCenter := l90i;
                    jbrk90N222787 := TRUE; EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90nextDistance := GDInstructionOperands9090s90distanceToClosestEdge9029090hOO(l90center, l90moving90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90nextDistance < l90distance90j1) THEN
                    l90distance90j1 := l90nextDistance;
                    l90selectedCenter := l90i;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                IF jbrk90N222787 THEN EXIT END;
                l90i := l90i + 1;
            END;
            IF (l90selectedCenter < 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90center := jm90get9019090hI9090cArrayList(l90centers, l90selectedCenter);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90moving90j1), l90center)) THEN
                GDInstruction9090s90link9029090hOO(l90moving90j1, l90center);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90moving90j1), jr90str("__RectangleMovement.Linked"), TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90moving90j1), jr90str("__RectangleMovement.DistanceToClosestEdge"), l90distance90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90path90j1 := jgetf90rectanglePath9090cGDGameLayer(l90moving90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9029090hTD9090cGDRectanglePath(l90path90j1, jr90str("SetLeft"), GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxLeft")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9029090hTD9090cGDRectanglePath(l90path90j1, jr90str("SetRight"), GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxRight")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9029090hTD9090cGDRectanglePath(l90path90j1, jr90str("SetTop"), GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxTop")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9029090hTD9090cGDRectanglePath(l90path90j1, jr90str("SetBottom"), GDInstructionOperands9090s90edgeCoordinate9029090hOT(l90center, jr90str("BoundingBoxBottom")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF l90chooseCorner THEN
                jm90nearestCorner9029090hDD9090cGDRectanglePath(l90path90j1, GDInstructionOperands9090s90movingCenter9029090hOZ(l90moving90j1, TRUE), GDInstructionOperands9090s90movingCenter9029090hOZ(l90moving90j1, FALSE));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
                EXIT;
            END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90followRectangleBorder9019090pAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90withUnlinkOnDelete9009090p90rO*(): Object;
BEGIN
        this.f90unlinkOnDelete := TRUE;
        RETURN this.jself;
    RETURN NIL;
END m90withUnlinkOnDelete9009090p90rO;
(*jparams GDInstruction__s_unlinkAll_1__pO GDGameLayer*)
PROCEDURE GDInstruction9090s90unlinkAll9019090pO*(l90owner90j2: Object);
  VAR
    l90links: Object;
    l90partner: Object;
    l90n: INTEGER;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90links := jgetf90linkedGDGameLayerList9090cGDGameLayer(l90owner90j2);
        IF jr90exc # NIL THEN RETURN END;
        l90n := (jm90size9009090h9090cBasicArrayList(l90links) - 1);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90n >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            l90partner := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90links, l90n));
            IF jr90exc # NIL THEN RETURN END;
            jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90partner), l90owner90j2);
            IF jr90exc # NIL THEN RETURN END;
            l90n := l90n - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(l90links);
        IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090s90unlinkAll9019090pO;
(*jparams GDInstruction__s_link_2__pOO GDGameLayer,GDGameLayer*)
PROCEDURE GDInstruction9090s90link9029090pOO*(l90first90j1: Object; l90second: Object);
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        IF (((l90first90j1 = l90second) OR jm90isDestroyed9009090h9090cGDGameLayer(l90first90j1)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90second)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90first90j1), l90second)) THEN
            jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90first90j1), l90second);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90second), l90first90j1)) THEN
            jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90second), l90first90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090s90link9029090pOO;
PROCEDURE GDInstruction9090s90bombCoordinate9019090pI*(l90position90j1: INTEGER): INTEGER;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90position90j1)) / jr90d(GDInstruction9090sget90BOMB90CELL())))) * GDInstruction9090sget90BOMB90CELL());
    RETURN 0;
END GDInstruction9090s90bombCoordinate9019090pI;
(*jparams GDInstruction__m_canPutBomb_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90canPutBomb9019090pO90rZ*(l90player: Object): BOOLEAN;
  VAR
    l90settings: Object;
    l90capacity: INTEGER;
    l90id90j1: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90owned: INTEGER;
    l90bomb: Object;
    jfi90N22549999: INTEGER;
    jfit90N22549999: Object;
BEGIN
        l90settings := jr90concat(jr90concat(jr90str("__behavior."), GDInstruction9090u90p9019090hI(this.jself, 1)), jr90str("."));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90capacity := jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90player), jr90concat(l90settings, jr90str("BombCapacity"))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90id90j1 := jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90player), jr90concat(l90settings, jr90str("Id"))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90x := GDInstruction9090s90bombCoordinate9019090hI(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90y := GDInstruction9090s90bombCoordinate9019090hI(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collectScene9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), jgetf90bombCandidates9090cGDInstructionState(this.f90state));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90owned := 0;
        jfit90N22549999 := jm90iterator9009090h(jgetf90bombCandidates9090cGDInstructionState(this.f90state));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N22549999 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N22549999) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90bomb := jm90next9009090h9090cIterator(jfit90N22549999);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90bomb) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90bomb)) = l90x) & (jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90bomb)) = l90y)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (GDInstruction9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90bomb), jr90concat(jr90concat(jr90str("__behavior."), GDInstruction9090u90p9019090hI(this.jself, 3)), jr90str(".PlayerId"))) = jr90d(jr90d(l90id90j1))) THEN
                l90owned := l90owned + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN (l90owned < l90capacity);
    RETURN FALSE;
END m90canPutBomb9019090pO90rZ;
(*jparams GDInstruction__m_putBomb_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90putBomb9019090pO90rV*(l90player: Object);
  VAR
    l90factory: Object;
    l90settings: Object;
    l90id90j1: INTEGER;
    l90range: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90bomb: Object;
    l90behavior: Object;
BEGIN
        l90factory := jm90get9019090hO9090cHashMap(this.f90namedObjects, GDInstruction9090u90p9019090hI(this.jself, 2));
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90factory = NIL) OR (~GDInstruction9090u90canPutBomb9019090hO(this.jself, l90player))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90settings := jr90concat(jr90concat(jr90str("__behavior."), GDInstruction9090u90p9019090hI(this.jself, 1)), jr90str("."));
        IF jr90exc # NIL THEN RETURN END;
        l90id90j1 := jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90player), jr90concat(l90settings, jr90str("Id"))));
        IF jr90exc # NIL THEN RETURN END;
        l90range := jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90player), jr90concat(l90settings, jr90str("BombRange"))));
        IF jr90exc # NIL THEN RETURN END;
        l90x := GDInstruction9090s90bombCoordinate9019090hI(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player)));
        IF jr90exc # NIL THEN RETURN END;
        l90y := GDInstruction9090s90bombCoordinate9019090hI(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player)));
        IF jr90exc # NIL THEN RETURN END;
        l90bomb := jm90create9049090hOIIT9090cGDExtensionObjectList(l90factory, this.f90state, l90x, l90y, jr90str(""));
        IF jr90exc # NIL THEN RETURN END;
        l90behavior := jr90concat(jr90concat(jr90str("__behavior."), GDInstruction9090u90p9019090hI(this.jself, 3)), jr90str("."));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90bomb), jr90concat(l90behavior, jr90str("PlayerId")), l90id90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90bomb), jr90concat(GDInstruction9090u90p9019090hI(this.jself, 3), jr90str("::PlayerId")), l90id90j1);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90bomb), jr90concat(l90behavior, jr90str("ExplosionRange")), l90range);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90bomb), jr90concat(jr90str("IsOverlaping."), jr90strI(l90id90j1)), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90resetObjectTimer9029090hOT9090cGDInstructionState(this.f90state, l90bomb, jr90str("Detonator"));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90bomb)), ((jgetf90placementDepthBase9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90bomb)) + l90y) + GDInstruction9090sget90BOMB90DEPTH()));
        IF jr90exc # NIL THEN RETURN END;
        jm90moveDXYZ9039090hIII9090cGDGameLayer(l90bomb, 0, 0, (jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90bomb)) - jm90getZP9009090h9090cGDGameLayer(l90bomb)));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateDepth9019090hO9090cGDInstructionState(this.f90state, l90bomb);
        IF jr90exc # NIL THEN RETURN END;
END m90putBomb9019090pO90rV;
(*jparams GDInstruction__m_bombContact_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90bombContact9029090pOZ90rV*(l90player: Object; l90allow: BOOLEAN);
  VAR
    l90key: Object;
    l90touching: BOOLEAN;
    l90distance90j1: LONGREAL;
    l90bomb: Object;
    jfi90N227307: INTEGER;
    jfit90N227307: Object;
BEGIN
        l90key := jr90concat(jr90str("IsOverlaping."), jr90strI(jr90d2i(GDInstruction9090u90numericVariable9029090hOT(this.jself, jgetf90gdObject9090cGDGameLayer(l90player), jr90concat(jr90concat(jr90str("__behavior."), GDInstruction9090u90p9019090hI(this.jself, 1)), jr90str(".Id"))))));
        IF jr90exc # NIL THEN RETURN END;
        GDInstruction9090u90collectScene9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), jgetf90bombCandidates9090cGDInstructionState(this.f90state));
        IF jr90exc # NIL THEN RETURN END;
        jfit90N227307 := jm90iterator9009090h(jgetf90bombCandidates9090cGDInstructionState(this.f90state));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N227307 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N227307) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90bomb := jm90next9009090h9090cIterator(jfit90N227307);
                IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90bomb) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90touching := GDInstruction9090s90intersects9029090hOO(l90player, l90bomb);
            IF jr90exc # NIL THEN RETURN END;
            IF l90allow THEN
                IF l90touching THEN
                    jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90bomb), l90key, TRUE);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                EXIT;
            END;
            IF jm90equals9019090hO(TRUE, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90bomb), l90key)) THEN
                l90distance90j1 := Math9090s90hypot9029090hII((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player)) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90bomb))), (jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90player)) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90bomb))));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90distance90j1 <= jr90d(jr90d(GDInstruction9090sget90BOMB90CLEARANCE()))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90bomb), l90key, FALSE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF l90touching THEN
                jm90separate9029090hOO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90player, l90bomb);
                IF jr90exc # NIL THEN RETURN END;
            END;
                EXIT;
            END;
        END;
END m90bombContact9029090pOZ90rV;
PROCEDURE (VAR this: GDInstructionDesc) m90calculateGridNeighbors9009090p90rZ*(): BOOLEAN;
  VAR
    l90neighbors: Object;
    l90tile: Object;
    l90centerX: INTEGER;
    l90centerY: INTEGER;
    l90count: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90neighbor: Object;
    l90column: INTEGER;
    l90row90j1: INTEGER;
    l90cell90j1: Object;
    jfi90N2281995: INTEGER;
    jfit90N2281995: Object;
    jbrk90N228562: BOOLEAN;
    jfi90N228562: INTEGER;
    jfit90N228562: Object;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90neighbors := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90neighbors);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N2281995 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N2281995 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N2281995) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90cell90j1 := jm90next9009090h9090cIterator(jfit90N2281995);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90cell90j1) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90tile := jgetf90gdObject9090cGDGameLayer(l90cell90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90centerX := jm90CenterX9009090h9090cGDObject(l90tile);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90centerY := jm90CenterY9009090h9090cGDObject(l90tile);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90count := 0;
            l90row90j1 := (-1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            WHILE (l90row90j1 <= 1) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90column := (-1);
                IF jr90exc # NIL THEN RETURN FALSE END;
            WHILE (l90column <= 1) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                    l90x := (l90centerX + (l90column * jgetf90width9090cGDObject(l90tile)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90y := (l90centerY + (l90row90j1 * jgetf90width9090cGDObject(l90tile)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N228562 := jm90iterator9009090h(l90neighbors);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N228562 := 0;
                    jbrk90N228562 := FALSE;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N228562) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        LOOP
                            l90neighbor := jm90next9009090h9090cIterator(jfit90N228562);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        IF ((l90neighbor = l90cell90j1) OR jm90isDestroyed9009090h9090cGDGameLayer(l90neighbor)) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF GDInstruction9090u90linkPoint9039090hODD(this.jself, l90neighbor, (jr90d(l90x) + (this.f90originX * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90neighbor))))), (jr90d(l90y) + (this.f90originY * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90neighbor)))))) THEN
                            l90count := l90count + 1;
                            jbrk90N228562 := TRUE; EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                            EXIT;
                        END;
                        IF jbrk90N228562 THEN EXIT END;
                    END;
                l90column := l90column + 1;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90row90j1 := l90row90j1 + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, l90tile, GDInstructionOperands9090sget90GRID90NEIGHBORS(), l90count);
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90calculateGridNeighbors9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90linkHexagonalNeighbors9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90neighbors: Object;
    l90width90j1: LONGREAL;
    l90row90j2: LONGREAL;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90neighbor: Object;
    l90source: Object;
    jfi90N22994990: INTEGER;
    jfit90N22994990: Object;
    jfi90N2299528: INTEGER;
    jfit90N2299528: Object;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jr90alen(l90picked) = 1) THEN
            GDInstruction9090s90restrictLinkSource9029090hOO(this.f90selection, l90picked.a[0]);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90neighbors := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90neighbors);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90width90j1 := GDInstruction9090u90n9019090hI(this.jself, 3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90row90j2 := (GDInstruction9090u90n9019090hI(this.jself, 4) * 0.75D0);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N22994990 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N22994990 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N22994990) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90source := jm90next9009090h9090cIterator(jfit90N22994990);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90source) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N2299528 := jm90iterator9009090h(l90neighbors);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N2299528 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N2299528) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90neighbor := jm90next9009090h9090cIterator(jfit90N2299528);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90neighbor = l90source) OR jm90isDestroyed9009090h9090cGDGameLayer(l90neighbor)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90x90j1 := (jr90d(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source))) + (this.f90originX * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90neighbor)))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90y90j1 := (jr90d(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source))) + (this.f90originY * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90neighbor)))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (((((GDInstruction9090u90linkPoint9039090hODD(this.jself, l90neighbor, (l90x90j1 + l90width90j1), l90y90j1) OR GDInstruction9090u90linkPoint9039090hODD(this.jself, l90neighbor, (l90x90j1 - l90width90j1), l90y90j1)) OR GDInstruction9090u90linkPoint9039090hODD(this.jself, l90neighbor, (l90x90j1 + (l90width90j1 / jr90d(2.0D0))), (l90y90j1 + l90row90j2))) OR GDInstruction9090u90linkPoint9039090hODD(this.jself, l90neighbor, (l90x90j1 - (l90width90j1 / jr90d(2.0D0))), (l90y90j1 + l90row90j2))) OR GDInstruction9090u90linkPoint9039090hODD(this.jself, l90neighbor, (l90x90j1 + (l90width90j1 / jr90d(2.0D0))), (l90y90j1 - l90row90j2))) OR GDInstruction9090u90linkPoint9039090hODD(this.jself, l90neighbor, (l90x90j1 - (l90width90j1 / jr90d(2.0D0))), (l90y90j1 - l90row90j2))) THEN
                    GDInstruction9090s90link9029090hOO(l90source, l90neighbor);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
                EXIT;
            END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90linkHexagonalNeighbors9019090pAO90rZ;
(*jparams GDInstruction__m_linkPoint_3__pODD_rZ GDGameLayer,_,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90linkPoint9039090pODD90rZ*(l90neighbor: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL): BOOLEAN;
BEGIN
        RETURN jm90contains9039090hOII9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90neighbor, jr90l2i(Math9090s90round9019090hD(l90x90j1)), jr90l2i(Math9090s90round9019090hD(l90y90j1)));
    RETURN FALSE;
END m90linkPoint9039090pODD90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90canReach9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90result90j3: Object;
    l90candidate: Object;
    l90remaining: Object;
    l90queue: Object;
    l90head: INTEGER;
    l90distance: INTEGER;
    l90found: BOOLEAN;
    l90end: INTEGER;
    l90source: Object;
    l90links: Object;
    l90adjacent: Object;
    l90i: INTEGER;
    jfi90N2307998: INTEGER;
    jfit90N2307998: Object;
    jfi90N23099995: INTEGER;
    jfit90N23099995: Object;
BEGIN
        l90result90j3 := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90reset9009090h9090cGDInstanceSelection(l90result90j3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collectScene9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N2307998 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N2307998 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N2307998) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90candidate := jm90next9009090h9090cIterator(jfit90N2307998);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90consider9019090hO9090cGDInstanceSelection(l90result90j3, l90candidate);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90remaining := IdentityHashMap9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N23099995 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N23099995 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N23099995) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90candidate := jm90next9009090h9090cIterator(jfit90N23099995);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90candidate)) THEN
                jm90put9029090hOU9090cIdentityHashMap(l90remaining, l90candidate, Boolean9090s90valueOf9019090hZ(TRUE));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        l90queue := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90queue);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90head := 0;
        l90distance := 0;
        l90found := FALSE;
        WHILE (l90head < jm90size9009090h9090cArrayList(l90queue)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90end := jm90size9009090h9090cArrayList(l90queue);
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                IF ~((l90head < l90end)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                l90source := jm90get9019090hI9090cArrayList(l90queue, jr90postincI(l90head));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isDestroyed9009090h9090cGDGameLayer(l90source) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90distance = 0) THEN
                    jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90source), jr90str("__linkTools.weightSum"), 0);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90links := jgetf90linkedGDGameLayerList9090cGDGameLayer(l90source);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90i := 0;
                LOOP
                    IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90links))) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    LOOP
                    l90adjacent := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90links, l90i));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (jm90remove9019090hO9090cIdentityHashMap(l90remaining, l90adjacent) = NIL) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90include9019090hO9090cGDInstanceSelection(l90result90j3, l90adjacent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90adjacent), jr90str("__linkTools.weightSum"), (l90distance + 1));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90add9019090hO9090cArrayList(l90queue, l90adjacent);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~l90found) THEN
                        GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90adjacent);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90found := TRUE;
                        EXIT;
                    END;
                    l90i := l90i + 1;
                END;
                    EXIT;
                END;
            END;
            l90distance := l90distance + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (this.f90inverted # l90found);
    RETURN FALSE;
END m90canReach9019090pAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90withCollisionPair9029090pIZ90rO*(l90output: INTEGER; l90moving90j2: BOOLEAN): Object;
BEGIN
        this.f90resultNode := l90output;
        this.f90pairSelection := TRUE;
        this.f90movingPair := l90moving90j2;
        RETURN this.jself;
    RETURN NIL;
END m90withCollisionPair9029090pIZ90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90selectPhysicsPairs9009090p90rZ*(): BOOLEAN;
  VAR
    l90matches90j1: Object;
    l90targets: Object;
    l90started: BOOLEAN;
    l90layer: Object;
    l90target90j3: Object;
    l90found: BOOLEAN;
    l90hit: BOOLEAN;
    jfi90N232584: INTEGER;
    jfit90N232584: Object;
    jfi90N2326991: INTEGER;
    jfit90N2326991: Object;
    jfi90N232801: INTEGER;
    jfit90N232801: Object;
    jfi90N232866: INTEGER;
    jfit90N232866: Object;
BEGIN
        l90matches90j1 := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90reset9009090h9090cGDInstanceSelection(l90matches90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90targets := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90started := jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::CollisionStarted"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N232584 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N232584 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N232584) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N232584);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90consider9019090hO9090cGDInstanceSelection(l90matches90j1, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF (~this.f90inverted) THEN
            jfit90N2326991 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N2326991 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N2326991) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90target90j3 := jm90next9009090h9090cIterator(jfit90N2326991);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90consider9019090hO9090cGDInstanceSelection(l90matches90j1, l90target90j3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90found := FALSE;
        jfit90N232801 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N232801 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N232801) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N232801);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90hit := FALSE;
            jfit90N232866 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N232866 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N232866) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90target90j3 := jm90next9009090h9090cIterator(jfit90N232866);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (((l90layer # l90target90j3) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90target90j3))) & jm90touching9039090hOOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, l90target90j3, l90started)) THEN
                    l90hit := TRUE;
                    IF (~this.f90inverted) THEN
                        jm90include9019090hO9090cGDInstanceSelection(l90matches90j1, l90target90j3);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF (l90hit # this.f90inverted) THEN
                jm90include9019090hO9090cGDInstanceSelection(l90matches90j1, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90found := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN l90found;
    RETURN FALSE;
END m90selectPhysicsPairs9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90selectPair9009090p90rZ*(): BOOLEAN;
  VAR
    l90matches90j1: Object;
    l90targets: Object;
    l90layer: Object;
    l90found: BOOLEAN;
    l90blocked: BOOLEAN;
    l90a: Object;
    l90b: Object;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90u: LONGREAL;
    l90v: LONGREAL;
    l90target90j3: Object;
    l90source: Object;
    jfi90N233481: INTEGER;
    jfit90N233481: Object;
    jfi90N233564: INTEGER;
    jfit90N233564: Object;
    jfi90N233671: INTEGER;
    jfit90N233671: Object;
    jbrk90N233736: BOOLEAN;
    jfi90N233736: INTEGER;
    jfit90N233736: Object;
BEGIN
        l90matches90j1 := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90reset9009090h9090cGDInstanceSelection(l90matches90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90targets := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N233481 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N233481 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N233481) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N233481);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90consider9019090hO9090cGDInstanceSelection(l90matches90j1, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        jfit90N233564 := jm90iterator9009090h(l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N233564 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N233564) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90layer := jm90next9009090h9090cIterator(jfit90N233564);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90consider9019090hO9090cGDInstanceSelection(l90matches90j1, l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        l90found := FALSE;
        jfit90N233671 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N233671 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N233671) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90source := jm90next9009090h9090cIterator(jfit90N233671);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90source) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90blocked := FALSE;
            jfit90N233736 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N233736 := 0;
            jbrk90N233736 := FALSE;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N233736) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90target90j3 := jm90next9009090h9090cIterator(jfit90N233736);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90source = l90target90j3) OR jm90isDestroyed9009090h9090cGDGameLayer(l90target90j3)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90a := jgetf90gdObject9090cGDGameLayer(l90source);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90b := jgetf90gdObject9090cGDGameLayer(l90target90j3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90x90j1 := (jr90d(jm90X9009090h9090cGDObject(l90a)) - (jgetf90boxOriginX9090cGDObject(l90a) * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(l90a))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90y90j1 := (jr90d(jm90Y9009090h9090cGDObject(l90a)) - (jgetf90boxOriginY9090cGDObject(l90a) * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(l90a))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90u := (jr90d(jm90X9009090h9090cGDObject(l90b)) - (jgetf90boxOriginX9090cGDObject(l90b) * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(l90b))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90v := (jr90d(jm90Y9009090h9090cGDObject(l90b)) - (jgetf90boxOriginY9090cGDObject(l90b) * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(l90b))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (((((l90x90j1 + jr90d(jr90d(jgetf90width9090cGDObject(l90a)))) <= l90u) OR (l90x90j1 >= (l90u + jr90d(jr90d(jgetf90width9090cGDObject(l90b)))))) OR ((l90y90j1 + jr90d(jr90d(jgetf90height9090cGDObject(l90a)))) <= l90v)) OR (l90y90j1 >= (l90v + jr90d(jr90d(jgetf90height9090cGDObject(l90b)))))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF this.f90inverted THEN
                    l90blocked := TRUE;
                    jbrk90N233736 := TRUE; EXIT;
                END;
                IF this.f90movingPair THEN
                    IF (((this.f90pairFrame = jm90frameIndex9009090h9090cGDInstructionState(this.f90state)) & (this.f90previousPairX = jm90X9009090h9090cGDObject(l90a))) & (this.f90previousPairY = jm90Y9009090h9090cGDObject(l90a))) THEN
                        jr90throw(IllegalStateException9090new9019090hT(jr90concat(jr90str("Collision loop did not move "), jgetf90name9090cGDObject(l90a))));
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90pairFrame := jm90frameIndex9009090h9090cGDInstructionState(this.f90state);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90previousPairX := jm90X9009090h9090cGDObject(l90a);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    this.f90previousPairY := jm90Y9009090h9090cGDObject(l90a);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                jm90include9019090hO9090cGDInstanceSelection(l90matches90j1, l90source);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90include9019090hO9090cGDInstanceSelection(l90matches90j1, l90target90j3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
                    EXIT;
                END;
                IF jbrk90N233736 THEN EXIT END;
            END;
            IF (this.f90inverted & (~l90blocked)) THEN
                jm90include9019090hO9090cGDInstanceSelection(l90matches90j1, l90source);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90found := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN l90found;
    RETURN FALSE;
END m90selectPair9009090p90rZ;
(*jparams GDInstruction__m_saveActionPair_2__pOO_rV GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90saveActionPair9029090pOO90rV*(l90source: Object; l90target90j3: Object);
  VAR
    l90targetIndex: INTEGER;
BEGIN
        this.f90collisionContext.a[0] := l90source;
        this.f90collisionContext.a[1] := l90target90j3;
        GDInstruction9090u90pick9029090hAOO(this.jself, this.f90collisionContext, l90source);
        IF jr90exc # NIL THEN RETURN END;
        l90targetIndex := (this.f90collisionActionOffset + this.f90collisionSlot);
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90collisionSlot >= 0) & (l90targetIndex < jr90alen(this.f90collisionContext))) THEN
            this.f90collisionContext.a[l90targetIndex] := l90target90j3;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90saveActionPair9029090pOO90rV;
(*jparams GDInstruction__m_filteredContact_2__pOO_rZ GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90filteredContact9029090pOO90rZ*(l90source: Object; l90target90j3: Object): BOOLEAN;
  VAR
    l90a: Object;
    l90b: Object;
    l90tolerance: INTEGER;
  PROCEDURE jif90N235728(): INTEGER;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 4)) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N235728;
BEGIN
        l90a := jgetf90gdObject9090cGDGameLayer(l90source);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90b := jgetf90gdObject9090cGDGameLayer(l90target90j3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jr90alen(this.f90parameters) > 4) & (jm90Angle9009090h9090cGDObject(l90a) = 0)) & (jm90Angle9009090h9090cGDObject(l90b) = 0)) THEN
            l90tolerance := jif90N235728();
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (((((jm90X9009090h9090cGDObject(l90a) + jgetf90width9090cGDObject(l90a)) >= (jm90X9009090h9090cGDObject(l90b) + l90tolerance)) & ((jm90X9009090h9090cGDObject(l90b) + jgetf90width9090cGDObject(l90b)) >= (jm90X9009090h9090cGDObject(l90a) + l90tolerance))) & ((jm90Y9009090h9090cGDObject(l90a) + jgetf90height9090cGDObject(l90a)) >= (jm90Y9009090h9090cGDObject(l90b) + l90tolerance))) & ((jm90Y9009090h9090cGDObject(l90b) + jgetf90height9090cGDObject(l90b)) >= (jm90Y9009090h9090cGDObject(l90a) + l90tolerance)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN GDInstruction9090s90intersects9029090hOO(l90source, l90target90j3);
    RETURN FALSE;
END m90filteredContact9029090pOO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90collisionSelection9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90targets: Object;
    l90filter90j1: BOOLEAN;
    l90selection: Object;
    l90matched: BOOLEAN;
    l90overlap: BOOLEAN;
    l90target90j3: Object;
    l90source: Object;
    jfi90N236510: INTEGER;
    jfit90N236510: Object;
    jbrk90N236575: BOOLEAN;
    jfi90N236575: INTEGER;
    jfit90N236575: Object;
  PROCEDURE ^ jif90N236654(): BOOLEAN;
  PROCEDURE ^ jif90N237261(): BOOLEAN;
  PROCEDURE jif90N236654(): BOOLEAN;
  BEGIN
    IF l90filter90j1 THEN RETURN GDInstruction9090u90filteredContact9029090hOO(this.jself, l90source, l90target90j3) ELSE RETURN GDInstruction9090s90intersects9029090hOO(l90source, l90target90j3) END;
  END jif90N236654;
  PROCEDURE jif90N237261(): BOOLEAN;
  BEGIN
    IF l90filter90j1 THEN RETURN l90matched ELSE RETURN (~this.f90inverted) END;
  END jif90N237261;
BEGIN
        l90targets := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90filter90j1 := jm90equals9019090hT9090cString(this.f90type, jr90str("CollisionNP"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90selection := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF l90filter90j1 THEN
            jm90reset9009090h9090cGDInstanceSelection(l90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        l90matched := FALSE;
        jfit90N236510 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N236510 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N236510) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90source := jm90next9009090h9090cIterator(jfit90N236510);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90source) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90overlap := FALSE;
            jfit90N236575 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N236575 := 0;
            jbrk90N236575 := FALSE;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N236575) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90target90j3 := jm90next9009090h9090cIterator(jfit90N236575);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90source = l90target90j3) OR jm90isDestroyed9009090h9090cGDGameLayer(l90target90j3)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90overlap := jif90N236654();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF l90overlap THEN
                    IF (((l90filter90j1 & (~l90matched)) & (~this.f90inverted)) & (this.f90collisionActionOffset >= 0)) THEN
                        GDInstruction9090u90saveActionPair9029090hOO(this.jself, l90source, l90target90j3);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jbrk90N236575 := TRUE; EXIT;
                END;
                    EXIT;
                END;
                IF jbrk90N236575 THEN EXIT END;
            END;
            IF l90filter90j1 THEN
                jm90consider9019090hO9090cGDInstanceSelection(l90selection, l90source);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (this.f90inverted # l90overlap) THEN
                    IF (~l90matched) THEN
                        GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90source);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        GDInstruction9090u90pick9029090hAOO(this.jself, this.f90createSource, l90source);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90include9019090hO9090cGDInstanceSelection(l90selection, l90source);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90matched := TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF (l90overlap # jm90equals9019090hT9090cString(this.f90type, jr90str("AllCollide"))) THEN
                RETURN this.f90inverted;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN jif90N237261();
    RETURN FALSE;
END m90collisionSelection9019090pAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90colliding9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90candidates: Object;
    l90iteration: Object;
    l90hits: Object;
    l90found: BOOLEAN;
    l90contact90j1: BOOLEAN;
    l90first90j1: Object;
    l90second: Object;
    jfi90N237862: INTEGER;
    jfit90N237862: Object;
    jfi90N2379958: INTEGER;
    jfit90N2379958: Object;
    jfi90N2384993: INTEGER;
    jfit90N2384993: Object;
    jfi90N238531: INTEGER;
    jfit90N238531: Object;
BEGIN
        l90candidates := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90candidates);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((this.f90iteratedCollisionTarget & (this.f90collisionSlot >= 0)) & (this.f90collisionSlot < jr90alen(l90picked))) THEN
            l90iteration := l90picked.a[this.f90collisionSlot];
            IF (~jm90contains9019090hO9090cArrayList(l90candidates, l90iteration)) THEN
                RETURN this.f90inverted;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90clear9009090h9090cArrayList(l90candidates);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90add9019090hO9090cArrayList(l90candidates, l90iteration);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (this.f90targetCollision >= 0) THEN
            l90hits := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90targetCollision);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90reset9009090h9090cGDInstanceSelection(l90hits);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90found := FALSE;
            jfit90N237862 := jm90iterator9009090h(l90candidates);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N237862 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N237862) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90second := jm90next9009090h9090cIterator(jfit90N237862);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                jm90consider9019090hO9090cGDInstanceSelection(l90hits, l90second);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90isDestroyed9009090h9090cGDGameLayer(l90second) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90contact90j1 := FALSE;
                jfit90N2379958 := jm90iterator9009090h(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N2379958 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N2379958) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90first90j1 := jm90next9009090h9090cIterator(jfit90N2379958);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (((l90first90j1 # l90second) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90first90j1))) & GDInstruction9090u90filteredContact9029090hOO(this.jself, l90first90j1, l90second)) THEN
                        l90contact90j1 := TRUE;
                        IF (this.f90collisionActionOffset >= 0) THEN
                            GDInstruction9090u90saveActionPair9029090hOO(this.jself, l90first90j1, l90second);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        ELSE
                            GDInstruction9090u90pick9029090hAOO(this.jself, this.f90collisionContext, l90first90j1);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF ((this.f90collisionSlot >= 0) & (this.f90collisionSlot < jr90alen(this.f90collisionContext))) THEN
                            this.f90collisionContext.a[this.f90collisionSlot] := l90second;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF (l90contact90j1 # this.f90inverted) THEN
                    jm90include9019090hO9090cGDInstanceSelection(l90hits, l90second);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90found := TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
            RETURN l90found;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N2384993 := jm90iterator9009090h(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N2384993 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N2384993) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90first90j1 := jm90next9009090h9090cIterator(jfit90N2384993);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90first90j1) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N238531 := jm90iterator9009090h(l90candidates);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N238531 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N238531) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90second := jm90next9009090h9090cIterator(jfit90N238531);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90first90j1 = l90second) OR jm90isDestroyed9009090h9090cGDGameLayer(l90second)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF GDInstruction9090s90intersects9029090hOO(l90first90j1, l90second) THEN
                    IF this.f90inverted THEN
                        RETURN FALSE;
                    END;
                    IF (this.f90collisionActionOffset >= 0) THEN
                        GDInstruction9090u90saveActionPair9029090hOO(this.jself, l90first90j1, l90second);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90first90j1);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF ((this.f90collisionSlot >= 0) & (this.f90collisionSlot < jr90alen(l90picked))) THEN
                        l90picked.a[this.f90collisionSlot] := l90second;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
                EXIT;
            END;
        END;
        RETURN this.f90inverted;
    RETURN FALSE;
END m90colliding9019090pAO90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90dragCamera9009090p90rV*();
  VAR
    l90name: Object;
    l90direction90j1: Object;
    l90x: INTEGER;
    l90y: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90zoom: LONGREAL;
  PROCEDURE ^ jif90N2399721(): INTEGER;
  PROCEDURE ^ jif90N2399806(): INTEGER;
  PROCEDURE jif90N2399721(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(l90direction90j1, jr90str("vertical")) THEN RETURN 0 ELSE RETURN (this.f90previousPointerX - l90x) END;
  END jif90N2399721;
  PROCEDURE jif90N2399806(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(l90direction90j1, jr90str("horizontal")) THEN RETURN 0 ELSE RETURN (this.f90previousPointerY - l90y) END;
  END jif90N2399806;
BEGIN
        IF ((jm90startedTouches9009090h9090cGDInstructionState(this.f90state) > 0) & (~jm90hasPointer9019090hI9090cGDInstructionState(this.f90state, this.f90cameraPointer))) THEN
            this.f90cameraPointer := jm90startedId9019090hI9090cGDInstructionState(this.f90state, 0);
            IF jr90exc # NIL THEN RETURN END;
            this.f90previousPointerX := jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, this.f90cameraPointer, TRUE);
            IF jr90exc # NIL THEN RETURN END;
            this.f90previousPointerY := jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, this.f90cameraPointer, FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90hasPointer9019090hI9090cGDInstructionState(this.f90state, this.f90cameraPointer)) THEN
            this.f90cameraPointer := (-1);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90name := GDInstruction9090u90s9019090hI(this.jself, 2);
        IF jr90exc # NIL THEN RETURN END;
        l90direction90j1 := GDInstruction9090u90s9019090hI(this.jself, 3);
        IF jr90exc # NIL THEN RETURN END;
        l90x := jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, this.f90cameraPointer, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, this.f90cameraPointer, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        l90dx := jif90N2399721();
        IF jr90exc # NIL THEN RETURN END;
        l90dy := jif90N2399806();
        IF jr90exc # NIL THEN RETURN END;
        this.f90previousPointerX := l90x;
        this.f90previousPointerY := l90y;
        IF this.f90roomView THEN
            l90zoom := jm90cameraZoom9019090hT9090cGDInstructionState(this.f90state, l90name);
            IF jr90exc # NIL THEN RETURN END;
            jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, l90name, (jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90name) + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90dx)) / l90zoom)))), (jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90name) + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90dy)) / l90zoom)))));
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        GDInstruction9090u90setCameraOrigin9039090hTII(this.jself, l90name, (jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90name) + l90dx), (jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90name) + l90dy));
        IF jr90exc # NIL THEN RETURN END;
END m90dragCamera9009090p90rV;
PROCEDURE (VAR this: GDInstructionDesc) m90withDistanceTargets9019090pI90rO*(l90output: INTEGER): Object;
BEGIN
        this.f90distanceTargets := TRUE;
        this.f90resultNode := l90output;
        RETURN this.jself;
    RETURN NIL;
END m90withDistanceTargets9019090pI90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90selectDistanceTargets9009090p90rZ*(): BOOLEAN;
  VAR
    l90result90j3: Object;
    l90nearest: Object;
    l90matched: BOOLEAN;
    l90target90j3: Object;
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
BEGIN
        l90result90j3 := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90reset9009090h9090cGDInstanceSelection(l90result90j3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90nearest := jm90get9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90matched := FALSE;
        this.f90selected := 0;
        LOOP
            IF ~((this.f90selected < jm90size9009090h9090cArrayList(this.f90selection))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90target90j3 := jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90consider9019090hO9090cGDInstanceSelection(l90result90j3, l90target90j3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((((l90nearest = NIL) OR (l90nearest = l90target90j3)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90nearest)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90target90j3)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90dx90j1 := jr90d((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j3)) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90nearest))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90dy90j1 := jr90d((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j3)) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90nearest))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (this.f90inverted # ((Math9090s90hypot9029090hDD(l90dx90j1, l90dy90j1) < GDInstruction9090u90n9019090hI(this.jself, 2)))) THEN
                jm90include9019090hO9090cGDInstanceSelection(l90result90j3, l90target90j3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90matched := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            this.f90selected := this.f90selected + 1;
        END;
        RETURN l90matched;
    RETURN FALSE;
END m90selectDistanceTargets9009090p90rZ;
PROCEDURE (VAR this: GDInstructionDesc) m90withNearestNode9019090pI90rO*(l90node: INTEGER): Object;
BEGIN
        this.f90nearestNode := l90node;
        RETURN this.jself;
    RETURN NIL;
END m90withNearestNode9019090pI90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90withObjectSlot9019090pI90rO*(l90slot: INTEGER): Object;
BEGIN
        this.f90objectSlot := l90slot;
        RETURN this.jself;
    RETURN NIL;
END m90withObjectSlot9019090pI90rO;
(*jparams GDInstruction__m_pick_2__pAOO_rV _,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90pick9029090pAOO90rV*(l90picked: JObjArray; l90layer: Object);
BEGIN
        IF ((this.f90objectSlot >= 0) & (this.f90objectSlot < jr90alen(l90picked))) THEN
            l90picked.a[this.f90objectSlot] := l90layer;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90pick9029090pAOO90rV;
(*jparams GDInstruction__m_objects_3__pTIAO_rZ String,_,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90objects9039090pTIAO90rZ*(l90name: Object; l90index: INTEGER; l90picked: JObjArray): BOOLEAN;
  VAR
    l90sceneIndex: BOOLEAN;
    l90layer: Object;
    l90node: INTEGER;
    l90action90j1: Object;
    l90i: INTEGER;
    l90matches90j1: Object;
    l90chosen: BOOLEAN;
    l90targets: Object;
    l90found: BOOLEAN;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90nearest: Object;
    l90best: LONGREAL;
    l90distance90j1: LONGREAL;
    l90candidate: Object;
    l90action: BOOLEAN;
    l90end: INTEGER;
    jfi90N24249999: INTEGER;
    jfit90N24249999: JObjArray;
    jfi90N243723: INTEGER;
    jfit90N243723: JIntArray;
    jfi90N246283: INTEGER;
    jfit90N246283: Object;
  PROCEDURE jif90N246417(): BOOLEAN;
  BEGIN
    IF this.f90inverted THEN RETURN (l90distance90j1 > l90best) ELSE RETURN (l90distance90j1 < l90best) END;
  END jif90N246417;
BEGIN
        l90sceneIndex := (((l90index >= 0) & jm90equals9019090hT9090cString(l90name, this.f90pointerSelection)) & (~jm90isEmpty9009090h9090cString(l90name)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jisa90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)) THEN
            jm90add9019090hO9090cArrayList(this.f90selection, jcast90GDGameLayer(jm90get9019090hT9090cHashMap(this.f90arguments, l90name)));
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSIF l90sceneIndex THEN
            GDInstruction9090u90collectScene9029090hTO(this.jself, l90name, this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
            GDInstruction9090u90collect9029090hTO(this.jself, l90name, this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((((((((((jm90equals9019090hT9090cString(this.f90type, jr90str("VarObjet")) & jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 3), jr90str(".Variable("))) & (~jm90startsWith9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 3), jr90concat(l90name, jr90str(".")))))) OR this.f90platformCollisionSelection) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Raycast"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("RaycastToPosition"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("CollisionPoint"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PickRandomInstance"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AjoutHasard"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("ObjectStack::Contains"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::HasOnTop"))) THEN
        ELSIF ((this.f90objectSlot >= 0) & (this.f90objectSlot < jr90alen(l90picked))) THEN
            l90layer := l90picked.a[this.f90objectSlot];
            IF ((((l90layer # NIL) & (jr90alen(this.f90instanceFilters) > 0)) & jm90equals9019090hT9090cString(l90name, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) & (~jm90contains9019090hO9090cArrayList(this.f90selection, l90layer))) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((l90layer # NIL) & ((jm90equals9019090hT9090cString(l90name, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) OR jm90contains9019090hO9090cArrayList(this.f90selection, l90layer)))) THEN
                jm90clear9009090h9090cArrayList(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90add9019090hO9090cArrayList(this.f90selection, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
            jfit90N24249999 := l90picked;
            jfi90N24249999 := 0;
            LOOP
                IF jfi90N24249999 >= jfit90N24249999.jlen THEN EXIT END;
                l90layer := jfit90N24249999.a[jfi90N24249999]; jfi90N24249999 := jfi90N24249999 + 1;
                IF ((((l90layer # NIL) & (jr90alen(this.f90instanceFilters) > 0)) & jm90equals9019090hT9090cString(l90name, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) & (~jm90contains9019090hO9090cArrayList(this.f90selection, l90layer))) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((l90layer # NIL) & ((jm90equals9019090hT9090cString(l90name, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) OR jm90contains9019090hO9090cArrayList(this.f90selection, l90layer)))) THEN
                    jm90clear9009090h9090cArrayList(this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90add9019090hO9090cArrayList(this.f90selection, l90layer);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((this.f90createdOrbitTarget & (l90index < 0)) & (jm90size9009090h9090cArrayList(this.f90selection) > 1)) THEN
            jm90clear9009090h(jm90subList9029090hII9090cArrayList(this.f90selection, 0, (jm90size9009090h9090cArrayList(this.f90selection) - 1)));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90index >= 0) THEN
            IF (l90index >= jm90size9009090h9090cArrayList(this.f90selection)) THEN
                jm90clear9009090h9090cArrayList(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                l90layer := jm90get9019090hI9090cArrayList(this.f90selection, l90index);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90clear9009090h9090cArrayList(this.f90selection);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((~l90sceneIndex) OR jm90overPointer9039090hOII9090cGDInstructionState(this.f90state, l90layer, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util))) THEN
                    jm90add9019090hO9090cArrayList(this.f90selection, l90layer);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF l90sceneIndex THEN
                        jfit90N243723 := this.f90instanceFilters;
                        jfi90N243723 := 0;
                        LOOP
                            IF jfi90N243723 >= jfit90N243723.jlen THEN EXIT END;
                            l90node := jfit90N243723.a[jfi90N243723]; jfi90N243723 := jfi90N243723 + 1;
                            jm90restrict9019090hO9090cGDInstanceSelection(jm90picks9019090hI9090cGDInstructionState(this.f90state, l90node), this.f90selection);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                    END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF this.f90behaviorAction THEN
            l90action90j1 := jcast90GDExtensionExpression(jm90get9019090hT9090cHashMap(this.f90behaviorExpressions, this.f90type));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := 0;
            WHILE (l90i < jm90size9009090h9090cArrayList(this.f90selection)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90selected := l90i;
                jm90applyTo9039090hOOAT29090cGDExtensionExpression(l90action90j1, this.jself, jm90get9019090hI9090cArrayList(this.f90selection, l90i), this.f90healthDefaults);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF this.f90pairSelection THEN
            RETURN GDInstruction9090u90selectPair9009090h(this.jself);
        END;
        IF ((this.f90resultNode >= 0) & ((jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::Collision")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::CollisionStarted"))))) THEN
            RETURN GDInstruction9090u90selectPhysicsPairs9009090h(this.jself);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90equals9019090hT9090cString(this.f90type, jr90str("NoneCollide")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AllCollide"))) OR ((jm90equals9019090hT9090cString(this.f90type, jr90str("CollisionNP")) & (this.f90resultNode >= 0)))) THEN
            RETURN GDInstruction9090u90collisionSelection9019090hAO(this.jself, l90picked);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("CollisionNP")) THEN
            RETURN GDInstruction9090u90colliding9019090hAO(this.jself, l90picked);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(this.f90type, jr90str("RaycastToPosition")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Raycast"))) THEN
            IF (this.f90resultNode >= 0) THEN
                jm90reset9009090h9090cGDInstanceSelection(jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GDInstruction9090u90raycast9019090hAO(this.jself, l90picked);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((((this.f90resultNode >= 0) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PickRandomInstance"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AjoutHasard"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("EstTourne"))) THEN
            l90matches90j1 := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90reset9009090h9090cGDInstanceSelection(l90matches90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90equals9019090hT9090cString(this.f90type, jr90str("PickRandomInstance")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AjoutHasard"))) THEN
                l90chosen := jm90choose9029090hOO9090cGDInstanceSelection(l90matches90j1, this.f90selection, jgetf90instanceRandom9090cGDInstructionState(this.f90state));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90chosen & (~this.f90inverted)) THEN
                    jm90restrict9019090hO9090cGDInstanceSelection(l90matches90j1, this.f90selection);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, jm90get9019090hI9090cArrayList(this.f90selection, 0));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (this.f90inverted # l90chosen);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90equals9019090hT9090cString(this.f90type, jr90str("EstTourne")) THEN
                l90targets := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90targets);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN jm90facing9049090hOODZ9090cGDInstanceSelection(l90matches90j1, this.f90selection, l90targets, GDInstruction9090u90n9019090hI(this.jself, 2), this.f90inverted);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90found := FALSE;
            this.f90selected := 0;
            WHILE (this.f90selected < jm90size9009090h9090cArrayList(this.f90selection)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90layer := jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90consider9019090hO9090cGDInstanceSelection(l90matches90j1, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) & (this.f90inverted # GDInstruction9090u90test9019090hO(this.jself, l90layer))) THEN
                    jm90include9019090hO9090cGDInstanceSelection(l90matches90j1, l90layer);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~l90found) THEN
                        IF jm90equals9019090hT9090cString(jr90str("CollisionPoint"), this.f90type) THEN
                            GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90layer);
                            IF jr90exc # NIL THEN RETURN FALSE END;
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        GDInstruction9090u90pick9029090hAOO(this.jself, this.f90createSource, l90layer);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90found := TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90selected := this.f90selected + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN l90found;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("PickNearest")) THEN
            jm90remove9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90x90j1 := GDInstruction9090u90n9019090hI(this.jself, 1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90y90j1 := GDInstruction9090u90n9019090hI(this.jself, 2);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90nearest := jm90get9019090hI9090cArrayList(this.f90selection, 0);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90best := Math9090s90hypot9029090hDD((jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90nearest)))) - l90x90j1), (jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90nearest)))) - l90y90j1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N246283 := jm90iterator9009090h(this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N246283 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N246283) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90candidate := jm90next9009090h9090cIterator(jfit90N246283);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90distance90j1 := Math9090s90hypot9029090hDD((jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90candidate)))) - l90x90j1), (jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90candidate)))) - l90y90j1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jif90N246417() THEN
                    l90nearest := l90candidate;
                    l90best := l90distance90j1;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90nearest);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (this.f90nearestNode >= 0) THEN
                jm90put9029090hIO9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode, l90nearest);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((this.f90nearestNode >= 0) & jm90contains9019090hO9090cArrayList(this.f90selection, jm90get9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode))) THEN
            jm90clear9009090h9090cArrayList(this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90add9019090hO9090cArrayList(this.f90selection, jm90get9019090hI9090cHashMap(jgetf90nearestByNode9090cGDInstructionState(this.f90state), this.f90nearestNode));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("PickedInstancesCount")) THEN
            RETURN (this.f90inverted # GDInstruction9090u90matches9029090hII(this.jself, GDInstruction9090u90pickedCount9029090hTO(this.jself, l90name, this.f90selection), 1));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90action := ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((jm90startsWith9019090hT9090cString(this.f90type, jr90str("LevelSelector::LevelSelector::")) & (~jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsAnyLevelChosen"))))) OR (this.f90orbitDefaults # GDInstruction9090sget90NO90ORBIT())) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::ObjectStack::AddOnTop"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::ObjectStack::Remove"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::ObjectStack::Clear"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("Recolorizer::"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlayingCard::PlayingCard::SetCardId"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("GamepadTester::GamepadTester::SetPlayerId"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("CancellableDraggable::CancellableDraggable::CancelLastDragging"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("CancellableDraggable::CancellableDraggable::CancelLastDraggingS"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Sticker::Sticker::Unstick"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::ObjectStack::MoveInto"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::ObjectStack::Shuffle"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ThreeDFlip::ThreeDFlip::Flip"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Territory::Territory::Initialize"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PathPainter::PathPainter::Abort"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PathPainter::PathPainter::Reset"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PathPainter::PathPainter::DrawPathOnField"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked"))) OR ((jm90startsWith9019090hT9090cString(this.f90type, jr90str("Turret::Turret::")) & (~jm90equals9019090hT9090cString(this.f90type, jr90str("Turret::Turret::IsMoving")))))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ThreeDFlip::ThreeDFlip::FlipToSecond"))) OR ((jm90startsWith9019090hT9090cString(this.f90type, jr90str("Flash::Flash")) & (~jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsFlashing")))))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("VideoAction::"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectSpawner::ObjectSpawner::SetSpawnPeriod"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectSpawner::ObjectSpawner::SpawnObject"))) OR ((((jm90startsWith9019090hT9090cString(this.f90type, jr90str("MarchingSquares::MarchingSquaresBehavior::")) & (~jm90endsWith9019090hT9090cString(this.f90type, jr90str("::ContainsPoint")))) & (~jm90endsWith9019090hT9090cString(this.f90type, jr90str("::CheckFieldValue")))) & (~jm90endsWith9019090hT9090cString(this.f90type, jr90str("::CheckFillOutside")))))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("PrimitiveDrawing::"))) OR ((jm90startsWith9019090hT9090cString(this.f90type, jr90str("Physics2::Add")) & jm90contains9019090hT9090cString(this.f90type, jr90str("Joint"))))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::SetFixedRotation"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::SetDynamic"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyImpulse"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyForceTowardPosition"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::SetStatic"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::LinearVelocityX"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::LinearVelocityY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::LinearVelocityAngle"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::LinearDamping"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyForce"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyImpulseTowardPosition"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyPolarImpulse"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyPolarForce"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyTorque"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ModVarObjet"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("OpacityCapability::OpacityBehavior::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Player::PlayerBehavior::PutBomb"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Player::PlayerBehavior::AllowToWalkOnBomb"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Player::PlayerBehavior::SeparateFromBomb"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PauseObjectTimer"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("UnPauseObjectTimer"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("RemoveObjectTimer"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Delete"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ResetObjectTimer"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetNumberObjectVariable"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::TweenBehavior::AddObjectPositionTween2"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::TweenBehavior::AddObjectOpacityTween2"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::AddObjectOpacityTween"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::AddObjectScaleTween"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::AddObjectAngleTween"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::AddObjectPositionTween"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::AddObjectPositionXTween"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::AddObjectPositionYTween"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::TweenBehavior::AddObjectPositionXTween2"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::TweenBehavior::AddObjectPositionYTween2"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::TweenBehavior::AddObjectScaleTween2"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetCenter"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetCenterX"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetCenterY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("FlippableCapability::FlippableBehavior::FlipY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("FlippableCapability::FlippableBehavior::FlipX"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ActivateBehavior"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("TopDownMovementBehavior::Simulate"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AdvancedJump::HorizontalDash::SimulateDashKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AdvancedJump::DiveDash::SimulateDiveKey"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("HedgehogPlatformer::HedgehogCharacter::Simulate"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SimulateLeftKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SimulateRightKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SimulateJumpKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SimulateUpKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SimulateDownKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SimulateLadderKey"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TextContainerCapability::TextContainerBehavior::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TextInput::TextInputObject::SetText"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TextObject::String"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("EnableEffect"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetEffectStringParameter"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetEffectDoubleParameter"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SnapToGrid::SnapObjectToVirtualGrid"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetStringObjectVariable"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetBooleanObjectVariable"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetObjectVariableAsBoolean"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Sticker::Sticker::Stick"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ToggleObjectVariableAsBoolean"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PushStringToObjectVariable"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PushNumberToObjectVariable"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectVariableRemoveAt"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SetCanJump"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::JumpSpeed"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::SimulateControl"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::JumpSustainTime"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::Gravity"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::MaxFallingSpeed"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformerTrajectory::PlatformerEvaluator::DrawJump"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetX"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Show"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Hide"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("BehaviorRemapper::RemapForPlatformer::SetCustom"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PauseAnimation"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlayAnimation"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AnimatableCapability::AnimatableBehavior::PauseAnimation"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AnimatableCapability::AnimatableBehavior::PlayAnimation"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("BBText::SetWrappingWidth"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("BBText::SetColor"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TextObject::Text::SetFontSize"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TextObject::Scale"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TextObject::WrappingWidth"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ResourceBar::ResourceBar::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::StopTween"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::TweenBehavior::AddObjectVariableTween3"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Tween::TweenBehavior::AddObjectOpacityTween3"))) OR ((jm90startsWith9019090hT9090cString(this.f90type, jr90str("AbilityBar::AbilityBar::")) & (~jm90endsWith9019090hT9090cString(this.f90type, jr90str("::WasTriggered")))))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ScoreCounter::ScoreCounter::SetScore"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PanelSpriteButton::PanelSpriteButton::SetLabelText"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PanelSpriteButton::PanelSpriteButton::SetOpacity"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PanelSpriteButton::PanelSpriteButton::Activate"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TopDownMovementBehavior::MaxSpeed"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TopDownMovementBehavior::Deceleration"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("TileMap::Set"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TopDownMovementBehavior::IgnoreDefaultControls"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeLayer"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeScaleWidth"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeScaleHeight"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetXY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("MettreXY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("MettreX"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("MettreY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Health::Health::Hit"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Health::Health::SetHealth"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("MagneticEffect::MagneticEffect::Attraction"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("MagneticEffect::MagneticEffect::StopAttraction"))) OR ((jm90startsWith9019090hT9090cString(this.f90type, jr90str("RectangleMovement::RectangleMovement::")) & (~jm90contains9019090hT9090cString(this.f90type, jr90str("::Is")))))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("CurvedMovement::SpeedPathMovement::SetPath"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("CurvedMovement::SpeedPathMovement::SetPositionOnPath"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("CurvedMovement::SpeedPathMovement::AccelarateAt"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AddForceVers"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AddForceTowardObject"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PutAroundPosition"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PutAroundObject"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AddForceAL"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AddForceXY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeScale"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangePlan"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetZOrder"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AnimatableCapability::AnimatableBehavior::SetSpeedScale"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SpineObject::SpineObject::SetAnimation"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeAnimationSpeedScale"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PlatformBehavior::MaxSpeed"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("FlipX"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AnimatableCapability::AnimatableBehavior::SetName"))) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("Bounce::Bounce::BounceOff"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DraggablePhysics::DraggablePhysics::SetMaxForce"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DraggablePhysics::DraggablePhysics::SetMouseButton"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DraggablePhysics::DraggablePhysics::SetFrequency"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DraggablePhysics::DraggablePhysics::SetDamping"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DraggablePhysics::DraggablePhysics::ReleaseDrag"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PanelSpriteSlider::PanelSpriteSlider::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PanelSpriteSlider::PanelSpriteSlider::Activate"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ScalableCapability::ScalableBehavior::SetX"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ScalableCapability::ScalableBehavior::SetY"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ResizableCapability::ResizableBehavior::SetWidth"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ResizableCapability::ResizableBehavior::SetHeight"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("FaceForward::FaceForward::SetRotationSpeed"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Checkbox::Checkbox::SetChecked"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DraggableSliderControl::DraggableSliderControl::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DraggableSliderControl::DraggableSliderControl::SetValueMax"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("BitmapText::SetTint"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("BitmapText::BitmapTextObject::SetText"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("BitmapText::BitmapTextObject::SetOpacity"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ScalableCapability::ScalableBehavior::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeColor"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Opacity"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Rotate"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("RotateTowardPosition"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TourneVersPos"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TourneVers"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("MultitouchJoystick::MultitouchJoystick::ActivateJoystick"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("RotateTowardAngle"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TiledUnitsBar::TiledUnitsBar::SetValue"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TiledSpriteObject::Width"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TiledSpriteObject::SetOpacity"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TiledSpriteObject::XOffset"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("TiledSpriteObject::YOffset"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SeparateFromObjects"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AddForceTowardPosition"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PathfindingBehavior::MaxSpeed"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("PathfindingBehavior::SetDestination"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("NavMeshPathfinding::MoveTo"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("CharacterMovement::ChooseAnimationDirection"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("DrawPathfinding::DrawPathfinding::DrawPathfinding"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetAngle"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeDirection"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("Arreter"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ClearForces"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeSprite"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeAnimation"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetAnimationName"))) OR jm90equals9019090hT9090cString(this.f90type, jr90str("AnimatableCapability::AnimatableBehavior::SetIndex")));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90end := jm90size9009090h9090cArrayList(this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90selected := 0;
        LOOP
            IF ~((this.f90selected < l90end)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90layer := jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF l90action THEN
                IF ((~jm90isEmpty9009090h9090cString(this.f90buttonFilter)) & (this.f90buttonInverted = GDInstruction9090u90buttonMatches9029090hOT(this.jself, l90layer, this.f90buttonFilter))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((GDInstruction9090u90matchesNumbers9019090hO(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer)) & GDInstruction9090u90matchesStrings9019090hO(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer))) & GDInstruction9090u90matchesCaptions9019090hO(this.jself, l90layer)) THEN
                    GDInstruction9090u90change9019090hO(this.jself, l90layer);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF (this.f90pointerFilter & (~jm90overPointer9039090hOII9090cGDInstructionState(this.f90state, l90layer, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util)))) THEN
                EXIT;
            ELSIF (this.f90inverted # GDInstruction9090u90test9019090hO(this.jself, l90layer)) THEN
                GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            this.f90selected := this.f90selected + 1;
        END;
        RETURN l90action;
    RETURN FALSE;
END m90objects9039090pTIAO90rZ;
(*jparams GDInstruction__m_test_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90test9019090pO90rZ*(l90layer: Object): BOOLEAN;
  VAR
    l90path90j2: Object;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90fields90j1: Object;
    l90field90j3: Object;
    l90anyType: Object;
    l90buttonBehavior: Object;
    l90owners: Object;
    l90candidate: Object;
    l90interval: BOOLEAN;
    l90at: BOOLEAN;
    l90low: INTEGER;
    l90high: INTEGER;
    l90stack: Object;
    l90position90j1: INTEGER;
    l90owner90j2: Object;
    l90gesture: Object;
    l90kind: Object;
    l90node90j1: Object;
    l90args: JObjArray;
    l90others: Object;
    l90p: INTEGER;
    l90result90j4: Object;
    l90stick: Object;
    l90stickX: LONGREAL;
    l90stickY: LONGREAL;
    l90vertical: Object;
    l90horizontal90j1: Object;
    l90pushed: Object;
    l90distanceTargets90j1: Object;
    l90limit: LONGREAL;
    l90otherLayer: Object;
    l90videoControls: Object;
    l90button: Object;
    l90control: Object;
    l90booleanPath: Object;
    l90objectNumber: Object;
    l90value: Object;
    l90effect: Object;
    l90colliders: Object;
    l90vx: LONGREAL;
    l90vy: LONGREAL;
    l90angle: LONGREAL;
    jfi90N255761: INTEGER;
    jfit90N255761: Object;
    jfi90N258261: INTEGER;
    jfit90N258261: JObjArray;
    jfi90N258731: INTEGER;
    jfit90N258731: Object;
    jfi90N2633299: INTEGER;
    jfit90N2633299: Object;
    jfi90N265378: INTEGER;
    jfit90N265378: Object;
    jfi90N265547: INTEGER;
    jfit90N265547: Object;
    jsw90N261541: Object;
    jswcont90N261541: BOOLEAN;
  PROCEDURE ^ jif90N2549975(): INTEGER;
  PROCEDURE ^ jif90N255123(): INTEGER;
  PROCEDURE ^ jif90N257022(): Object;
  PROCEDURE ^ jif90N258560(): INTEGER;
  PROCEDURE ^ jif90N258645(): INTEGER;
  PROCEDURE ^ jif90N258656(): INTEGER;
  PROCEDURE ^ jif90N260745(): Object;
  PROCEDURE ^ jif90N262381(): Object;
  PROCEDURE ^ jif90N2624599(): Object;
  PROCEDURE ^ jif90N262528(): Object;
  PROCEDURE ^ jif90N262606(): Object;
  PROCEDURE ^ jif90N262732(): Object;
  PROCEDURE ^ jif90N2627997(): Object;
  PROCEDURE ^ jif90N262830(): Object;
  PROCEDURE ^ jif90N266455(): Object;
  PROCEDURE ^ jif90N267434(): LONGREAL;
  PROCEDURE ^ jif90N267535(): Object;
  PROCEDURE ^ jif90N271133(): LONGREAL;
  PROCEDURE ^ jif90N271371(): LONGREAL;
  PROCEDURE jif90N2549975(): INTEGER;
  BEGIN
    IF (jgetf90strokeSurface9090cGDGameLayer(l90layer) = GDStrokeSurface9090sget90EMPTY()) THEN RETURN jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN jm90width9009090h9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90layer)) END;
  END jif90N2549975;
  PROCEDURE jif90N255123(): INTEGER;
  BEGIN
    IF (jgetf90strokeSurface9090cGDGameLayer(l90layer) = GDStrokeSurface9090sget90EMPTY()) THEN RETURN jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN jm90height9009090h9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90layer)) END;
  END jif90N255123;
  PROCEDURE jif90N257022(): Object;
  BEGIN
    IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("PanelSpriteButton::")) THEN RETURN jr90str("ButtonFSM") ELSE RETURN GDInstruction9090u90p9019090hI(this.jself, 1) END;
  END jif90N257022;
  PROCEDURE jif90N258560(): INTEGER;
  BEGIN
    IF (l90interval OR l90at) THEN RETURN jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)) ELSE RETURN 0 END;
  END jif90N258560;
  PROCEDURE jif90N258645(): INTEGER;
  BEGIN
    IF l90interval THEN RETURN jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 5)) ELSE RETURN jif90N258656() END;
  END jif90N258645;
  PROCEDURE jif90N258656(): INTEGER;
  BEGIN
    IF l90at THEN RETURN l90low ELSE RETURN Integer9090sget90MAX90VALUE() END;
  END jif90N258656;
  PROCEDURE jif90N260745(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(l90others) THEN RETURN GDInstruction9090u90s9019090hI(this.jself, l90p) ELSE RETURN jm90get9019090hI9090cArrayList(l90others, 0) END;
  END jif90N260745;
  PROCEDURE jif90N262381(): Object;
  BEGIN
    IF (Math9090s90abs9019090hD(l90stickY) > (0.4142D0 * Math9090s90abs9019090hD(l90stickX))) THEN RETURN (jif90N2624599()) ELSE RETURN jr90str("") END;
  END jif90N262381;
  PROCEDURE jif90N2624599(): Object;
  BEGIN
    IF (l90stickY < jr90d(0.0D0)) THEN RETURN jr90str("Down") ELSE RETURN jr90str("Up") END;
  END jif90N2624599;
  PROCEDURE jif90N262528(): Object;
  BEGIN
    IF (Math9090s90abs9019090hD(l90stickX) > (0.4142D0 * Math9090s90abs9019090hD(l90stickY))) THEN RETURN (jif90N262606()) ELSE RETURN jr90str("") END;
  END jif90N262528;
  PROCEDURE jif90N262606(): Object;
  BEGIN
    IF (l90stickX < jr90d(0.0D0)) THEN RETURN jr90str("Left") ELSE RETURN jr90str("Right") END;
  END jif90N262606;
  PROCEDURE jif90N262732(): Object;
  BEGIN
    IF (Math9090s90abs9019090hD(l90stickX) > Math9090s90abs9019090hD(l90stickY)) THEN RETURN (jif90N262830()) ELSE RETURN (jif90N2627997()) END;
  END jif90N262732;
  PROCEDURE jif90N2627997(): Object;
  BEGIN
    IF (l90stickY < jr90d(0.0D0)) THEN RETURN jr90str("Down") ELSE RETURN jr90str("Up") END;
  END jif90N2627997;
  PROCEDURE jif90N262830(): Object;
  BEGIN
    IF (l90stickX < jr90d(0.0D0)) THEN RETURN jr90str("Left") ELSE RETURN jr90str("Right") END;
  END jif90N262830;
  PROCEDURE jif90N266455(): Object;
  BEGIN
    IF jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 1), jr90str("[")) THEN RETURN GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1)) ELSE RETURN GDInstruction9090u90p9019090hI(this.jself, 1) END;
  END jif90N266455;
  PROCEDURE jif90N267434(): LONGREAL;
  BEGIN
    IF jisa90Number(l90objectNumber) THEN RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(l90objectNumber))) ELSE RETURN 0 END;
  END jif90N267434;
  PROCEDURE jif90N267535(): Object;
  BEGIN
    IF jm90has9029090hOO9090cGDInstructionVariables(this.f90variables, l90anyType, GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN jm90toString9009090h9090cObject(jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, l90anyType, GDInstruction9090u90p9019090hI(this.jself, 1))) ELSE RETURN jr90str("") END;
  END jif90N267535;
  PROCEDURE jif90N271133(): LONGREAL;
  BEGIN
    IF (jm90speed9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer) > jr90d(0.0D0)) THEN RETURN jm90angle9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer) ELSE RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90vy, l90vx)) END;
  END jif90N271133;
  PROCEDURE jif90N271371(): LONGREAL;
  BEGIN
    IF (l90angle < jr90d(0.0D0)) THEN RETURN (l90angle + jr90d(360.0D0)) ELSE RETURN l90angle END;
  END jif90N271371;
BEGIN
        IF jm90equals9019090hT9090cString(jr90str("GamepadTester::GamepadTester::PlayerId"), this.f90type) THEN
            RETURN ((jr90alen(jgetf90gamepadTester9090cGDGameLayer(l90layer)) > 0) & GDInstruction9090u90matches9029090hII(this.jself, jgetf90player9090cGDGamepadTester(jr90elemObjArray(jgetf90gamepadTester9090cGDGameLayer(l90layer), 0)), 1));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ResizableCapability::ResizableBehavior::Width"), this.f90type) THEN
            RETURN GDInstruction9090u90matches9029090hII(this.jself, jif90N2549975(), 2);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ResizableCapability::ResizableBehavior::Height"), this.f90type) THEN
            RETURN GDInstruction9090u90matches9029090hII(this.jself, jif90N255123(), 2);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("PathPainter::PathPainter::")) THEN
            IF (~jm90containsKey9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90path90j2 := jm90get9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90x90j1 := GDInstruction9090u90number9019090hT(this.jself, jr90str("CursorX()"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90y90j1 := GDInstruction9090u90number9019090hT(this.jself, jr90str("CursorY()"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90step9049090hJZDD9090cGDFieldPath(l90path90j2, jm90frameIndex9009090h9090cGDInstructionState(this.f90state), jm90pointerDown9019090hT9090cGDInstructionState(this.f90state, jr90str("Left")), l90x90j1, l90y90j1) THEN
                jm90display9039090hODD9090cGDFieldPath(l90path90j2, l90layer, l90x90j1, l90y90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("::HasIntersectionWithBall")) THEN
                l90fields90j1 := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90fields90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N255761 := jm90iterator9009090h(l90fields90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N255761 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N255761) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90field90j3 := jm90next9009090h9090cIterator(jfit90N255761);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90field90j3)) & jm90intersects9039090hODD9090cGDFieldPath(l90path90j2, jgetf90field9090cGDGameLayer(l90field90j3), l90x90j1, l90y90j1)) THEN
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN jm90condition9019090hT9090cGDFieldPath(l90path90j2, this.f90type);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("PlayingCard::PlayingCard::Check")) THEN
            RETURN GDInstruction9090u90checkCard9049090hOTOO(this.jself, l90layer, this.f90type, GDInstruction9090u90p9019090hI(this.jself, 1), GDInstruction9090u90p9019090hI(this.jself, 2));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ObjectStack::ObjectStack::CheckHeight"), this.f90type) THEN
            RETURN (jr90d(jr90d(jm90size9009090h9090cArrayList(jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer)))) = GDInstruction9090u90n9019090hI(this.jself, 2));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("MarchingSquares::MarchingSquaresBehavior::ContainsPoint"), this.f90type) THEN
            RETURN jm90contains9029090hDD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue"), this.f90type) THEN
            RETURN (jm90valueAt9029090hDD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3)) > GDInstruction9090u90n9019090hI(this.jself, 4));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside"), this.f90type) THEN
            RETURN (jm90fillOutside9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)) = GDInstruction9090u90copySetting9019090hI(this.jself, 2));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ToggleSwitch::ToggleSwitch::IsChecked"), this.f90type) THEN
            RETURN jm90checked9009090h9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled"), this.f90type) THEN
            RETURN jm90justSwitched9029090hOZ9090cGDInstructionState(this.f90state, l90layer, jm90checked9019090hO9090cGDInstructionState(this.f90state, l90layer));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("PanelSpriteButton::PanelSpriteButton::IsActivated"), this.f90type) THEN
            RETURN jm90enabled9029090hOT9090cGDInstructionState(this.f90state, l90layer, jr90str("ButtonFSM"));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90startsWith9019090hT9090cString(this.f90type, jr90str("ButtonStates::ButtonFSM::")) OR jm90startsWith9019090hT9090cString(this.f90type, jr90str("PanelSpriteButton::PanelSpriteButton::")))) & (((((jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsIdle")) OR jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsClicked"))) OR jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsPressed"))) OR jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsPressedOutside"))) OR jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsHovered"))))) THEN
            l90buttonBehavior := jif90N257022();
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (jm90enabled9029090hOT9090cGDInstructionState(this.f90state, l90layer, l90buttonBehavior) & GDInstruction9090u90buttonMatches9029090hOT(this.jself, l90layer, this.f90type));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) THEN
            RETURN jgetf90spawned9090cGDObjectSpawner(jm90spawner9019090hO9090cGDInstructionState(this.f90state, l90layer));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked"), this.f90type) THEN
            RETURN jm90checked9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked"), this.f90type) THEN
            RETURN jm90justSwitched9029090hOZ9090cGDInstructionState(this.f90state, l90layer, TRUE);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked"), this.f90type) THEN
            RETURN jm90justSwitched9029090hOZ9090cGDInstructionState(this.f90state, l90layer, FALSE);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered"), this.f90type) THEN
            RETURN (jm90isVisible9009090h9090cGDGameLayer(l90layer) & jm90hovered9039090hOII9090cGDInstructionState(this.f90state, l90layer, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("DraggablePhysics::DraggablePhysics::IsBeingDragged"), this.f90type) THEN
            RETURN jm90dragging9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(jr90str("MultitouchJoystick::MultitouchJoystick::IsPressed"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("MultitouchJoystick::MultitouchButton::IsPressed"), this.f90type)) THEN
            RETURN jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("MultitouchJoystick::MultitouchButton::IsReleased"), this.f90type) THEN
            RETURN jm90clicked9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ObjectStack::ObjectStack::Height"), this.f90type) THEN
            RETURN GDInstruction9090u90matches9029090hII(this.jself, jm90size9009090h9090cArrayList(jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer)), 2);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ObjectStack::ObjectStack::IsEmpty"), this.f90type) THEN
            RETURN jm90isEmpty9009090h9090cArrayList(jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90equals9019090hT9090cString(jr90str("ObjectStack::Contains"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("ObjectStack::ContainsAt"), this.f90type)) OR jm90equals9019090hT9090cString(jr90str("ObjectStack::HasOnTop"), this.f90type)) OR jm90equals9019090hT9090cString(jr90str("ObjectStack::ContainsBetween"), this.f90type)) THEN
            l90owners := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN FALSE END;
            GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90owners);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N258261 := this.f90context;
            jfi90N258261 := 0;
            LOOP
                IF jfi90N258261 >= jfit90N258261.jlen THEN EXIT END;
                l90candidate := jfit90N258261.a[jfi90N258261]; jfi90N258261 := jfi90N258261 + 1;
                IF ((l90candidate # NIL) & jm90contains9019090hO9090cArrayList(l90owners, l90candidate)) THEN
                    jm90clear9009090h9090cArrayList(l90owners);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90add9019090hO9090cArrayList(l90owners, l90candidate);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            l90interval := jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::ContainsBetween"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90at := jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::ContainsAt"));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90low := jif90N258560();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90high := jif90N258645();
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N258731 := jm90iterator9009090h(l90owners);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N258731 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N258731) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90owner90j2 := jm90next9009090h9090cIterator(jfit90N258731);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                l90stack := jm90stack9019090hO9090cGDInstructionState(this.f90state, l90owner90j2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90position90j1 := jm90indexOf9019090hO9090cArrayList(l90stack, l90layer);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (l90position90j1 < 0) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90equals9019090hT9090cString(this.f90type, jr90str("ObjectStack::HasOnTop")) THEN
                    IF (l90position90j1 = (jm90size9009090h9090cArrayList(l90stack) - 1)) THEN
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                ELSIF ((l90position90j1 >= l90low) & (l90position90j1 <= l90high)) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                    EXIT;
                END;
            END;
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ThreeDFlip::ThreeDFlip::IsFlipped"), this.f90type) THEN
            RETURN jm90flipped9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("AdvancedJump::AdvancedJump::CanCoyoteJump"), this.f90type) THEN
            RETURN jm90canCoyoteJump9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("AbilityBar::AbilityBar::WasTriggered"), this.f90type) THEN
            RETURN jm90triggered9019090hO9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 1));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("ScoreCounter::ScoreCounter::Score"), this.f90type) THEN
            RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90score9009090h9090cGDGameLayer(l90layer), 1);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("Swipe::Swipe::IsDone")) THEN
            l90gesture := jgetf90objectSwipe9090cGDInstructionState(this.f90state);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90enabled9090cSwipe(l90gesture), TRUE);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (((jgetf90endFrame9090cSwipe(l90gesture) = jm90frameIndex9009090h9090cGDInstructionState(this.f90state)) & (jr90d(jr90d((jgetf90end9090cSwipe(l90gesture) - jgetf90start9090cSwipe(l90gesture)))) <= (this.f90swipeSeconds * jr90d(1000.0D0)))) & (jm90measure9019090hT9090cSwipe(l90gesture, jr90str("Length")) >= this.f90swipeDistance));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(jr90str("DraggableSliderControl::DraggableSliderControl::IsBeingDragged"), this.f90type) & jm90hasViewControl9019090hO9090cGDInstructionState(this.f90state, l90layer)) THEN
            RETURN jm90draggingControl9019090hO9090cGDInstructionState(this.f90state, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("RectangleMovement::RectangleMovement::Is")) THEN
            RETURN jm90matches9019090hT9090cGDRectanglePath(jgetf90rectanglePath9090cGDGameLayer(l90layer), jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hC9090cString(this.f90type, 58) + 1)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90startsWith9019090hT9090cString(this.f90type, jr90str("Flash::Flash")) & jm90endsWith9019090hT9090cString(this.f90type, jr90str("::IsFlashing"))) THEN
            l90kind := jm90substring9029090hII9090cString(this.f90type, 7, jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN jm90running9009090h9090cGDFlash(jm90flash9049090hOOTD9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1), l90kind, 0.1D0));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("CurvedMovement::SpeedPathMovement::Speed")) THEN
            RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90speed9019090hO9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), l90layer), 2);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(this.f90type, jr90str("Player::PlayerBehavior::CanPutBomb")) THEN
            RETURN GDInstruction9090u90canPutBomb9019090hO(this.jself, l90layer);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90containsKey9019090hT9090cHashMap(this.f90behaviorExpressions, this.f90type) THEN
            l90node90j1 := jm90get9019090hT9090cHashMap(this.f90behaviorExpressions, this.f90type);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90args := jr90newObjArray((jr90alen(this.f90parameters) + 1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90args.a[1] := l90layer;
            l90args.a[2] := GDInstruction9090u90p9019090hI(this.jself, 1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90others := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90p := 2;
            WHILE (l90p < jr90alen(this.f90parameters)) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, l90p), l90others);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90args.a[(l90p + 1)] := jif90N260745();
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90p := l90p + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90node90j1, l90args, jr90newIntArray(jr90alen(l90args)), jr90newLongArray(jr90alen(l90args)), jr90newFloatArray(jr90alen(l90args)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90result90j4 := jm90getReturnValue9009090h9090cGDNode(l90node90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jisa90String(l90result90j4) & (jr90alen(this.f90parameters) >= 4)) THEN
                RETURN GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString((jcast90String(l90result90j4)), GDInstruction9090u90s9019090hI(this.jself, 3)), GDInstruction9090u90p9019090hI(this.jself, 2), 0);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jisa90Number(l90result90j4) & (jr90alen(this.f90parameters) >= 4)) & ((((jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("!="), GDInstruction9090u90p9019090hI(this.jself, 2))) OR jm90startsWith9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 2), jr90str("<"))) OR jm90startsWith9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 2), jr90str(">"))))) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90doubleValue9009090h9090cNumber((jcast90Number(l90result90j4))), 2);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN jm90equals9019090hO(TRUE, l90result90j4);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jswcont90N261541 := FALSE;
        jsw90N261541 := this.f90type;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N261541 = jr90str("Tween::Exists")) OR (jsw90N261541 = jr90str("Tween::HasFinished")) THEN
                RETURN jm90finished9029090hOO9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2));
            ELSIF (jsw90N261541 = jr90str("Tween::IsPlaying")) THEN
                RETURN jm90playing9029090hOO9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2));
            ELSIF (jsw90N261541 = jr90str("CompareObjectTimer")) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90objectSeconds9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90s9019090hI(this.jself, 1)), 2);
            ELSIF (jsw90N261541 = jr90str("AnimatableCapability::AnimatableBehavior::Index")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jgetf90animation9090cGDObject(l90anyType), 2);
            ELSIF (jsw90N261541 = jr90str("OpacityCapability::OpacityBehavior::Value")) THEN
                RETURN GDInstruction9090u90matches9029090hFI(this.jself, jgetf90opacity9090cGDObject(l90anyType), 2);
            ELSIF (jsw90N261541 = jr90str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way")) OR (jsw90N261541 = jr90str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")) THEN
                IF ((~(jisa90SoftJoystickInterface(l90anyType))) OR (~jm90pointerDown9009090h9090cGDInstructionState(this.f90state))) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90stick := jcast90SoftJoystickInterface(l90anyType);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (~jm90hasPointer9019090hI9090cGDInstructionState(this.f90state, jm90getId9009090h9090cSoftJoystickInterface(l90stick))) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90stickX := jr90d(jm90StickForceX9009090h9090cSoftJoystickInterface(l90stick));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90stickY := jr90d(jm90StickForceY9009090h9090cSoftJoystickInterface(l90stick));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF (Math9090s90max9029090hDD(Math9090s90abs9019090hD(l90stickX), Math9090s90abs9019090hD(l90stickY)) < 0.1D0) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("8Way")) THEN
                    l90vertical := jif90N262381();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90horizontal90j1 := jif90N262528();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN jm90equalsIgnoreCase9019090hO((jr90concat(l90vertical, l90horizontal90j1)), GDInstruction9090u90s9019090hI(this.jself, 1));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90pushed := jif90N262732();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN jm90equalsIgnoreCase9019090hO9090cString(l90pushed, GDInstruction9090u90s9019090hI(this.jself, 1));
            ELSIF (jsw90N261541 = jr90str("TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")) THEN
                RETURN jm90movingAround9039090hODD9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
            ELSIF (jsw90N261541 = jr90str("TopDownMovementBehavior::IsMoving")) THEN
                RETURN ((jm90moving9019090hO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer) OR (jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer))) # 0)) OR (jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer))) # 0));
            ELSIF (jsw90N261541 = jr90str("Distance")) THEN
                l90distanceTargets90j1 := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90distanceTargets90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90limit := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfit90N2633299 := jm90iterator9009090h(l90distanceTargets90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jfi90N2633299 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N2633299) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90otherLayer := jm90next9009090h9090cIterator(jfit90N2633299);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (((l90layer # l90otherLayer) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90otherLayer))) & (Math9090s90hypot9029090hII((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90otherLayer)) - jm90CenterX9009090h9090cGDObject(l90anyType)), (jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90otherLayer)) - jm90CenterY9009090h9090cGDObject(l90anyType))) < l90limit)) THEN
                        RETURN TRUE;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                RETURN FALSE;
            ELSIF (jsw90N261541 = jr90str("ZOrder")) OR (jsw90N261541 = jr90str("Plan")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, (jgetf90zOrder9090cGDObject(l90anyType) - jgetf90placementDepthBase9090cGDObject(l90anyType)), 1);
            ELSIF (jsw90N261541 = jr90str("TileMap::TilemapJsonFile")) THEN
                RETURN jm90equals9019090hO9090cString(jgetf90file9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), GDInstruction9090u90p9019090hI(this.jself, 1));
            ELSIF (jsw90N261541 = jr90str("TileMap::DisplayMode")) THEN
                RETURN jm90equals9019090hO9090cString(jgetf90mode9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), GDInstruction9090u90s9019090hI(this.jself, 1));
            ELSIF (jsw90N261541 = jr90str("TileMap::LayerIndex")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jgetf90index9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), 1);
            ELSIF (jsw90N261541 = jr90str("Sprite")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jm90getFrame9009090h9090cIndexedAnimation(jm90getIndexedAnimationInterface9009090h9090cGDGameLayer(l90layer)), 1);
            ELSIF (jsw90N261541 = jr90str("PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")) THEN
                RETURN jm90movingAround9039090hODD9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
            ELSIF (jsw90N261541 = jr90str("PathfindingBehavior::Speed")) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90speed9019090hO9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90layer), 2);
            ELSIF (jsw90N261541 = jr90str("BehaviorActivated")) THEN
                RETURN jm90enabled9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1));
            ELSIF (jsw90N261541 = jr90str("CharacterMovement::IsMoving")) THEN
                RETURN (jm90moving9019090hO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer) OR (jm90enabled9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 2)) & (jm90distanceSquared9019090hO9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(this.f90state), l90layer) > 9)));
            ELSIF (jsw90N261541 = jr90str("NavMeshPathfinding::DestinationReached")) THEN
                RETURN jm90reached9019090hO9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("NavMeshPathfinding::PathFound")) THEN
                RETURN jm90found9019090hO9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("Physics2::IsSleeping")) THEN
                RETURN jm90sleeping9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("Physics2::JointFirstObject")) THEN
                RETURN jm90firstJointBody9029090hOI9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)));
            ELSIF (jsw90N261541 = jr90str("PathfindingBehavior::PathFound")) THEN
                RETURN jm90found9019090hO9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("ScalableCapability::ScalableBehavior::X")) THEN
                RETURN GDInstruction9090u90matches9029090hFI(this.jself, jgetf90scaleX9090cGDObject(l90anyType), 2);
            ELSIF (jsw90N261541 = jr90str("ScalableCapability::ScalableBehavior::Y")) THEN
                RETURN GDInstruction9090u90matches9029090hFI(this.jself, jgetf90scaleY9090cGDObject(l90anyType), 2);
            ELSIF (jsw90N261541 = jr90str("ResizableCapability::ResizableBehavior::Width")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jgetf90width9090cGDObject(l90anyType), 2);
            ELSIF (jsw90N261541 = jr90str("ResizableCapability::ResizableBehavior::Height")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jgetf90height9090cGDObject(l90anyType), 2);
            ELSIF (jsw90N261541 = jr90str("ScaleWidth")) THEN
                RETURN GDInstruction9090u90matches9029090hFI(this.jself, jgetf90scaleX9090cGDObject(l90anyType), 1);
            ELSIF (jsw90N261541 = jr90str("BBText::IsWrappingWidth")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jgetf90wrap9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), 1);
            ELSIF (jsw90N261541 = jr90str("Video::ToggleRequested")) THEN
                IF TRUE THEN
                    IF (~jm90overPointer9039090hOII9090cGDInstructionState(this.f90state, l90layer, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util))) THEN
                        RETURN jm90toggleRequested9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType), FALSE);
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF jm90held9019090hT9090cGDInstructionState(this.f90state, jr90str("Space")) THEN
                        RETURN jm90toggleRequested9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType), TRUE);
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (~jm90pointerReleased9019090hT9090cGDInstructionState(this.f90state, jr90str("Left"))) THEN
                        RETURN jm90toggleRequested9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType), FALSE);
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90videoControls := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90videoControls);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N265378 := jm90iterator9009090h(l90videoControls);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N265378 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N265378) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90button := jm90next9009090h9090cIterator(jfit90N265378);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90clicked9019090hO9090cGDInstructionState(this.f90state, l90button) THEN
                            RETURN jm90toggleRequested9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType), TRUE);
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90videoControls);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfit90N265547 := jm90iterator9009090h(l90videoControls);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jfi90N265547 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N265547) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        l90control := jm90next9009090h9090cIterator(jfit90N265547);
                        IF jr90exc # NIL THEN RETURN FALSE END;
                        IF jm90clicked9019090hO9090cGDInstructionState(this.f90state, l90control) THEN
                            RETURN jm90toggleRequested9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType), FALSE);
                        END;
                        IF jr90exc # NIL THEN RETURN FALSE END;
                    END;
                    RETURN jm90toggleRequested9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType), jm90clicked9019090hO9090cGDInstructionState(this.f90state, l90layer));
                END;
            ELSIF (jsw90N261541 = jr90str("Video::WasPlaying")) THEN
                RETURN jm90wasPlaying9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType));
            ELSIF (jsw90N261541 = jr90str("Video::WasPaused")) THEN
                RETURN (~jm90wasPlaying9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType)));
            ELSIF (jsw90N261541 = jr90str("Video::Play")) THEN
                RETURN jm90playing9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType));
            ELSIF (jsw90N261541 = jr90str("Video::Pause")) THEN
                RETURN (~jm90playing9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType)));
            ELSIF (jsw90N261541 = jr90str("Video::Mute")) THEN
                RETURN jm90muted9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType));
            ELSIF (jsw90N261541 = jr90str("Video::Loop")) THEN
                RETURN jm90looping9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType));
            ELSIF (jsw90N261541 = jr90str("Video::Volume")) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90volume9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType)), 1);
            ELSIF (jsw90N261541 = jr90str("Video::CurrentTime")) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90time9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(l90anyType)), 1);
            ELSIF (jsw90N261541 = jr90str("Opacity")) OR (jsw90N261541 = jr90str("CompareOpacity")) OR (jsw90N261541 = jr90str("TextObject::Opacity")) THEN
                RETURN GDInstruction9090u90matches9029090hFI(this.jself, jgetf90opacity9090cGDObject(l90anyType), 1);
            ELSIF (jsw90N261541 = jr90str("PosX")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jm90X9009090h9090cGDObject(l90anyType), 1);
            ELSIF (jsw90N261541 = jr90str("PosY")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jm90Y9009090h9090cGDObject(l90anyType), 1);
            ELSIF (jsw90N261541 = jr90str("ObjectVariableChildCount")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jm90count9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1))), 2);
            ELSIF (jsw90N261541 = jr90str("BooleanObjectVariable")) THEN
                l90booleanPath := jif90N266455();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (((jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, l90booleanPath) & jm90equals9019090hO(TRUE, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, l90booleanPath)))) = Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2)));
            ELSIF (jsw90N261541 = jr90str("ObjectVariableAsBoolean")) THEN
                RETURN (jm90equals9019090hO(TRUE, jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, l90anyType, GDInstruction9090u90p9019090hI(this.jself, 1))) = Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2)));
            ELSIF (jsw90N261541 = jr90str("TextInput::TextInputObject::Focused")) THEN
                RETURN jm90hasFocus9009090h9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90layer)));
            ELSIF (jsw90N261541 = jr90str("CompareObjectText")) OR (jsw90N261541 = jr90str("TextInput::TextInputObject::Text")) THEN
                RETURN GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(jm90Text9009090h9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 2)), GDInstruction9090u90p9019090hI(this.jself, 1), 0);
            ELSIF (jsw90N261541 = jr90str("TextContainerCapability::TextContainerBehavior::Value")) THEN
                RETURN GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(jm90Text9009090h9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 3)), GDInstruction9090u90p9019090hI(this.jself, 2), 0);
            ELSIF (jsw90N261541 = jr90str("VarObjet")) THEN
                IF (jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 3), jr90str(".Variable(")) OR jisa90String(jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, l90anyType, GDInstruction9090u90p9019090hI(this.jself, 1)))) THEN
                    RETURN GDInstruction9090u90matches9029090hDI(this.jself, GDInstruction9090u90numericVariable9029090hOO(this.jself, l90anyType, GDInstruction9090u90p9019090hI(this.jself, 1)), 2);
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF (jsw90N261541 = jr90str("NumberObjectVariable")) THEN
                l90objectNumber := jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, l90anyType, GDInstruction9090u90p9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jif90N267434(), 2);
            ELSIF (jsw90N261541 = jr90str("StringObjectVariable")) THEN
                l90value := jif90N267535();
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(l90value, GDInstruction9090u90s9019090hI(this.jself, 3)), GDInstruction9090u90p9019090hI(this.jself, 2), 0);
            ELSIF (jsw90N261541 = jr90str("IsEffectEnabled")) THEN
                l90effect := GDInstruction9090u90s9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN (jm90hasEffect9019090hT9090cGDObject(l90anyType, l90effect) & (~jm90equals9019090hO9090cString(jr90str("false"), jm90get9019090hT9090cHashMap(jm90effects9019090hO9090cGDInstructionState(this.f90state, l90layer), l90effect))));
            ELSIF (jsw90N261541 = jr90str("Checkbox::Checkbox::IsChecked")) THEN
                RETURN jm90checked9009090h9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer));
            ELSIF (jsw90N261541 = jr90str("PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")) THEN
                RETURN (jm90enabled9029090hOT9090cGDInstructionState(this.f90state, l90layer, jr90str("PanelSpriteSlider")) & jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90layer));
            ELSIF (jsw90N261541 = jr90str("LevelSelector::LevelSelector::IsAnyLevelChosen")) THEN
                RETURN (jgetf90chosen9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer)) > 0);
            ELSIF (jsw90N261541 = jr90str("TopDownMovementBehavior::XVelocity")) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90velocity9029090hOZ9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, TRUE), 2);
            ELSIF (jsw90N261541 = jr90str("TopDownMovementBehavior::YVelocity")) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, jm90velocity9029090hOZ9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, FALSE), 2);
            ELSIF (jsw90N261541 = jr90str("Visible")) THEN
                RETURN jm90isVisible9009090h9090cGDGameLayer(l90layer);
            ELSIF (jsw90N261541 = jr90str("Invisible")) THEN
                RETURN (~jm90isVisible9009090h9090cGDGameLayer(l90layer));
            ELSIF (jsw90N261541 = jr90str("Arret")) THEN
                RETURN (((jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer))) = 0) & (jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer))) = 0)) & (jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityZBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer))) = 0));
            ELSIF (jsw90N261541 = jr90str("Animation")) THEN
                RETURN GDInstruction9090u90matches9029090hII(this.jself, jgetf90animation9090cGDObject(l90anyType), 1);
            ELSIF (jsw90N261541 = jr90str("PlatformBehavior::CanJump")) THEN
                RETURN jm90canJump9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("PlatformBehavior::IsJumping")) THEN
                RETURN jm90jumping9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("Turret::Turret::IsMoving")) THEN
                RETURN jm90moving9009090h9090cGDTurret(jm90turret9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1)));
            ELSIF (jsw90N261541 = jr90str("PlatformBehavior::IsMoving")) THEN
                RETURN jm90moving9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) THEN
                RETURN jm90movingEvenALittle9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("PlatformBehavior::IsFalling")) THEN
                RETURN jm90falling9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("PlatformBehavior::IsOnLadder")) THEN
                RETURN jm90onLadder9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("PlatformBehavior::IsOnFloor")) THEN
                RETURN jm90grounded9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("PanelSpriteButton::PanelSpriteButton::IsClicked")) OR (jsw90N261541 = jr90str("ButtonStates::ButtonFSM::IsClicked")) THEN
                RETURN jm90clicked9019090hO9090cGDInstructionState(this.f90state, l90layer);
            ELSIF (jsw90N261541 = jr90str("ObjectTimerPaused")) THEN
                RETURN jm90objectTimerPaused9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90s9019090hI(this.jself, 1));
            ELSIF (jsw90N261541 = jr90str("ObjectTimer")) THEN
                RETURN jm90objectTimerReached9039090hOOD9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2));
            ELSIF (jsw90N261541 = jr90str("ButtonStates::ButtonFSM::IsHovered")) THEN
                RETURN jm90hovered9039090hOII9090cGDInstructionState(this.f90state, l90layer, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util));
            ELSIF (jsw90N261541 = jr90str("PanelSpriteButton::PanelSpriteButton::IsPressed")) OR (jsw90N261541 = jr90str("ButtonStates::ButtonFSM::IsPressed")) THEN
                RETURN jm90pressing9019090hO9090cGDInstructionState(this.f90state, l90layer);
            ELSIF (jsw90N261541 = jr90str("FlippableCapability::FlippableBehavior::FlippedX")) THEN
                RETURN (jgetf90scaleX9090cGDObject(l90anyType) < jr90d2f(jr90d(0.0E0)));
            ELSIF (jsw90N261541 = jr90str("FlippableCapability::FlippableBehavior::FlippedY")) THEN
                RETURN (jgetf90scaleY9090cGDObject(l90anyType) < jr90d2f(jr90d(0.0E0)));
            ELSIF (jsw90N261541 = jr90str("HasNoForces")) THEN
                RETURN (((jm90speed9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer) = jr90d(0.0D0)) & (jm90isMovingX9009090h9090cGDGameLayer(l90layer) = 0)) & (jm90isMovingY9009090h9090cGDGameLayer(l90layer) = 0));
            ELSIF (jsw90N261541 = jr90str("DraggableBehavior::Dragged")) THEN
                RETURN jm90dragging9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1));
            ELSIF (jsw90N261541 = jr90str("CancellableDraggable::CancellableDraggable::DraggingIsCancelled")) THEN
                RETURN jm90dragCancelled9019090hO9090cGDInstructionState(this.f90state, l90layer);
            ELSIF (jsw90N261541 = jr90str("DraggableBehavior::Dropped")) THEN
                RETURN jm90dropped9019090hO9090cGDInstructionState(this.f90state, l90layer);
            ELSIF (jsw90N261541 = jr90str("Physics2::IsStatic")) THEN
                RETURN jm90stationary9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer);
            ELSIF (jsw90N261541 = jr90str("Physics2::LinearVelocityLength")) THEN
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, Math9090s90hypot9029090hDD(jm90velocity9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, TRUE), jm90velocity9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, FALSE)), 2);
            ELSIF (jsw90N261541 = jr90str("Physics2::CollisionStarted")) OR (jsw90N261541 = jr90str("Physics2::Collision")) THEN
                l90colliders := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90colliders);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN jm90touching9039090hOOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, l90colliders, jm90equals9019090hT9090cString(jr90str("Physics2::CollisionStarted"), this.f90type));
            ELSIF (jsw90N261541 = jr90str("CollisionPoint")) THEN
                RETURN jm90contains9039090hOII9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jr90l2i(Math9090s90round9019090hD((GDInstruction9090u90n9019090hI(this.jself, 1) + (this.f90originX * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(l90anyType)))))), jr90l2i(Math9090s90round9019090hD((GDInstruction9090u90n9019090hI(this.jself, 2) + (this.f90originY * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(l90anyType)))))));
            ELSIF (jsw90N261541 = jr90str("SpineObject::SpineObject::Animation")) THEN
                RETURN GDInstructionOperands9090s90compare9039090hFOF(jgetf90animationMixingDuration9090cGDObject(l90anyType), GDInstruction9090u90p9019090hI(this.jself, 1), jr90d2f(GDInstruction9090u90n9019090hI(this.jself, 2)));
            ELSIF (jsw90N261541 = jr90str("AnimatableCapability::AnimatableBehavior::Name")) THEN
                RETURN GDInstructionOperands9090s90compare9039090hIOI(jm90compareTo9019090hO9090cString(jm90getAnimationFromIndex9019090hI9090cGDObject(l90anyType, jgetf90animation9090cGDObject(l90anyType)), GDInstruction9090u90s9019090hI(this.jself, 3)), GDInstruction9090u90p9019090hI(this.jself, 2), 0);
            ELSIF (jsw90N261541 = jr90str("AnimationName")) THEN
                RETURN jm90equals9019090hT9090cString(GDInstruction9090u90s9019090hI(this.jself, 1), jm90getAnimationFromIndex9019090hI9090cGDObject(l90anyType, jgetf90animation9090cGDObject(l90anyType)));
            ELSIF (jsw90N261541 = jr90str("SourisSurObjet")) OR (jsw90N261541 = jr90str("IsCursorOnObject")) THEN
                RETURN jm90hovered9039090hOII9090cGDInstructionState(this.f90state, l90layer, jm90MouseX9009090h9090cGDUtil(this.f90util), jm90MouseY9009090h9090cGDUtil(this.f90util));
            ELSIF (jsw90N261541 = jr90str("AnimatableCapability::AnimatableBehavior::HasAnimationEnded")) THEN
                RETURN (jm90singleFrameEnded9009090h9090cGDGameLayer(l90layer) OR jm90hasAnimationEnded9009090h9090cGDGameLayer(l90layer));
            ELSIF (jsw90N261541 = jr90str("AnimationEnded")) OR (jsw90N261541 = jr90str("AnimationEnded2")) THEN
                RETURN jm90hasAnimationEnded9009090h9090cGDGameLayer(l90layer);
            ELSIF (jsw90N261541 = jr90str("AngleOfDisplacement")) OR (jsw90N261541 = jr90str("IsTotalForceAngleAround")) THEN
                l90vx := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90vy := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90angle := jif90N271133();
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90equals9019090hT9090cString(jr90str("AngleOfDisplacement"), this.f90type) THEN
                    RETURN (Math9090s90abs9019090hD((GDInstruction9090u90n9019090hI(this.jself, 1) - (jif90N271371()))) < (GDInstruction9090u90n9019090hI(this.jself, 2) / jr90d(2.0D0)));
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN GDInstruction9090s90around9039090hDDD(l90angle, GDInstruction9090u90n9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2));
            ELSE
                RETURN GDInstruction9090u90matches9029090hDI(this.jself, GDInstructionOperands9090s90property9029090hOT(l90anyType, this.f90type), 1);
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
    RETURN FALSE;
END m90test9019090pO90rZ;
PROCEDURE GDInstruction9090s90around9039090pDDD*(l90angle: LONGREAL; l90target90j4: LONGREAL; l90tolerance90j1: LONGREAL): BOOLEAN;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (Math9090s90abs9019090hU(Math9090s90IEEEremainder9029090hDI((l90angle - l90target90j4), 360)) <= l90tolerance90j1);
    RETURN FALSE;
END GDInstruction9090s90around9039090pDDD;
PROCEDURE (VAR this: GDInstructionDesc) m90centerPosition9039090pIII90rI*(l90position90j1: INTEGER; l90size: INTEGER; l90op90j1: INTEGER): INTEGER;
  VAR
    l90center90j1: LONGREAL;
    l90value90j2: LONGREAL;
    jsw90N2719951: Object;
    jswcont90N2719951: BOOLEAN;
  PROCEDURE jif90N272168(): INTEGER;
  BEGIN
    IF (l90value90j2 = jr90d(0.0D0)) THEN RETURN l90position90j1 ELSE RETURN jr90d2i((((l90center90j1 / l90value90j2) - (jr90d(jr90d(l90size)) * 0.5D0)))) END;
  END jif90N272168;
BEGIN
        l90center90j1 := (jr90d(jr90d(l90position90j1)) + (jr90d(jr90d(l90size)) * 0.5D0));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90value90j2 := GDInstruction9090u90n9019090hI(this.jself, (l90op90j1 + 1));
        IF jr90exc # NIL THEN RETURN 0 END;
        jswcont90N2719951 := FALSE;
        jsw90N2719951 := GDInstruction9090u90p9019090hI(this.jself, l90op90j1);
        IF jr90exc # NIL THEN RETURN 0 END;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N2719951 = jr90str("+")) THEN
                RETURN (l90position90j1 + jr90d2i(l90value90j2));
            ELSIF (jsw90N2719951 = jr90str("-")) THEN
                RETURN (l90position90j1 - jr90d2i(l90value90j2));
            ELSIF (jsw90N2719951 = jr90str("*")) THEN
                RETURN jr90d2i((((l90center90j1 * l90value90j2) - (jr90d(jr90d(l90size)) * 0.5D0))));
            ELSIF (jsw90N2719951 = jr90str("/")) THEN
                RETURN jif90N272168();
            ELSE
                RETURN jr90d2i(((l90value90j2 - (jr90d(jr90d(l90size)) * 0.5D0))));
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            EXIT;
        END;
    RETURN 0;
END m90centerPosition9039090pIII90rI;
(*jparams GDInstruction__m_reflect_1__pO_rZ GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionDesc) m90reflect9019090pO90rZ*(l90factory: Object): BOOLEAN;
  VAR
    l90surface90j2: INTEGER;
    l90source: Object;
    l90copies90j1: Object;
    l90target: Object;
    l90x: INTEGER;
    l90y: INTEGER;
    l90mirror: Object;
BEGIN
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 5), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isEmpty9009090h9090cArrayList(this.f90selection) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90surface90j2 := jm90getYP9009090h9090cObject(jm90get9019090hI9090cArrayList(this.f90selection, 0));
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        this.f90selected := 0;
        LOOP
            IF ~((this.f90selected < jm90size9009090h9090cArrayList(this.f90selection))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90source := jm90get9019090hI9090cArrayList(this.f90selection, this.f90selected);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90source) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90containsKey9019090hO9090cWeakHashMap(jgetf90reflections9090cGDInstructionState(this.f90state), l90source)) THEN
                jm90put9029090hOO9090cWeakHashMap(jgetf90reflections9090cGDInstructionState(this.f90state), l90source, HashMap9090new9009090h());
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90copies90j1 := jm90get9019090hO9090cWeakHashMap(jgetf90reflections9090cGDInstructionState(this.f90state), l90source);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90target := GDInstruction9090u90p9019090hI(this.jself, 1);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90x := jm90getXP9009090h9090cGDGameLayer(l90source);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90y := ((((2 * l90surface90j2) - jm90getYP9009090h9090cGDGameLayer(l90source)) - jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90source))) + jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((~jm90containsKey9019090hT9090cHashMap(l90copies90j1, l90target)) OR jm90isDestroyed9009090h9090cObject(jm90get9019090hT9090cHashMap(l90copies90j1, l90target))) THEN
                jm90put9029090hTO9090cHashMap(l90copies90j1, l90target, jm90create9049090hOIIO9090cGDExtensionObjectList(l90factory, this.f90state, l90x, l90y, GDInstruction9090u90s9019090hI(this.jself, 7)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90mirror := jm90get9019090hT9090cHashMap(l90copies90j1, l90target);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 8)) OR jm90equals9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 8))) THEN
                jm90setDestroyed9019090hZ9090cGDGameLayer(l90mirror, TRUE);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90remove9019090hT9090cHashMap(l90copies90j1, l90target);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90setVisible9019090hZ9090cGDGameLayer(l90mirror, (jm90isVisible9009090h9090cGDGameLayer(l90source) & (jr90d(jr90d(l90y)) >= (jr90d(jr90d(jm90getYP9009090h9090cGDGameLayer(l90source))) + GDInstruction9090u90n9019090hI(this.jself, 9)))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90reflect9049090hOIII9090cGDGameLayer(l90mirror, l90source, l90x, l90y, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)));
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            this.f90selected := this.f90selected + 1;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90reflect9019090pO90rZ;
(*jparams GDInstruction__m_bounce_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90bounce9019090pO90rV*(l90layer: Object);
  VAR
    l90obstacles: Object;
    l90shift: JDoubleArray;
    l90horizontal: BOOLEAN;
    l90sign: INTEGER;
    l90value90j3: LONGINT;
    l90contact: JDoubleArray;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90obstacle: Object;
    jbrk90N2739946: BOOLEAN;
    jfi90N2739946: INTEGER;
    jfit90N2739946: Object;
  PROCEDURE ^ jif90N274252(): INTEGER;
  PROCEDURE ^ jif90N274262(): LONGREAL;
  PROCEDURE ^ jif90N276107(): INTEGER;
  PROCEDURE ^ jif90N2765299(): INTEGER;
  PROCEDURE jif90N274252(): INTEGER;
  BEGIN
    IF ((jif90N274262()) < jr90d(0.0D0)) THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N274252;
  PROCEDURE jif90N274262(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN l90shift.a[0] ELSE RETURN l90shift.a[1] END;
  END jif90N274262;
  PROCEDURE jif90N276107(): INTEGER;
  BEGIN
    IF ((l90y + jm90getY29009090h9090cGDGameLayer(l90layer)) < (jm90getYP9009090h9090cGDGameLayer(l90obstacle) + jm90getY29009090h9090cGDGameLayer(l90obstacle))) THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N276107;
  PROCEDURE jif90N2765299(): INTEGER;
  BEGIN
    IF ((l90x + jm90getX29009090h9090cGDGameLayer(l90layer)) < (jm90getXP9009090h9090cGDGameLayer(l90obstacle) + jm90getX29009090h9090cGDGameLayer(l90obstacle))) THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N2765299;
BEGIN
        l90obstacles := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90obstacles);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N2739946 := jm90iterator9009090h(l90obstacles);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N2739946 := 0;
        jbrk90N2739946 := FALSE;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N2739946) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90obstacle := jm90next9009090h9090cIterator(jfit90N2739946);
                IF jr90exc # NIL THEN RETURN END;
            IF ((l90obstacle = l90layer) OR jm90isDestroyed9009090h9090cGDGameLayer(l90obstacle)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90field9090cGDGameLayer(l90obstacle) # GDMarchingField9090sget90EMPTY()) THEN
                l90shift := jr90newDoubleArray(2);
                IF jr90exc # NIL THEN RETURN END;
                IF (~GDInstruction9090s90fieldContact9039090hOOAD(jgetf90field9090cGDGameLayer(l90obstacle), l90layer, l90shift)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90horizontal := (l90shift.a[0] # jr90d(0.0D0));
                IF jr90exc # NIL THEN RETURN END;
                l90sign := jif90N274252();
                IF jr90exc # NIL THEN RETURN END;
                IF l90horizontal THEN
                    l90value90j3 := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setint9019090hI9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)), (l90sign * jr90l2i(Math9090s90abs9019090hJ(l90value90j3))));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    l90value90j3 := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setint9019090hI9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)), (l90sign * jr90l2i(Math9090s90abs9019090hJ(l90value90j3))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                jm90reflect9039090hOZI9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90horizontal, l90sign);
                IF jr90exc # NIL THEN RETURN END;
                jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (jm90getXP9009090h9090cGDGameLayer(l90layer) + jr90d2i(l90shift.a[0])), (jm90getYP9009090h9090cGDGameLayer(l90layer) + jr90d2i(l90shift.a[1])), jm90getZP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90forceAngle9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jm90linearVelocityAngle9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
                jbrk90N2739946 := TRUE; EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (((jgetf90orbitSurface9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90obstacle)) & (jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) = 0)) & (jm90speed9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer) > jr90d(0.0D0))) & jm90equals9019090hT9090cString(this.f90type, jr90str("Bounce::Bounce::BounceOff"))) THEN
                l90contact := jr90newDoubleArray(3);
                IF jr90exc # NIL THEN RETURN END;
                IF (~GDInstruction9090s90orbitContact9039090hOOAD(jgetf90gdObject9090cGDGameLayer(l90obstacle), jgetf90gdObject9090cGDGameLayer(l90layer), l90contact)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90reflectNormal9039090hODD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90contact.a[0], l90contact.a[1]);
                IF jr90exc # NIL THEN RETURN END;
                jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (jm90getXP9009090h9090cGDGameLayer(l90layer) + jr90l2i(Math9090s90round9019090hD((l90contact.a[0] * l90contact.a[2])))), (jm90getYP9009090h9090cGDGameLayer(l90layer) + jr90l2i(Math9090s90round9019090hD((l90contact.a[1] * l90contact.a[2])))), jm90getZP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
                jbrk90N2739946 := TRUE; EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90dx := (Math9090s90min9029090hII(jm90getX29009090h9090cGDGameLayer(l90layer), jm90getX29009090h9090cGDGameLayer(l90obstacle)) - Math9090s90max9029090hII(jm90getXP9009090h9090cGDGameLayer(l90layer), jm90getXP9009090h9090cGDGameLayer(l90obstacle)));
            IF jr90exc # NIL THEN RETURN END;
            l90dy := (Math9090s90min9029090hII(jm90getY29009090h9090cGDGameLayer(l90layer), jm90getY29009090h9090cGDGameLayer(l90obstacle)) - Math9090s90max9029090hII(jm90getYP9009090h9090cGDGameLayer(l90layer), jm90getYP9009090h9090cGDGameLayer(l90obstacle)));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90dx < 0) OR (l90dy < 0)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90horizontal := (jm90endsWith9019090hT9090cString(this.f90type, jr90str("Horizontally")) OR (((~jm90endsWith9019090hT9090cString(this.f90type, jr90str("Vertically"))) & (l90dx < l90dy))));
            IF jr90exc # NIL THEN RETURN END;
            l90x := jm90getXP9009090h9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            l90y := jm90getYP9009090h9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            IF l90horizontal THEN
                l90sign := jif90N2765299();
                IF jr90exc # NIL THEN RETURN END;
                l90value90j3 := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                jm90setint9019090hI9090cBasicDecimal(jm90getVelocityXBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)), (l90sign * jr90l2i(Math9090s90abs9019090hJ(l90value90j3))));
                IF jr90exc # NIL THEN RETURN END;
                jm90reflect9039090hOZI9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, TRUE, l90sign);
                IF jr90exc # NIL THEN RETURN END;
                jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (l90x + (l90sign * ((l90dx + 1)))), l90y, jm90getZP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90sign := jif90N276107();
                IF jr90exc # NIL THEN RETURN END;
                l90value90j3 := jm90getUnscaled9009090h9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                jm90setint9019090hI9090cBasicDecimal(jm90getVelocityYBasicDecimalP9009090h9090cVelocityProperties(jm90getVelocityProperties9009090h9090cGDGameLayer(l90layer)), (l90sign * jr90l2i(Math9090s90abs9019090hJ(l90value90j3))));
                IF jr90exc # NIL THEN RETURN END;
                jm90reflect9039090hOZI9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, FALSE, l90sign);
                IF jr90exc # NIL THEN RETURN END;
                jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90x, (l90y + (l90sign * ((l90dy + 1)))), jm90getZP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
            END;
            jr90setget(jgetf90forceAngle9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jm90linearVelocityAngle9009090h9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
            IF jr90exc # NIL THEN RETURN END;
            jbrk90N2739946 := TRUE; EXIT;
                EXIT;
            END;
            IF jbrk90N2739946 THEN EXIT END;
        END;
END m90bounce9019090pO90rV;
PROCEDURE (VAR this: GDInstructionDesc) m90speedValue9029090pDI90rD*(l90current90j2: LONGREAL; l90operator: INTEGER): LONGREAL;
  VAR
    l90operand: LONGREAL;
    jsw90N277173: Object;
    jswcont90N277173: BOOLEAN;
  PROCEDURE jif90N277340(): LONGREAL;
  BEGIN
    IF (l90operand = jr90d(0.0D0)) THEN RETURN l90current90j2 ELSE RETURN (l90current90j2 / l90operand) END;
  END jif90N277340;
BEGIN
        l90operand := GDInstruction9090u90n9019090hI(this.jself, (l90operator + 1));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jswcont90N277173 := FALSE;
        jsw90N277173 := GDInstruction9090u90p9019090hI(this.jself, l90operator);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N277173 = jr90str("+")) THEN
                RETURN (l90current90j2 + l90operand);
            ELSIF (jsw90N277173 = jr90str("-")) THEN
                RETURN (l90current90j2 - l90operand);
            ELSIF (jsw90N277173 = jr90str("*")) THEN
                RETURN (l90current90j2 * l90operand);
            ELSIF (jsw90N277173 = jr90str("/")) THEN
                RETURN jif90N277340();
            ELSE
                RETURN l90operand;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            EXIT;
        END;
    RETURN 0.0D0;
END m90speedValue9029090pDI90rD;
(*jparams GDInstruction__m_spawn_3__pIAOO_rZ _,_,GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionDesc) m90spawn9039090pIAOO90rZ*(l90index: INTEGER; l90picked: JObjArray; l90target90j5: Object): BOOLEAN;
BEGIN
        this.f90spawnTarget.a[0] := l90target90j5;
        RETURN GDInstruction9090u90execute9029090hIAO(this.jself, l90index, l90picked);
    RETURN FALSE;
END m90spawn9039090pIAOO90rZ;
(*jparams GDInstruction__s_moveStackRange_5__pOIOII ArrayList,_,ArrayList,_,_*)
PROCEDURE GDInstruction9090s90moveStackRange9059090pOIOII*(l90destination90j1: Object; l90height: INTEGER; l90source90j5: Object; l90lower: INTEGER; l90upper: INTEGER);
  VAR
    l90first: INTEGER;
    l90last: INTEGER;
    l90position90j1: INTEGER;
    l90moved: Object;
  PROCEDURE jif90N2779930(): INTEGER;
  BEGIN
    IF (l90height < 0) THEN RETURN Math9090s90max9029090hII(0, (jm90size9009090h9090cArrayList(l90destination90j1) + l90height)) ELSE RETURN Math9090s90min9029090hII(l90height, jm90size9009090h9090cArrayList(l90destination90j1)) END;
  END jif90N2779930;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90first := Math9090s90max9029090hII(0, l90lower);
        IF jr90exc # NIL THEN RETURN END;
        l90last := Math9090s90min9029090hII(l90upper, (jm90size9009090h9090cArrayList(l90source90j5) - 1));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90first > l90last) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90position90j1 := jif90N2779930();
        IF jr90exc # NIL THEN RETURN END;
        l90moved := ArrayList9090new9019090hU(jm90subList9029090hII9090cArrayList(l90source90j5, l90first, (l90last + 1)));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h(jm90subList9029090hII9090cArrayList(l90source90j5, l90first, (l90last + 1)));
        IF jr90exc # NIL THEN RETURN END;
        jm90addAll9029090hIO9090cArrayList(l90destination90j1, Math9090s90min9029090hII(l90position90j1, jm90size9009090h9090cArrayList(l90destination90j1)), l90moved);
        IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090s90moveStackRange9059090pOIOII;
(*jparams GDInstruction__m_change_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionDesc) m90change9019090pO90rV*(l90layer: Object);
  VAR
    l90surface90j3: Object;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90start: BOOLEAN;
    l90priorX: LONGREAL;
    l90priorY: LONGREAL;
    l90centerX90j1: LONGREAL;
    l90centerY90j1: LONGREAL;
    l90kind: Object;
    l90flash: Object;
    l90opacity: BOOLEAN;
    l90priorId: INTEGER;
    l90playerId: INTEGER;
    l90sources: Object;
    l90height: INTEGER;
    l90lower: INTEGER;
    l90upper: INTEGER;
    l90source: Object;
    l90additions: Object;
    l90stack: Object;
    l90addition: Object;
    l90removals: Object;
    l90cards: Object;
    l90otherIndex: INTEGER;
    l90card: Object;
    l90i: INTEGER;
    l90owner90j3: Object;
    l90legacyFlip: BOOLEAN;
    l90flip: BOOLEAN;
    l90fields90j1: Object;
    l90operation: Object;
    l90field90j3: Object;
    l90path90j2: Object;
    l90cursorX: LONGREAL;
    l90cursorY: LONGREAL;
    l90diskX: LONGREAL;
    l90diskY: LONGREAL;
    l90cellWidth: LONGREAL;
    l90cellHeight: LONGREAL;
    l90offsetX: LONGREAL;
    l90offsetY: LONGREAL;
    l90x: INTEGER;
    l90y: INTEGER;
    l90outline: Object;
    l90outlines: Object;
    l90rectangles: Object;
    l90ox: INTEGER;
    l90oy: INTEGER;
    l90absolute: BOOLEAN;
    l90shiftX: INTEGER;
    l90shiftY: INTEGER;
    l90painter90j1: Object;
    l90drawing: Object;
    l90originX90j1: INTEGER;
    l90originY90j1: INTEGER;
    l90circle: BOOLEAN;
    l90rgb: Object;
    l90jointId: INTEGER;
    l90partners: Object;
    l90output90j1: Object;
    l90handle: INTEGER;
    l90joint: INTEGER;
    l90physics: Object;
    l90velocityX: BOOLEAN;
    l90v: LONGREAL;
    l90radians: LONGREAL;
    l90velocity: LONGREAL;
    l90forceAngleRadians: LONGREAL;
    l90magnitude: LONGREAL;
    l90enabled: BOOLEAN;
    l90id90j1: INTEGER;
    l90speedSetting: BOOLEAN;
    l90motionSetting: LONGREAL;
    l90duration: REAL;
    l90animationOperand: INTEGER;
    l90oldAnimation: INTEGER;
    l90change: INTEGER;
    l90nextAnimation: INTEGER;
    l90nameIndex: INTEGER;
    l90jumpPainters: Object;
    l90jumpPainter: Object;
    l90destination90j3: Object;
    l90anyType: Object;
    l90offset90j1: INTEGER;
    l90logical: INTEGER;
    l90nextX: INTEGER;
    l90nextY: INTEGER;
    l90horizontal: BOOLEAN;
    l90current90j3: INTEGER;
    l90operand: LONGREAL;
    l90result90j5: INTEGER;
    l90field90j1: Object;
    l90number: LONGREAL;
    l90priorNumber: LONGREAL;
    l90updated: LONGREAL;
    l90scaleValue: REAL;
    l90starPath: Object;
    l90stars: Object;
    l90operandZ: LONGREAL;
    l90hitArgs: JObjArray;
    l90healthArgs: JObjArray;
    l90centers: Object;
    l90pivot: Object;
    l90radius: LONGREAL;
    l90bearing: LONGREAL;
    l90magnets: Object;
    l90magnet: Object;
    l90magneticX: LONGREAL;
    l90magneticY: LONGREAL;
    l90separation: LONGREAL;
    l90speed: LONGREAL;
    l90destinations: Object;
    l90target90j6: Object;
    l90heading: LONGREAL;
    l90forceX: LONGREAL;
    l90forceY: LONGREAL;
    l90walking: BOOLEAN;
    l90navigating: BOOLEAN;
    l90fromAngle: LONGREAL;
    l90angleDistance: LONGREAL;
    l90turnLimit: LONGREAL;
    l90barriers: Object;
    l90barrier: Object;
    l90aimX: LONGREAL;
    l90aimY: LONGREAL;
    l90targetHeading: LONGREAL;
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
    l90destination90j4: LONGREAL;
    l90limit: LONGREAL;
    l90rotation: LONGREAL;
    l90angle: LONGREAL;
    l90setting: Object;
    l90inputValue: LONGREAL;
    l90maximum: LONGREAL;
    l90tint: INTEGER;
    l90changeWidth: BOOLEAN;
    l90dimension: INTEGER;
    l90operatorIndex: INTEGER;
    l90value90j2: LONGREAL;
    l90opacity90j1: LONGREAL;
    l90scale90j1: REAL;
    l90delta: LONGREAL;
    l90previous90j1: INTEGER;
    l90prefix: Object;
    l90milliseconds: LONGREAL;
    l90bases: Object;
    l90base: Object;
    l90candidate: Object;
    l90effect: Object;
    l90effects: Object;
    jfi90N281378: INTEGER;
    jfit90N281378: Object;
    jfi90N281845: INTEGER;
    jfit90N281845: Object;
    jfi90N2844599: INTEGER;
    jfit90N2844599: Object;
    jfi90N285134: INTEGER;
    jfit90N285134: Object;
    jfi90N302817: INTEGER;
    jfit90N302817: Object;
    jfi90N318216: INTEGER;
    jfit90N318216: Object;
    jfi90N3251998: INTEGER;
    jfit90N3251998: Object;
    jsw90N278578: Object;
    jswcont90N278578: BOOLEAN;
    jsw90N280478: Object;
    jswcont90N280478: BOOLEAN;
    jsw90N301330: Object;
    jswcont90N301330: BOOLEAN;
    jsw90N304751: Object;
    jswcont90N304751: BOOLEAN;
    jsw90N306330: Object;
    jswcont90N306330: BOOLEAN;
    jsw90N323007: Object;
    jswcont90N323007: BOOLEAN;
  PROCEDURE ^ jif90N2789950(): LONGREAL;
  PROCEDURE ^ jif90N2799018(): LONGREAL;
  PROCEDURE ^ jif90N280136(): INTEGER;
  PROCEDURE ^ jif90N280158(): Object;
  PROCEDURE ^ jif90N280268(): LONGREAL;
  PROCEDURE ^ jif90N280302(): Object;
  PROCEDURE ^ jif90N280607(): INTEGER;
  PROCEDURE ^ jif90N283445(): INTEGER;
  PROCEDURE ^ jif90N283764(): INTEGER;
  PROCEDURE ^ jif90N283881(): INTEGER;
  PROCEDURE ^ jif90N284815(): LONGREAL;
  PROCEDURE ^ jif90N288157(): INTEGER;
  PROCEDURE ^ jif90N288227(): INTEGER;
  PROCEDURE ^ jif90N2886199(): INTEGER;
  PROCEDURE ^ jif90N288681(): INTEGER;
  PROCEDURE ^ jif90N28996699(): INTEGER;
  PROCEDURE ^ jif90N28997399(): INTEGER;
  PROCEDURE ^ jif90N289999991(): INTEGER;
  PROCEDURE ^ jif90N2990065(): INTEGER;
  PROCEDURE ^ jif90N2990171(): INTEGER;
  PROCEDURE ^ jif90N2990308(): INTEGER;
  PROCEDURE ^ jif90N2990661(): INTEGER;
  PROCEDURE ^ jif90N2991185(): LONGREAL;
  PROCEDURE ^ jif90N2991237(): LONGREAL;
  PROCEDURE ^ jif90N29912899(): LONGREAL;
  PROCEDURE ^ jif90N2992577(): LONGREAL;
  PROCEDURE ^ jif90N2992628(): LONGREAL;
  PROCEDURE ^ jif90N2998052(): INTEGER;
  PROCEDURE ^ jif90N2998418(): INTEGER;
  PROCEDURE ^ jif90N29999000(): INTEGER;
  PROCEDURE ^ jif90N29999778(): INTEGER;
  PROCEDURE ^ jif90N299999912(): INTEGER;
  PROCEDURE ^ jif90N2999999993(): INTEGER;
  PROCEDURE ^ jif90N300568(): INTEGER;
  PROCEDURE ^ jif90N3009927(): INTEGER;
  PROCEDURE ^ jif90N301777(): INTEGER;
  PROCEDURE ^ jif90N302046(): Object;
  PROCEDURE ^ jif90N304121(): INTEGER;
  PROCEDURE ^ jif90N304255(): INTEGER;
  PROCEDURE ^ jif90N304601(): INTEGER;
  PROCEDURE ^ jif90N3059952(): Object;
  PROCEDURE ^ jif90N306121(): LONGREAL;
  PROCEDURE ^ jif90N308737(): INTEGER;
  PROCEDURE ^ jif90N3089965(): INTEGER;
  PROCEDURE ^ jif90N3099750(): LONGREAL;
  PROCEDURE ^ jif90N3099786(): LONGREAL;
  PROCEDURE ^ jif90N315304(): LONGREAL;
  PROCEDURE ^ jif90N317624(): LONGREAL;
  PROCEDURE ^ jif90N3199470(): LONGREAL;
  PROCEDURE ^ jif90N31998699(): Object;
  PROCEDURE ^ jif90N321538(): Object;
  PROCEDURE ^ jif90N3219971(): INTEGER;
  PROCEDURE ^ jif90N322365(): INTEGER;
  PROCEDURE ^ jif90N322480(): INTEGER;
  PROCEDURE ^ jif90N322524(): INTEGER;
  PROCEDURE ^ jif90N322866(): INTEGER;
  PROCEDURE ^ jif90N323282(): LONGREAL;
  PROCEDURE ^ jif90N324074(): LONGREAL;
  PROCEDURE ^ jif90N324110(): LONGREAL;
  PROCEDURE ^ jif90N324326(): Object;
  PROCEDURE ^ jif90N324745(): INTEGER;
  PROCEDURE ^ jif90N326320(): Object;
  PROCEDURE jif90N2789950(): LONGREAL;
  BEGIN
    IF l90start THEN RETURN l90x90j1 ELSE RETURN GDInstruction9090u90n9019090hI(this.jself, 1) END;
  END jif90N2789950;
  PROCEDURE jif90N2799018(): LONGREAL;
  BEGIN
    IF l90start THEN RETURN l90y90j1 ELSE RETURN GDInstruction9090u90n9019090hI(this.jself, 2) END;
  END jif90N2799018;
  PROCEDURE jif90N280136(): INTEGER;
  BEGIN
    IF l90opacity THEN RETURN 3 ELSE RETURN 2 END;
  END jif90N280136;
  PROCEDURE jif90N280158(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(l90kind, jr90str("FlashColor")) THEN RETURN jm90createTint9019090hI9090cGDUtil(this.f90util, GDInstruction9090s90tintColor9019090hO(GDInstruction9090u90s9019090hI(this.jself, 3))) ELSE RETURN jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N280158;
  PROCEDURE jif90N280268(): LONGREAL;
  BEGIN
    IF l90opacity THEN RETURN GDInstruction9090u90n9019090hI(this.jself, 4) ELSE RETURN 0 END;
  END jif90N280268;
  PROCEDURE jif90N280302(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(l90kind, jr90str("FlashEffect")) THEN RETURN GDInstruction9090u90s9019090hI(this.jself, 3) ELSE RETURN jr90str("") END;
  END jif90N280302;
  PROCEDURE jif90N280607(): INTEGER;
  BEGIN
    IF (jr90alen(jgetf90gamepadTester9090cGDGameLayer(l90layer)) = 0) THEN RETURN 1 ELSE RETURN jgetf90player9090cGDGamepadTester(jr90elemObjArray(jgetf90gamepadTester9090cGDGameLayer(l90layer), 0)) END;
  END jif90N280607;
  PROCEDURE jif90N283445(): INTEGER;
  BEGIN
    IF l90legacyFlip THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N283445;
  PROCEDURE jif90N283764(): INTEGER;
  BEGIN
    IF l90flip THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N283764;
  PROCEDURE jif90N283881(): INTEGER;
  BEGIN
    IF l90flip THEN RETURN (-1) ELSE RETURN 1 END;
  END jif90N283881;
  PROCEDURE jif90N284815(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 6)) THEN RETURN 0 ELSE RETURN GDInstruction9090u90n9019090hI(this.jself, 6) END;
  END jif90N284815;
  PROCEDURE jif90N288157(): INTEGER;
  BEGIN
    IF jgetf90absolute9090cGDPrimitiveDrawing(l90rectangles) THEN RETURN jm90getXP9009090h9090cGDGameLayer(l90layer) ELSE RETURN 0 END;
  END jif90N288157;
  PROCEDURE jif90N288227(): INTEGER;
  BEGIN
    IF jgetf90absolute9090cGDPrimitiveDrawing(l90rectangles) THEN RETURN jm90getYP9009090h9090cGDGameLayer(l90layer) ELSE RETURN 0 END;
  END jif90N288227;
  PROCEDURE jif90N2886199(): INTEGER;
  BEGIN
    IF l90absolute THEN RETURN jm90getXP9009090h9090cGDGameLayer(l90layer) ELSE RETURN 0 END;
  END jif90N2886199;
  PROCEDURE jif90N288681(): INTEGER;
  BEGIN
    IF l90absolute THEN RETURN jm90getYP9009090h9090cGDGameLayer(l90layer) ELSE RETURN 0 END;
  END jif90N288681;
  PROCEDURE jif90N28996699(): INTEGER;
  BEGIN
    IF jgetf90absolute9090cGDPrimitiveDrawing(l90drawing) THEN RETURN jm90getXP9009090h9090cGDGameLayer(l90layer) ELSE RETURN 0 END;
  END jif90N28996699;
  PROCEDURE jif90N28997399(): INTEGER;
  BEGIN
    IF jgetf90absolute9090cGDPrimitiveDrawing(l90drawing) THEN RETURN jm90getYP9009090h9090cGDGameLayer(l90layer) ELSE RETURN 0 END;
  END jif90N28997399;
  PROCEDURE jif90N289999991(): INTEGER;
  BEGIN
    IF l90circle THEN RETURN 0 ELSE RETURN (jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, 3))) - l90originX90j1) END;
  END jif90N289999991;
  PROCEDURE jif90N2990065(): INTEGER;
  BEGIN
    IF l90circle THEN RETURN 0 ELSE RETURN (jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, 4))) - l90originY90j1) END;
  END jif90N2990065;
  PROCEDURE jif90N2990171(): INTEGER;
  BEGIN
    IF l90circle THEN RETURN 3 ELSE RETURN 5 END;
  END jif90N2990171;
  PROCEDURE jif90N2990308(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str(";;"), l90rgb) THEN RETURN 0 ELSE RETURN GDRichText9090s90rgb9019090hT(l90rgb) END;
  END jif90N2990308;
  PROCEDURE jif90N2990661(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("Physics2::AddMotorJoint"), this.f90type) THEN RETURN 2 ELSE RETURN 4 END;
  END jif90N2990661;
  PROCEDURE jif90N2991185(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 4)) THEN RETURN 500 ELSE RETURN GDInstruction9090u90n9019090hI(this.jself, 4) END;
  END jif90N2991185;
  PROCEDURE jif90N2991237(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 5)) THEN RETURN 10 ELSE RETURN GDInstruction9090u90n9019090hI(this.jself, 5) END;
  END jif90N2991237;
  PROCEDURE jif90N29912899(): LONGREAL;
  BEGIN
    IF jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 6)) THEN RETURN 1 ELSE RETURN GDInstruction9090u90n9019090hI(this.jself, 6) END;
  END jif90N29912899;
  PROCEDURE jif90N2992577(): LONGREAL;
  BEGIN
    IF l90velocityX THEN RETURN l90v ELSE RETURN jm90velocity9029090hOZ9090cGDPhysicsWorld(l90physics, l90layer, TRUE) END;
  END jif90N2992577;
  PROCEDURE jif90N2992628(): LONGREAL;
  BEGIN
    IF l90velocityX THEN RETURN jm90velocity9029090hOZ9090cGDPhysicsWorld(l90physics, l90layer, FALSE) ELSE RETURN l90v END;
  END jif90N2992628;
  PROCEDURE jif90N2998052(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("Tween2")) THEN RETURN 1000 ELSE RETURN 1 END;
  END jif90N2998052;
  PROCEDURE jif90N2998418(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("Tween2")) THEN RETURN 1000 ELSE RETURN 1 END;
  END jif90N2998418;
  PROCEDURE jif90N29999000(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("Tween2")) THEN RETURN 1000 ELSE RETURN 1 END;
  END jif90N29999000;
  PROCEDURE jif90N29999778(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("SetCenterY")) THEN RETURN jm90getXP9009090h9090cGDGameLayer(l90layer) ELSE RETURN GDInstruction9090u90centerPosition9039090hIII(this.jself, jm90getXP9009090h9090cGDGameLayer(l90layer), jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 1) END;
  END jif90N29999778;
  PROCEDURE jif90N299999912(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("SetCenterX")) THEN RETURN jm90getYP9009090h9090cGDGameLayer(l90layer) ELSE RETURN GDInstruction9090u90centerPosition9039090hIII(this.jself, jm90getYP9009090h9090cGDGameLayer(l90layer), jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jif90N2999999993()) END;
  END jif90N299999912;
  PROCEDURE jif90N2999999993(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("SetCenter")) THEN RETURN 3 ELSE RETURN 1 END;
  END jif90N2999999993;
  PROCEDURE jif90N300568(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("ChangeAnimationSpeedScale"), this.f90type) THEN RETURN 1 ELSE RETURN 2 END;
  END jif90N300568;
  PROCEDURE jif90N3009927(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("ChangeAnimation"), this.f90type) THEN RETURN 2 ELSE RETURN 3 END;
  END jif90N3009927;
  PROCEDURE jif90N301777(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("SetAnimationName")) THEN RETURN 1 ELSE RETURN 3 END;
  END jif90N301777;
  PROCEDURE jif90N302046(): Object;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN jr90concat(jm90Text9009090h9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 2)) ELSE RETURN GDInstruction9090u90s9019090hI(this.jself, 2) END;
  END jif90N302046;
  PROCEDURE jif90N304121(): INTEGER;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("*"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN 1 END;
  END jif90N304121;
  PROCEDURE jif90N304255(): INTEGER;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("*"), GDInstruction9090u90p9019090hI(this.jself, 3)) THEN RETURN jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN 1 END;
  END jif90N304255;
  PROCEDURE jif90N304601(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N304601;
  PROCEDURE jif90N3059952(): Object;
  BEGIN
    IF jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 1), jr90str("[")) THEN RETURN GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1)) ELSE RETURN GDInstruction9090u90p9019090hI(this.jself, 1) END;
  END jif90N3059952;
  PROCEDURE jif90N306121(): LONGREAL;
  BEGIN
    IF (jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 2)) OR (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90field90j1))) THEN RETURN 0 ELSE RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90field90j1)))) END;
  END jif90N306121;
  PROCEDURE jif90N308737(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeScaleHeight")) THEN RETURN 1 ELSE RETURN 2 END;
  END jif90N308737;
  PROCEDURE jif90N3089965(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("ChangeScaleWidth")) THEN RETURN 1 ELSE RETURN 2 END;
  END jif90N3089965;
  PROCEDURE jif90N3099750(): LONGREAL;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN (jr90d(jr90d(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) + l90operandZ) ELSE RETURN jif90N3099786() END;
  END jif90N3099750;
  PROCEDURE jif90N3099786(): LONGREAL;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("-"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN (jr90d(jr90d(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) - l90operandZ) ELSE RETURN l90operandZ END;
  END jif90N3099786;
  PROCEDURE jif90N315304(): LONGREAL;
  BEGIN
    IF jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 1), jr90str("LinearVelocityAngle(")) THEN RETURN jm90linearVelocityAngle9009090h9090cGDGameLayer(l90layer) ELSE RETURN GDInstruction9090u90n9019090hI(this.jself, 1) END;
  END jif90N315304;
  PROCEDURE jif90N317624(): LONGREAL;
  BEGIN
    IF (GDInstruction9090u90n9019090hI(this.jself, 2) = jr90d(0.0D0)) THEN RETURN 180 ELSE RETURN (Math9090s90abs9019090hD(GDInstruction9090u90n9019090hI(this.jself, 2)) * jm90TimeDelta9009090h9090cGDUtil(this.f90util)) END;
  END jif90N317624;
  PROCEDURE jif90N3199470(): LONGREAL;
  BEGIN
    IF (l90speed = jr90d(0.0D0)) THEN RETURN 180 ELSE RETURN (l90speed * jm90TimeDelta9009090h9090cGDUtil(this.f90util)) END;
  END jif90N3199470;
  PROCEDURE jif90N31998699(): Object;
  BEGIN
    IF ((jr90alen(this.f90parameters) > 2) & (~jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 2)))) THEN RETURN GDInstruction9090u90p9019090hI(this.jself, 2) ELSE RETURN GDInstruction9090u90p9019090hI(this.jself, 1) END;
  END jif90N31998699;
  PROCEDURE jif90N321538(): Object;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN jm90text9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer)) ELSE RETURN jr90str("") END;
  END jif90N321538;
  PROCEDURE jif90N3219971(): INTEGER;
  BEGIN
    IF jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 1), jr90str("RandomColor::")) THEN RETURN (jr90borI((-16777216), jm90Random9019090hI9090cGDUtil(this.f90util, 16777215))) ELSE RETURN GDInstruction9090s90tintColor9019090hO(GDInstruction9090u90s9019090hI(this.jself, 1)) END;
  END jif90N3219971;
  PROCEDURE jif90N322365(): INTEGER;
  BEGIN
    IF l90changeWidth THEN RETURN jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N322365;
  PROCEDURE jif90N322480(): INTEGER;
  BEGIN
    IF l90changeWidth THEN RETURN l90dimension ELSE RETURN jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) END;
  END jif90N322480;
  PROCEDURE jif90N322524(): INTEGER;
  BEGIN
    IF l90changeWidth THEN RETURN jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN l90dimension END;
  END jif90N322524;
  PROCEDURE jif90N322866(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("OpacityCapability::OpacityBehavior::SetValue")) THEN RETURN 2 ELSE RETURN 1 END;
  END jif90N322866;
  PROCEDURE jif90N323282(): LONGREAL;
  BEGIN
    IF (l90value90j2 = jr90d(0.0D0)) THEN RETURN jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) ELSE RETURN (jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) / l90value90j2) END;
  END jif90N323282;
  PROCEDURE jif90N324074(): LONGREAL;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN (jr90d(jr90d(l90previous90j1)) + l90delta) ELSE RETURN jif90N324110() END;
  END jif90N324074;
  PROCEDURE jif90N324110(): LONGREAL;
  BEGIN
    IF jm90equals9019090hO9090cString(jr90str("-"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN RETURN (jr90d(jr90d(l90previous90j1)) - l90delta) ELSE RETURN l90delta END;
  END jif90N324110;
  PROCEDURE jif90N324326(): Object;
  BEGIN
    IF (jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 2)) & jm90has9029090hOO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1))) THEN RETURN jm90toString9009090h9090cObject(jm90get9029090hOO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1))) ELSE RETURN jr90str("") END;
  END jif90N324326;
  PROCEDURE jif90N324745(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("DraggingS")) THEN RETURN 1000 ELSE RETURN 1 END;
  END jif90N324745;
  PROCEDURE jif90N326320(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90type, jr90str("SetEffectDoubleParameter")) THEN RETURN Double9090s90toString9019090hD(GDInstruction9090u90n9019090hI(this.jself, 3)) ELSE RETURN GDInstruction9090u90s9019090hI(this.jself, 3) END;
  END jif90N326320;
BEGIN
        IF ((jgetf90strokeSurface9090cGDGameLayer(l90layer) # GDStrokeSurface9090sget90EMPTY()) & jm90startsWith9019090hT9090cString(this.f90type, jr90str("PrimitiveDrawing::"))) THEN
            l90surface90j3 := jgetf90strokeSurface9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            jswcont90N278578 := FALSE;
            jsw90N278578 := this.f90type;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N278578 = jr90str("PrimitiveDrawing::Drawer::ClearShapes")) THEN
                    jm90clear9009090h9090cGDStrokeSurface(l90surface90j3);
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N278578 = jr90str("PrimitiveDrawing::OutlineColor")) OR (jsw90N278578 = jr90str("PrimitiveDrawing::FillColor")) THEN
                    jm90setColor9019090hI9090cGDStrokeSurface(l90surface90j3, GDRichText9090s90rgb9019090hO(GDInstruction9090u90s9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSIF (jsw90N278578 = jr90str("PrimitiveDrawing::LineV2")) THEN
                    IF TRUE THEN
                        l90x90j1 := GDInstruction9090u90n9019090hI(this.jself, 3);
                        IF jr90exc # NIL THEN RETURN END;
                        l90y90j1 := GDInstruction9090u90n9019090hI(this.jself, 4);
                        IF jr90exc # NIL THEN RETURN END;
                        l90start := ((jm90width9009090h9090cGDStrokeSurface(l90surface90j3) = 0) & (jm90pressNumber9009090h9090cGDInstructionState(this.f90state) > 0));
                        IF jr90exc # NIL THEN RETURN END;
                        l90priorX := jif90N2789950();
                        IF jr90exc # NIL THEN RETURN END;
                        l90priorY := jif90N2799018();
                        IF jr90exc # NIL THEN RETURN END;
                        jm90stroke9059090hDDDDD9090cGDStrokeSurface(l90surface90j3, (l90priorX - jr90d(jr90d(jm90getXP9009090h9090cGDGameLayer(l90layer)))), (l90priorY - jr90d(jr90d(jm90getYP9009090h9090cGDGameLayer(l90layer)))), (l90x90j1 - jr90d(jr90d(jm90getXP9009090h9090cGDGameLayer(l90layer)))), (l90y90j1 - jr90d(jr90d(jm90getYP9009090h9090cGDGameLayer(l90layer)))), GDInstruction9090u90n9019090hI(this.jself, 5));
                        IF jr90exc # NIL THEN RETURN END;
                        RETURN;
                    END;
                ELSIF (jsw90N278578 = jr90str("PrimitiveDrawing::Circle")) THEN
                    l90centerX90j1 := (GDInstruction9090u90n9019090hI(this.jself, 1) - jr90d(jr90d(jm90getXP9009090h9090cGDGameLayer(l90layer))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90centerY90j1 := (GDInstruction9090u90n9019090hI(this.jself, 2) - jr90d(jr90d(jm90getYP9009090h9090cGDGameLayer(l90layer))));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90stroke9059090hDDDDD9090cGDStrokeSurface(l90surface90j3, l90centerX90j1, l90centerY90j1, l90centerX90j1, l90centerY90j1, (jr90d(2.0D0) * GDInstruction9090u90n9019090hI(this.jself, 3)));
                    IF jr90exc # NIL THEN RETURN END;
                    RETURN;
                ELSE
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90fieldCellWidth > 0) & (jgetf90field9090cGDGameLayer(l90layer) = GDMarchingField9090sget90EMPTY())) THEN
            jm90initField9049090hIIII9090cGDGameLayer(l90layer, jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util), jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util), this.f90fieldCellWidth, this.f90fieldCellHeight);
            IF jr90exc # NIL THEN RETURN END;
            jm90setInterpolated9019090hZ9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFill9049090hIIII9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), 255, 255, 255, 255);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90startsWith9019090hT9090cString(this.f90type, jr90str("Flash::Flash")) THEN
            l90kind := jm90substring9029090hII9090cString(this.f90type, 7, jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")));
            IF jr90exc # NIL THEN RETURN END;
            l90flash := jm90flash9049090hOOTD9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1), l90kind, 0.1D0);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("::Stop")) THEN
                jm90stop9029090hOO9090cGDFlash(l90flash, l90layer, this.f90state);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90endsWith9019090hT9090cString(this.f90type, jr90str("::SetHalfPeriodTime")) THEN
                jm90period9019090hD9090cGDFlash(l90flash, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90period9009090h9090cGDFlash(l90flash), 2));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90endsWith9019090hT9090cString(this.f90type, jr90str("::Flash")) THEN
                l90opacity := jm90equals9019090hT9090cString(l90kind, jr90str("FlashOpacity"));
                IF jr90exc # NIL THEN RETURN END;
                jm90start9069090hOODODO9090cGDFlash(l90flash, l90layer, this.f90state, GDInstruction9090u90n9019090hI(this.jself, jif90N280136()), jif90N280158(), jif90N280268(), jif90N280302());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jswcont90N280478 := FALSE;
        jsw90N280478 := this.f90type;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N280478 = jr90str("PlayingCard::PlayingCard::SetCardId")) THEN
                GDInstruction9090u90setCardId9039090hOOD(this.jself, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("GamepadTester::GamepadTester::SetPlayerId")) THEN
                l90priorId := jif90N280607();
                IF jr90exc # NIL THEN RETURN END;
                l90playerId := jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, l90priorId, 1));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90gamepadTester9090cGDGameLayer(l90layer), jr90putObj(jr90newObjArray(1), 0, GDGamepadTester9090new9079090hOIAT2IIII(this.f90state, l90playerId, this.f90testerControls, this.f90testerWidth, this.f90testerHeight, this.f90testerSceneWidth, this.f90testerSceneHeight)));
                IF jr90exc # NIL THEN RETURN END;
                jm90setTextGeometry9029090hII9090cGDGameLayer(l90layer, this.f90testerWidth, this.f90testerHeight);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Player::PlayerBehavior::PutBomb")) THEN
                GDInstruction9090u90putBomb9019090hO(this.jself, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Player::PlayerBehavior::AllowToWalkOnBomb")) THEN
                GDInstruction9090u90bombContact9029090hOZ(this.jself, l90layer, TRUE);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Player::PlayerBehavior::SeparateFromBomb")) THEN
                GDInstruction9090u90bombContact9029090hOZ(this.jself, l90layer, FALSE);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectStack::ObjectStack::MoveInto")) THEN
                IF TRUE THEN
                    l90sources := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 3), l90sources);
                    IF jr90exc # NIL THEN RETURN END;
                    l90height := jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN END;
                    l90lower := jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 5));
                    IF jr90exc # NIL THEN RETURN END;
                    l90upper := jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 6));
                    IF jr90exc # NIL THEN RETURN END;
                    jfit90N281378 := jm90iterator9009090h(l90sources);
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N281378 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N281378) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90source := jm90next9009090h9090cIterator(jfit90N281378);
                        IF jr90exc # NIL THEN RETURN END;
                        GDInstruction9090s90moveStackRange9059090hOIOII(jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer), l90height, jm90stack9019090hO9090cGDInstructionState(this.f90state, l90source), l90lower, l90upper);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("ObjectStack::ObjectStack::AddOnTop")) THEN
                l90additions := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90additions);
                IF jr90exc # NIL THEN RETURN END;
                IF (this.f90newestStackMember & (jm90size9009090h9090cArrayList(l90additions) > 1)) THEN
                    jm90clear9009090h(jm90subList9029090hII9090cArrayList(l90additions, 0, (jm90size9009090h9090cArrayList(l90additions) - 1)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90stack := jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jfit90N281845 := jm90iterator9009090h(l90additions);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N281845 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N281845) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90addition := jm90next9009090h9090cIterator(jfit90N281845);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (~jm90contains9019090hO9090cArrayList(l90stack, l90addition)) THEN
                        jm90add9019090hO9090cArrayList(l90stack, l90addition);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectStack::ObjectStack::Remove")) THEN
                l90removals := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90removals);
                IF jr90exc # NIL THEN RETURN END;
                jm90removeAll9019090hO9090cArrayList(jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer), l90removals);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectStack::ObjectStack::Clear")) THEN
                jm90clear9009090h9090cArrayList(jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectStack::ObjectStack::Shuffle")) THEN
                IF TRUE THEN
                    l90cards := jm90stack9019090hO9090cGDInstructionState(this.f90state, l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := (jm90size9009090h9090cArrayList(l90cards) - 1);
                    IF jr90exc # NIL THEN RETURN END;
                    WHILE (l90i > 0) DO
                        IF jr90exc # NIL THEN RETURN END;
                        l90otherIndex := jr90d2i(((Math9090s90random9009090h() * jr90d(jr90d(((l90i + 1)))))));
                        IF jr90exc # NIL THEN RETURN END;
                        l90card := jm90get9019090hI9090cArrayList(l90cards, l90i);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90set9029090hIO9090cArrayList(l90cards, l90i, jm90get9019090hI9090cArrayList(l90cards, l90otherIndex));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90set9029090hIO9090cArrayList(l90cards, l90otherIndex, l90card);
                        IF jr90exc # NIL THEN RETURN END;
                        l90i := l90i - 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("ThreeDFlip::ThreeDFlip::Flip")) THEN
                jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), (-jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ThreeDFlip::ThreeDFlip::FlipToSecond")) THEN
                jm90flip9029090hOZ9090cGDInstructionState(this.f90state, l90layer, (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 2))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) THEN
                l90owner90j3 := jm90spawner9019090hO9090cGDInstructionState(this.f90state, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90capacity9090cGDObjectSpawner(l90owner90j3), jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90capacity9090cGDObjectSpawner(l90owner90j3), 2)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) THEN
                jr90setget(jgetf90period9090cGDObjectSpawner(jm90spawner9019090hO9090cGDInstructionState(this.f90state, l90layer)), Math9090s90max9029090hID(0, GDInstruction9090u90n9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectSpawner::ObjectSpawner::SpawnObject")) THEN
                jm90spawn9039090hOOO9090cGDObjectSpawner(jm90spawner9019090hO9090cGDInstructionState(this.f90state, l90layer), this.f90state, l90layer, this.f90spawnTarget.a[0]);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("FlipX")) THEN
                l90legacyFlip := ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 1))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), (Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) * jr90d2f(jr90d((jif90N283445())))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("FlippableCapability::FlippableBehavior::FlipX")) OR (jsw90N280478 = jr90str("FlippableCapability::FlippableBehavior::FlipY")) THEN
                l90flip := ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 2))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN END;
                IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("FlipY")) THEN
                    jr90setget(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), (Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) * jr90d2f(jr90d((jif90N283881())))));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), (Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) * jr90d2f(jr90d((jif90N283764())))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::ClearField")) THEN
                jm90clear9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::SetCellWidth")) THEN
                jm90setCellSize9029090hDD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), jm90cellHeight9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::SetCellHeight")) THEN
                jm90setCellSize9029090hDD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), jm90cellWidth9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)), GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::SetFillOutside")) THEN
                jm90setFillOutside9019090hZ9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90copySetting9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::SetThreshold")) THEN
                jm90setThreshold9019090hD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::MergeField")) THEN
                IF TRUE THEN
                    l90fields90j1 := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90fields90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    l90operation := GDInstruction9090u90s9019090hI(this.jself, 4);
                    IF jr90exc # NIL THEN RETURN END;
                    jfit90N2844599 := jm90iterator9009090h(l90fields90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N2844599 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N2844599) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90field90j3 := jm90next9009090h9090cIterator(jfit90N2844599);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90field90j3)) THEN
                            jm90merge9029090hOT9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), jgetf90field9090cGDGameLayer(l90field90j3), l90operation);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::TransformField")) THEN
                jm90transform9029090hDD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::FloodFrom")) OR (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom")) THEN
                jm90flood9069090hDDDDDU9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), jif90N284815(), jm90endsWith9019090hT9090cString(this.f90type, jr90str("::UpsidedownFloodFrom")));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Territory::Territory::Initialize")) THEN
                jm90initializeTerritory9019090hI9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), 19);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PathPainter::PathPainter::DrawPathOnField")) THEN
                IF TRUE THEN
                    IF (~jm90containsKey9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90fields90j1 := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90fields90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    jfit90N285134 := jm90iterator9009090h(l90fields90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N285134 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N285134) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90field90j3 := jm90next9009090h9090cIterator(jfit90N285134);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90field90j3)) THEN
                            jm90deposit9019090hO9090cObject(jm90get9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer), jgetf90field9090cGDGameLayer(l90field90j3));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("PathPainter::PathPainter::Abort")) OR (jsw90N280478 = jr90str("PathPainter::PathPainter::Reset")) THEN
                IF TRUE THEN
                    IF (~jm90containsKey9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90path90j2 := jm90get9019090hO9090cWeakHashMap(jgetf90fieldPaths9090cGDInstructionState(this.f90state), l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                    l90cursorX := GDInstruction9090u90number9019090hT(this.jself, jr90str("CursorX()"));
                    IF jr90exc # NIL THEN RETURN END;
                    l90cursorY := GDInstruction9090u90number9019090hT(this.jself, jr90str("CursorY()"));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90reset9039090hZDD9090cGDFieldPath(l90path90j2, (jm90endsWith9019090hT9090cString(this.f90type, jr90str("::Reset")) & jm90pointerDown9019090hT9090cGDInstructionState(this.f90state, jr90str("Left"))), l90cursorX, l90cursorY);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90display9039090hODD9090cGDFieldPath(l90path90j2, l90layer, l90cursorX, l90cursorY);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) THEN
                jm90setSwitch9029090hOZ9090cGDInstructionState(this.f90state, l90layer, (~jm90checked9019090hO9090cGDInstructionState(this.f90state, l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::ClampField")) THEN
                jm90clamp9029090hDD9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::SetGridValue")) THEN
                jm90setGridValue9039090hIID9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), GDInstruction9090u90n9019090hI(this.jself, 4));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::AddHill")) THEN
                jm90hill9079090hDDDDDDO9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6), GDInstruction9090u90n9019090hI(this.jself, 7), GDInstruction9090u90s9019090hI(this.jself, 8));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::AddLine")) THEN
                jm90stroke9079090hDDDDDDZ9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6), GDInstruction9090u90n9019090hI(this.jself, 7), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::AddDisk")) OR (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::MaskDisk")) THEN
                l90diskX := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN END;
                l90diskY := GDInstruction9090u90n9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN END;
                jm90stroke9089090hDDDDDDUZ9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), l90diskX, l90diskY, l90diskX, l90diskY, GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), jm90endsWith9019090hT9090cString(this.f90type, jr90str("MaskDisk")), (jm90endsWith9019090hT9090cString(this.f90type, jr90str("AddDisk")) & jm90equals9019090hO9090cString(jr90str("Addition"), GDInstruction9090u90s9019090hI(this.jself, 6))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::DrawField")) THEN
                jm90draw9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes")) THEN
                jm90updateHitboxes9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SnapToGrid::SnapObjectToVirtualGrid")) THEN
                IF TRUE THEN
                    l90cellWidth := GDInstruction9090u90n9019090hI(this.jself, 2);
                    IF jr90exc # NIL THEN RETURN END;
                    l90cellHeight := GDInstruction9090u90n9019090hI(this.jself, 3);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90cellWidth <= jr90d(0.0D0)) OR (l90cellHeight <= jr90d(0.0D0))) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90offsetX := GDInstruction9090u90n9019090hI(this.jself, 4);
                    IF jr90exc # NIL THEN RETURN END;
                    l90offsetY := GDInstruction9090u90n9019090hI(this.jself, 5);
                    IF jr90exc # NIL THEN RETURN END;
                    l90x := jr90l2i(Math9090s90round9019090hD(((l90cellWidth * Math9090s90floor9019090hD(((((jr90d(jr90d(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) - l90offsetX)) / l90cellWidth) + 0.5D0))) + l90offsetX)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90y := jr90l2i(Math9090s90round9019090hD(((l90cellHeight * Math9090s90floor9019090hD(((((jr90d(jr90d(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) - l90offsetY)) / l90cellHeight) + 0.5D0))) + l90offsetY)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90x, l90y, jm90getZP9009090h9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("PrimitiveDrawing::OutlineOpacity")) THEN
                IF jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer)) THEN
                    l90outline := jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90outlineOpacity9090cGDPrimitiveDrawing(l90outline), Math9090s90max9029090hII(0, Math9090s90min9029090hII(255, jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90outlineOpacity9090cGDPrimitiveDrawing(l90outline), 1)))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PrimitiveDrawing::OutlineSize")) THEN
                IF (this.f90drawingStyle & jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer))) THEN
                    l90outlines := jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90outlineSize9090cGDPrimitiveDrawing(l90outlines), Math9090s90max9029090hII(0, jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90outlineSize9090cGDPrimitiveDrawing(l90outlines), 1))));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90thickness9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer)), Math9090s90max9029090hII(0, jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90thickness9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer)), 1)))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PrimitiveDrawing::Rectangle")) THEN
                IF (this.f90drawingStyle & jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer))) THEN
                    l90rectangles := jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    l90ox := jif90N288157();
                    IF jr90exc # NIL THEN RETURN END;
                    l90oy := jif90N288227();
                    IF jr90exc # NIL THEN RETURN END;
                    jm90rectangle9049090hIIII9090cGDPrimitiveDrawing(l90rectangles, (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)) - l90ox), (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)) - l90oy), (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)) - l90ox), (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)) - l90oy));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90addViewControl9019090hO9090cGDInstructionState(this.f90state, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                l90absolute := (jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer)) & jgetf90absolute9090cGDPrimitiveDrawing((jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer)))));
                IF jr90exc # NIL THEN RETURN END;
                l90shiftX := jif90N2886199();
                IF jr90exc # NIL THEN RETURN END;
                l90shiftY := jif90N288681();
                IF jr90exc # NIL THEN RETURN END;
                jm90rectangle9059090hIIIII9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer), (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)) - l90shiftX), (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)) - l90shiftY), (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)) - l90shiftX), (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)) - l90shiftY), jgetf90outline9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PrimitiveDrawing::FillOpacity")) THEN
                IF (jgetf90field9090cGDGameLayer(l90layer) # GDMarchingField9090sget90EMPTY()) THEN
                    jm90setFillOpacity9019090hI9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jm90fillOpacity9009090h9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer)), 1)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer)) THEN
                    l90painter90j1 := jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90fillOpacity9090cGDPrimitiveDrawing(l90painter90j1), Math9090s90max9029090hII(0, Math9090s90min9029090hII(255, jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90fillOpacity9090cGDPrimitiveDrawing(l90painter90j1), 1)))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PrimitiveDrawing::OutlineColor")) OR (jsw90N280478 = jr90str("PrimitiveDrawing::FillColor")) OR (jsw90N280478 = jr90str("PrimitiveDrawing::LineV2")) OR (jsw90N280478 = jr90str("PrimitiveDrawing::Line")) OR (jsw90N280478 = jr90str("PrimitiveDrawing::Circle")) THEN
                IF ((jgetf90field9090cGDGameLayer(l90layer) # GDMarchingField9090sget90EMPTY()) & jm90equals9019090hT9090cString(this.f90type, jr90str("PrimitiveDrawing::FillColor"))) THEN
                    jm90setFillColor9019090hI9090cGDMarchingField(jgetf90field9090cGDGameLayer(l90layer), GDRichText9090s90rgb9019090hO(GDInstruction9090u90s9019090hI(this.jself, 1)));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer)) THEN
                    l90drawing := jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90endsWith9019090hT9090cString(this.f90type, jr90str("Color")) THEN
                        l90rgb := GDInstruction9090u90s9019090hI(this.jself, 1);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90color9029090hUI9090cGDPrimitiveDrawing(l90drawing, jm90endsWith9019090hT9090cString(this.f90type, jr90str("FillColor")), jif90N2990308());
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        l90originX90j1 := jif90N28996699();
                        IF jr90exc # NIL THEN RETURN END;
                        l90originY90j1 := jif90N28997399();
                        IF jr90exc # NIL THEN RETURN END;
                        l90circle := jm90endsWith9019090hT9090cString(this.f90type, jr90str("Circle"));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90draw9069090hZIIIII9090cGDPrimitiveDrawing(l90drawing, l90circle, (jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, 1))) - l90originX90j1), (jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, 2))) - l90originY90j1), jif90N289999991(), jif90N2990065(), jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, jif90N2990171()))));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::AddDistanceJoint")) OR (jsw90N280478 = jr90str("Physics2::AddRevoluteJointBetweenTwoBodies")) OR (jsw90N280478 = jr90str("Physics2::AddPrismaticJoint")) OR (jsw90N280478 = jr90str("Physics2::AddPulleyJoint")) OR (jsw90N280478 = jr90str("Physics2::AddGearJoint")) OR (jsw90N280478 = jr90str("Physics2::AddWheelJoint")) OR (jsw90N280478 = jr90str("Physics2::AddWeldJoint")) OR (jsw90N280478 = jr90str("Physics2::AddRopeJoint")) OR (jsw90N280478 = jr90str("Physics2::AddFrictionJoint")) OR (jsw90N280478 = jr90str("Physics2::AddMotorJoint")) THEN
                
                IF jm90equals9019090hT9090cString(jr90str("Physics2::AddGearJoint"), this.f90type) THEN
                    l90jointId := jm90gear9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), this.jself);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    l90partners := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, jif90N2990661()), l90partners);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90isEmpty9009090h9090cArrayList(l90partners) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90jointId := jm90connect9049090hTOOO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), this.f90type, l90layer, GDInstruction9090u90sourceLayer9019090hO(this.jself, l90partners), this.jself);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90output90j1 := GDInstruction9090u90p9019090hI(this.jself, (jr90alen(this.f90parameters) - 1));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90jointId > 0) & (~jm90isEmpty9009090h9090cString(l90output90j1))) THEN
                    jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, this.f90scene, l90output90j1, l90jointId);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::AddMouseJoint")) THEN
                l90handle := jm90mouse9069090hODDDDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), jif90N2991185(), jif90N2991237(), jif90N29912899());
                IF jr90exc # NIL THEN RETURN END;
                IF (~jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 7))) THEN
                    jm90set9039090hOOI9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 7), l90handle);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::AddRevoluteJoint")) THEN
                IF (~jm90ready9009090h9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state))) THEN
                    jm90afterSeconds9029090hIO9090cGDInstructionState(this.f90state, 0, GDInstruction9019090anew(this.jself));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90joint := jm90pivot90109090hODDZDDDZDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 4)), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6), GDInstruction9090u90n9019090hI(this.jself, 7), jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 8)), GDInstruction9090u90n9019090hI(this.jself, 9), GDInstruction9090u90n9019090hI(this.jself, 10));
                IF jr90exc # NIL THEN RETURN END;
                IF (~jm90isEmpty9009090h9090cString(GDInstruction9090u90p9019090hI(this.jself, 11))) THEN
                    jm90set9039090hOOI9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 11), l90joint);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::SetFixedRotation")) THEN
                jm90fixedRotation9029090hOZ9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::SetDynamic")) THEN
                jm90dynamic9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::SetStatic")) THEN
                jm90stationaryMode9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::LinearVelocityX")) OR (jsw90N280478 = jr90str("Physics2::LinearVelocityY")) THEN
                l90physics := jm90physics9009090h9090cGDInstructionState(this.f90state);
                IF jr90exc # NIL THEN RETURN END;
                l90velocityX := jm90endsWith9019090hT9090cString(this.f90type, jr90str("X"));
                IF jr90exc # NIL THEN RETURN END;
                l90v := GDInstruction9090u90speedValue9029090hDI(this.jself, jm90velocity9029090hOZ9090cGDPhysicsWorld(l90physics, l90layer, l90velocityX), 2);
                IF jr90exc # NIL THEN RETURN END;
                jm90velocity9039090hODD9090cGDPhysicsWorld(l90physics, l90layer, jif90N2992577(), jif90N2992628());
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::LinearVelocityAngle")) THEN
                l90radians := Math9090s90toRadians9019090hD(GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                l90velocity := GDInstruction9090u90n9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN END;
                jm90velocity9039090hODD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, (l90velocity * Math9090s90cos9019090hD(l90radians)), (l90velocity * Math9090s90sin9019090hD(l90radians)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::LinearDamping")) THEN
                jm90damping9029090hOD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90speedValue9029090hDI(this.jself, jm90damping9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::ApplyForce")) THEN
                jm90forceAt9059090hODDDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::ApplyPolarImpulse")) OR (jsw90N280478 = jr90str("Physics2::ApplyPolarForce")) THEN
                l90forceAngleRadians := Math9090s90toRadians9019090hD(GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                l90magnitude := GDInstruction9090u90n9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(this.f90type, jr90str("Physics2::ApplyPolarImpulse")) THEN
                    jm90impulseAt9059090hODDDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, (Math9090s90cos9019090hD(l90forceAngleRadians) * l90magnitude), (Math9090s90sin9019090hD(l90forceAngleRadians) * l90magnitude), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90forceAt9059090hODDDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, (Math9090s90cos9019090hD(l90forceAngleRadians) * l90magnitude), (Math9090s90sin9019090hD(l90forceAngleRadians) * l90magnitude), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::ApplyTorque")) THEN
                jm90torque9029090hOD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::ApplyImpulse")) THEN
                jm90impulseAt9059090hODDDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::ApplyImpulseTowardPosition")) THEN
                jm90impulseToward9069090hODDDDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Physics2::ApplyForceTowardPosition")) THEN
                jm90force9069090hODDDDD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), GDInstruction9090u90n9019090hI(this.jself, 6));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ActivateBehavior")) THEN
                l90enabled := ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 2))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hO9090cString(jr90str("PlatformerObject"), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN
                    jm90active9029090hOZ9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, l90enabled);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90enableBehavior9039090hOOZ9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1), l90enabled);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PanelSpriteButton::PanelSpriteButton::Activate")) THEN
                jm90enableBehavior9039090hOTZ9090cGDInstructionState(this.f90state, l90layer, jr90str("ButtonFSM"), ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 1))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) THEN
                jm90enableBehavior9039090hOTZ9090cGDInstructionState(this.f90state, l90layer, jr90str("Joystick"), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) THEN
                IF (jisa90SoftJoystickInterface(jgetf90gdObject9090cGDGameLayer(l90layer)) & (jm90startedTouches9009090h9090cGDInstructionState(this.f90state) > 0)) THEN
                    l90id90j1 := jm90startedId9019090hI9090cGDInstructionState(this.f90state, 0);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setId9019090hI9090cSoftJoystickInterface((jcast90SoftJoystickInterface(jgetf90gdObject9090cGDGameLayer(l90layer))), l90id90j1);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, l90id90j1, TRUE) - jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2)), (jm90touchCoordinate9029090hIZ9090cGDInstructionState(this.f90state, l90id90j1, FALSE) - jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2)), jm90getZP9009090h9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90enableBehavior9039090hOTZ9090cGDInstructionState(this.f90state, l90layer, jr90str("Joystick"), TRUE);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TileMap::SetAnimationSpeedScale")) THEN
                jr90setget(jgetf90speed9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90speed9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TileMap::SetDisplayMode")) THEN
                jr90setget(jgetf90mode9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TileMap::SetLayerIndex")) THEN
                jr90setget(jgetf90index9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90index9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), 1)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TileMap::SetTilemapJsonFile")) THEN
                jr90setget(jgetf90file9090cGDTiledScene(jgetf90tiledScene9090cGDGameLayer(l90layer)), GDInstruction9090u90p9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TopDownMovementBehavior::IgnoreDefaultControls")) THEN
                jm90ignoreDefaultControls9029090hOZ9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equalsIgnoreCase9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 2))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TopDownMovementBehavior::MaxSpeed")) OR (jsw90N280478 = jr90str("TopDownMovementBehavior::Deceleration")) THEN
                l90speedSetting := jm90endsWith9019090hT9090cString(this.f90type, jr90str("::MaxSpeed"));
                IF jr90exc # NIL THEN RETURN END;
                l90motionSetting := jm90setting9039090hOZD9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, l90speedSetting, this.f90initialMotionSetting);
                IF jr90exc # NIL THEN RETURN END;
                jm90configure9039090hOZD9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, l90speedSetting, GDInstruction9090u90adjusted9029090hDI(this.jself, l90motionSetting, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TopDownMovementBehavior::SimulateLeftKey")) THEN
                jm90control9029090hOT9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, jr90str("Left"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TopDownMovementBehavior::SimulateRightKey")) THEN
                jm90control9029090hOT9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, jr90str("Right"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TopDownMovementBehavior::SimulateUpKey")) THEN
                jm90control9029090hOT9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, jr90str("Up"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TopDownMovementBehavior::SimulateDownKey")) THEN
                jm90control9029090hOT9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, jr90str("Down"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TopDownMovementBehavior::SimulateControl")) THEN
                jm90control9029090hOO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AdvancedJump::HorizontalDash::SimulateDashKey")) THEN
                IF jm90enabled9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1)) THEN
                    jm90dash9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AdvancedJump::DiveDash::SimulateDiveKey")) THEN
                IF jm90enabled9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1)) THEN
                    jm90dive9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey")) THEN
                jm90control9029090hOT9090cGDHedgehogMotion(jgetf90hedgehog9090cGDInstructionState(this.f90state), l90layer, jr90str("Left"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("HedgehogPlatformer::HedgehogCharacter::SimulateRightKey")) THEN
                jm90control9029090hOT9090cGDHedgehogMotion(jgetf90hedgehog9090cGDInstructionState(this.f90state), l90layer, jr90str("Right"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey")) OR (jsw90N280478 = jr90str("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) THEN
                jm90control9029090hOT9090cGDHedgehogMotion(jgetf90hedgehog9090cGDInstructionState(this.f90state), l90layer, jr90str("Jump"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SimulateLeftKey")) THEN
                jm90control9029090hOT9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jr90str("Left"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SimulateRightKey")) THEN
                jm90control9029090hOT9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jr90str("Right"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SimulateUpKey")) THEN
                jm90control9029090hOT9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jr90str("Up"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SimulateDownKey")) THEN
                jm90control9029090hOT9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jr90str("Down"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SimulateLadderKey")) THEN
                jm90control9029090hOT9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jr90str("Ladder"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SimulateJumpKey")) THEN
                jm90control9029090hOT9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jr90str("Jump"));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::StopTween")) THEN
                jm90stop9039090hOOZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 3)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 3))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::TweenBehavior::AddObjectVariableTween3")) THEN
                jm90startVariable90999090hOOTODOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 3)), this.f90variables, GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90s9019090hI(this.jself, 5), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(((jr90d(1000.0D0) * GDInstruction9090u90n9019090hI(this.jself, 6)))), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 7)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 7))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::TweenBehavior::AddObjectOpacityTween3")) THEN
                jm90startOpacity9079090hOODOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90s9019090hI(this.jself, 5), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(((jr90d(1000.0D0) * GDInstruction9090u90n9019090hI(this.jself, 6)))), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 7)) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 7))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::TweenBehavior::AddObjectOpacityTween2")) OR (jsw90N280478 = jr90str("Tween::AddObjectOpacityTween")) THEN
                jm90startOpacity9079090hOODOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(((GDInstruction9090u90n9019090hI(this.jself, 5) * jr90d(jr90d((jif90N2998052())))))), ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 6)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 6))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 6))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::TweenBehavior::AddObjectScaleTween2")) OR (jsw90N280478 = jr90str("Tween::AddObjectScaleTween")) THEN
                jm90startScale9089090hOODDOJUZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90s9019090hI(this.jself, 5), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), Math9090s90round9019090hD((GDInstruction9090u90n9019090hI(this.jself, 6) * jr90d(jr90d((jif90N2998418()))))), ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 7)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 7))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 7))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::AddObjectAngleTween")) THEN
                jm90startAngle9079090hOODOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(GDInstruction9090u90n9019090hI(this.jself, 5)), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 6)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 6))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::TweenBehavior::AddObjectPositionTween2")) OR (jsw90N280478 = jr90str("Tween::AddObjectPositionTween")) THEN
                jm90startPosition9089090hOODDOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4), GDInstruction9090u90s9019090hI(this.jself, 5), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(((GDInstruction9090u90n9019090hI(this.jself, 6) * jr90d(jr90d((jif90N29999000())))))), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 7)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 7))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::TweenBehavior::AddObjectPositionXTween2")) OR (jsw90N280478 = jr90str("Tween::TweenBehavior::AddObjectPositionYTween2")) THEN
                jm90start9089090hOOUDOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), jm90endsWith9019090hT9090cString(this.f90type, jr90str("XTween2")), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(((GDInstruction9090u90n9019090hI(this.jself, 5) * jr90d(1000.0D0)))), ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 6)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 6))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 6))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Tween::AddObjectPositionXTween")) OR (jsw90N280478 = jr90str("Tween::AddObjectPositionYTween")) THEN
                jm90start9089090hOOUDOJJZ9090cGDPositionTweens(jgetf90tweens9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), jm90endsWith9019090hT9090cString(this.f90type, jr90str("XTween")), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), jm90sceneTime9009090h9090cGDInstructionState(this.f90state), jr90d2l(GDInstruction9090u90n9019090hI(this.jself, 5)), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 6)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 6))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SetCenter")) OR (jsw90N280478 = jr90str("SetCenterX")) OR (jsw90N280478 = jr90str("SetCenterY")) THEN
                l90x := jif90N29999778();
                IF jr90exc # NIL THEN RETURN END;
                l90y := jif90N299999912();
                IF jr90exc # NIL THEN RETURN END;
                jm90setPosition9039090hIII9090cGDGameLayer(l90layer, l90x, l90y, jm90getZP9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::MaxSpeed")) THEN
                jm90setMaximumSpeed9029090hOD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90speedValue9029090hDI(this.jself, jm90maximumSpeed9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SpineObject::SpineObject::SetAnimation")) THEN
                l90duration := jr90d2f(GDInstruction9090u90adjusted9029090hFI(this.jself, jgetf90animationMixingDuration9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 1));
                IF jr90exc # NIL THEN RETURN END;
                IF Float9090s90isFinite9019090hF(l90duration) THEN
                    jr90setget(jgetf90animationMixingDuration9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), Math9090s90max9029090hFF(0.0E0, l90duration));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ChangeAnimationSpeedScale")) OR (jsw90N280478 = jr90str("AnimatableCapability::AnimatableBehavior::SetSpeedScale")) THEN
                jr90setget(jgetf90timeScale9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2f(GDInstruction9090u90speedValue9029090hFI(this.jself, jgetf90timeScale9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jif90N300568())));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Show")) OR (jsw90N280478 = jr90str("Hide")) THEN
                jm90setVisible9019090hZ9090cGDGameLayer(l90layer, jm90equals9019090hT9090cString(this.f90type, jr90str("Show")));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PauseAnimation")) OR (jsw90N280478 = jr90str("AnimatableCapability::AnimatableBehavior::PauseAnimation")) THEN
                jm90pauseAnimation9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlayAnimation")) OR (jsw90N280478 = jr90str("AnimatableCapability::AnimatableBehavior::PlayAnimation")) THEN
                jr90setget(jgetf90animationPaused9090cGDGameLayer(l90layer), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ChangeSprite")) THEN
                jm90changeFrame9019090hI9090cGDGameLayer(l90layer, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ChangeAnimation")) OR (jsw90N280478 = jr90str("AnimatableCapability::AnimatableBehavior::SetIndex")) THEN
                l90animationOperand := jif90N3009927();
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, (l90animationOperand - 1))) & jm90startsWith9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, l90animationOperand), jr90strx('\"'))) THEN
                    IF jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jm90getAnimation9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, l90animationOperand))) THEN
                        jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90oldAnimation := jgetf90animation9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                l90change := jr90d2i(GDInstruction9090u90n9019090hI(this.jself, l90animationOperand));
                IF jr90exc # NIL THEN RETURN END;
                
                jswcont90N301330 := FALSE;
                jsw90N301330 := GDInstruction9090u90p9019090hI(this.jself, (l90animationOperand - 1));
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N301330 = jr90str("+")) THEN
                        l90nextAnimation := (l90oldAnimation + l90change);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N301330 = jr90str("-")) THEN
                        l90nextAnimation := (l90oldAnimation - l90change);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N301330 = jr90str("*")) THEN
                        l90nextAnimation := (l90oldAnimation * l90change);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N301330 = jr90str("/")) THEN
                        IF (l90change = 0) THEN
                            RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90nextAnimation := jr90idiv(l90oldAnimation, l90change);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSE
                        l90nextAnimation := l90change;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jm90setAnimationByIndex9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90nextAnimation) THEN
                    jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AnimatableCapability::AnimatableBehavior::SetName")) OR (jsw90N280478 = jr90str("SetAnimationName")) THEN
                l90nameIndex := jif90N301777();
                IF jr90exc # NIL THEN RETURN END;
                IF jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jm90getAnimation9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, l90nameIndex))) THEN
                    jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TextContainerCapability::TextContainerBehavior::SetValue")) THEN
                jm90setText9019090hO9090cGDGameLayer(l90layer, GDInstruction9090u90s9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TextInput::TextInputObject::SetText")) OR (jsw90N280478 = jr90str("TextObject::String")) THEN
                jm90setText9019090hT9090cGDGameLayer(l90layer, jif90N302046());
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::JumpSpeed")) THEN
                jm90jumpSpeed9029090hOD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90jumpSpeed9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::Gravity")) THEN
                jm90gravity9029090hOD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90gravity9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::MaxFallingSpeed")) THEN
                jm90maxFall9029090hOD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90maxFall9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::JumpSustainTime")) THEN
                jm90sustain9029090hOD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90sustain9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) THEN
                jm90jumpHeight9029090hOD9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformerTrajectory::PlatformerEvaluator::DrawJump")) THEN
                IF TRUE THEN
                    l90jumpPainters := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90jumpPainters);
                    IF jr90exc # NIL THEN RETURN END;
                    jfit90N302817 := jm90iterator9009090h(l90jumpPainters);
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N302817 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N302817) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90jumpPainter := jm90next9009090h9090cIterator(jfit90N302817);
                        IF jr90exc # NIL THEN RETURN END;
                        IF jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90jumpPainter)) THEN
                            jm90drawJump9029090hOO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90jumpPainter)));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("PrimitiveDrawing::Drawer::ClearShapes")) THEN
                IF jisa90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer)) THEN
                    jm90clearShapes9009090h9090cGDPrimitiveDrawing((jcast90GDPrimitiveDrawing(jgetf90primitiveDrawing9090cGDGameLayer(l90layer))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SetCanJump")) THEN
                jm90allowJump9019090hO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PlatformBehavior::SimulateControl")) THEN
                jm90control9029090hOO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ChangeLayer")) THEN
                IF TRUE THEN
                    l90destination90j3 := GDInstruction9090u90s9019090hI(this.jself, 1);
                    IF jr90exc # NIL THEN RETURN END;
                    l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90equals9019090hT9090cString(l90destination90j3, jgetf90gdLayerName9090cGDObject(l90anyType)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90offset90j1 := jm90layerDepthOffset9019090hT9090cGDInstructionState(this.f90state, l90destination90j3);
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90gdLayerName9090cGDObject(l90anyType), l90destination90j3);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90offset90j1 > 200) OR (jgetf90placementDepthBase9090cGDObject(l90anyType) > 200)) THEN
                        l90logical := (jgetf90zOrder9090cGDObject(l90anyType) - jgetf90placementDepthBase9090cGDObject(l90anyType));
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90placementDepthBase9090cGDObject(l90anyType), l90offset90j1);
                        IF jr90exc # NIL THEN RETURN END;
                        jr90setget(jgetf90zOrder9090cGDObject(l90anyType), (l90logical + l90offset90j1));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jm90getZP9009090h9090cGDGameLayer(l90layer) # jgetf90zOrder9090cGDObject(l90anyType)) THEN
                            jm90setPosition9039090hIII9090cGDGameLayer(l90layer, jm90getXP9009090h9090cGDGameLayer(l90layer), jm90getYP9009090h9090cGDGameLayer(l90layer), jgetf90zOrder9090cGDObject(l90anyType));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90updateDepth9019090hO9090cGDInstructionState(this.f90state, l90layer);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("SetXY")) OR (jsw90N280478 = jr90str("MettreXY")) THEN
                IF (jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 1)) & jm90equals9019090hO9090cString(jr90str("+"), GDInstruction9090u90p9019090hI(this.jself, 3))) THEN
                    jm90moveBy9049090hODDU9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 4), jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90nextX := jr90d2i(((GDInstruction9090u90n9019090hI(this.jself, 2) * jr90d(jr90d((jif90N304121()))))));
                IF jr90exc # NIL THEN RETURN END;
                l90nextY := jr90d2i(((GDInstruction9090u90n9019090hI(this.jself, 4) * jr90d(jr90d((jif90N304255()))))));
                IF jr90exc # NIL THEN RETURN END;
                jm90setX9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90nextX);
                IF jr90exc # NIL THEN RETURN END;
                jm90setY9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90nextY);
                IF jr90exc # NIL THEN RETURN END;
                jm90updatePosition9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SetX")) OR (jsw90N280478 = jr90str("SetY")) OR (jsw90N280478 = jr90str("MettreX")) OR (jsw90N280478 = jr90str("MettreY")) THEN
                l90horizontal := (jm90equals9019090hT9090cString(this.f90type, jr90str("MettreX")) OR jm90equals9019090hT9090cString(this.f90type, jr90str("SetX")));
                IF jr90exc # NIL THEN RETURN END;
                l90current90j3 := jif90N304601();
                IF jr90exc # NIL THEN RETURN END;
                l90operand := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN END;
                
                jswcont90N304751 := FALSE;
                jsw90N304751 := GDInstruction9090u90p9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N304751 = jr90str("=")) OR (jsw90N304751 = jr90str("")) THEN
                        l90result90j5 := jr90d2i(l90operand);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N304751 = jr90str("+")) THEN
                        l90result90j5 := jr90d2i(((jr90d(jr90d(l90current90j3)) + l90operand)));
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N304751 = jr90str("-")) THEN
                        l90result90j5 := jr90d2i(((jr90d(jr90d(l90current90j3)) - l90operand)));
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N304751 = jr90str("*")) THEN
                        l90result90j5 := jr90d2i(((jr90d(jr90d(l90current90j3)) * l90operand)));
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N304751 = jr90str("/")) THEN
                        IF (l90operand = jr90d(0.0D0)) THEN
                            RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90result90j5 := jr90d2i(((jr90d(jr90d(l90current90j3)) / l90operand)));
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSE
                        jr90throw(IllegalArgumentException9090new9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1)));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF l90horizontal THEN
                    jm90setX9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90result90j5);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90setY9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90result90j5);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                jm90updatePosition9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("VideoAction::Play")) THEN
                jm90play9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("VideoAction::Pause")) THEN
                jm90pause9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("VideoAction::Mute")) THEN
                jm90mute9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), (jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR jm90equalsIgnoreCase9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 1))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("VideoAction::Loop")) THEN
                jm90loop9019090hZ9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), (jm90equalsIgnoreCase9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR jm90equalsIgnoreCase9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 1))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("VideoAction::SetVolume")) THEN
                jm90volume9019090hD9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), GDInstruction9090u90adjusted9029090hDI(this.jself, jm90volume9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("VideoAction::SetTime")) THEN
                jm90seek9019090hD9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), GDInstruction9090u90adjusted9029090hDI(this.jself, jm90time9009090h9090cGDVideoTimeline(jgetf90video9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ModVarObjet")) OR (jsw90N280478 = jr90str("SetNumberObjectVariable")) THEN
                l90field90j1 := jif90N3059952();
                IF jr90exc # NIL THEN RETURN END;
                l90number := GDInstruction9090u90n9019090hI(this.jself, 3);
                IF jr90exc # NIL THEN RETURN END;
                l90priorNumber := jif90N306121();
                IF jr90exc # NIL THEN RETURN END;
                
                jswcont90N306330 := FALSE;
                jsw90N306330 := GDInstruction9090u90p9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N306330 = jr90str("+")) THEN
                        l90updated := (l90priorNumber + l90number);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N306330 = jr90str("-")) THEN
                        l90updated := (l90priorNumber - l90number);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N306330 = jr90str("*")) THEN
                        l90updated := (l90priorNumber * l90number);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N306330 = jr90str("/")) THEN
                        IF (l90number = jr90d(0.0D0)) THEN
                            RETURN;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90updated := (l90priorNumber / l90number);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSE
                        l90updated := l90number;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), l90field90j1, l90updated);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Bounce::Bounce::BounceOff")) OR (jsw90N280478 = jr90str("Bounce::Bounce::BounceOffHorizontally")) OR (jsw90N280478 = jr90str("Bounce::Bounce::BounceOffVertically")) THEN
                GDInstruction9090u90bounce9019090hO(this.jself, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) THEN
                jm90setMaximum9019090hD9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer), GDInstruction9090u90adjusted9029090hDI(this.jself, jm90maximum9009090h9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer)), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) THEN
                IF jm90isMeter9009090h9090cGDViewControl(jgetf90viewControl9090cGDGameLayer(l90layer)) THEN
                    jm90setValue9019090hD9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer), GDInstruction9090u90adjusted9029090hDI(this.jself, jm90value9009090h9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer)), 1));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90setBarValue9019090hD9090cGDGameLayer(l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90barValue9009090h9090cGDGameLayer(l90layer), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ResourceBar::ResourceBar::SetValue")) THEN
                jm90setBarValue9019090hD9090cGDGameLayer(l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90barValue9009090h9090cGDGameLayer(l90layer), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AbilityBar::AbilityBar::AddAbility")) THEN
                jm90add9069090hOOOODI9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2), GDInstruction9090u90s9019090hI(this.jself, 3), GDInstruction9090u90s9019090hI(this.jself, 4), GDInstruction9090u90n9019090hI(this.jself, 5), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 6)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AbilityBar::AbilityBar::SetLocked")) THEN
                jm90lock9029090hOZ9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 1), ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 2))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AbilityBar::AbilityBar::SetHighlighted")) THEN
                jm90highlight9029090hOZ9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 1), ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 2))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AbilityBar::AbilityBar::ResetAllCooldowns")) THEN
                jm90reset9009090h9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ScoreCounter::ScoreCounter::SetScore")) THEN
                jm90setScore9019090hD9090cGDGameLayer(l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90score9009090h9090cGDGameLayer(l90layer), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PanelSpriteButton::PanelSpriteButton::SetLabelText")) THEN
                IF jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jm90getAnimation9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 1))) THEN
                    jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TextObject::Text::SetFontSize")) THEN
                jr90setget(jgetf90fontPixels9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90fontPixels9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), 1));
                IF jr90exc # NIL THEN RETURN END;
                jm90refreshDimensions9009090h9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TextObject::Scale")) THEN
                jr90setget(jgetf90fontScale9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), Math9090s90abs9019090hD(GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90fontScale9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), 1)));
                IF jr90exc # NIL THEN RETURN END;
                jm90refreshDimensions9009090h9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TextObject::WrappingWidth")) THEN
                jr90setget(jgetf90naturalWrap9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90naturalWrap9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), 1));
                IF jr90exc # NIL THEN RETURN END;
                jm90refreshDimensions9009090h9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("BBText::SetWrappingWidth")) THEN
                jr90setget(jgetf90wrap9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), Math9090s90max9029090hII(0, jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90wrap9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), 1))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("BBText::SetColor")) THEN
                jr90setget(jgetf90color9090cGDRichText(jm90textStyle9009090h9090cGDGameLayer(l90layer)), GDRichText9090s90rgb9019090hO(GDInstruction9090u90s9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("OrbitingObjects::OrbitingObjectEmitter::SetRadiusX")) OR (jsw90N280478 = jr90str("OrbitingObjects::OrbitingObjectEmitter::SetRadiusY")) OR (jsw90N280478 = jr90str("OrbitingObjects::OrbitingObjectEmitter::SetQuantity")) OR (jsw90N280478 = jr90str("OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed")) OR (jsw90N280478 = jr90str("OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed")) OR (jsw90N280478 = jr90str("OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects")) THEN
                GDInstruction9090u90orbit9019090hO(this.jself, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ScalableCapability::ScalableBehavior::SetY")) OR (jsw90N280478 = jr90str("ChangeScaleHeight")) THEN
                jr90setget(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2f(Math9090s90max9029090hID(0, GDInstruction9090u90adjusted9029090hFI(this.jself, jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jif90N308737()))));
                IF jr90exc # NIL THEN RETURN END;
                jm90setScalable9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ScalableCapability::ScalableBehavior::SetX")) OR (jsw90N280478 = jr90str("ChangeScaleWidth")) THEN
                jm90setScaleWidth9019090hF9090cGDGameLayer(l90layer, jr90d2f(Math9090s90max9029090hID(0, GDInstruction9090u90adjusted9029090hFI(this.jself, jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jif90N3089965()))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ChangeScale")) THEN
                l90scaleValue := jr90d2f(GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), l90scaleValue);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), l90scaleValue);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("LevelSelector::LevelSelector::SetUnlockedLevelCount")) THEN
                jr90setget(jgetf90unlocked9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer)), jr90d2i(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90unlocked9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer)), 1)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("LevelSelector::LevelSelector::SetStarsFromArray")) THEN
                l90starPath := GDInstruction9090u90structurePath9019090hO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN END;
                l90stars := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, GDInstruction9090u90owner9019090hT(this.jself, l90starPath), l90starPath);
                IF jr90exc # NIL THEN RETURN END;
                IF jr90isArray(l90stars) THEN
                    jm90setStars9019090hAO9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer), jr90toObjArray(l90stars));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("LevelSelector::LevelSelector::GoToPageOfLevel")) THEN
                jm90goToLevel9019090hI9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SetZOrder")) OR (jsw90N280478 = jr90str("ChangePlan")) THEN
                l90operandZ := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2i((jif90N3099750())));
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hO9090cString(jr90str("="), GDInstruction9090u90p9019090hI(this.jself, 1)) THEN
                    jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), (jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + jgetf90placementDepthBase9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90getZP9009090h9090cGDGameLayer(l90layer) # jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
                    jm90moveDXYZ9039090hIII9090cGDGameLayer(l90layer, 0, 0, (jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) - jm90getZP9009090h9090cGDGameLayer(l90layer)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateDepth9019090hO9090cGDInstructionState(this.f90state, l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Health::Health::Hit")) THEN
                l90hitArgs := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(6), 0, this.f90healthDefaults), 1, l90layer), 2, GDInstruction9090u90p9019090hI(this.jself, 1)), 3, Double9090s90valueOf9019090hD(GDInstruction9090u90n9019090hI(this.jself, 2))), 4, GDInstruction9090u90p9019090hI(this.jself, 3)), 5, GDInstruction9090u90p9019090hI(this.jself, 4));
                IF jr90exc # NIL THEN RETURN END;
                jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(jm90get9019090hT9090cHashMap(this.f90behaviorExpressions, this.f90type), l90hitArgs, jr90newIntArray(6), jr90newLongArray(6), jr90newFloatArray(6));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Health::Health::SetHealth")) THEN
                l90healthArgs := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(4), 0, jr90str("")), 1, l90layer), 2, GDInstruction9090u90p9019090hI(this.jself, 1)), 3, Double9090s90valueOf9019090hD(GDInstruction9090u90n9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN END;
                jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(jm90get9019090hT9090cHashMap(this.f90behaviorExpressions, this.f90type), l90healthArgs, jr90newIntArray(4), jr90newLongArray(4), jr90newFloatArray(4));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Turret::Turret::MoveClockwise")) THEN
                jm90moveClockwise9009090h9090cGDTurret(jm90turret9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Turret::Turret::MoveCounterClockwise")) THEN
                jm90moveCounterClockwise9009090h9090cGDTurret(jm90turret9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Turret::Turret::MoveToward")) THEN
                jm90moveToward9049090hODDD9090cGDTurret(jm90turret9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1)), jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3), GDInstruction9090u90n9019090hI(this.jself, 4));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Turret::Turret::SetAimingAngleToward")) THEN
                jm90aimToward9039090hODD9090cGDTurret(jm90turret9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1)), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Turret::Turret::SetAimingAngle")) THEN
                jm90aim9029090hOD9090cGDTurret(jm90turret9019090hO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1)), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PutAroundObject")) THEN
                IF TRUE THEN
                    l90centers := ArrayList9090new9009090h();
                    IF jr90exc # NIL THEN RETURN END;
                    GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90centers);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90isEmpty9009090h9090cArrayList(l90centers) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90pivot := jgetf90gdObject9090cGDGameLayer(GDInstruction9090u90sourceLayer9019090hO(this.jself, l90centers));
                    IF jr90exc # NIL THEN RETURN END;
                    l90radius := GDInstruction9090u90n9019090hI(this.jself, 2);
                    IF jr90exc # NIL THEN RETURN END;
                    l90bearing := Math9090s90toRadians9019090hD(GDInstruction9090u90n9019090hI(this.jself, 3));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(jm90CenterX9009090h9090cGDObject(l90pivot))) + (l90radius * Math9090s90cos9019090hD(l90bearing))))) - jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2)), (jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(jm90CenterY9009090h9090cGDObject(l90pivot))) + (l90radius * Math9090s90sin9019090hD(l90bearing))))) - jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2)), jm90getZP9009090h9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("PutAroundPosition")) THEN
                IF TRUE THEN
                    l90radius := GDInstruction9090u90n9019090hI(this.jself, 3);
                    IF jr90exc # NIL THEN RETURN END;
                    l90bearing := Math9090s90toRadians9019090hD(GDInstruction9090u90n9019090hI(this.jself, 4));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (jr90l2i(Math9090s90round9019090hD((GDInstruction9090u90n9019090hI(this.jself, 1) + (l90radius * Math9090s90cos9019090hD(l90bearing))))) - jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2)), (jr90l2i(Math9090s90round9019090hD((GDInstruction9090u90n9019090hI(this.jself, 2) + (l90radius * Math9090s90sin9019090hD(l90bearing))))) - jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2)), jm90getZP9009090h9090cGDGameLayer(l90layer));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateGDObject9019090hI9090cGDGameLayer(l90layer, 0);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("MagneticEffect::MagneticEffect::StopAttraction")) THEN
                jm90remove9019090hO9090cWeakHashMap(jgetf90attracted9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MagneticEffect::MagneticEffect::Attraction")) THEN
                l90magnets := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90magnets);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isEmpty9009090h9090cArrayList(l90magnets) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90magnet := GDInstruction9090u90sourceLayer9019090hO(this.jself, l90magnets);
                IF jr90exc # NIL THEN RETURN END;
                l90magneticX := jr90d((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90magnet)) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
                IF jr90exc # NIL THEN RETURN END;
                l90magneticY := jr90d((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90magnet)) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))));
                IF jr90exc # NIL THEN RETURN END;
                l90separation := Math9090s90hypot9029090hDD(l90magneticX, l90magneticY);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90separation < GDInstruction9090u90n9019090hI(this.jself, 3)) THEN
                    jm90put9029090hOU9090cWeakHashMap(jgetf90attracted9090cGDInstructionState(this.f90state), l90layer, Boolean9090s90valueOf9019090hZ(TRUE));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90containsKey9019090hO9090cWeakHashMap(jgetf90attracted9090cGDInstructionState(this.f90state), l90layer) THEN
                    IF ((l90separation = jr90d(0.0D0)) OR GDInstruction9090s90intersects9029090hOO(l90layer, l90magnet)) THEN
                        jm90stop9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer);
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        l90speed := GDInstruction9090u90n9019090hI(this.jself, 4);
                        IF jr90exc # NIL THEN RETURN END;
                        IF Double9090s90isFinite9019090hD(l90speed) THEN
                            jm90impulse9049090hODDU9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90magneticY, l90magneticX)), l90speed, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    IF (((~jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 5))) & (~Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 5)))) & (l90separation >= GDInstruction9090u90n9019090hI(this.jself, 3))) THEN
                        jm90remove9019090hO9090cWeakHashMap(jgetf90attracted9090cGDInstructionState(this.f90state), l90layer);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::ToogleClockwise")) THEN
                jm90toggle9009090h9090cGDRectanglePath(jgetf90rectanglePath9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::TeleportToCorner")) THEN
                jm90corner9019090hO9090cGDRectanglePath(jgetf90rectanglePath9090cGDGameLayer(l90layer), GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::SetLeft")) OR (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::SetRight")) OR (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::SetTop")) OR (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::SetBottom")) OR (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration")) OR (jsw90N280478 = jr90str("RectangleMovement::RectangleMovement::SetVerticalEdgeDuration")) THEN
                jm90set9029090hTD9090cGDRectanglePath(jgetf90rectanglePath9090cGDGameLayer(l90layer), jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hC9090cString(this.f90type, 58) + 1)), GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("CurvedMovement::SpeedPathMovement::SetPath")) THEN
                jm90assign9039090hOOZ9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 2), (jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 4)) OR jm90equals9019090hO9090cString(jr90str("true"), GDInstruction9090u90p9019090hI(this.jself, 4))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("CurvedMovement::SpeedPathMovement::SetPositionOnPath")) THEN
                jm90position9029090hOD9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("CurvedMovement::SpeedPathMovement::AccelarateAt")) THEN
                jm90accelerate9039090hODD9090cGDCurvePath(jgetf90curves9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TourneVers")) OR (jsw90N280478 = jr90str("AddForceTowardObject")) OR (jsw90N280478 = jr90str("AddForceVers")) THEN
                l90destinations := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90destinations);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isEmpty9009090h9090cArrayList(l90destinations) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90target90j6 := jgetf90gdObject9090cGDGameLayer(jm90get9019090hI9090cArrayList(l90destinations, 0));
                IF jr90exc # NIL THEN RETURN END;
                l90heading := Math9090s90toDegrees9019090hD(Math9090s90atan29029090hII((jm90CenterY9009090h9090cGDObject(l90target90j6) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))), (jm90CenterX9009090h9090cGDObject(l90target90j6) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(jr90str("TourneVers"), this.f90type) THEN
                    IF ((jm90CenterX9009090h9090cGDObject(l90target90j6) # jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) OR (jm90CenterY9009090h9090cGDObject(l90target90j6) # jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))) THEN
                        jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(jr90l2i(Math9090s90round9019090hD(l90heading))), l90layer);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (GDInstruction9090u90n9019090hI(this.jself, 3) = jr90d(0.0D0)) THEN
                    jm90impulse9049090hODDU9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90heading, GDInstruction9090u90n9019090hI(this.jself, 2), jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF (jm90equals9019090hT9090cString(this.f90type, jr90str("AddForceTowardObject")) & jm90equals9019090hO9090cString(jr90str("1"), GDInstruction9090u90p9019090hI(this.jself, 3))) THEN
                    jm90add9039090hODD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90heading, GDInstruction9090u90n9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90AddForceUsingPolarCoordinates9039090hDDD9090cGDGameLayer(l90layer, l90heading, GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AddForceAL")) THEN
                IF ((((this.f90accumulatedForce OR this.f90createdOrbitTarget) OR jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 2), jr90str(".Value(")))) & (GDInstruction9090u90n9019090hI(this.jself, 3) # jr90d(0.0D0))) THEN
                    jm90add9039090hODD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2));
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF ((GDInstruction9090u90n9019090hI(this.jself, 3) = jr90d(0.0D0)) & (~jm90contains9019090hT9090cString(GDInstruction9090u90p9019090hI(this.jself, 1), jr90str("LinearVelocityAngle(")))) THEN
                    jm90impulse9049090hODDU9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 1), GDInstruction9090u90n9019090hI(this.jself, 2), jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90AddForceUsingPolarCoordinates9039090hDDD9090cGDGameLayer(l90layer, jif90N315304(), GDInstruction9090u90n9019090hI(this.jself, 2), GDInstruction9090u90n9019090hI(this.jself, 3));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AddForceXY")) THEN
                l90forceX := GDInstruction9090u90n9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN END;
                l90forceY := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hO9090cString(jr90str("1"), GDInstruction9090u90p9019090hI(this.jself, 3)) THEN
                    jm90setVelocity9039090hODD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90forceX, l90forceY);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90impulseXY9059090hODDUJ9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90forceX, l90forceY, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)), jm90frameIndex9009090h9090cGDInstructionState(this.f90state));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Delete")) THEN
                IF this.f90unlinkOnDelete THEN
                    GDInstruction9090s90unlinkAll9019090hO(l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                jm90forgetStroke9019090hO9090cGDInstructionState(this.f90state, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jm90remove9019090hO9090cGDFlock(jgetf90flock9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jm90setDestroyed9019090hZ9090cGDGameLayer(l90layer, TRUE);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PauseObjectTimer")) OR (jsw90N280478 = jr90str("UnPauseObjectTimer")) THEN
                jm90pauseObjectTimer9039090hOOZ9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90s9019090hI(this.jself, 1), jm90equals9019090hT9090cString(jr90str("PauseObjectTimer"), this.f90type));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("RemoveObjectTimer")) THEN
                jm90removeObjectTimer9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ResetObjectTimer")) THEN
                jm90resetObjectTimer9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90s9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("DrawPathfinding::DrawPathfinding::DrawPathfinding")) THEN
                jr90setget(jgetf90pathOverlay9090cGDGameLayer(l90layer), jgetf90paths9090cGDInstructionState(this.f90state));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PathfindingBehavior::MaxSpeed")) THEN
                jm90setSpeedLimit9029090hOD9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90adjusted9029090hDI(this.jself, jm90limit9019090hO9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90layer), 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("CharacterMovement::ChooseAnimationDirection")) THEN
                l90walking := jm90moving9019090hO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                l90navigating := (jm90enabled9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 2)) & (jm90distanceSquared9019090hO9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(this.f90state), l90layer) > 9));
                IF jr90exc # NIL THEN RETURN END;
                jm90enableBehavior9039090hOOZ9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 4), l90walking);
                IF jr90exc # NIL THEN RETURN END;
                jm90enableBehavior9039090hOOZ9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 5), l90navigating);
                IF jr90exc # NIL THEN RETURN END;
                IF (((~l90walking) & (~l90navigating)) & jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jm90getAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90str("Idle")))) THEN
                    jm90resetAnimation9009090h9090cGDGameLayer(l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("NavMeshPathfinding::MoveTo")) THEN
                IF jm90enabled9029090hOO9090cGDInstructionState(this.f90state, l90layer, GDInstruction9090u90p9019090hI(this.jself, 1)) THEN
                    jm90destination9039090hOII9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(this.f90state), l90layer, jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, 2))), jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90n9019090hI(this.jself, 3))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PathfindingBehavior::SetDestination")) THEN
                jm90destination9039090hOII9090cGDPathMotion(jgetf90paths9090cGDInstructionState(this.f90state), l90layer, jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) THEN
                IF (~jm90isEmpty9009090h9090cArrayList(this.f90creationBindings)) THEN
                    jm90activateJoystick9029090hOO9090cGDInstructionState(this.f90state, l90layer, jm90get9019090hI9090cArrayList(this.f90creationBindings, 0));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("RotateTowardAngle")) THEN
                l90fromAngle := jr90d(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                l90angleDistance := Math9090s90IEEEremainder9029090hDI((GDInstruction9090u90n9019090hI(this.jself, 1) - l90fromAngle), 360);
                IF jr90exc # NIL THEN RETURN END;
                l90turnLimit := jif90N317624();
                IF jr90exc # NIL THEN RETURN END;
                jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(jr90l2i(Math9090s90round9019090hD((l90fromAngle + Math9090s90max9029090hDD((-l90turnLimit), Math9090s90min9029090hDD(l90turnLimit, l90angleDistance)))))), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TiledUnitsBar::TiledUnitsBar::SetValue")) THEN
                jm90setUnits9019090hD9090cGDGameLayer(l90layer, GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TiledSpriteObject::XOffset")) THEN
                jr90setget(jgetf90textureOffsetX9090cGDGameLayer(l90layer), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90textureOffsetX9090cGDGameLayer(l90layer), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TiledSpriteObject::YOffset")) THEN
                jr90setget(jgetf90textureOffsetY9090cGDGameLayer(l90layer), GDInstruction9090u90adjusted9029090hDI(this.jself, jgetf90textureOffsetY9090cGDGameLayer(l90layer), 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SeparateFromObjects")) THEN
                l90barriers := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), l90barriers);
                IF jr90exc # NIL THEN RETURN END;
                jfit90N318216 := jm90iterator9009090h(l90barriers);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N318216 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N318216) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90barrier := jm90next9009090h9090cIterator(jfit90N318216);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((l90barrier # l90layer) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90barrier))) THEN
                        IF jm90containsObstacle9019090hO9090cGDPathMotion(jgetf90navigation9090cGDInstructionState(this.f90state), l90barrier) THEN
                            jm90useNavigationCollision9019090hO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer);
                            IF jr90exc # NIL THEN RETURN END;
                        ELSE
                            jm90separate9029090hOO9090cGDTopDownMotion(jgetf90topDown9090cGDInstructionState(this.f90state), l90layer, l90barrier);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("AddForceTowardPosition")) THEN
                l90aimX := (GDInstruction9090u90n9019090hI(this.jself, 1) - jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
                IF jr90exc # NIL THEN RETURN END;
                l90aimY := (GDInstruction9090u90n9019090hI(this.jself, 2) - jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90aimX # jr90d(0.0D0)) OR (l90aimY # jr90d(0.0D0))) THEN
                    l90targetHeading := Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90aimY, l90aimX));
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90equals9019090hO9090cString(jr90str("1"), GDInstruction9090u90p9019090hI(this.jself, 4)) THEN
                        jm90add9039090hODD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90targetHeading, GDInstruction9090u90n9019090hI(this.jself, 3));
                        IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        jm90impulse9049090hODDU9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, l90targetHeading, GDInstruction9090u90n9019090hI(this.jself, 3), jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TourneVersPos")) OR (jsw90N280478 = jr90str("RotateTowardPosition")) THEN
                l90dx90j1 := ((GDInstruction9090u90n9019090hI(this.jself, 1) - jr90d(jr90d(jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))) - (jr90d(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) * 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
                l90dy90j1 := ((GDInstruction9090u90n9019090hI(this.jself, 2) - jr90d(jr90d(jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))) - (jr90d(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) * 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90dx90j1 # jr90d(0.0D0)) OR (l90dy90j1 # jr90d(0.0D0))) THEN
                    l90destination90j4 := Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90dy90j1, l90dx90j1));
                    IF jr90exc # NIL THEN RETURN END;
                    l90speed := Math9090s90abs9019090hD(GDInstruction9090u90n9019090hI(this.jself, 3));
                    IF jr90exc # NIL THEN RETURN END;
                    l90limit := jif90N3199470();
                    IF jr90exc # NIL THEN RETURN END;
                    l90rotation := Math9090s90IEEEremainder9029090hDI((l90destination90j4 - jr90d(jr90d(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))), 360);
                    IF jr90exc # NIL THEN RETURN END;
                    l90angle := (jr90d(jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) + Math9090s90max9029090hDD((-l90limit), Math9090s90min9029090hDD(l90limit, l90rotation)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(jr90l2i(Math9090s90round9019090hD(l90angle))), l90layer);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) THEN
                l90setting := jif90N31998699();
                IF jr90exc # NIL THEN RETURN END;
                jm90setSwitch9029090hOZ9090cGDInstructionState(this.f90state, l90layer, (jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), l90setting) OR Boolean9090s90parseBoolean9019090hT(l90setting)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("DraggablePhysics::DraggablePhysics::SetMouseButton")) THEN
                jm90dragButton9029090hOO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90s9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("DraggablePhysics::DraggablePhysics::ReleaseDrag")) THEN
                jm90release9019090hO9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("DraggablePhysics::DraggablePhysics::SetMaxForce")) OR (jsw90N280478 = jr90str("DraggablePhysics::DraggablePhysics::SetFrequency")) OR (jsw90N280478 = jr90str("DraggablePhysics::DraggablePhysics::SetDamping")) THEN
                jm90dragSetting9039090hOTD9090cGDPhysicsWorld(jm90physics9009090h9090cGDInstructionState(this.f90state), l90layer, jm90substring9019090hI9090cString(this.f90type, (jm90lastIndexOf9019090hT9090cString(this.f90type, jr90str("::")) + 2)), GDInstruction9090u90n9019090hI(this.jself, 3));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("FaceForward::FaceForward::SetRotationSpeed")) THEN
                jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), jr90concat(jr90concat(jr90str("__behavior."), GDInstruction9090u90p9019090hI(this.jself, 1)), jr90str(".RotationSpeed")), GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PanelSpriteSlider::PanelSpriteSlider::SetValue")) THEN
                jm90set9029090hOD9090cGDPanelControls(jgetf90panelControls9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90n9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PanelSpriteSlider::PanelSpriteSlider::Activate")) THEN
                jm90enableBehavior9039090hOTZ9090cGDInstructionState(this.f90state, l90layer, jr90str("PanelSpriteSlider"), ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 1)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 1))) OR Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 1))));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Checkbox::Checkbox::SetChecked")) THEN
                jm90setChecked9019090hZ9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer), GDInstruction9090u90copySetting9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("DraggableSliderControl::DraggableSliderControl::SetValue")) THEN
                l90inputValue := Math9090s90min9029090hDD(GDInstruction9090u90n9019090hI(this.jself, 2), jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cWeakHashMap(jgetf90sliderMaximum9090cGDInstructionState(this.f90state), l90layer, Double9090sget90MAX90VALUE())));
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hOD9090cWeakHashMap(jgetf90sliderValues9090cGDInstructionState(this.f90state), l90layer, l90inputValue);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90hasViewControl9019090hO9090cGDInstructionState(this.f90state, l90layer) THEN
                    jm90setValue9019090hD9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer), l90inputValue);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("DraggableSliderControl::DraggableSliderControl::SetValueMax")) THEN
                IF TRUE THEN
                    l90maximum := GDInstruction9090u90n9019090hI(this.jself, 2);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90put9029090hOD9090cWeakHashMap(jgetf90sliderMaximum9090cGDInstructionState(this.f90state), l90layer, l90maximum);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90put9029090hOD9090cWeakHashMap(jgetf90sliderValues9090cGDInstructionState(this.f90state), l90layer, Math9090s90min9029090hDD(l90maximum, jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cWeakHashMap(jgetf90sliderValues9090cGDInstructionState(this.f90state), l90layer, 0.0D0))));
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90hasViewControl9019090hO9090cGDInstructionState(this.f90state, l90layer) THEN
                        jm90setMaximum9019090hD9090cGDViewControl(jm90control9009090h9090cGDGameLayer(l90layer), l90maximum);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            ELSIF (jsw90N280478 = jr90str("BitmapText::SetTint")) THEN
                jm90setTint9019090hI9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer), GDInstruction9090s90tintColor9019090hO(GDInstruction9090u90s9019090hI(this.jself, 1)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("BitmapText::BitmapTextObject::SetText")) THEN
                jm90setText9019090hT9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer), jr90concat((jif90N321538()), GDInstruction9090u90s9019090hI(this.jself, 2)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("BehaviorRemapper::RemapForPlatformer::SetCustom")) THEN
                jm90mapControls9069090hOOOOOO9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state), l90layer, GDInstruction9090u90p9019090hI(this.jself, 2), GDInstruction9090u90p9019090hI(this.jself, 3), GDInstruction9090u90p9019090hI(this.jself, 4), GDInstruction9090u90p9019090hI(this.jself, 5), GDInstruction9090u90p9019090hI(this.jself, 6));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Recolorizer::SpriteRecolorizer::Recolorize")) OR (jsw90N280478 = jr90str("Recolorizer::PanelSpriteRecolorizer::Recolorize")) OR (jsw90N280478 = jr90str("Recolorizer::TiledSpriteRecolorizer::Recolorize")) THEN
                GDInstruction9090u90recolor9019090hO(this.jself, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Recolorizer::SpriteRecolorizer::ResetColor")) OR (jsw90N280478 = jr90str("Recolorizer::PanelSpriteRecolorizer::ResetColor")) OR (jsw90N280478 = jr90str("Recolorizer::TiledSpriteRecolorizer::ResetColor")) THEN
                jr90setget(jgetf90recolorizer9090cGDGameLayer(l90layer), GDRecolorizer9090sget90EMPTY());
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ChangeColor")) THEN
                l90tint := jif90N3219971();
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jm90createTint9019090hI9090cGDUtil(this.f90util, l90tint));
                IF jr90exc # NIL THEN RETURN END;
                jm90setBasicColor9019090hO9090cGDGameLayer(l90layer, jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ResizableCapability::ResizableBehavior::SetWidth")) OR (jsw90N280478 = jr90str("ResizableCapability::ResizableBehavior::SetHeight")) THEN
                l90changeWidth := jm90endsWith9019090hT9090cString(this.f90type, jr90str("::SetWidth"));
                IF jr90exc # NIL THEN RETURN END;
                l90dimension := Math9090s90max9029090hII(0, jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90adjusted9029090hII(this.jself, jif90N322365(), 2))));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9029090hII9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jif90N322480(), jif90N322524());
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("TiledSpriteObject::Width")) THEN
                jm90updateSize9029090hII9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), Math9090s90max9029090hII(0, jr90l2i(Math9090s90round9019090hD(GDInstruction9090u90adjusted9029090hII(this.jself, jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 1)))), jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("OpacityCapability::OpacityBehavior::SetValue")) OR (jsw90N280478 = jr90str("TiledSpriteObject::SetOpacity")) OR (jsw90N280478 = jr90str("PanelSpriteButton::PanelSpriteButton::SetOpacity")) OR (jsw90N280478 = jr90str("BitmapText::BitmapTextObject::SetOpacity")) OR (jsw90N280478 = jr90str("Opacity")) THEN
                l90operatorIndex := jif90N322866();
                IF jr90exc # NIL THEN RETURN END;
                l90value90j2 := GDInstruction9090u90n9019090hI(this.jself, (l90operatorIndex + 1));
                IF jr90exc # NIL THEN RETURN END;
                
                jswcont90N323007 := FALSE;
                jsw90N323007 := GDInstruction9090u90p9019090hI(this.jself, l90operatorIndex);
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N323007 = jr90str("+")) THEN
                        l90opacity90j1 := (jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + l90value90j2);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N323007 = jr90str("-")) THEN
                        l90opacity90j1 := (jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) - l90value90j2);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N323007 = jr90str("*")) THEN
                        l90opacity90j1 := (jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) * l90value90j2);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N323007 = jr90str("/")) THEN
                        l90opacity90j1 := jif90N323282();
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSE
                        l90opacity90j1 := l90value90j2;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                jr90setget(jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jr90d2f(Math9090s90max9029090hID(0, Math9090s90min9029090hID(255, l90opacity90j1))));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hU9090cGDGameLayer(l90layer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ScalableCapability::ScalableBehavior::SetValue")) THEN
                l90scale90j1 := jr90d2f(GDInstruction9090u90adjusted9029090hFI(this.jself, jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), 2));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), l90scale90j1);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), l90scale90j1);
                IF jr90exc # NIL THEN RETURN END;
                jm90setScalable9009090h9090cGDGameLayer(l90layer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hU9090cGDGameLayer(l90layer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Rotate")) THEN
                jm90rotate9029090hOD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer, (GDInstruction9090u90n9019090hI(this.jself, 1) * jm90TimeDelta9009090h9090cGDUtil(this.f90util)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ChangeDirection")) OR (jsw90N280478 = jr90str("SetAngle")) THEN
                l90delta := GDInstruction9090u90n9019090hI(this.jself, 2);
                IF jr90exc # NIL THEN RETURN END;
                l90previous90j1 := jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer));
                IF jr90exc # NIL THEN RETURN END;
                jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(jr90d2i((jif90N324074()))), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Arreter")) OR (jsw90N280478 = jr90str("ClearForces")) THEN
                jm90stop9019090hO9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(this.f90state), l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SetStringObjectVariable")) THEN
                l90prefix := jif90N324326();
                IF jr90exc # NIL THEN RETURN END;
                jm90set9039090hOOT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1), jr90concat(l90prefix, GDInstruction9090u90s9019090hI(this.jself, 3)));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("CancellableDraggable::CancellableDraggable::CancelLastDragging")) OR (jsw90N280478 = jr90str("CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) THEN
                IF ((jm90size9009090h9090cArrayList(this.f90selection) = 1) OR jm90dropped9019090hO9090cGDInstructionState(this.f90state, l90layer)) THEN
                    l90milliseconds := (GDInstruction9090u90n9019090hI(this.jself, 2) * jr90d(jr90d((jif90N324745()))));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90cancelDrag9039090hOUO9090cGDInstructionState(this.f90state, l90layer, Math9090s90round9019090hD(l90milliseconds), GDInstruction9090u90s9019090hI(this.jself, 3));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Sticker::Sticker::Unstick")) THEN
                jm90unstick9019090hO9090cGDInstructionState(this.f90state, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("Sticker::Sticker::Stick")) THEN
                l90bases := ArrayList9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 2), l90bases);
                IF jr90exc # NIL THEN RETURN END;
                IF (~jm90isEmpty9009090h9090cArrayList(l90bases)) THEN
                    l90base := GDInstruction9090u90sourceLayer9019090hO(this.jself, l90bases);
                    IF jr90exc # NIL THEN RETURN END;
                    IF ((jr90alen(this.f90instanceFilters) > 0) & (jm90size9009090h9090cArrayList(l90bases) > 1)) THEN
                        jfit90N3251998 := jm90iterator9009090h(l90bases);
                        IF jr90exc # NIL THEN RETURN END;
                        jfi90N3251998 := 0;
                        LOOP
                            IF ~jm90hasNext9009090h9090cIterator(jfit90N3251998) THEN EXIT END;
                            IF jr90exc # NIL THEN RETURN END;
                            l90candidate := jm90next9009090h9090cIterator(jfit90N3251998);
                            IF jr90exc # NIL THEN RETURN END;
                            IF GDInstruction9090s90intersects9029090hOO(l90layer, l90candidate) THEN
                                l90base := l90candidate;
                                EXIT;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    jm90stick9029090hOO9090cGDInstructionState(this.f90state, l90layer, l90base);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("SetObjectVariableAsBoolean")) OR (jsw90N280478 = jr90str("SetBooleanObjectVariable")) THEN
                IF jm90equalsIgnoreCase9019090hO9090cString(jr90str("Toggle"), GDInstruction9090u90p9019090hI(this.jself, 2)) THEN
                    GDInstruction9090u90toggle9029090hOO(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90set9039090hOOZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1), (Boolean9090s90parseBoolean9019090hO(GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ToggleObjectVariableAsBoolean")) THEN
                GDInstruction9090u90toggle9029090hOO(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PushStringToObjectVariable")) THEN
                jm90pushString9039090hOOO9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1), GDInstruction9090u90s9019090hI(this.jself, 2));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("ObjectVariableRemoveAt")) THEN
                jm90resize9059090hOOIIZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1), jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)), 0, FALSE);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSIF (jsw90N280478 = jr90str("PushNumberToObjectVariable")) THEN
                jm90resize9059090hOOIDZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer), GDInstruction9090u90p9019090hI(this.jself, 1), 0, GDInstruction9090u90n9019090hI(this.jself, 2), TRUE);
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            ELSE
                l90effect := GDInstruction9090u90s9019090hI(this.jself, 1);
                IF jr90exc # NIL THEN RETURN END;
                IF (~jm90hasEffect9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), l90effect)) THEN
                    RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90effects := jm90effects9019090hO9090cGDInstructionState(this.f90state, l90layer);
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(this.f90type, jr90str("EnableEffect")) THEN
                    jm90put9029090hTT9090cHashMap(l90effects, l90effect, Boolean9090s90toString9019090hZ((jm90equals9019090hO9090cString(jr90str("yes"), GDInstruction9090u90p9019090hI(this.jself, 2)) OR jm90equals9019090hO9090cString(jr90str("oui"), GDInstruction9090u90p9019090hI(this.jself, 2)))));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90put9029090hTT9090cHashMap(l90effects, jr90concat(jr90concat(l90effect, jr90str("/")), GDInstruction9090u90s9019090hI(this.jself, 2)), jif90N326320());
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                GDInstruction9090u90applyEffectColor9039090hOTO(this.jself, l90layer, l90effect, l90effects);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            EXIT;
        END;
END m90change9019090pO90rV;
(*jparams GDInstruction__s_tintColor_1__pT String*)
PROCEDURE GDInstruction9090s90tintColor9019090pT*(l90color90j1: Object): INTEGER;
  VAR
    l90first: INTEGER;
    l90last: INTEGER;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        IF ((jm90length9009090h9090cString(l90color90j1) = 7) & jm90startsWith9019090hT9090cString(l90color90j1, jr90str("#"))) THEN
            RETURN jr90borI((-16777216), Integer9090s90parseInt9029090hTI(jm90substring9019090hI9090cString(l90color90j1, 1), 16));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90first := jm90indexOf9019090hC9090cString(l90color90j1, 59);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90last := jm90lastIndexOf9019090hC9090cString(l90color90j1, 59);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((l90first < 1) OR (l90last <= l90first)) THEN
            jr90throw(NumberFormatException9090new9019090hT(l90color90j1));
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jm90getARGB9049090hIIII9090cBasicColorUtil(BasicColorUtil9090s90getInstance9009090h(), 255, Integer9090s90parseInt9019090hT(jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90color90j1, 0, l90first))), Integer9090s90parseInt9019090hT(jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90color90j1, (l90first + 1), l90last))), Integer9090s90parseInt9019090hT(jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90color90j1, (l90last + 1)))));
    RETURN 0;
END GDInstruction9090s90tintColor9019090pT;
(*jparams GDInstruction__m_applyEffectColor_3__pOTO_rV GDGameLayer,String,HashMap*)
PROCEDURE (VAR this: GDInstructionDesc) m90applyEffectColor9039090pOTO90rV*(l90layer: Object; l90effect: Object; l90effects: Object);
  VAR
    l90color90j1: Object;
    l90argb: INTEGER;
    l90invalidColor: Object;
    jres90N327673: Object;
    jexc90N327673: Object;
    jtbrk90N327673: BOOLEAN;
    jtcont90N327673: BOOLEAN;
  PROCEDURE jtry90N327673();
  BEGIN
            l90argb := GDInstruction9090s90tintColor9019090hT(l90color90j1);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N327673;
BEGIN
        l90color90j1 := jm90getOrDefault9029090hTT9090cHashMap(l90effects, jr90concat(l90effect, jr90str("/color")), jr90str(""));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equals9019090hO9090cString(jr90str("false"), jm90get9019090hT9090cHashMap(l90effects, l90effect)) THEN
            IF (jm90equals9019090hO9090cString(l90effect, jm90get9019090hT9090cHashMap(l90effects, jr90str("/activeColor"))) & jm90containsKey9019090hO9090cWeakHashMap(jgetf90originalColors9090cGDInstructionState(this.f90state), l90layer)) THEN
                jr90setget(jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jm90remove9019090hO9090cWeakHashMap(jgetf90originalColors9090cGDInstructionState(this.f90state), l90layer));
                IF jr90exc # NIL THEN RETURN END;
                jm90setBasicColor9019090hO9090cGDGameLayer(l90layer, jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
                IF jr90exc # NIL THEN RETURN END;
                jm90remove9019090hT9090cHashMap(l90effects, jr90str("/activeColor"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isEmpty9009090h9090cString(l90color90j1) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        
        jtbrk90N327673 := FALSE; jtcont90N327673 := FALSE; jres90N327673 := NIL;
        jtry90N327673(); jres90N327673 := jr90takeExc();
        IF jres90N327673 # NIL THEN
            jexc90N327673 := jr90excObj(jres90N327673);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90NumberFormatException(jexc90N327673) THEN
                l90invalidColor := jexc90N327673;
            RETURN;
            ELSE
                jr90throw(jres90N327673);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF (~jm90containsKey9019090hO9090cWeakHashMap(jgetf90originalColors9090cGDInstructionState(this.f90state), l90layer)) THEN
            jm90put9029090hOO9090cWeakHashMap(jgetf90originalColors9090cGDInstructionState(this.f90state), l90layer, jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTT9090cHashMap(l90effects, jr90str("/activeColor"), l90effect);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)), jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(SmallBasicColorCacheFactory9090s90getInstance9009090h(), l90argb));
        IF jr90exc # NIL THEN RETURN END;
        jm90setBasicColor9019090hO9090cGDGameLayer(l90layer, jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
        IF jr90exc # NIL THEN RETURN END;
END m90applyEffectColor9039090pOTO90rV;
PROCEDURE GDInstruction9090s90clamp9049090pIIII*(l90offset90j1: INTEGER; l90min: INTEGER; l90max: INTEGER; l90size: INTEGER): INTEGER;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        IF ((l90max - l90min) < l90size) THEN
            RETURN (l90min + jr90idiv((((l90max - l90min) - l90size)), 2));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN Math9090s90max9029090hII(l90min, Math9090s90min9029090hII(l90offset90j1, (l90max - l90size)));
    RETURN 0;
END GDInstruction9090s90clamp9049090pIIII;
(*jparams GDInstruction__m_expressionProperty_2__pOT_rD GDObject,String*)
PROCEDURE (VAR this: GDInstructionDesc) m90expressionProperty9029090pOT90rD*(l90anyType: Object; l90name: Object): LONGREAL;
BEGIN
        IF ((jm90equals9019090hT9090cString(jr90str("ClampCamera"), this.f90type) OR jm90equals9019090hT9090cString(jr90str("SetCameraCenterX"), this.f90type)) OR jm90equals9019090hT9090cString(jr90str("SetCameraCenterY"), this.f90type)) THEN
            IF jm90equals9019090hT9090cString(jr90str("X"), l90name) THEN
                RETURN jr90d(((jm90X9009090h9090cGDObject(l90anyType) + jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, jgetf90gdLayerName9090cGDObject(l90anyType))) - jm90projectedOrigin9029090hTZ9090cGDInstructionState(this.f90state, jgetf90gdLayerName9090cGDObject(l90anyType), TRUE)));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF jm90equals9019090hT9090cString(jr90str("Y"), l90name) THEN
                RETURN jr90d(((jm90Y9009090h9090cGDObject(l90anyType) + jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, jgetf90gdLayerName9090cGDObject(l90anyType))) - jm90projectedOrigin9029090hTZ9090cGDInstructionState(this.f90state, jgetf90gdLayerName9090cGDObject(l90anyType), FALSE)));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN GDInstruction9090super90expressionProperty9029090hOT(this.jself, l90anyType, l90name);
    RETURN 0.0D0;
END m90expressionProperty9029090pOT90rD;
PROCEDURE (VAR this: GDInstructionDesc) m90pickedViewLayer9009090p90rO*(): Object;
  VAR
    l90layer: Object;
    jfi90N3289961: INTEGER;
    jfit90N3289961: JObjArray;
BEGIN
        jfit90N3289961 := this.f90context;
        jfi90N3289961 := 0;
        LOOP
            IF jfi90N3289961 >= jfit90N3289961.jlen THEN EXIT END;
            l90layer := jfit90N3289961.a[jfi90N3289961]; jfi90N3289961 := jfi90N3289961 + 1;
            IF ((l90layer # NIL) & jm90contains9019090hO9090cArrayList(this.f90selection, l90layer)) THEN
                RETURN l90layer;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN jm90get9019090hI9090cArrayList(this.f90selection, 0);
    RETURN NIL;
END m90pickedViewLayer9009090p90rO;
PROCEDURE (VAR this: GDInstructionDesc) m90clampCamera9009090p90rV*();
  VAR
    l90name: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90zoom: LONGREAL;
    l90visibleWidth: INTEGER;
    l90visibleHeight: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90left90j1: INTEGER;
    l90top90j1: INTEGER;
    l90right90j1: INTEGER;
    l90bottom90j1: INTEGER;
BEGIN
        l90name := GDInstruction9090u90s9019090hI(this.jself, 5);
        IF jr90exc # NIL THEN RETURN END;
        l90width := jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util);
        IF jr90exc # NIL THEN RETURN END;
        l90height := jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util);
        IF jr90exc # NIL THEN RETURN END;
        l90zoom := jm90cameraZoom9019090hT9090cGDInstructionState(this.f90state, l90name);
        IF jr90exc # NIL THEN RETURN END;
        l90visibleWidth := Math9090s90max9029090hII(1, jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90width)) / l90zoom))));
        IF jr90exc # NIL THEN RETURN END;
        l90visibleHeight := Math9090s90max9029090hII(1, jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90height)) / l90zoom))));
        IF jr90exc # NIL THEN RETURN END;
        l90dx := jr90idiv(((l90width - l90visibleWidth)), 2);
        IF jr90exc # NIL THEN RETURN END;
        l90dy := jr90idiv(((l90height - l90visibleHeight)), 2);
        IF jr90exc # NIL THEN RETURN END;
        l90left90j1 := (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 1)) - l90dx);
        IF jr90exc # NIL THEN RETURN END;
        l90top90j1 := (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 2)) - l90dy);
        IF jr90exc # NIL THEN RETURN END;
        l90right90j1 := (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 3)) - l90dx);
        IF jr90exc # NIL THEN RETURN END;
        l90bottom90j1 := (jr90d2i(GDInstruction9090u90n9019090hI(this.jself, 4)) - l90dy);
        IF jr90exc # NIL THEN RETURN END;
        jm90limitFollow9079090hTIIIIII9090cGDInstructionState(this.f90state, l90name, l90left90j1, l90top90j1, l90right90j1, l90bottom90j1, l90visibleWidth, l90visibleHeight);
        IF jr90exc # NIL THEN RETURN END;
        GDInstruction9090u90setCameraOrigin9039090hTII(this.jself, l90name, GDInstruction9090s90clamp9049090hIIII(jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90name), l90left90j1, l90right90j1, l90visibleWidth), GDInstruction9090s90clamp9049090hIIII(jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90name), l90top90j1, l90bottom90j1, l90visibleHeight));
        IF jr90exc # NIL THEN RETURN END;
END m90clampCamera9009090p90rV;
PROCEDURE (VAR this: GDInstructionDesc) m90moveCamera9019090pZ90rZ*(l90horizontal: BOOLEAN): BOOLEAN;
  VAR
    l90name: Object;
    l90left90j1: INTEGER;
    l90top90j1: INTEGER;
    l90halfSize: INTEGER;
    l90center90j2: INTEGER;
    l90operand: LONGREAL;
    l90next90j1: INTEGER;
    jsw90N330675: Object;
    jswcont90N330675: BOOLEAN;
  PROCEDURE ^ jif90N330454(): INTEGER;
  PROCEDURE ^ jif90N330547(): INTEGER;
  PROCEDURE ^ jif90N331174(): INTEGER;
  PROCEDURE ^ jif90N331215(): INTEGER;
  PROCEDURE ^ jif90N3312997(): INTEGER;
  PROCEDURE ^ jif90N331338(): INTEGER;
  PROCEDURE jif90N330454(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90SceneWindowWidth9009090h9090cGDUtil(this.f90util) ELSE RETURN jm90SceneWindowHeight9009090h9090cGDUtil(this.f90util) END;
  END jif90N330454;
  PROCEDURE jif90N330547(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN l90left90j1 ELSE RETURN l90top90j1 END;
  END jif90N330547;
  PROCEDURE jif90N331174(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN (l90next90j1 - l90halfSize) ELSE RETURN l90left90j1 END;
  END jif90N331174;
  PROCEDURE jif90N331215(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN l90top90j1 ELSE RETURN (l90next90j1 - l90halfSize) END;
  END jif90N331215;
  PROCEDURE jif90N3312997(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN (l90next90j1 - l90halfSize) ELSE RETURN l90left90j1 END;
  END jif90N3312997;
  PROCEDURE jif90N331338(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN l90top90j1 ELSE RETURN (l90next90j1 - l90halfSize) END;
  END jif90N331338;
BEGIN
        l90name := GDInstruction9090u90s9019090hI(this.jself, 3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90left90j1 := jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90name);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90top90j1 := jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90name);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90halfSize := jr90idiv((jif90N330454()), 2);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90center90j2 := ((jif90N330547()) + l90halfSize);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90operand := GDInstruction9090u90n9019090hI(this.jself, 2);
        IF jr90exc # NIL THEN RETURN FALSE END;
        
        jswcont90N330675 := FALSE;
        jsw90N330675 := GDInstruction9090u90p9019090hI(this.jself, 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N330675 = jr90str("+")) THEN
                l90next90j1 := jr90d2i(((jr90d(jr90d(l90center90j2)) + l90operand)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N330675 = jr90str("-")) THEN
                l90next90j1 := jr90d2i(((jr90d(jr90d(l90center90j2)) - l90operand)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N330675 = jr90str("*")) THEN
                l90next90j1 := jr90d2i(((jr90d(jr90d(l90center90j2)) * l90operand)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N330675 = jr90str("/")) THEN
                IF (l90operand = jr90d(0.0D0)) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90next90j1 := jr90d2i(((jr90d(jr90d(l90center90j2)) / l90operand)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N330675 = jr90str("=")) OR (jsw90N330675 = jr90str("")) THEN
                l90next90j1 := jr90d2i(l90operand);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSE
                jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Camera operator "), GDInstruction9090u90p9019090hI(this.jself, 1))));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
        IF this.f90roomView THEN
            jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, l90name, jif90N3312997(), jif90N331338());
            IF jr90exc # NIL THEN RETURN FALSE END;
        ELSE
            GDInstruction9090u90setCameraOrigin9039090hTII(this.jself, l90name, jif90N331174(), jif90N331215());
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90moveCamera9019090pZ90rZ;
(*jparams GDInstruction__m_setCameraOrigin_3__pTII_rV String,_,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90setCameraOrigin9039090pTII90rV*(l90name: Object; l90nextX: INTEGER; l90nextY: INTEGER);
  VAR
    l90deltaX: INTEGER;
    l90deltaY: INTEGER;
    l90manager: Object;
    l90layer: Object;
    l90i: INTEGER;
BEGIN
        IF (jm90hasPhysics9009090h9090cGDInstructionState(this.f90state) OR jm90hasBodies9009090h9090cGDPlatformMotion(jgetf90platforms9090cGDInstructionState(this.f90state))) THEN
            jm90centerWorldView9039090hTII9090cGDInstructionState(this.f90state, l90name, l90nextX, l90nextY);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90deltaX := (jm90cameraLeft9019090hT9090cGDInstructionState(this.f90state, l90name) - l90nextX);
        IF jr90exc # NIL THEN RETURN END;
        l90deltaY := (jm90cameraTop9019090hT9090cGDInstructionState(this.f90state, l90name) - l90nextY);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90deltaX = 0) & (l90deltaY = 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90manager := jgetf90layerManager9090cGDInstructionState(this.f90state);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90manager # NIL) THEN
            l90i := 0;
            WHILE (l90i < jm90getSize9009090h9090cAllBinaryGameLayerManager(l90manager)) DO
                IF jr90exc # NIL THEN RETURN END;
                IF jisa90GDGameLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(l90manager, l90i)) THEN
                    l90layer := jcast90GDGameLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(l90manager, l90i));
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90equals9019090hT9090cString(l90name, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
                        jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (jm90getXP9009090h9090cGDGameLayer(l90layer) + l90deltaX), (jm90getYP9009090h9090cGDGameLayer(l90layer) + l90deltaY), jm90getZP9009090h9090cGDGameLayer(l90layer));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90updateGDObject9019090hU9090cGDGameLayer(l90layer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90util)));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTI9090cHashMap(jgetf90cameraX9090cGDInstructionState(this.f90state), l90name, l90nextX);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTI9090cHashMap(jgetf90cameraY9090cGDInstructionState(this.f90state), l90name, l90nextY);
        IF jr90exc # NIL THEN RETURN END;
END m90setCameraOrigin9039090pTII90rV;
PROCEDURE GDInstruction9090s90hit90999090pDDDDDDDDZ*(l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90dx90j1: LONGREAL; l90dy90j1: LONGREAL; l90left: LONGREAL; l90top: LONGREAL; l90right: LONGREAL; l90bottom: LONGREAL; l90far: BOOLEAN): LONGREAL;
  VAR
    l90enter: LONGREAL;
    l90exit: LONGREAL;
  PROCEDURE ^ jif90N3325997(): LONGREAL;
  PROCEDURE ^ jif90N332712(): LONGREAL;
  PROCEDURE ^ jif90N3329940(): LONGREAL;
  PROCEDURE ^ jif90N333055(): LONGREAL;
  PROCEDURE ^ jif90N333207(): LONGREAL;
  PROCEDURE ^ jif90N333231(): LONGREAL;
  PROCEDURE jif90N3325997(): LONGREAL;
  BEGIN
    IF (l90dx90j1 > jr90d(0.0D0)) THEN RETURN l90left ELSE RETURN l90right END;
  END jif90N3325997;
  PROCEDURE jif90N332712(): LONGREAL;
  BEGIN
    IF (l90dx90j1 > jr90d(0.0D0)) THEN RETURN l90right ELSE RETURN l90left END;
  END jif90N332712;
  PROCEDURE jif90N3329940(): LONGREAL;
  BEGIN
    IF (l90dy90j1 > jr90d(0.0D0)) THEN RETURN l90top ELSE RETURN l90bottom END;
  END jif90N3329940;
  PROCEDURE jif90N333055(): LONGREAL;
  BEGIN
    IF (l90dy90j1 > jr90d(0.0D0)) THEN RETURN l90bottom ELSE RETURN l90top END;
  END jif90N333055;
  PROCEDURE jif90N333207(): LONGREAL;
  BEGIN
    IF (l90enter > l90exit) THEN RETURN Double9090sget90NaN() ELSE RETURN jif90N333231() END;
  END jif90N333207;
  PROCEDURE jif90N333231(): LONGREAL;
  BEGIN
    IF l90far THEN RETURN l90exit ELSE RETURN l90enter END;
  END jif90N333231;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90enter := 0.0D0;
        l90exit := 1.0D0;
        IF (l90dx90j1 = jr90d(0.0D0)) THEN
            IF ((l90x90j1 < l90left) OR (l90x90j1 > l90right)) THEN
                RETURN Double9090sget90NaN();
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSE
            l90enter := Math9090s90max9029090hDD(l90enter, ((((jif90N3325997()) - l90x90j1)) / l90dx90j1));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90exit := Math9090s90min9029090hDD(l90exit, ((((jif90N332712()) - l90x90j1)) / l90dx90j1));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90dy90j1 = jr90d(0.0D0)) THEN
            IF ((l90y90j1 < l90top) OR (l90y90j1 > l90bottom)) THEN
                RETURN Double9090sget90NaN();
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSE
            l90enter := Math9090s90max9029090hDD(l90enter, ((((jif90N3329940()) - l90y90j1)) / l90dy90j1));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90exit := Math9090s90min9029090hDD(l90exit, ((((jif90N333055()) - l90y90j1)) / l90dy90j1));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N333207();
    RETURN 0.0D0;
END GDInstruction9090s90hit90999090pDDDDDDDDZ;
(*jparams GDInstruction__s_boxHit_8__pODDDDDDD GDInstructionState,_,_,_,_,_,_,_*)
PROCEDURE GDInstruction9090s90boxHit9089090pODDDDDDD*(l90state: Object; l90distance90j1: LONGREAL; l90left: LONGREAL; l90top: LONGREAL; l90right: LONGREAL; l90bottom: LONGREAL; l90z: LONGREAL; l90depth: LONGREAL): LONGREAL;
  VAR
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
    l90entry90j1: LONGREAL;
    l90exit: LONGREAL;
    l90dz: LONGREAL;
  PROCEDURE ^ jif90N33399998(): LONGREAL;
  PROCEDURE ^ jif90N334134(): LONGREAL;
  PROCEDURE ^ jif90N334336(): LONGREAL;
  PROCEDURE jif90N33399998(): LONGREAL;
  BEGIN
    IF (l90dz > jr90d(0.0D0)) THEN RETURN l90z ELSE RETURN (l90z + l90depth) END;
  END jif90N33399998;
  PROCEDURE jif90N334134(): LONGREAL;
  BEGIN
    IF (l90dz > jr90d(0.0D0)) THEN RETURN (l90z + l90depth) ELSE RETURN l90z END;
  END jif90N334134;
  PROCEDURE jif90N334336(): LONGREAL;
  BEGIN
    IF (l90entry90j1 <= l90exit) THEN RETURN (l90entry90j1 * l90distance90j1) ELSE RETURN Double9090sget90NaN() END;
  END jif90N334336;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90dx90j1 := (jgetf90rayDX9090cGDInstructionState(l90state) * l90distance90j1);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90dy90j1 := (jgetf90rayDY9090cGDInstructionState(l90state) * l90distance90j1);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90entry90j1 := GDInstruction9090s90hit90999090hDDDDDDDDZ(jgetf90rayX9090cGDInstructionState(l90state), jgetf90rayY9090cGDInstructionState(l90state), l90dx90j1, l90dy90j1, l90left, l90top, l90right, l90bottom, FALSE);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90exit := GDInstruction9090s90hit90999090hDDDDDDDDZ(jgetf90rayX9090cGDInstructionState(l90state), jgetf90rayY9090cGDInstructionState(l90state), l90dx90j1, l90dy90j1, l90left, l90top, l90right, l90bottom, TRUE);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90dz := (jgetf90rayDZ9090cGDInstructionState(l90state) * l90distance90j1);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90dz = jr90d(0.0D0)) THEN
            IF ((jgetf90rayZ9090cGDInstructionState(l90state) < l90z) OR (jgetf90rayZ9090cGDInstructionState(l90state) > (l90z + l90depth))) THEN
                RETURN Double9090sget90NaN();
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        ELSE
            l90entry90j1 := Math9090s90max9029090hDD(l90entry90j1, ((((jif90N33399998()) - jgetf90rayZ9090cGDInstructionState(l90state))) / l90dz));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90exit := Math9090s90min9029090hDD(l90exit, ((((jif90N334134()) - jgetf90rayZ9090cGDInstructionState(l90state))) / l90dz));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N334336();
    RETURN 0.0D0;
END GDInstruction9090s90boxHit9089090pODDDDDDD;
PROCEDURE (VAR this: GDInstructionDesc) m90castViewRay9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90range90j1: LONGREAL;
    l90best90j1: INTEGER;
    l90nearest90j1: LONGREAL;
    l90layer: Object;
    l90anyType: Object;
    l90z: LONGREAL;
    l90depth: LONGREAL;
    l90hit90j1: LONGREAL;
    l90index: INTEGER;
BEGIN
        IF (~jgetf90hasViewRay9090cGDInstructionState(this.f90state)) THEN
            jr90throw(IllegalStateException9090new9019090hT(jr90str("Camera view ray unavailable")));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90range90j1 := GDInstruction9090u90n9019090hI(this.jself, 2);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~((l90range90j1 > jr90d(0.0D0)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90collect9029090hOO(this.jself, GDInstruction9090u90p9019090hI(this.jself, 1), this.f90selection);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90best90j1 := (-1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90nearest90j1 := Double9090sget90POSITIVE90INFINITY();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90index := 0;
        LOOP
            IF ~((l90index < jm90size9009090h9090cArrayList(this.f90selection))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90layer := jm90get9019090hI9090cArrayList(this.f90selection, l90index);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90layer) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90anyType := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, jr90str("ProjectionDepth"))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90z := jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, jr90str("ProjectionZ")))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90depth := jm90doubleValue9009090h9090cNumber((jcast90Number(jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90anyType, jr90str("ProjectionDepth")))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90hit90j1 := GDInstruction9090s90boxHit9089090hODIIIIDD(this.f90state, l90range90j1, jm90X9009090h9090cGDObject(l90anyType), jm90Y9009090h9090cGDObject(l90anyType), jm90X29009090h9090cGDObject(l90anyType), jm90Y29009090h9090cGDObject(l90anyType), l90z, l90depth);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (l90hit90j1 < l90nearest90j1) THEN
                l90nearest90j1 := l90hit90j1;
                l90best90j1 := l90index;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90index := l90index + 1;
        END;
        IF (l90best90j1 < 0) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90intersectionX9090cGDInstructionState(this.f90state), (jgetf90rayX9090cGDInstructionState(this.f90state) + (l90nearest90j1 * jgetf90rayDX9090cGDInstructionState(this.f90state))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90intersectionY9090cGDInstructionState(this.f90state), (jgetf90rayY9090cGDInstructionState(this.f90state) + (l90nearest90j1 * jgetf90rayDY9090cGDInstructionState(this.f90state))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, jm90get9019090hI9090cArrayList(this.f90selection, l90best90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90castViewRay9019090pAO90rZ;
(*jparams GDInstruction__m_withRayMask_3__pTIAD2_rO String,_,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90withRayMask9039090pTIAD290rO*(l90name: Object; l90animation: INTEGER; l90polygons: JObjArray): Object;
  VAR
    l90masks90j1: JObjArray;
BEGIN
        l90masks90j1 := jr90newObjArray((jr90alen(this.f90rayMasks) + 1));
        IF jr90exc # NIL THEN RETURN NIL END;
        System9090s90arraycopy9059090hAOIAOII(this.f90rayMasks, 0, l90masks90j1, 0, jr90alen(this.f90rayMasks));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90masks90j1.a[jr90alen(this.f90rayMasks)] := RayMask9090new9039090hTIAD2(l90name, l90animation, l90polygons);
        IF jr90exc # NIL THEN RETURN NIL END;
        this.f90rayMasks := l90masks90j1;
        RETURN this.jself;
    RETURN NIL;
END m90withRayMask9039090pTIAD290rO;
PROCEDURE GDInstruction9090s90hitPolygon9069090pADDDDDZ*(l90points: JDoubleArray; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90dx90j1: LONGREAL; l90dy90j1: LONGREAL; l90far: BOOLEAN): LONGREAL;
  VAR
    l90best: LONGREAL;
    l90next90j1: INTEGER;
    l90edgeX: LONGREAL;
    l90edgeY: LONGREAL;
    l90cross: LONGREAL;
    l90px: LONGREAL;
    l90py: LONGREAL;
    l90t: LONGREAL;
    l90u: LONGREAL;
    l90i: INTEGER;
  PROCEDURE jif90N337545(): BOOLEAN;
  BEGIN
    IF l90far THEN RETURN (l90t > l90best) ELSE RETURN (l90t < l90best) END;
  END jif90N337545;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90best := Double9090sget90NaN();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90i := 0;
        LOOP
            IF ~((l90i < jr90alen(l90points))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            LOOP
            l90next90j1 := jr90irem(((l90i + 2)), jr90alen(l90points));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90edgeX := (l90points.a[l90next90j1] - l90points.a[l90i]);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90edgeY := (l90points.a[(l90next90j1 + 1)] - l90points.a[(l90i + 1)]);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90cross := ((l90dx90j1 * l90edgeY) - (l90dy90j1 * l90edgeX));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (Math9090s90abs9019090hD(l90cross) < 1.0D-10) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90px := (l90points.a[l90i] - l90x90j1);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90py := (l90points.a[(l90i + 1)] - l90y90j1);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90t := ((((l90px * l90edgeY) - (l90py * l90edgeX))) / l90cross);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90u := ((((l90px * l90dy90j1) - (l90py * l90dx90j1))) / l90cross);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF ((((l90u < jr90d(0.0D0)) OR (l90u > jr90d(1.0D0))) OR (l90t < jr90d(0.0D0))) OR (l90t > jr90d(1.0D0))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (Double9090s90isNaN9019090hD(l90best) OR (jif90N337545())) THEN
                l90best := l90t;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
                EXIT;
            END;
            l90i := (l90i + 2);
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        RETURN l90best;
    RETURN 0.0D0;
END GDInstruction9090s90hitPolygon9069090pADDDDDZ;
(*jparams GDInstruction__m_spriteHit_6__pODDDDZ_rD GDObject,_,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionDesc) m90spriteHit9069090pODDDDZ90rD*(l90anyType: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90dx90j1: LONGREAL; l90dy90j1: LONGREAL; l90far: BOOLEAN): LONGREAL;
  VAR
    l90originX: LONGREAL;
    l90originY: LONGREAL;
    l90best: LONGREAL;
    l90t: LONGREAL;
    l90polygon: JDoubleArray;
    l90mask: Object;
    jfi90N337882: INTEGER;
    jfit90N337882: JObjArray;
    jfi90N338301: INTEGER;
    jfit90N338301: JObjArray;
  PROCEDURE ^ jif90N3380998(): LONGREAL;
  PROCEDURE ^ jif90N3381899(): LONGREAL;
  PROCEDURE ^ jif90N338561(): BOOLEAN;
  PROCEDURE jif90N3380998(): LONGREAL;
  BEGIN
    IF (jgetf90scaleX9090cGDObject(l90anyType) < jr90d2f(jr90d(0.0E0))) THEN RETURN jm90X29009090h9090cGDObject(l90anyType) ELSE RETURN jm90X9009090h9090cGDObject(l90anyType) END;
  END jif90N3380998;
  PROCEDURE jif90N3381899(): LONGREAL;
  BEGIN
    IF (jgetf90scaleY9090cGDObject(l90anyType) < jr90d2f(jr90d(0.0E0))) THEN RETURN jm90Y29009090h9090cGDObject(l90anyType) ELSE RETURN jm90Y9009090h9090cGDObject(l90anyType) END;
  END jif90N3381899;
  PROCEDURE jif90N338561(): BOOLEAN;
  BEGIN
    IF l90far THEN RETURN (l90t > l90best) ELSE RETURN (l90t < l90best) END;
  END jif90N338561;
BEGIN
        jfit90N337882 := this.f90rayMasks;
        jfi90N337882 := 0;
        LOOP
            IF jfi90N337882 >= jfit90N337882.jlen THEN EXIT END;
            LOOP
                l90mask := jfit90N337882.a[jfi90N337882]; jfi90N337882 := jfi90N337882 + 1;
            IF ((~jm90equals9019090hT9090cString(jgetf90name9090cRayMask(l90mask), jgetf90name9090cGDObject(l90anyType))) OR (jgetf90animation9090cRayMask(l90mask) # jgetf90animation9090cGDObject(l90anyType))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF ((jgetf90scaleX9090cGDObject(l90anyType) = jr90d2f(jr90d(0.0E0))) OR (jgetf90scaleY9090cGDObject(l90anyType) = jr90d2f(jr90d(0.0E0)))) THEN
                RETURN Double9090sget90NaN();
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90originX := jr90d(jif90N3380998());
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90originY := jr90d(jif90N3381899());
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90best := Double9090sget90NaN();
            IF jr90exc # NIL THEN RETURN 0.0 END;
            jfit90N338301 := jgetf90polygons9090cRayMask(l90mask);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            jfi90N338301 := 0;
            LOOP
                IF jfi90N338301 >= jfit90N338301.jlen THEN EXIT END;
                l90polygon := jr90toDoubleArray(jfit90N338301.a[jfi90N338301]); jfi90N338301 := jfi90N338301 + 1;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                l90t := GDInstruction9090s90hitPolygon9069090hADDDDDZ(l90polygon, (((l90x90j1 - l90originX)) / jr90d(jgetf90scaleX9090cGDObject(l90anyType))), (((l90y90j1 - l90originY)) / jr90d(jgetf90scaleY9090cGDObject(l90anyType))), (l90dx90j1 / jr90d(jgetf90scaleX9090cGDObject(l90anyType))), (l90dy90j1 / jr90d(jgetf90scaleY9090cGDObject(l90anyType))), l90far);
                IF jr90exc # NIL THEN RETURN 0.0 END;
                IF (Double9090s90isNaN9019090hD(l90best) OR (jif90N338561())) THEN
                    l90best := l90t;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
            END;
            RETURN l90best;
                EXIT;
            END;
        END;
        RETURN GDInstruction9090s90hit90999090hDDDDIIIIZ(l90x90j1, l90y90j1, l90dx90j1, l90dy90j1, jm90X9009090h9090cGDObject(l90anyType), jm90Y9009090h9090cGDObject(l90anyType), jm90X29009090h9090cGDObject(l90anyType), jm90Y29009090h9090cGDObject(l90anyType), l90far);
    RETURN 0.0D0;
END m90spriteHit9069090pODDDDZ90rD;
PROCEDURE (VAR this: GDInstructionDesc) m90raycast9019090pAO90rZ*(l90picked: JObjArray): BOOLEAN;
  VAR
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90polar: BOOLEAN;
    l90first90j2: LONGREAL;
    l90second90j1: LONGREAL;
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
    l90far: BOOLEAN;
    l90best: LONGREAL;
    l90found90j1: INTEGER;
    l90anyType: Object;
    l90radians: LONGREAL;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90ox90j1: LONGREAL;
    l90oy90j1: LONGREAL;
    l90fraction: LONGREAL;
    l90i: INTEGER;
    l90hits: Object;
    l90target90j3: Object;
    jfi90N3409953: INTEGER;
    jfit90N3409953: Object;
  PROCEDURE ^ jif90N3399302(): LONGREAL;
  PROCEDURE ^ jif90N3399424(): LONGREAL;
  PROCEDURE ^ jif90N3399584(): LONGREAL;
  PROCEDURE ^ jif90N3399768(): INTEGER;
  PROCEDURE ^ jif90N340455(): BOOLEAN;
  PROCEDURE jif90N3399302(): LONGREAL;
  BEGIN
    IF l90polar THEN RETURN (Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(l90first90j2)) * l90second90j1) ELSE RETURN (l90first90j2 - l90x90j1) END;
  END jif90N3399302;
  PROCEDURE jif90N3399424(): LONGREAL;
  BEGIN
    IF l90polar THEN RETURN (Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(l90first90j2)) * l90second90j1) ELSE RETURN (l90second90j1 - l90y90j1) END;
  END jif90N3399424;
  PROCEDURE jif90N3399584(): LONGREAL;
  BEGIN
    IF l90far THEN RETURN (-1) ELSE RETURN 2 END;
  END jif90N3399584;
  PROCEDURE jif90N3399768(): INTEGER;
  BEGIN
    IF l90polar THEN RETURN jm90Angle9009090h9090cGDObject(l90anyType) ELSE RETURN 0 END;
  END jif90N3399768;
  PROCEDURE jif90N340455(): BOOLEAN;
  BEGIN
    IF l90far THEN RETURN (l90fraction >= l90best) ELSE RETURN (l90fraction <= l90best) END;
  END jif90N340455;
BEGIN
        l90x90j1 := GDInstruction9090u90n9019090hI(this.jself, 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90y90j1 := GDInstruction9090u90n9019090hI(this.jself, 2);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90polar := jm90equals9019090hT9090cString(this.f90type, jr90str("Raycast"));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90first90j2 := GDInstruction9090u90n9019090hI(this.jself, 3);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90second90j1 := GDInstruction9090u90n9019090hI(this.jself, 4);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dx90j1 := jif90N3399302();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dy90j1 := jif90N3399424();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90far := this.f90inverted;
        l90best := jr90d(jif90N3399584());
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90found90j1 := (-1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90selection)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90anyType := jgetf90gdObject9090cObject(jm90get9019090hI9090cArrayList(this.f90selection, l90i));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90radians := Math9090s90toRadians9019090hI(jif90N3399768());
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90cos := Math9090s90cos9019090hD(l90radians);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90sin := Math9090s90sin9019090hD(l90radians);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90ox90j1 := ((l90x90j1 + (this.f90originX * Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(l90anyType)))) - jr90d(jm90CenterX9009090h9090cGDObject(l90anyType)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90oy90j1 := ((l90y90j1 + (this.f90originY * Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(l90anyType)))) - jr90d(jm90CenterY9009090h9090cGDObject(l90anyType)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90fraction := GDInstruction9090u90spriteHit9069090hODDDDZ(this.jself, l90anyType, ((jr90d(jr90d(jm90CenterX9009090h9090cGDObject(l90anyType))) + (l90ox90j1 * l90cos)) + (l90oy90j1 * l90sin)), ((jr90d(jr90d(jm90CenterY9009090h9090cGDObject(l90anyType))) + (l90oy90j1 * l90cos)) - (l90ox90j1 * l90sin)), ((l90dx90j1 * l90cos) + (l90dy90j1 * l90sin)), ((l90dy90j1 * l90cos) - (l90dx90j1 * l90sin)), l90far);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jif90N340455() THEN
                l90best := l90fraction;
                l90found90j1 := l90i;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90found90j1 < 0) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOOD9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 5), (l90x90j1 + (l90best * l90dx90j1)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOOD9090cGDInstructionVariables(this.f90variables, this.f90scene, GDInstruction9090u90p9019090hI(this.jself, 6), (l90y90j1 + (l90best * l90dy90j1)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (this.f90resultNode >= 0) THEN
            l90hits := jm90picks9019090hI9090cGDInstructionState(this.f90state, this.f90resultNode);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N3409953 := jm90iterator9009090h(this.f90selection);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N3409953 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N3409953) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90target90j3 := jm90next9009090h9090cIterator(jfit90N3409953);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90consider9019090hO9090cGDInstanceSelection(l90hits, l90target90j3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            jm90include9019090hO9090cGDInstanceSelection(l90hits, jm90get9019090hI9090cArrayList(this.f90selection, l90found90j1));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstruction9090u90pick9029090hAOO(this.jself, l90picked, jm90get9019090hI9090cArrayList(this.f90selection, l90found90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90raycast9019090pAO90rZ;

(*jclass RayMask extends Object*)
(*jouter RayMask GDInstruction static*)
TYPE
  RayMask* = POINTER TO RayMaskDesc;
  RayMaskDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90animation*: INTEGER;
    f90polygons*: JObjArray;
  END;
VAR
  RayMask9090sinit: BOOLEAN;
PROCEDURE RayMask9090clinit*();
BEGIN
    IF RayMask9090sinit THEN RETURN END;
    RayMask9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END RayMask9090clinit;
PROCEDURE RayMask9090initFields*(this: RayMask);
BEGIN
END RayMask9090initFields;
PROCEDURE RayMask9090init9039090pTIAD2*(this: RayMask; l90name: Object; l90animation: INTEGER; l90polygons: JObjArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    RayMask9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90name := l90name;
            this.f90animation := l90animation;
            this.f90polygons := l90polygons;
END RayMask9090init9039090pTIAD2;
PROCEDURE RayMask9090new9039090pTIAD2*(l90name: Object; l90animation: INTEGER; l90polygons: JObjArray): Object;
  VAR this: RayMask;
BEGIN
    RayMask9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    RayMask9090init9039090pTIAD2(this, l90name, l90animation, l90polygons);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END RayMask9090new9039090pTIAD2;

(*jclass GDInstruction_1 extends Runnable*)
(*jouter GDInstruction_1 GDInstruction inner*)
TYPE
  GDInstruction901* = POINTER TO GDInstruction901Desc;
  GDInstruction901Desc* = RECORD (RunnableDesc)
    f90jouter90GDInstruction901*: Object;
  END;
VAR
  GDInstruction9019090sinit: BOOLEAN;
PROCEDURE GDInstruction9019090clinit*(); BEGIN END GDInstruction9019090clinit;
PROCEDURE GDInstruction9019090initFields*(this: GDInstruction901);
BEGIN
END GDInstruction9019090initFields;
PROCEDURE GDInstruction9019090anew*(l90jouter: Object): Object;
  VAR this: GDInstruction901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDInstruction901 := l90jouter;
    Runnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDInstruction9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstruction9019090anew;
PROCEDURE (VAR this: GDInstruction901Desc) m90run9009090p90rV*();
  VAR
    l90error: Object;
    jres90N2991567: Object;
    jexc90N2991567: Object;
    jtbrk90N2991567: BOOLEAN;
    jtcont90N2991567: BOOLEAN;
  PROCEDURE jtry90N2991567();
  BEGIN
                                jm90execute9009090h(this.f90jouter90GDInstruction901);
                                IF jr90exc # NIL THEN RETURN END;
  END jtry90N2991567;
BEGIN
                            jtbrk90N2991567 := FALSE; jtcont90N2991567 := FALSE; jres90N2991567 := NIL;
                            jtry90N2991567(); jres90N2991567 := jr90takeExc();
                            IF jres90N2991567 # NIL THEN
                                jexc90N2991567 := jr90excObj(jres90N2991567);
                                IF jr90exc # NIL THEN RETURN END;
                                IF jisa90Exception(jexc90N2991567) THEN
                                    l90error := jexc90N2991567;
                                jr90throw(IllegalStateException9090new9019090hU(l90error));
                                IF jr90exc # NIL THEN RETURN END;
                                ELSE
                                    jr90throw(jres90N2991567);
                                    IF jr90exc # NIL THEN RETURN END;
                                END;
                                IF jr90exc # NIL THEN RETURN END;
                            END;
END m90run9009090p90rV;


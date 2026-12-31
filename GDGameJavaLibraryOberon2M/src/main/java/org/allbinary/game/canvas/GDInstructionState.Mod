(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDInstructionState extends Object*)
TYPE
  GDInstructionState* = POINTER TO GDInstructionStateDesc;
  GDInstructionStateDesc* = RECORD (ObjectDesc)
    f90dialogue*: Object;
    f90layerManager*: Object;
    f90variables*: Object;
    f90quests*: Object;
    f90layerTimeScale*: Object;
    f90cameraZooms*: Object;
    f90dungeonLayers*: Object;
    f90cameraAngles*: Object;
    f90cameraX*: Object;
    f90cameraY*: Object;
    f90originalColors*: Object;
    f90effects*: Object;
    f90storage*: Object;
    f90down*: Object;
    f90pressed*: Object;
    f90released*: Object;
    f90releasedControllers*: Object;
    f90voiceRecognition*: Object;
    f90controllerPresses*: Object;
    f90controllerReleases*: Object;
    f90heldButtons*: Object;
    f90controllerDown*: Object;
    f90sceneStarted*: BOOLEAN;
    f90fades*: Object;
    f90responses*: Object;
    f90heldEvents*: Object;
    f90opened*: BOOLEAN;
    f90resumed*: BOOLEAN;
    f90touchStarted*: BOOLEAN;
    f90attracted*: Object;
    f90curves*: Object;
    f90swipe*: Object;
    f90objectSwipe*: Object;
    f90touchStarts*: Object;
    f90touchEnds*: Object;
    f90layerListMap*: Object;
    f90touchPoints*: Object;
    f90structureStrings*: Object;
    f90clickedObject*: Object;
    f90pressedPoints*: Object;
    f90clickStarts*: Object;
    f90clickEnds*: Object;
    f90layersVisible*: Object;
    f90disabledBehaviors*: Object;
    f90bombCandidates*: Object;
    f90stacks*: Object;
    f90flipNames*: Object;
    f90spritePoints*: Object;
    f90reflections*: Object;
    f90pressedButton*: INTEGER;
    f90pressNumber*: LONGINT;
    f90randomIndex*: INTEGER;
    f90selectorStart*: LONGINT;
    f90switches*: Object;
    f90previousSwitches*: Object;
    f90selectedTool*: Object;
    f90shadows*: Object;
    f90panelControls*: Object;
    f90eventForces*: Object;
    f90joystickPads*: Object;
    f90stickAngles*: Object;
    f90touchSticks*: Object;
    f90idlePoint*: Object;
    f90dialogs*: Object;
    f90titleClicks*: Object;
    f90orbits*: Object;
    f90sceneFractions*: Object;
    f90eventNumbers*: Object;
    f90groupCamera*: BOOLEAN;
    f90drags*: Object;
    f90dropped*: Object;
    f90dragOrigins*: Object;
    f90dragReturns*: Object;
    f90cancelledDrags*: Object;
    f90spawners*: Object;
    f90linkMotion*: Object;
    f90sliderValues*: Object;
    f90sliderMaximum*: Object;
    f90viewControls*: Object;
    f90controlPointers*: Object;
    f90sampledX*: INTEGER;
    f90sampledY*: INTEGER;
    f90sampledColor*: INTEGER;
    f90sampled*: BOOLEAN;
    f90strokeLayers*: Object;
    f90strokeBackground*: INTEGER;
    f90displayImageUnavailable*: BOOLEAN;
    f90noise*: Object;
    f90fieldPaths*: Object;
    f90noiseFrequencies*: Object;
    f90noiseOctaves*: Object;
    f90noisePersistence*: Object;
    f90noiseLacunarity*: Object;
    f90rayX*: LONGREAL;
    f90rayY*: LONGREAL;
    f90rayZ*: LONGREAL;
    f90rayDX*: LONGREAL;
    f90rayDY*: LONGREAL;
    f90rayDZ*: LONGREAL;
    f90intersectionX*: LONGREAL;
    f90intersectionY*: LONGREAL;
    f90hasViewRay*: BOOLEAN;
    f90cameraPitch*: LONGREAL;
    f90cameraYaw*: LONGREAL;
    f90relativePointer*: Object;
    f90timeScale*: LONGREAL;
    f90dialogueDelta*: LONGREAL;
    f90orientationListening*: BOOLEAN;
    f90orientationAvailable*: BOOLEAN;
    f90orientationFromDevice*: BOOLEAN;
    f90alpha*: LONGREAL;
    f90beta*: LONGREAL;
    f90gamma*: LONGREAL;
    f90saves*: Object;
    f90flock*: Object;
    f90vibration*: Object;
    f90sceneMillis*: LONGINT;
    f90objectTimers*: Object;
    f90tweens*: Object;
    f90cursorSampleFrame*: LONGINT;
    f90lastCursorMotion*: LONGINT;
    f90cursorX*: INTEGER;
    f90cursorY*: INTEGER;
    f90movedCursor*: BOOLEAN;
    f90deferred*: Object;
    f90timerStarts*: Object;
    f90pausedTimers*: Object;
    f90sceneRemainder*: LONGREAL;
    f90layerRemainders*: Object;
    f90layerDeltas*: Object;
    f90frameTimes*: Object;
    f90framesPerSecond*: LONGREAL;
    f90frameIndex*: LONGINT;
    f90generation*: INTEGER;
    f90lights*: Object;
    f90topDown*: Object;
    f90roomCamera*: Object;
    f90unitSelection*: Object;
    f90sliderNumbers*: Object;
    f90paths*: Object;
    f90navigation*: Object;
    f90flashes*: Object;
    f90platforms*: Object;
    f90hedgehog*: Object;
    f90worlds*: Object;
    f90jointConnectors*: Object;
    f90externalX*: INTEGER;
    f90externalY*: INTEGER;
    f90worldImages*: Object;
    f90followedViews*: Object;
    f90followLimits*: Object;
    f90lastPressedCode*: INTEGER;
    f90keySeen*: BOOLEAN;
    f90polledLetters*: INTEGER;
    f90controllerNames*: Object;
    f90controllerButtons*: Object;
    f90lastButtonIds*: Object;
    f90stickPositions*: Object;
    f90pollsSpace*: BOOLEAN;
    f90pollsControl*: BOOLEAN;
    f90releasedGroups*: Object;
    f90linkedPresses*: Object;
    f90nearestByNode*: Object;
    f90instanceRandom*: Object;
    f90instancePicks*: Object;
    f90oscillations*: Object;
    f90attachments*: Object;
    f90depthOffsets*: Object;
    f90creationDepths*: Object;
    f90initialDepthPending*: BOOLEAN;
    f90initialDepthChecked*: BOOLEAN;
  END;
VAR
  GDInstructionState9090sinit: BOOLEAN;
  GDInstructionState9090sv90RETURN90TWEEN*: Object;
  GDInstructionState9090sv90orientationSource*: Object;
  GDInstructionState9090sv90NO90PHYSICS90POINTER*: INTEGER;
PROCEDURE GDInstructionState9090sget90RETURN90TWEEN*(): Object; BEGIN GDInstructionState9090clinit(); RETURN GDInstructionState9090sv90RETURN90TWEEN END GDInstructionState9090sget90RETURN90TWEEN;
PROCEDURE GDInstructionState9090sset90RETURN90TWEEN*(v: Object): Object; BEGIN GDInstructionState9090clinit(); GDInstructionState9090sv90RETURN90TWEEN := v; RETURN v END GDInstructionState9090sset90RETURN90TWEEN;
PROCEDURE GDInstructionState9090sget90orientationSource*(): Object; BEGIN GDInstructionState9090clinit(); RETURN GDInstructionState9090sv90orientationSource END GDInstructionState9090sget90orientationSource;
PROCEDURE GDInstructionState9090sset90orientationSource*(v: Object): Object; BEGIN GDInstructionState9090clinit(); GDInstructionState9090sv90orientationSource := v; RETURN v END GDInstructionState9090sset90orientationSource;
PROCEDURE GDInstructionState9090sget90NO90PHYSICS90POINTER*(): INTEGER; BEGIN GDInstructionState9090clinit(); RETURN GDInstructionState9090sv90NO90PHYSICS90POINTER END GDInstructionState9090sget90NO90PHYSICS90POINTER;
PROCEDURE GDInstructionState9090sset90NO90PHYSICS90POINTER*(v: INTEGER): INTEGER; BEGIN GDInstructionState9090clinit(); GDInstructionState9090sv90NO90PHYSICS90POINTER := v; RETURN v END GDInstructionState9090sset90NO90PHYSICS90POINTER;
PROCEDURE GDInstructionState9090clinit*();
BEGIN
    IF GDInstructionState9090sinit THEN RETURN END;
    GDInstructionState9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionState9090sv90RETURN90TWEEN := jr90str("__CancellableDraggable");
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionState9090sv90orientationSource := OrientationSource9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionState9090sv90NO90PHYSICS90POINTER := Integer9090sget90MIN90VALUE();
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionState9090clinit;
PROCEDURE GDInstructionState9090initFields*(this: GDInstructionState);
BEGIN
    this.f90dialogue := GDDialogueTree9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layerManager := AllBinaryGameLayerManager9090s90getNullInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90variables := GDInstructionVariables9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90quests := GDQuestUI9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layerTimeScale := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cameraZooms := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dungeonLayers := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cameraAngles := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cameraX := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cameraY := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90originalColors := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90effects := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90storage := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90down := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pressed := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90released := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90releasedControllers := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90voiceRecognition := GDVoiceRecognition9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90controllerPresses := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90controllerReleases := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90heldButtons := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90controllerDown := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90fades := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90responses := ConcurrentLinkedQueue9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90heldEvents := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90attracted := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90curves := GDCurvePath9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90swipe := Swipe9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectSwipe := Swipe9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchStarts := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchEnds := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layerListMap := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchPoints := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90structureStrings := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90clickedObject := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90pressedPoints := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90clickStarts := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90clickEnds := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layersVisible := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90disabledBehaviors := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90bombCandidates := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stacks := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90flipNames := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90spritePoints := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90reflections := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pressedButton := 1;
    this.f90selectorStart := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90switches := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90previousSwitches := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90selectedTool := jr90str("None");
    IF jr90exc # NIL THEN RETURN END;
    this.f90shadows := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90panelControls := GDPanelControls9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventForces := GDEventForces9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90joystickPads := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stickAngles := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchSticks := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90idlePoint := GPoint9090new9039090hIII(0, 0, 0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90dialogs := Values9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90titleClicks := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90orbits := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90sceneFractions := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventNumbers := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90drags := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dropped := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dragOrigins := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90dragReturns := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cancelledDrags := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90spawners := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90linkMotion := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90sliderValues := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90sliderMaximum := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90viewControls := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90controlPointers := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90strokeLayers := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90noise := GDNoise2D9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90fieldPaths := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90noiseFrequencies := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90noiseOctaves := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90noisePersistence := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90noiseLacunarity := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90relativePointer := GDRelativePointer9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90timeScale := 1.0D0;
    this.f90saves := GDSceneSave9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90flock := GDFlock9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90vibration := GDDeviceVibration9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectTimers := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tweens := GDPositionTweens9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90cursorSampleFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90deferred := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90timerStarts := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pausedTimers := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layerRemainders := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layerDeltas := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90frameTimes := ArrayDeque9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90lights := GDLightMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90topDown := GDTopDownMotion9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90roomCamera := GDRoomCamera9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90unitSelection := GDRtsSelection9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90sliderNumbers := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90paths := GDPathMotion9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90navigation := GDPathMotion9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90flashes := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90platforms := GDPlatformMotion9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90hedgehog := GDHedgehogMotion9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90worlds := ArrayList9090new9019090hI(1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90jointConnectors := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90worldImages := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90followedViews := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90followLimits := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90controllerNames := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90controllerButtons := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastButtonIds := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stickPositions := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90releasedGroups := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90linkedPresses := ArrayDeque9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nearestByNode := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90instanceRandom := Random9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90instancePicks := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90oscillations := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90attachments := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90depthOffsets := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90creationDepths := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionState9090initFields;
PROCEDURE GDInstructionState9090init9009090p*(this: GDInstructionState);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInstructionState9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDInstructionState9090init9009090p;
PROCEDURE GDInstructionState9090new9009090p*(): Object;
  VAR this: GDInstructionState;
BEGIN
    GDInstructionState9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInstructionState9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstructionState9090new9009090p;
(*jparams GDInstructionState__m_cameraZoom_1__pT_rD String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90cameraZoom9019090pT90rD*(l90layer90j1: Object): LONGREAL;
BEGIN
        RETURN jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(this.f90cameraZooms, l90layer90j1, 1.0D0));
    RETURN 0.0D0;
END m90cameraZoom9019090pT90rD;
(*jparams GDInstructionState__m_setCameraZoom_2__pTD_rV String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90setCameraZoom9029090pTD90rV*(l90layer90j1: Object; l90zoom: LONGREAL);
BEGIN
        IF ((l90zoom > jr90d(0.0D0)) & Double9090s90isFinite9019090hD(l90zoom)) THEN
            jm90put9029090hTD9090cHashMap(this.f90cameraZooms, l90layer90j1, l90zoom);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90contains9019090hT9090cHashSet(this.f90dungeonLayers, l90layer90j1) THEN
                GDInstructionState9090u90projectView9039090hTII(this.jself, l90layer90j1, GDInstructionState9090u90cameraLeft9019090hT(this.jself, l90layer90j1), GDInstructionState9090u90cameraTop9019090hT(this.jself, l90layer90j1));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setCameraZoom9029090pTD90rV;
(*jparams GDInstructionState__m_copyCameraAngle_2__pTT_rV String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90copyCameraAngle9029090pTT90rV*(l90source: Object; l90destination: Object);
BEGIN
        jm90put9029090hTD9090cHashMap(this.f90cameraAngles, l90destination, jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(this.f90cameraAngles, l90source, 0.0D0)));
        IF jr90exc # NIL THEN RETURN END;
END m90copyCameraAngle9029090pTT90rV;
(*jparams GDInstructionState__m_cameraLeft_1__pT_rI String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90cameraLeft9019090pT90rI*(l90layer90j1: Object): INTEGER;
BEGIN
        RETURN jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hTI9090cHashMap(this.f90cameraX, l90layer90j1, 0));
    RETURN 0;
END m90cameraLeft9019090pT90rI;
(*jparams GDInstructionState__m_cameraTop_1__pT_rI String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90cameraTop9019090pT90rI*(l90layer90j1: Object): INTEGER;
BEGIN
        RETURN jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hTI9090cHashMap(this.f90cameraY, l90layer90j1, 0));
    RETURN 0;
END m90cameraTop9019090pT90rI;
(*jparams GDInstructionState__m_installVoiceRecognition_1__pO_rV GDVoiceRecognition*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90installVoiceRecognition9019090pO90rV*(l90service: Object);
BEGIN
        this.f90voiceRecognition := l90service;
END m90installVoiceRecognition9019090pO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90firstMatch9029090pIZ90rZ*(l90event: INTEGER; l90active: BOOLEAN): BOOLEAN;
BEGIN
        IF l90active THEN
            RETURN jm90add9019090hI9090cHashSet(this.f90heldEvents, l90event);
        END;
        jm90remove9019090hI9090cHashSet(this.f90heldEvents, l90event);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90firstMatch9029090pIZ90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90booleanArgument9039090pAOAII90rZ*(l90values: JObjArray; l90numbers: JIntArray; l90index: INTEGER): BOOLEAN;
  VAR
    l90value: Object;
BEGIN
        IF (((l90values # NIL) & (l90index < jr90alen(l90values))) & (l90values.a[l90index] # NIL)) THEN
            l90value := jm90toString9009090h9090cObject(l90values.a[l90index]);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN ((Boolean9090s90parseBoolean9019090hT(l90value) OR jm90equals9019090hT9090cString(jr90str("1"), l90value)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), l90value));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((l90numbers # NIL) & (l90index < jr90alen(l90numbers))) & (l90numbers.a[l90index] # 0));
    RETURN FALSE;
END m90booleanArgument9039090pAOAII90rZ;
(*jparams GDInstructionState__m_swipePoint_1__pT_rI String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90swipePoint9019090pT90rI*(l90expression: Object): INTEGER;
BEGIN
        RETURN jr90d2i(jm90measure9019090hT9090cSwipe(this.f90objectSwipe, l90expression));
    RETURN 0;
END m90swipePoint9019090pT90rI;
(*jparams GDInstructionState__m_layerVisible_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90layerVisible9019090pT90rZ*(l90name: Object): BOOLEAN;
BEGIN
        RETURN jm90booleanValue9009090h9090cBoolean(jm90getOrDefault9029090hTZ9090cHashMap(this.f90layersVisible, l90name, TRUE));
    RETURN FALSE;
END m90layerVisible9019090pT90rZ;
(*jparams GDInstructionState__m_setLayerVisible_2__pTZ_rV String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90setLayerVisible9029090pTZ90rV*(l90name: Object; l90visible: BOOLEAN);
BEGIN
        jm90put9029090hTZ9090cHashMap(this.f90layersVisible, l90name, l90visible);
        IF jr90exc # NIL THEN RETURN END;
END m90setLayerVisible9029090pTZ90rV;
(*jparams GDInstructionState__m_initiallyHidden_1__pT_rV String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90initiallyHidden9019090pT90rV*(l90name: Object);
BEGIN
        jm90putIfAbsent9029090hTZ9090cHashMap(this.f90layersVisible, l90name, FALSE);
        IF jr90exc # NIL THEN RETURN END;
END m90initiallyHidden9019090pT90rV;
(*jparams GDInstructionState__m_inside_2__pOO_rZ GDGameLayer,GPoint*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90inside9029090pOO90rZ*(l90layer90j2: Object; l90point: Object): BOOLEAN;
BEGIN
        RETURN GDInstructionState9090u90inside9039090hOII(this.jself, l90layer90j2, GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90layer90j2, jm90getX9009090h9090cGPoint(l90point), TRUE), GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90layer90j2, jm90getY9009090h9090cGPoint(l90point), FALSE));
    RETURN FALSE;
END m90inside9029090pOO90rZ;
(*jparams GDInstructionState__m_inside_3__pOII_rZ GDGameLayer,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90inside9039090pOII90rZ*(l90layer90j2: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
BEGIN
        IF (~GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90hasPathOrigin9009090h9090cGDGameLayer(l90layer90j2) THEN
            RETURN jm90pathContains9029090hII9090cGDGameLayer(l90layer90j2, l90x, l90y);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(RectangleCollisionUtil9090s90getInstance9009090h(), jm90getXP9009090h9090cGDGameLayer(l90layer90j2), jm90hitTop9009090h9090cGDGameLayer(l90layer90j2), jm90getX29009090h9090cGDGameLayer(l90layer90j2), jm90hitBottom9009090h9090cGDGameLayer(l90layer90j2), jm90sliderCoordinate9039090hIIZ9090cGDGameLayer(l90layer90j2, l90x, l90y, TRUE), jm90sliderCoordinate9039090hIIZ9090cGDGameLayer(l90layer90j2, l90x, l90y, FALSE));
    RETURN FALSE;
END m90inside9039090pOII90rZ;
(*jparams GDInstructionState__m_enableBehavior_3__pOTZ_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90enableBehavior9039090pOTZ90rV*(l90layer90j2: Object; l90behavior: Object; l90enabled: BOOLEAN);
BEGIN
        IF l90enabled THEN
            IF jm90containsKey9019090hO9090cWeakHashMap(this.f90disabledBehaviors, l90layer90j2) THEN
                jm90remove9019090hT9090cHashSet(jm90get9019090hO9090cWeakHashMap(this.f90disabledBehaviors, l90layer90j2), l90behavior);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90disabledBehaviors, l90layer90j2)) THEN
                jm90put9029090hOO9090cWeakHashMap(this.f90disabledBehaviors, l90layer90j2, HashSet9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cHashSet(jm90get9019090hO9090cWeakHashMap(this.f90disabledBehaviors, l90layer90j2), l90behavior);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90enableBehavior9039090pOTZ90rV;
(*jparams GDInstructionState__m_initializeBombPlayer_6__pOTDDDT_rV GDGameLayer,String,_,_,_,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90initializeBombPlayer9069090pOTDDDT90rV*(l90layer90j2: Object; l90behavior: Object; l90id: LONGREAL; l90capacity: LONGREAL; l90range: LONGREAL; l90bombKey: Object);
  VAR
    l90prefix: Object;
BEGIN
        l90prefix := jr90concat(jr90concat(jr90str("__behavior."), l90behavior), jr90str("."));
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer90j2), jr90concat(l90prefix, jr90str("Id")), l90id);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer90j2), jr90concat(l90prefix, jr90str("InitialBombCapacity")), l90capacity);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer90j2), jr90concat(l90prefix, jr90str("InitialBombRange")), l90range);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer90j2), jr90concat(l90prefix, jr90str("BombCapacity")), l90capacity);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTD9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer90j2), jr90concat(l90prefix, jr90str("BombRange")), l90range);
        IF jr90exc # NIL THEN RETURN END;
        jm90set9039090hOTZ9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer90j2), jr90concat(l90prefix, jr90str("IsDead")), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isEmpty9009090h9090cString(l90bombKey)) THEN
            jm90set9039090hOTT9090cGDInstructionVariables(this.f90variables, jgetf90gdObject9090cGDGameLayer(l90layer90j2), jr90str("Keys.Bomb"), l90bombKey);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90initializeBombPlayer9069090pOTDDDT90rV;
(*jparams GDInstructionState__m_enabled_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90enabled9029090pOT90rZ*(l90layer90j2: Object; l90behavior: Object): BOOLEAN;
BEGIN
        RETURN ((~jm90containsKey9019090hO9090cWeakHashMap(this.f90disabledBehaviors, l90layer90j2)) OR (~jm90contains9019090hT9090cHashSet(jm90get9019090hO9090cWeakHashMap(this.f90disabledBehaviors, l90layer90j2), l90behavior)));
    RETURN FALSE;
END m90enabled9029090pOT90rZ;
(*jparams GDInstructionState__m_stack_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90stack9019090pO90rO*(l90owner: Object): Object;
  VAR
    l90stack: Object;
    l90i: INTEGER;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90stacks, l90owner)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90stacks, l90owner, ArrayList9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90stack := jm90get9019090hO9090cWeakHashMap(this.f90stacks, l90owner);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90i := (jm90size9009090h9090cArrayList(l90stack) - 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        WHILE (l90i >= 0) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jm90isDestroyed9009090h9090cObject(jm90get9019090hI9090cArrayList(l90stack, l90i)) THEN
                jm90remove9019090hI9090cArrayList(l90stack, l90i);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90i := l90i - 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90stack;
    RETURN NIL;
END m90stack9019090pO90rO;
(*jparams GDInstructionState__m_configureFlip_3__pOTT_rV GDGameLayer,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90configureFlip9039090pOTT90rV*(l90layer90j2: Object; l90front: Object; l90back: Object);
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90flipNames, l90layer90j2)) THEN
            jm90put9029090hOAT9090cWeakHashMap(this.f90flipNames, l90layer90j2, jr90putObj(jr90putObj(jr90newObjArray(2), 0, l90front), 1, l90back));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90configureFlip9039090pOTT90rV;
(*jparams GDInstructionState__m_flipped_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90flipped9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cWeakHashMap(this.f90flipNames, l90layer90j2) & jm90equals9019090hT(jr90elemObjArray(jr90toObjArray(jm90get9019090hO9090cWeakHashMap(this.f90flipNames, l90layer90j2)), 1), jm90getAnimationFromIndex9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2), jgetf90animation9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)))));
    RETURN FALSE;
END m90flipped9019090pO90rZ;
(*jparams GDInstructionState__m_flip_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90flip9029090pOZ90rV*(l90layer90j2: Object; l90back90j1: BOOLEAN);
  VAR
    l90name: Object;
  PROCEDURE jif90N1238399(): INTEGER;
  BEGIN
    IF l90back90j1 THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N1238399;
BEGIN
        IF jm90containsKey9019090hO9090cWeakHashMap(this.f90flipNames, l90layer90j2) THEN
            l90name := jr90elemObjArray(jr90toObjArray(jm90get9019090hO9090cWeakHashMap(this.f90flipNames, l90layer90j2)), jif90N1238399());
            IF jr90exc # NIL THEN RETURN END;
            IF jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2), jm90getAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2), l90name)) THEN
                jm90resetAnimation9009090h9090cGDGameLayer(l90layer90j2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90flip9029090pOZ90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90needsSpritePoints9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN jm90isEmpty9009090h9090cHashMap(this.f90spritePoints);
    RETURN FALSE;
END m90needsSpritePoints9009090p90rZ;
(*jparams GDInstructionState__m_registerPoint_5__pTITII_rV String,_,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90registerPoint9059090pTITII90rV*(l90name: Object; l90animation: INTEGER; l90point90j1: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
        GDInstructionState9090u90registerPoint9079090hTITIIII(this.jself, l90name, l90animation, l90point90j1, l90x, l90y, 0, 0);
        IF jr90exc # NIL THEN RETURN END;
END m90registerPoint9059090pTITII90rV;
(*jparams GDInstructionState__m_registerPoint_7__pTITIIII_rV String,_,String,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90registerPoint9079090pTITIIII90rV*(l90name: Object; l90animation: INTEGER; l90point90j1: Object; l90x: INTEGER; l90y: INTEGER; l90originX: INTEGER; l90originY: INTEGER);
BEGIN
        jm90put9029090hTAI9090cHashMap(this.f90spritePoints, jr90concat(jr90concat(jr90concat(jr90concat(l90name, jr90str("/")), jr90strI(l90animation)), jr90str("/")), l90point90j1), jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(4), 0, l90x), 1, l90y), 2, l90originX), 3, l90originY));
        IF jr90exc # NIL THEN RETURN END;
END m90registerPoint9079090pTITIIII90rV;
(*jparams GDInstructionState__m_hasOffsetOrigin_2__pOT_rZ GDObject,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasOffsetOrigin9029090pOT90rZ*(l90anyType: Object; l90point90j1: Object): BOOLEAN;
  VAR
    l90xy: JIntArray;
BEGIN
        l90xy := jr90toIntArray(jm90get9019090hT9090cHashMap(this.f90spritePoints, jr90concat(jr90concat(jr90concat(jr90concat(jgetf90name9090cGDObject(l90anyType), jr90str("/")), jr90strI(jgetf90animation9090cGDObject(l90anyType))), jr90str("/")), l90point90j1)));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((l90xy # NIL) & (((l90xy.a[2] # 0) OR (l90xy.a[3] # 0))));
    RETURN FALSE;
END m90hasOffsetOrigin9029090pOT90rZ;
(*jparams GDInstructionState__m_spriteWorldPoint_3__pOTZ_rI GDObject,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90spriteWorldPoint9039090pOTZ90rI*(l90anyType: Object; l90point90j1: Object; l90horizontal: BOOLEAN): INTEGER;
  VAR
    l90xy: JIntArray;
    l90base90j1: INTEGER;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90angle: LONGREAL;
    l90offset90j1: LONGREAL;
  PROCEDURE ^ jif90N125126(): INTEGER;
  PROCEDURE ^ jif90N125488(): LONGREAL;
  PROCEDURE jif90N125126(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90X9009090h9090cGDObject(l90anyType) ELSE RETURN jm90Y9009090h9090cGDObject(l90anyType) END;
  END jif90N125126;
  PROCEDURE jif90N125488(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN ((l90x90j1 * Math9090s90cos9019090hD(l90angle)) - (l90y90j1 * Math9090s90sin9019090hD(l90angle))) ELSE RETURN ((l90x90j1 * Math9090s90sin9019090hD(l90angle)) + (l90y90j1 * Math9090s90cos9019090hD(l90angle))) END;
  END jif90N125488;
BEGIN
        l90xy := jr90toIntArray(jm90get9019090hT9090cHashMap(this.f90spritePoints, jr90concat(jr90concat(jr90concat(jr90concat(jgetf90name9090cGDObject(l90anyType), jr90str("/")), jr90strI(jgetf90animation9090cGDObject(l90anyType))), jr90str("/")), l90point90j1)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90base90j1 := jif90N125126();
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90xy = NIL) THEN
            RETURN l90base90j1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90x90j1 := jr90d((jr90d2f(jr90d(jr90d2f(((l90xy.a[0] - l90xy.a[2]))))) * jgetf90scaleX9090cGDObject(l90anyType)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90y90j1 := jr90d((jr90d2f(jr90d(jr90d2f(((l90xy.a[1] - l90xy.a[3]))))) * jgetf90scaleY9090cGDObject(l90anyType)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90angle := Math9090s90toRadians9019090hI(jm90Angle9009090h9090cGDObject(l90anyType));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90offset90j1 := jif90N125488();
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (l90base90j1 + jr90l2i(Math9090s90round9019090hD(l90offset90j1)));
    RETURN 0;
END m90spriteWorldPoint9039090pOTZ90rI;
(*jparams GDInstructionState__m_pointOffset_4__pOTII_rI GDGameLayer,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pointOffset9049090pOTII90rI*(l90layer90j2: Object; l90point90j1: Object; l90axis: INTEGER; l90fallback: INTEGER): INTEGER;
  VAR
    l90key: Object;
  PROCEDURE jif90N12599994(): INTEGER;
  BEGIN
    IF jm90containsKey9019090hT9090cHashMap(this.f90spritePoints, l90key) THEN RETURN jr90elemIntArray(jr90toIntArray(jm90get9019090hT9090cHashMap(this.f90spritePoints, l90key)), l90axis) ELSE RETURN l90fallback END;
  END jif90N12599994;
BEGIN
        IF jm90isEmpty9009090h9090cHashMap(this.f90spritePoints) THEN
            RETURN l90fallback;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90key := jr90concat(jr90concat(jr90concat(jr90concat(jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)), jr90str("/")), jr90strI(jgetf90animation9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)))), jr90str("/")), l90point90j1);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jif90N12599994();
    RETURN 0;
END m90pointOffset9049090pOTII90rI;
(*jparams GDInstructionState__m_pointerDown_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pointerDown9019090pT90rZ*(l90name: Object): BOOLEAN;
  VAR
    l90code: INTEGER;
  PROCEDURE ^ jif90N1263199(): INTEGER;
  PROCEDURE ^ jif90N126345(): INTEGER;
  PROCEDURE jif90N1263199(): INTEGER;
  BEGIN
    IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Right"), l90name) THEN RETURN 3 ELSE RETURN jif90N126345() END;
  END jif90N1263199;
  PROCEDURE jif90N126345(): INTEGER;
  BEGIN
    IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Middle"), l90name) THEN RETURN 2 ELSE RETURN 1 END;
  END jif90N126345;
BEGIN
        l90code := jif90N1263199();
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (GDInstructionState9090u90pointerDown9009090h(this.jself) & (this.f90pressedButton = l90code));
    RETURN FALSE;
END m90pointerDown9019090pT90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90pressNumber9009090p90rJ*(): LONGINT;
BEGIN
        RETURN this.f90pressNumber;
    RETURN 0;
END m90pressNumber9009090p90rJ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90touchBeganOnSide9029090pZI90rZ*(l90left: BOOLEAN; l90width: INTEGER): BOOLEAN;
  VAR
    l90id90j1: Object;
    jfi90N126561: INTEGER;
    jfit90N126561: Object;
BEGIN
        jfit90N126561 := jm90iterator9009090h(this.f90touchStarts);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N126561 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N126561) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90id90j1 := jm90next9009090h9090cIterator(jfit90N126561);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90containsKey9019090hO9090cHashMap(this.f90pressedPoints, l90id90j1) & (((jm90getX9009090h9090cGPoint(jm90get9019090hO9090cHashMap(this.f90pressedPoints, l90id90j1)) < jr90idiv(l90width, 2))) = l90left)) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90touchBeganOnSide9029090pZI90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90pointerDown9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cHashMap(this.f90pressedPoints));
    RETURN FALSE;
END m90pointerDown9009090p90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90randomIndex9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90randomIndex;
    RETURN 0;
END m90randomIndex9009090p90rI;
(*jparams GDInstructionState__m_chooseRandom_2__pOI_rZ BasicArrayList,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90chooseRandom9029090pOI90rZ*(l90layers: Object; l90visibility: INTEGER): BOOLEAN;
  VAR
    l90count: INTEGER;
    l90layer90j2: Object;
    l90index: INTEGER;
BEGIN
        l90count := 0;
        this.f90randomIndex := 0;
        l90index := 0;
        LOOP
            IF ~((l90index < jm90size9009090h9090cBasicArrayList(l90layers))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90index));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2) OR (((l90visibility # 0) & (((l90visibility > 0)) # jm90isVisible9009090h9090cGDGameLayer(l90layer90j2))))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90count := l90count + 1;
            IF ((Math9090s90random9009090h() * jr90d(jr90d(l90count))) < jr90d(1.0D0)) THEN
                this.f90randomIndex := l90index;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
            l90index := l90index + 1;
        END;
        RETURN (l90count > 0);
    RETURN FALSE;
END m90chooseRandom9029090pOI90rZ;
(*jparams GDInstructionState__m_pressedCenter_3__pOZI_rI BasicArrayList,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pressedCenter9039090pOZI90rI*(l90objects: Object; l90horizontal: BOOLEAN; l90fallback: INTEGER): INTEGER;
  VAR
    l90layer90j2: Object;
    l90index: INTEGER;
  PROCEDURE jif90N127550(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) ELSE RETURN jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) END;
  END jif90N127550;
BEGIN
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cBasicArrayList(l90objects)) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90objects, l90index));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF GDInstructionState9090u90pressing9019090hO(this.jself, l90layer90j2) THEN
                RETURN jif90N127550();
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90fallback;
    RETURN 0;
END m90pressedCenter9039090pOZI90rI;
PROCEDURE (VAR this: GDInstructionStateDesc) m90startingSelectors9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN ((this.f90selectorStart >= 0) & (this.f90selectorStart = this.f90frameIndex));
    RETURN FALSE;
END m90startingSelectors9009090p90rZ;
(*jparams GDInstructionState__m_updateSelector_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateSelector9019090pO90rV*(l90layer90j2: Object);
  VAR
    l90point: Object;
    l90index: INTEGER;
BEGIN
        IF (this.f90selectorStart < 0) THEN
            this.f90selectorStart := this.f90frameIndex;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90chosen9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer90j2)), 0);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cArrayList(this.f90clickEnds)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90point := jm90get9019090hI9090cArrayList(this.f90clickEnds, l90index);
            IF jr90exc # NIL THEN RETURN END;
            IF (GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickStarts, l90index)) & GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, l90point)) THEN
                jm90click9029090hII9090cGDLevelSelector(jgetf90selector9090cGDGameLayer(l90layer90j2), (jm90getX9009090h9090cGPoint(l90point) - jm90getXP9009090h9090cGDGameLayer(l90layer90j2)), (jm90getY9009090h9090cGPoint(l90point) - jm90getYP9009090h9090cGDGameLayer(l90layer90j2)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateSelector9019090pO90rV;
(*jparams GDInstructionState__m_pressingAny_1__pO_rZ BasicArrayList*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pressingAny9019090pO90rZ*(l90objects: Object): BOOLEAN;
  VAR
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90objects)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF GDInstructionState9090u90pressing9019090hO(this.jself, jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90objects, l90i))) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90pressingAny9019090pO90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasPointerInput9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN ((~jm90isEmpty9009090h9090cHashMap(this.f90pressedPoints)) OR (~jm90isEmpty9009090h9090cArrayList(this.f90clickEnds)));
    RETURN FALSE;
END m90hasPointerInput9009090p90rZ;
(*jparams GDInstructionState__m_updateSwitch_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateSwitch9029090pOZ90rV*(l90layer90j2: Object; l90initial90j1: BOOLEAN);
  VAR
    l90value90j1: BOOLEAN;
BEGIN
        l90value90j1 := jm90booleanValue9009090h9090cBoolean(jm90getOrDefault9029090hOZ9090cWeakHashMap(this.f90switches, l90layer90j2, l90initial90j1));
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hOZ9090cWeakHashMap(this.f90previousSwitches, l90layer90j2, l90value90j1);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90switches, l90layer90j2)) THEN
            GDInstructionState9090u90setSwitch9029090hOZ(this.jself, l90layer90j2, l90value90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF GDInstructionState9090u90clicked9019090hO(this.jself, l90layer90j2) THEN
            GDInstructionState9090u90setSwitch9029090hOZ(this.jself, l90layer90j2, (~l90value90j1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateSwitch9029090pOZ90rV;
(*jparams GDInstructionState__m_setSwitch_2__pOZ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90setSwitch9029090pOZ90rV*(l90layer90j2: Object; l90checked: BOOLEAN);
  PROCEDURE jif90N1299372(): INTEGER;
  BEGIN
    IF l90checked THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N1299372;
BEGIN
        jm90put9029090hOZ9090cWeakHashMap(this.f90switches, l90layer90j2, l90checked);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90setAnimation9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2), jm90getAnimationFromIndex9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2), jif90N1299372())) THEN
            jm90resetAnimation9009090h9090cGDGameLayer(l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setSwitch9029090pOZ90rV;
(*jparams GDInstructionState__m_checked_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90checked9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
BEGIN
        RETURN jm90booleanValue9009090h9090cBoolean(jm90getOrDefault9029090hOZ9090cWeakHashMap(this.f90switches, l90layer90j2, FALSE));
    RETURN FALSE;
END m90checked9019090pO90rZ;
(*jparams GDInstructionState__m_justSwitched_2__pOZ_rZ GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90justSwitched9029090pOZ90rZ*(l90layer90j2: Object; l90value90j1: BOOLEAN): BOOLEAN;
BEGIN
        RETURN ((GDInstructionState9090u90checked9019090hO(this.jself, l90layer90j2) = l90value90j1) & (jm90booleanValue9009090h9090cBoolean(jm90getOrDefault9029090hOZ9090cWeakHashMap(this.f90previousSwitches, l90layer90j2, FALSE)) # l90value90j1));
    RETURN FALSE;
END m90justSwitched9029090pOZ90rZ;
(*jparams GDInstructionState__m_registerTouchStick_3__pITO_rV _,String,BasicArrayList*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90registerTouchStick9039090pITO90rV*(l90player: INTEGER; l90identifier: Object; l90layers: Object);
BEGIN
        jm90put9029090hTO9090cHashMap(this.f90touchSticks, jr90concat(jr90concat(jr90strI(l90player), jr90str(":")), l90identifier), l90layers);
        IF jr90exc # NIL THEN RETURN END;
END m90registerTouchStick9039090pITO90rV;
(*jparams GDInstructionState__m_touchStick_3__pITZ_rD _,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90touchStick9039090pITZ90rD*(l90player: INTEGER; l90identifier: Object; l90angle90j1: BOOLEAN): LONGREAL;
  VAR
    l90layers: Object;
    l90layer90j2: Object;
    l90index: INTEGER;
  PROCEDURE jif90N130586(): LONGREAL;
  BEGIN
    IF l90angle90j1 THEN RETURN GDInstructionState9090u90joystick9029090hOZ(this.jself, jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, 0)), TRUE) ELSE RETURN 0 END;
  END jif90N130586;
BEGIN
        l90layers := jm90get9019090hT9090cHashMap(this.f90touchSticks, jr90concat(jr90concat(jr90strI(l90player), jr90str(":")), l90identifier));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90layers = NIL) OR (jm90size9009090h9090cBasicArrayList(l90layers) = 0)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cBasicArrayList(l90layers)) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90index));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (GDInstructionState9090u90stickPosition9019090hO(this.jself, l90layer90j2) # this.f90idlePoint) THEN
                RETURN GDInstructionState9090u90joystick9029090hOZ(this.jself, l90layer90j2, l90angle90j1);
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N130586();
    RETURN 0.0D0;
END m90touchStick9039090pITZ90rD;
(*jparams GDInstructionState__m_stickPosition_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90stickPosition9019090pO90rO*(l90layer90j2: Object): Object;
  VAR
    l90id90j1: Object;
    jfi90N130742: INTEGER;
    jfit90N130742: Object;
BEGIN
        jfit90N130742 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90pressedPoints));
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N130742 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N130742) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90id90j1 := jm90next9009090h9090cIterator(jfit90N130742);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hO9090cHashMap(this.f90pressedPoints, l90id90j1)) & jm90containsKey9019090hO9090cHashMap(this.f90touchPoints, l90id90j1)) THEN
                RETURN jm90get9019090hO9090cHashMap(this.f90touchPoints, l90id90j1);
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN this.f90idlePoint;
    RETURN NIL;
END m90stickPosition9019090pO90rO;
(*jparams GDInstructionState__m_joystick_2__pOZ_rD GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90joystick9029090pOZ90rD*(l90layer90j2: Object; l90angle90j1: BOOLEAN): LONGREAL;
  VAR
    l90point: Object;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90radius: LONGREAL;
  PROCEDURE ^ jif90N131158(): LONGREAL;
  PROCEDURE ^ jif90N131632(): LONGREAL;
  PROCEDURE jif90N131158(): LONGREAL;
  BEGIN
    IF l90angle90j1 THEN RETURN jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cHashMap(this.f90stickAngles, l90layer90j2, 0.0D0)) ELSE RETURN 0 END;
  END jif90N131158;
  PROCEDURE jif90N131632(): LONGREAL;
  BEGIN
    IF l90angle90j1 THEN RETURN jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hOD9090cHashMap(this.f90stickAngles, l90layer90j2, 0.0D0)) ELSE RETURN Math9090s90min9029090hID(1, (Math9090s90hypot9029090hDD(l90x90j1, l90y90j1) / l90radius)) END;
  END jif90N131632;
BEGIN
        l90point := GDInstructionState9090u90stickPosition9019090hO(this.jself, l90layer90j2);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90point = this.f90idlePoint) THEN
            RETURN jif90N131158();
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90x90j1 := jr90d((jm90getX9009090h9090cGPoint(l90point) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2))));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90y90j1 := jr90d((jm90getY9009090h9090cGPoint(l90point) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2))));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90radius := Math9090s90max9029090hID(1, (jr90d(Math9090s90min9029090hII(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)), jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)))) * 0.5D0));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90x90j1 # jr90d(0.0D0)) OR (l90y90j1 # jr90d(0.0D0))) THEN
            jm90put9029090hOD9090cHashMap(this.f90stickAngles, l90layer90j2, Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90y90j1, l90x90j1)));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N131632();
    RETURN 0.0D0;
END m90joystick9029090pOZ90rD;
(*jparams GDInstructionState__m_activateJoystick_2__pOO_rV GDGameLayer,GDExtensionObjectList*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90activateJoystick9029090pOO90rV*(l90layer90j2: Object; l90pad: Object);
  VAR
    l90handle: Object;
    l90radians: LONGREAL;
    l90distance: LONGREAL;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        IF (~jm90containsKey9019090hO9090cHashMap(this.f90joystickPads, l90layer90j2)) THEN
            jm90put9029090hOO9090cHashMap(this.f90joystickPads, l90layer90j2, jm90create9049090hOIIT9090cGDExtensionObjectList(l90pad, this.jself, jm90getXP9009090h9090cGDGameLayer(l90layer90j2), jm90getYP9009090h9090cGDGameLayer(l90layer90j2), jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90handle := jm90get9019090hO9090cHashMap(this.f90joystickPads, l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
        l90radians := Math9090s90toRadians9019090hD(GDInstructionState9090u90joystick9029090hOZ(this.jself, l90layer90j2, TRUE));
        IF jr90exc # NIL THEN RETURN END;
        l90distance := ((GDInstructionState9090u90joystick9029090hOZ(this.jself, l90layer90j2, FALSE) * jr90d(Math9090s90min9029090hII(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)), jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2))))) * 0.5D0);
        IF jr90exc # NIL THEN RETURN END;
        l90x := ((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) - jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90handle)), 2)) + jr90l2i(Math9090s90round9019090hD((l90distance * Math9090s90cos9019090hD(l90radians)))));
        IF jr90exc # NIL THEN RETURN END;
        l90y := ((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) - jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90handle)), 2)) + jr90l2i(Math9090s90round9019090hD((l90distance * Math9090s90sin9019090hD(l90radians)))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setPosition9039090hIII9090cGDGameLayer(l90handle, l90x, l90y, (jm90getZP9009090h9090cGDGameLayer(l90layer90j2) + 1));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateGDObject9019090hI9090cGDGameLayer(l90handle, 0);
        IF jr90exc # NIL THEN RETURN END;
END m90activateJoystick9029090pOO90rV;
(*jparams GDInstructionState__m_pressingX_1__pO_rI GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pressingX9019090pO90rI*(l90layer90j2: Object): INTEGER;
  VAR
    l90point: Object;
    l90id90j1: Object;
    jfi90N1327499: INTEGER;
    jfit90N1327499: Object;
BEGIN
        jfit90N1327499 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90pressedPoints));
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N1327499 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1327499) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90id90j1 := jm90next9009090h9090cIterator(jfit90N1327499);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hO9090cHashMap(this.f90pressedPoints, l90id90j1)) & jm90containsKey9019090hO9090cHashMap(this.f90touchPoints, l90id90j1)) THEN
                l90point := jm90get9019090hO9090cHashMap(this.f90touchPoints, l90id90j1);
                IF jr90exc # NIL THEN RETURN 0 END;
                RETURN jm90sliderCoordinate9039090hIIZ9090cGDGameLayer(l90layer90j2, jm90getX9009090h9090cGPoint(l90point), jm90getY9009090h9090cGPoint(l90point), TRUE);
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        RETURN jm90getXP9009090h9090cGDGameLayer(l90layer90j2);
    RETURN 0;
END m90pressingX9019090pO90rI;
(*jparams GDInstructionState__m_pressedOutside_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pressedOutside9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
  VAR
    l90id90j1: Object;
    jfi90N1330996: INTEGER;
    jfit90N1330996: Object;
BEGIN
        jfit90N1330996 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90pressedPoints));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N1330996 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1330996) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90id90j1 := jm90next9009090h9090cIterator(jfit90N1330996);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hO9090cHashMap(this.f90pressedPoints, l90id90j1)) & jm90containsKey9019090hO9090cHashMap(this.f90touchPoints, l90id90j1)) & (~GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hO9090cHashMap(this.f90touchPoints, l90id90j1)))) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90pressedOutside9019090pO90rZ;
(*jparams GDInstructionState__m_pressing_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pressing9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
  VAR
    l90id90j1: Object;
    jfi90N133378: INTEGER;
    jfit90N133378: Object;
BEGIN
        jfit90N133378 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90pressedPoints));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N133378 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N133378) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90id90j1 := jm90next9009090h9090cIterator(jfit90N133378);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hO9090cHashMap(this.f90pressedPoints, l90id90j1)) & GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hO9090cHashMap(this.f90touchPoints, l90id90j1))) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90pressing9019090pO90rZ;
(*jparams GDInstructionState__m_overPointer_3__pOII_rZ GDGameLayer,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90overPointer9039090pOII90rZ*(l90layer90j2: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90point: Object;
    jfi90N133627: INTEGER;
    jfit90N133627: Object;
BEGIN
        jfit90N133627 := jm90iterator9009090h(this.f90clickEnds);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N133627 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N133627) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90point := jm90next9009090h9090cIterator(jfit90N133627);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, l90point) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF (~jm90isEmpty9009090h9090cArrayList(this.f90clickEnds)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN GDInstructionState9090u90hovered9039090hOII(this.jself, l90layer90j2, l90x, l90y);
    RETURN FALSE;
END m90overPointer9039090pOII90rZ;
(*jparams GDInstructionState__m_hovered_3__pOII_rZ GDGameLayer,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90hovered9039090pOII90rZ*(l90layer90j2: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90point: Object;
    jfi90N1339968: INTEGER;
    jfit90N1339968: Object;
BEGIN
        IF (~GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N1339968 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90touchPoints));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N1339968 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1339968) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90point := jm90next9009090h9090cIterator(jfit90N1339968);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, l90point) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jm90hasPathOrigin9009090h9090cGDGameLayer(l90layer90j2) THEN
            RETURN jm90pathContains9029090hII9090cGDGameLayer(l90layer90j2, l90x, l90y);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(RectangleCollisionUtil9090s90getInstance9009090h(), jm90getXP9009090h9090cGDGameLayer(l90layer90j2), jm90hitTop9009090h9090cGDGameLayer(l90layer90j2), jm90getX29009090h9090cGDGameLayer(l90layer90j2), jm90hitBottom9009090h9090cGDGameLayer(l90layer90j2), l90x, l90y);
    RETURN FALSE;
END m90hovered9039090pOII90rZ;
(*jparams GDInstructionState__m_clickedIndex_1__pO_rI BasicArrayList*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90clickedIndex9019090pO90rI*(l90layers: Object): INTEGER;
  VAR
    l90layer90j2: Object;
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90layers)) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2)) & GDInstructionState9090u90clicked9019090hO(this.jself, l90layer90j2)) THEN
                RETURN l90i;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (-1);
    RETURN 0;
END m90clickedIndex9019090pO90rI;
(*jparams GDInstructionState__m_updateInputFocus_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateInputFocus9019090pO90rV*(l90layer90j2: Object);
  VAR
    l90last: INTEGER;
    l90focused: BOOLEAN;
BEGIN
        IF (~jm90isEmpty9009090h9090cArrayList(this.f90clickEnds)) THEN
            l90last := (jm90size9009090h9090cArrayList(this.f90clickEnds) - 1);
            IF jr90exc # NIL THEN RETURN END;
            l90focused := (((jm90isVisible9009090h9090cGDGameLayer(l90layer90j2) & jgetf90sceneLayerVisible9090cGDGameLayer(l90layer90j2)) & GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickStarts, l90last))) & GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickEnds, l90last)));
            IF jr90exc # NIL THEN RETURN END;
            jm90setFocus9019090hZ9090cGDAnimationBehaviorBase(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(jm90getDimensionalBehavior9009090h9090cGDGameLayer(l90layer90j2)), l90focused);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateInputFocus9019090pO90rV;
(*jparams GDInstructionState__s_insideChoice_4__pOOAII GDGameLayer,GPoint,_,_*)
PROCEDURE GDInstructionState9090s90insideChoice9049090pOOAII*(l90layer90j2: Object; l90point: Object; l90bounds: JIntArray; l90start90j1: INTEGER): BOOLEAN;
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
BEGIN
    GDInstructionState9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        l90x := (((jm90getX9009090h9090cGPoint(l90point) - jm90getXP9009090h9090cGDGameLayer(l90layer90j2))) * l90bounds.a[0]);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90y := (((jm90getY9009090h9090cGPoint(l90point) - jm90getYP9009090h9090cGDGameLayer(l90layer90j2))) * l90bounds.a[1]);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90width := jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90height := jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN ((((l90x >= (l90bounds.a[l90start90j1] * l90width)) & (l90x < (((l90bounds.a[l90start90j1] + l90bounds.a[(l90start90j1 + 2)])) * l90width))) & (l90y >= (l90bounds.a[(l90start90j1 + 1)] * l90height))) & (l90y < (((l90bounds.a[(l90start90j1 + 1)] + l90bounds.a[(l90start90j1 + 3)])) * l90height)));
    RETURN FALSE;
END GDInstructionState9090s90insideChoice9049090pOOAII;
(*jparams GDInstructionState__m_dialogCoordinate_2__pOZ_rI GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90dialogCoordinate9029090pOZ90rI*(l90layer90j2: Object; l90horizontal: BOOLEAN): INTEGER;
  VAR
    l90index: INTEGER;
    l90start90j2: Object;
    l90end90j1: Object;
  PROCEDURE jif90N136212(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN (jm90getX9009090h9090cGPoint(l90end90j1) - jm90getXP9009090h9090cGDGameLayer(l90layer90j2)) ELSE RETURN (jm90getY9009090h9090cGPoint(l90end90j1) - jm90getYP9009090h9090cGDGameLayer(l90layer90j2)) END;
  END jif90N136212;
BEGIN
        IF jm90isEmpty9009090h9090cArrayList(this.f90clickEnds) THEN
            RETURN (-1);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90index := (jm90size9009090h9090cArrayList(this.f90clickEnds) - 1);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90start90j2 := jm90get9019090hI9090cArrayList(this.f90clickStarts, l90index);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((((jm90getX9009090h9090cGPoint(l90start90j2) < jm90getXP9009090h9090cGDGameLayer(l90layer90j2)) OR (jm90getX9009090h9090cGPoint(l90start90j2) >= jm90getX29009090h9090cGDGameLayer(l90layer90j2))) OR (jm90getY9009090h9090cGPoint(l90start90j2) < jm90getYP9009090h9090cGDGameLayer(l90layer90j2))) OR (jm90getY9009090h9090cGPoint(l90start90j2) >= jm90getY29009090h9090cGDGameLayer(l90layer90j2))) THEN
            RETURN (-1);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90end90j1 := jm90get9019090hI9090cArrayList(this.f90clickEnds, l90index);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jif90N136212();
    RETURN 0;
END m90dialogCoordinate9029090pOZ90rI;
(*jparams GDInstructionState__m_titleHit_2__pOAI_rI GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90titleHit9029090pOAI90rI*(l90layer90j2: Object; l90bounds: JIntArray): INTEGER;
  VAR
    l90start90j1: INTEGER;
    l90i: INTEGER;
BEGIN
        IF (~GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)))) THEN
            RETURN (-1);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90clickEnds)) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90start90j1 := 2;
        WHILE ((l90start90j1 + 3) < jr90alen(l90bounds)) DO
            IF jr90exc # NIL THEN RETURN 0 END;
                IF (GDInstructionState9090s90insideChoice9049090hOOAII(l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickStarts, l90i), l90bounds, l90start90j1) & GDInstructionState9090s90insideChoice9049090hOOAII(l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickEnds, l90i), l90bounds, l90start90j1)) THEN
                    RETURN jr90idiv(((l90start90j1 - 2)), 4);
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
            l90start90j1 := (l90start90j1 + 4);
            IF jr90exc # NIL THEN RETURN 0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (-1);
    RETURN 0;
END m90titleHit9029090pOAI90rI;
(*jparams GDInstructionState__m_choiceClicked_2__pOAI_rZ GDGameLayer,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90choiceClicked9029090pOAI90rZ*(l90layer90j2: Object; l90bounds: JIntArray): BOOLEAN;
  VAR
    l90start90j1: INTEGER;
    l90i: INTEGER;
BEGIN
        IF (~GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90clickEnds)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90start90j1 := 2;
        WHILE ((l90start90j1 + 3) < jr90alen(l90bounds)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
                IF (GDInstructionState9090s90insideChoice9049090hOOAII(l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickStarts, l90i), l90bounds, l90start90j1) & GDInstructionState9090s90insideChoice9049090hOOAII(l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickEnds, l90i), l90bounds, l90start90j1)) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            l90start90j1 := (l90start90j1 + 4);
            IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90choiceClicked9029090pOAI90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasDialogueClick9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cArrayList(this.f90clickEnds));
    RETURN FALSE;
END m90hasDialogueClick9009090p90rZ;
(*jparams GDInstructionState__m_clicked_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90clicked9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
  VAR
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90clickEnds)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickStarts, l90i)) & GDInstructionState9090u90inside9029090hOO(this.jself, l90layer90j2, jm90get9019090hI9090cArrayList(this.f90clickEnds, l90i))) THEN
                this.f90clickedObject := jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90clicked9019090pO90rZ;
(*jparams GDInstructionState__m_groupCoordinate_3__pOIZ_rI GDGameLayer,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90groupCoordinate9039090pOIZ90rI*(l90layer90j2: Object; l90pixel: INTEGER; l90horizontal: BOOLEAN): INTEGER;
  VAR
    l90name: Object;
    l90util: Object;
    l90center90j1: INTEGER;
  PROCEDURE jif90N1407996(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90SceneWindowWidth9009090h9090cGDUtil(l90util) ELSE RETURN jm90SceneWindowHeight9009090h9090cGDUtil(l90util) END;
  END jif90N1407996;
BEGIN
        l90name := jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2));
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((~this.f90groupCamera) OR (~jm90containsKey9019090hT9090cHashMap(this.f90followedViews, l90name))) THEN
            RETURN l90pixel;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90util := GDUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90center90j1 := jr90idiv((jif90N1407996()), 2);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN ((GDInstructionState9090u90projectedOrigin9029090hTZ(this.jself, l90name, l90horizontal) + l90center90j1) + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(((l90pixel - l90center90j1)))) / GDInstructionState9090u90cameraZoom9019090hT(this.jself, l90name)))));
    RETURN 0;
END m90groupCoordinate9039090pOIZ90rI;
(*jparams GDInstructionState__m_overNamedObjects_4__pOOTO_rZ GDSceneGlobals,GDGlobals,String,GPoint*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90overNamedObjects9049090pOOTO90rZ*(l90scene: Object; l90game: Object; l90name: Object; l90point: Object): BOOLEAN;
  VAR
    l90members: Object;
    l90x: INTEGER;
    l90y: INTEGER;
    l90item: Object;
    jfi90N141268: INTEGER;
    jfit90N141268: Object;
BEGIN
        l90members := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90name, l90members);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isEmpty9009090h9090cArrayList(l90members) THEN
            jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90game, l90name, l90members);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N141268 := jm90iterator9009090h(l90members);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N141268 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N141268) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90item := jm90next9009090h9090cIterator(jfit90N141268);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jm90isDestroyed9009090h9090cGDGameLayer(l90item) OR (~jm90isVisible9009090h9090cGDGameLayer(l90item))) OR (~GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item))))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90x := GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90item, jm90getX9009090h9090cGPoint(l90point), TRUE);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90y := GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90item, jm90getY9009090h9090cGPoint(l90point), FALSE);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (jgetf90viewControl9090cGDGameLayer(l90item) # GDViewControl9090sget90EMPTY()) THEN
                IF jm90contains9029090hII9090cGDViewControl(jgetf90viewControl9090cGDGameLayer(l90item), (l90x - jm90getXP9009090h9090cGDGameLayer(l90item)), (l90y - jm90getYP9009090h9090cGDGameLayer(l90item))) THEN
                    RETURN TRUE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSIF ((((l90x >= jm90getXP9009090h9090cGDGameLayer(l90item)) & (l90x < jm90getX29009090h9090cGDGameLayer(l90item))) & (l90y >= jm90getYP9009090h9090cGDGameLayer(l90item))) & (l90y < jm90getY29009090h9090cGDGameLayer(l90item))) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90overNamedObjects9049090pOOTO90rZ;
(*jparams GDInstructionState__m_usesGroupCamera_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90usesGroupCamera9019090pT90rZ*(l90layer90j1: Object): BOOLEAN;
BEGIN
        RETURN (this.f90groupCamera & jm90containsKey9019090hT9090cHashMap(this.f90followedViews, l90layer90j1));
    RETURN FALSE;
END m90usesGroupCamera9019090pT90rZ;
(*jparams GDInstructionState__m_dragCancelled_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90dragCancelled9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
BEGIN
        RETURN jm90contains9019090hO9090cHashSet(this.f90cancelledDrags, l90layer90j2);
    RETURN FALSE;
END m90dragCancelled9019090pO90rZ;
(*jparams GDInstructionState__m_cancelDrag_3__pOJT_rV GDGameLayer,_,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90cancelDrag9039090pOJT90rV*(l90layer90j2: Object; l90duration: LONGINT; l90easing: Object);
  VAR
    l90origin: Object;
BEGIN
        l90origin := jm90get9019090hO9090cWeakHashMap(this.f90dragOrigins, l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
        IF (((((l90origin = NIL) OR (jgetf90anyType9090cDragOrigin(l90origin) # jgetf90gdObject9090cGDGameLayer(l90layer90j2))) OR jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2)) OR GDInstructionState9090u90dragging9029090hOT(this.jself, l90layer90j2, jgetf90behavior9090cDragOrigin(l90origin))) OR jm90containsKey9019090hO9090cHashMap(this.f90dragReturns, l90layer90j2)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90startPosition9089090hOTIITJJZ9090cGDPositionTweens(this.f90tweens, l90layer90j2, GDInstructionState9090sget90RETURN90TWEEN(), jgetf90x9090cDragOrigin(l90origin), jgetf90y9090cDragOrigin(l90origin), l90easing, GDInstructionState9090u90sceneTime9009090h(this.jself), Math9090s90max9029090hIJ(0, l90duration), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90enableBehavior9039090hOTZ(this.jself, l90layer90j2, jgetf90behavior9090cDragOrigin(l90origin), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hOO9090cHashMap(this.f90dragReturns, l90layer90j2, l90origin);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hO9090cWeakHashMap(this.f90dragOrigins, l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
END m90cancelDrag9039090pOJT90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90finishDragReturns9009090p90rV*();
  VAR
    l90layers90j1: Object;
    l90layer90j2: Object;
    l90origin: Object;
BEGIN
        IF jm90isEmpty9009090h9090cHashMap(this.f90dragReturns) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90layers90j1 := jm90iterator9009090h9090cSet(jm90keySet9009090h9090cHashMap(this.f90dragReturns));
        IF jr90exc # NIL THEN RETURN END;
        WHILE jm90hasNext9009090h9090cIterator(l90layers90j1) DO
            IF jr90exc # NIL THEN RETURN END;
            l90layer90j2 := jm90next9009090h9090cIterator(l90layers90j1);
            IF jr90exc # NIL THEN RETURN END;
            l90origin := jm90get9019090hO9090cHashMap(this.f90dragReturns, l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2) OR (jgetf90gdObject9090cGDGameLayer(l90layer90j2) # jgetf90anyType9090cDragOrigin(l90origin))) THEN
                jm90remove9009090h9090cIterator(l90layers90j1);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90finished9029090hOT9090cGDPositionTweens(this.f90tweens, l90layer90j2, GDInstructionState9090sget90RETURN90TWEEN()) THEN
                GDInstructionState9090u90enableBehavior9039090hOTZ(this.jself, l90layer90j2, jgetf90behavior9090cDragOrigin(l90origin), TRUE);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cHashSet(this.f90cancelledDrags, l90layer90j2);
                IF jr90exc # NIL THEN RETURN END;
                jm90remove9009090h9090cIterator(l90layers90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90finishDragReturns9009090p90rV;
(*jparams GDInstructionState__m_dragging_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90dragging9029090pOT90rZ*(l90layer90j2: Object; l90behavior: Object): BOOLEAN;
  VAR
    l90drag: Object;
    jfi90N144435: INTEGER;
    jfit90N144435: Object;
BEGIN
        jfit90N144435 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90drags));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N144435 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N144435) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90drag := jm90next9009090h9090cIterator(jfit90N144435);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jgetf90layer9090cDrag(l90drag) = l90layer90j2) & jm90equals9019090hT9090cString(l90behavior, jgetf90behavior9090cDrag(l90drag))) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90dragging9029090pOT90rZ;
(*jparams GDInstructionState__m_dropped_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90dropped9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
BEGIN
        RETURN jm90contains9019090hO9090cHashSet(this.f90dropped, l90layer90j2);
    RETURN FALSE;
END m90dropped9019090pO90rZ;
(*jparams GDInstructionState__m_beginDrag_5__pIOTDD_rV _,BasicArrayList,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90beginDrag9059090pIOTDD90rV*(l90id90j2: INTEGER; l90candidates: Object; l90behavior: Object; l90originX90j1: LONGREAL; l90originY90j1: LONGREAL);
  VAR
    l90point: Object;
    l90selected: INTEGER;
    l90layer90j2: Object;
    l90active90j1: Object;
    jfi90N145313: INTEGER;
    jfit90N145313: Object;
BEGIN
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90pressedPoints, l90id90j2)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90point := jm90get9019090hI9090cHashMap(this.f90pressedPoints, l90id90j2);
        IF jr90exc # NIL THEN RETURN END;
        l90selected := GDInstructionState9090u90pickAt9039090hOII(this.jself, l90candidates, (jm90getX9009090h9090cGPoint(l90point) + jr90l2i(Math9090s90round9019090hD(l90originX90j1))), (jm90getY9009090h9090cGPoint(l90point) + jr90l2i(Math9090s90round9019090hD(l90originY90j1))));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90selected < 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90candidates, l90selected));
        IF jr90exc # NIL THEN RETURN END;
        IF ((~GDInstructionState9090u90enabled9029090hOT(this.jself, l90layer90j2, l90behavior)) OR (~jm90isVisible9009090h9090cGDGameLayer(l90layer90j2))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90containsKey9019090hI9090cHashMap(this.f90drags, l90id90j2) & (jm90getZP9009090h9090cGDGameLayer(jgetf90layer9090cDrag(jm90get9019090hI9090cHashMap(this.f90drags, l90id90j2))) > jm90getZP9009090h9090cGDGameLayer(l90layer90j2))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jfit90N145313 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90drags));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N145313 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N145313) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90active90j1 := jm90next9009090h9090cIterator(jfit90N145313);
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90layer9090cDrag(l90active90j1) = l90layer90j2) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90put9029090hOO9090cWeakHashMap(this.f90dragOrigins, l90layer90j2, DragOrigin9090new9029090hOT(l90layer90j2, l90behavior));
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hIO9090cHashMap(this.f90drags, l90id90j2, Drag9090new9049090hOTII(l90layer90j2, l90behavior, GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90layer90j2, jm90getX9009090h9090cGPoint(l90point), TRUE), GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90layer90j2, jm90getY9009090h9090cGPoint(l90point), FALSE)));
        IF jr90exc # NIL THEN RETURN END;
END m90beginDrag9059090pIOTDD90rV;
(*jparams GDInstructionState__m_startTouch_2__pIO_rV _,GPoint*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90startTouch9029090pIO90rV*(l90id90j2: INTEGER; l90point: Object);
BEGIN
        jm90pressed9029090hIO9090cGDRelativePointer(this.f90relativePointer, l90id90j2, l90point);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90drags, l90id90j2);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pressedButton := jm90latestButton9009090h9090cGDPointer(GDPointer9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90pressedButton = 1) THEN
            GDInstructionState9090u90controlInput9049090hIOZZ(this.jself, l90id90j2, l90point, TRUE, FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90pressNumber := this.f90pressNumber + 1;
        this.f90touchStarted := TRUE;
        IF (this.f90pressedButton = 1) THEN
            jm90begin9039090hIOJ9090cSwipe(this.f90swipe, l90id90j2, l90point, this.f90sceneMillis);
            IF jr90exc # NIL THEN RETURN END;
            jm90begin9039090hIOJ9090cSwipe(this.f90objectSwipe, l90id90j2, l90point, this.f90sceneMillis);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hI9090cArrayList(this.f90touchStarts, l90id90j2);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hIO9090cHashMap(this.f90pressedPoints, l90id90j2, l90point);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hIO9090cHashMap(this.f90touchPoints, l90id90j2, l90point);
        IF jr90exc # NIL THEN RETURN END;
END m90startTouch9029090pIO90rV;
(*jparams GDInstructionState__m_moveTouch_3__pIOZ_rV _,GPoint,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90moveTouch9039090pIOZ90rV*(l90id90j2: INTEGER; l90point: Object; l90ended: BOOLEAN);
  VAR
    l90drag: Object;
    l90previous: Object;
BEGIN
        GDInstructionState9090u90controlInput9049090hIOZZ(this.jself, l90id90j2, l90point, FALSE, l90ended);
        IF jr90exc # NIL THEN RETURN END;
        jm90move9059090hIOZJJ9090cSwipe(this.f90swipe, l90id90j2, l90point, l90ended, this.f90sceneMillis, this.f90frameIndex);
        IF jr90exc # NIL THEN RETURN END;
        jm90move9059090hIOZJJ9090cSwipe(this.f90objectSwipe, l90id90j2, l90point, l90ended, this.f90sceneMillis, this.f90frameIndex);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90containsKey9019090hI9090cHashMap(this.f90drags, l90id90j2) THEN
            l90drag := jm90get9019090hI9090cHashMap(this.f90drags, l90id90j2);
            IF jr90exc # NIL THEN RETURN END;
            IF ((~jm90isDestroyed9009090h9090cGDGameLayer(jgetf90layer9090cDrag(l90drag))) & GDInstructionState9090u90enabled9029090hOT(this.jself, jgetf90layer9090cDrag(l90drag), jgetf90behavior9090cDrag(l90drag))) THEN
                l90previous := jm90getOrDefault9029090hIO9090cHashMap(this.f90touchPoints, l90id90j2, l90point);
                IF jr90exc # NIL THEN RETURN END;
                IF (((~l90ended) OR (jm90getX9009090h9090cGPoint(l90previous) # jm90getX9009090h9090cGPoint(l90point))) OR (jm90getY9009090h9090cGPoint(l90previous) # jm90getY9009090h9090cGPoint(l90point))) THEN
                    jm90setPosition9039090hIII9090cGDGameLayer(jgetf90layer9090cDrag(l90drag), (GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, jgetf90layer9090cDrag(l90drag), jm90getX9009090h9090cGPoint(l90point), TRUE) - jgetf90offsetX9090cDrag(l90drag)), (GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, jgetf90layer9090cDrag(l90drag), jm90getY9009090h9090cGPoint(l90point), FALSE) - jgetf90offsetY9090cDrag(l90drag)), jm90getZP9009090h9090cGDGameLayer(jgetf90layer9090cDrag(l90drag)));
                    IF jr90exc # NIL THEN RETURN END;
                    jm90updateGDObject9019090hI9090cGDGameLayer(jgetf90layer9090cDrag(l90drag), 0);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF l90ended THEN
                    jm90add9019090hO9090cHashSet(this.f90dropped, jgetf90layer9090cDrag(l90drag));
                    IF jr90exc # NIL THEN RETURN END;
                END;
            ELSE
                jm90remove9019090hI9090cHashMap(this.f90drags, l90id90j2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF l90ended THEN
                jm90remove9019090hI9090cHashMap(this.f90drags, l90id90j2);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90moved9039090hIOZ9090cGDRelativePointer(this.f90relativePointer, l90id90j2, l90point, l90ended);
        IF jr90exc # NIL THEN RETURN END;
        IF l90ended THEN
            jm90add9019090hI9090cHashSet(this.f90touchEnds, l90id90j2);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90containsKey9019090hI9090cHashMap(this.f90pressedPoints, l90id90j2) THEN
                jm90add9019090hO9090cArrayList(this.f90clickStarts, jm90remove9019090hI9090cHashMap(this.f90pressedPoints, l90id90j2));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cArrayList(this.f90clickEnds, l90point);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90remove9019090hI9090cHashMap(this.f90touchPoints, l90id90j2);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jm90containsKey9019090hI9090cHashMap(this.f90touchPoints, l90id90j2) THEN
            jm90put9029090hIO9090cHashMap(this.f90touchPoints, l90id90j2, l90point);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90moveTouch9039090pIOZ90rV;
(*jparams GDInstructionState__m_updateButton_14__pOTTTTTTTJJITII_rV GDGameLayer,String,String,String,String,String,String,String,_,_,_,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateButton90149090pOTTTTTTTJJITII90rV*(l90layer90j2: Object; l90type: Object; l90asset: Object; l90idle: Object; l90focused90j1: Object; l90pressed90j1: Object; l90easeIn: Object; l90easeOut: Object; l90fadeIn: LONGINT; l90fadeOut: LONGINT; l90thickness: INTEGER; l90outline: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90down90j1: BOOLEAN;
    l90over: BOOLEAN;
    l90active: BOOLEAN;
    l90effect: Object;
  PROCEDURE ^ jif90N148504(): Object;
  PROCEDURE ^ jif90N148515(): Object;
  PROCEDURE ^ jif90N148745(): INTEGER;
  PROCEDURE ^ jif90N1489953(): Object;
  PROCEDURE ^ jif90N1489964(): Object;
  PROCEDURE ^ jif90N14899899(): Object;
  PROCEDURE ^ jif90N1499000(): Object;
  PROCEDURE ^ jif90N1499048(): Object;
  PROCEDURE ^ jif90N1499076(): LONGINT;
  PROCEDURE jif90N148504(): Object;
  BEGIN
    IF l90down90j1 THEN RETURN l90pressed90j1 ELSE RETURN jif90N148515() END;
  END jif90N148504;
  PROCEDURE jif90N148515(): Object;
  BEGIN
    IF l90over THEN RETURN l90focused90j1 ELSE RETURN l90idle END;
  END jif90N148515;
  PROCEDURE jif90N148745(): INTEGER;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90effect) THEN RETURN 0 ELSE RETURN l90thickness END;
  END jif90N148745;
  PROCEDURE jif90N1489953(): Object;
  BEGIN
    IF l90down90j1 THEN RETURN jr90str("Pressed") ELSE RETURN jif90N1489964() END;
  END jif90N1489953;
  PROCEDURE jif90N1489964(): Object;
  BEGIN
    IF l90over THEN RETURN jr90str("Focused") ELSE RETURN jr90str("Idle") END;
  END jif90N1489964;
  PROCEDURE jif90N14899899(): Object;
  BEGIN
    IF l90down90j1 THEN RETURN l90pressed90j1 ELSE RETURN jif90N1499000() END;
  END jif90N14899899;
  PROCEDURE jif90N1499000(): Object;
  BEGIN
    IF l90over THEN RETURN l90focused90j1 ELSE RETURN l90idle END;
  END jif90N1499000;
  PROCEDURE jif90N1499048(): Object;
  BEGIN
    IF l90active THEN RETURN l90easeIn ELSE RETURN l90easeOut END;
  END jif90N1499048;
  PROCEDURE jif90N1499076(): LONGINT;
  BEGIN
    IF l90active THEN RETURN l90fadeIn ELSE RETURN l90fadeOut END;
  END jif90N1499076;
BEGIN
        IF ((~jgetf90sceneLayerVisible9090cGDGameLayer(l90layer90j2)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((jgetf90bitmapText9090cGDGameLayer(l90layer90j2) # GDBitmapText9090sget90EMPTY()) & (jm90width9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2)) > 0)) & (jm90height9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2)) > 0)) & (((((jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) # jm90width9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2))) OR (jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) # jm90height9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2)))) OR (jm90getWidth9009090h9090cGDGameLayer(l90layer90j2) # jm90width9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2)))) OR (jm90getHeight9009090h9090cGDGameLayer(l90layer90j2) # jm90height9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2)))))) THEN
            jm90setTextGeometry9029090hII9090cGDGameLayer(l90layer90j2, jm90width9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2)), jm90height9009090h9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90down90j1 := GDInstructionState9090u90pressing9019090hO(this.jself, l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
        l90over := ((~GDInstructionState9090u90pressedOutside9019090hO(this.jself, l90layer90j2)) & GDInstructionState9090u90hovered9039090hOII(this.jself, l90layer90j2, l90x, l90y));
        IF jr90exc # NIL THEN RETURN END;
        l90active := (l90down90j1 OR l90over);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90bitmapText9090cGDGameLayer(l90layer90j2) # GDBitmapText9090sget90EMPTY()) THEN
            l90effect := jif90N148504();
            IF jr90exc # NIL THEN RETURN END;
            IF jm90endsWith9019090hT9090cString(l90type, jr90str("ButtonObjectEffects")) THEN
                jm90buttonOutline9029090hIT9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2), jif90N148745(), l90outline);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90endsWith9019090hT9090cString(l90type, jr90str("ButtonColorTintTween")) & (~jm90isEmpty9009090h9090cString(l90effect))) THEN
                jm90setTint9019090hI9090cGDBitmapText(jgetf90bitmapText9090cGDGameLayer(l90layer90j2), GDRichText9090s90rgb9019090hT(l90effect));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90buttonEffect9090cGDGameLayer(l90layer90j2) = GDButtonEffect9090sget90EMPTY()) THEN
            jr90setget(jgetf90buttonEffect9090cGDGameLayer(l90layer90j2), GDButtonEffect9090new9049090hTTIT(l90type, l90asset, l90thickness, l90outline));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90update9069090hOTOJOJ9090cGDButtonEffect(jgetf90buttonEffect9090cGDGameLayer(l90layer90j2), l90layer90j2, jif90N1489953(), jif90N14899899(), GDInstructionState9090u90sceneTime9009090h(this.jself), jif90N1499048(), jif90N1499076());
        IF jr90exc # NIL THEN RETURN END;
END m90updateButton90149090pOTTTTTTTJJITII90rV;
(*jparams GDInstructionState__m_spawner_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90spawner9019090pO90rO*(l90layer90j2: Object): Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90spawners, l90layer90j2)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90spawners, l90layer90j2, GDObjectSpawner9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cWeakHashMap(this.f90spawners, l90layer90j2);
    RETURN NIL;
END m90spawner9019090pO90rO;
(*jparams GDInstructionState__m_stepLinkedPaths_8__pOTJDDZDD_rV BasicArrayList,String,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90stepLinkedPaths9089090pOTJDDZDD90rV*(l90layers: Object; l90behavior: Object; l90elapsed: LONGINT; l90acceleration: LONGREAL; l90maximum: LONGREAL; l90rotate: BOOLEAN; l90rotationSpeed: LONGREAL; l90offset90j1: LONGREAL);
  VAR
    l90actor: Object;
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90layers)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90actor := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isDestroyed9009090h9090cGDGameLayer(l90actor) THEN
                jm90remove9019090hO9090cWeakHashMap(this.f90linkMotion, l90actor);
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90containsKey9019090hO9090cWeakHashMap(this.f90linkMotion, l90actor) & GDInstructionState9090u90enabled9029090hOT(this.jself, l90actor, l90behavior)) THEN
                jm90step9079090hOJDDZDD9090cGDLinkedGrid90Motion(jm90get9019090hO9090cWeakHashMap(this.f90linkMotion, l90actor), l90actor, GDInstructionState9090u90layerDelta9029090hTJ(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90actor)), l90elapsed), l90acceleration, l90maximum, l90rotate, l90rotationSpeed, l90offset90j1);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stepLinkedPaths9089090pOTJDDZDD90rV;
(*jparams GDInstructionState__m_stepTurrets_3__pOTJ_rV BasicArrayList,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90stepTurrets9039090pOTJ90rV*(l90layers: Object; l90name: Object; l90elapsed: LONGINT);
  VAR
    l90layer90j2: Object;
    l90i: INTEGER;
BEGIN
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90layers)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2)) & GDInstructionState9090u90enabled9029090hOT(this.jself, l90layer90j2, l90name)) THEN
                jm90step9029090hOJ9090cGDTurret(jm90turret9019090hT9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2), l90name), l90layer90j2, GDInstructionState9090u90layerDelta9029090hTJ(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)), l90elapsed));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stepTurrets9039090pOTJ90rV;
(*jparams GDInstructionState__m_updateAbilities_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateAbilities9019090pO90rV*(l90layer90j2: Object);
  VAR
    l90key: Object;
    l90index: INTEGER;
    l90down90j2: Object;
    l90up: Object;
BEGIN
        jm90begin9019090hJ9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer90j2), GDInstructionState9090u90sceneTime9009090h(this.jself));
        IF jr90exc # NIL THEN RETURN END;
        IF ((jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2) OR (~jgetf90sceneLayerVisible9090cGDGameLayer(l90layer90j2))) OR (~jm90isVisible9009090h9090cGDGameLayer(l90layer90j2))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90keys9009090h9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer90j2)) THEN
            l90index := 0;
            WHILE (l90index < jm90count9009090h9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer90j2))) DO
                IF jr90exc # NIL THEN RETURN END;
                l90key := jm90key9019090hI9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer90j2), l90index);
                IF jr90exc # NIL THEN RETURN END;
                IF (~jm90isEmpty9009090h9090cString(l90key)) THEN
                    jm90input9039090hIZZ9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer90j2), l90index, GDInstructionState9090u90held9019090hT(this.jself, l90key), GDInstructionState9090u90justPressed9019090hT(this.jself, l90key));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cArrayList(this.f90clickStarts)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90down90j2 := jm90get9019090hI9090cArrayList(this.f90clickStarts, l90index);
            IF jr90exc # NIL THEN RETURN END;
            l90up := jm90get9019090hI9090cArrayList(this.f90clickEnds, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90click9049090hIIII9090cGDAbilityBar(jgetf90abilities9090cGDGameLayer(l90layer90j2), (jm90getX9009090h9090cGPoint(l90down90j2) - jm90getXP9009090h9090cGDGameLayer(l90layer90j2)), (jm90getY9009090h9090cGPoint(l90down90j2) - jm90getYP9009090h9090cGDGameLayer(l90layer90j2)), (jm90getX9009090h9090cGPoint(l90up) - jm90getXP9009090h9090cGDGameLayer(l90layer90j2)), (jm90getY9009090h9090cGPoint(l90up) - jm90getYP9009090h9090cGDGameLayer(l90layer90j2)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateAbilities9019090pO90rV;
(*jparams GDInstructionState__m_updateScroll_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateScroll9019090pO90rV*(l90layer90j2: Object);
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
    l90start90j2: Object;
    l90id90j2: INTEGER;
    l90i: INTEGER;
    jfi90N1519910: INTEGER;
    jfit90N1519910: Object;
BEGIN
        IF ((~jgetf90sceneLayerVisible9090cGDGameLayer(l90layer90j2)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2)) THEN
            jm90end9009090h9090cGDScrollView(jgetf90scrollView9090cGDGameLayer(l90layer90j2));
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90x := jm90getXP9009090h9090cGDGameLayer(l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jm90getYP9009090h9090cGDGameLayer(l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N1519910 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90pressedPoints));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N1519910 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1519910) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90id90j2 := jm90intValue9009090h9090cInteger(jm90next9009090h9090cIterator(jfit90N1519910));
            IF jr90exc # NIL THEN RETURN END;
            l90start90j2 := jm90get9019090hI9090cHashMap(this.f90pressedPoints, l90id90j2);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90containsKey9019090hI9090cHashMap(this.f90touchPoints, l90id90j2) THEN
                jm90drag9059090hIIIIZ9090cGDScrollView(jgetf90scrollView9090cGDGameLayer(l90layer90j2), l90id90j2, (jm90getX9009090h9090cGPoint(l90start90j2) - l90x), (jm90getY9009090h9090cGPoint(l90start90j2) - l90y), (jm90getY9009090h9090cGPoint(jm90get9019090hI9090cHashMap(this.f90touchPoints, l90id90j2)) - l90y), FALSE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90clickStarts)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90start90j2 := jm90get9019090hI9090cArrayList(this.f90clickStarts, l90i);
            IF jr90exc # NIL THEN RETURN END;
            jm90drag9059090hIIIIZ9090cGDScrollView(jgetf90scrollView9090cGDGameLayer(l90layer90j2), 0, (jm90getX9009090h9090cGPoint(l90start90j2) - l90x), (jm90getY9009090h9090cGPoint(l90start90j2) - l90y), (jm90getY9009090h9090cGPoint(jm90get9019090hI9090cArrayList(this.f90clickEnds, l90i)) - l90y), TRUE);
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isEmpty9009090h9090cHashMap(this.f90pressedPoints) THEN
            jm90end9009090h9090cGDScrollView(jgetf90scrollView9090cGDGameLayer(l90layer90j2));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateScroll9019090pO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90pinching9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (jm90size9009090h9090cHashMap(this.f90touchPoints) = 2);
    RETURN FALSE;
END m90pinching9009090p90rZ;
(*jparams GDInstructionState__m_pinchCenter_2__pZT_rD _,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pinchCenter9029090pZT90rD*(l90horizontal: BOOLEAN; l90layer90j1: Object): LONGREAL;
  VAR
    l90sum: LONGREAL;
    l90point: Object;
    jfi90N152761: INTEGER;
    jfit90N152761: Object;
  PROCEDURE ^ jif90N152784(): LONGREAL;
  PROCEDURE ^ jif90N15299099(): INTEGER;
  PROCEDURE jif90N152784(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jm90getX9009090h9090cGPoint(l90point) ELSE RETURN jm90getY9009090h9090cGPoint(l90point) END;
  END jif90N152784;
  PROCEDURE jif90N15299099(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN GDInstructionState9090u90cameraLeft9019090hT(this.jself, l90layer90j1) ELSE RETURN GDInstructionState9090u90cameraTop9019090hT(this.jself, l90layer90j1) END;
  END jif90N15299099;
BEGIN
        IF (~GDInstructionState9090u90pinching9009090h(this.jself)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90sum := 0.0D0;
        jfit90N152761 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90touchPoints));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        jfi90N152761 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N152761) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90point := jm90next9009090h9090cIterator(jfit90N152761);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90sum := (l90sum + jr90d(jr90d(jif90N152784())));
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        RETURN ((l90sum / jr90d(2.0D0)) + jr90d(jr90d((jif90N15299099()))));
    RETURN 0.0D0;
END m90pinchCenter9029090pZT90rD;
PROCEDURE (VAR this: GDInstructionStateDesc) m90startedTouches9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90touchStarts);
    RETURN 0;
END m90startedTouches9009090p90rI;
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasPointer9019090pI90rZ*(l90id90j2: INTEGER): BOOLEAN;
BEGIN
        RETURN jm90containsKey9019090hI9090cHashMap(this.f90touchPoints, l90id90j2);
    RETURN FALSE;
END m90hasPointer9019090pI90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90startedId9019090pI90rI*(l90index: INTEGER): INTEGER;
BEGIN
        IF ((l90index < 0) OR (l90index >= jm90size9009090h9090cArrayList(this.f90touchStarts))) THEN
            RETURN (-1);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jm90intValue9009090h9090cNumber(jm90get9019090hI9090cArrayList(this.f90touchStarts, l90index));
    RETURN 0;
END m90startedId9019090pI90rI;
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasTouchEnded9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cHashSet(this.f90touchEnds));
    RETURN FALSE;
END m90hasTouchEnded9009090p90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90ended9019090pI90rZ*(l90id90j2: INTEGER): BOOLEAN;
BEGIN
        RETURN jm90contains9019090hI9090cHashSet(this.f90touchEnds, l90id90j2);
    RETURN FALSE;
END m90ended9019090pI90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90touchCoordinate9029090pIZ90rI*(l90id90j2: INTEGER; l90horizontal: BOOLEAN): INTEGER;
  VAR
    l90point: Object;
  PROCEDURE jif90N153585(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90getX9009090h9090cGPoint(l90point) ELSE RETURN jm90getY9009090h9090cGPoint(l90point) END;
  END jif90N153585;
BEGIN
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90touchPoints, l90id90j2)) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90point := jm90get9019090hI9090cHashMap(this.f90touchPoints, l90id90j2);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jif90N153585();
    RETURN 0;
END m90touchCoordinate9029090pIZ90rI;
(*jparams GDInstructionState__m_draggingControl_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90draggingControl9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
BEGIN
        RETURN jm90containsValue9019090hO9090cHashMap(this.f90controlPointers, l90layer90j2);
    RETURN FALSE;
END m90draggingControl9019090pO90rZ;
(*jparams GDInstructionState__m_hasViewControl_1__pO_rZ GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasViewControl9019090pO90rZ*(l90layer90j2: Object): BOOLEAN;
BEGIN
        RETURN jm90contains9019090hO9090cArrayList(this.f90viewControls, l90layer90j2);
    RETURN FALSE;
END m90hasViewControl9019090pO90rZ;
(*jparams GDInstructionState__m_addViewControl_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90addViewControl9019090pO90rV*(l90layer90j2: Object);
BEGIN
        IF (~jm90contains9019090hO9090cArrayList(this.f90viewControls, l90layer90j2)) THEN
            jm90add9019090hO9090cArrayList(this.f90viewControls, l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addViewControl9019090pO90rV;
(*jparams GDInstructionState__m_controlInput_4__pIOZZ_rV _,GPoint,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90controlInput9049090pIOZZ90rV*(l90id90j2: INTEGER; l90point: Object; l90press: BOOLEAN; l90ended: BOOLEAN);
  VAR
    l90control: Object;
    jfi90N1542993: INTEGER;
    jfit90N1542993: Object;
BEGIN
        IF l90press THEN
            jm90remove9019090hI9090cHashMap(this.f90controlPointers, l90id90j2);
            IF jr90exc # NIL THEN RETURN END;
            jfit90N1542993 := jm90iterator9009090h(this.f90viewControls);
            IF jr90exc # NIL THEN RETURN END;
            jfi90N1542993 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1542993) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90control := jm90next9009090h9090cIterator(jfit90N1542993);
                IF jr90exc # NIL THEN RETURN END;
                IF (((jm90isVisible9009090h9090cGDGameLayer(l90control) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90control))) & GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90control)))) & jm90contains9029090hII9090cGDViewControl(jgetf90viewControl9090cGDGameLayer(l90control), (jm90getX9009090h9090cGPoint(l90point) - jm90getXP9009090h9090cGDGameLayer(l90control)), (jm90getY9009090h9090cGPoint(l90point) - jm90getYP9009090h9090cGDGameLayer(l90control)))) THEN
                    jm90put9029090hIO9090cHashMap(this.f90controlPointers, l90id90j2, l90control);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jm90containsKey9019090hI9090cHashMap(this.f90controlPointers, l90id90j2) THEN
            l90control := jm90get9019090hI9090cHashMap(this.f90controlPointers, l90id90j2);
            IF jr90exc # NIL THEN RETURN END;
            jm90input9029090hIZ9090cGDViewControl(jgetf90viewControl9090cGDGameLayer(l90control), (jm90getX9009090h9090cGPoint(l90point) - jm90getXP9009090h9090cGDGameLayer(l90control)), l90press);
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hOD9090cWeakHashMap(this.f90sliderValues, l90control, jm90value9009090h9090cGDViewControl(jgetf90viewControl9090cGDGameLayer(l90control)));
            IF jr90exc # NIL THEN RETURN END;
            IF l90ended THEN
                jm90remove9019090hI9090cHashMap(this.f90controlPointers, l90id90j2);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90controlInput9049090pIOZZ90rV;
(*jparams GDInstructionState__m_addStrokeSurface_5__pOIIII_rV GDGameLayer,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90addStrokeSurface9059090pOIIII90rV*(l90layer90j2: Object; l90width: INTEGER; l90height: INTEGER; l90background: INTEGER; l90color: INTEGER);
BEGIN
        IF ((l90width <= 0) OR (l90height <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90strokeSurface9090cGDGameLayer(l90layer90j2), GDStrokeSurface9090new9029090hII(l90width, l90height));
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90layer90j2), l90color);
        IF jr90exc # NIL THEN RETURN END;
        this.f90strokeBackground := jr90borI((-16777216), l90background);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90contains9019090hO9090cArrayList(this.f90strokeLayers, l90layer90j2)) THEN
            jm90add9019090hO9090cArrayList(this.f90strokeLayers, l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addStrokeSurface9059090pOIIII90rV;
(*jparams GDInstructionState__m_renderStroke_2__pOO_rZ GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90renderStroke9029090pOO90rZ*(l90source90j1: Object; l90target90j1: Object): BOOLEAN;
  VAR
    l90copy: Object;
BEGIN
        IF ((jm90width9009090h9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90source90j1)) = 0) OR (l90source90j1 = l90target90j1)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90copy := jm90snapshot9009090h9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90source90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jr90setget(jgetf90strokeSurface9090cGDGameLayer(l90target90j1), l90copy);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90setX9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1), (jm90getXP9009090h9090cGDGameLayer(l90source90j1) + jm90left9009090h9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90source90j1))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90setY9019090hI9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1), (jm90getYP9009090h9090cGDGameLayer(l90source90j1) + jm90top9009090h9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90source90j1))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90updateSize9029090hII9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1), jm90width9009090h9090cGDStrokeSurface(l90copy), jm90height9009090h9090cGDStrokeSurface(l90copy));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90updateSize9009090h9090cGDGameLayer(l90target90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90updatePosition9009090h9090cGDGameLayer(l90target90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90remove9019090hO9090cArrayList(this.f90strokeLayers, l90target90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90add9019090hO9090cArrayList(this.f90strokeLayers, l90target90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90renderStroke9029090pOO90rZ;
(*jparams GDInstructionState__m_forgetStroke_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90forgetStroke9019090pO90rV*(l90layer90j2: Object);
BEGIN
        IF (jgetf90strokeSurface9090cGDGameLayer(l90layer90j2) # GDStrokeSurface9090sget90EMPTY()) THEN
            jm90remove9019090hO9090cArrayList(this.f90strokeLayers, l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90forgetStroke9019090pO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90strokePixel9029090pII90rI*(l90x: INTEGER; l90y: INTEGER): INTEGER;
  VAR
    l90color: INTEGER;
    l90depth: INTEGER;
    l90layer90j2: Object;
    l90sample: INTEGER;
    l90i: INTEGER;
BEGIN
        l90color := this.f90strokeBackground;
        l90depth := Integer9090sget90MIN90VALUE();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90i := (jm90size9009090h9090cArrayList(this.f90strokeLayers) - 1);
        IF jr90exc # NIL THEN RETURN 0 END;
        LOOP
            IF ~((l90i >= 0)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            LOOP
            l90layer90j2 := jm90get9019090hI9090cArrayList(this.f90strokeLayers, l90i);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2) OR (jgetf90strokeSurface9090cGDGameLayer(l90layer90j2) = GDStrokeSurface9090sget90EMPTY())) THEN
                jm90remove9019090hI9090cArrayList(this.f90strokeLayers, l90i);
                IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (((~jm90isVisible9009090h9090cGDGameLayer(l90layer90j2)) OR (~GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2))))) OR (jm90getZP9009090h9090cGDGameLayer(l90layer90j2) <= l90depth)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90sample := jm90pixel9029090hII9090cGDStrokeSurface(jgetf90strokeSurface9090cGDGameLayer(l90layer90j2), (l90x - jm90getXP9009090h9090cGDGameLayer(l90layer90j2)), (l90y - jm90getYP9009090h9090cGDGameLayer(l90layer90j2)));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((jr90iushr(l90sample, 24)) # 0) THEN
                l90color := l90sample;
                l90depth := jm90getZP9009090h9090cGDGameLayer(l90layer90j2);
                IF jr90exc # NIL THEN RETURN 0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            END;
            l90i := l90i - 1;
        END;
        RETURN l90color;
    RETURN 0;
END m90strokePixel9029090pII90rI;
(*jparams GDInstructionState__m_channel_3__pTII_rI String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90channel9039090pTII90rI*(l90function: Object; l90x: INTEGER; l90y: INTEGER): INTEGER;
  VAR
    l90component: INTEGER;
    l90frame90j1: Object;
    l90device: Object;
    l90display: Object;
    l90unavailable: Object;
    l90unavailable90j1: Object;
    l90image: Object;
    l90data: Object;
    l90type90j1: Object;
    l90pixel: INTEGER;
    l90palette: Object;
    l90rgb: Object;
    l90alpha90j1: INTEGER;
    l90shift: INTEGER;
    jres90N157458: Object;
    jexc90N157458: Object;
    jtbrk90N157458: BOOLEAN;
    jtcont90N157458: BOOLEAN;
  PROCEDURE ^ jif90N157140(): INTEGER;
  PROCEDURE ^ jif90N157166(): INTEGER;
  PROCEDURE ^ jif90N1571992(): INTEGER;
  PROCEDURE ^ jif90N1599030(): INTEGER;
  PROCEDURE ^ jif90N1599056(): INTEGER;
  PROCEDURE ^ jif90N1599082(): INTEGER;
  PROCEDURE ^ jtry90N157458();
  PROCEDURE jif90N157140(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("Alpha")) THEN RETURN 24 ELSE RETURN jif90N157166() END;
  END jif90N157140;
  PROCEDURE jif90N157166(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("Red")) THEN RETURN 16 ELSE RETURN jif90N1571992() END;
  END jif90N157166;
  PROCEDURE jif90N1571992(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("Green")) THEN RETURN 8 ELSE RETURN 0 END;
  END jif90N1571992;
  PROCEDURE jif90N1599030(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("Alpha")) THEN RETURN 24 ELSE RETURN jif90N1599056() END;
  END jif90N1599030;
  PROCEDURE jif90N1599056(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("Red")) THEN RETURN 16 ELSE RETURN jif90N1599082() END;
  END jif90N1599056;
  PROCEDURE jif90N1599082(): INTEGER;
  BEGIN
    IF jm90endsWith9019090hT9090cString(l90function, jr90str("Green")) THEN RETURN 8 ELSE RETURN 0 END;
  END jif90N1599082;
  PROCEDURE jtry90N157458();
  BEGIN
                l90device := jm90invoke9019090hN9090cMethod(jm90getMethod9019090hT9090cClass(Class9090s90forName9019090hT(jr90str("org.microemu.device.DeviceFactory")), jr90str("getDevice")), NIL);
                IF jr90exc # NIL THEN RETURN END;
                l90display := jm90invoke9019090hO(jm90getMethod9019090hT(jr90classOf(l90device), jr90str("getDeviceDisplay")), l90device);
                IF jr90exc # NIL THEN RETURN END;
                l90frame90j1 := jm90invoke9019090hO(jm90getMethod9019090hT(jr90classOf(l90display), jr90str("getDisplayImage")), l90display);
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N157458;
BEGIN
        IF (~jm90isEmpty9009090h9090cArrayList(this.f90strokeLayers)) THEN
            l90component := jif90N157140();
            IF jr90exc # NIL THEN RETURN 0 END;
            RETURN jr90bandI((jr90iushr(GDInstructionState9090u90strokePixel9029090hII(this.jself, l90x, l90y), l90component)), 255);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF this.f90displayImageUnavailable THEN
            RETURN 0;
        END;
        IF (((~this.f90sampled) OR (this.f90sampledX # l90x)) OR (this.f90sampledY # l90y)) THEN
            
            jtbrk90N157458 := FALSE; jtcont90N157458 := FALSE; jres90N157458 := NIL;
            jtry90N157458(); jres90N157458 := jr90takeExc();
            IF jres90N157458 # NIL THEN
                jexc90N157458 := jr90excObj(jres90N157458);
                IF jr90exc # NIL THEN RETURN 0 END;
                IF jisa90ClassNotFoundException(jexc90N157458) THEN
                    l90unavailable := jexc90N157458;
                this.f90displayImageUnavailable := TRUE;
                RETURN 0;
                ELSIF jisa90NoSuchMethodException(jexc90N157458) THEN
                    l90unavailable90j1 := jexc90N157458;
                this.f90displayImageUnavailable := TRUE;
                RETURN 0;
                ELSE
                    jr90throw(jres90N157458);
                    IF jr90exc # NIL THEN RETURN 0 END;
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
            END;
            l90image := jm90get9019090hO(jm90getField9019090hT(jr90classOf(l90frame90j1), jr90str("image")), l90frame90j1);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90data := jm90invoke9019090hO(jm90getMethod9019090hT(jr90classOf(l90image), jr90str("getImageData")), l90image);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90type90j1 := jr90classOf(l90data);
            IF jr90exc # NIL THEN RETURN 0 END;
            IF ((((l90x < 0) OR (l90y < 0)) OR (l90x >= jm90getInt9019090hO9090cField(jm90getField9019090hT9090cClass(l90type90j1, jr90str("width")), l90data))) OR (l90y >= jm90getInt9019090hO9090cField(jm90getField9019090hT9090cClass(l90type90j1, jr90str("height")), l90data))) THEN
                RETURN 0;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90pixel := jm90intValue9009090h9090cInteger(jcast90Integer(jm90invoke9039090hOII9090cMethod(jm90getMethod9039090hTOO9090cClass(l90type90j1, jr90str("getPixel"), Integer9090sget90TYPE(), Integer9090sget90TYPE()), l90data, l90x, l90y)));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90palette := jm90get9019090hO9090cField(jm90getField9019090hT9090cClass(l90type90j1, jr90str("palette")), l90data);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90rgb := jm90invoke9029090hOI(jm90getMethod9029090hTO(jr90classOf(l90palette), jr90str("getRGB"), Integer9090sget90TYPE()), l90palette, l90pixel);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90alpha90j1 := jm90intValue9009090h9090cInteger(jcast90Integer(jm90invoke9039090hOII9090cMethod(jm90getMethod9039090hTOO9090cClass(l90type90j1, jr90str("getAlpha"), Integer9090sget90TYPE(), Integer9090sget90TYPE()), l90data, l90x, l90y)));
            IF jr90exc # NIL THEN RETURN 0 END;
            this.f90sampledColor := jr90borI(jr90borI(jr90borI((jr90ishl(l90alpha90j1, 24)), (jr90ishl(jm90getInt9019090hO(jm90getField9019090hT(jr90classOf(l90rgb), jr90str("red")), l90rgb), 16))), (jr90ishl(jm90getInt9019090hO(jm90getField9019090hT(jr90classOf(l90rgb), jr90str("green")), l90rgb), 8))), jm90getInt9019090hO(jm90getField9019090hT(jr90classOf(l90rgb), jr90str("blue")), l90rgb));
            IF jr90exc # NIL THEN RETURN 0 END;
            this.f90sampledX := l90x;
            this.f90sampledY := l90y;
            this.f90sampled := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90shift := jif90N1599030();
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90bandI((jr90iushr(this.f90sampledColor, l90shift)), 255);
    RETURN 0;
END m90channel9039090pTII90rI;
(*jparams GDInstructionState__m_addFieldPath_4__pODDD_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90addFieldPath9049090pODDD90rV*(l90layer90j2: Object; l90width90j1: LONGREAL; l90height90j1: LONGREAL; l90minimumLength: LONGREAL);
BEGIN
        jm90put9029090hOO9090cWeakHashMap(this.f90fieldPaths, l90layer90j2, GDFieldPath9090new9039090hDDD(l90width90j1, l90height90j1, l90minimumLength));
        IF jr90exc # NIL THEN RETURN END;
END m90addFieldPath9049090pODDD90rV;
(*jparams GDInstructionState__m_noise2d_3__pTDD_rD String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90noise2d9039090pTDD90rD*(l90generator: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL): LONGREAL;
  VAR
    l90frequency: LONGREAL;
    l90persistence: LONGREAL;
    l90lacunarity: LONGREAL;
    l90octaves: INTEGER;
    l90amplitude: LONGREAL;
    l90weights: LONGREAL;
    l90total: LONGREAL;
    l90i: INTEGER;
  PROCEDURE jif90N160418(): LONGREAL;
  BEGIN
    IF (l90weights = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN (l90total / l90weights) END;
  END jif90N160418;
BEGIN
        l90frequency := jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(this.f90noiseFrequencies, l90generator, 1.0D0));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90persistence := jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(this.f90noisePersistence, l90generator, 0.5D0));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90lacunarity := jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(this.f90noiseLacunarity, l90generator, 2.0D0));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90octaves := jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hTI9090cHashMap(this.f90noiseOctaves, l90generator, 1));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90amplitude := 1.0D0;
        l90weights := 0.0D0;
        l90total := 0.0D0;
        l90i := 0;
        WHILE (l90i < l90octaves) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90total := (l90total + (l90amplitude * jm90value9029090hDD9090cGDNoise2D(this.f90noise, (l90x90j1 * l90frequency), (l90y90j1 * l90frequency))));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90weights := (l90weights + Math9090s90abs9019090hD(l90amplitude));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90amplitude := (l90amplitude * l90persistence);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90frequency := (l90frequency * l90lacunarity);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N160418();
    RETURN 0.0D0;
END m90noise2d9039090pTDD90rD;
PROCEDURE (VAR this: GDInstructionStateDesc) m90setViewRay9069090pDDDDDD90rV*(l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90z90j1: LONGREAL; l90dx90j1: LONGREAL; l90dy90j1: LONGREAL; l90dz: LONGREAL);
  VAR
    l90length: LONGREAL;
BEGIN
        l90length := Math9090s90sqrt9019090hD((((l90dx90j1 * l90dx90j1) + (l90dy90j1 * l90dy90j1)) + (l90dz * l90dz)));
        IF jr90exc # NIL THEN RETURN END;
        IF ((~((l90length > jr90d(0.0D0)))) OR (~Double9090s90isFinite9019090hD(l90length))) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Invalid view direction")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90rayX := l90x90j1;
        this.f90rayY := l90y90j1;
        this.f90rayZ := l90z90j1;
        this.f90rayDX := (l90dx90j1 / l90length);
        IF jr90exc # NIL THEN RETURN END;
        this.f90rayDY := (l90dy90j1 / l90length);
        IF jr90exc # NIL THEN RETURN END;
        this.f90rayDZ := (l90dz / l90length);
        IF jr90exc # NIL THEN RETURN END;
        this.f90hasViewRay := TRUE;
END m90setViewRay9069090pDDDDDD90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90listenForOrientation9019090pZ90rV*(l90enabled: BOOLEAN);
BEGIN
        this.f90orientationListening := l90enabled;
        IF (~l90enabled) THEN
            this.f90orientationAvailable := FALSE;
            this.f90orientationFromDevice := FALSE;
            this.f90alpha := 0.0D0;
            this.f90beta := 0.0D0;
            this.f90gamma := 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90listenForOrientation9019090pZ90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90orientationActive9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (this.f90orientationListening & this.f90orientationAvailable);
    RETURN FALSE;
END m90orientationActive9009090p90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90orientationSample9039090pDDD90rV*(l90heading: LONGREAL; l90pitch: LONGREAL; l90roll: LONGREAL);
BEGIN
        IF ((((~this.f90orientationListening) OR (~Double9090s90isFinite9019090hD(l90heading))) OR (~Double9090s90isFinite9019090hD(l90pitch))) OR (~Double9090s90isFinite9019090hD(l90roll))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90orientationFromDevice := TRUE;
        this.f90alpha := jr90drem((((jr90drem(l90heading, 360.0D0)) + jr90d(360.0D0))), 360.0D0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90beta := l90pitch;
        this.f90gamma := l90roll;
        this.f90orientationAvailable := TRUE;
END m90orientationSample9039090pDDD90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90keyboardOrientation9019090pJ90rV*(l90elapsed: LONGINT);
  VAR
    l90spin90j1: INTEGER;
    l90roll90j1: INTEGER;
    l90pitch90j1: INTEGER;
  PROCEDURE ^ jif90N162518(): INTEGER;
  PROCEDURE ^ jif90N162552(): INTEGER;
  PROCEDURE ^ jif90N162621(): INTEGER;
  PROCEDURE ^ jif90N162655(): INTEGER;
  PROCEDURE ^ jif90N162724(): INTEGER;
  PROCEDURE ^ jif90N162758(): INTEGER;
  PROCEDURE jif90N162518(): INTEGER;
  BEGIN
    IF GDInstructionState9090u90held9019090hT(this.jself, jr90str("E")) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N162518;
  PROCEDURE jif90N162552(): INTEGER;
  BEGIN
    IF GDInstructionState9090u90held9019090hT(this.jself, jr90str("Q")) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N162552;
  PROCEDURE jif90N162621(): INTEGER;
  BEGIN
    IF GDInstructionState9090u90held9019090hT(this.jself, jr90str("Right")) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N162621;
  PROCEDURE jif90N162655(): INTEGER;
  BEGIN
    IF GDInstructionState9090u90held9019090hT(this.jself, jr90str("Left")) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N162655;
  PROCEDURE jif90N162724(): INTEGER;
  BEGIN
    IF GDInstructionState9090u90held9019090hT(this.jself, jr90str("Down")) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N162724;
  PROCEDURE jif90N162758(): INTEGER;
  BEGIN
    IF GDInstructionState9090u90held9019090hT(this.jself, jr90str("Up")) THEN RETURN 1 ELSE RETURN 0 END;
  END jif90N162758;
BEGIN
        IF ((~this.f90orientationListening) OR this.f90orientationFromDevice) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90spin90j1 := ((jif90N162518()) - (jif90N162552()));
        IF jr90exc # NIL THEN RETURN END;
        l90roll90j1 := ((jif90N162621()) - (jif90N162655()));
        IF jr90exc # NIL THEN RETURN END;
        l90pitch90j1 := ((jif90N162724()) - (jif90N162758()));
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90spin90j1 # 0) OR (l90roll90j1 # 0)) OR (l90pitch90j1 # 0)) THEN
            this.f90orientationAvailable := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90alpha := jr90drem((((this.f90alpha + jr90d(360.0D0)) + (jr90d((l90spin90j1 * Math9090s90min9029090hJJ(jr90long(100), l90elapsed))) * 0.12D0))), 360);
        IF jr90exc # NIL THEN RETURN END;
        this.f90beta := jr90d((20 * l90pitch90j1));
        IF jr90exc # NIL THEN RETURN END;
        this.f90gamma := jr90d((20 * l90roll90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90keyboardOrientation9019090pJ90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90orientationAlpha9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90alpha;
    RETURN 0.0D0;
END m90orientationAlpha9009090p90rD;
PROCEDURE (VAR this: GDInstructionStateDesc) m90orientationBeta9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90beta;
    RETURN 0.0D0;
END m90orientationBeta9009090p90rD;
PROCEDURE (VAR this: GDInstructionStateDesc) m90orientationGamma9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90gamma;
    RETURN 0.0D0;
END m90orientationGamma9009090p90rD;
(*jparams GDInstructionState__m_objectTimer_2__pOT_rO GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90objectTimer9029090pOT90rO*(l90layer90j2: Object; l90name: Object): Object;
  VAR
    l90clocks: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2))) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2), HashMap9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90clocks := jm90get9019090hO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (~jm90containsKey9019090hT9090cHashMap(l90clocks, l90name)) THEN
            jm90put9029090hTO9090cHashMap(l90clocks, l90name, ObjectTimer9090new9019090hJ(this.f90sceneMillis));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hT9090cHashMap(l90clocks, l90name);
    RETURN NIL;
END m90objectTimer9029090pOT90rO;
(*jparams GDInstructionState__m_resetObjectTimer_2__pOT_rV GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90resetObjectTimer9029090pOT90rV*(l90layer90j2: Object; l90name: Object);
  VAR
    l90clock: Object;
BEGIN
        l90clock := GDInstructionState9090u90objectTimer9029090hOT(this.jself, l90layer90j2, l90name);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90start9090cObjectTimer(l90clock), this.f90sceneMillis);
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90pausedAt9090cObjectTimer(l90clock) >= 0) THEN
            jr90setget(jgetf90pausedAt9090cObjectTimer(l90clock), jgetf90start9090cObjectTimer(l90clock));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90resetObjectTimer9029090pOT90rV;
(*jparams GDInstructionState__m_pauseObjectTimer_3__pOTZ_rV GDGameLayer,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pauseObjectTimer9039090pOTZ90rV*(l90layer90j2: Object; l90name: Object; l90paused: BOOLEAN);
  VAR
    l90clock: Object;
BEGIN
        l90clock := GDInstructionState9090u90objectTimer9029090hOT(this.jself, l90layer90j2, l90name);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90paused & (jgetf90pausedAt9090cObjectTimer(l90clock) < 0)) THEN
            jr90setget(jgetf90pausedAt9090cObjectTimer(l90clock), this.f90sceneMillis);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF ((~l90paused) & (jgetf90pausedAt9090cObjectTimer(l90clock) >= 0)) THEN
            jr90setget(jgetf90start9090cObjectTimer(l90clock), (jgetf90start9090cObjectTimer(l90clock) + (this.f90sceneMillis - jgetf90pausedAt9090cObjectTimer(l90clock))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90pausedAt9090cObjectTimer(l90clock), (-1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90pauseObjectTimer9039090pOTZ90rV;
(*jparams GDInstructionState__m_hasObjectTimer_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasObjectTimer9029090pOT90rZ*(l90layer90j2: Object; l90name: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2)) & jm90containsKey9019090hT9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2)), l90name));
    RETURN FALSE;
END m90hasObjectTimer9029090pOT90rZ;
(*jparams GDInstructionState__m_objectTimerPaused_2__pOT_rZ GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90objectTimerPaused9029090pOT90rZ*(l90layer90j2: Object; l90name: Object): BOOLEAN;
BEGIN
        RETURN (GDInstructionState9090u90hasObjectTimer9029090hOT(this.jself, l90layer90j2, l90name) & (jgetf90pausedAt(jm90get9019090hT9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2)), l90name)) >= 0));
    RETURN FALSE;
END m90objectTimerPaused9029090pOT90rZ;
(*jparams GDInstructionState__m_objectTimerReached_3__pOTD_rZ GDGameLayer,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90objectTimerReached9039090pOTD90rZ*(l90layer90j2: Object; l90name: Object; l90seconds: LONGREAL): BOOLEAN;
BEGIN
        IF (~GDInstructionState9090u90hasObjectTimer9029090hOT(this.jself, l90layer90j2, l90name)) THEN
            GDInstructionState9090u90resetObjectTimer9029090hOT(this.jself, l90layer90j2, l90name);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (GDInstructionState9090u90objectSeconds9029090hOT(this.jself, l90layer90j2, l90name) >= l90seconds);
    RETURN FALSE;
END m90objectTimerReached9039090pOTD90rZ;
(*jparams GDInstructionState__m_readObjectTimer_2__pOT_rD GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90readObjectTimer9029090pOT90rD*(l90layer90j2: Object; l90name: Object): LONGREAL;
  PROCEDURE jif90N1653991(): LONGREAL;
  BEGIN
    IF GDInstructionState9090u90hasObjectTimer9029090hOT(this.jself, l90layer90j2, l90name) THEN RETURN GDInstructionState9090u90objectSeconds9029090hOT(this.jself, l90layer90j2, l90name) ELSE RETURN 0 END;
  END jif90N1653991;
BEGIN
        RETURN jif90N1653991();
    RETURN 0.0D0;
END m90readObjectTimer9029090pOT90rD;
(*jparams GDInstructionState__m_removeObjectTimer_2__pOT_rV GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90removeObjectTimer9029090pOT90rV*(l90layer90j2: Object; l90name: Object);
BEGIN
        IF jm90containsKey9019090hO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2)) THEN
            jm90remove9019090hT9090cHashMap(jm90get9019090hO9090cWeakHashMap(this.f90objectTimers, jgetf90gdObject9090cGDGameLayer(l90layer90j2)), l90name);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90removeObjectTimer9029090pOT90rV;
(*jparams GDInstructionState__m_objectSeconds_2__pOT_rD GDGameLayer,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90objectSeconds9029090pOT90rD*(l90layer90j2: Object; l90name: Object): LONGREAL;
BEGIN
        RETURN (jr90d(jm90elapsed9019090hJ9090cObjectTimer(GDInstructionState9090u90objectTimer9029090hOT(this.jself, l90layer90j2, l90name), this.f90sceneMillis)) * 0.001D0);
    RETURN 0.0D0;
END m90objectSeconds9029090pOT90rD;
PROCEDURE (VAR this: GDInstructionStateDesc) m90sceneTime9009090p90rJ*(): LONGINT;
BEGIN
        RETURN this.f90sceneMillis;
    RETURN 0;
END m90sceneTime9009090p90rJ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90cursorMoving9029090pII90rZ*(l90x: INTEGER; l90y: INTEGER): BOOLEAN;
BEGIN
        IF (this.f90cursorSampleFrame # this.f90frameIndex) THEN
            this.f90cursorSampleFrame := this.f90frameIndex;
            this.f90movedCursor := ((this.f90cursorX # l90x) OR (this.f90cursorY # l90y));
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90cursorX := l90x;
            this.f90cursorY := l90y;
            IF this.f90movedCursor THEN
                this.f90lastCursorMotion := this.f90sceneMillis;
            END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN this.f90movedCursor;
    RETURN FALSE;
END m90cursorMoving9029090pII90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90cursorStill9039090pIID90rZ*(l90x: INTEGER; l90y: INTEGER; l90seconds: LONGREAL): BOOLEAN;
BEGIN
        RETURN ((~GDInstructionState9090u90cursorMoving9029090hII(this.jself, l90x, l90y)) & (jr90d(jr90d((this.f90sceneMillis - this.f90lastCursorMotion))) >= (l90seconds * jr90d(1000.0D0))));
    RETURN FALSE;
END m90cursorStill9039090pIID90rZ;
(*jparams GDInstructionState__m_afterSeconds_2__pDO_rV _,Runnable*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90afterSeconds9029090pDO90rV*(l90seconds: LONGREAL; l90action: Object);
BEGIN
        jm90add9019090hO9090cArrayList(this.f90deferred, DeferredCall9090new9029090hUO((this.f90sceneMillis + Math9090s90max9029090hJU(jr90long(0), Math9090s90round9019090hD((l90seconds * jr90d(1000.0D0))))), l90action));
        IF jr90exc # NIL THEN RETURN END;
END m90afterSeconds9029090pDO90rV;
(*jparams GDInstructionState__m_b_afterSeconds_2__pDO_rV _,GDNode*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90b90afterSeconds9029090pDO90rV*(l90seconds: LONGREAL; l90action90j1: Object);
BEGIN
        GDInstructionState9090u90afterSeconds9029090hDO(this.jself, l90seconds, GDInstructionState9019090anew(this.jself, l90action90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90b90afterSeconds9029090pDO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90resumeDueCalls9009090p90rV*();
  VAR
    l90ready: Object;
    l90i: INTEGER;
    l90call: Object;
    jfi90N167605: INTEGER;
    jfit90N167605: Object;
BEGIN
        
        IF TRUE THEN
            IF jm90isEmpty9009090h9090cArrayList(this.f90deferred) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90ready := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < jm90size9009090h9090cArrayList(this.f90deferred)) DO
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90due9090cDeferredCall(jm90get9019090hI9090cArrayList(this.f90deferred, l90i)) <= this.f90sceneMillis) THEN
                    jm90add9019090hU9090cArrayList(l90ready, jm90remove9019090hI9090cArrayList(this.f90deferred, l90i));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        jfit90N167605 := jm90iterator9009090h(l90ready);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N167605 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N167605) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90call := jm90next9009090h9090cIterator(jfit90N167605);
            IF jr90exc # NIL THEN RETURN END;
            jm90run9009090h9090cRunnable(jgetf90action9090cDeferredCall(l90call));
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90resumeDueCalls9009090p90rV;
(*jparams GDInstructionState__m_removeTimer_1__pT_rV String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90removeTimer9019090pT90rV*(l90timer: Object);
BEGIN
        jm90remove9019090hT9090cHashMap(this.f90timerStarts, l90timer);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hT9090cHashMap(this.f90pausedTimers, l90timer);
        IF jr90exc # NIL THEN RETURN END;
END m90removeTimer9019090pT90rV;
(*jparams GDInstructionState__m_timerPaused_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90timerPaused9019090pT90rZ*(l90timer: Object): BOOLEAN;
BEGIN
        RETURN jm90containsKey9019090hT9090cHashMap(this.f90pausedTimers, l90timer);
    RETURN FALSE;
END m90timerPaused9019090pT90rZ;
(*jparams GDInstructionState__m_pauseTimer_2__pTZ_rV String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pauseTimer9029090pTZ90rV*(l90timer: Object; l90paused: BOOLEAN);
  VAR
    l90duration: LONGINT;
BEGIN
        IF l90paused THEN
            jm90putIfAbsent9029090hTJ9090cHashMap(this.f90pausedTimers, l90timer, this.f90sceneMillis);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jm90containsKey9019090hT9090cHashMap(this.f90pausedTimers, l90timer) THEN
            l90duration := (this.f90sceneMillis - jm90longValue9009090h9090cNumber(jm90remove9019090hT9090cHashMap(this.f90pausedTimers, l90timer)));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTJ9090cHashMap(this.f90timerStarts, l90timer, (jm90longValue9009090h9090cNumber(jm90getOrDefault9029090hTJ9090cHashMap(this.f90timerStarts, l90timer, jr90long(0))) + l90duration));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90pauseTimer9029090pTZ90rV;
(*jparams GDInstructionState__m_resetTimer_1__pT_rV String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90resetTimer9019090pT90rV*(l90timer: Object);
BEGIN
        jm90remove9019090hT9090cHashMap(this.f90pausedTimers, l90timer);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTJ9090cHashMap(this.f90timerStarts, l90timer, this.f90sceneMillis);
        IF jr90exc # NIL THEN RETURN END;
END m90resetTimer9019090pT90rV;
(*jparams GDInstructionState__m_repeatEvery_2__pTD_rZ String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90repeatEvery9029090pTD90rZ*(l90timer: Object; l90interval: LONGREAL): BOOLEAN;
BEGIN
        jm90putIfAbsent9029090hTJ9090cHashMap(this.f90timerStarts, l90timer, this.f90sceneMillis);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (GDInstructionState9090u90timerSeconds9019090hT(this.jself, l90timer) < l90interval) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        GDInstructionState9090u90resetTimer9019090hT(this.jself, l90timer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90repeatEvery9029090pTD90rZ;
(*jparams GDInstructionState__m_timerSeconds_1__pT_rD String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90timerSeconds9019090pT90rD*(l90timer: Object): LONGREAL;
BEGIN
        RETURN (jr90d(((jm90longValue9009090h9090cNumber(jm90getOrDefault9029090hTJ9090cHashMap(this.f90pausedTimers, l90timer, this.f90sceneMillis)) - jm90longValue9009090h9090cNumber(jm90getOrDefault9029090hTJ9090cHashMap(this.f90timerStarts, l90timer, jr90long(0)))))) * 0.001D0);
    RETURN 0.0D0;
END m90timerSeconds9019090pT90rD;
PROCEDURE (VAR this: GDInstructionStateDesc) m90recordFrame9019090pJ90rV*(l90now: LONGINT);
  VAR
    l90duration: LONGINT;
  PROCEDURE jif90N16991996(): LONGINT;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayDeque(this.f90frameTimes) THEN RETURN 0 ELSE RETURN (l90now - jm90longValue9009090h9090cNumber(jm90getFirst9009090h9090cArrayDeque(this.f90frameTimes))) END;
  END jif90N16991996;
BEGIN
        IF ((~jm90isEmpty9009090h9090cArrayDeque(this.f90frameTimes)) & (l90now < jm90longValue9009090h9090cNumber(jm90getLast9009090h9090cArrayDeque(this.f90frameTimes)))) THEN
            jm90clear9009090h9090cArrayDeque(this.f90frameTimes);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90duration := jif90N16991996();
        IF jr90exc # NIL THEN RETURN END;
        IF (l90duration > 0) THEN
            this.f90framesPerSecond := ((jr90d(jr90d(jm90size9009090h9090cArrayDeque(this.f90frameTimes))) * 1000.0D0) / jr90d(jr90d(l90duration)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        WHILE ((~jm90isEmpty9009090h9090cArrayDeque(this.f90frameTimes)) & (jm90longValue9009090h9090cNumber(jm90getFirst9009090h9090cArrayDeque(this.f90frameTimes)) < (l90now - 1000))) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90removeFirst9009090h9090cArrayDeque(this.f90frameTimes);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addLast9019090hJ9090cArrayDeque(this.f90frameTimes, l90now);
        IF jr90exc # NIL THEN RETURN END;
END m90recordFrame9019090pJ90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90frameRate9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90framesPerSecond;
    RETURN 0.0D0;
END m90frameRate9009090p90rD;
(*jparams GDInstructionState__m_showFrameRate_3__pOTI_rV BasicArrayList,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90showFrameRate9039090pOTI90rV*(l90labels: Object; l90prefix: Object; l90decimals: INTEGER);
  VAR
    l90factor: LONGREAL;
    l90rounded: LONGREAL;
    l90value: Object;
    l90text: Object;
    l90label: Object;
    l90i: INTEGER;
  PROCEDURE jif90N1699757(): Object;
  BEGIN
    IF (l90decimals <= 0) THEN RETURN Long9090s90toString9019090hJ(jr90d2l(l90rounded)) ELSE RETURN Double9090s90toString9019090hD(l90rounded) END;
  END jif90N1699757;
BEGIN
        l90factor := Math9090s90pow9029090hII(10, Math9090s90max9029090hII(0, l90decimals));
        IF jr90exc # NIL THEN RETURN END;
        l90rounded := (Math9090s90round9019090hD((this.f90framesPerSecond * l90factor)) / l90factor);
        IF jr90exc # NIL THEN RETURN END;
        l90value := jif90N1699757();
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90decimals > 0) & (jm90indexOf9019090hC9090cString(l90value, 46) >= 0)) THEN
            WHILE (((jm90length9009090h9090cString(l90value) - jm90indexOf9019090hC9090cString(l90value, 46)) - 1) < l90decimals) DO
                IF jr90exc # NIL THEN RETURN END;
                l90value := jr90concat(l90value, jr90str("0"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90text := jr90concat(l90prefix, l90value);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cBasicArrayList(l90labels)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90label := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90labels, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90equals9019090hT9090cString(l90text, jm90Text9009090h9090cGDGameLayer(l90label))) THEN
                jm90setText9019090hT9090cGDGameLayer(l90label, l90text);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90showFrameRate9039090pOTI90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90frameIndex9009090p90rJ*(): LONGINT;
BEGIN
        RETURN this.f90frameIndex;
    RETURN 0;
END m90frameIndex9009090p90rJ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90beginFrame9019090pJ90rJ*(l90elapsed: LONGINT): LONGINT;
BEGIN
        RETURN GDInstructionState9090u90beginFrame9029090hJI(this.jself, l90elapsed, 0);
    RETURN 0;
END m90beginFrame9019090pJ90rJ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90beginFrame9029090pJI90rJ*(l90elapsed: LONGINT; l90minimumFPS: INTEGER): LONGINT;
  VAR
    l90control: Object;
    l90bounded: LONGREAL;
    l90scaled: LONGREAL;
    l90delta: LONGINT;
    jfi90N170667: INTEGER;
    jfit90N170667: Object;
  PROCEDURE jif90N170812(): LONGREAL;
  BEGIN
    IF (l90minimumFPS > 0) THEN RETURN Math9090s90min9029090hJD(l90elapsed, (1000.0D0 / jr90d(jr90d(l90minimumFPS)))) ELSE RETURN l90elapsed END;
  END jif90N170812;
BEGIN
        this.f90frameIndex := this.f90frameIndex + 1;
        this.f90dialogueDelta := (jr90d(Math9090s90max9029090hIJ(0, Math9090s90min9029090hJI(l90elapsed, 100))) / 1000.0D0);
        IF jr90exc # NIL THEN RETURN 0 END;
        jfit90N170667 := jm90iterator9009090h(this.f90viewControls);
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N170667 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N170667) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90control := jm90next9009090h9090cIterator(jfit90N170667);
            IF jr90exc # NIL THEN RETURN 0 END;
            jm90beginFrame9009090h9090cGDViewControl(jgetf90viewControl9090cGDGameLayer(l90control));
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        this.f90sampled := FALSE;
        jm90clear9009090h9090cHashMap(this.f90layerDeltas);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90bounded := jif90N170812();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90scaled := ((l90bounded * this.f90timeScale) + this.f90sceneRemainder);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90delta := jr90d2l(l90scaled);
        IF jr90exc # NIL THEN RETURN 0 END;
        this.f90sceneRemainder := (l90scaled - jr90d(jr90d(l90delta)));
        IF jr90exc # NIL THEN RETURN 0 END;
        this.f90sceneMillis := (this.f90sceneMillis + l90delta);
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90advance9019090hJ9090cGDDeviceVibration(this.f90vibration, l90elapsed);
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90update9029090hOZ9090cOrientationSource(GDInstructionState9090sget90orientationSource(), this.jself, this.f90orientationListening);
        IF jr90exc # NIL THEN RETURN 0 END;
        GDInstructionState9090u90keyboardOrientation9019090hJ(this.jself, l90elapsed);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90delta;
    RETURN 0;
END m90beginFrame9029090pJI90rJ;
(*jparams GDInstructionState__m_layerDelta_2__pTJ_rJ String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90layerDelta9029090pTJ90rJ*(l90layer90j1: Object; l90elapsed: LONGINT): LONGINT;
  VAR
    l90scaled: LONGREAL;
    l90delta: LONGINT;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90layerTimeScale, l90layer90j1)) THEN
            RETURN l90elapsed;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90layerDeltas, l90layer90j1)) THEN
            l90scaled := ((jr90d(l90elapsed) * jm90doubleValue9009090h9090cNumber(jm90get9019090hT9090cHashMap(this.f90layerTimeScale, l90layer90j1))) + jm90doubleValue9009090h9090cNumber(jm90getOrDefault9029090hTD9090cHashMap(this.f90layerRemainders, l90layer90j1, 0.0D0)));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90delta := jr90d2l(l90scaled);
            IF jr90exc # NIL THEN RETURN 0 END;
            jm90put9029090hTD9090cHashMap(this.f90layerRemainders, l90layer90j1, (l90scaled - jr90d(jr90d(l90delta))));
            IF jr90exc # NIL THEN RETURN 0 END;
            jm90put9029090hTJ9090cHashMap(this.f90layerDeltas, l90layer90j1, l90delta);
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jm90longValue9009090h9090cNumber(jm90get9019090hT9090cHashMap(this.f90layerDeltas, l90layer90j1));
    RETURN 0;
END m90layerDelta9029090pTJ90rJ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90open9009090p90rV*();
BEGIN
        jm90watchButtons9009090h9090cGDPointer(GDPointer9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        this.f90sceneStarted := (~this.f90opened);
        IF jr90exc # NIL THEN RETURN END;
        this.f90resumed := this.f90opened;
        this.f90opened := TRUE;
END m90open9009090p90rV;
(*jparams GDInstructionState__m_flash_4__pOTTD_rO GDGameLayer,String,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90flash9049090pOTTD90rO*(l90layer90j2: Object; l90behavior: Object; l90kind: Object; l90period: LONGREAL): Object;
  VAR
    l90group: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90flashes, l90layer90j2)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90flashes, l90layer90j2, HashMap9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90group := jm90get9019090hO9090cWeakHashMap(this.f90flashes, l90layer90j2);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (~jm90containsKey9019090hT9090cHashMap(l90group, l90behavior)) THEN
            jm90put9029090hTO9090cHashMap(l90group, l90behavior, GDFlash9090new9029090hTD(l90kind, l90period));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hT9090cHashMap(l90group, l90behavior);
    RETURN NIL;
END m90flash9049090pOTTD90rO;
(*jparams GDInstructionState__m_updateFlash_5__pOTTDJ_rV GDGameLayer,String,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateFlash9059090pOTTDJ90rV*(l90layer90j2: Object; l90behavior: Object; l90kind: Object; l90period: LONGREAL; l90delta: LONGINT);
BEGIN
        jm90step9039090hOOJ9090cGDFlash(GDInstructionState9090u90flash9049090hOTTD(this.jself, l90layer90j2, l90behavior, l90kind, l90period), l90layer90j2, this.jself, l90delta);
        IF jr90exc # NIL THEN RETURN END;
END m90updateFlash9059090pOTTDJ90rV;
(*jparams GDInstructionState__m_childKeys_2__pOT_rAT GDSceneGlobals,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90childKeys9029090pOT90rAT*(l90scene: Object; l90path: Object): JObjArray;
BEGIN
        RETURN jm90childKeys9029090hOT9090cGDInstructionVariables(this.f90variables, l90scene, l90path);
    RETURN NIL;
END m90childKeys9029090pOT90rAT;
(*jparams GDInstructionState__m_bindNestedChild_5__pOTTTT_rZ GDSceneGlobals,String,String,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90bindNestedChild9059090pOTTTT90rZ*(l90scene: Object; l90path: Object; l90key: Object; l90keyVariable: Object; l90valueVariable: Object): BOOLEAN;
BEGIN
        RETURN GDInstructionState9090u90bindChild9059090hOOTTT(this.jself, l90scene, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90scene, l90path), l90key, l90keyVariable, l90valueVariable);
    RETURN FALSE;
END m90bindNestedChild9059090pOTTTT90rZ;
(*jparams GDInstructionState__m_structureKeys_2__pOAT_rAT Object,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90structureKeys9029090pOAT90rAT*(l90structure: Object; l90declared: JObjArray): JObjArray;
BEGIN
        RETURN jm90structureKeys9029090hOAT9090cGDInstructionVariables(this.f90variables, l90structure, l90declared);
    RETURN NIL;
END m90structureKeys9029090pOAT90rAT;
(*jparams GDInstructionState__m_childCount_2__pOT_rI GDSceneGlobals,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90childCount9029090pOT90rI*(l90scene: Object; l90name: Object): INTEGER;
BEGIN
        RETURN jm90count9029090hOT9090cGDInstructionVariables(this.f90variables, l90scene, l90name);
    RETURN 0;
END m90childCount9029090pOT90rI;
(*jparams GDInstructionState__m_bindArrayChild_5__pOTITT_rZ GDSceneGlobals,String,_,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90bindArrayChild9059090pOTITT90rZ*(l90scene: Object; l90name: Object; l90index: INTEGER; l90keyVariable: Object; l90valueVariable: Object): BOOLEAN;
  VAR
    l90children90j1: Object;
    l90key: Object;
BEGIN
        l90children90j1 := jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90scene, l90name);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90key := Integer9090s90toString9019090hI(l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90children90j1, l90key)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jm90isEmpty9009090h9090cString(l90keyVariable)) THEN
            jm90set9039090hOTI9090cGDInstructionVariables(this.f90variables, l90scene, l90keyVariable, l90index);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jm90isEmpty9009090h9090cString(l90valueVariable)) THEN
            jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90valueVariable, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90children90j1, l90key));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90bindArrayChild9059090pOTITT90rZ;
(*jparams GDInstructionState__m_bindChild_5__pOOTTT_rZ GDSceneGlobals,Object,String,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90bindChild9059090pOOTTT90rZ*(l90scene: Object; l90structure: Object; l90key: Object; l90keyVariable: Object; l90valueVariable: Object): BOOLEAN;
BEGIN
        IF (~jm90has9029090hOT9090cGDInstructionVariables(this.f90variables, l90structure, l90key)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOTT9090cGDInstructionVariables(this.f90variables, l90scene, l90keyVariable, l90key);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90set9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90valueVariable, jm90get9029090hOT9090cGDInstructionVariables(this.f90variables, l90structure, l90key));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90bindChild9059090pOOTTT90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasPhysics9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cArrayList(this.f90worlds));
    RETURN FALSE;
END m90hasPhysics9009090p90rZ;
(*jparams GDInstructionState__m_jointConnector_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90jointConnector9019090pO90rO*(l90marker: Object): Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90jointConnectors, l90marker)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90jointConnectors, l90marker, GDJointConnector9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cWeakHashMap(this.f90jointConnectors, l90marker);
    RETURN NIL;
END m90jointConnector9019090pO90rO;
(*jparams GDInstructionState__m_placeExternalLayout_5__pOOOTT_rV GDSceneGlobals,GDGlobals,GDNode,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90placeExternalLayout9059090pOOOTT90rV*(l90scene: Object; l90game: Object; l90layout: Object; l90x90j2: Object; l90y90j2: Object);
  VAR
    l90priorX: INTEGER;
    l90priorY: INTEGER;
    jres90N175150: Object;
    jexc90N175150: Object;
    jtbrk90N175150: BOOLEAN;
    jtcont90N175150: BOOLEAN;
  PROCEDURE jtry90N175150();
  BEGIN
            this.f90externalX := jr90l2i(Math9090s90round9019090hD(GDInstructionState9090u90readDecimal9039090hOOT(this.jself, l90scene, l90game, l90x90j2)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90externalY := jr90l2i(Math9090s90round9019090hD(GDInstructionState9090u90readDecimal9039090hOOT(this.jself, l90scene, l90game, l90y90j2)));
            IF jr90exc # NIL THEN RETURN END;
            jm90process9009090h9090cGDNode(l90layout);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N175150;
BEGIN
        l90priorX := this.f90externalX;
        l90priorY := this.f90externalY;
        jtbrk90N175150 := FALSE; jtcont90N175150 := FALSE; jres90N175150 := NIL;
        jtry90N175150(); jres90N175150 := jr90takeExc();
        IF jres90N175150 # NIL THEN
            jexc90N175150 := jr90excObj(jres90N175150);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            this.f90externalX := l90priorX;
            this.f90externalY := l90priorY;
                jr90throw(jres90N175150);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            this.f90externalX := l90priorX;
            this.f90externalY := l90priorY;
END m90placeExternalLayout9059090pOOOTT90rV;
(*jparams GDInstructionState__m_offsetExternalObject_1__pO_rV GDObject*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90offsetExternalObject9019090pO90rV*(l90anyType: Object);
BEGIN
        jm90setX9019090hI9090cGDObject(l90anyType, (jm90X9009090h9090cGDObject(l90anyType) + this.f90externalX));
        IF jr90exc # NIL THEN RETURN END;
        jm90setY9019090hI9090cGDObject(l90anyType, (jm90Y9009090h9090cGDObject(l90anyType) + this.f90externalY));
        IF jr90exc # NIL THEN RETURN END;
END m90offsetExternalObject9019090pO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90physics9009090p90rO*(): Object;
BEGIN
        IF jm90isEmpty9009090h9090cArrayList(this.f90worlds) THEN
            jm90add9019090hO9090cArrayList(this.f90worlds, GDPhysicsWorld9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hI9090cArrayList(this.f90worlds, 0);
    RETURN NIL;
END m90physics9009090p90rO;
(*jparams GDInstructionState__m_physicsCoordinate_3__pOOZ_rD GDGameLayer,GPoint,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90physicsCoordinate9039090pOOZ90rD*(l90layer90j2: Object; l90point: Object; l90horizontal: BOOLEAN): LONGREAL;
  VAR
    l90pixel: INTEGER;
    l90origin90j1: INTEGER;
    l90util: Object;
    l90center90j2: LONGREAL;
  PROCEDURE ^ jif90N1759927(): INTEGER;
  PROCEDURE ^ jif90N176001(): INTEGER;
  PROCEDURE ^ jif90N1761993(): INTEGER;
  PROCEDURE jif90N1759927(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90getX9009090h9090cGPoint(l90point) ELSE RETURN jm90getY9009090h9090cGPoint(l90point) END;
  END jif90N1759927;
  PROCEDURE jif90N176001(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90viewOriginX9090cGDGameLayer(l90layer90j2) ELSE RETURN jgetf90viewOriginY9090cGDGameLayer(l90layer90j2) END;
  END jif90N176001;
  PROCEDURE jif90N1761993(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN jm90SceneWindowWidth9009090h9090cGDUtil(l90util) ELSE RETURN jm90SceneWindowHeight9009090h9090cGDUtil(l90util) END;
  END jif90N1761993;
BEGIN
        l90pixel := jif90N1759927();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90origin90j1 := jif90N176001();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (jgetf90viewZoom9090cGDGameLayer(l90layer90j2) = 1.0D0) THEN
            RETURN jr90d((l90origin90j1 + l90pixel));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90util := GDUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90center90j2 := (jr90d(jr90d((jif90N1761993()))) * 0.5D0);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN ((jr90d(jr90d(l90origin90j1)) + l90center90j2) + (((jr90d(jr90d(l90pixel)) - l90center90j2)) / jgetf90viewZoom9090cGDGameLayer(l90layer90j2)));
    RETURN 0.0D0;
END m90physicsCoordinate9039090pOOZ90rD;
(*jparams GDInstructionState__m_physicsPress_1__pO_rI GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90physicsPress9019090pO90rI*(l90layer90j2: Object): INTEGER;
  VAR
    l90start90j2: Object;
    l90x: INTEGER;
    l90y: INTEGER;
    l90id90j1: Object;
    jfi90N176432: INTEGER;
    jfit90N176432: Object;
BEGIN
        jfit90N176432 := jm90iterator9009090h(this.f90touchStarts);
        IF jr90exc # NIL THEN RETURN 0 END;
        jfi90N176432 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N176432) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN 0 END;
            LOOP
                l90id90j1 := jm90next9009090h9090cIterator(jfit90N176432);
                IF jr90exc # NIL THEN RETURN 0 END;
            IF (~jm90containsKey9019090hO9090cHashMap(this.f90touchPoints, l90id90j1)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90start90j2 := jm90get9019090hO9090cHashMap(this.f90pressedPoints, l90id90j1);
            IF jr90exc # NIL THEN RETURN 0 END;
            l90x := jr90l2i(Math9090s90round9019090hD(GDInstructionState9090u90physicsCoordinate9039090hOOZ(this.jself, l90layer90j2, l90start90j2, TRUE)));
            IF jr90exc # NIL THEN RETURN 0 END;
            l90y := jr90l2i(Math9090s90round9019090hD(GDInstructionState9090u90physicsCoordinate9039090hOOZ(this.jself, l90layer90j2, l90start90j2, FALSE)));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF GDInstructionState9090u90inside9039090hOII(this.jself, l90layer90j2, l90x, l90y) THEN
                RETURN jm90intValue9009090h9090cInteger(l90id90j1);
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            END;
        END;
        RETURN GDInstructionState9090sget90NO90PHYSICS90POINTER();
    RETURN 0;
END m90physicsPress9019090pO90rI;
PROCEDURE (VAR this: GDInstructionStateDesc) m90physicsHeld9019090pI90rZ*(l90id90j2: INTEGER): BOOLEAN;
BEGIN
        RETURN jm90containsKey9019090hI9090cHashMap(this.f90touchPoints, l90id90j2);
    RETURN FALSE;
END m90physicsHeld9019090pI90rZ;
(*jparams GDInstructionState__m_physicsPointer_4__pOIZZ_rD GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90physicsPointer9049090pOIZZ90rD*(l90layer90j2: Object; l90id90j2: INTEGER; l90start90j3: BOOLEAN; l90horizontal: BOOLEAN): LONGREAL;
  PROCEDURE jif90N177005(): Object;
  BEGIN
    IF l90start90j3 THEN RETURN jm90get9019090hI9090cHashMap(this.f90pressedPoints, l90id90j2) ELSE RETURN jm90get9019090hI9090cHashMap(this.f90touchPoints, l90id90j2) END;
  END jif90N177005;
BEGIN
        RETURN GDInstructionState9090u90physicsCoordinate9039090hOOZ(this.jself, l90layer90j2, jif90N177005(), l90horizontal);
    RETURN 0.0D0;
END m90physicsPointer9049090pOIZZ90rD;
(*jparams GDInstructionState__m_pointerReleased_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pointerReleased9019090pT90rZ*(l90button: Object): BOOLEAN;
  VAR
    l90code: INTEGER;
  PROCEDURE ^ jif90N177212(): INTEGER;
  PROCEDURE ^ jif90N177238(): INTEGER;
  PROCEDURE jif90N177212(): INTEGER;
  BEGIN
    IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Right"), l90button) THEN RETURN 3 ELSE RETURN jif90N177238() END;
  END jif90N177212;
  PROCEDURE jif90N177238(): INTEGER;
  BEGIN
    IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Middle"), l90button) THEN RETURN 2 ELSE RETURN 1 END;
  END jif90N177238;
BEGIN
        l90code := jif90N177212();
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (GDInstructionState9090u90hasTouchEnded9009090h(this.jself) & (this.f90pressedButton = l90code));
    RETURN FALSE;
END m90pointerReleased9019090pT90rZ;
PROCEDURE GDInstructionState9090s90followAxis9049090pDDDJ*(l90current: LONGREAL; l90desired: LONGREAL; l90rate: LONGREAL; l90elapsed: LONGINT): LONGREAL;
  VAR
    l90speed: LONGREAL;
BEGIN
    GDInstructionState9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        l90speed := Math9090s90max9029090hID(0, Math9090s90min9029090hID(1, l90rate));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (l90desired + (((l90current - l90desired)) * Math9090s90pow9029090hDD((jr90d(1.0D0) - l90speed), (jr90d(jr90d(l90elapsed)) * 0.001D0))));
    RETURN 0.0D0;
END GDInstructionState9090s90followAxis9049090pDDDJ;
(*jparams GDInstructionState__m_worldImage_1__pT_rAO String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90worldImage9019090pT90rAO*(l90resource: Object): JObjArray;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90worldImages, l90resource)) THEN
            jm90put9029090hTAO9090cHashMap(this.f90worldImages, l90resource, jr90putObj(jr90newObjArray(1), 0, GDWorldImage9090new9019090hT(l90resource)));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jr90toObjArray(jm90get9019090hT9090cHashMap(this.f90worldImages, l90resource));
    RETURN NIL;
END m90worldImage9019090pT90rAO;
(*jparams GDInstructionState__m_spriteEffect_6__pOTTTDT_rV GDGameLayer,String,String,String,_,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90spriteEffect9069090pOTTTDT90rV*(l90layer90j2: Object; l90resource: Object; l90name: Object; l90type: Object; l90size: LONGREAL; l90color90j1: Object);
  VAR
    l90base90j2: JObjArray;
    l90key: Object;
BEGIN
        l90base90j2 := GDInstructionState9090u90worldImage9019090hT(this.jself, l90resource);
        IF jr90exc # NIL THEN RETURN END;
        IF (~Boolean9090s90parseBoolean9019090hU(jm90getOrDefault9029090hTT9090cHashMap(GDInstructionState9090u90effects9019090hO(this.jself, l90layer90j2), l90name, jr90str("false")))) THEN
            jr90setget(jgetf90worldImage9090cGDGameLayer(l90layer90j2), l90base90j2);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90key := jr90concat(jr90concat(jr90concat(jr90concat(jr90concat(jr90concat(l90resource, jr90str("/")), l90type), jr90str("/")), jr90strD(l90size)), jr90str("/")), l90color90j1);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90worldImages, l90key)) THEN
            jm90put9029090hTAO9090cHashMap(this.f90worldImages, l90key, jr90putObj(jr90newObjArray(1), 0, jm90filter9039090hTII9090cGDWorldImage(l90base90j2.a[0], l90type, jr90l2i(Math9090s90round9019090hD(l90size)), GDInstruction9090s90tintColor9019090hT(l90color90j1))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90worldImage9090cGDGameLayer(l90layer90j2), jr90toObjArray(jm90get9019090hT9090cHashMap(this.f90worldImages, l90key)));
        IF jr90exc # NIL THEN RETURN END;
END m90spriteEffect9069090pOTTTDT90rV;
(*jparams GDInstructionState__m_limitFollow_7__pTIIIIII_rV String,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90limitFollow9079090pTIIIIII90rV*(l90layer90j1: Object; l90left90j1: INTEGER; l90top: INTEGER; l90right: INTEGER; l90bottom: INTEGER; l90width: INTEGER; l90height: INTEGER);
  VAR
    l90limits: JIntArray;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90followLimits, l90layer90j1)) THEN
            jm90put9029090hTAI9090cHashMap(this.f90followLimits, l90layer90j1, jr90newIntArray(7));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90limits := jr90toIntArray(jm90get9019090hT9090cHashMap(this.f90followLimits, l90layer90j1));
        IF jr90exc # NIL THEN RETURN END;
        l90limits.a[0] := l90left90j1;
        l90limits.a[1] := l90top;
        l90limits.a[2] := l90right;
        l90limits.a[3] := l90bottom;
        l90limits.a[4] := l90width;
        l90limits.a[5] := l90height;
        l90limits.a[6] := jr90l2i(this.f90frameIndex);
        IF jr90exc # NIL THEN RETURN END;
END m90limitFollow9079090pTIIIIII90rV;
(*jparams GDInstructionState__m_projectedOrigin_2__pTZ_rI String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90projectedOrigin9029090pTZ90rI*(l90layer90j1: Object; l90horizontal: BOOLEAN): INTEGER;
  PROCEDURE jif90N1799476(): INTEGER;
  BEGIN
    IF l90horizontal THEN RETURN GDInstructionState9090u90cameraLeft9019090hT(this.jself, l90layer90j1) ELSE RETURN GDInstructionState9090u90cameraTop9019090hT(this.jself, l90layer90j1) END;
  END jif90N1799476;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90followedViews, l90layer90j1)) THEN
            RETURN 0;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jif90N1799476();
    RETURN 0;
END m90projectedOrigin9029090pTZ90rI;
(*jparams GDInstructionState__m_follow_12__pOIIJZZDDDDDD_rV BasicArrayList,_,_,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90follow90129090pOIIJZZDDDDDD90rV*(l90layers: Object; l90halfWidth: INTEGER; l90halfHeight: INTEGER; l90elapsed: LONGINT; l90horizontal: BOOLEAN; l90vertical: BOOLEAN; l90offsetX90j1: LONGREAL; l90offsetY90j1: LONGREAL; l90left90j2: LONGREAL; l90right90j1: LONGREAL; l90up90j1: LONGREAL; l90down90j3: LONGREAL);
  VAR
    l90target90j1: Object;
    l90name: Object;
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
    l90view: JDoubleArray;
    l90limits: JIntArray;
  PROCEDURE ^ jif90N1799783(): LONGREAL;
  PROCEDURE ^ jif90N17998799(): LONGREAL;
  PROCEDURE ^ jif90N180203(): LONGREAL;
  PROCEDURE ^ jif90N180328(): LONGREAL;
  PROCEDURE jif90N1799783(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN ((jr90d(jr90d(jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1)))) + l90offsetX90j1) - jr90d(jr90d(l90halfWidth))) ELSE RETURN 0 END;
  END jif90N1799783;
  PROCEDURE jif90N17998799(): LONGREAL;
  BEGIN
    IF l90vertical THEN RETURN ((jr90d(jr90d(jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1)))) + l90offsetY90j1) - jr90d(jr90d(l90halfHeight))) ELSE RETURN 0 END;
  END jif90N17998799;
  PROCEDURE jif90N180203(): LONGREAL;
  BEGIN
    IF (l90view.a[0] > l90x90j1) THEN RETURN l90left90j2 ELSE RETURN l90right90j1 END;
  END jif90N180203;
  PROCEDURE jif90N180328(): LONGREAL;
  BEGIN
    IF (l90view.a[1] > l90y90j1) THEN RETURN l90up90j1 ELSE RETURN l90down90j3 END;
  END jif90N180328;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(l90layers) = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90target90j1 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, 0));
        IF jr90exc # NIL THEN RETURN END;
        l90name := jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90target90j1));
        IF jr90exc # NIL THEN RETURN END;
        l90x90j1 := jif90N1799783();
        IF jr90exc # NIL THEN RETURN END;
        l90y90j1 := jif90N17998799();
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90followedViews, l90name)) THEN
            jm90put9029090hTAD9090cHashMap(this.f90followedViews, l90name, jr90putDouble(jr90putDouble(jr90newDoubleArray(2), 0, l90x90j1), 1, l90y90j1));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90view := jr90toDoubleArray(jm90get9019090hT9090cHashMap(this.f90followedViews, l90name));
        IF jr90exc # NIL THEN RETURN END;
        l90view.a[0] := GDInstructionState9090s90followAxis9049090hDDDJ(l90view.a[0], l90x90j1, jif90N180203(), l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
        l90view.a[1] := GDInstructionState9090s90followAxis9049090hDDDJ(l90view.a[1], l90y90j1, jif90N180328(), l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90containsKey9019090hT9090cHashMap(this.f90followLimits, l90name) & (jr90elemIntArray(jr90toIntArray(jm90get9019090hT9090cHashMap(this.f90followLimits, l90name)), 6) = jr90l2i(this.f90frameIndex))) THEN
            l90limits := jr90toIntArray(jm90get9019090hT9090cHashMap(this.f90followLimits, l90name));
            IF jr90exc # NIL THEN RETURN END;
            l90view.a[0] := jr90d(GDInstruction9090s90clamp9049090hIIII(jr90l2i(Math9090s90round9019090hD(l90view.a[0])), l90limits.a[0], l90limits.a[2], l90limits.a[4]));
            IF jr90exc # NIL THEN RETURN END;
            l90view.a[1] := jr90d(GDInstruction9090s90clamp9049090hIIII(jr90l2i(Math9090s90round9019090hD(l90view.a[1])), l90limits.a[1], l90limits.a[3], l90limits.a[5]));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90projectView9039090hTII(this.jself, l90name, jr90l2i(Math9090s90round9019090hD(l90view.a[0])), jr90l2i(Math9090s90round9019090hD(l90view.a[1])));
        IF jr90exc # NIL THEN RETURN END;
END m90follow90129090pOIIJZZDDDDDD90rV;
(*jparams GDInstructionState__m_easeView_5__pTDDDD_rV String,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90easeView9059090pTDDDD90rV*(l90name: Object; l90left90j2: LONGREAL; l90top90j1: LONGREAL; l90targetZoom: LONGREAL; l90ratio: LONGREAL);
  VAR
    l90view: JDoubleArray;
    l90zoom: LONGREAL;
BEGIN
        this.f90groupCamera := TRUE;
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90followedViews, l90name)) THEN
            jm90put9029090hTAD9090cHashMap(this.f90followedViews, l90name, jr90putDouble(jr90putDouble(jr90newDoubleArray(2), 0, jr90d(GDInstructionState9090u90cameraLeft9019090hT(this.jself, l90name))), 1, jr90d(GDInstructionState9090u90cameraTop9019090hT(this.jself, l90name))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90view := jr90toDoubleArray(jm90get9019090hT9090cHashMap(this.f90followedViews, l90name));
        IF jr90exc # NIL THEN RETURN END;
        l90view.a[0] := (l90view.a[0] + (((l90left90j2 - l90view.a[0])) * l90ratio));
        IF jr90exc # NIL THEN RETURN END;
        l90view.a[1] := (l90view.a[1] + (((l90top90j1 - l90view.a[1])) * l90ratio));
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90projectView9039090hTII(this.jself, l90name, jr90l2i(Math9090s90round9019090hD(l90view.a[0])), jr90l2i(Math9090s90round9019090hD(l90view.a[1])));
        IF jr90exc # NIL THEN RETURN END;
        l90zoom := GDInstructionState9090u90cameraZoom9019090hT(this.jself, l90name);
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90setCameraZoom9029090hTD(this.jself, l90name, (l90zoom + (((l90targetZoom - l90zoom)) * l90ratio)));
        IF jr90exc # NIL THEN RETURN END;
END m90easeView9059090pTDDDD90rV;
(*jparams GDInstructionState__m_centerWorldView_3__pTII_rV String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90centerWorldView9039090pTII90rV*(l90name: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90view: JDoubleArray;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90followedViews, l90name)) THEN
            jm90put9029090hTAD9090cHashMap(this.f90followedViews, l90name, jr90newDoubleArray(2));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90view := jr90toDoubleArray(jm90get9019090hT9090cHashMap(this.f90followedViews, l90name));
        IF jr90exc # NIL THEN RETURN END;
        l90view.a[0] := jr90d(l90x);
        IF jr90exc # NIL THEN RETURN END;
        l90view.a[1] := jr90d(l90y);
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90projectView9039090hTII(this.jself, l90name, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
END m90centerWorldView9039090pTII90rV;
(*jparams GDInstructionState__m_projectView_3__pTII_rV String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90projectView9039090pTII90rV*(l90name: Object; l90originX: INTEGER; l90originY: INTEGER);
  VAR
    l90item: Object;
    l90index: INTEGER;
BEGIN
        jm90put9029090hTI9090cHashMap(this.f90cameraX, l90name, l90originX);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTI9090cHashMap(this.f90cameraY, l90name, l90originY);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < jm90getSize9009090h9090cAllBinaryGameLayerManager(this.f90layerManager)) DO
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90GDGameLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(this.f90layerManager, l90index)) THEN
                l90item := jcast90GDGameLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(this.f90layerManager, l90index));
                IF jr90exc # NIL THEN RETURN END;
                IF jm90equals9019090hT9090cString(l90name, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item))) THEN
                    jr90setget(jgetf90viewOriginX9090cGDGameLayer(l90item), l90originX);
                    IF jr90exc # NIL THEN RETURN END;
                    jr90setget(jgetf90viewOriginY9090cGDGameLayer(l90item), l90originY);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jm90contains9019090hT9090cHashSet(this.f90dungeonLayers, l90name) THEN
                        jr90setget(jgetf90viewZoom9090cGDGameLayer(l90item), GDInstructionState9090u90cameraZoom9019090hT(this.jself, l90name));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90projectView9039090pTII90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90reset9009090p90rV*();
  VAR
    l90layer90j2: Object;
    jfi90N185322: INTEGER;
    jfit90N185322: Object;
BEGIN
        this.f90frameIndex := this.f90frameIndex + 1;
        jm90clear9009090h9090cHashMap(this.f90touchSticks);
        IF jr90exc # NIL THEN RETURN END;
        this.f90initialDepthChecked := FALSE;
        this.f90initialDepthPending := FALSE;
        this.f90selectorStart := (-1);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDQuestUI(this.f90quests);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90orbits);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90sceneFractions);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90attachments);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90oscillations);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90enabled9090cSwipe(this.f90objectSwipe), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90active9090cSwipe(this.f90objectSwipe), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90endFrame9090cSwipe(this.f90objectSwipe), (-1));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90attracted);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90enabled9090cSwipe(this.f90swipe), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90active9090cSwipe(this.f90swipe), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90endFrame9090cSwipe(this.f90swipe), (-1));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90start9090cSwipe(this.f90swipe), 0);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90end9090cSwipe(this.f90swipe), 0);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90lastX9090cSwipe(this.f90swipe), 0);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90x9090cSwipe(this.f90swipe), jgetf90lastX9090cSwipe(this.f90swipe));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90lastY9090cSwipe(this.f90swipe), 0);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90y9090cSwipe(this.f90swipe), jgetf90lastY9090cSwipe(this.f90swipe));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90layer9090cSwipe(this.f90swipe), jr90str(""));
        IF jr90exc # NIL THEN RETURN END;
        this.f90groupCamera := FALSE;
        jm90clear9009090h9090cHashMap(this.f90followedViews);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90followLimits);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90worldImages);
        IF jr90exc # NIL THEN RETURN END;
        jm90setSeed9019090hI9090cGDNoise2D(this.f90noise, 0);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90noiseFrequencies);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90noiseOctaves);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90fieldPaths);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90strokeLayers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90noisePersistence);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90noiseLacunarity);
        IF jr90exc # NIL THEN RETURN END;
        this.f90cameraPitch := 0.0D0;
        this.f90cameraYaw := 0.0D0;
        this.f90hasViewRay := FALSE;
        jm90clear9009090h9090cWeakHashMap(this.f90switches);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90previousSwitches);
        IF jr90exc # NIL THEN RETURN END;
        this.f90selectedTool := jr90str("None");
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90shadows);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDPanelControls(this.f90panelControls);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90joystickPads);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90stickAngles);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDEventForces(this.f90eventForces);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90sliderValues);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90sliderMaximum);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90controlPointers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90viewControls);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sampled := FALSE;
        jm90clear9009090h9090cWeakHashMap(this.f90disabledBehaviors);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDLightMap(this.f90lights);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDTopDownMotion(this.f90topDown);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDRoomCamera(this.f90roomCamera);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDRtsSelection(this.f90unitSelection);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90sliderNumbers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cGDPathMotion(this.f90paths);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cGDPathMotion(this.f90navigation);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90spritePoints);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90reflections);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90releasedGroups);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90stacks);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cValues(this.f90dialogs);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90bombCandidates);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90flipNames);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90flashes);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDPlatformMotion(this.f90platforms);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDHedgehogMotion(this.f90hedgehog);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90worlds);
        IF jr90exc # NIL THEN RETURN END;
        this.f90generation := this.f90generation + 1;
        this.f90opened := FALSE;
        this.f90resumed := FALSE;
        this.f90touchStarted := FALSE;
        jm90clear9009090h9090cArrayList(this.f90touchStarts);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90touchEnds);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90dropped);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90eventNumbers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90clickStarts);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90clickEnds);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clickedObject := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90timeScale := 1.0D0;
        jm90clear9009090h9090cHashMap(this.f90drags);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90dragOrigins);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90dragReturns);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90cancelledDrags);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90touchPoints);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDRelativePointer(this.f90relativePointer);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90down);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90heldEvents);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90pressed);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90released);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90releasedControllers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90controllerPresses);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90controllerReleases);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90heldButtons);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90controllerDown);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sceneStarted := FALSE;
        jfit90N185322 := jm90iterator9009090h(jm90keySet9009090h9090cWeakHashMap(this.f90originalColors));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N185322 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N185322) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90layer90j2 := jm90next9009090h9090cIterator(jfit90N185322);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)), jm90get9019090hO9090cWeakHashMap(this.f90originalColors, l90layer90j2));
            IF jr90exc # NIL THEN RETURN END;
            jm90setBasicColor9019090hO9090cGDGameLayer(l90layer90j2, jgetf90basicColor9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90clear9009090h9090cWeakHashMap(this.f90originalColors);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90effects);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90cameraZooms);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90dungeonLayers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90layersVisible);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90spawners);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90linkMotion);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90cameraAngles);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90cameraX);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90cameraY);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cGDPositionTweens(this.f90tweens);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90layerTimeScale);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90layerDeltas);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90layerRemainders);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sceneRemainder := 0.0D0;
        GDInstructionState9090u90listenForOrientation9019090hZ(this.jself, FALSE);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cGDSceneSave(this.f90saves);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cGDFlock(this.f90flock);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90titleClicks);
        IF jr90exc # NIL THEN RETURN END;
        jm90stop9009090h9090cGDDeviceVibration(this.f90vibration);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sceneMillis := 0;
        jm90clear9009090h9090cWeakHashMap(this.f90jointConnectors);
        IF jr90exc # NIL THEN RETURN END;
        this.f90cursorSampleFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90lastCursorMotion := 0;
        this.f90cursorX := 0;
        this.f90cursorY := 0;
        jm90clear9009090h9090cArrayDeque(this.f90frameTimes);
        IF jr90exc # NIL THEN RETURN END;
        this.f90framesPerSecond := 0.0D0;
        IF TRUE THEN
            jm90clear9009090h9090cArrayList(this.f90deferred);
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90clear9009090h9090cHashMap(this.f90timerStarts);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90pausedTimers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90pressedPoints);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cWeakHashMap(this.f90objectTimers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90storage);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90fades);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cConcurrentLinkedQueue(this.f90responses);
        IF jr90exc # NIL THEN RETURN END;
        jm90reset9009090h9090cGDInstructionVariables(this.f90variables);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90polledLetterMask9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90polledLetters;
    RETURN 0;
END m90polledLetterMask9009090p90rI;
PROCEDURE (VAR this: GDInstructionStateDesc) m90lastPressedKey9009090p90rT*(): Object;
  VAR
    l90unmapped: Object;
    jres90N186877: Object;
    jexc90N186877: Object;
    jtbrk90N186877: BOOLEAN;
    jtcont90N186877: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N186877();
  BEGIN
                jretv := jm90getKeyName9019090hI9090cCanvas(jgetf90abCanvas9090cABToGBUtil(ABToGBUtil9090s90getInstance9009090h()), this.f90lastPressedCode); jret := TRUE; RETURN;
  END jtry90N186877;
BEGIN
        this.f90polledLetters := ((jr90ishl(1, 26)) - 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (~this.f90keySeen) THEN
            RETURN jr90str("");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90lastPressedCode = Canvas9090sget90UP()) THEN
            RETURN jr90str("Up");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90lastPressedCode = Canvas9090sget90DOWN()) THEN
            RETURN jr90str("Down");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90lastPressedCode = Canvas9090sget90LEFT()) THEN
            RETURN jr90str("Left");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90lastPressedCode = Canvas9090sget90RIGHT()) THEN
            RETURN jr90str("Right");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90lastPressedCode = 32) THEN
            RETURN jr90str("Space");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jgetf90abCanvas9090cABToGBUtil(ABToGBUtil9090s90getInstance9009090h()) # NIL) THEN
            jtbrk90N186877 := FALSE; jtcont90N186877 := FALSE; jres90N186877 := NIL;
            jtry90N186877(); jres90N186877 := jr90takeExc();
            IF jres90N186877 # NIL THEN
                jexc90N186877 := jr90excObj(jres90N186877);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF jisa90Exception(jexc90N186877) THEN
                    l90unmapped := jexc90N186877;
                ELSE
                    jr90throw(jres90N186877);
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jret THEN RETURN jretv END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN String9090s90valueOf9019090hC(jr90c16(this.f90lastPressedCode));
    RETURN NIL;
END m90lastPressedKey9009090p90rT;
(*jparams GDInstructionState__m_gamepadButtonState_6__pITTTIZ_rV _,String,String,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90gamepadButtonState9069090pITTTIZ90rV*(l90player: INTEGER; l90controller: Object; l90layout90j1: Object; l90button: Object; l90id90j2: INTEGER; l90held: BOOLEAN);
BEGIN
        IF l90held THEN
            GDInstructionState9090u90gamepadButton9059090hITTTI(this.jself, l90player, l90controller, l90layout90j1, l90button, l90id90j2);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jm90containsKey9019090hI9090cHashMap(this.f90controllerDown, l90player) & jm90remove9019090hI9090cHashSet(jm90get9019090hI9090cHashMap(this.f90controllerDown, l90player), l90id90j2)) THEN
            jm90add9019090hI9090cHashSet(this.f90releasedControllers, l90player);
            IF jr90exc # NIL THEN RETURN END;
            jm90remove9019090hT9090cHashSet(jm90get9019090hI9090cHashMap(this.f90heldButtons, l90player), l90button);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90containsKey9019090hI9090cHashMap(this.f90controllerReleases, l90player)) THEN
                jm90put9029090hIO9090cHashMap(this.f90controllerReleases, l90player, HashSet9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cHashSet(jm90get9019090hI9090cHashMap(this.f90controllerReleases, l90player), l90button);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90gamepadButtonState9069090pITTTIZ90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90gamepadCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cHashMap(this.f90controllerNames);
    RETURN 0;
END m90gamepadCount9009090p90rI;
(*jparams GDInstructionState__m_buttonHeld_2__pIT_rZ _,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90buttonHeld9029090pIT90rZ*(l90player: INTEGER; l90button: Object): BOOLEAN;
  PROCEDURE jif90N1879908(): BOOLEAN;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90button) THEN RETURN (~jm90isEmpty9009090h9090cHashSet(jm90get9019090hI9090cHashMap(this.f90heldButtons, l90player))) ELSE RETURN jm90contains9019090hT9090cHashSet(jm90get9019090hI9090cHashMap(this.f90heldButtons, l90player), l90button) END;
  END jif90N1879908;
BEGIN
        RETURN (jm90containsKey9019090hI9090cHashMap(this.f90heldButtons, l90player) & (jif90N1879908()));
    RETURN FALSE;
END m90buttonHeld9029090pIT90rZ;
(*jparams GDInstructionState__m_buttonReleased_2__pIT_rZ _,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90buttonReleased9029090pIT90rZ*(l90player: INTEGER; l90button: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hI9090cHashMap(this.f90controllerReleases, l90player) & jm90contains9019090hT9090cHashSet(jm90get9019090hI9090cHashMap(this.f90controllerReleases, l90player), l90button));
    RETURN FALSE;
END m90buttonReleased9029090pIT90rZ;
(*jparams GDInstructionState__m_stick_3__pITZ_rD _,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90stick9039090pITZ90rD*(l90player: INTEGER; l90name: Object; l90angle90j1: BOOLEAN): LONGREAL;
  VAR
    l90x90j1: LONGREAL;
    l90y90j1: LONGREAL;
  PROCEDURE jif90N188374(): LONGREAL;
  BEGIN
    IF l90angle90j1 THEN RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(l90y90j1, l90x90j1)) ELSE RETURN Math9090s90min9029090hID(1, Math9090s90sqrt9019090hD(((l90x90j1 * l90x90j1) + (l90y90j1 * l90y90j1)))) END;
  END jif90N188374;
BEGIN
        l90x90j1 := jr90d(GDInstructionState9090u90axisValue9039090hITT(this.jself, l90player, l90name, jr90str("Horizontal")));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90y90j1 := jr90d(GDInstructionState9090u90axisValue9039090hITT(this.jself, l90player, l90name, jr90str("Vertical")));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jif90N188374();
    RETURN 0.0D0;
END m90stick9039090pITZ90rD;
PROCEDURE (VAR this: GDInstructionStateDesc) m90anyGamepadButtonReleased9019090pI90rZ*(l90player: INTEGER): BOOLEAN;
BEGIN
        RETURN jm90contains9019090hI9090cHashSet(this.f90releasedControllers, l90player);
    RETURN FALSE;
END m90anyGamepadButtonReleased9019090pI90rZ;
(*jparams GDInstructionState__m_gamepadJustPressed_2__pIT_rZ _,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90gamepadJustPressed9029090pIT90rZ*(l90player: INTEGER; l90button: Object): BOOLEAN;
BEGIN
        RETURN (jm90containsKey9019090hI9090cHashMap(this.f90controllerPresses, l90player) & jm90contains9019090hT9090cHashSet(jm90get9019090hI9090cHashMap(this.f90controllerPresses, l90player), l90button));
    RETURN FALSE;
END m90gamepadJustPressed9029090pIT90rZ;
(*jparams GDInstructionState__m_gamepadButton_5__pITTTI_rV _,String,String,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90gamepadButton9059090pITTTI90rV*(l90player: INTEGER; l90controller: Object; l90layout90j1: Object; l90button: Object; l90id90j2: INTEGER);
BEGIN
        GDInstructionState9090u90gamepadButton9049090hITTT(this.jself, l90player, l90controller, l90layout90j1, l90button);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hII9090cHashMap(this.f90lastButtonIds, l90player, l90id90j2);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90controllerDown, l90player)) THEN
            jm90put9029090hIO9090cHashMap(this.f90controllerDown, l90player, HashSet9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90add9019090hI9090cHashSet(jm90get9019090hI9090cHashMap(this.f90controllerDown, l90player), l90id90j2) THEN
            IF (~jm90containsKey9019090hI9090cHashMap(this.f90heldButtons, l90player)) THEN
                jm90put9029090hIO9090cHashMap(this.f90heldButtons, l90player, HashSet9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cHashSet(jm90get9019090hI9090cHashMap(this.f90heldButtons, l90player), l90button);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90containsKey9019090hI9090cHashMap(this.f90controllerPresses, l90player)) THEN
                jm90put9029090hIO9090cHashMap(this.f90controllerPresses, l90player, HashSet9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cHashSet(jm90get9019090hI9090cHashMap(this.f90controllerPresses, l90player), l90button);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90gamepadButton9059090pITTTI90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90lastButtonId9019090pI90rI*(l90player: INTEGER): INTEGER;
BEGIN
        RETURN jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hII9090cHashMap(this.f90lastButtonIds, l90player, (-1)));
    RETURN 0;
END m90lastButtonId9019090pI90rI;
(*jparams GDInstructionState__m_gamepadStick_5__pITZFF_rV _,String,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90gamepadStick9059090pITZFF90rV*(l90player: INTEGER; l90controller: Object; l90right90j2: BOOLEAN; l90x90j3: REAL; l90y90j3: REAL);
  VAR
    l90axes: JFloatArray;
    l90index: INTEGER;
  PROCEDURE jif90N18999903(): INTEGER;
  BEGIN
    IF l90right90j2 THEN RETURN 2 ELSE RETURN 0 END;
  END jif90N18999903;
BEGIN
        jm90put9029090hIT9090cHashMap(this.f90controllerNames, l90player, l90controller);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90stickPositions, l90player)) THEN
            jm90put9029090hIAF9090cHashMap(this.f90stickPositions, l90player, jr90newFloatArray(4));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90axes := jr90toFloatArray(jm90get9019090hI9090cHashMap(this.f90stickPositions, l90player));
        IF jr90exc # NIL THEN RETURN END;
        l90index := jif90N18999903();
        IF jr90exc # NIL THEN RETURN END;
        l90axes.a[l90index] := Math9090s90max9029090hIF((-1), Math9090s90min9029090hIF(1, l90x90j3));
        IF jr90exc # NIL THEN RETURN END;
        l90axes.a[(l90index + 1)] := Math9090s90max9029090hIF((-1), Math9090s90min9029090hIF(1, l90y90j3));
        IF jr90exc # NIL THEN RETURN END;
END m90gamepadStick9059090pITZFF90rV;
(*jparams GDInstructionState__m_axisValue_3__pITT_rF _,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90axisValue9039090pITT90rF*(l90player: INTEGER; l90stick: Object; l90direction: Object): REAL;
  VAR
    l90axes: JFloatArray;
    l90index: INTEGER;
  PROCEDURE jif90N19903899(): INTEGER;
  BEGIN
    IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("right"), l90stick) THEN RETURN 2 ELSE RETURN 0 END;
  END jif90N19903899;
BEGIN
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90stickPositions, l90player)) THEN
            RETURN 0.0E0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90axes := jr90toFloatArray(jm90get9019090hI9090cHashMap(this.f90stickPositions, l90player));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90index := jif90N19903899();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("horizontal"), l90direction) THEN
            RETURN l90axes.a[l90index];
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("vertical"), l90direction) THEN
            RETURN l90axes.a[(l90index + 1)];
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("left"), l90direction) THEN
            RETURN Math9090s90max9029090hIF(0, (-l90axes.a[l90index]));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("right"), l90direction) THEN
            RETURN Math9090s90max9029090hIF(0, l90axes.a[l90index]);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("up"), l90direction) THEN
            RETURN Math9090s90max9029090hIF(0, (-l90axes.a[(l90index + 1)]));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("down"), l90direction) THEN
            RETURN Math9090s90max9029090hIF(0, l90axes.a[(l90index + 1)]);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN 0.0E0;
    RETURN 0.0E0;
END m90axisValue9039090pITT90rF;
(*jparams GDInstructionState__m_gamepadButton_4__pITTT_rV _,String,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90gamepadButton9049090pITTT90rV*(l90player: INTEGER; l90controller: Object; l90layout90j1: Object; l90button: Object);
BEGIN
        jm90put9029090hIT9090cHashMap(this.f90controllerNames, l90player, l90controller);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90controllerButtons, l90player)) THEN
            jm90put9029090hIO9090cHashMap(this.f90controllerButtons, l90player, HashMap9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTT9090cHashMap(jm90get9019090hI9090cHashMap(this.f90controllerButtons, l90player), l90layout90j1, l90button);
        IF jr90exc # NIL THEN RETURN END;
END m90gamepadButton9049090pITTT90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90disconnectGamepad9019090pI90rV*(l90player: INTEGER);
BEGIN
        jm90remove9019090hI9090cHashMap(this.f90lastButtonIds, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90controllerDown, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90controllerPresses, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90controllerReleases, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90heldButtons, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashSet(this.f90releasedControllers, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90stickPositions, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90controllerNames, l90player);
        IF jr90exc # NIL THEN RETURN END;
        jm90remove9019090hI9090cHashMap(this.f90controllerButtons, l90player);
        IF jr90exc # NIL THEN RETURN END;
END m90disconnectGamepad9019090pI90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90gamepadType9019090pI90rT*(l90player: INTEGER): Object;
BEGIN
        RETURN jm90getOrDefault9029090hIT9090cHashMap(this.f90controllerNames, l90player, jr90str(""));
    RETURN NIL;
END m90gamepadType9019090pI90rT;
(*jparams GDInstructionState__m_lastGamepadButton_2__pIT_rT _,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90lastGamepadButton9029090pIT90rT*(l90player: INTEGER; l90layout90j1: Object): Object;
BEGIN
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90controllerButtons, l90player)) THEN
            RETURN jr90str("");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90getOrDefault9029090hTT9090cHashMap(jm90get9019090hI9090cHashMap(this.f90controllerButtons, l90player), l90layout90j1, jr90str(""));
    RETURN NIL;
END m90lastGamepadButton9029090pIT90rT;
(*jparams GDInstructionState__m_updateTextEntries_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateTextEntries9019090pO90rV*(l90entries: Object);
  VAR
    l90entry: Object;
    l90code: INTEGER;
    l90index: INTEGER;
    jfi90N1992121: INTEGER;
    jfit90N1992121: Object;
BEGIN
        l90index := 0;
        LOOP
            IF ~((l90index < jm90size9009090h9090cBasicArrayList(l90entries))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90entry := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90entries, l90index));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jgetf90textEntryActive9090cGDGameLayer(l90entry)) THEN
                jr90setget(jgetf90textEntryActive9090cGDGameLayer(l90entry), TRUE);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90textEntryValue9090cGDGameLayer(l90entry), jr90str(""));
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jfit90N1992121 := jm90iterator9009090h(this.f90pressed);
            IF jr90exc # NIL THEN RETURN END;
            jfi90N1992121 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1992121) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90code := jm90intValue9009090h9090cInteger(jm90next9009090h9090cIterator(jfit90N1992121));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90code = 8) & (~jm90isEmpty9009090h9090cString(jgetf90textEntryValue9090cGDGameLayer(l90entry)))) THEN
                    jr90setget(jgetf90textEntryValue9090cGDGameLayer(l90entry), jm90substring9029090hII9090cString(jgetf90textEntryValue9090cGDGameLayer(l90entry), 0, (jm90length9009090h9090cString(jgetf90textEntryValue9090cGDGameLayer(l90entry)) - 1)));
                    IF jr90exc # NIL THEN RETURN END;
                ELSIF ((l90code >= 32) & (l90code <= 126)) THEN
                    jr90setget(jgetf90textEntryValue9090cGDGameLayer(l90entry), jr90concat(jgetf90textEntryValue9090cGDGameLayer(l90entry), jr90strC(jr90c16(l90code))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
                EXIT;
            END;
            l90index := l90index + 1;
        END;
END m90updateTextEntries9019090pO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90key9029090pIZ90rV*(l90code: INTEGER; l90held: BOOLEAN);
BEGIN
        IF l90held THEN
            IF jm90add9019090hI9090cHashSet(this.f90down, l90code) THEN
                jm90add9019090hI9090cHashSet(this.f90pressed, l90code);
                IF jr90exc # NIL THEN RETURN END;
                this.f90lastPressedCode := l90code;
                this.f90keySeen := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            IF jm90remove9019090hI9090cHashSet(this.f90down, l90code) THEN
                jm90add9019090hI9090cHashSet(this.f90released, l90code);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90key9029090pIZ90rV;
(*jparams GDInstructionState__m_justPressed_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90justPressed9019090pT90rZ*(l90name: Object): BOOLEAN;
BEGIN
        RETURN GDInstructionState9090u90hasKey9029090hOT(this.jself, this.f90pressed, l90name);
    RETURN FALSE;
END m90justPressed9019090pT90rZ;
(*jparams GDInstructionState__m_held_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90held9019090pT90rZ*(l90name: Object): BOOLEAN;
BEGIN
        RETURN GDInstructionState9090u90hasKey9029090hOT(this.jself, this.f90down, l90name);
    RETURN FALSE;
END m90held9019090pT90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90anyKeyPressed9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cHashSet(this.f90down));
    RETURN FALSE;
END m90anyKeyPressed9009090p90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90anyKeyReleased9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cHashSet(this.f90released));
    RETURN FALSE;
END m90anyKeyReleased9009090p90rZ;
(*jparams GDInstructionState__m_justReleased_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90justReleased9019090pT90rZ*(l90name: Object): BOOLEAN;
BEGIN
        RETURN GDInstructionState9090u90hasKey9029090hOT(this.jself, this.f90released, l90name);
    RETURN FALSE;
END m90justReleased9019090pT90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90pollsPhysicalKey9019090pI90rZ*(l90code: INTEGER): BOOLEAN;
BEGIN
        RETURN ((((l90code = 32) & this.f90pollsSpace)) OR (((l90code = 17) & this.f90pollsControl)));
    RETURN FALSE;
END m90pollsPhysicalKey9019090pI90rZ;
(*jparams GDInstructionState__m_hasKey_2__pOT_rZ HashSet,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90hasKey9029090pOT90rZ*(l90keys: Object; l90name: Object): BOOLEAN;
  VAR
    l90letter: INTEGER;
    l90unmapped: Object;
    l90code90j1: Object;
    jfi90N19949968: INTEGER;
    jfit90N19949968: Object;
    jres90N1995202: Object;
    jexc90N1995202: Object;
    jtbrk90N1995202: BOOLEAN;
    jtcont90N1995202: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N1995202();
  BEGIN
                IF ((jgetf90abCanvas9090cABToGBUtil(ABToGBUtil9090s90getInstance9009090h()) # NIL) & jm90equalsIgnoreCase9019090hT9090cString(l90name, jm90getKeyName9019090hI9090cCanvas(jgetf90abCanvas9090cABToGBUtil(ABToGBUtil9090s90getInstance9009090h()), jm90intValue9009090h9090cNumber(l90code90j1)))) THEN
                    jretv := TRUE; jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N1995202;
BEGIN
        IF (jm90length9009090h9090cString(l90name) = 1) THEN
            l90letter := Character9090s90toUpperCase9019090hU(jm90charAt9019090hI9090cString(l90name, 0));
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((l90letter >= 65) & (l90letter <= 90)) THEN
                this.f90polledLetters := jr90borI(this.f90polledLetters, jr90ishl(1, ((l90letter - 65))));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Add"), l90name) THEN
            RETURN (jm90contains9019090hI9090cHashSet(l90keys, 107) OR jm90contains9019090hI9090cHashSet(l90keys, 43));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Subtract"), l90name) THEN
            RETURN (jm90contains9019090hI9090cHashSet(l90keys, 109) OR jm90contains9019090hI9090cHashSet(l90keys, 45));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equalsIgnoreCase9019090hT9090cString(jr90str("LShift"), l90name) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("RShift"), l90name)) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, 16);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("LControl"), l90name) THEN
            this.f90pollsControl := TRUE;
            RETURN jm90contains9019090hI9090cHashSet(l90keys, 17);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equalsIgnoreCase9019090hT9090cString(jr90str("Back"), l90name) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("Backspace"), l90name)) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, 8);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90length9009090h9090cString(l90name) = 4) & jm90startsWith9019090hT9090cString(l90name, jr90str("Num"))) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90name, 3))) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, jr90l2i(jm90charAt9019090hI9090cString(l90name, 3)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90length9009090h9090cString(l90name) = 7) & jm90startsWith9019090hT9090cString(l90name, jr90str("Numpad"))) & Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90name, 6))) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, jr90l2i(jm90charAt9019090hI9090cString(l90name, 6)));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Escape"), l90name) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, 27);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Delete"), l90name) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, 127);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Space"), l90name) THEN
            this.f90pollsSpace := TRUE;
            RETURN jm90contains9019090hI9090cHashSet(l90keys, 32);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Up"), l90name) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, Canvas9090sget90UP());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Down"), l90name) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, Canvas9090sget90DOWN());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Left"), l90name) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, Canvas9090sget90LEFT());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("Right"), l90name) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, Canvas9090sget90RIGHT());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90equalsIgnoreCase9019090hT9090cString(jr90str("Return"), l90name) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("NumpadReturn"), l90name)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("Fire"), l90name)) THEN
            RETURN jm90contains9019090hI9090cHashSet(l90keys, Canvas9090sget90KEY90NUM0());
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N19949968 := jm90iterator9009090h(l90keys);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N19949968 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N19949968) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
                l90code90j1 := jm90next9009090h9090cIterator(jfit90N19949968);
                IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((jm90length9009090h9090cString(l90name) = 1) & (Character9090s90toLowerCase9019090hC(jr90c16(jm90intValue9009090h9090cInteger(l90code90j1))) = Character9090s90toLowerCase9019090hU(jm90charAt9019090hI9090cString(l90name, 0)))) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (((jm90length9009090h9090cString(l90name) = 1) & (l90code90j1 >= 32)) & (l90code90j1 <= 126)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jtbrk90N1995202 := FALSE; jtcont90N1995202 := FALSE; jres90N1995202 := NIL;
            jtry90N1995202(); jres90N1995202 := jr90takeExc();
            IF jres90N1995202 # NIL THEN
                jexc90N1995202 := jr90excObj(jres90N1995202);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jisa90Exception(jexc90N1995202) THEN
                    l90unmapped := jexc90N1995202;
                ELSE
                    jr90throw(jres90N1995202);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jret THEN RETURN jretv END;
                EXIT;
            END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90hasKey9029090pOT90rZ;
(*jparams GDInstructionState__m_beginLinkedPress_7__pOTTIAOII_rZ GDSceneGlobals,String,String,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90beginLinkedPress9079090pOTTIAOII90rZ*(l90scene: Object; l90sourceName: Object; l90targetName: Object; l90pointerId: INTEGER; l90slots: JObjArray; l90sourceSlot: INTEGER; l90targetSlot: INTEGER): BOOLEAN;
  VAR
    l90sources: Object;
    l90targets: Object;
    l90source90j1: Object;
    l90target90j1: Object;
    l90index: INTEGER;
    jfi90N1996812: INTEGER;
    jfit90N1996812: Object;
BEGIN
        IF ((~jm90containsKey9019090hI9090cHashMap(this.f90pressedPoints, l90pointerId)) OR (~jm90containsKey9019090hI9090cHashMap(this.f90touchPoints, l90pointerId))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90sources := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90sourceName, l90sources);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90targets := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90targetName, l90targets);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90index := (jm90size9009090h9090cArrayList(l90sources) - 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        LOOP
            IF ~((l90index >= 0)) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            LOOP
            l90source90j1 := jm90get9019090hI9090cArrayList(l90sources, l90index);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((((jm90isDestroyed9009090h9090cGDGameLayer(l90source90j1) OR (~jm90isVisible9009090h9090cGDGameLayer(l90source90j1))) OR (~jgetf90sceneLayerVisible9090cGDGameLayer(l90source90j1))) OR (~GDInstructionState9090u90inside9029090hOO(this.jself, l90source90j1, jm90get9019090hI9090cHashMap(this.f90pressedPoints, l90pointerId)))) OR (~GDInstructionState9090u90inside9029090hOO(this.jself, l90source90j1, jm90get9019090hI9090cHashMap(this.f90touchPoints, l90pointerId)))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfit90N1996812 := jm90iterator9009090h(l90targets);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jfi90N1996812 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N1996812) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                LOOP
                    l90target90j1 := jm90next9009090h9090cIterator(jfit90N1996812);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                IF (jm90isDestroyed9009090h9090cGDGameLayer(l90target90j1) OR (~((jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90source90j1), l90target90j1) OR jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90target90j1), l90source90j1))))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90push9019090hO9090cArrayDeque(this.f90linkedPresses, LinkedPress9090new9049090hAOIIO(l90slots, l90sourceSlot, l90targetSlot, this.f90releasedGroups));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90put9029090hTO9090cHashMap(this.f90releasedGroups, l90sourceName, l90source90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90put9029090hTO9090cHashMap(this.f90releasedGroups, l90targetName, l90target90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90slots.a[l90sourceSlot] := l90source90j1;
                l90slots.a[l90targetSlot] := l90target90j1;
                RETURN TRUE;
                    EXIT;
                END;
            END;
            RETURN FALSE;
                EXIT;
            END;
            l90index := l90index - 1;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90beginLinkedPress9079090pOTTIAOII90rZ;
PROCEDURE (VAR this: GDInstructionStateDesc) m90endLinkedPress9009090p90rV*();
  VAR
    l90saved: Object;
BEGIN
        l90saved := jm90pop9009090h9090cArrayDeque(this.f90linkedPresses);
        IF jr90exc # NIL THEN RETURN END;
        jr90asetObjArray(jgetf90slots9090cLinkedPress(l90saved), jgetf90sourceSlot9090cLinkedPress(l90saved), jgetf90previousSource9090cLinkedPress(l90saved));
        IF jr90exc # NIL THEN RETURN END;
        jr90asetObjArray(jgetf90slots9090cLinkedPress(l90saved), jgetf90targetSlot9090cLinkedPress(l90saved), jgetf90previousTarget9090cLinkedPress(l90saved));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90releasedGroups);
        IF jr90exc # NIL THEN RETURN END;
        jm90putAll9019090hO9090cHashMap(this.f90releasedGroups, jgetf90previousPicks9090cLinkedPress(l90saved));
        IF jr90exc # NIL THEN RETURN END;
END m90endLinkedPress9009090p90rV;
(*jparams GDInstructionState__m_pickPressedGroup_4__pOOTT_rZ GDSceneGlobals,GDGlobals,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pickPressedGroup9049090pOOTT90rZ*(l90scene: Object; l90game: Object; l90group90j1: Object; l90button: Object): BOOLEAN;
  VAR
    l90start90j2: Object;
    jfi90N1997833: INTEGER;
    jfit90N1997833: Object;
BEGIN
        IF (~GDInstructionState9090u90pointerDown9019090hT(this.jself, l90button)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfit90N1997833 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90pressedPoints));
        IF jr90exc # NIL THEN RETURN FALSE END;
        jfi90N1997833 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N1997833) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90start90j2 := jm90next9009090h9090cIterator(jfit90N1997833);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF GDInstructionState9090u90pickGroupAt9059090hOOTII(this.jself, l90scene, l90game, l90group90j1, jm90getX9009090h9090cGPoint(l90start90j2), jm90getY9009090h9090cGPoint(l90start90j2)) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        RETURN FALSE;
    RETURN FALSE;
END m90pickPressedGroup9049090pOOTT90rZ;
(*jparams GDInstructionState__m_pickGroupAt_5__pOOTII_rZ GDSceneGlobals,GDGlobals,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pickGroupAt9059090pOOTII90rZ*(l90scene: Object; l90game: Object; l90group90j1: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90objects90j1: Object;
    l90rectangles: Object;
    l90anyType90j1: Object;
    l90index: INTEGER;
BEGIN
        l90objects90j1 := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90group90j1, l90objects90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90isEmpty9009090h9090cArrayList(l90objects90j1) THEN
            jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90game, l90group90j1, l90objects90j1);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90rectangles := RectangleCollisionUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90index := (jm90size9009090h9090cArrayList(l90objects90j1) - 1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        WHILE (l90index >= 0) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90anyType90j1 := jm90get9019090hI9090cArrayList(l90objects90j1, l90index);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF ((((~jm90isDestroyed9009090h9090cGDGameLayer(l90anyType90j1)) & GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90anyType90j1)))) & jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(l90rectangles, jm90getXP9009090h9090cGDGameLayer(l90anyType90j1), jm90getYP9009090h9090cGDGameLayer(l90anyType90j1), jm90getX29009090h9090cGDGameLayer(l90anyType90j1), jm90getY29009090h9090cGDGameLayer(l90anyType90j1), GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90anyType90j1, l90x, TRUE), GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90anyType90j1, l90y, FALSE))) & (((~jm90containsKey9019090hT9090cHashMap(this.f90releasedGroups, l90group90j1)) OR (jm90getZP9009090h9090cGDGameLayer(jm90get9019090hT9090cHashMap(this.f90releasedGroups, l90group90j1)) < jm90getZP9009090h9090cGDGameLayer(l90anyType90j1))))) THEN
                jm90put9029090hTO9090cHashMap(this.f90releasedGroups, l90group90j1, l90anyType90j1);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := l90index - 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90containsKey9019090hT9090cHashMap(this.f90releasedGroups, l90group90j1);
    RETURN FALSE;
END m90pickGroupAt9059090pOOTII90rZ;
(*jparams GDInstructionState__m_groupPick_1__pT_rO String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90groupPick9019090pT90rO*(l90group90j1: Object): Object;
BEGIN
        RETURN jm90get9019090hT9090cHashMap(this.f90releasedGroups, l90group90j1);
    RETURN NIL;
END m90groupPick9019090pT90rO;
(*jparams GDInstructionState__m_endGroupPick_1__pT_rV String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90endGroupPick9019090pT90rV*(l90group90j1: Object);
BEGIN
        jm90remove9019090hT9090cHashMap(this.f90releasedGroups, l90group90j1);
        IF jr90exc # NIL THEN RETURN END;
END m90endGroupPick9019090pT90rV;
(*jparams GDInstructionState__m_deleteGroupPick_1__pT_rZ String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90deleteGroupPick9019090pT90rZ*(l90group90j1: Object): BOOLEAN;
  VAR
    l90picked: Object;
BEGIN
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90releasedGroups, l90group90j1)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90picked := jm90get9019090hT9090cHashMap(this.f90releasedGroups, l90group90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (~jm90isDestroyed9009090h9090cGDGameLayer(l90picked)) THEN
            jm90setDestroyed9019090hZ9090cGDGameLayer(l90picked, TRUE);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90deleteGroupPick9019090pT90rZ;
(*jparams GDInstructionState__m_pickAt_3__pOII_rI BasicArrayList,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pickAt9039090pOII90rI*(l90layers: Object; l90x: INTEGER; l90y: INTEGER): INTEGER;
  VAR
    l90rectangles: Object;
    l90selected: INTEGER;
    l90top: INTEGER;
    l90layer90j2: Object;
    l90i: INTEGER;
BEGIN
        l90rectangles := RectangleCollisionUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90selected := (-1);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90top := Integer9090sget90MIN90VALUE();
        IF jr90exc # NIL THEN RETURN 0 END;
        l90i := (jm90size9009090h9090cBasicArrayList(l90layers) - 1);
        IF jr90exc # NIL THEN RETURN 0 END;
        WHILE (l90i >= 0) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (((GDInstructionState9090u90layerVisible9019090hT(this.jself, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2))) & (((l90selected < 0) OR (jm90getZP9009090h9090cGDGameLayer(l90layer90j2) > l90top)))) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2))) & jm90isInside9069090hIIIIII9090cRectangleCollisionUtil(l90rectangles, jm90getXP9009090h9090cGDGameLayer(l90layer90j2), jm90hitTop9009090h9090cGDGameLayer(l90layer90j2), jm90getX29009090h9090cGDGameLayer(l90layer90j2), jm90hitBottom9009090h9090cGDGameLayer(l90layer90j2), GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90layer90j2, l90x, TRUE), GDInstructionState9090u90groupCoordinate9039090hOIZ(this.jself, l90layer90j2, l90y, FALSE))) THEN
                l90selected := l90i;
                l90top := jm90getZP9009090h9090cGDGameLayer(l90layer90j2);
                IF jr90exc # NIL THEN RETURN 0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90i := l90i - 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90selected;
    RETURN 0;
END m90pickAt9039090pOII90rI;
(*jparams GDInstructionState__m_selectedLayers_3__pOTI_rAO GDSceneGlobals,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90selectedLayers9039090pOTI90rAO*(l90scene: Object; l90name: Object; l90node: INTEGER): JObjArray;
  VAR
    l90layers90j2: Object;
BEGIN
        l90layers90j2 := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90name, l90layers90j2);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90restrict9019090hO9090cGDInstanceSelection(GDInstructionState9090u90picks9019090hI(this.jself, l90node), l90layers90j2);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toArray9019090hAO9090cArrayList(l90layers90j2, jr90newObjArray(0));
    RETURN NIL;
END m90selectedLayers9039090pOTI90rAO;
PROCEDURE (VAR this: GDInstructionStateDesc) m90picks9019090pI90rO*(l90node: INTEGER): Object;
BEGIN
        IF (~jm90containsKey9019090hI9090cHashMap(this.f90instancePicks, l90node)) THEN
            jm90put9029090hIO9090cHashMap(this.f90instancePicks, l90node, GDInstanceSelection9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hI9090cHashMap(this.f90instancePicks, l90node);
    RETURN NIL;
END m90picks9019090pI90rO;
(*jparams GDInstructionState__m_isPicked_2__pIO_rZ _,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90isPicked9029090pIO90rZ*(l90node: INTEGER; l90layer90j2: Object): BOOLEAN;
BEGIN
        RETURN jm90includes9019090hO9090cGDInstanceSelection(GDInstructionState9090u90picks9019090hI(this.jself, l90node), l90layer90j2);
    RETURN FALSE;
END m90isPicked9029090pIO90rZ;
(*jparams GDInstructionState__m_pickedLayer_3__pOTI_rO GDSceneGlobals,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90pickedLayer9039090pOTI90rO*(l90scene: Object; l90name: Object; l90node: INTEGER): Object;
  VAR
    l90candidates90j1: Object;
    l90layer90j2: Object;
    jfi90N201145: INTEGER;
    jfit90N201145: Object;
BEGIN
        l90candidates90j1 := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90collect9039090hOTO9090cGDInstructionVariables(this.f90variables, l90scene, l90name, l90candidates90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        jfit90N201145 := jm90iterator9009090h(l90candidates90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N201145 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N201145) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90layer90j2 := jm90next9009090h9090cIterator(jfit90N201145);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF GDInstructionState9090u90isPicked9029090hIO(this.jself, l90node, l90layer90j2) THEN
                RETURN l90layer90j2;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        jr90throw(IllegalStateException9090new9019090hT(jr90concat(jr90str("No selected instance of "), l90name)));
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90pickedLayer9039090pOTI90rO;
PROCEDURE (VAR this: GDInstructionStateDesc) m90finishFrame9009090p90rV*();
  VAR
    l90selection: Object;
    jfi90N201464: INTEGER;
    jfit90N201464: Object;
BEGIN
        jm90clear9009090h9090cHashSet(this.f90cancelledDrags);
        IF jr90exc # NIL THEN RETURN END;
        jm90finishFrame9009090h9090cGDRelativePointer(this.f90relativePointer);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90nearestByNode);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N201464 := jm90iterator9009090h(jm90values9009090h9090cHashMap(this.f90instancePicks));
        IF jr90exc # NIL THEN RETURN END;
        jfi90N201464 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N201464) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            l90selection := jm90next9009090h9090cIterator(jfit90N201464);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDInstanceSelection(l90selection);
            IF jr90exc # NIL THEN RETURN END;
        END;
        this.f90touchStarted := FALSE;
        jm90clear9009090h9090cArrayList(this.f90touchStarts);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90touchEnds);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90dropped);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90eventNumbers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90clickStarts);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90clickEnds);
        IF jr90exc # NIL THEN RETURN END;
        this.f90clickedObject := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90resumed := FALSE;
        jm90clear9009090h9090cHashSet(this.f90pressed);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90released);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90releasedControllers);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90controllerPresses);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90controllerReleases);
        IF jr90exc # NIL THEN RETURN END;
        this.f90sceneStarted := FALSE;
END m90finishFrame9009090p90rV;
(*jparams GDInstructionState__m_setLoopIndex_2__pTI_rV String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90setLoopIndex9029090pTI90rV*(l90key: Object; l90index: INTEGER);
BEGIN
        jm90put9029090hTD9090cHashMap(this.f90eventNumbers, l90key, jr90d(l90index));
        IF jr90exc # NIL THEN RETURN END;
END m90setLoopIndex9029090pTI90rV;
(*jparams GDInstructionState__m_eventNumber_1__pT_rI String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90eventNumber9019090pT90rI*(l90key: Object): INTEGER;
BEGIN
        RETURN jm90intValue9009090h(jm90getOrDefault9029090hTD9090cHashMap(this.f90eventNumbers, l90key, 0.0D0));
    RETURN 0;
END m90eventNumber9019090pT90rI;
(*jparams GDInstructionState__m_structureNumber_3__pTTT_rI String,String,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90structureNumber9039090pTTT90rI*(l90array: Object; l90index90j1: Object; l90key: Object): INTEGER;
  VAR
    l90path: Object;
BEGIN
        l90path := jr90concat(jr90concat(jr90concat(jr90concat(l90array, jr90str("[")), jr90strI(GDInstructionState9090u90eventNumber9019090hT(this.jself, l90index90j1))), jr90str("].")), l90key);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90d2i(Double9090s90parseDouble9019090hU(jm90getOrDefault9029090hTT9090cHashMap(this.f90structureStrings, l90path, jr90str("0"))));
    RETURN 0;
END m90structureNumber9039090pTTT90rI;
(*jparams GDInstructionState__m_readText_3__pOOT_rT GDSceneGlobals,GDGlobals,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90readText9039090pOOT90rT*(l90scene: Object; l90game: Object; l90expression: Object): Object;
BEGIN
        RETURN jm90text9019090hT9090cGDInstructionOperands(GDInstructionOperands9090new9029090hOO(l90scene, l90game), l90expression);
    RETURN NIL;
END m90readText9039090pOOT90rT;
(*jparams GDInstructionState__m_readColor_3__pOOT_rI GDSceneGlobals,GDGlobals,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90readColor9039090pOOT90rI*(l90scene: Object; l90game: Object; l90expression: Object): INTEGER;
BEGIN
        RETURN jr90borI((-16777216), GDRichText9090s90rgb9019090hO(GDInstructionState9090u90readText9039090hOOT(this.jself, l90scene, l90game, l90expression)));
    RETURN 0;
END m90readColor9039090pOOT90rI;
(*jparams GDInstructionState__m_readNumber_3__pOOT_rI GDSceneGlobals,GDGlobals,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90readNumber9039090pOOT90rI*(l90scene: Object; l90game: Object; l90expression: Object): INTEGER;
BEGIN
        RETURN jr90d2i(GDInstructionState9090u90readDecimal9039090hOOT(this.jself, l90scene, l90game, l90expression));
    RETURN 0;
END m90readNumber9039090pOOT90rI;
(*jparams GDInstructionState__m_readDecimal_3__pOOT_rD GDSceneGlobals,GDGlobals,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90readDecimal9039090pOOT90rD*(l90scene: Object; l90game: Object; l90expression: Object): LONGREAL;
BEGIN
        RETURN jm90number9019090hT9090cGDInstructionOperands(GDInstructionOperands9090new9029090hOO(l90scene, l90game), l90expression);
    RETURN 0.0D0;
END m90readDecimal9039090pOOT90rD;
(*jparams GDInstructionState__m_repeatExtensionCount_4__pOOOT_rI GDSceneGlobals,GDGlobals,GDNode,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90repeatExtensionCount9049090pOOOT90rI*(l90scene: Object; l90game: Object; l90expression90j1: Object; l90argument: Object): INTEGER;
  VAR
    l90operands: Object;
    l90args: JObjArray;
  PROCEDURE jif90N203168(): JObjArray;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90argument) THEN RETURN jr90newObjArray(1) ELSE RETURN jr90putObj(jr90putObj(jr90newObjArray(2), 0, jr90str("")), 1, Double9090s90valueOf9019090hD(jm90number9019090hT9090cGDInstructionOperands(l90operands, l90argument))) END;
  END jif90N203168;
BEGIN
        l90operands := GDInstructionOperands9090new9029090hOO(l90scene, l90game);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90args := jif90N203168();
        IF jr90exc # NIL THEN RETURN 0 END;
        jm90processExtensionParams9049090hAOAIAJAF9090cGDNode(l90expression90j1, l90args, jr90newIntArray(jr90alen(l90args)), jr90newLongArray(jr90alen(l90args)), jr90newFloatArray(jr90alen(l90args)));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jm90intValue9009090h9090cNumber((jcast90Number(jm90getReturnValue9009090h9090cGDNode(l90expression90j1))));
    RETURN 0;
END m90repeatExtensionCount9049090pOOOT90rI;
(*jparams GDInstructionState__m_repeatCount_3__pOOT_rI GDSceneGlobals,GDGlobals,String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90repeatCount9039090pOOT90rI*(l90scene: Object; l90game: Object; l90expression: Object): INTEGER;
BEGIN
        RETURN jr90d2i(jm90number9019090hT9090cGDInstructionOperands(GDInstructionOperands9090new9029090hOO(l90scene, l90game), l90expression));
    RETURN 0;
END m90repeatCount9039090pOOT90rI;
(*jparams GDInstructionState__m_sineMotion_11__pOTDDDDDDDDJ_rV BasicArrayList,String,_,_,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90sineMotion90119090pOTDDDDDDDDJ90rV*(l90layers: Object; l90behavior: Object; l90x90j1: LONGREAL; l90y90j1: LONGREAL; l90horizontal90j1: LONGREAL; l90vertical90j1: LONGREAL; l90speedX: LONGREAL; l90speedY: LONGREAL; l90phaseX: LONGREAL; l90phaseY: LONGREAL; l90elapsed: LONGINT);
  VAR
    l90layer90j2: Object;
    l90initial90j1: BOOLEAN;
    l90location: JDoubleArray;
    l90left90j1: INTEGER;
    l90top: INTEGER;
    l90i: INTEGER;
  PROCEDURE ^ jif90N204140(): LONGREAL;
  PROCEDURE ^ jif90N204184(): LONGREAL;
  PROCEDURE ^ jif90N204342(): INTEGER;
  PROCEDURE ^ jif90N204532(): INTEGER;
  PROCEDURE jif90N204140(): LONGREAL;
  BEGIN
    IF l90initial90j1 THEN RETURN jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) ELSE RETURN l90x90j1 END;
  END jif90N204140;
  PROCEDURE jif90N204184(): LONGREAL;
  BEGIN
    IF l90initial90j1 THEN RETURN jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) ELSE RETURN l90y90j1 END;
  END jif90N204184;
  PROCEDURE jif90N204342(): INTEGER;
  BEGIN
    IF (l90horizontal90j1 = jr90d(0.0D0)) THEN RETURN jm90X9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) ELSE RETURN jr90l2i(Math9090s90round9019090hD((l90location.a[0] + (Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(l90location.a[2])) * l90horizontal90j1)))) END;
  END jif90N204342;
  PROCEDURE jif90N204532(): INTEGER;
  BEGIN
    IF (l90vertical90j1 = jr90d(0.0D0)) THEN RETURN jm90Y9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) ELSE RETURN jr90l2i(Math9090s90round9019090hD((l90location.a[1] + (Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(l90location.a[3])) * l90vertical90j1)))) END;
  END jif90N204532;
BEGIN
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90layers))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer90j2 := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90isDestroyed9009090h9090cGDGameLayer(l90layer90j2) OR (~GDInstructionState9090u90enabled9029090hOT(this.jself, l90layer90j2, l90behavior))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90oscillations, l90layer90j2)) THEN
                l90initial90j1 := ((l90x90j1 = jr90d(0.0D0)) & (l90y90j1 = jr90d(0.0D0)));
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hOAD9090cWeakHashMap(this.f90oscillations, l90layer90j2, jr90putDouble(jr90putDouble(jr90putDouble(jr90putDouble(jr90newDoubleArray(4), 0, jif90N204140()), 1, jif90N204184()), 2, l90phaseX), 3, l90phaseY));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90location := jr90toDoubleArray(jm90get9019090hO9090cWeakHashMap(this.f90oscillations, l90layer90j2));
            IF jr90exc # NIL THEN RETURN END;
            l90left90j1 := jif90N204342();
            IF jr90exc # NIL THEN RETURN END;
            l90top := jif90N204532();
            IF jr90exc # NIL THEN RETURN END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90layer90j2, l90left90j1, l90top, jm90getZP9009090h9090cGDGameLayer(l90layer90j2));
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90layer90j2, 0);
            IF jr90exc # NIL THEN RETURN END;
            l90location.a[2] := jr90drem(((l90location.a[2] + ((l90speedX * jr90d(jr90d(l90elapsed))) * 0.001D0))), 360.0D0);
            IF jr90exc # NIL THEN RETURN END;
            l90location.a[3] := jr90drem(((l90location.a[3] + ((l90speedY * jr90d(jr90d(l90elapsed))) * 0.001D0))), 360.0D0);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90sineMotion90119090pOTDDDDDDDDJ90rV;
(*jparams GDInstructionState__m_attached_2__pOO_rZ GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90attached9029090pOO90rZ*(l90child: Object; l90base: Object): BOOLEAN;
BEGIN
        RETURN ((jm90containsKey9019090hO9090cWeakHashMap(this.f90attachments, l90child) & (jgetf90base9090cAttachment(jm90get9019090hO9090cWeakHashMap(this.f90attachments, l90child)) = l90base)) & (~jm90isDestroyed9009090h9090cGDGameLayer(l90base)));
    RETURN FALSE;
END m90attached9029090pOO90rZ;
(*jparams GDInstructionState__m_stick_2__pOO_rV GDGameLayer,GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90stick9029090pOO90rV*(l90child: Object; l90base: Object);
BEGIN
        IF (l90child # l90base) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90attachments, l90child, Attachment9090new9029090hOO(l90child, l90base));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90stick9029090pOO90rV;
(*jparams GDInstructionState__m_unstick_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90unstick9019090pO90rV*(l90child: Object);
BEGIN
        jm90remove9019090hO9090cWeakHashMap(this.f90attachments, l90child);
        IF jr90exc # NIL THEN RETURN END;
END m90unstick9019090pO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateAttachments9009090p90rV*();
  VAR
    l90attachment: Object;
    l90child: Object;
    jfi90N20799996: INTEGER;
    jfit90N20799996: Object;
BEGIN
        IF (~jm90isEmpty9009090h9090cWeakHashMap(this.f90attachments)) THEN
            jfit90N20799996 := jm90iterator9009090h(jm90keySet9009090h9090cWeakHashMap(this.f90attachments));
            IF jr90exc # NIL THEN RETURN END;
            jfi90N20799996 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N20799996) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90child := jm90next9009090h9090cIterator(jfit90N20799996);
                IF jr90exc # NIL THEN RETURN END;
                l90attachment := jm90get9019090hO9090cWeakHashMap(this.f90attachments, l90child);
                IF jr90exc # NIL THEN RETURN END;
                IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90child)) & (~jm90isDestroyed9009090h9090cGDGameLayer(jgetf90base9090cAttachment(l90attachment)))) THEN
                    jm90apply9019090hO9090cAttachment(l90attachment, l90child);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateAttachments9009090p90rV;
(*jparams GDInstructionState__m_registerPlacementDepth_3__pOIZ_rV GDObject,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90registerPlacementDepth9039090pOIZ90rV*(l90anyType: Object; l90logicalDepth: INTEGER; l90zeroDefault: BOOLEAN);
  VAR
    l90layer90j1: Object;
    l90offset: INTEGER;
    l90next: INTEGER;
  PROCEDURE ^ jif90N2085996(): INTEGER;
  PROCEDURE ^ jif90N208607(): INTEGER;
  PROCEDURE jif90N2085996(): INTEGER;
  BEGIN
    IF l90zeroDefault THEN RETURN l90offset ELSE RETURN jif90N208607() END;
  END jif90N2085996;
  PROCEDURE jif90N208607(): INTEGER;
  BEGIN
    IF (jgetf90zOrder9090cGDObject(l90anyType) = Integer9090sget90MAX90VALUE()) THEN RETURN Integer9090sget90MAX90VALUE() ELSE RETURN (jgetf90zOrder9090cGDObject(l90anyType) + 1) END;
  END jif90N208607;
BEGIN
        l90layer90j1 := jgetf90gdLayerName9090cGDObject(l90anyType);
        IF jr90exc # NIL THEN RETURN END;
        l90offset := (jgetf90zOrder9090cGDObject(l90anyType) - l90logicalDepth);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90placementDepthBase9090cGDObject(l90anyType), l90offset);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTI9090cHashMap(this.f90depthOffsets, l90layer90j1, l90offset);
        IF jr90exc # NIL THEN RETURN END;
        l90next := jif90N2085996();
        IF jr90exc # NIL THEN RETURN END;
        IF ((~jm90containsKey9019090hT9090cHashMap(this.f90creationDepths, l90layer90j1)) OR (l90next > jm90intValue9009090h9090cNumber(jm90get9019090hT9090cHashMap(this.f90creationDepths, l90layer90j1)))) THEN
            jm90put9029090hTI9090cHashMap(this.f90creationDepths, l90layer90j1, l90next);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90registerPlacementDepth9039090pOIZ90rV;
(*jparams GDInstructionState__m_layerDepthOffset_1__pT_rI String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90layerDepthOffset9019090pT90rI*(l90layer90j1: Object): INTEGER;
  PROCEDURE jif90N20899699(): INTEGER;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90layer90j1) THEN RETURN 200 ELSE RETURN 0 END;
  END jif90N20899699;
BEGIN
        RETURN jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hTI9090cHashMap(this.f90depthOffsets, l90layer90j1, jif90N20899699()));
    RETURN 0;
END m90layerDepthOffset9019090pT90rI;
(*jparams GDInstructionState__m_creationDepth_1__pT_rI String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90creationDepth9019090pT90rI*(l90layer90j1: Object): INTEGER;
BEGIN
        RETURN jm90intValue9009090h9090cNumber(jm90getOrDefault9029090hTI9090cHashMap(this.f90creationDepths, l90layer90j1, GDInstructionState9090u90layerDepthOffset9019090hT(this.jself, l90layer90j1)));
    RETURN 0;
END m90creationDepth9019090pT90rI;
(*jparams GDInstructionState__m_sortByY_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90sortByY9019090pO90rV*(l90layer90j2: Object);
  VAR
    l90depth: INTEGER;
BEGIN
        l90depth := (jgetf90placementDepthBase9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)) + jm90getYP9009090h9090cGDGameLayer(l90layer90j2));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90depth # jm90getZP9009090h9090cGDGameLayer(l90layer90j2)) THEN
            jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer90j2)), l90depth);
            IF jr90exc # NIL THEN RETURN END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90layer90j2, jm90getXP9009090h9090cGDGameLayer(l90layer90j2), jm90getYP9009090h9090cGDGameLayer(l90layer90j2), l90depth);
            IF jr90exc # NIL THEN RETURN END;
            GDInstructionState9090u90updateDepth9019090hO(this.jself, l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90sortByY9019090pO90rV;
(*jparams GDInstructionState__m_updateDepth_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90updateDepth9019090pO90rV*(l90layer90j2: Object);
BEGIN
        IF (~this.f90initialDepthChecked) THEN
            this.f90initialDepthPending := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90update9019090hO9090cAllBinaryGameLayerManager(this.f90layerManager, l90layer90j2);
        IF jr90exc # NIL THEN RETURN END;
END m90updateDepth9019090pO90rV;
PROCEDURE (VAR this: GDInstructionStateDesc) m90initializeDepthOrder9009090p90rV*();
  VAR
    l90count: INTEGER;
    l90previous90j1: INTEGER;
    l90item90j1: Object;
    l90i: INTEGER;
BEGIN
        l90count := jm90getSize9009090h9090cAllBinaryGameLayerManager(this.f90layerManager);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90count = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90previous90j1 := Integer9090sget90MAX90VALUE();
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < l90count) DO
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90AllBinaryLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(this.f90layerManager, l90i)) THEN
                l90item90j1 := jcast90AllBinaryLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(this.f90layerManager, l90i));
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90getZP9009090h9090cAllBinaryLayer(l90item90j1) > l90previous90j1) THEN
                    jm90update9019090hO9090cAllBinaryGameLayerManager(this.f90layerManager, l90item90j1);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    l90previous90j1 := jm90getZP9009090h9090cAllBinaryLayer(l90item90j1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90initialDepthChecked := TRUE;
        this.f90initialDepthPending := FALSE;
END m90initializeDepthOrder9009090p90rV;
(*jparams GDInstructionState__m_update_1__pO_rV GDSceneGlobals*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90update9019090pO90rV*(l90scene: Object);
  VAR
    l90trails: Object;
    l90now: LONGINT;
    l90i: INTEGER;
    l90response: Object;
    l90action90j1: Object;
    jfi90N210848: INTEGER;
    jfit90N210848: JObjArray;
BEGIN
        IF (~jm90isEmpty9009090h9090cHashMap(this.f90shadows)) THEN
            l90trails := jm90iterator9009090h9090cCollection(jm90values9009090h9090cHashMap(this.f90shadows));
            IF jr90exc # NIL THEN RETURN END;
            WHILE jm90hasNext9009090h9090cIterator(l90trails) DO
                IF jr90exc # NIL THEN RETURN END;
                IF jm90expired9009090h9090cObject(jm90next9009090h9090cIterator(l90trails)) THEN
                    jm90remove9009090h9090cIterator(l90trails);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90initialDepthPending THEN
            GDInstructionState9090u90initializeDepthOrder9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        GDInstructionState9090u90resumeDueCalls9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90update9019090hJ9090cGDPositionTweens(this.f90tweens, this.f90sceneMillis);
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90finishDragReturns9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        l90now := System9090s90currentTimeMillis9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90i := (jm90size9009090h9090cArrayList(this.f90fades) - 1);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90i >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            IF jm90step9019090hJ9090cFade(jm90get9019090hI9090cArrayList(this.f90fades, l90i), l90now) THEN
                jm90remove9019090hI9090cArrayList(this.f90fades, l90i);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i - 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        
        WHILE ((jr90setO(l90response, jm90poll9009090h9090cConcurrentLinkedQueue(this.f90responses))) # NIL) DO
            IF jr90exc # NIL THEN RETURN END;
            IF (jgetf90generation9090cResponse(l90response) = this.f90generation) THEN
                jm90set9039090hOTT9090cGDInstructionVariables(this.f90variables, l90scene, jgetf90destination9090cResponse(l90response), jgetf90body9090cResponse(l90response));
                IF jr90exc # NIL THEN RETURN END;
                jfit90N210848 := jgetf90continuation9090cResponse(l90response);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N210848 := 0;
                LOOP
                    IF jfi90N210848 >= jfit90N210848.jlen THEN EXIT END;
                    l90action90j1 := jfit90N210848.a[jfi90N210848]; jfi90N210848 := jfi90N210848 + 1;
                    jm90process9009090h9090cGDNode(l90action90j1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90update9019090pO90rV;
(*jparams GDInstructionState__m_channel_5__pOITID_rV GDGlobals,_,String,_,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90channel9059090pOITID90rV*(l90game: Object; l90index: INTEGER; l90action90j2: Object; l90volume: INTEGER; l90seconds: LONGREAL);
  VAR
    l90channels: Object;
    l90current90j1: Object;
    l90j: INTEGER;
    l90fade: Object;
    l90music: BOOLEAN;
    l90sound: Object;
    l90pausedAt: LONGINT;
  PROCEDURE ^ jif90N212250(): Object;
  PROCEDURE ^ jif90N2129966(): Object;
  PROCEDURE jif90N212250(): Object;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("FadeSoundVolume"), l90action90j2) THEN RETURN jgetf90soundChannels9090cGDGlobals(l90game) ELSE RETURN jgetf90musicChannels9090cGDGlobals(l90game) END;
  END jif90N212250;
  PROCEDURE jif90N2129966(): Object;
  BEGIN
    IF l90music THEN RETURN jgetf90musicChannels9090cGDGlobals(l90game) ELSE RETURN jgetf90soundChannels9090cGDGlobals(l90game) END;
  END jif90N2129966;
BEGIN
        IF (jm90equals9019090hT9090cString(jr90str("FadeMusicVolume"), l90action90j2) OR jm90equals9019090hT9090cString(jr90str("FadeSoundVolume"), l90action90j2)) THEN
            l90channels := jif90N212250();
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90containsKey9019090hI9090cHashMap(l90channels, l90index)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90j := (jm90size9009090h9090cArrayList(this.f90fades) - 1);
            IF jr90exc # NIL THEN RETURN END;
            WHILE (l90j >= 0) DO
                IF jr90exc # NIL THEN RETURN END;
                l90current90j1 := jm90get9019090hI9090cArrayList(this.f90fades, l90j);
                IF jr90exc # NIL THEN RETURN END;
                IF ((jgetf90channels9090cFade(l90current90j1) = l90channels) & (jgetf90index9090cFade(l90current90j1) = l90index)) THEN
                    jm90remove9019090hI9090cArrayList(this.f90fades, l90j);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90j := l90j - 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90fade := Fade9090new9049090hOIIJ(l90channels, l90index, l90volume, jr90d2l(((l90seconds * jr90d(1000.0D0)))));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90step9019090hJ9090cFade(l90fade, System9090s90currentTimeMillis9009090h())) THEN
                jm90add9019090hO9090cArrayList(this.f90fades, l90fade);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90music := (jm90equals9019090hT9090cString(jr90str("PauseMusicChannel"), l90action90j2) OR jm90equals9019090hT9090cString(jr90str("ResumeMusicChannel"), l90action90j2));
        IF jr90exc # NIL THEN RETURN END;
        l90sound := jm90get9019090hI((jif90N2129966()), l90index);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90sound = NIL) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90equals9019090hT9090cString(jr90str("PauseSoundCanal"), l90action90j2) OR jm90equals9019090hT9090cString(jr90str("PauseMusicChannel"), l90action90j2)) THEN
            IF (~jgetf90paused9090cChannel(l90sound)) THEN
                jm90stop9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90sound));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90paused9090cChannel(l90sound), TRUE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jgetf90paused9090cChannel(l90sound) THEN
            l90pausedAt := jm90getMediaTime9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90sound));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90pausedAt > 0) THEN
                jm90setMediaTime9019090hJ9090cPlayerComposite(jgetf90player9090cChannel(l90sound), l90pausedAt);
                IF jr90exc # NIL THEN RETURN END;
                jm90start9009090h9090cPlayer(jm90getPlayerP9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90sound)));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90start9009090h9090cPlayerComposite(jgetf90player9090cChannel(l90sound));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90paused9090cChannel(l90sound), FALSE);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90channel9059090pOITID90rV;
(*jparams GDInstructionState__m_effects_1__pO_rO GDGameLayer*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90effects9019090pO90rO*(l90layer90j2: Object): Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90effects, l90layer90j2)) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90effects, l90layer90j2, HashMap9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hO9090cWeakHashMap(this.f90effects, l90layer90j2);
    RETURN NIL;
END m90effects9019090pO90rO;
(*jparams GDInstructionState__m_deleteStorage_2__pTO_rV String,AbeClientInformationInterface*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90deleteStorage9029090pTO90rV*(l90name: Object; l90client: Object);
  VAR
    l90storageFile: Object;
BEGIN
        l90storageFile := JSONPersistance9090new9019090hT(l90name);
        IF jr90exc # NIL THEN RETURN END;
        jm90loadAll9019090hO9090cJSONPersistance(l90storageFile, l90client);
        IF jr90exc # NIL THEN RETURN END;
        jm90deleteAll9019090hO9090cJSONPersistance(l90storageFile, l90client);
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90unloadStorage9019090hT(this.jself, l90name);
        IF jr90exc # NIL THEN RETURN END;
END m90deleteStorage9029090pTO90rV;
(*jparams GDInstructionState__m_unloadStorage_1__pT_rV String*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90unloadStorage9019090pT90rV*(l90name: Object);
BEGIN
        jm90remove9019090hT9090cHashMap(this.f90storage, l90name);
        IF jr90exc # NIL THEN RETURN END;
END m90unloadStorage9019090pT90rV;
(*jparams GDInstructionState__m_storeValue_5__pTOTOO_rV String,JSONObject,String,Object,AbeClientInformationInterface*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90storeValue9059090pTOTOO90rV*(l90name: Object; l90record: Object; l90path: Object; l90value90j2: Object; l90client: Object);
  VAR
    l90parent: Object;
    l90begin: INTEGER;
    l90slash: INTEGER;
    l90key: Object;
BEGIN
        l90parent := l90record;
        l90begin := 0;
        l90slash := jm90indexOf9019090hC9090cString(l90path, 47);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (l90slash >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            l90key := jm90substring9029090hII9090cString(l90path, l90begin, l90slash);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90has9019090hT9090cJSONObject(l90parent, l90key)) THEN
                jm90put9029090hTO9090cJSONObject(l90parent, l90key, JSONObject9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90parent := jm90getJSONObject9019090hT9090cJSONObject(l90parent, l90key);
            IF jr90exc # NIL THEN RETURN END;
            l90begin := (l90slash + 1);
            IF jr90exc # NIL THEN RETURN END;
            l90slash := jm90indexOf9029090hCI9090cString(l90path, 47, l90begin);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90key := jm90substring9019090hI9090cString(l90path, l90begin);
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90has9019090hT9090cJSONObject(l90parent, l90key) & (~(jisa90JSONObject(jm90get9019090hT9090cJSONObject(l90parent, l90key))))) THEN
            jm90put9029090hTO9090cJSONObject(l90parent, l90key, l90value90j2);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            IF (~jm90has9019090hT9090cJSONObject(l90parent, l90key)) THEN
                jm90put9029090hTO9090cJSONObject(l90parent, l90key, JSONObject9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTO9090cJSONObject(jm90getJSONObject9019090hT9090cJSONObject(l90parent, l90key), jr90str("value"), l90value90j2);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90save9029090hOT9090cJSONPersistance(JSONPersistance9090new9019090hT(l90name), l90client, jm90toString9009090h9090cJSONObject(l90record));
        IF jr90exc # NIL THEN RETURN END;
        GDInstructionState9090u90refreshStorage9029090hTO(this.jself, l90name, l90record);
        IF jr90exc # NIL THEN RETURN END;
END m90storeValue9059090pTOTOO90rV;
(*jparams GDInstructionState__m_refreshStorage_2__pTO_rV String,JSONObject*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90refreshStorage9029090pTO90rV*(l90name: Object; l90record: Object);
BEGIN
        IF jm90containsKey9019090hT9090cHashMap(this.f90storage, l90name) THEN
            jm90put9029090hTO9090cHashMap(this.f90storage, l90name, l90record);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90refreshStorage9029090pTO90rV;
(*jparams GDInstructionState__m_load_3__pTOZ_rO String,AbeClientInformationInterface,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90load9039090pTOZ90rO*(l90name: Object; l90client: Object; l90cache: BOOLEAN): Object;
  VAR
    l90persistence90j1: Object;
    l90json: Object;
    l90result: Object;
  PROCEDURE jif90N215557(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90json) THEN RETURN JSONObject9090new9009090h() ELSE RETURN jcast90JSONObject(jm90nextValue9009090h9090cJSONTokener(JSONTokener9090new9019090hT(l90json))) END;
  END jif90N215557;
BEGIN
        IF ((~l90cache) & jm90containsKey9019090hT9090cHashMap(this.f90storage, l90name)) THEN
            RETURN jm90get9019090hT9090cHashMap(this.f90storage, l90name);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90persistence90j1 := JSONPersistance9090new9019090hT(l90name);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90loadAll9019090hO9090cJSONPersistance(l90persistence90j1, l90client);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90json := jm90getJSONAsString9009090h9090cJSONPersistance(l90persistence90j1);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90result := jif90N215557();
        IF jr90exc # NIL THEN RETURN NIL END;
        IF l90cache THEN
            jm90put9029090hTO9090cHashMap(this.f90storage, l90name, l90result);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        RETURN l90result;
    RETURN NIL;
END m90load9039090pTOZ90rO;
(*jparams GDInstructionState__m_request_7__pTTTTTTAO_rV String,String,String,String,String,String,_*)
PROCEDURE (VAR this: GDInstructionStateDesc) m90request9079090pTTTTTTAO90rV*(l90url: Object; l90body: Object; l90method: Object; l90contentType: Object; l90result90j1: Object; l90error: Object; l90continuation: JObjArray);
  VAR
    l90token: INTEGER;
    l90worker: Object;
BEGIN
        l90token := this.f90generation;
        l90worker := Thread9090new9029090hOT(GDInstructionState9029090anew(this.jself, l90url, l90method, l90contentType, l90body, l90token, l90result90j1, l90continuation, l90error), jr90str("GD request"));
        IF jr90exc # NIL THEN RETURN END;
        jm90setDaemon9019090hZ9090cThread(l90worker, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90start9009090h9090cThread(l90worker);
        IF jr90exc # NIL THEN RETURN END;
END m90request9079090pTTTTTTAO90rV;

(*jclass Swipe extends Object*)
(*jouter Swipe GDInstructionState static*)
TYPE
  Swipe* = POINTER TO SwipeDesc;
  SwipeDesc* = RECORD (ObjectDesc)
    f90enabled*: BOOLEAN;
    f90active*: BOOLEAN;
    f90pointer*: INTEGER;
    f90start*: LONGINT;
    f90end*: LONGINT;
    f90endFrame*: LONGINT;
    f90x*: INTEGER;
    f90y*: INTEGER;
    f90lastX*: INTEGER;
    f90lastY*: INTEGER;
    f90layer*: Object;
  END;
VAR
  Swipe9090sinit: BOOLEAN;
PROCEDURE Swipe9090clinit*();
BEGIN
    IF Swipe9090sinit THEN RETURN END;
    Swipe9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Swipe9090clinit;
PROCEDURE Swipe9090initFields*(this: Swipe);
BEGIN
    this.f90endFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90layer := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END Swipe9090initFields;
PROCEDURE Swipe9090init9009090p*(this: Swipe);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Swipe9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Swipe9090init9009090p;
PROCEDURE Swipe9090new9009090p*(): Object;
  VAR this: Swipe;
BEGIN
    Swipe9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Swipe9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Swipe9090new9009090p;
(*jparams Swipe__m_begin_3__pIOJ_rV _,GPoint,_*)
PROCEDURE (VAR this: SwipeDesc) m90begin9039090pIOJ90rV*(l90pointer: INTEGER; l90point: Object; l90now: LONGINT);
BEGIN
            IF ((~this.f90enabled) OR this.f90active) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90active := TRUE;
            this.f90pointer := l90pointer;
            this.f90start := l90now;
            this.f90x := jm90getX9009090h9090cGPoint(l90point);
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jm90getY9009090h9090cGPoint(l90point);
            IF jr90exc # NIL THEN RETURN END;
            this.f90lastX := this.f90x;
            this.f90lastY := this.f90y;
END m90begin9039090pIOJ90rV;
(*jparams Swipe__m_move_5__pIOZJJ_rV _,GPoint,_,_,_*)
PROCEDURE (VAR this: SwipeDesc) m90move9059090pIOZJJ90rV*(l90pointer: INTEGER; l90point: Object; l90ended: BOOLEAN; l90now: LONGINT; l90frame: LONGINT);
BEGIN
            IF ((~this.f90active) OR (l90pointer # this.f90pointer)) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90lastX := jm90getX9009090h9090cGPoint(l90point);
            IF jr90exc # NIL THEN RETURN END;
            this.f90lastY := jm90getY9009090h9090cGPoint(l90point);
            IF jr90exc # NIL THEN RETURN END;
            IF l90ended THEN
                this.f90active := FALSE;
                this.f90end := l90now;
                this.f90endFrame := l90frame;
            END;
END m90move9059090pIOZJJ90rV;
(*jparams Swipe__m_measure_1__pT_rD String*)
PROCEDURE (VAR this: SwipeDesc) m90measure9019090pT90rD*(l90expression: Object): LONGREAL;
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90length: LONGREAL;
    jsw90N117875: Object;
    jswcont90N117875: BOOLEAN;
  PROCEDURE ^ jif90N118166(): LONGREAL;
  PROCEDURE ^ jif90N118232(): LONGREAL;
  PROCEDURE jif90N118166(): LONGREAL;
  BEGIN
    IF (l90length = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN (jr90d(jr90d(l90dx)) / l90length) END;
  END jif90N118166;
  PROCEDURE jif90N118232(): LONGREAL;
  BEGIN
    IF (l90length = jr90d(0.0D0)) THEN RETURN 0 ELSE RETURN (jr90d(jr90d(l90dy)) / l90length) END;
  END jif90N118232;
BEGIN
            l90dx := (this.f90lastX - this.f90x);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90dy := (this.f90lastY - this.f90y);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90length := Math9090s90ceil9019090hD(Math9090s90hypot9029090hII(l90dx, l90dy));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            jswcont90N117875 := FALSE;
            jsw90N117875 := jm90replace9029090hTT9090cString(jm90replace9029090hTT9090cString(jm90substring9019090hI9090cString(l90expression, (jm90lastIndexOf9019090hC9090cString(l90expression, 58) + 1)), jr90str("this.gdUtil."), jr90str("")), jr90str("()"), jr90str(""));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N117875 = jr90str("StartPointX")) THEN
                    RETURN jr90d(this.f90x);
                ELSIF (jsw90N117875 = jr90str("StartPointY")) THEN
                    RETURN jr90d(this.f90y);
                ELSIF (jsw90N117875 = jr90str("EndPointX")) THEN
                    RETURN this.f90lastX;
                ELSIF (jsw90N117875 = jr90str("EndPointY")) THEN
                    RETURN this.f90lastY;
                ELSIF (jsw90N117875 = jr90str("DirectionX")) THEN
                    RETURN jr90d(l90dx);
                ELSIF (jsw90N117875 = jr90str("DirectionY")) THEN
                    RETURN jr90d(l90dy);
                ELSIF (jsw90N117875 = jr90str("DirectionNormX")) THEN
                    RETURN jif90N118166();
                ELSIF (jsw90N117875 = jr90str("DirectionNormY")) THEN
                    RETURN jif90N118232();
                ELSIF (jsw90N117875 = jr90str("Length")) THEN
                    RETURN l90length;
                ELSIF (jsw90N117875 = jr90str("Angle")) THEN
                    RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hII(l90dy, l90dx));
                ELSE
                    jr90throw(IllegalArgumentException9090new9019090hT(l90expression));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                EXIT;
            END;
    RETURN 0.0D0;
END m90measure9019090pT90rD;
PROCEDURE (VAR this: SwipeDesc) m90average9019090pZ90rT*(l90diagonal: BOOLEAN): Object;
  VAR
    l90index: INTEGER;
  PROCEDURE ^ jif90N118551(): INTEGER;
  PROCEDURE ^ jif90N118585(): INTEGER;
  PROCEDURE ^ jif90N118622(): Object;
  PROCEDURE jif90N118551(): INTEGER;
  BEGIN
    IF l90diagonal THEN RETURN 45 ELSE RETURN 90 END;
  END jif90N118551;
  PROCEDURE jif90N118585(): INTEGER;
  BEGIN
    IF l90diagonal THEN RETURN 8 ELSE RETURN 4 END;
  END jif90N118585;
  PROCEDURE jif90N118622(): Object;
  BEGIN
    IF l90diagonal THEN RETURN jr90elemObjArray(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(8), 0, jr90str("RIGHT")), 1, jr90str("DOWN-RIGHT")), 2, jr90str("DOWN")), 3, jr90str("DOWN-LEFT")), 4, jr90str("LEFT")), 5, jr90str("UP-LEFT")), 6, jr90str("UP")), 7, jr90str("UP-RIGHT")), l90index) ELSE RETURN jr90elemObjArray(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(4), 0, jr90str("RIGHT")), 1, jr90str("DOWN")), 2, jr90str("LEFT")), 3, jr90str("UP")), l90index) END;
  END jif90N118622;
BEGIN
            l90index := Math9090s90floorMod9029090hII(jr90d2i(Math9090s90floor9019090hD(((Swipe9090u90measure9019090hT(this.jself, jr90str("Angle")) / jr90d(jr90d((jif90N118551())))) + 0.5D0))), jif90N118585());
            IF jr90exc # NIL THEN RETURN NIL END;
            RETURN jif90N118622();
    RETURN NIL;
END m90average9019090pZ90rT;
(*jparams Swipe__m_value_2__pTJ_rD String,_*)
PROCEDURE (VAR this: SwipeDesc) m90value9029090pTJ90rD*(l90function: Object; l90now: LONGINT): LONGREAL;
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
    jsw90N1189917: Object;
    jswcont90N1189917: BOOLEAN;
  PROCEDURE ^ jif90N1199071(): LONGREAL;
  PROCEDURE ^ jif90N1199121(): LONGREAL;
  PROCEDURE ^ jif90N1199455(): LONGINT;
  PROCEDURE jif90N1199071(): LONGREAL;
  BEGIN
    IF this.f90active THEN RETURN 0 ELSE RETURN this.f90lastX END;
  END jif90N1199071;
  PROCEDURE jif90N1199121(): LONGREAL;
  BEGIN
    IF this.f90active THEN RETURN 0 ELSE RETURN this.f90lastY END;
  END jif90N1199121;
  PROCEDURE jif90N1199455(): LONGINT;
  BEGIN
    IF this.f90active THEN RETURN l90now ELSE RETURN this.f90end END;
  END jif90N1199455;
BEGIN
            l90dx := (this.f90lastX - this.f90x);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90dy := (this.f90lastY - this.f90y);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            jswcont90N1189917 := FALSE;
            jsw90N1189917 := jm90replace9029090hTT9090cString(jm90substring9019090hI9090cString(l90function, (jm90lastIndexOf9019090hC9090cString(l90function, 58) + 1)), jr90str("this.gdUtil."), jr90str(""));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N1189917 = jr90str("StartX")) THEN
                    RETURN jr90d(this.f90x);
                ELSIF (jsw90N1189917 = jr90str("StartY")) THEN
                    RETURN jr90d(this.f90y);
                ELSIF (jsw90N1189917 = jr90str("EndX")) THEN
                    RETURN jif90N1199071();
                ELSIF (jsw90N1189917 = jr90str("EndY")) THEN
                    RETURN jif90N1199121();
                ELSIF (jsw90N1189917 = jr90str("DistanceX")) THEN
                    RETURN Math9090s90abs9019090hI(l90dx);
                ELSIF (jsw90N1189917 = jr90str("DistanceY")) THEN
                    RETURN Math9090s90abs9019090hI(l90dy);
                ELSIF (jsw90N1189917 = jr90str("Distance")) THEN
                    RETURN Math9090s90sqrt9019090hD(((jr90d(l90dx) * jr90d(jr90d(l90dx))) + (jr90d(l90dy) * jr90d(jr90d(l90dy)))));
                ELSIF (jsw90N1189917 = jr90str("Angle")) THEN
                    RETURN Math9090s90toDegrees9019090hD(Math9090s90atan29029090hII(l90dy, l90dx));
                ELSIF (jsw90N1189917 = jr90str("Duration")) THEN
                    RETURN (jr90d((((jif90N1199455()) - this.f90start))) * 0.001D0);
                ELSE
                    jr90throw(IllegalArgumentException9090new9019090hT(l90function));
                    IF jr90exc # NIL THEN RETURN 0.0 END;
                END;
                IF jr90exc # NIL THEN RETURN 0.0 END;
                EXIT;
            END;
    RETURN 0.0D0;
END m90value9029090pTJ90rD;
(*jparams Swipe__m_direction_1__pT_rZ String*)
PROCEDURE (VAR this: SwipeDesc) m90direction9019090pT90rZ*(l90expected: Object): BOOLEAN;
  VAR
    l90dx: INTEGER;
    l90dy: INTEGER;
  PROCEDURE ^ jif90N11997499(): Object;
  PROCEDURE ^ jif90N1199814(): Object;
  PROCEDURE ^ jif90N1199847(): Object;
  PROCEDURE jif90N11997499(): Object;
  BEGIN
    IF (Math9090s90abs9019090hI(l90dx) > Math9090s90abs9019090hI(l90dy)) THEN RETURN (jif90N1199847()) ELSE RETURN (jif90N1199814()) END;
  END jif90N11997499;
  PROCEDURE jif90N1199814(): Object;
  BEGIN
    IF (l90dy < 0) THEN RETURN jr90str("Up") ELSE RETURN jr90str("Down") END;
  END jif90N1199814;
  PROCEDURE jif90N1199847(): Object;
  BEGIN
    IF (l90dx < 0) THEN RETURN jr90str("Left") ELSE RETURN jr90str("Right") END;
  END jif90N1199847;
BEGIN
            l90dx := (this.f90lastX - this.f90x);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90dy := (this.f90lastY - this.f90y);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN jm90equals9019090hT9090cString(l90expected, jif90N11997499());
    RETURN FALSE;
END m90direction9019090pT90rZ;

(*jclass Orbit extends Object*)
(*jouter Orbit GDInstructionState static*)
TYPE
  Orbit* = POINTER TO OrbitDesc;
  OrbitDesc* = RECORD (ObjectDesc)
    f90quantity*: LONGREAL;
    f90speed*: LONGREAL;
    f90radiusX*: LONGREAL;
    f90radiusY*: LONGREAL;
    f90spin*: LONGREAL;
    f90angle*: LONGREAL;
    f90depth*: INTEGER;
    f90fillGap*: BOOLEAN;
    f90offsets*: Object;
  END;
VAR
  Orbit9090sinit: BOOLEAN;
PROCEDURE Orbit9090clinit*();
BEGIN
    IF Orbit9090sinit THEN RETURN END;
    Orbit9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Orbit9090clinit;
PROCEDURE Orbit9090initFields*(this: Orbit);
BEGIN
    this.f90offsets := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Orbit9090initFields;
PROCEDURE Orbit9090init9009090p*(this: Orbit);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Orbit9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Orbit9090init9009090p;
PROCEDURE Orbit9090new9009090p*(): Object;
  VAR this: Orbit;
BEGIN
    Orbit9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Orbit9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Orbit9090new9009090p;
(*jparams Orbit__m_animate_4__pOOOD_rV GDInstructionState,GDGameLayer,GDExtensionObjectList,_*)
PROCEDURE (VAR this: OrbitDesc) m90animate9049090pOOOD90rV*(l90state: Object; l90center: Object; l90factory: Object; l90seconds: LONGREAL);
  VAR
    l90children: Object;
    l90child: Object;
    l90index: INTEGER;
    l90count: INTEGER;
    l90changed: BOOLEAN;
    l90removed: Object;
    l90radians: LONGREAL;
    l90x: INTEGER;
    l90y: INTEGER;
    l90z: INTEGER;
    l90reorder: BOOLEAN;
BEGIN
            l90children := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            WHILE (l90index < jm90size9009090h9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory))) DO
                IF jr90exc # NIL THEN RETURN END;
                l90child := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(jgetf90instances9090cGDExtensionObjectList(l90factory), l90index));
                IF jr90exc # NIL THEN RETURN END;
                IF ((~jm90isDestroyed9009090h9090cGDGameLayer(l90child)) & jm90contains9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90center), l90child)) THEN
                    jm90add9019090hO9090cArrayList(l90children, l90child);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90count := Math9090s90max9029090hII(0, jr90d2i(this.f90quantity));
            IF jr90exc # NIL THEN RETURN END;
            l90changed := (l90count # jm90size9009090h9090cArrayList(l90children));
            IF jr90exc # NIL THEN RETURN END;
            WHILE (jm90size9009090h9090cArrayList(l90children) > l90count) DO
                IF jr90exc # NIL THEN RETURN END;
                l90removed := jm90remove9019090hI9090cArrayList(l90children, (jm90size9009090h9090cArrayList(l90children) - 1));
                IF jr90exc # NIL THEN RETURN END;
                jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90center), l90removed);
                IF jr90exc # NIL THEN RETURN END;
                jm90remove9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90removed), l90center);
                IF jr90exc # NIL THEN RETURN END;
                jm90remove9019090hO9090cWeakHashMap(this.f90offsets, l90removed);
                IF jr90exc # NIL THEN RETURN END;
                jm90setDestroyed9019090hZ9090cGDGameLayer(l90removed, TRUE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            WHILE (jm90size9009090h9090cArrayList(l90children) < l90count) DO
                IF jr90exc # NIL THEN RETURN END;
                l90child := jm90create9049090hOIIT9090cGDExtensionObjectList(l90factory, l90state, jm90getXP9009090h9090cGDGameLayer(l90center), jm90getYP9009090h9090cGDGameLayer(l90center), jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90center)));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90center), l90child);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90linkedGDGameLayerList9090cGDGameLayer(l90child), l90center);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cArrayList(l90children, l90child);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90angle := jr90drem(((this.f90angle + (this.f90speed * l90seconds))), 360.0D0);
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            WHILE (l90index < l90count) DO
                IF jr90exc # NIL THEN RETURN END;
                l90child := jm90get9019090hI9090cArrayList(l90children, l90index);
                IF jr90exc # NIL THEN RETURN END;
                IF ((~jm90containsKey9019090hO9090cWeakHashMap(this.f90offsets, l90child)) OR ((l90changed & this.f90fillGap))) THEN
                    jm90put9029090hOD9090cWeakHashMap(this.f90offsets, l90child, ((360.0D0 * jr90d(jr90d(((l90index + 1))))) / jr90d(jr90d(l90count))));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90radians := Math9090s90toRadians9019090hD((this.f90angle + jm90doubleValue9009090h9090cNumber(jm90get9019090hO9090cWeakHashMap(this.f90offsets, l90child))));
                IF jr90exc # NIL THEN RETURN END;
                l90x := (jm90getXP9009090h9090cGDGameLayer(l90center) + jr90l2i(Math9090s90round9019090hD(((jr90d(((jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90center)) - jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child))))) * 0.5D0) + (this.f90radiusX * Math9090s90cos9019090hD(l90radians))))));
                IF jr90exc # NIL THEN RETURN END;
                l90y := (jm90getYP9009090h9090cGDGameLayer(l90center) + jr90l2i(Math9090s90round9019090hD(((jr90d(((jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90center)) - jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child))))) * 0.5D0) + (this.f90radiusY * Math9090s90sin9019090hD(l90radians))))));
                IF jr90exc # NIL THEN RETURN END;
                l90z := (jm90getZP9009090h9090cGDGameLayer(l90center) + this.f90depth);
                IF jr90exc # NIL THEN RETURN END;
                l90reorder := (jm90getZP9009090h9090cGDGameLayer(l90child) # l90z);
                IF jr90exc # NIL THEN RETURN END;
                jm90setPosition9039090hIII9090cGDGameLayer(l90child, l90x, l90y, l90z);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90zOrder9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)), l90z);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hI9090cGDGameLayer(l90child, 0);
                IF jr90exc # NIL THEN RETURN END;
                IF l90reorder THEN
                    jm90updateDepth9019090hO9090cGDInstructionState(l90state, l90child);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF (this.f90spin # jr90d(0.0D0)) THEN
                    jm90rotate9029090hOD9090cGDEventForces(jgetf90eventForces9090cGDInstructionState(l90state), l90child, (this.f90spin * l90seconds));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90animate9049090pOOOD90rV;

(*jclass Drag extends Object*)
(*jouter Drag GDInstructionState static*)
TYPE
  Drag* = POINTER TO DragDesc;
  DragDesc* = RECORD (ObjectDesc)
    f90layer*: Object;
    f90behavior*: Object;
    f90offsetX*: INTEGER;
    f90offsetY*: INTEGER;
  END;
VAR
  Drag9090sinit: BOOLEAN;
PROCEDURE Drag9090clinit*();
BEGIN
    IF Drag9090sinit THEN RETURN END;
    Drag9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Drag9090clinit;
PROCEDURE Drag9090initFields*(this: Drag);
BEGIN
END Drag9090initFields;
PROCEDURE Drag9090init9049090pOTII*(this: Drag; l90layer90j2: Object; l90behavior: Object; l90x: INTEGER; l90y: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Drag9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90layer := l90layer90j2;
            this.f90behavior := l90behavior;
            this.f90offsetX := (l90x - jm90getXP9009090h9090cGDGameLayer(l90layer90j2));
            IF jr90exc # NIL THEN RETURN END;
            this.f90offsetY := (l90y - jm90getYP9009090h9090cGDGameLayer(l90layer90j2));
            IF jr90exc # NIL THEN RETURN END;
END Drag9090init9049090pOTII;
PROCEDURE Drag9090new9049090pOTII*(l90layer90j2: Object; l90behavior: Object; l90x: INTEGER; l90y: INTEGER): Object;
  VAR this: Drag;
BEGIN
    Drag9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Drag9090init9049090pOTII(this, l90layer90j2, l90behavior, l90x, l90y);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Drag9090new9049090pOTII;

(*jclass DragOrigin extends Object*)
(*jouter DragOrigin GDInstructionState static*)
TYPE
  DragOrigin* = POINTER TO DragOriginDesc;
  DragOriginDesc* = RECORD (ObjectDesc)
    f90anyType*: Object;
    f90behavior*: Object;
    f90x*: INTEGER;
    f90y*: INTEGER;
  END;
VAR
  DragOrigin9090sinit: BOOLEAN;
PROCEDURE DragOrigin9090clinit*();
BEGIN
    IF DragOrigin9090sinit THEN RETURN END;
    DragOrigin9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END DragOrigin9090clinit;
PROCEDURE DragOrigin9090initFields*(this: DragOrigin);
BEGIN
END DragOrigin9090initFields;
PROCEDURE DragOrigin9090init9029090pOT*(this: DragOrigin; l90layer90j2: Object; l90behavior: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    DragOrigin9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90anyType := jgetf90gdObject9090cGDGameLayer(l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
            this.f90behavior := l90behavior;
            this.f90x := jm90getXP9009090h9090cGDGameLayer(l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jm90getYP9009090h9090cGDGameLayer(l90layer90j2);
            IF jr90exc # NIL THEN RETURN END;
END DragOrigin9090init9029090pOT;
PROCEDURE DragOrigin9090new9029090pOT*(l90layer90j2: Object; l90behavior: Object): Object;
  VAR this: DragOrigin;
BEGIN
    DragOrigin9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    DragOrigin9090init9029090pOT(this, l90layer90j2, l90behavior);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END DragOrigin9090new9029090pOT;

(*jclass OrientationSource extends Object*)
(*jouter OrientationSource GDInstructionState static*)
TYPE
  OrientationSource* = POINTER TO OrientationSourceDesc;
  OrientationSourceDesc* = RECORD (ObjectDesc)
  END;
VAR
  OrientationSource9090sinit: BOOLEAN;
PROCEDURE OrientationSource9090clinit*();
BEGIN
    IF OrientationSource9090sinit THEN RETURN END;
    OrientationSource9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END OrientationSource9090clinit;
PROCEDURE OrientationSource9090initFields*(this: OrientationSource);
BEGIN
END OrientationSource9090initFields;
PROCEDURE OrientationSource9090init9009090p*(this: OrientationSource);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    OrientationSource9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END OrientationSource9090init9009090p;
PROCEDURE OrientationSource9090new9009090p*(): Object;
  VAR this: OrientationSource;
BEGIN
    OrientationSource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    OrientationSource9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END OrientationSource9090new9009090p;
(*jparams OrientationSource__m_update_2__pOZ_rV GDInstructionState,_*)
PROCEDURE (VAR this: OrientationSourceDesc) m90update9029090pOZ90rV*(l90state: Object; l90listening: BOOLEAN);
BEGIN
END m90update9029090pOZ90rV;

(*jclass ObjectTimer extends Object*)
(*jouter ObjectTimer GDInstructionState static*)
TYPE
  ObjectTimer* = POINTER TO ObjectTimerDesc;
  ObjectTimerDesc* = RECORD (ObjectDesc)
    f90start*: LONGINT;
    f90pausedAt*: LONGINT;
  END;
VAR
  ObjectTimer9090sinit: BOOLEAN;
PROCEDURE ObjectTimer9090clinit*();
BEGIN
    IF ObjectTimer9090sinit THEN RETURN END;
    ObjectTimer9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END ObjectTimer9090clinit;
PROCEDURE ObjectTimer9090initFields*(this: ObjectTimer);
BEGIN
    this.f90pausedAt := (-1);
    IF jr90exc # NIL THEN RETURN END;
END ObjectTimer9090initFields;
PROCEDURE ObjectTimer9090init9019090pJ*(this: ObjectTimer; l90now: LONGINT);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ObjectTimer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90start := l90now;
END ObjectTimer9090init9019090pJ;
PROCEDURE ObjectTimer9090new9019090pJ*(l90now: LONGINT): Object;
  VAR this: ObjectTimer;
BEGIN
    ObjectTimer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ObjectTimer9090init9019090pJ(this, l90now);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ObjectTimer9090new9019090pJ;
PROCEDURE (VAR this: ObjectTimerDesc) m90elapsed9019090pJ90rJ*(l90now: LONGINT): LONGINT;
  PROCEDURE jif90N163534(): LONGINT;
  BEGIN
    IF (this.f90pausedAt < 0) THEN RETURN l90now ELSE RETURN this.f90pausedAt END;
  END jif90N163534;
BEGIN
            RETURN ((jif90N163534()) - this.f90start);
    RETURN 0;
END m90elapsed9019090pJ90rJ;

(*jclass DeferredCall extends Object*)
(*jouter DeferredCall GDInstructionState static*)
TYPE
  DeferredCall* = POINTER TO DeferredCallDesc;
  DeferredCallDesc* = RECORD (ObjectDesc)
    f90due*: LONGINT;
    f90action*: Object;
  END;
VAR
  DeferredCall9090sinit: BOOLEAN;
PROCEDURE DeferredCall9090clinit*();
BEGIN
    IF DeferredCall9090sinit THEN RETURN END;
    DeferredCall9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END DeferredCall9090clinit;
PROCEDURE DeferredCall9090initFields*(this: DeferredCall);
BEGIN
END DeferredCall9090initFields;
PROCEDURE DeferredCall9090init9029090pJO*(this: DeferredCall; l90due: LONGINT; l90action: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    DeferredCall9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90due := l90due;
            this.f90action := l90action;
END DeferredCall9090init9029090pJO;
PROCEDURE DeferredCall9090new9029090pJO*(l90due: LONGINT; l90action: Object): Object;
  VAR this: DeferredCall;
BEGIN
    DeferredCall9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    DeferredCall9090init9029090pJO(this, l90due, l90action);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END DeferredCall9090new9029090pJO;

(*jclass LinkedPress extends Object*)
(*jouter LinkedPress GDInstructionState static*)
TYPE
  LinkedPress* = POINTER TO LinkedPressDesc;
  LinkedPressDesc* = RECORD (ObjectDesc)
    f90slots*: JObjArray;
    f90sourceSlot*: INTEGER;
    f90targetSlot*: INTEGER;
    f90previousSource*: Object;
    f90previousTarget*: Object;
    f90previousPicks*: Object;
  END;
VAR
  LinkedPress9090sinit: BOOLEAN;
PROCEDURE LinkedPress9090clinit*();
BEGIN
    IF LinkedPress9090sinit THEN RETURN END;
    LinkedPress9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END LinkedPress9090clinit;
PROCEDURE LinkedPress9090initFields*(this: LinkedPress);
BEGIN
END LinkedPress9090initFields;
PROCEDURE LinkedPress9090init9049090pAOIIO*(this: LinkedPress; l90slots: JObjArray; l90sourceSlot: INTEGER; l90targetSlot: INTEGER; l90picks: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    LinkedPress9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90slots := l90slots;
            this.f90sourceSlot := l90sourceSlot;
            this.f90targetSlot := l90targetSlot;
            this.f90previousSource := l90slots.a[l90sourceSlot];
            this.f90previousTarget := l90slots.a[l90targetSlot];
            this.f90previousPicks := HashMap9090new9019090hO(l90picks);
            IF jr90exc # NIL THEN RETURN END;
END LinkedPress9090init9049090pAOIIO;
PROCEDURE LinkedPress9090new9049090pAOIIO*(l90slots: JObjArray; l90sourceSlot: INTEGER; l90targetSlot: INTEGER; l90picks: Object): Object;
  VAR this: LinkedPress;
BEGIN
    LinkedPress9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    LinkedPress9090init9049090pAOIIO(this, l90slots, l90sourceSlot, l90targetSlot, l90picks);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END LinkedPress9090new9049090pAOIIO;

(*jclass Attachment extends Object*)
(*jouter Attachment GDInstructionState static*)
TYPE
  Attachment* = POINTER TO AttachmentDesc;
  AttachmentDesc* = RECORD (ObjectDesc)
    f90base*: Object;
    f90dx*: INTEGER;
    f90dy*: INTEGER;
    f90start*: INTEGER;
    f90offset*: INTEGER;
    f90baseX*: REAL;
    f90baseY*: REAL;
    f90lastX*: REAL;
    f90lastY*: REAL;
  END;
VAR
  Attachment9090sinit: BOOLEAN;
PROCEDURE Attachment9090clinit*();
BEGIN
    IF Attachment9090sinit THEN RETURN END;
    Attachment9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Attachment9090clinit;
PROCEDURE Attachment9090initFields*(this: Attachment);
BEGIN
END Attachment9090initFields;
PROCEDURE Attachment9090init9029090pOO*(this: Attachment; l90child: Object; l90base: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Attachment9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90base := l90base;
            this.f90start := jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90base));
            IF jr90exc # NIL THEN RETURN END;
            this.f90baseX := Math9090s90max9029090hFF(0.0001E0, Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90base))));
            IF jr90exc # NIL THEN RETURN END;
            this.f90baseY := Math9090s90max9029090hFF(0.0001E0, Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90base))));
            IF jr90exc # NIL THEN RETURN END;
            this.f90lastX := this.f90baseX;
            this.f90lastY := this.f90baseY;
            this.f90offset := (jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)) - this.f90start);
            IF jr90exc # NIL THEN RETURN END;
            this.f90dx := (jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)) - jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90base)));
            IF jr90exc # NIL THEN RETURN END;
            this.f90dy := (jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)) - jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90base)));
            IF jr90exc # NIL THEN RETURN END;
END Attachment9090init9029090pOO;
PROCEDURE Attachment9090new9029090pOO*(l90child: Object; l90base: Object): Object;
  VAR this: Attachment;
BEGIN
    Attachment9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Attachment9090init9029090pOO(this, l90child, l90base);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Attachment9090new9029090pOO;
(*jparams Attachment__m_apply_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: AttachmentDesc) m90apply9019090pO90rV*(l90child: Object);
  VAR
    l90angle90j2: INTEGER;
    l90radians: LONGREAL;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90sx: REAL;
    l90sy: REAL;
    l90dx90j1: LONGREAL;
    l90dy90j1: LONGREAL;
BEGIN
            l90angle90j2 := jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90base));
            IF jr90exc # NIL THEN RETURN END;
            l90radians := Math9090s90toRadians9019090hI((l90angle90j2 - this.f90start));
            IF jr90exc # NIL THEN RETURN END;
            l90cos := Math9090s90cos9019090hD(l90radians);
            IF jr90exc # NIL THEN RETURN END;
            l90sin := Math9090s90sin9019090hD(l90radians);
            IF jr90exc # NIL THEN RETURN END;
            l90sx := Math9090s90max9029090hFF(0.0001E0, Math9090s90abs9019090hF(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90base))));
            IF jr90exc # NIL THEN RETURN END;
            l90sy := Math9090s90max9029090hFF(0.0001E0, Math9090s90abs9019090hF(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90base))));
            IF jr90exc # NIL THEN RETURN END;
            l90dx90j1 := jr90d(((jr90d2f(jr90d(jr90d2f(this.f90dx))) * l90sx) / this.f90baseX));
            IF jr90exc # NIL THEN RETURN END;
            l90dy90j1 := jr90d(((jr90d2f(jr90d(jr90d2f(this.f90dy))) * l90sy) / this.f90baseY));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90sx # this.f90lastX) OR (l90sy # this.f90lastY)) THEN
                jr90setget(jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)), (jgetf90scaleX9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)) * (l90sx / this.f90lastX)));
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)), (jgetf90scaleY9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)) * (l90sy / this.f90lastY)));
                IF jr90exc # NIL THEN RETURN END;
                jm90updateSize9009090h9090cGDGameLayer(l90child);
                IF jr90exc # NIL THEN RETURN END;
                this.f90lastX := l90sx;
                this.f90lastY := l90sy;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90setPosition9039090hIII9090cGDGameLayer(l90child, ((jm90CenterX9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90base)) + jr90l2i(Math9090s90round9019090hD(((l90dx90j1 * l90cos) - (l90dy90j1 * l90sin))))) - jr90idiv(jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)), 2)), ((jm90CenterY9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(this.f90base)) + jr90l2i(Math9090s90round9019090hD(((l90dx90j1 * l90sin) + (l90dy90j1 * l90cos))))) - jr90idiv(jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child)), 2)), jm90getZP9009090h9090cGDGameLayer(l90child));
            IF jr90exc # NIL THEN RETURN END;
            jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90child), jr90i16(((l90angle90j2 + this.f90offset))), l90child);
            IF jr90exc # NIL THEN RETURN END;
            jm90updateGDObject9019090hI9090cGDGameLayer(l90child, 0);
            IF jr90exc # NIL THEN RETURN END;
END m90apply9019090pO90rV;

(*jclass Fade extends Object*)
(*jouter Fade GDInstructionState static*)
TYPE
  Fade* = POINTER TO FadeDesc;
  FadeDesc* = RECORD (ObjectDesc)
    f90channels*: Object;
    f90index*: INTEGER;
    f90channel*: Object;
    f90initial*: INTEGER;
    f90target*: INTEGER;
    f90start*: LONGINT;
    f90duration*: LONGINT;
  END;
VAR
  Fade9090sinit: BOOLEAN;
PROCEDURE Fade9090clinit*();
BEGIN
    IF Fade9090sinit THEN RETURN END;
    Fade9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Fade9090clinit;
PROCEDURE Fade9090initFields*(this: Fade);
BEGIN
    this.f90start := System9090s90currentTimeMillis9009090h();
    IF jr90exc # NIL THEN RETURN END;
END Fade9090initFields;
PROCEDURE Fade9090init9049090pOIIJ*(this: Fade; l90channels: Object; l90index: INTEGER; l90target: INTEGER; l90duration: LONGINT);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Fade9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90channels := l90channels;
            this.f90index := l90index;
            this.f90channel := jm90get9019090hI9090cHashMap(l90channels, l90index);
            IF jr90exc # NIL THEN RETURN END;
            this.f90initial := jgetf90volume9090cChannel(this.f90channel);
            IF jr90exc # NIL THEN RETURN END;
            this.f90target := Math9090s90max9029090hII(0, Math9090s90min9029090hII(100, l90target));
            IF jr90exc # NIL THEN RETURN END;
            this.f90duration := l90duration;
END Fade9090init9049090pOIIJ;
PROCEDURE Fade9090new9049090pOIIJ*(l90channels: Object; l90index: INTEGER; l90target: INTEGER; l90duration: LONGINT): Object;
  VAR this: Fade;
BEGIN
    Fade9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Fade9090init9049090pOIIJ(this, l90channels, l90index, l90target, l90duration);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Fade9090new9049090pOIIJ;
PROCEDURE (VAR this: FadeDesc) m90step9019090pJ90rZ*(l90now: LONGINT): BOOLEAN;
  VAR
    l90ratio: LONGREAL;
    l90volume: INTEGER;
  PROCEDURE jif90N211776(): LONGREAL;
  BEGIN
    IF (this.f90duration <= 0) THEN RETURN 1 ELSE RETURN Math9090s90min9029090hID(1, (jr90d(Math9090s90max9029090hIJ(0, (l90now - this.f90start))) / jr90d(this.f90duration))) END;
  END jif90N211776;
BEGIN
            IF (jm90get9019090hI9090cHashMap(this.f90channels, this.f90index) # this.f90channel) THEN
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90ratio := jif90N211776();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90volume := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90initial)) + (jr90d(jr90d(((this.f90target - this.f90initial)))) * l90ratio))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90setVolume9019090hI9090cChannel(this.f90channel, l90volume);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jr90setget(jgetf90volumeFraction9090cChannel(this.f90channel), 0.0D0);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN (l90ratio >= jr90d(1.0D0));
    RETURN FALSE;
END m90step9019090pJ90rZ;

(*jclass Response extends Object*)
(*jouter Response GDInstructionState static*)
TYPE
  Response* = POINTER TO ResponseDesc;
  ResponseDesc* = RECORD (ObjectDesc)
    f90generation*: INTEGER;
    f90destination*: Object;
    f90body*: Object;
    f90continuation*: JObjArray;
  END;
VAR
  Response9090sinit: BOOLEAN;
PROCEDURE Response9090clinit*();
BEGIN
    IF Response9090sinit THEN RETURN END;
    Response9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Response9090clinit;
PROCEDURE Response9090initFields*(this: Response);
BEGIN
END Response9090initFields;
PROCEDURE Response9090init9049090pITTAO*(this: Response; l90generation: INTEGER; l90destination: Object; l90body: Object; l90continuation: JObjArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Response9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90continuation := l90continuation;
            this.f90generation := l90generation;
            this.f90destination := l90destination;
            this.f90body := l90body;
END Response9090init9049090pITTAO;
PROCEDURE Response9090new9049090pITTAO*(l90generation: INTEGER; l90destination: Object; l90body: Object; l90continuation: JObjArray): Object;
  VAR this: Response;
BEGIN
    Response9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Response9090init9049090pITTAO(this, l90generation, l90destination, l90body, l90continuation);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Response9090new9049090pITTAO;

(*jclass GDInstructionState_1 extends Runnable*)
(*jouter GDInstructionState_1 GDInstructionState inner*)
TYPE
  GDInstructionState901* = POINTER TO GDInstructionState901Desc;
  GDInstructionState901Desc* = RECORD (RunnableDesc)
    f90jouter90GDInstructionState901*: Object;
    f90c90action90j1*: Object;
  END;
VAR
  GDInstructionState9019090sinit: BOOLEAN;
PROCEDURE GDInstructionState9019090clinit*(); BEGIN END GDInstructionState9019090clinit;
PROCEDURE GDInstructionState9019090initFields*(this: GDInstructionState901);
BEGIN
END GDInstructionState9019090initFields;
PROCEDURE GDInstructionState9019090anew*(l90jouter: Object; c90action90j1: Object): Object;
  VAR this: GDInstructionState901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDInstructionState901 := l90jouter;
    this.f90c90action90j1 := c90action90j1;
    Runnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDInstructionState9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstructionState9019090anew;
PROCEDURE (VAR this: GDInstructionState901Desc) m90run9009090p90rV*();
  VAR
    l90failure: Object;
    jres90N167070: Object;
    jexc90N167070: Object;
    jtbrk90N167070: BOOLEAN;
    jtcont90N167070: BOOLEAN;
  PROCEDURE jtry90N167070();
  BEGIN
                    jm90process9009090h9090cGDNode(this.f90c90action90j1);
                    IF jr90exc # NIL THEN RETURN END;
  END jtry90N167070;
BEGIN
                jtbrk90N167070 := FALSE; jtcont90N167070 := FALSE; jres90N167070 := NIL;
                jtry90N167070(); jres90N167070 := jr90takeExc();
                IF jres90N167070 # NIL THEN
                    jexc90N167070 := jr90excObj(jres90N167070);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jisa90Exception(jexc90N167070) THEN
                        l90failure := jexc90N167070;
                    jr90throw(IllegalStateException9090new9019090hU(l90failure));
                    IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        jr90throw(jres90N167070);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
END m90run9009090p90rV;

(*jclass GDInstructionState_2 extends Runnable*)
(*jouter GDInstructionState_2 GDInstructionState inner*)
TYPE
  GDInstructionState902* = POINTER TO GDInstructionState902Desc;
  GDInstructionState902Desc* = RECORD (RunnableDesc)
    f90jouter90GDInstructionState902*: Object;
    f90c90url*: Object;
    f90c90method*: Object;
    f90c90contentType*: Object;
    f90c90body*: Object;
    f90c90token*: INTEGER;
    f90c90result90j1*: Object;
    f90c90continuation*: JObjArray;
    f90c90error*: Object;
  END;
VAR
  GDInstructionState9029090sinit: BOOLEAN;
PROCEDURE GDInstructionState9029090clinit*(); BEGIN END GDInstructionState9029090clinit;
PROCEDURE GDInstructionState9029090initFields*(this: GDInstructionState902);
BEGIN
END GDInstructionState9029090initFields;
PROCEDURE GDInstructionState9029090anew*(l90jouter: Object; c90url: Object; c90method: Object; c90contentType: Object; c90body: Object; c90token: INTEGER; c90result90j1: Object; c90continuation: JObjArray; c90error: Object): Object;
  VAR this: GDInstructionState902;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDInstructionState902 := l90jouter;
    this.f90c90url := c90url;
    this.f90c90method := c90method;
    this.f90c90contentType := c90contentType;
    this.f90c90body := c90body;
    this.f90c90token := c90token;
    this.f90c90result90j1 := c90result90j1;
    this.f90c90continuation := c90continuation;
    this.f90c90error := c90error;
    Runnable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDInstructionState9029090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstructionState9029090anew;
PROCEDURE (VAR this: GDInstructionState902Desc) m90run9009090p90rV*();
  VAR
    l90connection: Object;
    l90output: Object;
    l90input: Object;
    l90data90j1: Object;
    l90buffer: JIntArray;
    l90length90j1: INTEGER;
    l90problem: Object;
    jres90N2162994: Object;
    jexc90N2162994: Object;
    jtbrk90N2162994: BOOLEAN;
    jtcont90N2162994: BOOLEAN;
    jres90N2163799: Object;
    jexc90N2163799: Object;
    jtbrk90N2163799: BOOLEAN;
    jtcont90N2163799: BOOLEAN;
    jres90N216751: Object;
    jexc90N216751: Object;
    jtbrk90N216751: BOOLEAN;
    jtcont90N216751: BOOLEAN;
    jres90N216888: Object;
    jexc90N216888: Object;
    jtbrk90N216888: BOOLEAN;
    jtcont90N216888: BOOLEAN;
  PROCEDURE ^ jif90N216488(): Object;
  PROCEDURE ^ jif90N216556(): Object;
  PROCEDURE ^ jtry90N2162994();
  PROCEDURE ^ jtry90N2163799();
  PROCEDURE ^ jtry90N216751();
  PROCEDURE ^ jtry90N216888();
  PROCEDURE jif90N216488(): Object;
  BEGIN
    IF (jm90length9009090h9090cString(this.f90c90method) = 0) THEN RETURN jr90str("GET") ELSE RETURN this.f90c90method END;
  END jif90N216488;
  PROCEDURE jif90N216556(): Object;
  BEGIN
    IF (jm90length9009090h9090cString(this.f90c90contentType) = 0) THEN RETURN jr90str("application/x-www-form-urlencoded") ELSE RETURN this.f90c90contentType END;
  END jif90N216556;
  PROCEDURE jtry90N2162994();
  BEGIN
                    l90connection := jcast90HttpURLConnection(jm90openConnection9009090h9090cURL(URL9090new9019090hT(this.f90c90url)));
                    IF jr90exc # NIL THEN RETURN END;
                    jtbrk90N2163799 := FALSE; jtcont90N2163799 := FALSE; jres90N2163799 := NIL;
                    jtry90N2163799(); jres90N2163799 := jr90takeExc();
                    IF jres90N2163799 # NIL THEN
                        jexc90N2163799 := jr90excObj(jres90N2163799);
                        IF jr90exc # NIL THEN RETURN END;
                    IF TRUE THEN
                        jm90disconnect9009090h9090cHttpURLConnection(l90connection);
                        IF jr90exc # NIL THEN RETURN END;
                            jr90throw(jres90N2163799);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                    END;
                        jm90disconnect9009090h9090cHttpURLConnection(l90connection);
                        IF jr90exc # NIL THEN RETURN END;
  END jtry90N2162994;
  PROCEDURE jtry90N2163799();
  BEGIN
                        jm90setConnectTimeout9019090hI9090cHttpURLConnection(l90connection, 10000);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setReadTimeout9019090hI9090cHttpURLConnection(l90connection, 15000);
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setRequestMethod9019090hT9090cHttpURLConnection(l90connection, jif90N216488());
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setRequestProperty9029090hTT9090cHttpURLConnection(l90connection, jr90str("Content-Type"), jif90N216556());
                        IF jr90exc # NIL THEN RETURN END;
                        IF ((jm90length9009090h9090cString(this.f90c90body) # 0) & (~jm90equalsIgnoreCase9019090hU9090cString(jr90str("GET"), jm90getRequestMethod9009090h9090cHttpURLConnection(l90connection)))) THEN
                            jm90setDoOutput9019090hZ9090cHttpURLConnection(l90connection, TRUE);
                            IF jr90exc # NIL THEN RETURN END;
                            l90output := jm90getOutputStream9009090h9090cHttpURLConnection(l90connection);
                            IF jr90exc # NIL THEN RETURN END;
                            jtbrk90N216751 := FALSE; jtcont90N216751 := FALSE; jres90N216751 := NIL;
                            jtry90N216751(); jres90N216751 := jr90takeExc();
                            IF jres90N216751 # NIL THEN
                                jexc90N216751 := jr90excObj(jres90N216751);
                                IF jr90exc # NIL THEN RETURN END;
                    IF TRUE THEN
                                jm90close9009090h9090cOutputStream(l90output);
                                IF jr90exc # NIL THEN RETURN END;
                                    jr90throw(jres90N216751);
                                    IF jr90exc # NIL THEN RETURN END;
                                END;
                            END;
                                jm90close9009090h9090cOutputStream(l90output);
                                IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90input := jm90getInputStream9009090h9090cHttpURLConnection(l90connection);
                        IF jr90exc # NIL THEN RETURN END;
                        jtbrk90N216888 := FALSE; jtcont90N216888 := FALSE; jres90N216888 := NIL;
                        jtry90N216888(); jres90N216888 := jr90takeExc();
                        IF jres90N216888 # NIL THEN
                            jexc90N216888 := jr90excObj(jres90N216888);
                            IF jr90exc # NIL THEN RETURN END;
                    IF TRUE THEN
                            jm90close9009090h9090cInputStream(l90input);
                            IF jr90exc # NIL THEN RETURN END;
                                jr90throw(jres90N216888);
                                IF jr90exc # NIL THEN RETURN END;
                            END;
                        END;
                            jm90close9009090h9090cInputStream(l90input);
                            IF jr90exc # NIL THEN RETURN END;
  END jtry90N2163799;
  PROCEDURE jtry90N216751();
  BEGIN
                                jm90write9019090hU9090cOutputStream(l90output, jm90getBytes9019090hT9090cString(this.f90c90body, jr90str("UTF-8")));
                                IF jr90exc # NIL THEN RETURN END;
  END jtry90N216751;
  PROCEDURE jtry90N216888();
  BEGIN
                            l90data90j1 := ByteArrayOutputStream9090new9009090h();
                            IF jr90exc # NIL THEN RETURN END;
                            l90buffer := jr90newIntArray(4096);
                            IF jr90exc # NIL THEN RETURN END;
                            
                            WHILE ((jr90setI(l90length90j1, jm90read9019090hAB9090cInputStream(l90input, l90buffer))) # (-1)) DO
                                IF jr90exc # NIL THEN RETURN END;
                                jm90write9039090hABII9090cByteArrayOutputStream(l90data90j1, l90buffer, 0, l90length90j1);
                                IF jr90exc # NIL THEN RETURN END;
                            END;
                            IF jr90exc # NIL THEN RETURN END;
                            jm90add9019090hO9090cConcurrentLinkedQueue(jgetf90responses(this.f90jouter90GDInstructionState902), Response9090new9049090hITTAO(this.f90c90token, this.f90c90result90j1, jm90toString9019090hT9090cByteArrayOutputStream(l90data90j1, jr90str("UTF-8")), this.f90c90continuation));
                            IF jr90exc # NIL THEN RETURN END;
  END jtry90N216888;
BEGIN
                jtbrk90N2162994 := FALSE; jtcont90N2162994 := FALSE; jres90N2162994 := NIL;
                jtry90N2162994(); jres90N2162994 := jr90takeExc();
                IF jres90N2162994 # NIL THEN
                    jexc90N2162994 := jr90excObj(jres90N2162994);
                    IF jr90exc # NIL THEN RETURN END;
                    IF jisa90Exception(jexc90N2162994) THEN
                        l90problem := jexc90N2162994;
                    jm90add9019090hO9090cConcurrentLinkedQueue(jgetf90responses(this.f90jouter90GDInstructionState902), Response9090new9049090hITTAO(this.f90c90token, this.f90c90error, jm90toString9009090h(l90problem), this.f90c90continuation));
                    IF jr90exc # NIL THEN RETURN END;
                    ELSE
                        jr90throw(jres90N2162994);
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
END m90run9009090p90rV;


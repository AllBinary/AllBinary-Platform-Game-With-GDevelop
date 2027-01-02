namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDInstructionState =
    [<DefaultValue(false)>] val mutable dialogue : GDDialogueTree
    [<DefaultValue(false)>] val mutable layerManager : AllBinaryGameLayerManager
    [<DefaultValue(false)>] val mutable variables : GDInstructionVariables
    [<DefaultValue(false)>] val mutable quests : GDQuestUI
    [<DefaultValue(false)>] val mutable layerTimeScale : HashMap
    [<DefaultValue(false)>] val mutable cameraZooms : HashMap
    [<DefaultValue(false)>] val mutable dungeonLayers : HashSet
    [<DefaultValue(false)>] val mutable cameraAngles : HashMap
    [<DefaultValue(false)>] val mutable cameraX : HashMap
    [<DefaultValue(false)>] val mutable cameraY : HashMap
    [<DefaultValue(false)>] val mutable originalColors : WeakHashMap
    [<DefaultValue(false)>] val mutable effects_jfield : WeakHashMap
    [<DefaultValue(false)>] val mutable storage : HashMap
    [<DefaultValue(false)>] val mutable down : HashSet
    [<DefaultValue(false)>] val mutable pressed : HashSet
    [<DefaultValue(false)>] val mutable released : HashSet
    [<DefaultValue(false)>] val mutable releasedControllers : HashSet
    [<DefaultValue(false)>] val mutable voiceRecognition : GDVoiceRecognition
    [<DefaultValue(false)>] val mutable controllerPresses : HashMap
    [<DefaultValue(false)>] val mutable controllerReleases : HashMap
    [<DefaultValue(false)>] val mutable heldButtons : HashMap
    [<DefaultValue(false)>] val mutable controllerDown : HashMap
    [<DefaultValue(false)>] val mutable sceneStarted : bool
    [<DefaultValue(false)>] val mutable fades : ArrayList
    [<DefaultValue(false)>] val mutable responses : ConcurrentLinkedQueue
    [<DefaultValue(false)>] val mutable heldEvents : HashSet
    [<DefaultValue(false)>] val mutable opened : bool
    [<DefaultValue(false)>] val mutable resumed : bool
    [<DefaultValue(false)>] val mutable touchStarted : bool
    [<DefaultValue(false)>] val mutable attracted : WeakHashMap
    [<DefaultValue(false)>] val mutable curves : GDCurvePath
    [<DefaultValue(false)>] val mutable swipe : Swipe
    [<DefaultValue(false)>] val mutable objectSwipe : Swipe
    [<DefaultValue(false)>] val mutable touchStarts : ArrayList
    [<DefaultValue(false)>] val mutable touchEnds : HashSet
    [<DefaultValue(false)>] val mutable layerListMap : HashMap
    [<DefaultValue(false)>] val mutable touchPoints : HashMap
    [<DefaultValue(false)>] val mutable structureStrings : HashMap
    [<DefaultValue(false)>] val mutable clickedObject : string
    [<DefaultValue(false)>] val mutable pressedPoints : HashMap
    [<DefaultValue(false)>] val mutable clickStarts : ArrayList
    [<DefaultValue(false)>] val mutable clickEnds : ArrayList
    [<DefaultValue(false)>] val mutable layersVisible : HashMap
    [<DefaultValue(false)>] val mutable disabledBehaviors : WeakHashMap
    [<DefaultValue(false)>] val mutable bombCandidates : ArrayList
    [<DefaultValue(false)>] val mutable stacks : WeakHashMap
    [<DefaultValue(false)>] val mutable flipNames : WeakHashMap
    [<DefaultValue(false)>] val mutable spritePoints : HashMap
    [<DefaultValue(false)>] val mutable reflections : WeakHashMap
    [<DefaultValue(false)>] val mutable pressedButton : int
    [<DefaultValue(false)>] val mutable pressNumber_jfield : int64
    [<DefaultValue(false)>] val mutable randomIndex_jfield : int
    [<DefaultValue(false)>] val mutable selectorStart : int64
    [<DefaultValue(false)>] val mutable switches : WeakHashMap
    [<DefaultValue(false)>] val mutable previousSwitches : WeakHashMap
    [<DefaultValue(false)>] val mutable selectedTool : string
    [<DefaultValue(false)>] val mutable shadows : HashMap
    [<DefaultValue(false)>] val mutable panelControls : GDPanelControls
    [<DefaultValue(false)>] val mutable eventForces : GDEventForces
    [<DefaultValue(false)>] val mutable joystickPads : HashMap
    [<DefaultValue(false)>] val mutable stickAngles : HashMap
    [<DefaultValue(false)>] val mutable touchSticks : HashMap
    [<DefaultValue(false)>] val mutable idlePoint : GPoint
    [<DefaultValue(false)>] val mutable dialogs : Values
    [<DefaultValue(false)>] val mutable titleClicks : HashMap
    [<DefaultValue(false)>] val mutable orbits : WeakHashMap
    [<DefaultValue(false)>] val mutable sceneFractions : HashMap
    [<DefaultValue(false)>] val mutable eventNumbers : HashMap
    [<DefaultValue(false)>] val mutable groupCamera : bool
    [<DefaultValue(false)>] val mutable drags : HashMap
    [<DefaultValue(false)>] val mutable dropped_jfield : HashSet
    [<DefaultValue(false)>] val mutable dragOrigins : WeakHashMap
    [<DefaultValue(false)>] val mutable dragReturns : HashMap
    [<DefaultValue(false)>] val mutable cancelledDrags : HashSet
    [<DefaultValue(false)>] val mutable spawners : WeakHashMap
    [<DefaultValue(false)>] val mutable linkMotion : WeakHashMap
    [<DefaultValue(false)>] val mutable sliderValues : WeakHashMap
    [<DefaultValue(false)>] val mutable sliderMaximum : WeakHashMap
    [<DefaultValue(false)>] val mutable viewControls : ArrayList
    [<DefaultValue(false)>] val mutable controlPointers : HashMap
    [<DefaultValue(false)>] val mutable sampledX : int
    [<DefaultValue(false)>] val mutable sampledY : int
    [<DefaultValue(false)>] val mutable sampledColor : int
    [<DefaultValue(false)>] val mutable sampled : bool
    [<DefaultValue(false)>] val mutable strokeLayers : ArrayList
    [<DefaultValue(false)>] val mutable strokeBackground : int
    [<DefaultValue(false)>] val mutable displayImageUnavailable : bool
    [<DefaultValue(false)>] val mutable noise : GDNoise2D
    [<DefaultValue(false)>] val mutable fieldPaths : WeakHashMap
    [<DefaultValue(false)>] val mutable noiseFrequencies : HashMap
    [<DefaultValue(false)>] val mutable noiseOctaves : HashMap
    [<DefaultValue(false)>] val mutable noisePersistence : HashMap
    [<DefaultValue(false)>] val mutable noiseLacunarity : HashMap
    [<DefaultValue(false)>] val mutable rayX : float
    [<DefaultValue(false)>] val mutable rayY : float
    [<DefaultValue(false)>] val mutable rayZ : float
    [<DefaultValue(false)>] val mutable rayDX : float
    [<DefaultValue(false)>] val mutable rayDY : float
    [<DefaultValue(false)>] val mutable rayDZ : float
    [<DefaultValue(false)>] val mutable intersectionX : float
    [<DefaultValue(false)>] val mutable intersectionY : float
    [<DefaultValue(false)>] val mutable hasViewRay : bool
    [<DefaultValue(false)>] val mutable cameraPitch : float
    [<DefaultValue(false)>] val mutable cameraYaw : float
    [<DefaultValue(false)>] val mutable relativePointer : GDRelativePointer
    [<DefaultValue(false)>] val mutable timeScale : float
    [<DefaultValue(false)>] val mutable dialogueDelta : float
    [<DefaultValue(false)>] val mutable orientationListening : bool
    [<DefaultValue(false)>] val mutable orientationAvailable : bool
    [<DefaultValue(false)>] val mutable orientationFromDevice : bool
    [<DefaultValue(false)>] val mutable alpha : float
    [<DefaultValue(false)>] val mutable beta : float
    [<DefaultValue(false)>] val mutable gamma : float
    [<DefaultValue(false)>] val mutable saves : GDSceneSave
    [<DefaultValue(false)>] val mutable flock : GDFlock
    [<DefaultValue(false)>] val mutable vibration : GDDeviceVibration
    [<DefaultValue(false)>] val mutable sceneMillis : int64
    [<DefaultValue(false)>] val mutable objectTimers : WeakHashMap
    [<DefaultValue(false)>] val mutable tweens : GDPositionTweens
    [<DefaultValue(false)>] val mutable cursorSampleFrame : int64
    [<DefaultValue(false)>] val mutable lastCursorMotion : int64
    [<DefaultValue(false)>] val mutable cursorX : int
    [<DefaultValue(false)>] val mutable cursorY : int
    [<DefaultValue(false)>] val mutable movedCursor : bool
    [<DefaultValue(false)>] val mutable deferred : ArrayList
    [<DefaultValue(false)>] val mutable timerStarts : HashMap
    [<DefaultValue(false)>] val mutable pausedTimers : HashMap
    [<DefaultValue(false)>] val mutable sceneRemainder : float
    [<DefaultValue(false)>] val mutable layerRemainders : HashMap
    [<DefaultValue(false)>] val mutable layerDeltas : HashMap
    [<DefaultValue(false)>] val mutable frameTimes : ArrayDeque
    [<DefaultValue(false)>] val mutable framesPerSecond : float
    [<DefaultValue(false)>] val mutable frameIndex_jfield : int64
    [<DefaultValue(false)>] val mutable generation : int
    [<DefaultValue(false)>] val mutable lights : GDLightMap
    [<DefaultValue(false)>] val mutable topDown : GDTopDownMotion
    [<DefaultValue(false)>] val mutable roomCamera : GDRoomCamera
    [<DefaultValue(false)>] val mutable unitSelection : GDRtsSelection
    [<DefaultValue(false)>] val mutable sliderNumbers : HashMap
    [<DefaultValue(false)>] val mutable paths : GDPathMotion
    [<DefaultValue(false)>] val mutable navigation : GDPathMotion
    [<DefaultValue(false)>] val mutable flashes : WeakHashMap
    [<DefaultValue(false)>] val mutable platforms : GDPlatformMotion
    [<DefaultValue(false)>] val mutable hedgehog : GDHedgehogMotion
    [<DefaultValue(false)>] val mutable worlds : ArrayList
    [<DefaultValue(false)>] val mutable jointConnectors : WeakHashMap
    [<DefaultValue(false)>] val mutable externalX : int
    [<DefaultValue(false)>] val mutable externalY : int
    [<DefaultValue(false)>] val mutable worldImages : HashMap
    [<DefaultValue(false)>] val mutable followedViews : HashMap
    [<DefaultValue(false)>] val mutable followLimits : HashMap
    [<DefaultValue(false)>] val mutable lastPressedCode : int
    [<DefaultValue(false)>] val mutable keySeen : bool
    [<DefaultValue(false)>] val mutable polledLetters : int
    [<DefaultValue(false)>] val mutable controllerNames : HashMap
    [<DefaultValue(false)>] val mutable controllerButtons : HashMap
    [<DefaultValue(false)>] val mutable lastButtonIds : HashMap
    [<DefaultValue(false)>] val mutable stickPositions : HashMap
    [<DefaultValue(false)>] val mutable pollsSpace : bool
    [<DefaultValue(false)>] val mutable pollsControl : bool
    [<DefaultValue(false)>] val mutable releasedGroups : HashMap
    [<DefaultValue(false)>] val mutable linkedPresses : ArrayDeque
    [<DefaultValue(false)>] val mutable nearestByNode : HashMap
    [<DefaultValue(false)>] val mutable instanceRandom : Random
    [<DefaultValue(false)>] val mutable instancePicks : HashMap
    [<DefaultValue(false)>] val mutable oscillations : WeakHashMap
    [<DefaultValue(false)>] val mutable attachments : WeakHashMap
    [<DefaultValue(false)>] val mutable depthOffsets : HashMap
    [<DefaultValue(false)>] val mutable creationDepths : HashMap
    [<DefaultValue(false)>] val mutable initialDepthPending : bool
    [<DefaultValue(false)>] val mutable initialDepthChecked : bool
    static member RETURN_TWEEN : string = "__CancellableDraggable"
    [<DefaultValue(false)>] static val mutable private jcell_orientationSource : OrientationSource
    static member orientationSource with get() : OrientationSource = (GDInstructionState.jclinit(); GDInstructionState.jcell_orientationSource) and set (jvalue: OrientationSource) = (GDInstructionState.jclinit(); GDInstructionState.jcell_orientationSource <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_PHYSICS_POINTER : int
    static member NO_PHYSICS_POINTER with get() : int = (GDInstructionState.jclinit(); GDInstructionState.jcell_NO_PHYSICS_POINTER) and set (jvalue: int) = (GDInstructionState.jclinit(); GDInstructionState.jcell_NO_PHYSICS_POINTER <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInstructionState.jclinitDone then GDInstructionState.jclinitRun()
    static member private jclinitRun() : unit =
        GDInstructionState.jclinitDone <- true
        try GDInstructionState.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDInstructionState.jcell_orientationSource <- (new OrientationSource())
        GDInstructionState.jcell_NO_PHYSICS_POINTER <- Integer.MIN_VALUE
        ()
    new () as this =
        GDInstructionState.jclinit()
        {  }
        then
            this.jfields_GDInstructionState()
    member this.jfields_GDInstructionState() : unit =
        this.dialogue <- (new GDDialogueTree())
        this.layerManager <- AllBinaryGameLayerManager.getNullInstance()
        this.variables <- (new GDInstructionVariables())
        this.quests <- (new GDQuestUI())
        this.layerTimeScale <- (new HashMap())
        this.cameraZooms <- (new HashMap())
        this.dungeonLayers <- (new HashSet())
        this.cameraAngles <- (new HashMap())
        this.cameraX <- (new HashMap())
        this.cameraY <- (new HashMap())
        this.originalColors <- (new WeakHashMap())
        this.effects_jfield <- (new WeakHashMap())
        this.storage <- (new HashMap())
        this.down <- (new HashSet())
        this.pressed <- (new HashSet())
        this.released <- (new HashSet())
        this.releasedControllers <- (new HashSet())
        this.voiceRecognition <- (new GDVoiceRecognition())
        this.controllerPresses <- (new HashMap())
        this.controllerReleases <- (new HashMap())
        this.heldButtons <- (new HashMap())
        this.controllerDown <- (new HashMap())
        this.fades <- (new ArrayList())
        this.responses <- (new ConcurrentLinkedQueue())
        this.heldEvents <- (new HashSet())
        this.attracted <- (new WeakHashMap())
        this.curves <- (new GDCurvePath())
        this.swipe <- (new Swipe())
        this.objectSwipe <- (new Swipe())
        this.touchStarts <- (new ArrayList())
        this.touchEnds <- (new HashSet())
        this.layerListMap <- (new HashMap())
        this.touchPoints <- (new HashMap())
        this.structureStrings <- (new HashMap())
        this.clickedObject <- ""
        this.pressedPoints <- (new HashMap())
        this.clickStarts <- (new ArrayList())
        this.clickEnds <- (new ArrayList())
        this.layersVisible <- (new HashMap())
        this.disabledBehaviors <- (new WeakHashMap())
        this.bombCandidates <- (new ArrayList())
        this.stacks <- (new WeakHashMap())
        this.flipNames <- (new WeakHashMap())
        this.spritePoints <- (new HashMap())
        this.reflections <- (new WeakHashMap())
        this.pressedButton <- 1
        this.selectorStart <- int64 (-1)
        this.switches <- (new WeakHashMap())
        this.previousSwitches <- (new WeakHashMap())
        this.selectedTool <- "None"
        this.shadows <- (new HashMap())
        this.panelControls <- (new GDPanelControls())
        this.eventForces <- (new GDEventForces())
        this.joystickPads <- (new HashMap())
        this.stickAngles <- (new HashMap())
        this.touchSticks <- (new HashMap())
        this.idlePoint <- (new GPoint(0, 0, 0))
        this.dialogs <- (new Values())
        this.titleClicks <- (new HashMap())
        this.orbits <- (new WeakHashMap())
        this.sceneFractions <- (new HashMap())
        this.eventNumbers <- (new HashMap())
        this.drags <- (new HashMap())
        this.dropped_jfield <- (new HashSet())
        this.dragOrigins <- (new WeakHashMap())
        this.dragReturns <- (new HashMap())
        this.cancelledDrags <- (new HashSet())
        this.spawners <- (new WeakHashMap())
        this.linkMotion <- (new WeakHashMap())
        this.sliderValues <- (new WeakHashMap())
        this.sliderMaximum <- (new WeakHashMap())
        this.viewControls <- (new ArrayList())
        this.controlPointers <- (new HashMap())
        this.strokeLayers <- (new ArrayList())
        this.noise <- (new GDNoise2D())
        this.fieldPaths <- (new WeakHashMap())
        this.noiseFrequencies <- (new HashMap())
        this.noiseOctaves <- (new HashMap())
        this.noisePersistence <- (new HashMap())
        this.noiseLacunarity <- (new HashMap())
        this.relativePointer <- (new GDRelativePointer())
        this.timeScale <- 1.0
        this.saves <- (new GDSceneSave())
        this.flock <- (new GDFlock())
        this.vibration <- (new GDDeviceVibration())
        this.objectTimers <- (new WeakHashMap())
        this.tweens <- (new GDPositionTweens())
        this.cursorSampleFrame <- int64 (-1)
        this.deferred <- (new ArrayList())
        this.timerStarts <- (new HashMap())
        this.pausedTimers <- (new HashMap())
        this.layerRemainders <- (new HashMap())
        this.layerDeltas <- (new HashMap())
        this.frameTimes <- (new ArrayDeque())
        this.lights <- (new GDLightMap())
        this.topDown <- (new GDTopDownMotion())
        this.roomCamera <- (new GDRoomCamera())
        this.unitSelection <- (new GDRtsSelection())
        this.sliderNumbers <- (new HashMap())
        this.paths <- (new GDPathMotion())
        this.navigation <- (new GDPathMotion())
        this.flashes <- (new WeakHashMap())
        this.platforms <- (new GDPlatformMotion())
        this.hedgehog <- (new GDHedgehogMotion())
        this.worlds <- (new ArrayList(1))
        this.jointConnectors <- (new WeakHashMap())
        this.worldImages <- (new HashMap())
        this.followedViews <- (new HashMap())
        this.followLimits <- (new HashMap())
        this.controllerNames <- (new HashMap())
        this.controllerButtons <- (new HashMap())
        this.lastButtonIds <- (new HashMap())
        this.stickPositions <- (new HashMap())
        this.releasedGroups <- (new HashMap())
        this.linkedPresses <- (new ArrayDeque())
        this.nearestByNode <- (new HashMap())
        this.instanceRandom <- (new Random())
        this.instancePicks <- (new HashMap())
        this.oscillations <- (new WeakHashMap())
        this.attachments <- (new WeakHashMap())
        this.depthOffsets <- (new HashMap())
        this.creationDepths <- (new HashMap())
        ()
    
    member this.cameraZoom(layer: string) : float =
        ((box (this.cameraZooms.getOrDefault(layer, Double.valueOf(1.0))) :?> Double)).doubleValue()
    
    member this.setCameraZoom(layer: string, zoom: float) : unit =
        if (zoom > (0.0)) && Double.isFinite(zoom) then
            ignore (this.cameraZooms.put(layer, Double.valueOf(zoom)))
            if this.dungeonLayers.contains(layer) then
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer))
    
    member this.copyCameraAngle(source: string, destination: string) : unit =
        ignore (this.cameraAngles.put(destination, (box (this.cameraAngles.getOrDefault(source, Double.valueOf(0.0))) :?> Double)))
        ()
    
    member this.cameraLeft(layer: string) : int =
        ((box (this.cameraX.getOrDefault(layer, Integer.valueOf(0))) :?> Integer)).intValue()
    
    member this.cameraTop(layer: string) : int =
        ((box (this.cameraY.getOrDefault(layer, Integer.valueOf(0))) :?> Integer)).intValue()
    
    member this.installVoiceRecognition(service: GDVoiceRecognition) : unit =
        this.voiceRecognition <- service
    
    member this.firstMatch(event_: int, active: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if active then
            jret <- this.heldEvents.add(Integer.valueOf(event_))
            jflow <- 1
        if jflow = 0 then
            ignore (this.heldEvents.remove(Integer.valueOf(event_)))
            jret <- false
            jflow <- 1
        jret
    
    member this.booleanArgument(values: obj[], numbers: int[], index: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if ((not (JR.same(values, null))) && (index < values.Length)) && (not (JR.same(values.[index], null))) then
            let mutable value : string = values.[index].ToString()
            jret <- (Boolean.parseBoolean(value) || JString.equals("1", value)) || JString.equalsIgnoreCase("yes", value)
            jflow <- 1
        if jflow = 0 then
            jret <- ((not (JR.same(numbers, null))) && (index < numbers.Length)) && (numbers.[index] <> 0)
            jflow <- 1
        jret
    
    member this.swipePoint(expression: string) : int =
        JR.d2i(float (this.objectSwipe.measure(expression)))
    
    member this.layerVisible(name: string) : bool =
        ((box (this.layersVisible.getOrDefault(name, Boolean.valueOf(true))) :?> Boolean)).booleanValue()
    
    member this.setLayerVisible(name: string, visible: bool) : unit =
        ignore (this.layersVisible.put(name, Boolean.valueOf(visible)))
        ()
    
    member this.initiallyHidden(name: string) : unit =
        ignore (this.layersVisible.putIfAbsent(name, Boolean.valueOf(false)))
        ()
    
    member this.inside(layer: GDGameLayer, point: GPoint) : bool =
        this.inside(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false))
    
    member this.inside(layer: GDGameLayer, x: int, y: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.layerVisible(layer.gdObject.gdLayerName)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if layer.hasPathOrigin() then
                jret <- layer.pathContains(x, y)
                jflow <- 1
            if jflow = 0 then
                jret <- RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false))
                jflow <- 1
        jret
    
    member this.enableBehavior(layer: GDGameLayer, behavior: string, enabled: bool) : unit =
        if enabled then
            if this.disabledBehaviors.containsKey(layer) then
                ignore (((box (this.disabledBehaviors.get(layer)) :?> HashSet)).remove(behavior))
        else
            if not (this.disabledBehaviors.containsKey(layer)) then
                ignore (this.disabledBehaviors.put(layer, (new HashSet())))
            ignore (((box (this.disabledBehaviors.get(layer)) :?> HashSet)).add(behavior))
    
    member this.initializeBombPlayer(layer: GDGameLayer, behavior: string, id_: float, capacity: float, range: float, bombKey: string) : unit =
        let mutable prefix : string = JR.nn(JR.nn("__behavior.") + JR.nn(behavior)) + JR.nn(".")
        this.variables.set(layer.gdObject, (JR.nn(prefix) + JR.nn("Id")), Double.valueOf(id_))
        this.variables.set(layer.gdObject, (JR.nn(prefix) + JR.nn("InitialBombCapacity")), Double.valueOf(capacity))
        this.variables.set(layer.gdObject, (JR.nn(prefix) + JR.nn("InitialBombRange")), Double.valueOf(range))
        this.variables.set(layer.gdObject, (JR.nn(prefix) + JR.nn("BombCapacity")), Double.valueOf(capacity))
        this.variables.set(layer.gdObject, (JR.nn(prefix) + JR.nn("BombRange")), Double.valueOf(range))
        this.variables.set(layer.gdObject, (JR.nn(prefix) + JR.nn("IsDead")), Boolean.valueOf(false))
        if not (JString.isEmpty(bombKey)) then
            this.variables.set(layer.gdObject, "Keys.Bomb", bombKey)
    
    member this.enabled(layer: GDGameLayer, behavior: string) : bool =
        (not (this.disabledBehaviors.containsKey(layer))) || (not (((box (this.disabledBehaviors.get(layer)) :?> HashSet)).contains(behavior)))
    
    member this.stack(owner: GDGameLayer) : ArrayList =
        if not (this.stacks.containsKey(owner)) then
            ignore (this.stacks.put(owner, (new ArrayList())))
        let mutable stack : ArrayList = (box (this.stacks.get(owner)) :?> ArrayList)
        let mutable i : int = stack.size() - 1
        while i >= 0 do
            if ((box (stack.get(i)) :?> GDGameLayer)).isDestroyed() then
                ignore (stack.remove(i))
            i <- i - 1
        stack
    
    member this.configureFlip(layer: GDGameLayer, front: string, back: string) : unit =
        if not (this.flipNames.containsKey(layer)) then
            ignore (this.flipNames.put(layer, ([| front; back |] : string[])))
    
    member this.flipped(layer: GDGameLayer) : bool =
        this.flipNames.containsKey(layer) && JString.equals(((box (this.flipNames.get(layer)) :?> string[])).[1], layer.gdObject.getAnimationFromIndex(layer.gdObject.animation))
    
    member this.flip(layer: GDGameLayer, back: bool) : unit =
        if this.flipNames.containsKey(layer) then
            let mutable name : string = ((box (this.flipNames.get(layer)) :?> string[])).[(if back then 1 else 0)]
            if layer.gdObject.setAnimation(layer.gdObject.getAnimation(name)) then
                layer.resetAnimation()
    
    member this.needsSpritePoints() : bool =
        this.spritePoints.isEmpty()
    
    member this.registerPoint(name: string, animation: int, point: string, x: int, y: int) : unit =
        this.registerPoint(name, animation, point, x, y, 0, 0)
        ()
    
    member this.registerPoint(name: string, animation: int, point: string, x: int, y: int, originX: int, originY: int) : unit =
        ignore (this.spritePoints.put((JR.nn(JR.nn(JR.nn(JR.nn(name) + JR.nn("/")) + JR.str(animation)) + JR.nn("/")) + JR.nn(point)), ([| x; y; originX; originY |] : int[])))
        ()
    
    member this.hasOffsetOrigin(anyType: GDObject, point: string) : bool =
        let mutable xy : int[] = (box (this.spritePoints.get((JR.nn(JR.nn(JR.nn(JR.nn(anyType.name) + JR.nn("/")) + JR.str(anyType.animation)) + JR.nn("/")) + JR.nn(point)))) :?> int[])
        (not (JR.same(xy, null))) && ((xy.[2] <> 0) || (xy.[3] <> 0))
    
    member this.spriteWorldPoint(anyType: GDObject, point: string, horizontal: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable xy : int[] = (box (this.spritePoints.get((JR.nn(JR.nn(JR.nn(JR.nn(anyType.name) + JR.nn("/")) + JR.str(anyType.animation)) + JR.nn("/")) + JR.nn(point)))) :?> int[])
        let mutable base_ : int = (if horizontal then anyType.X() else anyType.Y())
        if (JR.same(xy, null)) then
            jret <- base_
            jflow <- 1
        if jflow = 0 then
            let mutable x : float = float ((float32 ((xy.[0] - xy.[2]))) * anyType.scaleX)
            let mutable y : float = float ((float32 ((xy.[1] - xy.[3]))) * anyType.scaleY)
            let mutable angle : float = JMath.toRadians(float (anyType.Angle()))
            let mutable offset : float = (if horizontal then (x * JMath.cos(angle)) - (y * JMath.sin(angle)) else (x * JMath.sin(angle)) + (y * JMath.cos(angle)))
            jret <- base_ + int (JMath.round(offset))
            jflow <- 1
        jret
    
    member this.pointOffset(layer: GDGameLayer, point: string, axis: int, fallback: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if this.spritePoints.isEmpty() then
            jret <- fallback
            jflow <- 1
        if jflow = 0 then
            let mutable key : string = JR.nn(JR.nn(JR.nn(JR.nn(layer.gdObject.name) + JR.nn("/")) + JR.str(layer.gdObject.animation)) + JR.nn("/")) + JR.nn(point)
            jret <- (if this.spritePoints.containsKey(key) then ((box (this.spritePoints.get(key)) :?> int[])).[axis] else fallback)
            jflow <- 1
        jret
    
    member this.pointerDown(name: string) : bool =
        let mutable code : int = (if JString.equalsIgnoreCase("Right", name) then 3 else (if JString.equalsIgnoreCase("Middle", name) then 2 else 1))
        this.pointerDown() && (this.pressedButton = code)
    
    member this.pressNumber() : int64 =
        this.pressNumber_jfield
    
    member this.touchBeganOnSide(left: bool, width: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr4 = JR.toArray(this.touchStarts)
        let mutable ji4 = 0
        while jflow = 0 && (ji4 < jarr4.Length) do
            let mutable id_ : Integer = (box (jarr4.[ji4]) :?> Integer)
            ji4 <- ji4 + 1
            if this.pressedPoints.containsKey(id_) && ((((box (this.pressedPoints.get(id_)) :?> GPoint)).getX() < (width / 2)) = left) then
                jret <- true
                jflow <- 1
            if jflow = 200004 then jflow <- 0
        if jflow = 100004 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.pointerDown() : bool =
        not (this.pressedPoints.isEmpty())
    
    member this.randomIndex() : int =
        this.randomIndex_jfield
    
    member this.chooseRandom(layers: BasicArrayList, visibility: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable count : int = 0
        this.randomIndex_jfield <- 0
        let mutable index : int = 0
        while jflow = 0 && (index < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(index)) :?> GDGameLayer)
            if layer.isDestroyed() || ((visibility <> 0) && ((visibility > 0) <> layer.isVisible())) then
                jflow <- 200005
            if jflow = 0 then
                count <- count + 1
                if (JMath.random() * (float (count))) < (1.0) then
                    this.randomIndex_jfield <- index
            if jflow = 200005 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100005 then jflow <- 0
        if jflow = 0 then
            jret <- count > 0
            jflow <- 1
        jret
    
    member this.pressedCenter(objects: BasicArrayList, horizontal: bool, fallback: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable index : int = 0
        while jflow = 0 && (index < objects.size()) do
            let mutable layer : GDGameLayer = (box (objects.get(index)) :?> GDGameLayer)
            if this.pressing(layer) then
                jret <- (if horizontal then layer.gdObject.CenterX() else layer.gdObject.CenterY())
                jflow <- 1
            if jflow = 200006 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100006 then jflow <- 0
        if jflow = 0 then
            jret <- fallback
            jflow <- 1
        jret
    
    member this.startingSelectors() : bool =
        (this.selectorStart >= (0L)) && (this.selectorStart = this.frameIndex_jfield)
    
    member this.updateSelector(layer: GDGameLayer) : unit =
        if this.selectorStart < (0L) then
            this.selectorStart <- this.frameIndex_jfield
        layer.selector.chosen <- 0
        let mutable index : int = 0
        while index < this.clickEnds.size() do
            let mutable point : GPoint = (box (this.clickEnds.get(index)) :?> GPoint)
            if this.inside(layer, (box (this.clickStarts.get(index)) :?> GPoint)) && this.inside(layer, point) then
                layer.selector.click((point.getX() - layer.getXP()), (point.getY() - layer.getYP()))
            index <- index + 1
    
    member this.pressingAny(objects: BasicArrayList) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable i : int = 0
        while jflow = 0 && (i < objects.size()) do
            if this.pressing((box (objects.get(i)) :?> GDGameLayer)) then
                jret <- true
                jflow <- 1
            if jflow = 200008 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100008 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.hasPointerInput() : bool =
        (not (this.pressedPoints.isEmpty())) || (not (this.clickEnds.isEmpty()))
    
    member this.updateSwitch(layer: GDGameLayer, initial: bool) : unit =
        let mutable value : bool = ((box (this.switches.getOrDefault(layer, Boolean.valueOf(initial))) :?> Boolean)).booleanValue()
        ignore (this.previousSwitches.put(layer, Boolean.valueOf(value)))
        if not (this.switches.containsKey(layer)) then
            this.setSwitch(layer, value)
        if this.clicked(layer) then
            this.setSwitch(layer, not (value))
    
    member this.setSwitch(layer: GDGameLayer, checked_: bool) : unit =
        ignore (this.switches.put(layer, Boolean.valueOf(checked_)))
        if layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((if checked_ then 1 else 0))) then
            layer.resetAnimation()
    
    member this.checked_(layer: GDGameLayer) : bool =
        ((box (this.switches.getOrDefault(layer, Boolean.valueOf(false))) :?> Boolean)).booleanValue()
    
    member this.justSwitched(layer: GDGameLayer, value: bool) : bool =
        (this.checked_(layer) = value) && (((box (this.previousSwitches.getOrDefault(layer, Boolean.valueOf(false))) :?> Boolean)).booleanValue() <> value)
    
    member this.registerTouchStick(player: int, identifier: string, layers: BasicArrayList) : unit =
        ignore (this.touchSticks.put((JR.nn(JR.str(player) + JR.nn(":")) + JR.nn(identifier)), layers))
        ()
    
    member this.touchStick(player: int, identifier: string, angle: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable layers : BasicArrayList = (box (this.touchSticks.get((JR.nn(JR.str(player) + JR.nn(":")) + JR.nn(identifier)))) :?> BasicArrayList)
        if ((JR.same(layers, null))) || (layers.size() = 0) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 && (index < layers.size()) do
                let mutable layer : GDGameLayer = (box (layers.get(index)) :?> GDGameLayer)
                if not (JR.same(this.stickPosition(layer), this.idlePoint)) then
                    jret <- this.joystick(layer, angle)
                    jflow <- 1
                if jflow = 200009 then jflow <- 0
                if jflow = 0 then index <- index + 1
            if jflow = 100009 then jflow <- 0
            if jflow = 0 then
                jret <- (if angle then this.joystick((box (layers.get(0)) :?> GDGameLayer), true) else 0.0)
                jflow <- 1
        jret
    
    member this.stickPosition(layer: GDGameLayer) : GPoint =
        let mutable jflow = 0
        let mutable jret : GPoint = Unchecked.defaultof<GPoint>
        let jarr10 = JR.toArray(this.pressedPoints.keySet())
        let mutable ji10 = 0
        while jflow = 0 && (ji10 < jarr10.Length) do
            let mutable id_ : Integer = (box (jarr10.[ji10]) :?> Integer)
            ji10 <- ji10 + 1
            if this.inside(layer, (box (this.pressedPoints.get(id_)) :?> GPoint)) && this.touchPoints.containsKey(id_) then
                jret <- (box (this.touchPoints.get(id_)) :?> GPoint)
                jflow <- 1
            if jflow = 200010 then jflow <- 0
        if jflow = 100010 then jflow <- 0
        if jflow = 0 then
            jret <- this.idlePoint
            jflow <- 1
        jret
    
    member this.joystick(layer: GDGameLayer, angle: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable point : GPoint = this.stickPosition(layer)
        if (JR.same(point, this.idlePoint)) then
            jret <- (if angle then ((box (this.stickAngles.getOrDefault(layer, Double.valueOf(0.0))) :?> Double)).doubleValue() else 0.0)
            jflow <- 1
        if jflow = 0 then
            let mutable x : float = float (point.getX() - layer.gdObject.CenterX())
            let mutable y : float = float (point.getY() - layer.gdObject.CenterY())
            let mutable radius : float = JMath.max(1.0, ((float (JMath.min(layer.gdObject.width, layer.gdObject.height))) * 0.5))
            if (x <> (0.0)) || (y <> (0.0)) then
                ignore (this.stickAngles.put(layer, Double.valueOf(JMath.toDegrees(JMath.atan2(y, x)))))
            jret <- (if angle then ((box (this.stickAngles.getOrDefault(layer, Double.valueOf(0.0))) :?> Double)).doubleValue() else JMath.min(1.0, (JMath.hypot(x, y) / radius)))
            jflow <- 1
        jret
    
    member this.activateJoystick(layer: GDGameLayer, pad: GDExtensionObjectList) : unit =
        if not (this.joystickPads.containsKey(layer)) then
            ignore (this.joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName)))
        let mutable handle : GDGameLayer = (box (this.joystickPads.get(layer)) :?> GDGameLayer)
        let mutable radians : float = JMath.toRadians(this.joystick(layer, true))
        let mutable distance : float = (this.joystick(layer, false) * (float (JMath.min(layer.gdObject.width, layer.gdObject.height)))) * 0.5
        let mutable x : int = (layer.gdObject.CenterX() - (handle.gdObject.width / 2)) + int (JMath.round((distance * JMath.cos(radians))))
        let mutable y : int = (layer.gdObject.CenterY() - (handle.gdObject.height / 2)) + int (JMath.round((distance * JMath.sin(radians))))
        handle.setPosition(x, y, (layer.getZP() + 1))
        handle.updateGDObject(0L)
        ()
    
    member this.pressingX(layer: GDGameLayer) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let jarr11 = JR.toArray(this.pressedPoints.keySet())
        let mutable ji11 = 0
        while jflow = 0 && (ji11 < jarr11.Length) do
            let mutable id_ : Integer = (box (jarr11.[ji11]) :?> Integer)
            ji11 <- ji11 + 1
            if this.inside(layer, (box (this.pressedPoints.get(id_)) :?> GPoint)) && this.touchPoints.containsKey(id_) then
                let mutable point : GPoint = (box (this.touchPoints.get(id_)) :?> GPoint)
                jret <- layer.sliderCoordinate(point.getX(), point.getY(), true)
                jflow <- 1
            if jflow = 200011 then jflow <- 0
        if jflow = 100011 then jflow <- 0
        if jflow = 0 then
            jret <- layer.getXP()
            jflow <- 1
        jret
    
    member this.pressedOutside(layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr12 = JR.toArray(this.pressedPoints.keySet())
        let mutable ji12 = 0
        while jflow = 0 && (ji12 < jarr12.Length) do
            let mutable id_ : Integer = (box (jarr12.[ji12]) :?> Integer)
            ji12 <- ji12 + 1
            if (this.inside(layer, (box (this.pressedPoints.get(id_)) :?> GPoint)) && this.touchPoints.containsKey(id_)) && (not (this.inside(layer, (box (this.touchPoints.get(id_)) :?> GPoint)))) then
                jret <- true
                jflow <- 1
            if jflow = 200012 then jflow <- 0
        if jflow = 100012 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.pressing(layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr13 = JR.toArray(this.pressedPoints.keySet())
        let mutable ji13 = 0
        while jflow = 0 && (ji13 < jarr13.Length) do
            let mutable id_ : Integer = (box (jarr13.[ji13]) :?> Integer)
            ji13 <- ji13 + 1
            if this.inside(layer, (box (this.pressedPoints.get(id_)) :?> GPoint)) && this.inside(layer, (box (this.touchPoints.get(id_)) :?> GPoint)) then
                jret <- true
                jflow <- 1
            if jflow = 200013 then jflow <- 0
        if jflow = 100013 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.overPointer(layer: GDGameLayer, x: int, y: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr14 = JR.toArray(this.clickEnds)
        let mutable ji14 = 0
        while jflow = 0 && (ji14 < jarr14.Length) do
            let mutable point : GPoint = (box (jarr14.[ji14]) :?> GPoint)
            ji14 <- ji14 + 1
            if this.inside(layer, point) then
                jret <- true
                jflow <- 1
            if jflow = 200014 then jflow <- 0
        if jflow = 100014 then jflow <- 0
        if jflow = 0 then
            if not (this.clickEnds.isEmpty()) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                jret <- this.hovered(layer, x, y)
                jflow <- 1
        jret
    
    member this.hovered(layer: GDGameLayer, x: int, y: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.layerVisible(layer.gdObject.gdLayerName)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let jarr15 = JR.toArray(this.touchPoints.values())
            let mutable ji15 = 0
            while jflow = 0 && (ji15 < jarr15.Length) do
                let mutable point : GPoint = (box (jarr15.[ji15]) :?> GPoint)
                ji15 <- ji15 + 1
                if this.inside(layer, point) then
                    jret <- true
                    jflow <- 1
                if jflow = 200015 then jflow <- 0
            if jflow = 100015 then jflow <- 0
            if jflow = 0 then
                if layer.hasPathOrigin() then
                    jret <- layer.pathContains(x, y)
                    jflow <- 1
                if jflow = 0 then
                    jret <- RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y)
                    jflow <- 1
        jret
    
    member this.clickedIndex(layers: BasicArrayList) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable i : int = 0
        while jflow = 0 && (i < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if (not (layer.isDestroyed())) && this.clicked(layer) then
                jret <- i
                jflow <- 1
            if jflow = 200016 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100016 then jflow <- 0
        if jflow = 0 then
            jret <- -1
            jflow <- 1
        jret
    
    member this.updateInputFocus(layer: GDGameLayer) : unit =
        if not (this.clickEnds.isEmpty()) then
            let mutable last : int = this.clickEnds.size() - 1
            let mutable focused : bool = ((layer.isVisible() && layer.sceneLayerVisible) && this.inside(layer, (box (this.clickStarts.get(last)) :?> GPoint))) && this.inside(layer, (box (this.clickEnds.get(last)) :?> GPoint))
            GDTextInputFocus.getInstance().click(layer, focused)
            if focused then
                GDTextInputFocus.getInstance().press(layer, (((box (this.clickEnds.get(last)) :?> GPoint)).getX() - layer.getXP()))
    
    static member insideChoice(layer: GDGameLayer, point: GPoint, bounds: int[], start: int) : bool =
        let mutable x : int = (point.getX() - layer.getXP()) * bounds.[0]
        let mutable y : int = (point.getY() - layer.getYP()) * bounds.[1]
        let mutable width : int = layer.gdObject.width
        let mutable height : int = layer.gdObject.height
        (((x >= (bounds.[start] * width)) && (x < ((bounds.[start] + bounds.[start + 2]) * width))) && (y >= (bounds.[start + 1] * height))) && (y < ((bounds.[start + 1] + bounds.[start + 3]) * height))
    
    member this.dialogCoordinate(layer: GDGameLayer, horizontal: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if this.clickEnds.isEmpty() then
            jret <- -1
            jflow <- 1
        if jflow = 0 then
            let mutable index : int = this.clickEnds.size() - 1
            let mutable start : GPoint = (box (this.clickStarts.get(index)) :?> GPoint)
            if (((start.getX() < layer.getXP()) || (start.getX() >= layer.getX2())) || (start.getY() < layer.getYP())) || (start.getY() >= layer.getY2()) then
                jret <- -1
                jflow <- 1
            if jflow = 0 then
                let mutable end_ : GPoint = (box (this.clickEnds.get(index)) :?> GPoint)
                jret <- (if horizontal then end_.getX() - layer.getXP() else end_.getY() - layer.getYP())
                jflow <- 1
        jret
    
    member this.titleHit(layer: GDGameLayer, bounds: int[]) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if not (this.layerVisible(layer.gdObject.gdLayerName)) then
            jret <- -1
            jflow <- 1
        if jflow = 0 then
            let mutable i : int = 0
            while jflow = 0 && (i < this.clickEnds.size()) do
                let mutable start : int = 2
                while jflow = 0 && ((start + 3) < bounds.Length) do
                    if GDInstructionState.insideChoice(layer, (box (this.clickStarts.get(i)) :?> GPoint), bounds, start) && GDInstructionState.insideChoice(layer, (box (this.clickEnds.get(i)) :?> GPoint), bounds, start) then
                        jret <- (start - 2) / 4
                        jflow <- 1
                    if jflow = 200018 then jflow <- 0
                    if jflow = 0 then start <- start + 4
                if jflow = 100018 then jflow <- 0
                if jflow = 200017 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100017 then jflow <- 0
            if jflow = 0 then
                jret <- -1
                jflow <- 1
        jret
    
    member this.choiceClicked(layer: GDGameLayer, bounds: int[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.layerVisible(layer.gdObject.gdLayerName)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable i : int = 0
            while jflow = 0 && (i < this.clickEnds.size()) do
                let mutable start : int = 2
                while jflow = 0 && ((start + 3) < bounds.Length) do
                    if GDInstructionState.insideChoice(layer, (box (this.clickStarts.get(i)) :?> GPoint), bounds, start) && GDInstructionState.insideChoice(layer, (box (this.clickEnds.get(i)) :?> GPoint), bounds, start) then
                        jret <- true
                        jflow <- 1
                    if jflow = 200020 then jflow <- 0
                    if jflow = 0 then start <- start + 4
                if jflow = 100020 then jflow <- 0
                if jflow = 200019 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100019 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    member this.hasDialogueClick() : bool =
        not (this.clickEnds.isEmpty())
    
    member this.clicked(layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable i : int = 0
        while jflow = 0 && (i < this.clickEnds.size()) do
            if this.inside(layer, (box (this.clickStarts.get(i)) :?> GPoint)) && this.inside(layer, (box (this.clickEnds.get(i)) :?> GPoint)) then
                this.clickedObject <- layer.gdObject.name
                jret <- true
                jflow <- 1
            if jflow = 200021 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100021 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.groupCoordinate(layer: GDGameLayer, pixel: int, horizontal: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable name : string = layer.gdObject.gdLayerName
        if (not (this.groupCamera)) || (not (this.followedViews.containsKey(name))) then
            jret <- pixel
            jflow <- 1
        if jflow = 0 then
            let mutable util : GDUtil = GDUtil.getInstance()
            let mutable center : int = ((if horizontal then util.SceneWindowWidth() else util.SceneWindowHeight())) / 2
            jret <- (this.projectedOrigin(name, horizontal) + center) + int (JMath.round(((float ((pixel - center))) / this.cameraZoom(name))))
            jflow <- 1
        jret
    
    member this.overNamedObjects(scene: GDSceneGlobals, game: GDGlobals, name: string, point: GPoint) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable members : ArrayList = (new ArrayList())
        this.variables.collect(scene, name, members)
        if members.isEmpty() then
            this.variables.collect(game, name, members)
        let jarr26 = JR.toArray(members)
        let mutable ji26 = 0
        while jflow = 0 && (ji26 < jarr26.Length) do
            let mutable item : GDGameLayer = (box (jarr26.[ji26]) :?> GDGameLayer)
            ji26 <- ji26 + 1
            if (item.isDestroyed() || (not (item.isVisible()))) || (not (this.layerVisible(item.gdObject.gdLayerName))) then
                jflow <- 200026
            if jflow = 0 then
                let mutable x : int = this.groupCoordinate(item, point.getX(), true)
                let mutable y : int = this.groupCoordinate(item, point.getY(), false)
                if not (JR.same(item.viewControl, GDViewControl.EMPTY)) then
                    if item.viewControl.contains((x - item.getXP()), (y - item.getYP())) then
                        jret <- true
                        jflow <- 1
                elif (((x >= item.getXP()) && (x < item.getX2())) && (y >= item.getYP())) && (y < item.getY2()) then
                    jret <- true
                    jflow <- 1
            if jflow = 200026 then jflow <- 0
        if jflow = 100026 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.usesGroupCamera(layer: string) : bool =
        this.groupCamera && this.followedViews.containsKey(layer)
    
    member this.dragCancelled(layer: GDGameLayer) : bool =
        this.cancelledDrags.contains(layer)
    
    member this.cancelDrag(layer: GDGameLayer, duration: int64, easing: string) : unit =
        let mutable jflow = 0
        let mutable origin : DragOrigin = (box (this.dragOrigins.get(layer)) :?> DragOrigin)
        if (((((JR.same(origin, null))) || (not (JR.same(origin.anyType, layer.gdObject)))) || layer.isDestroyed()) || this.dragging(layer, origin.behavior)) || this.dragReturns.containsKey(layer) then
            jflow <- 1
        if jflow = 0 then
            this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, float (origin.x), float (origin.y), easing, this.sceneTime(), JMath.max(0L, duration), false)
            this.enableBehavior(layer, origin.behavior, false)
            ignore (this.dragReturns.put(layer, origin))
            ignore (this.dragOrigins.remove(layer))
        ()
    
    member this.finishDragReturns() : unit =
        let mutable jflow = 0
        if this.dragReturns.isEmpty() then
            jflow <- 1
        if jflow = 0 then
            let mutable layers : Iterator = this.dragReturns.keySet().iterator()
            while layers.hasNext() do
                let mutable layer : GDGameLayer = (box (layers.next()) :?> GDGameLayer)
                let mutable origin : DragOrigin = (box (this.dragReturns.get(layer)) :?> DragOrigin)
                if layer.isDestroyed() || (not (JR.same(layer.gdObject, origin.anyType))) then
                    ignore (layers.remove())
                elif this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN) then
                    this.enableBehavior(layer, origin.behavior, true)
                    ignore (this.cancelledDrags.add(layer))
                    ignore (layers.remove())
    
    member this.dragging(layer: GDGameLayer, behavior: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr28 = JR.toArray(this.drags.values())
        let mutable ji28 = 0
        while jflow = 0 && (ji28 < jarr28.Length) do
            let mutable drag : Drag = (box (jarr28.[ji28]) :?> Drag)
            ji28 <- ji28 + 1
            if ((JR.same(drag.layer, layer))) && JString.equals(behavior, drag.behavior) then
                jret <- true
                jflow <- 1
            if jflow = 200028 then jflow <- 0
        if jflow = 100028 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.dropped(layer: GDGameLayer) : bool =
        this.dropped_jfield.contains(layer)
    
    member this.beginDrag(id_: int, candidates: BasicArrayList, behavior: string, originX: float, originY: float) : unit =
        let mutable jflow = 0
        if not (this.pressedPoints.containsKey(Integer.valueOf(id_))) then
            jflow <- 1
        if jflow = 0 then
            let mutable point : GPoint = (box (this.pressedPoints.get(Integer.valueOf(id_))) :?> GPoint)
            let mutable selected : int = this.pickAt(candidates, (point.getX() + int (JMath.round(originX))), (point.getY() + int (JMath.round(originY))))
            if selected < 0 then
                jflow <- 1
            if jflow = 0 then
                let mutable layer : GDGameLayer = (box (candidates.get(selected)) :?> GDGameLayer)
                if (not (this.enabled(layer, behavior))) || (not (layer.isVisible())) then
                    jflow <- 1
                if jflow = 0 then
                    if this.drags.containsKey(Integer.valueOf(id_)) && (((box (this.drags.get(Integer.valueOf(id_))) :?> Drag)).layer.getZP() > layer.getZP()) then
                        jflow <- 1
                    if jflow = 0 then
                        let jarr29 = JR.toArray(this.drags.values())
                        let mutable ji29 = 0
                        while jflow = 0 && (ji29 < jarr29.Length) do
                            let mutable active : Drag = (box (jarr29.[ji29]) :?> Drag)
                            ji29 <- ji29 + 1
                            if (JR.same(active.layer, layer)) then
                                jflow <- 1
                            if jflow = 200029 then jflow <- 0
                        if jflow = 100029 then jflow <- 0
                        if jflow = 0 then
                            ignore (this.dragOrigins.put(layer, (new DragOrigin(layer, behavior))))
                            ignore (this.drags.put(Integer.valueOf(id_), (new Drag(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)))))
        ()
    
    member this.startTouch(id_: int, point: GPoint) : unit =
        this.relativePointer.pressed(id_, point)
        ignore (this.drags.remove(Integer.valueOf(id_)))
        this.pressedButton <- GDPointer.getInstance().latestButton()
        if this.pressedButton = 1 then
            this.controlInput(id_, point, true, false)
        this.pressNumber_jfield <- this.pressNumber_jfield + 1L
        this.touchStarted <- true
        if this.pressedButton = 1 then
            this.swipe.begin_(id_, point, this.sceneMillis)
            this.objectSwipe.begin_(id_, point, this.sceneMillis)
        ignore (this.touchStarts.add(Integer.valueOf(id_)))
        ignore (this.pressedPoints.put(Integer.valueOf(id_), point))
        ignore (this.touchPoints.put(Integer.valueOf(id_), point))
        ()
    
    member this.moveTouch(id_: int, point: GPoint, ended: bool) : unit =
        this.controlInput(id_, point, false, ended)
        this.swipe.move(id_, point, ended, this.sceneMillis, this.frameIndex_jfield)
        this.objectSwipe.move(id_, point, ended, this.sceneMillis, this.frameIndex_jfield)
        if this.drags.containsKey(Integer.valueOf(id_)) then
            let mutable drag : Drag = (box (this.drags.get(Integer.valueOf(id_))) :?> Drag)
            if (not (drag.layer.isDestroyed())) && this.enabled(drag.layer, drag.behavior) then
                let mutable previous : GPoint = (box (this.touchPoints.getOrDefault(Integer.valueOf(id_), point)) :?> GPoint)
                if ((not (ended)) || (previous.getX() <> point.getX())) || (previous.getY() <> point.getY()) then
                    drag.layer.setPosition((this.groupCoordinate(drag.layer, point.getX(), true) - drag.offsetX), (this.groupCoordinate(drag.layer, point.getY(), false) - drag.offsetY), drag.layer.getZP())
                    drag.layer.updateGDObject(0L)
                if ended then
                    ignore (this.dropped_jfield.add(drag.layer))
            else
                ignore (this.drags.remove(Integer.valueOf(id_)))
            if ended then
                ignore (this.drags.remove(Integer.valueOf(id_)))
        this.relativePointer.moved(id_, point, ended)
        if ended then
            ignore (this.touchEnds.add(Integer.valueOf(id_)))
            if this.pressedPoints.containsKey(Integer.valueOf(id_)) then
                ignore (this.clickStarts.add((box (this.pressedPoints.remove(Integer.valueOf(id_))) :?> GPoint)))
                ignore (this.clickEnds.add(point))
            ignore (this.touchPoints.remove(Integer.valueOf(id_)))
        elif this.touchPoints.containsKey(Integer.valueOf(id_)) then
            ignore (this.touchPoints.put(Integer.valueOf(id_), point))
    
    member this.updateButton(layer: GDGameLayer, type_: string, asset: string, idle: string, focused: string, pressed: string, easeIn: string, easeOut: string, fadeIn: int64, fadeOut: int64, thickness: int, outline: string, x: int, y: int) : unit =
        let mutable jflow = 0
        if (not (layer.sceneLayerVisible)) || layer.isDestroyed() then
            jflow <- 1
        if jflow = 0 then
            if (((not (JR.same(layer.bitmapText, GDBitmapText.EMPTY))) && (layer.bitmapText.width() > 0)) && (layer.bitmapText.height() > 0)) && ((((layer.gdObject.width <> layer.bitmapText.width()) || (layer.gdObject.height <> layer.bitmapText.height())) || (layer.getWidth() <> layer.bitmapText.width())) || (layer.getHeight() <> layer.bitmapText.height())) then
                layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height())
            let mutable down : bool = this.pressing(layer)
            let mutable over : bool = (not (this.pressedOutside(layer))) && this.hovered(layer, x, y)
            let mutable active : bool = down || over
            if not (JR.same(layer.bitmapText, GDBitmapText.EMPTY)) then
                let mutable effect : string = (if down then pressed else (if over then focused else idle))
                if JString.endsWith(type_, "ButtonObjectEffects") then
                    layer.bitmapText.buttonOutline((if JString.isEmpty(effect) then 0 else thickness), outline)
                elif JString.endsWith(type_, "ButtonColorTintTween") && (not (JString.isEmpty(effect))) then
                    layer.bitmapText.setTint(GDRichText.rgb(effect))
                jflow <- 1
            if jflow = 0 then
                if (JR.same(layer.buttonEffect, GDButtonEffect.EMPTY)) then
                    layer.buttonEffect <- (new GDButtonEffect(type_, asset, thickness, outline))
                layer.buttonEffect.update(layer, (if down then "Pressed" else (if over then "Focused" else "Idle")), (if down then pressed else (if over then focused else idle)), this.sceneTime(), (if active then easeIn else easeOut), (if active then fadeIn else fadeOut))
        ()
    
    member this.spawner(layer: GDGameLayer) : GDObjectSpawner =
        if not (this.spawners.containsKey(layer)) then
            ignore (this.spawners.put(layer, (new GDObjectSpawner())))
        (box (this.spawners.get(layer)) :?> GDObjectSpawner)
    
    member this.stepLinkedPaths(layers: BasicArrayList, behavior: string, elapsed: int64, acceleration: float, maximum: float, rotate: bool, rotationSpeed: float, offset: float) : unit =
        let mutable i : int = 0
        while i < layers.size() do
            let mutable actor : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if actor.isDestroyed() then
                ignore (this.linkMotion.remove(actor))
            elif this.linkMotion.containsKey(actor) && this.enabled(actor, behavior) then
                ((box (this.linkMotion.get(actor)) :?> GDLinkedGrid_Motion)).step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            i <- i + 1
    
    member this.stepTurrets(layers: BasicArrayList, name: string, elapsed: int64) : unit =
        let mutable i : int = 0
        while i < layers.size() do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if (not (layer.isDestroyed())) && this.enabled(layer, name) then
                layer.gdObject.turret(name).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed))
            i <- i + 1
    
    member this.updateAbilities(layer: GDGameLayer) : unit =
        let mutable jflow = 0
        layer.abilities.begin_(this.sceneTime())
        if (layer.isDestroyed() || (not (layer.sceneLayerVisible))) || (not (layer.isVisible())) then
            jflow <- 1
        if jflow = 0 then
            if layer.abilities.keys() then
                let mutable index : int = 0
                while index < layer.abilities.count() do
                    let mutable key : string = layer.abilities.key(index)
                    if not (JString.isEmpty(key)) then
                        layer.abilities.input(index, this.held(key), this.justPressed(key))
                    index <- index + 1
            let mutable index : int = 0
            while index < this.clickStarts.size() do
                let mutable down : GPoint = (box (this.clickStarts.get(index)) :?> GPoint)
                let mutable up : GPoint = (box (this.clickEnds.get(index)) :?> GPoint)
                layer.abilities.click((down.getX() - layer.getXP()), (down.getY() - layer.getYP()), (up.getX() - layer.getXP()), (up.getY() - layer.getYP()))
                index <- index + 1
    
    member this.updateScroll(layer: GDGameLayer) : unit =
        let mutable jflow = 0
        if (not (layer.sceneLayerVisible)) || layer.isDestroyed() then
            layer.scrollView.end_()
            jflow <- 1
        if jflow = 0 then
            let mutable x : int = layer.getXP()
            let mutable y : int = layer.getYP()
            let jarr34 = JR.toArray(this.pressedPoints.keySet())
            let mutable ji34 = 0
            while ji34 < jarr34.Length do
                let mutable id_ : int = JR.unbox<int>(jarr34.[ji34])
                ji34 <- ji34 + 1
                let mutable start : GPoint = (box (this.pressedPoints.get(Integer.valueOf(id_))) :?> GPoint)
                if this.touchPoints.containsKey(Integer.valueOf(id_)) then
                    layer.scrollView.drag(id_, (start.getX() - x), (start.getY() - y), (((box (this.touchPoints.get(Integer.valueOf(id_))) :?> GPoint)).getY() - y), false)
            let mutable i : int = 0
            while i < this.clickStarts.size() do
                let mutable start : GPoint = (box (this.clickStarts.get(i)) :?> GPoint)
                layer.scrollView.drag(0, (start.getX() - x), (start.getY() - y), (((box (this.clickEnds.get(i)) :?> GPoint)).getY() - y), true)
                i <- i + 1
            if this.pressedPoints.isEmpty() then
                layer.scrollView.end_()
    
    member this.pinching() : bool =
        this.touchPoints.size() = 2
    
    member this.pinchCenter(horizontal: bool, layer: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if not (this.pinching()) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable sum : float = 0.0
            let jarr36 = JR.toArray(this.touchPoints.values())
            let mutable ji36 = 0
            while ji36 < jarr36.Length do
                let mutable point : GPoint = (box (jarr36.[ji36]) :?> GPoint)
                ji36 <- ji36 + 1
                sum <- sum + (float ((if horizontal then point.getX() else point.getY())))
            jret <- (sum / (2.0)) + (float (((if horizontal then this.cameraLeft(layer) else this.cameraTop(layer)))))
            jflow <- 1
        jret
    
    member this.startedTouches() : int =
        this.touchStarts.size()
    
    member this.hasPointer(id_: int) : bool =
        this.touchPoints.containsKey(Integer.valueOf(id_))
    
    member this.startedId(index: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if (index < 0) || (index >= this.touchStarts.size()) then
            jret <- -1
            jflow <- 1
        if jflow = 0 then
            jret <- ((box (this.touchStarts.get(index)) :?> Integer)).intValue()
            jflow <- 1
        jret
    
    member this.hasTouchEnded() : bool =
        not (this.touchEnds.isEmpty())
    
    member this.ended(id_: int) : bool =
        this.touchEnds.contains(Integer.valueOf(id_))
    
    member this.touchCoordinate(id_: int, horizontal: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if not (this.touchPoints.containsKey(Integer.valueOf(id_))) then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            let mutable point : GPoint = (box (this.touchPoints.get(Integer.valueOf(id_))) :?> GPoint)
            jret <- (if horizontal then point.getX() else point.getY())
            jflow <- 1
        jret
    
    member this.draggingControl(layer: GDGameLayer) : bool =
        this.controlPointers.containsValue(layer)
    
    member this.hasViewControl(layer: GDGameLayer) : bool =
        this.viewControls.contains(layer)
    
    member this.addViewControl(layer: GDGameLayer) : unit =
        if not (this.viewControls.contains(layer)) then
            ignore (this.viewControls.add(layer))
    
    member this.controlInput(id_: int, point: GPoint, press: bool, ended: bool) : unit =
        let mutable jflow = 0
        if press then
            ignore (this.controlPointers.remove(Integer.valueOf(id_)))
            let jarr37 = JR.toArray(this.viewControls)
            let mutable ji37 = 0
            while jflow = 0 && (ji37 < jarr37.Length) do
                let mutable control : GDGameLayer = (box (jarr37.[ji37]) :?> GDGameLayer)
                ji37 <- ji37 + 1
                if ((control.isVisible() && (not (control.isDestroyed()))) && this.layerVisible(control.gdObject.gdLayerName)) && control.viewControl.contains((point.getX() - control.getXP()), (point.getY() - control.getYP())) then
                    ignore (this.controlPointers.put(Integer.valueOf(id_), control))
                    jflow <- 100037
                if jflow = 200037 then jflow <- 0
            if jflow = 100037 then jflow <- 0
        if jflow = 0 then
            if this.controlPointers.containsKey(Integer.valueOf(id_)) then
                let mutable control : GDGameLayer = (box (this.controlPointers.get(Integer.valueOf(id_))) :?> GDGameLayer)
                ignore (control.viewControl.input((point.getX() - control.getXP()), press))
                ignore (this.sliderValues.put(control, Double.valueOf(control.viewControl.value())))
                if ended then
                    ignore (this.controlPointers.remove(Integer.valueOf(id_)))
    
    member this.addStrokeSurface(layer: GDGameLayer, width: int, height: int, background: int, color: int) : unit =
        let mutable jflow = 0
        if (width <= 0) || (height <= 0) then
            jflow <- 1
        if jflow = 0 then
            layer.strokeSurface <- (new GDStrokeSurface(width, height))
            layer.strokeSurface.setColor(color)
            this.strokeBackground <- 0xff000000 ||| background
            if not (this.strokeLayers.contains(layer)) then
                ignore (this.strokeLayers.add(layer))
    
    member this.renderStroke(source: GDGameLayer, target: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (source.strokeSurface.width() = 0) || ((JR.same(source, target))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable copy : GDStrokeSurface = source.strokeSurface.snapshot()
            target.strokeSurface <- copy
            target.gdObject.setX((source.getXP() + source.strokeSurface.left()))
            target.gdObject.setY((source.getYP() + source.strokeSurface.top()))
            target.gdObject.updateSize(copy.width(), copy.height())
            target.updateSize()
            target.updatePosition()
            ignore (this.strokeLayers.remove(target))
            ignore (this.strokeLayers.add(target))
            jret <- true
            jflow <- 1
        jret
    
    member this.forgetStroke(layer: GDGameLayer) : unit =
        if not (JR.same(layer.strokeSurface, GDStrokeSurface.EMPTY)) then
            ignore (this.strokeLayers.remove(layer))
    
    member this.strokePixel(x: int, y: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable color : int = this.strokeBackground
        let mutable depth : int = Integer.MIN_VALUE
        let mutable i : int = this.strokeLayers.size() - 1
        while jflow = 0 && (i >= 0) do
            let mutable layer : GDGameLayer = (box (this.strokeLayers.get(i)) :?> GDGameLayer)
            if layer.isDestroyed() || ((JR.same(layer.strokeSurface, GDStrokeSurface.EMPTY))) then
                ignore (this.strokeLayers.remove(i))
                jflow <- 200038
            if jflow = 0 then
                if ((not (layer.isVisible())) || (not (this.layerVisible(layer.gdObject.gdLayerName)))) || (layer.getZP() <= depth) then
                    jflow <- 200038
                if jflow = 0 then
                    let mutable sample : int = layer.strokeSurface.pixel((x - layer.getXP()), (y - layer.getYP()))
                    if (int (uint32 (sample) >>> 24)) <> 0 then
                        color <- sample
                        depth <- layer.getZP()
            if jflow = 200038 then jflow <- 0
            if jflow = 0 then i <- i - 1
        if jflow = 100038 then jflow <- 0
        if jflow = 0 then
            jret <- color
            jflow <- 1
        jret
    
    member this.channel(function_: string, x: int, y: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if not (this.strokeLayers.isEmpty()) then
            let mutable component_ : int = (if JString.endsWith(function_, "Alpha") then 24 else (if JString.endsWith(function_, "Red") then 16 else (if JString.endsWith(function_, "Green") then 8 else 0)))
            jret <- (int (uint32 (this.strokePixel(x, y)) >>> component_)) &&& 255
            jflow <- 1
        if jflow = 0 then
            if this.displayImageUnavailable then
                jret <- 0
                jflow <- 1
            if jflow = 0 then
                if ((not (this.sampled)) || (this.sampledX <> x)) || (this.sampledY <> y) then
                    let mutable frame : obj = null
                    try
                        let mutable device : obj = JClass.getMethod(JClass.forName("org.microemu.device.DeviceFactory"), "getDevice").invoke(null)
                        let mutable display : obj = JClass.getMethod(JR.getClass(device), "getDeviceDisplay").invoke(device)
                        frame <- JClass.getMethod(JR.getClass(display), "getDisplayImage").invoke(display)
                    with jex ->
                        match JR.throwable(jex) with
                        | :? JClassNotFoundException as unavailable ->
                            this.displayImageUnavailable <- true
                            jret <- 0
                            jflow <- 1
                        | :? JNoSuchMethodException as unavailable ->
                            this.displayImageUnavailable <- true
                            jret <- 0
                            jflow <- 1
                        | _ -> reraise ()
                    if jflow = 0 then
                        let mutable image : obj = JClass.getField(JR.getClass(frame), "image").get(frame)
                        let mutable data : obj = JClass.getMethod(JR.getClass(image), "getImageData").invoke(image)
                        let mutable type_ : string = JR.getClass(data)
                        if (((x < 0) || (y < 0)) || (x >= JClass.getField(type_, "width").getInt(data))) || (y >= JClass.getField(type_, "height").getInt(data)) then
                            jret <- 0
                            jflow <- 1
                        if jflow = 0 then
                            let mutable pixel : int = ((box (JClass.getMethod(type_, "getPixel", Integer.TYPE, Integer.TYPE).invoke(data, Integer.valueOf(x), Integer.valueOf(y))) :?> Integer)).intValue()
                            let mutable palette : obj = JClass.getField(type_, "palette").get(data)
                            let mutable rgb : obj = JClass.getMethod(JR.getClass(palette), "getRGB", Integer.TYPE).invoke(palette, Integer.valueOf(pixel))
                            let mutable alpha : int = ((box (JClass.getMethod(type_, "getAlpha", Integer.TYPE, Integer.TYPE).invoke(data, Integer.valueOf(x), Integer.valueOf(y))) :?> Integer)).intValue()
                            this.sampledColor <- (((alpha <<< 24) ||| (JClass.getField(JR.getClass(rgb), "red").getInt(rgb) <<< 16)) ||| (JClass.getField(JR.getClass(rgb), "green").getInt(rgb) <<< 8)) ||| JClass.getField(JR.getClass(rgb), "blue").getInt(rgb)
                            this.sampledX <- x
                            this.sampledY <- y
                            this.sampled <- true
                if jflow = 0 then
                    let mutable shift : int = (if JString.endsWith(function_, "Alpha") then 24 else (if JString.endsWith(function_, "Red") then 16 else (if JString.endsWith(function_, "Green") then 8 else 0)))
                    jret <- (int (uint32 (this.sampledColor) >>> shift)) &&& 255
                    jflow <- 1
        jret
    
    member this.addFieldPath(layer: GDGameLayer, width: float, height: float, minimumLength: float) : unit =
        ignore (this.fieldPaths.put(layer, (new GDFieldPath(width, height, minimumLength))))
        ()
    
    member this.noise2d(generator: string, x: float, y: float) : float =
        let mutable frequency : float = ((box (this.noiseFrequencies.getOrDefault(generator, Double.valueOf(1.0))) :?> Double)).doubleValue()
        let mutable persistence : float = ((box (this.noisePersistence.getOrDefault(generator, Double.valueOf(0.5))) :?> Double)).doubleValue()
        let mutable lacunarity : float = ((box (this.noiseLacunarity.getOrDefault(generator, Double.valueOf(2.0))) :?> Double)).doubleValue()
        let mutable octaves : int = ((box (this.noiseOctaves.getOrDefault(generator, Integer.valueOf(1))) :?> Integer)).intValue()
        let mutable amplitude : float = 1.0
        let mutable weights : float = 0.0
        let mutable total : float = 0.0
        let mutable i : int = 0
        while i < octaves do
            total <- total + (amplitude * this.noise.value((x * frequency), (y * frequency)))
            weights <- weights + JMath.abs(amplitude)
            amplitude <- amplitude * persistence
            frequency <- frequency * lacunarity
            i <- i + 1
        (if weights = (0.0) then 0.0 else total / weights)
    
    member this.setViewRay(x: float, y: float, z: float, dx: float, dy: float, dz: float) : unit =
        let mutable length : float = JMath.sqrt((((dx * dx) + (dy * dy)) + (dz * dz)))
        if (not ((length > (0.0)))) || (not (Double.isFinite(length))) then
            raise ((new JIllegalArgumentException("Invalid view direction")))
        this.rayX <- x
        this.rayY <- y
        this.rayZ <- z
        this.rayDX <- dx / length
        this.rayDY <- dy / length
        this.rayDZ <- dz / length
        this.hasViewRay <- true
    
    member this.listenForOrientation(enabled: bool) : unit =
        this.orientationListening <- enabled
        if not (enabled) then
            this.orientationAvailable <- false
            this.orientationFromDevice <- false
            this.alpha <- 0.0
            this.beta <- 0.0
            this.gamma <- 0.0
    
    member this.orientationActive() : bool =
        this.orientationListening && this.orientationAvailable
    
    member this.orientationSample(heading: float, pitch: float, roll: float) : unit =
        let mutable jflow = 0
        if (((not (this.orientationListening)) || (not (Double.isFinite(heading)))) || (not (Double.isFinite(pitch)))) || (not (Double.isFinite(roll))) then
            jflow <- 1
        if jflow = 0 then
            this.orientationFromDevice <- true
            this.alpha <- ((heading % (360.0)) + (360.0)) % (360.0)
            this.beta <- pitch
            this.gamma <- roll
            this.orientationAvailable <- true
    
    member this.keyboardOrientation(elapsed: int64) : unit =
        let mutable jflow = 0
        if (not (this.orientationListening)) || this.orientationFromDevice then
            jflow <- 1
        if jflow = 0 then
            let mutable spin : int = ((if this.held("E") then 1 else 0)) - ((if this.held("Q") then 1 else 0))
            let mutable roll : int = ((if this.held("Right") then 1 else 0)) - ((if this.held("Left") then 1 else 0))
            let mutable pitch : int = ((if this.held("Down") then 1 else 0)) - ((if this.held("Up") then 1 else 0))
            if ((spin <> 0) || (roll <> 0)) || (pitch <> 0) then
                this.orientationAvailable <- true
            this.alpha <- ((this.alpha + (360.0)) + ((float ((int64 (spin)) * JMath.min(100L, elapsed))) * 0.12)) % (360.0)
            this.beta <- float (20 * pitch)
            this.gamma <- float (20 * roll)
    
    member this.orientationAlpha() : float =
        this.alpha
    
    member this.orientationBeta() : float =
        this.beta
    
    member this.orientationGamma() : float =
        this.gamma
    
    member this.objectTimer(layer: GDGameLayer, name: string) : ObjectTimer =
        if not (this.objectTimers.containsKey(layer.gdObject)) then
            ignore (this.objectTimers.put(layer.gdObject, (new HashMap())))
        let mutable clocks : HashMap = (box (this.objectTimers.get(layer.gdObject)) :?> HashMap)
        if not (clocks.containsKey(name)) then
            ignore (clocks.put(name, (new ObjectTimer(this.sceneMillis))))
        (box (clocks.get(name)) :?> ObjectTimer)
    
    member this.resetObjectTimer(layer: GDGameLayer, name: string) : unit =
        let mutable clock : ObjectTimer = this.objectTimer(layer, name)
        clock.start <- this.sceneMillis
        if clock.pausedAt >= (0L) then
            clock.pausedAt <- clock.start
    
    member this.pauseObjectTimer(layer: GDGameLayer, name: string, paused: bool) : unit =
        let mutable clock : ObjectTimer = this.objectTimer(layer, name)
        if paused && (clock.pausedAt < (0L)) then
            clock.pausedAt <- this.sceneMillis
        elif (not (paused)) && (clock.pausedAt >= (0L)) then
            clock.start <- clock.start + (this.sceneMillis - clock.pausedAt)
            clock.pausedAt <- int64 (-1)
    
    member this.hasObjectTimer(layer: GDGameLayer, name: string) : bool =
        this.objectTimers.containsKey(layer.gdObject) && ((box (this.objectTimers.get(layer.gdObject)) :?> HashMap)).containsKey(name)
    
    member this.objectTimerPaused(layer: GDGameLayer, name: string) : bool =
        this.hasObjectTimer(layer, name) && (((box (((box (this.objectTimers.get(layer.gdObject)) :?> HashMap)).get(name)) :?> ObjectTimer)).pausedAt >= (0L))
    
    member this.objectTimerReached(layer: GDGameLayer, name: string, seconds: float) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.hasObjectTimer(layer, name)) then
            this.resetObjectTimer(layer, name)
            jret <- false
            jflow <- 1
        if jflow = 0 then
            jret <- this.objectSeconds(layer, name) >= seconds
            jflow <- 1
        jret
    
    member this.readObjectTimer(layer: GDGameLayer, name: string) : float =
        (if this.hasObjectTimer(layer, name) then this.objectSeconds(layer, name) else 0.0)
    
    member this.removeObjectTimer(layer: GDGameLayer, name: string) : unit =
        if this.objectTimers.containsKey(layer.gdObject) then
            ignore (((box (this.objectTimers.get(layer.gdObject)) :?> HashMap)).remove(name))
    
    member this.objectSeconds(layer: GDGameLayer, name: string) : float =
        (float (this.objectTimer(layer, name).elapsed(this.sceneMillis))) * 0.001
    
    member this.sceneTime() : int64 =
        this.sceneMillis
    
    member this.cursorMoving(x: int, y: int) : bool =
        if this.cursorSampleFrame <> this.frameIndex_jfield then
            this.cursorSampleFrame <- this.frameIndex_jfield
            this.movedCursor <- (this.cursorX <> x) || (this.cursorY <> y)
            this.cursorX <- x
            this.cursorY <- y
            if this.movedCursor then
                this.lastCursorMotion <- this.sceneMillis
        this.movedCursor
    
    member this.cursorStill(x: int, y: int, seconds: float) : bool =
        (not (this.cursorMoving(x, y))) && ((float (this.sceneMillis - this.lastCursorMotion)) >= (seconds * (1000.0)))
    
    member this.afterSeconds(seconds: float, action: Runnable) : unit =
        ignore (this.deferred.add((new DeferredCall((this.sceneMillis + JMath.max(0L, JMath.round((seconds * (1000.0))))), action))))
        ()
    
    member this.afterSeconds(seconds: float, action: GDNode) : unit =
        this.afterSeconds(seconds, (new GDInstructionState_jAnon1(this, action)))
        ()
    
    member this.resumeDueCalls() : unit =
        let mutable jflow = 0
        let mutable ready : ArrayList = null
        lock (this) (fun () ->
            if this.deferred.isEmpty() then
                jflow <- 1
            if jflow = 0 then
                ready <- (new ArrayList())
                let mutable i : int = 0
                while i < this.deferred.size() do
                    if ((box (this.deferred.get(i)) :?> DeferredCall)).due <= this.sceneMillis then
                        ignore (ready.add((box (this.deferred.remove(i)) :?> DeferredCall)))
                    else
                        i <- i + 1)
        if jflow = 0 then
            let jarr41 = JR.toArray(ready)
            let mutable ji41 = 0
            while ji41 < jarr41.Length do
                let mutable call : DeferredCall = (box (jarr41.[ji41]) :?> DeferredCall)
                ji41 <- ji41 + 1
                call.action.run()
    
    member this.removeTimer(timer: string) : unit =
        ignore (this.timerStarts.remove(timer))
        ignore (this.pausedTimers.remove(timer))
        ()
    
    member this.timerPaused(timer: string) : bool =
        this.pausedTimers.containsKey(timer)
    
    member this.pauseTimer(timer: string, paused: bool) : unit =
        if paused then
            ignore (this.pausedTimers.putIfAbsent(timer, Long.valueOf(this.sceneMillis)))
        elif this.pausedTimers.containsKey(timer) then
            let mutable duration : int64 = this.sceneMillis - ((box (this.pausedTimers.remove(timer)) :?> Long)).longValue()
            ignore (this.timerStarts.put(timer, Long.valueOf((((box (this.timerStarts.getOrDefault(timer, Long.valueOf(0L))) :?> Long)).longValue() + duration))))
    
    member this.resetTimer(timer: string) : unit =
        ignore (this.pausedTimers.remove(timer))
        ignore (this.timerStarts.put(timer, Long.valueOf(this.sceneMillis)))
        ()
    
    member this.repeatEvery(timer: string, interval: float) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        ignore (this.timerStarts.putIfAbsent(timer, Long.valueOf(this.sceneMillis)))
        if this.timerSeconds(timer) < interval then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.resetTimer(timer)
            jret <- true
            jflow <- 1
        jret
    
    member this.timerSeconds(timer: string) : float =
        (float ((((box (this.pausedTimers.getOrDefault(timer, Long.valueOf(this.sceneMillis))) :?> Long)).longValue() - ((box (this.timerStarts.getOrDefault(timer, Long.valueOf(0L))) :?> Long)).longValue()))) * 0.001
    
    member this.recordFrame(now: int64) : unit =
        if (not (this.frameTimes.isEmpty())) && (now < ((box (this.frameTimes.getLast()) :?> Long)).longValue()) then
            this.frameTimes.clear()
        let mutable duration : int64 = (if this.frameTimes.isEmpty() then 0L else now - ((box (this.frameTimes.getFirst()) :?> Long)).longValue())
        if duration > (0L) then
            this.framesPerSecond <- ((float (this.frameTimes.size())) * 1000.0) / (float (duration))
        while (not (this.frameTimes.isEmpty())) && (((box (this.frameTimes.getFirst()) :?> Long)).longValue() < (now - (1000L))) do
            ignore (this.frameTimes.removeFirst())
        this.frameTimes.addLast(Long.valueOf(now))
        ()
    
    member this.frameRate() : float =
        this.framesPerSecond
    
    member this.showFrameRate(labels: BasicArrayList, prefix: string, decimals: int) : unit =
        let mutable factor : float = JMath.pow(10.0, float (JMath.max(0, decimals)))
        let mutable rounded : float = (float (JMath.round((this.framesPerSecond * factor)))) / factor
        let mutable value : string = (if decimals <= 0 then Long.toString_jstatic(JR.d2l(float (rounded))) else Double.toString_jstatic(rounded))
        if (decimals > 0) && (JString.indexOf(value, int ('.')) >= 0) then
            while ((JString.length(value) - JString.indexOf(value, int ('.'))) - 1) < decimals do
                value <- JR.nn(value) + JR.nn("0")
        let mutable text : string = JR.nn(prefix) + JR.nn(value)
        let mutable i : int = 0
        while i < labels.size() do
            let mutable label : GDGameLayer = (box (labels.get(i)) :?> GDGameLayer)
            if not (JString.equals(text, label.Text())) then
                label.setText(text)
            i <- i + 1
    
    member this.frameIndex() : int64 =
        this.frameIndex_jfield
    
    member this.beginFrame(elapsed: int64) : int64 =
        this.beginFrame(elapsed, 0)
    
    member this.beginFrame(elapsed: int64, minimumFPS: int) : int64 =
        this.frameIndex_jfield <- this.frameIndex_jfield + 1L
        this.dialogueDelta <- (float (JMath.max(0L, JMath.min(elapsed, 100L)))) / 1000.0
        let jarr45 = JR.toArray(this.viewControls)
        let mutable ji45 = 0
        while ji45 < jarr45.Length do
            let mutable control : GDGameLayer = (box (jarr45.[ji45]) :?> GDGameLayer)
            ji45 <- ji45 + 1
            control.viewControl.beginFrame()
        this.sampled <- false
        ignore (this.layerDeltas.clear())
        let mutable bounded : float = (if minimumFPS > 0 then JMath.min(float (elapsed), (1000.0 / (float (minimumFPS)))) else float (elapsed))
        let mutable scaled : float = (bounded * this.timeScale) + this.sceneRemainder
        let mutable delta : int64 = JR.d2l(float (scaled))
        this.sceneRemainder <- scaled - (float (delta))
        this.sceneMillis <- this.sceneMillis + delta
        this.vibration.advance(elapsed)
        ignore (GDInstructionState.orientationSource.update(this, this.orientationListening))
        this.keyboardOrientation(elapsed)
        delta
    
    member this.layerDelta(layer: string, elapsed: int64) : int64 =
        let mutable jflow = 0
        let mutable jret : int64 = Unchecked.defaultof<int64>
        if not (this.layerTimeScale.containsKey(layer)) then
            jret <- elapsed
            jflow <- 1
        if jflow = 0 then
            if not (this.layerDeltas.containsKey(layer)) then
                let mutable scaled : float = ((float (elapsed)) * ((box (this.layerTimeScale.get(layer)) :?> Double)).doubleValue()) + ((box (this.layerRemainders.getOrDefault(layer, Double.valueOf(0.0))) :?> Double)).doubleValue()
                let mutable delta : int64 = JR.d2l(float (scaled))
                ignore (this.layerRemainders.put(layer, Double.valueOf((scaled - (float (delta))))))
                ignore (this.layerDeltas.put(layer, Long.valueOf(delta)))
            jret <- ((box (this.layerDeltas.get(layer)) :?> Long)).longValue()
            jflow <- 1
        jret
    
    member this.open_() : unit =
        GDPointer.getInstance().watchButtons()
        this.sceneStarted <- not (this.opened)
        this.resumed <- this.opened
        this.opened <- true
    
    member this.flash(layer: GDGameLayer, behavior: string, kind: string, period: float) : GDFlash =
        if not (this.flashes.containsKey(layer)) then
            ignore (this.flashes.put(layer, (new HashMap())))
        let mutable group : HashMap = (box (this.flashes.get(layer)) :?> HashMap)
        if not (group.containsKey(behavior)) then
            ignore (group.put(behavior, (new GDFlash(kind, period))))
        (box (group.get(behavior)) :?> GDFlash)
    
    member this.updateFlash(layer: GDGameLayer, behavior: string, kind: string, period: float, delta: int64) : unit =
        this.flash(layer, behavior, kind, period).step(layer, this, delta)
        ()
    
    member this.childKeys(scene: GDSceneGlobals, path: string) : string[] =
        this.variables.childKeys(scene, path)
    
    member this.bindNestedChild(scene: GDSceneGlobals, path: string, key: string, keyVariable: string, valueVariable: string) : bool =
        this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable)
    
    member this.structureKeys(structure: obj, declared: string[]) : string[] =
        this.variables.structureKeys(structure, declared)
    
    member this.childCount(scene: GDSceneGlobals, name: string) : int =
        this.variables.count(scene, name)
    
    member this.bindArrayChild(scene: GDSceneGlobals, name: string, index: int, keyVariable: string, valueVariable: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable children : obj = this.variables.get(scene, name)
        let mutable key : string = Integer.toString_jstatic(index)
        if not (this.variables.has(children, key)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if not (JString.isEmpty(keyVariable)) then
                this.variables.set(scene, keyVariable, Integer.valueOf(index))
            if not (JString.isEmpty(valueVariable)) then
                this.variables.set(scene, valueVariable, this.variables.get(children, key))
            jret <- true
            jflow <- 1
        jret
    
    member this.bindChild(scene: GDSceneGlobals, structure: obj, key: string, keyVariable: string, valueVariable: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.variables.has(structure, key)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.variables.set(scene, keyVariable, key)
            this.variables.set(scene, valueVariable, this.variables.get(structure, key))
            jret <- true
            jflow <- 1
        jret
    
    member this.hasPhysics() : bool =
        not (this.worlds.isEmpty())
    
    member this.jointConnector(marker: GDGameLayer) : GDJointConnector =
        if not (this.jointConnectors.containsKey(marker)) then
            ignore (this.jointConnectors.put(marker, (new GDJointConnector())))
        (box (this.jointConnectors.get(marker)) :?> GDJointConnector)
    
    member this.placeExternalLayout(scene: GDSceneGlobals, game: GDGlobals, layout: GDNode, x: string, y: string) : unit =
        let mutable priorX : int = this.externalX
        let mutable priorY : int = this.externalY
        try
            this.externalX <- int (JMath.round(this.readDecimal(scene, game, x)))
            this.externalY <- int (JMath.round(this.readDecimal(scene, game, y)))
            ignore (layout.process_())
        finally
            this.externalX <- priorX
            this.externalY <- priorY
    
    member this.offsetExternalObject(anyType: GDObject) : unit =
        anyType.setX((anyType.X() + this.externalX))
        anyType.setY((anyType.Y() + this.externalY))
        ()
    
    member this.physics() : GDPhysicsWorld =
        if this.worlds.isEmpty() then
            ignore (this.worlds.add((new GDPhysicsWorld())))
        (box (this.worlds.get(0)) :?> GDPhysicsWorld)
    
    member this.physicsCoordinate(layer: GDGameLayer, point: GPoint, horizontal: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable pixel : int = (if horizontal then point.getX() else point.getY())
        let mutable origin : int = (if horizontal then layer.viewOriginX else layer.viewOriginY)
        if layer.viewZoom = 1.0 then
            jret <- float (origin + pixel)
            jflow <- 1
        if jflow = 0 then
            let mutable util : GDUtil = GDUtil.getInstance()
            let mutable center : float = (float (((if horizontal then util.SceneWindowWidth() else util.SceneWindowHeight())))) * 0.5
            jret <- ((float (origin)) + center) + (((float (pixel)) - center) / layer.viewZoom)
            jflow <- 1
        jret
    
    member this.physicsPress(layer: GDGameLayer) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let jarr46 = JR.toArray(this.touchStarts)
        let mutable ji46 = 0
        while jflow = 0 && (ji46 < jarr46.Length) do
            let mutable id_ : Integer = (box (jarr46.[ji46]) :?> Integer)
            ji46 <- ji46 + 1
            if not (this.touchPoints.containsKey(id_)) then
                jflow <- 200046
            if jflow = 0 then
                let mutable start : GPoint = (box (this.pressedPoints.get(id_)) :?> GPoint)
                let mutable x : int = int (JMath.round(this.physicsCoordinate(layer, start, true)))
                let mutable y : int = int (JMath.round(this.physicsCoordinate(layer, start, false)))
                if this.inside(layer, x, y) then
                    jret <- (id_).intValue()
                    jflow <- 1
            if jflow = 200046 then jflow <- 0
        if jflow = 100046 then jflow <- 0
        if jflow = 0 then
            jret <- GDInstructionState.NO_PHYSICS_POINTER
            jflow <- 1
        jret
    
    member this.physicsHeld(id_: int) : bool =
        this.touchPoints.containsKey(Integer.valueOf(id_))
    
    member this.physicsPointer(layer: GDGameLayer, id_: int, start: bool, horizontal: bool) : float =
        this.physicsCoordinate(layer, (if start then ((box (this.pressedPoints.get(Integer.valueOf(id_))) :?> GPoint)) else ((box (this.touchPoints.get(Integer.valueOf(id_))) :?> GPoint))), horizontal)
    
    member this.pointerReleased(button: string) : bool =
        let mutable code : int = (if JString.equalsIgnoreCase("Right", button) then 3 else (if JString.equalsIgnoreCase("Middle", button) then 2 else 1))
        this.hasTouchEnded() && (this.pressedButton = code)
    
    static member followAxis(current: float, desired: float, rate: float, elapsed: int64) : float =
        let mutable speed : float = JMath.max(0.0, JMath.min(1.0, rate))
        desired + ((current - desired) * JMath.pow(((1.0) - speed), ((float (elapsed)) * 0.001)))
    
    member this.worldImage(resource: string) : GDWorldImage[] =
        if not (this.worldImages.containsKey(resource)) then
            ignore (this.worldImages.put(resource, ([| (new GDWorldImage(resource)) |] : GDWorldImage[])))
        (box (this.worldImages.get(resource)) :?> GDWorldImage[])
    
    member this.spriteEffect(layer: GDGameLayer, resource: string, name: string, type_: string, size: float, color: string) : unit =
        let mutable jflow = 0
        let mutable base_ : GDWorldImage[] = this.worldImage(resource)
        if not (Boolean.parseBoolean((box (this.effects(layer).getOrDefault(name, "false")) :?> string))) then
            layer.worldImage <- base_
            jflow <- 1
        if jflow = 0 then
            let mutable key : string = JR.nn(JR.nn(JR.nn(JR.nn(JR.nn(JR.nn(resource) + JR.nn("/")) + JR.nn(type_)) + JR.nn("/")) + JR.str(size)) + JR.nn("/")) + JR.nn(color)
            if not (this.worldImages.containsKey(key)) then
                ignore (this.worldImages.put(key, ([| base_.[0].filter(type_, int (JMath.round(size)), GDInstruction.tintColor(color)) |] : GDWorldImage[])))
            layer.worldImage <- (box (this.worldImages.get(key)) :?> GDWorldImage[])
    
    member this.limitFollow(layer: string, left: int, top: int, right: int, bottom: int, width: int, height: int) : unit =
        if not (this.followLimits.containsKey(layer)) then
            ignore (this.followLimits.put(layer, (Array.zeroCreate<int> (7))))
        let mutable limits : int[] = (box (this.followLimits.get(layer)) :?> int[])
        limits.[0] <- left
        limits.[1] <- top
        limits.[2] <- right
        limits.[3] <- bottom
        limits.[4] <- width
        limits.[5] <- height
        limits.[6] <- int (this.frameIndex_jfield)
    
    member this.projectedOrigin(layer: string, horizontal: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if not (this.followedViews.containsKey(layer)) then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            jret <- (if horizontal then this.cameraLeft(layer) else this.cameraTop(layer))
            jflow <- 1
        jret
    
    member this.follow(layers: BasicArrayList, halfWidth: int, halfHeight: int, elapsed: int64, horizontal: bool, vertical: bool, offsetX: float, offsetY: float, left: float, right: float, up: float, down: float) : unit =
        let mutable jflow = 0
        if layers.size() = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable target : GDGameLayer = (box (layers.get(0)) :?> GDGameLayer)
            let mutable name : string = target.gdObject.gdLayerName
            let mutable x : float = (if horizontal then ((float (target.gdObject.CenterX())) + offsetX) - (float (halfWidth)) else 0.0)
            let mutable y : float = (if vertical then ((float (target.gdObject.CenterY())) + offsetY) - (float (halfHeight)) else 0.0)
            if not (this.followedViews.containsKey(name)) then
                ignore (this.followedViews.put(name, ([| x; y |] : float[])))
            let mutable view : float[] = (box (this.followedViews.get(name)) :?> float[])
            view.[0] <- GDInstructionState.followAxis(view.[0], x, (if view.[0] > x then left else right), elapsed)
            view.[1] <- GDInstructionState.followAxis(view.[1], y, (if view.[1] > y then up else down), elapsed)
            if this.followLimits.containsKey(name) && (((box (this.followLimits.get(name)) :?> int[])).[6] = int (this.frameIndex_jfield)) then
                let mutable limits : int[] = (box (this.followLimits.get(name)) :?> int[])
                view.[0] <- float (GDInstruction.clamp(int (JMath.round(view.[0])), limits.[0], limits.[2], limits.[4]))
                view.[1] <- float (GDInstruction.clamp(int (JMath.round(view.[1])), limits.[1], limits.[3], limits.[5]))
            this.projectView(name, int (JMath.round(view.[0])), int (JMath.round(view.[1])))
        ()
    
    member this.easeView(name: string, left: float, top: float, targetZoom: float, ratio: float) : unit =
        this.groupCamera <- true
        if not (this.followedViews.containsKey(name)) then
            ignore (this.followedViews.put(name, ([| float (this.cameraLeft(name)); float (this.cameraTop(name)) |] : float[])))
        let mutable view : float[] = (box (this.followedViews.get(name)) :?> float[])
        view.[0] <- view.[0] + ((left - view.[0]) * ratio)
        view.[1] <- view.[1] + ((top - view.[1]) * ratio)
        this.projectView(name, int (JMath.round(view.[0])), int (JMath.round(view.[1])))
        let mutable zoom : float = this.cameraZoom(name)
        this.setCameraZoom(name, (zoom + ((targetZoom - zoom) * ratio)))
        ()
    
    member this.centerWorldView(name: string, x: int, y: int) : unit =
        if not (this.followedViews.containsKey(name)) then
            ignore (this.followedViews.put(name, (Array.zeroCreate<float> (2))))
        let mutable view : float[] = (box (this.followedViews.get(name)) :?> float[])
        view.[0] <- float (x)
        view.[1] <- float (y)
        this.projectView(name, x, y)
        ()
    
    member this.projectView(name: string, originX: int, originY: int) : unit =
        ignore (this.cameraX.put(name, Integer.valueOf(originX)))
        ignore (this.cameraY.put(name, Integer.valueOf(originY)))
        let mutable index : int = 0
        while index < this.layerManager.getSize() do
            if (box (this.layerManager.getLayerAt(index)) :? GDGameLayer) then
                let mutable item : GDGameLayer = (box (this.layerManager.getLayerAt(index)) :?> GDGameLayer)
                if JString.equals(name, item.gdObject.gdLayerName) then
                    item.viewOriginX <- originX
                    item.viewOriginY <- originY
                    if this.dungeonLayers.contains(name) then
                        item.viewZoom <- this.cameraZoom(name)
            index <- index + 1
    
    member this.reset() : unit =
        this.frameIndex_jfield <- this.frameIndex_jfield + 1L
        ignore (this.touchSticks.clear())
        this.initialDepthChecked <- false
        this.initialDepthPending <- false
        this.selectorStart <- int64 (-1)
        this.quests.reset()
        this.orbits.clear()
        ignore (this.sceneFractions.clear())
        this.attachments.clear()
        this.oscillations.clear()
        this.objectSwipe.enabled <- false
        this.objectSwipe.active <- false
        this.objectSwipe.endFrame <- int64 (-1)
        this.attracted.clear()
        this.swipe.enabled <- false
        this.swipe.active <- false
        this.swipe.endFrame <- int64 (-1)
        this.swipe.start <- 0L
        this.swipe.end_ <- 0L
        this.swipe.x <- (this.swipe.lastX <- 0; this.swipe.lastX)
        this.swipe.y <- (this.swipe.lastY <- 0; this.swipe.lastY)
        this.swipe.layer <- ""
        this.groupCamera <- false
        ignore (this.followedViews.clear())
        ignore (this.followLimits.clear())
        ignore (this.worldImages.clear())
        this.noise.setSeed(0)
        ignore (this.noiseFrequencies.clear())
        ignore (this.noiseOctaves.clear())
        this.fieldPaths.clear()
        ignore (this.strokeLayers.clear())
        ignore (this.noisePersistence.clear())
        ignore (this.noiseLacunarity.clear())
        this.cameraPitch <- 0.0
        this.cameraYaw <- 0.0
        this.hasViewRay <- false
        this.switches.clear()
        this.previousSwitches.clear()
        this.selectedTool <- "None"
        ignore (this.shadows.clear())
        this.panelControls.reset()
        ignore (this.joystickPads.clear())
        ignore (this.stickAngles.clear())
        this.eventForces.reset()
        this.sliderValues.clear()
        this.sliderMaximum.clear()
        ignore (this.controlPointers.clear())
        ignore (this.viewControls.clear())
        this.sampled <- false
        this.disabledBehaviors.clear()
        this.lights.reset()
        this.topDown.reset()
        this.roomCamera.reset()
        this.unitSelection.reset()
        ignore (this.sliderNumbers.clear())
        this.paths.clear()
        this.navigation.clear()
        ignore (this.spritePoints.clear())
        this.reflections.clear()
        ignore (this.releasedGroups.clear())
        this.stacks.clear()
        this.dialogs.clear()
        ignore (this.bombCandidates.clear())
        this.flipNames.clear()
        this.flashes.clear()
        this.platforms.reset()
        this.hedgehog.reset()
        ignore (this.worlds.clear())
        this.generation <- this.generation + 1
        this.opened <- false
        this.resumed <- false
        this.touchStarted <- false
        ignore (this.touchStarts.clear())
        ignore (this.touchEnds.clear())
        ignore (this.dropped_jfield.clear())
        ignore (this.eventNumbers.clear())
        ignore (this.clickStarts.clear())
        ignore (this.clickEnds.clear())
        this.clickedObject <- ""
        this.timeScale <- 1.0
        ignore (this.drags.clear())
        this.dragOrigins.clear()
        ignore (this.dragReturns.clear())
        ignore (this.cancelledDrags.clear())
        ignore (this.touchPoints.clear())
        this.relativePointer.reset()
        ignore (this.down.clear())
        ignore (this.heldEvents.clear())
        ignore (this.pressed.clear())
        ignore (this.released.clear())
        ignore (this.releasedControllers.clear())
        ignore (this.controllerPresses.clear())
        ignore (this.controllerReleases.clear())
        ignore (this.heldButtons.clear())
        ignore (this.controllerDown.clear())
        this.sceneStarted <- false
        let jarr48 = JR.toArray(this.originalColors.keySet())
        let mutable ji48 = 0
        while ji48 < jarr48.Length do
            let mutable layer : GDGameLayer = (box (jarr48.[ji48]) :?> GDGameLayer)
            ji48 <- ji48 + 1
            layer.gdObject.basicColor <- (box (this.originalColors.get(layer)) :?> BasicColor)
            layer.setBasicColor(layer.gdObject.basicColor)
        this.originalColors.clear()
        this.effects_jfield.clear()
        ignore (this.cameraZooms.clear())
        ignore (this.dungeonLayers.clear())
        ignore (this.layersVisible.clear())
        this.spawners.clear()
        this.linkMotion.clear()
        ignore (this.cameraAngles.clear())
        ignore (this.cameraX.clear())
        ignore (this.cameraY.clear())
        this.tweens.clear()
        ignore (this.layerTimeScale.clear())
        ignore (this.layerDeltas.clear())
        ignore (this.layerRemainders.clear())
        this.sceneRemainder <- 0.0
        this.listenForOrientation(false)
        this.saves.clear()
        this.flock.clear()
        ignore (this.titleClicks.clear())
        this.vibration.stop()
        this.sceneMillis <- 0L
        this.jointConnectors.clear()
        this.cursorSampleFrame <- int64 (-1)
        this.lastCursorMotion <- 0L
        this.cursorX <- 0
        this.cursorY <- 0
        this.frameTimes.clear()
        this.framesPerSecond <- 0.0
        lock (this) (fun () ->
            ignore (this.deferred.clear()))
        ignore (this.timerStarts.clear())
        ignore (this.pausedTimers.clear())
        ignore (this.pressedPoints.clear())
        this.objectTimers.clear()
        ignore (this.storage.clear())
        ignore (this.fades.clear())
        this.responses.clear()
        this.variables.reset()
        ()
    
    member this.polledLetterMask() : int =
        this.polledLetters
    
    member this.lastPressedKey() : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        this.polledLetters <- (1 <<< 26) - 1
        if not (this.keySeen) then
            jret <- ""
            jflow <- 1
        if jflow = 0 then
            if this.lastPressedCode = Canvas.UP then
                jret <- "Up"
                jflow <- 1
            if jflow = 0 then
                if this.lastPressedCode = Canvas.DOWN then
                    jret <- "Down"
                    jflow <- 1
                if jflow = 0 then
                    if this.lastPressedCode = Canvas.LEFT then
                        jret <- "Left"
                        jflow <- 1
                    if jflow = 0 then
                        if this.lastPressedCode = Canvas.RIGHT then
                            jret <- "Right"
                            jflow <- 1
                        if jflow = 0 then
                            if this.lastPressedCode = 32 then
                                jret <- "Space"
                                jflow <- 1
                            if jflow = 0 then
                                if not (JR.same(ABToGBUtil.getInstance().abCanvas, null)) then
                                    try
                                        jret <- ABToGBUtil.getInstance().abCanvas.getKeyName(this.lastPressedCode)
                                        jflow <- 1
                                    with jex ->
                                        match JR.throwable(jex) with
                                        | :? JException as unmapped ->
                                            ()
                                        | _ -> reraise ()
                                if jflow = 0 then
                                    jret <- JString.valueOf(char (this.lastPressedCode))
                                    jflow <- 1
        jret
    
    member this.gamepadButtonState(player: int, controller: string, layout: string, button: string, id_: int, held: bool) : unit =
        if held then
            this.gamepadButton(player, controller, layout, button, id_)
        elif this.controllerDown.containsKey(Integer.valueOf(player)) && ((box (this.controllerDown.get(Integer.valueOf(player))) :?> HashSet)).remove(Integer.valueOf(id_)) then
            ignore (this.releasedControllers.add(Integer.valueOf(player)))
            ignore (((box (this.heldButtons.get(Integer.valueOf(player))) :?> HashSet)).remove(button))
            if not (this.controllerReleases.containsKey(Integer.valueOf(player))) then
                ignore (this.controllerReleases.put(Integer.valueOf(player), (new HashSet())))
            ignore (((box (this.controllerReleases.get(Integer.valueOf(player))) :?> HashSet)).add(button))
    
    member this.gamepadCount() : int =
        this.controllerNames.size()
    
    member this.buttonHeld(player: int, button: string) : bool =
        this.heldButtons.containsKey(Integer.valueOf(player)) && ((if JString.isEmpty(button) then not (((box (this.heldButtons.get(Integer.valueOf(player))) :?> HashSet)).isEmpty()) else ((box (this.heldButtons.get(Integer.valueOf(player))) :?> HashSet)).contains(button)))
    
    member this.buttonReleased(player: int, button: string) : bool =
        this.controllerReleases.containsKey(Integer.valueOf(player)) && ((box (this.controllerReleases.get(Integer.valueOf(player))) :?> HashSet)).contains(button)
    
    member this.stick(player: int, name: string, angle: bool) : float =
        let mutable x : float = float (this.axisValue(player, name, "Horizontal"))
        let mutable y : float = float (this.axisValue(player, name, "Vertical"))
        (if angle then JMath.toDegrees(JMath.atan2(y, x)) else JMath.min(1.0, JMath.sqrt(((x * x) + (y * y)))))
    
    member this.anyGamepadButtonReleased(player: int) : bool =
        this.releasedControllers.contains(Integer.valueOf(player))
    
    member this.gamepadJustPressed(player: int, button: string) : bool =
        this.controllerPresses.containsKey(Integer.valueOf(player)) && ((box (this.controllerPresses.get(Integer.valueOf(player))) :?> HashSet)).contains(button)
    
    member this.gamepadButton(player: int, controller: string, layout: string, button: string, id_: int) : unit =
        this.gamepadButton(player, controller, layout, button)
        ignore (this.lastButtonIds.put(Integer.valueOf(player), Integer.valueOf(id_)))
        if not (this.controllerDown.containsKey(Integer.valueOf(player))) then
            ignore (this.controllerDown.put(Integer.valueOf(player), (new HashSet())))
        if ((box (this.controllerDown.get(Integer.valueOf(player))) :?> HashSet)).add(Integer.valueOf(id_)) then
            if not (this.heldButtons.containsKey(Integer.valueOf(player))) then
                ignore (this.heldButtons.put(Integer.valueOf(player), (new HashSet())))
            ignore (((box (this.heldButtons.get(Integer.valueOf(player))) :?> HashSet)).add(button))
            if not (this.controllerPresses.containsKey(Integer.valueOf(player))) then
                ignore (this.controllerPresses.put(Integer.valueOf(player), (new HashSet())))
            ignore (((box (this.controllerPresses.get(Integer.valueOf(player))) :?> HashSet)).add(button))
    
    member this.lastButtonId(player: int) : int =
        ((box (this.lastButtonIds.getOrDefault(Integer.valueOf(player), Integer.valueOf(-1))) :?> Integer)).intValue()
    
    member this.gamepadStick(player: int, controller: string, right: bool, x: float32, y: float32) : unit =
        ignore (this.controllerNames.put(Integer.valueOf(player), controller))
        if not (this.stickPositions.containsKey(Integer.valueOf(player))) then
            ignore (this.stickPositions.put(Integer.valueOf(player), (Array.zeroCreate<float32> (4))))
        let mutable axes : float32[] = (box (this.stickPositions.get(Integer.valueOf(player))) :?> float32[])
        let mutable index : int = (if right then 2 else 0)
        axes.[index] <- JMath.max(float32 (-1), JMath.min(1.0f, x))
        axes.[index + 1] <- JMath.max(float32 (-1), JMath.min(1.0f, y))
    
    member this.axisValue(player: int, stick: string, direction: string) : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        if not (this.stickPositions.containsKey(Integer.valueOf(player))) then
            jret <- 0.0f
            jflow <- 1
        if jflow = 0 then
            let mutable axes : float32[] = (box (this.stickPositions.get(Integer.valueOf(player))) :?> float32[])
            let mutable index : int = (if JString.equalsIgnoreCase("right", stick) then 2 else 0)
            if JString.equalsIgnoreCase("horizontal", direction) then
                jret <- axes.[index]
                jflow <- 1
            if jflow = 0 then
                if JString.equalsIgnoreCase("vertical", direction) then
                    jret <- axes.[index + 1]
                    jflow <- 1
                if jflow = 0 then
                    if JString.equalsIgnoreCase("left", direction) then
                        jret <- JMath.max(0.0f, -(axes.[index]))
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equalsIgnoreCase("right", direction) then
                            jret <- JMath.max(0.0f, axes.[index])
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equalsIgnoreCase("up", direction) then
                                jret <- JMath.max(0.0f, -(axes.[index + 1]))
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equalsIgnoreCase("down", direction) then
                                    jret <- JMath.max(0.0f, axes.[index + 1])
                                    jflow <- 1
                                if jflow = 0 then
                                    jret <- 0.0f
                                    jflow <- 1
        jret
    
    member this.gamepadButton(player: int, controller: string, layout: string, button: string) : unit =
        ignore (this.controllerNames.put(Integer.valueOf(player), controller))
        if not (this.controllerButtons.containsKey(Integer.valueOf(player))) then
            ignore (this.controllerButtons.put(Integer.valueOf(player), (new HashMap())))
        ignore (((box (this.controllerButtons.get(Integer.valueOf(player))) :?> HashMap)).put(layout, button))
        ()
    
    member this.disconnectGamepad(player: int) : unit =
        ignore (this.lastButtonIds.remove(Integer.valueOf(player)))
        ignore (this.controllerDown.remove(Integer.valueOf(player)))
        ignore (this.controllerPresses.remove(Integer.valueOf(player)))
        ignore (this.controllerReleases.remove(Integer.valueOf(player)))
        ignore (this.heldButtons.remove(Integer.valueOf(player)))
        ignore (this.releasedControllers.remove(Integer.valueOf(player)))
        ignore (this.stickPositions.remove(Integer.valueOf(player)))
        ignore (this.controllerNames.remove(Integer.valueOf(player)))
        ignore (this.controllerButtons.remove(Integer.valueOf(player)))
        ()
    
    member this.gamepadType(player: int) : string =
        (box (this.controllerNames.getOrDefault(Integer.valueOf(player), "")) :?> string)
    
    member this.lastGamepadButton(player: int, layout: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if not (this.controllerButtons.containsKey(Integer.valueOf(player))) then
            jret <- ""
            jflow <- 1
        if jflow = 0 then
            jret <- (box (((box (this.controllerButtons.get(Integer.valueOf(player))) :?> HashMap)).getOrDefault(layout, "")) :?> string)
            jflow <- 1
        jret
    
    member this.updateTextEntries(entries: BasicArrayList) : unit =
        let mutable jflow = 0
        let mutable index : int = 0
        while jflow = 0 && (index < entries.size()) do
            let mutable entry : GDGameLayer = (box (entries.get(index)) :?> GDGameLayer)
            if not (entry.textEntryActive) then
                entry.textEntryActive <- true
                entry.textEntryValue <- ""
                jflow <- 200049
            if jflow = 0 then
                let jarr50 = JR.toArray(this.pressed)
                let mutable ji50 = 0
                while ji50 < jarr50.Length do
                    let mutable code : int = JR.unbox<int>(jarr50.[ji50])
                    ji50 <- ji50 + 1
                    if (code = 8) && (not (JString.isEmpty(entry.textEntryValue))) then
                        entry.textEntryValue <- JString.substring(entry.textEntryValue, 0, (JString.length(entry.textEntryValue) - 1))
                    elif (code >= 32) && (code <= 126) then
                        entry.textEntryValue <- JR.nn(entry.textEntryValue) + JR.str(char (code))
            if jflow = 200049 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100049 then jflow <- 0
    
    member this.key(code: int, held: bool) : unit =
        if held then
            if this.down.add(Integer.valueOf(code)) then
                ignore (this.pressed.add(Integer.valueOf(code)))
                this.lastPressedCode <- code
                this.keySeen <- true
        else
            if this.down.remove(Integer.valueOf(code)) then
                ignore (this.released.add(Integer.valueOf(code)))
    
    member this.justPressed(name: string) : bool =
        this.hasKey(this.pressed, name)
    
    member this.held(name: string) : bool =
        this.hasKey(this.down, name)
    
    member this.anyKeyPressed() : bool =
        not (this.down.isEmpty())
    
    member this.anyKeyReleased() : bool =
        not (this.released.isEmpty())
    
    member this.justReleased(name: string) : bool =
        this.hasKey(this.released, name)
    
    member this.pollsPhysicalKey(code: int) : bool =
        ((code = 32) && this.pollsSpace) || ((code = 17) && this.pollsControl)
    
    member this.hasKey(keys: HashSet, name: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.length(name) = 1 then
            let mutable letter : char = Character.toUpperCase(JString.charAt(name, 0))
            if ((int (letter)) >= int ('A')) && ((int (letter)) <= int ('Z')) then
                this.polledLetters <- this.polledLetters ||| (1 <<< ((int (letter)) - int ('A')))
        if JString.equalsIgnoreCase("Add", name) then
            jret <- keys.contains(Integer.valueOf(107)) || keys.contains(Integer.valueOf(43))
            jflow <- 1
        if jflow = 0 then
            if JString.equalsIgnoreCase("Subtract", name) then
                jret <- keys.contains(Integer.valueOf(109)) || keys.contains(Integer.valueOf(45))
                jflow <- 1
            if jflow = 0 then
                if JString.equalsIgnoreCase("LShift", name) || JString.equalsIgnoreCase("RShift", name) then
                    jret <- keys.contains(Integer.valueOf(16))
                    jflow <- 1
                if jflow = 0 then
                    if JString.equalsIgnoreCase("LControl", name) then
                        this.pollsControl <- true
                        jret <- keys.contains(Integer.valueOf(17))
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equalsIgnoreCase("Back", name) || JString.equalsIgnoreCase("Backspace", name) then
                            jret <- keys.contains(Integer.valueOf(8))
                            jflow <- 1
                        if jflow = 0 then
                            if ((JString.length(name) = 4) && JString.startsWith(name, "Num")) && Character.isDigit(JString.charAt(name, 3)) then
                                jret <- keys.contains(Integer.valueOf(int (JString.charAt(name, 3))))
                                jflow <- 1
                            if jflow = 0 then
                                if ((JString.length(name) = 7) && JString.startsWith(name, "Numpad")) && Character.isDigit(JString.charAt(name, 6)) then
                                    jret <- keys.contains(Integer.valueOf(int (JString.charAt(name, 6))))
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equalsIgnoreCase("Escape", name) then
                                        jret <- keys.contains(Integer.valueOf(27))
                                        jflow <- 1
                                    if jflow = 0 then
                                        if JString.equalsIgnoreCase("Delete", name) then
                                            jret <- keys.contains(Integer.valueOf(127))
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equalsIgnoreCase("Space", name) then
                                                this.pollsSpace <- true
                                                jret <- keys.contains(Integer.valueOf(32))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equalsIgnoreCase("Up", name) then
                                                    jret <- keys.contains(Integer.valueOf(Canvas.UP))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.equalsIgnoreCase("Down", name) then
                                                        jret <- keys.contains(Integer.valueOf(Canvas.DOWN))
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if JString.equalsIgnoreCase("Left", name) then
                                                            jret <- keys.contains(Integer.valueOf(Canvas.LEFT))
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if JString.equalsIgnoreCase("Right", name) then
                                                                jret <- keys.contains(Integer.valueOf(Canvas.RIGHT))
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                if (JString.equalsIgnoreCase("Return", name) || JString.equalsIgnoreCase("NumpadReturn", name)) || JString.equalsIgnoreCase("Fire", name) then
                                                                    jret <- keys.contains(Integer.valueOf(Canvas.KEY_NUM0))
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    let jarr51 = JR.toArray(keys)
                                                                    let mutable ji51 = 0
                                                                    while jflow = 0 && (ji51 < jarr51.Length) do
                                                                        let mutable code : Integer = (box (jarr51.[ji51]) :?> Integer)
                                                                        ji51 <- ji51 + 1
                                                                        if (JString.length(name) = 1) && ((int (Character.toLowerCase(char (code.intValue())))) = (int (Character.toLowerCase(JString.charAt(name, 0))))) then
                                                                            jret <- true
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            if ((JString.length(name) = 1) && ((code).intValue() >= 32)) && ((code).intValue() <= 126) then
                                                                                jflow <- 200051
                                                                            if jflow = 0 then
                                                                                try
                                                                                    if (not (JR.same(ABToGBUtil.getInstance().abCanvas, null))) && JString.equalsIgnoreCase(name, ABToGBUtil.getInstance().abCanvas.getKeyName((code).intValue())) then
                                                                                        jret <- true
                                                                                        jflow <- 1
                                                                                with jex ->
                                                                                    match JR.throwable(jex) with
                                                                                    | :? JException as unmapped ->
                                                                                        ()
                                                                                    | _ -> reraise ()
                                                                        if jflow = 200051 then jflow <- 0
                                                                    if jflow = 100051 then jflow <- 0
                                                                    if jflow = 0 then
                                                                        jret <- false
                                                                        jflow <- 1
        jret
    
    member this.beginLinkedPress(scene: GDSceneGlobals, sourceName: string, targetName: string, pointerId: int, slots: GDGameLayer[], sourceSlot: int, targetSlot: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (not (this.pressedPoints.containsKey(Integer.valueOf(pointerId)))) || (not (this.touchPoints.containsKey(Integer.valueOf(pointerId)))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable sources : ArrayList = (new ArrayList())
            this.variables.collect(scene, sourceName, sources)
            let mutable targets : ArrayList = (new ArrayList())
            this.variables.collect(scene, targetName, targets)
            let mutable index : int = sources.size() - 1
            while jflow = 0 && (index >= 0) do
                let mutable source : GDGameLayer = (box (sources.get(index)) :?> GDGameLayer)
                if (((source.isDestroyed() || (not (source.isVisible()))) || (not (source.sceneLayerVisible))) || (not (this.inside(source, (box (this.pressedPoints.get(Integer.valueOf(pointerId))) :?> GPoint))))) || (not (this.inside(source, (box (this.touchPoints.get(Integer.valueOf(pointerId))) :?> GPoint)))) then
                    jflow <- 200052
                if jflow = 0 then
                    let jarr53 = JR.toArray(targets)
                    let mutable ji53 = 0
                    while jflow = 0 && (ji53 < jarr53.Length) do
                        let mutable target : GDGameLayer = (box (jarr53.[ji53]) :?> GDGameLayer)
                        ji53 <- ji53 + 1
                        if target.isDestroyed() || (not ((source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source)))) then
                            jflow <- 200053
                        if jflow = 0 then
                            this.linkedPresses.push((new LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups)))
                            ignore (this.releasedGroups.put(sourceName, source))
                            ignore (this.releasedGroups.put(targetName, target))
                            slots.[sourceSlot] <- source
                            slots.[targetSlot] <- target
                            jret <- true
                            jflow <- 1
                        if jflow = 200053 then jflow <- 0
                    if jflow = 100053 then jflow <- 0
                    if jflow = 0 then
                        jret <- false
                        jflow <- 1
                if jflow = 200052 then jflow <- 0
                if jflow = 0 then index <- index - 1
            if jflow = 100052 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    member this.endLinkedPress() : unit =
        let mutable saved : LinkedPress = (box (this.linkedPresses.pop()) :?> LinkedPress)
        saved.slots.[saved.sourceSlot] <- saved.previousSource
        saved.slots.[saved.targetSlot] <- saved.previousTarget
        ignore (this.releasedGroups.clear())
        ignore (this.releasedGroups.putAll(saved.previousPicks))
        ()
    
    member this.pickPressedGroup(scene: GDSceneGlobals, game: GDGlobals, group: string, button: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.pointerDown(button)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let jarr54 = JR.toArray(this.pressedPoints.values())
            let mutable ji54 = 0
            while jflow = 0 && (ji54 < jarr54.Length) do
                let mutable start : GPoint = (box (jarr54.[ji54]) :?> GPoint)
                ji54 <- ji54 + 1
                if this.pickGroupAt(scene, game, group, start.getX(), start.getY()) then
                    jret <- true
                    jflow <- 1
                if jflow = 200054 then jflow <- 0
            if jflow = 100054 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    member this.pickGroupAt(scene: GDSceneGlobals, game: GDGlobals, group: string, x: int, y: int) : bool =
        let mutable objects : ArrayList = (new ArrayList())
        this.variables.collect(scene, group, objects)
        if objects.isEmpty() then
            this.variables.collect(game, group, objects)
        let mutable rectangles : RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        let mutable index : int = objects.size() - 1
        while index >= 0 do
            let mutable anyType : GDGameLayer = (box (objects.get(index)) :?> GDGameLayer)
            if (((not (anyType.isDestroyed())) && this.layerVisible(anyType.gdObject.gdLayerName)) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false))) && ((not (this.releasedGroups.containsKey(group))) || (((box (this.releasedGroups.get(group)) :?> GDGameLayer)).getZP() < anyType.getZP())) then
                ignore (this.releasedGroups.put(group, anyType))
            index <- index - 1
        this.releasedGroups.containsKey(group)
    
    member this.groupPick(group: string) : GDGameLayer =
        (box (this.releasedGroups.get(group)) :?> GDGameLayer)
    
    member this.endGroupPick(group: string) : unit =
        ignore (this.releasedGroups.remove(group))
        ()
    
    member this.deleteGroupPick(group: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.releasedGroups.containsKey(group)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable picked : GDGameLayer = (box (this.releasedGroups.get(group)) :?> GDGameLayer)
            if not (picked.isDestroyed()) then
                picked.setDestroyed(true)
            jret <- true
            jflow <- 1
        jret
    
    member this.pickAt(layers: BasicArrayList, x: int, y: int) : int =
        let mutable rectangles : RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        let mutable selected : int = -1
        let mutable top : int = Integer.MIN_VALUE
        let mutable i : int = layers.size() - 1
        while i >= 0 do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if ((this.layerVisible(layer.gdObject.gdLayerName) && ((selected < 0) || (layer.getZP() > top))) && (not (layer.isDestroyed()))) && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false)) then
                selected <- i
                top <- layer.getZP()
            i <- i - 1
        selected
    
    member this.selectedLayers(scene: GDSceneGlobals, name: string, node: int) : GDGameLayer[] =
        let mutable layers : ArrayList = (new ArrayList())
        this.variables.collect(scene, name, layers)
        this.picks(node).restrict(layers)
        (box ((box (layers.toArray((box ((Array.zeroCreate<GDGameLayer> (0))) :?> obj[]))) :?> GDGameLayer[])) :?> GDGameLayer[])
    
    member this.picks(node: int) : GDInstanceSelection =
        if not (this.instancePicks.containsKey(Integer.valueOf(node))) then
            ignore (this.instancePicks.put(Integer.valueOf(node), (new GDInstanceSelection())))
        (box (this.instancePicks.get(Integer.valueOf(node))) :?> GDInstanceSelection)
    
    member this.isPicked(node: int, layer: GDGameLayer) : bool =
        this.picks(node).includes(layer)
    
    member this.pickedLayer(scene: GDSceneGlobals, name: string, node: int) : GDGameLayer =
        let mutable jflow = 0
        let mutable jret : GDGameLayer = Unchecked.defaultof<GDGameLayer>
        let mutable candidates : ArrayList = (new ArrayList())
        this.variables.collect(scene, name, candidates)
        let jarr57 = JR.toArray(candidates)
        let mutable ji57 = 0
        while jflow = 0 && (ji57 < jarr57.Length) do
            let mutable layer : GDGameLayer = (box (jarr57.[ji57]) :?> GDGameLayer)
            ji57 <- ji57 + 1
            if this.isPicked(node, layer) then
                jret <- layer
                jflow <- 1
            if jflow = 200057 then jflow <- 0
        if jflow = 100057 then jflow <- 0
        if jflow = 0 then
            raise ((new JIllegalStateException((JR.nn("No selected instance of ") + JR.nn(name)))))
        jret
    
    member this.finishFrame() : unit =
        ignore (this.cancelledDrags.clear())
        this.relativePointer.finishFrame()
        ignore (this.nearestByNode.clear())
        let jarr58 = JR.toArray(this.instancePicks.values())
        let mutable ji58 = 0
        while ji58 < jarr58.Length do
            let mutable selection : GDInstanceSelection = (box (jarr58.[ji58]) :?> GDInstanceSelection)
            ji58 <- ji58 + 1
            selection.reset()
        this.touchStarted <- false
        ignore (this.touchStarts.clear())
        ignore (this.touchEnds.clear())
        ignore (this.dropped_jfield.clear())
        ignore (this.eventNumbers.clear())
        ignore (this.clickStarts.clear())
        ignore (this.clickEnds.clear())
        this.clickedObject <- ""
        this.resumed <- false
        ignore (this.pressed.clear())
        ignore (this.released.clear())
        ignore (this.releasedControllers.clear())
        ignore (this.controllerPresses.clear())
        ignore (this.controllerReleases.clear())
        this.sceneStarted <- false
    
    member this.setLoopIndex(key: string, index: int) : unit =
        ignore (this.eventNumbers.put(key, Double.valueOf(float (index))))
        ()
    
    member this.eventNumber(key: string) : int =
        ((box (this.eventNumbers.getOrDefault(key, Double.valueOf(0.0))) :?> Double)).intValue()
    
    member this.structureNumber(array_: string, index: string, key: string) : int =
        let mutable path : string = JR.nn(JR.nn(JR.nn(JR.nn(array_) + JR.nn("[")) + JR.str(this.eventNumber(index))) + JR.nn("].")) + JR.nn(key)
        JR.d2i(float (Double.parseDouble((box (this.structureStrings.getOrDefault(path, "0")) :?> string))))
    
    member this.readText(scene: GDSceneGlobals, game: GDGlobals, expression: string) : string =
        (new GDInstructionOperands(scene, game)).text(expression)
    
    member this.readColor(scene: GDSceneGlobals, game: GDGlobals, expression: string) : int =
        0xff000000 ||| GDRichText.rgb(this.readText(scene, game, expression))
    
    member this.readNumber(scene: GDSceneGlobals, game: GDGlobals, expression: string) : int =
        JR.d2i(float (this.readDecimal(scene, game, expression)))
    
    member this.readDecimal(scene: GDSceneGlobals, game: GDGlobals, expression: string) : float =
        (new GDInstructionOperands(scene, game)).number(expression)
    
    member this.repeatExtensionCount(scene: GDSceneGlobals, game: GDGlobals, expression: GDNode, argument: string) : int =
        let mutable operands : GDInstructionOperands = (new GDInstructionOperands(scene, game))
        let mutable args : obj[] = (if JString.isEmpty(argument) then (Array.zeroCreate<obj> (1)) else ([| ""; Double.valueOf(operands.number(argument)) |] : obj[]))
        ignore (expression.processExtensionParams(args, (Array.zeroCreate<int> (args.Length)), (Array.zeroCreate<int64> (args.Length)), (Array.zeroCreate<float32> (args.Length))))
        ((box (expression.getReturnValue()) :?> Number)).intValue()
    
    member this.repeatCount(scene: GDSceneGlobals, game: GDGlobals, expression: string) : int =
        JR.d2i(float ((new GDInstructionOperands(scene, game)).number(expression)))
    
    member this.sineMotion(layers: BasicArrayList, behavior: string, x: float, y: float, horizontal: float, vertical: float, speedX: float, speedY: float, phaseX: float, phaseY: float, elapsed: int64) : unit =
        let mutable jflow = 0
        let mutable i : int = 0
        while jflow = 0 && (i < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if layer.isDestroyed() || (not (this.enabled(layer, behavior))) then
                jflow <- 200059
            if jflow = 0 then
                if not (this.oscillations.containsKey(layer)) then
                    let mutable initial : bool = (x = (0.0)) && (y = (0.0))
                    ignore (this.oscillations.put(layer, ([| (if initial then float (layer.gdObject.X()) else x); (if initial then float (layer.gdObject.Y()) else y); phaseX; phaseY |] : float[])))
                let mutable location : float[] = (box (this.oscillations.get(layer)) :?> float[])
                let mutable left : int = (if horizontal = (0.0) then layer.gdObject.X() else int (JMath.round((location.[0] + (JMath.cos(JMath.toRadians(location.[2])) * horizontal)))))
                let mutable top : int = (if vertical = (0.0) then layer.gdObject.Y() else int (JMath.round((location.[1] + (JMath.sin(JMath.toRadians(location.[3])) * vertical)))))
                layer.setPosition(left, top, layer.getZP())
                layer.updateGDObject(0L)
                location.[2] <- (location.[2] + ((speedX * (float (elapsed))) * 0.001)) % (360.0)
                location.[3] <- (location.[3] + ((speedY * (float (elapsed))) * 0.001)) % (360.0)
            if jflow = 200059 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100059 then jflow <- 0
    
    member this.attached(child: GDGameLayer, base_: GDGameLayer) : bool =
        (this.attachments.containsKey(child) && ((JR.same(((box (this.attachments.get(child)) :?> Attachment)).base_, base_)))) && (not (base_.isDestroyed()))
    
    member this.stick(child: GDGameLayer, base_: GDGameLayer) : unit =
        if not (JR.same(child, base_)) then
            ignore (this.attachments.put(child, (new Attachment(child, base_))))
    
    member this.unstick(child: GDGameLayer) : unit =
        ignore (this.attachments.remove(child))
        ()
    
    member this.updateAttachments() : unit =
        if not (this.attachments.isEmpty()) then
            let jarr60 = JR.toArray(this.attachments.keySet())
            let mutable ji60 = 0
            while ji60 < jarr60.Length do
                let mutable child : GDGameLayer = (box (jarr60.[ji60]) :?> GDGameLayer)
                ji60 <- ji60 + 1
                let mutable attachment : Attachment = (box (this.attachments.get(child)) :?> Attachment)
                if (not (child.isDestroyed())) && (not (attachment.base_.isDestroyed())) then
                    attachment.apply(child)
    
    member this.registerPlacementDepth(anyType: GDObject, logicalDepth: int, zeroDefault: bool) : unit =
        let mutable layer : string = anyType.gdLayerName
        let mutable offset : int = anyType.zOrder - logicalDepth
        anyType.placementDepthBase <- offset
        ignore (this.depthOffsets.put(layer, Integer.valueOf(offset)))
        let mutable next : int = (if zeroDefault then offset else (if anyType.zOrder = Integer.MAX_VALUE then Integer.MAX_VALUE else anyType.zOrder + 1))
        if (not (this.creationDepths.containsKey(layer))) || (next > ((box (this.creationDepths.get(layer)) :?> Integer)).intValue()) then
            ignore (this.creationDepths.put(layer, Integer.valueOf(next)))
    
    member this.layerDepthOffset(layer: string) : int =
        ((box (this.depthOffsets.getOrDefault(layer, Integer.valueOf((if JString.isEmpty(layer) then 200 else 0)))) :?> Integer)).intValue()
    
    member this.creationDepth(layer: string) : int =
        ((box (this.creationDepths.getOrDefault(layer, Integer.valueOf(this.layerDepthOffset(layer)))) :?> Integer)).intValue()
    
    member this.sortByY(layer: GDGameLayer) : unit =
        let mutable depth : int = layer.gdObject.placementDepthBase + layer.getYP()
        if depth <> layer.getZP() then
            layer.gdObject.zOrder <- depth
            layer.setPosition(layer.getXP(), layer.getYP(), depth)
            this.updateDepth(layer)
    
    member this.updateDepth(layer: GDGameLayer) : unit =
        if not (this.initialDepthChecked) then
            this.initialDepthPending <- true
        this.layerManager.update(layer)
        ()
    
    member this.initializeDepthOrder() : unit =
        let mutable jflow = 0
        let mutable count : int = this.layerManager.getSize()
        if count = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable previous : int = Integer.MAX_VALUE
            let mutable i : int = 0
            while i < count do
                if (box (this.layerManager.getLayerAt(i)) :? AllBinaryLayer) then
                    let mutable item : AllBinaryLayer = (box (this.layerManager.getLayerAt(i)) :?> AllBinaryLayer)
                    if item.getZP() > previous then
                        this.layerManager.update(item)
                    else
                        previous <- item.getZP()
                i <- i + 1
            this.initialDepthChecked <- true
            this.initialDepthPending <- false
    
    member this.update(scene: GDSceneGlobals) : unit =
        if not (this.shadows.isEmpty()) then
            let mutable trails : Iterator = this.shadows.values().iterator()
            while trails.hasNext() do
                if ((box (trails.next()) :?> GDShadowClones)).expired() then
                    trails.remove()
        if this.initialDepthPending then
            this.initializeDepthOrder()
        this.resumeDueCalls()
        this.tweens.update(this.sceneMillis)
        this.finishDragReturns()
        let mutable now : int64 = JSystem.currentTimeMillis()
        let mutable i : int = this.fades.size() - 1
        while i >= 0 do
            if ((box (this.fades.get(i)) :?> Fade)).step(now) then
                ignore (this.fades.remove(i))
            i <- i - 1
        let mutable response : Response = null
        while not (JR.same(((response <- (box (this.responses.poll()) :?> Response); response)), null)) do
            if response.generation = this.generation then
                this.variables.set(scene, response.destination, response.body)
                let jarr65 = response.continuation
                let mutable ji65 = 0
                while ji65 < jarr65.Length do
                    let mutable action : GDNode = jarr65.[ji65]
                    ji65 <- ji65 + 1
                    ignore (action.process_())
    
    member this.channel(game: GDGlobals, index: int, action: string, volume: int, seconds: float) : unit =
        let mutable jflow = 0
        if JString.equals("FadeMusicVolume", action) || JString.equals("FadeSoundVolume", action) then
            let mutable channels : HashMap = (if JString.equals("FadeSoundVolume", action) then game.soundChannels else game.musicChannels)
            if not (channels.containsKey(Integer.valueOf(index))) then
                jflow <- 1
            if jflow = 0 then
                let mutable j : int = this.fades.size() - 1
                while j >= 0 do
                    let mutable current : Fade = (box (this.fades.get(j)) :?> Fade)
                    if ((JR.same(current.channels, channels))) && (current.index = index) then
                        ignore (this.fades.remove(j))
                    j <- j - 1
                let mutable fade : Fade = (new Fade(channels, index, volume, JR.d2l(float ((seconds * (1000.0))))))
                if not (fade.step(JSystem.currentTimeMillis())) then
                    ignore (this.fades.add(fade))
                jflow <- 1
        if jflow = 0 then
            let mutable music : bool = JString.equals("PauseMusicChannel", action) || JString.equals("ResumeMusicChannel", action)
            let mutable sound : GDGlobals_Channel = (box (((if music then game.musicChannels else game.soundChannels)).get(Integer.valueOf(index))) :?> GDGlobals_Channel)
            if (JR.same(sound, null)) then
                jflow <- 1
            if jflow = 0 then
                if JString.equals("PauseSoundCanal", action) || JString.equals("PauseMusicChannel", action) then
                    if not (sound.paused) then
                        sound.player.stop()
                        sound.paused <- true
                elif sound.paused then
                    let mutable pausedAt : int64 = sound.player.getMediaTime()
                    if pausedAt > (0L) then
                        ignore (sound.player.setMediaTime(pausedAt))
                        sound.player.getPlayerP().start()
                    else
                        sound.player.start()
                    sound.paused <- false
    
    member this.effects(layer: GDGameLayer) : HashMap =
        if not (this.effects_jfield.containsKey(layer)) then
            ignore (this.effects_jfield.put(layer, (new HashMap())))
        (box (this.effects_jfield.get(layer)) :?> HashMap)
    
    member this.deleteStorage(name: string, client: AbeClientInformationInterface) : unit =
        let mutable storageFile : JSONPersistance = (new JSONPersistance(name))
        storageFile.loadAll(client)
        storageFile.deleteAll(client)
        this.unloadStorage(name)
        ()
    
    member this.unloadStorage(name: string) : unit =
        ignore (this.storage.remove(name))
        ()
    
    member this.storeValue(name: string, record: JSONObject, path: string, value: obj, client: AbeClientInformationInterface) : unit =
        let mutable parent : JSONObject = record
        let mutable begin_ : int = 0
        let mutable slash : int = JString.indexOf(path, int ('/'))
        while slash >= 0 do
            let mutable key : string = JString.substring(path, begin_, slash)
            if not (parent.has(key)) then
                ignore (parent.put(key, (new JSONObject())))
            parent <- parent.getJSONObject(key)
            begin_ <- slash + 1
            slash <- JString.indexOf(path, int ('/'), begin_)
        let mutable key : string = JString.substring(path, begin_)
        if parent.has(key) && (not (((box (parent.get(key)) :? JSONObject)))) then
            ignore (parent.put(key, value))
        else
            if not (parent.has(key)) then
                ignore (parent.put(key, (new JSONObject())))
            ignore (parent.getJSONObject(key).put("value", value))
        (new JSONPersistance(name)).save(client, record.ToString())
        this.refreshStorage(name, record)
        ()
    
    member this.refreshStorage(name: string, record: JSONObject) : unit =
        if this.storage.containsKey(name) then
            ignore (this.storage.put(name, record))
    
    member this.load(name: string, client: AbeClientInformationInterface, cache: bool) : JSONObject =
        let mutable jflow = 0
        let mutable jret : JSONObject = Unchecked.defaultof<JSONObject>
        if (not (cache)) && this.storage.containsKey(name) then
            jret <- (box (this.storage.get(name)) :?> JSONObject)
            jflow <- 1
        if jflow = 0 then
            let mutable persistence : JSONPersistance = (new JSONPersistance(name))
            persistence.loadAll(client)
            let mutable json : string = persistence.getJSONAsString()
            let mutable result : JSONObject = (if JString.isEmpty(json) then (new JSONObject()) else (box ((new JSONTokener(json)).nextValue()) :?> JSONObject))
            if cache then
                ignore (this.storage.put(name, result))
            jret <- result
            jflow <- 1
        jret
    
    member this.request(url: string, body: string, method_: string, contentType: string, result: string, error: string, continuation: GDNode[]) : unit =
        let mutable token : int = this.generation
        let mutable worker : Thread = (new Thread((new GDInstructionState_jAnon2(this, url, method_, contentType, body, token, result, continuation, error)), "GD request"))
        ignore (worker.setDaemon(true))
        worker.start()
        ()


[<AllowNullLiteral>]
type Swipe =
    [<DefaultValue(false)>] val mutable enabled : bool
    [<DefaultValue(false)>] val mutable active : bool
    [<DefaultValue(false)>] val mutable pointer : int
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable end_ : int64
    [<DefaultValue(false)>] val mutable endFrame : int64
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] val mutable lastX : int
    [<DefaultValue(false)>] val mutable lastY : int
    [<DefaultValue(false)>] val mutable layer : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Swipe.jclinitDone then
            Swipe.jclinitDone <- true
            Swipe.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Swipe()
    member this.jfields_Swipe() : unit =
        this.endFrame <- int64 (-1)
        this.layer <- ""
        ()
    
    member this.begin_(pointer: int, point: GPoint, now: int64) : unit =
        let mutable jflow = 0
        if (not (this.enabled)) || this.active then
            jflow <- 1
        if jflow = 0 then
            this.active <- true
            this.pointer <- pointer
            this.start <- now
            this.x <- point.getX()
            this.y <- point.getY()
            this.lastX <- this.x
            this.lastY <- this.y
    
    member this.move(pointer: int, point: GPoint, ended: bool, now: int64, frame: int64) : unit =
        let mutable jflow = 0
        if (not (this.active)) || (pointer <> this.pointer) then
            jflow <- 1
        if jflow = 0 then
            this.lastX <- point.getX()
            this.lastY <- point.getY()
            if ended then
                this.active <- false
                this.end_ <- now
                this.endFrame <- frame
    
    member this.measure(expression: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable dx : int = this.lastX - this.x
        let mutable dy : int = this.lastY - this.y
        let mutable length : float = JMath.ceil(JMath.hypot(float (dx), float (dy)))
        let jsw1 = JString.replace(JString.replace(JString.substring(expression, (JString.lastIndexOf(expression, int (':')) + 1)), "this.gdUtil.", ""), "()", "")
        let mutable jfall1 = false
        if jflow = 0 && (jfall1 || jsw1 = "StartPointX") then
            jret <- float (this.x)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "StartPointY") then
            jret <- float (this.y)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "EndPointX") then
            jret <- float (this.lastX)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "EndPointY") then
            jret <- float (this.lastY)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "DirectionX") then
            jret <- float (dx)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "DirectionY") then
            jret <- float (dy)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "DirectionNormX") then
            jret <- (if length = (0.0) then 0.0 else (float (dx)) / length)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "DirectionNormY") then
            jret <- (if length = (0.0) then 0.0 else (float (dy)) / length)
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "Length") then
            jret <- length
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "Angle") then
            jret <- JMath.toDegrees(JMath.atan2(float (dy), float (dx)))
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || not (false || jsw1 = "StartPointX" || jsw1 = "StartPointY" || jsw1 = "EndPointX" || jsw1 = "EndPointY" || jsw1 = "DirectionX" || jsw1 = "DirectionY" || jsw1 = "DirectionNormX" || jsw1 = "DirectionNormY" || jsw1 = "Length" || jsw1 = "Angle")) then
            raise ((new JIllegalArgumentException(expression)))
            jfall1 <- true
        if jflow = 100001 then jflow <- 0
        jret
    
    member this.average(diagonal: bool) : string =
        let mutable index : int = JMath.floorMod(JR.d2i(float (JMath.floor(((this.measure("Angle") / (float (((if diagonal then 45 else 90))))) + 0.5)))), (if diagonal then 8 else 4))
        (if diagonal then ([| "RIGHT"; "DOWN-RIGHT"; "DOWN"; "DOWN-LEFT"; "LEFT"; "UP-LEFT"; "UP"; "UP-RIGHT" |] : string[]).[index] else ([| "RIGHT"; "DOWN"; "LEFT"; "UP" |] : string[]).[index])
    
    member this.value(function_: string, now: int64) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable dx : int = this.lastX - this.x
        let mutable dy : int = this.lastY - this.y
        let jsw2 = JString.replace(JString.substring(function_, (JString.lastIndexOf(function_, int (':')) + 1)), "this.gdUtil.", "")
        let mutable jfall2 = false
        if jflow = 0 && (jfall2 || jsw2 = "StartX") then
            jret <- float (this.x)
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "StartY") then
            jret <- float (this.y)
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "EndX") then
            jret <- float ((if this.active then 0 else this.lastX))
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "EndY") then
            jret <- float ((if this.active then 0 else this.lastY))
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "DistanceX") then
            jret <- float (JMath.abs(dx))
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "DistanceY") then
            jret <- float (JMath.abs(dy))
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "Distance") then
            jret <- JMath.sqrt(((float (dx) * (float (dx))) + (float (dy) * (float (dy)))))
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "Angle") then
            jret <- JMath.toDegrees(JMath.atan2(float (dy), float (dx)))
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "Duration") then
            jret <- (float ((((if this.active then now else this.end_)) - this.start))) * 0.001
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || not (false || jsw2 = "StartX" || jsw2 = "StartY" || jsw2 = "EndX" || jsw2 = "EndY" || jsw2 = "DistanceX" || jsw2 = "DistanceY" || jsw2 = "Distance" || jsw2 = "Angle" || jsw2 = "Duration")) then
            raise ((new JIllegalArgumentException(function_)))
            jfall2 <- true
        if jflow = 100002 then jflow <- 0
        jret
    
    member this.direction(expected: string) : bool =
        let mutable dx : int = this.lastX - this.x
        let mutable dy : int = this.lastY - this.y
        JString.equals(expected, (if JMath.abs(dx) > JMath.abs(dy) then ((if dx < 0 then "Left" else "Right")) else ((if dy < 0 then "Up" else "Down"))))


[<AllowNullLiteral>]
type Orbit =
    [<DefaultValue(false)>] val mutable quantity : float
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable radiusX : float
    [<DefaultValue(false)>] val mutable radiusY : float
    [<DefaultValue(false)>] val mutable spin : float
    [<DefaultValue(false)>] val mutable angle : float
    [<DefaultValue(false)>] val mutable depth : int
    [<DefaultValue(false)>] val mutable fillGap : bool
    [<DefaultValue(false)>] val mutable offsets : WeakHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Orbit.jclinitDone then
            Orbit.jclinitDone <- true
            Orbit.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Orbit()
    member this.jfields_Orbit() : unit =
        this.offsets <- (new WeakHashMap())
        ()
    
    member this.animate(state: GDInstructionState, center: GDGameLayer, factory: GDExtensionObjectList, seconds: float) : unit =
        let mutable children : ArrayList = (new ArrayList())
        let mutable index : int = 0
        while index < factory.instances.size() do
            let mutable child : GDGameLayer = (box (factory.instances.get(index)) :?> GDGameLayer)
            if (not (child.isDestroyed())) && center.linkedGDGameLayerList.contains(child) then
                ignore (children.add(child))
            index <- index + 1
        let mutable count : int = JMath.max(0, JR.d2i(float (this.quantity)))
        let mutable changed : bool = count <> children.size()
        while children.size() > count do
            let mutable removed : GDGameLayer = (box (children.remove((children.size() - 1))) :?> GDGameLayer)
            ignore (center.linkedGDGameLayerList.remove(removed))
            ignore (removed.linkedGDGameLayerList.remove(center))
            ignore (this.offsets.remove(removed))
            removed.setDestroyed(true)
        while children.size() < count do
            let mutable child : GDGameLayer = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName)
            ignore (center.linkedGDGameLayerList.add(child))
            ignore (child.linkedGDGameLayerList.add(center))
            ignore (children.add(child))
        this.angle <- (this.angle + (this.speed * seconds)) % (360.0)
        let mutable index : int = 0
        while index < count do
            let mutable child : GDGameLayer = (box (children.get(index)) :?> GDGameLayer)
            if (not (this.offsets.containsKey(child))) || (changed && this.fillGap) then
                ignore (this.offsets.put(child, Double.valueOf(((360.0 * (float ((index + 1)))) / (float (count))))))
            let mutable radians : float = JMath.toRadians((this.angle + ((box (this.offsets.get(child)) :?> Double)).doubleValue()))
            let mutable x : int = center.getXP() + int (JMath.round((((float ((center.gdObject.width - child.gdObject.width))) * 0.5) + (this.radiusX * JMath.cos(radians)))))
            let mutable y : int = center.getYP() + int (JMath.round((((float ((center.gdObject.height - child.gdObject.height))) * 0.5) + (this.radiusY * JMath.sin(radians)))))
            let mutable z : int = center.getZP() + this.depth
            let mutable reorder : bool = child.getZP() <> z
            child.setPosition(x, y, z)
            child.gdObject.zOrder <- z
            child.updateGDObject(0L)
            if reorder then
                state.updateDepth(child)
            if this.spin <> (0.0) then
                state.eventForces.rotate(child, (this.spin * seconds))
            index <- index + 1


[<AllowNullLiteral>]
type Drag =
    [<DefaultValue(false)>] val mutable layer : GDGameLayer
    [<DefaultValue(false)>] val mutable behavior : string
    [<DefaultValue(false)>] val mutable offsetX : int
    [<DefaultValue(false)>] val mutable offsetY : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Drag.jclinitDone then
            Drag.jclinitDone <- true
            Drag.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layer: GDGameLayer, behavior: string, x: int, y: int) as this =
        {  }
        then
            this.jctor1(layer, behavior, x, y)
    member this.jctor1(layer: GDGameLayer, behavior: string, x: int, y: int) : unit =
        this.layer <- layer
        this.behavior <- behavior
        this.offsetX <- x - layer.getXP()
        this.offsetY <- y - layer.getYP()
        ()


[<AllowNullLiteral>]
type DragOrigin =
    [<DefaultValue(false)>] val mutable anyType : GDObject
    [<DefaultValue(false)>] val mutable behavior : string
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not DragOrigin.jclinitDone then
            DragOrigin.jclinitDone <- true
            DragOrigin.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layer: GDGameLayer, behavior: string) as this =
        {  }
        then
            this.jctor1(layer, behavior)
    member this.jctor1(layer: GDGameLayer, behavior: string) : unit =
        this.anyType <- layer.gdObject
        this.behavior <- behavior
        this.x <- layer.getXP()
        this.y <- layer.getYP()
        ()


[<AllowNullLiteral>]
type OrientationSource =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not OrientationSource.jclinitDone then
            OrientationSource.jclinitDone <- true
            OrientationSource.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    abstract update : state: GDInstructionState * listening: bool -> unit
    default this.update(state: GDInstructionState, listening: bool) : unit =
        ()


[<AllowNullLiteral>]
type ObjectTimer =
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable pausedAt : int64
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not ObjectTimer.jclinitDone then
            ObjectTimer.jclinitDone <- true
            ObjectTimer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_ObjectTimer() : unit =
        this.pausedAt <- int64 (-1)
        ()
    
    new (now: int64) as this =
        {  }
        then
            this.jfields_ObjectTimer()
            this.jctor1(now)
    member this.jctor1(now: int64) : unit =
        this.start <- now
        ()
    
    member this.elapsed(now: int64) : int64 =
        ((if this.pausedAt < (0L) then now else this.pausedAt)) - this.start


[<AllowNullLiteral>]
type DeferredCall =
    [<DefaultValue(false)>] val mutable due : int64
    [<DefaultValue(false)>] val mutable action : Runnable
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not DeferredCall.jclinitDone then
            DeferredCall.jclinitDone <- true
            DeferredCall.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (due: int64, action: Runnable) as this =
        {  }
        then
            this.jctor1(due, action)
    member this.jctor1(due: int64, action: Runnable) : unit =
        this.due <- due
        this.action <- action
        ()


[<AllowNullLiteral>]
type LinkedPress =
    [<DefaultValue(false)>] val mutable slots : GDGameLayer[]
    [<DefaultValue(false)>] val mutable sourceSlot : int
    [<DefaultValue(false)>] val mutable targetSlot : int
    [<DefaultValue(false)>] val mutable previousSource : GDGameLayer
    [<DefaultValue(false)>] val mutable previousTarget : GDGameLayer
    [<DefaultValue(false)>] val mutable previousPicks : HashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not LinkedPress.jclinitDone then
            LinkedPress.jclinitDone <- true
            LinkedPress.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (slots: GDGameLayer[], sourceSlot: int, targetSlot: int, picks: HashMap) as this =
        {  }
        then
            this.jctor1(slots, sourceSlot, targetSlot, picks)
    member this.jctor1(slots: GDGameLayer[], sourceSlot: int, targetSlot: int, picks: HashMap) : unit =
        this.slots <- slots
        this.sourceSlot <- sourceSlot
        this.targetSlot <- targetSlot
        this.previousSource <- slots.[sourceSlot]
        this.previousTarget <- slots.[targetSlot]
        this.previousPicks <- (new HashMap(picks))
        ()


[<AllowNullLiteral>]
type Attachment =
    [<DefaultValue(false)>] val mutable base_ : GDGameLayer
    [<DefaultValue(false)>] val mutable dx : int
    [<DefaultValue(false)>] val mutable dy : int
    [<DefaultValue(false)>] val mutable start : int
    [<DefaultValue(false)>] val mutable offset : int
    [<DefaultValue(false)>] val mutable baseX : float32
    [<DefaultValue(false)>] val mutable baseY : float32
    [<DefaultValue(false)>] val mutable lastX : float32
    [<DefaultValue(false)>] val mutable lastY : float32
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Attachment.jclinitDone then
            Attachment.jclinitDone <- true
            Attachment.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (child: GDGameLayer, base_: GDGameLayer) as this =
        {  }
        then
            this.jctor1(child, base_)
    member this.jctor1(child: GDGameLayer, base_: GDGameLayer) : unit =
        this.base_ <- base_
        this.start <- int (base_.gdObject.Angle())
        this.baseX <- JMath.max(0.0001f, JMath.abs(base_.gdObject.scaleX))
        this.baseY <- JMath.max(0.0001f, JMath.abs(base_.gdObject.scaleY))
        this.lastX <- this.baseX
        this.lastY <- this.baseY
        this.offset <- (int (child.gdObject.Angle())) - this.start
        this.dx <- child.gdObject.CenterX() - base_.gdObject.CenterX()
        this.dy <- child.gdObject.CenterY() - base_.gdObject.CenterY()
        ()
    
    member this.apply(child: GDGameLayer) : unit =
        let mutable angle : int = int (this.base_.gdObject.Angle())
        let mutable radians : float = JMath.toRadians(float (angle - this.start))
        let mutable cos : float = JMath.cos(radians)
        let mutable sin : float = JMath.sin(radians)
        let mutable sx : float32 = JMath.max(0.0001f, JMath.abs(this.base_.gdObject.scaleX))
        let mutable sy : float32 = JMath.max(0.0001f, JMath.abs(this.base_.gdObject.scaleY))
        let mutable dx : float = float (((float32 (this.dx)) * sx) / this.baseX)
        let mutable dy : float = float (((float32 (this.dy)) * sy) / this.baseY)
        if (sx <> this.lastX) || (sy <> this.lastY) then
            child.gdObject.scaleX <- child.gdObject.scaleX * (sx / this.lastX)
            child.gdObject.scaleY <- child.gdObject.scaleY * (sy / this.lastY)
            child.updateSize()
            this.lastX <- sx
            this.lastY <- sy
        child.setPosition(((this.base_.gdObject.CenterX() + int (JMath.round(((dx * cos) - (dy * sin))))) - (child.gdObject.width / 2)), ((this.base_.gdObject.CenterY() + int (JMath.round(((dx * sin) + (dy * cos))))) - (child.gdObject.height / 2)), child.getZP())
        child.gdObject.setAngle(int16 ((angle + this.offset)), child)
        child.updateGDObject(0L)
        ()


[<AllowNullLiteral>]
type Fade =
    [<DefaultValue(false)>] val mutable channels : HashMap
    [<DefaultValue(false)>] val mutable index : int
    [<DefaultValue(false)>] val mutable channel : GDGlobals_Channel
    [<DefaultValue(false)>] val mutable initial : int
    [<DefaultValue(false)>] val mutable target : int
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable duration : int64
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Fade.jclinitDone then
            Fade.jclinitDone <- true
            Fade.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_Fade() : unit =
        this.start <- JSystem.currentTimeMillis()
        ()
    
    new (channels: HashMap, index: int, target: int, duration: int64) as this =
        {  }
        then
            this.jfields_Fade()
            this.jctor1(channels, index, target, duration)
    member this.jctor1(channels: HashMap, index: int, target: int, duration: int64) : unit =
        this.channels <- channels
        this.index <- index
        this.channel <- (box (channels.get(Integer.valueOf(index))) :?> GDGlobals_Channel)
        this.initial <- this.channel.volume
        this.target <- JMath.max(0, JMath.min(100, target))
        this.duration <- duration
        ()
    
    member this.step(now: int64) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (JR.same(((box (this.channels.get(Integer.valueOf(this.index))) :?> GDGlobals_Channel)), this.channel)) then
            jret <- true
            jflow <- 1
        if jflow = 0 then
            let mutable ratio : float = (if this.duration <= (0L) then 1.0 else JMath.min(1.0, ((float (JMath.max(0L, (now - this.start)))) / float (this.duration))))
            let mutable volume : int = int (JMath.round(((float (this.initial)) + ((float ((this.target - this.initial))) * ratio))))
            this.channel.setVolume(volume)
            this.channel.volumeFraction <- 0.0
            jret <- ratio >= (1.0)
            jflow <- 1
        jret


[<AllowNullLiteral>]
type Response =
    [<DefaultValue(false)>] val mutable generation : int
    [<DefaultValue(false)>] val mutable destination : string
    [<DefaultValue(false)>] val mutable body : string
    [<DefaultValue(false)>] val mutable continuation : GDNode[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Response.jclinitDone then
            Response.jclinitDone <- true
            Response.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (generation: int, destination: string, body: string, continuation: GDNode[]) as this =
        {  }
        then
            this.jctor1(generation, destination, body, continuation)
    member this.jctor1(generation: int, destination: string, body: string, continuation: GDNode[]) : unit =
        this.continuation <- continuation
        this.generation <- generation
        this.destination <- destination
        this.body <- body
        ()


[<AllowNullLiteral>]
type GDInstructionState_jAnon1 =
    [<DefaultValue(false)>] val mutable jouter : GDInstructionState
    [<DefaultValue(false)>] val mutable jc_action : GDNode
    new (jouter: GDInstructionState, jc_action: GDNode) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_action <- jc_action
            ()
    member this.run() : unit =
        try
            ignore (this.jc_action.process_())
        with jex ->
            match JR.throwable(jex) with
            | :? JException as failure ->
                raise ((new JIllegalStateException(failure)))
            | _ -> reraise ()
    interface Runnable with
        member this.run() : unit = this.run()


[<AllowNullLiteral>]
type GDInstructionState_jAnon2 =
    [<DefaultValue(false)>] val mutable jouter : GDInstructionState
    [<DefaultValue(false)>] val mutable jc_url : string
    [<DefaultValue(false)>] val mutable jc_method : string
    [<DefaultValue(false)>] val mutable jc_contentType : string
    [<DefaultValue(false)>] val mutable jc_body : string
    [<DefaultValue(false)>] val mutable jc_token : int
    [<DefaultValue(false)>] val mutable jc_result : string
    [<DefaultValue(false)>] val mutable jc_continuation : GDNode[]
    [<DefaultValue(false)>] val mutable jc_error : string
    new (jouter: GDInstructionState, jc_url: string, jc_method: string, jc_contentType: string, jc_body: string, jc_token: int, jc_result: string, jc_continuation: GDNode[], jc_error: string) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_url <- jc_url
            this.jc_method <- jc_method
            this.jc_contentType <- jc_contentType
            this.jc_body <- jc_body
            this.jc_token <- jc_token
            this.jc_result <- jc_result
            this.jc_continuation <- jc_continuation
            this.jc_error <- jc_error
            ()
    member this.run() : unit =
        try
            let mutable connection : HttpURLConnection = (box ((new URL(this.jc_url)).openConnection()) :?> HttpURLConnection)
            try
                ignore (connection.setConnectTimeout(10000))
                ignore (connection.setReadTimeout(15000))
                ignore (connection.setRequestMethod((if JString.length(this.jc_method) = 0 then "GET" else this.jc_method)))
                ignore (connection.setRequestProperty("Content-Type", (if JString.length(this.jc_contentType) = 0 then "application/x-www-form-urlencoded" else this.jc_contentType)))
                if (JString.length(this.jc_body) <> 0) && (not (JString.equalsIgnoreCase("GET", connection.getRequestMethod()))) then
                    ignore (connection.setDoOutput(true))
                    let mutable output : OutputStream = connection.getOutputStream()
                    try
                        ignore (output.write(JString.getBytes(this.jc_body, "UTF-8")))
                    finally
                        output.close()
                let mutable input : InputStream = connection.getInputStream()
                try
                    let mutable data : ByteArrayOutputStream = (new ByteArrayOutputStream())
                    let mutable buffer : sbyte[] = (Array.zeroCreate<sbyte> (4096))
                    let mutable length : int = 0
                    while ((length <- input.read(buffer); length)) <> (-1) do
                        ignore (data.write(buffer, 0, length))
                    ignore (this.jouter.responses.add((new Response(this.jc_token, this.jc_result, data.toString("UTF-8"), this.jc_continuation))))
                finally
                    input.close()
            finally
                ignore (connection.disconnect())
        with jex ->
            match JR.throwable(jex) with
            | :? JException as problem ->
                ignore (this.jouter.responses.add((new Response(this.jc_token, this.jc_error, problem.ToString(), this.jc_continuation))))
            | _ -> reraise ()
    interface Runnable with
        member this.run() : unit = this.run()



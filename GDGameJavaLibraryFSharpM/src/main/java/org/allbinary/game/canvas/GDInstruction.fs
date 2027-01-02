namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDInstruction =
    inherit GDInstructionOperands
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable parameters : string[]
    [<DefaultValue(false)>] val mutable inverted : bool
    [<DefaultValue(false)>] val mutable channels : BasicArrayList[]
    [<DefaultValue(false)>] val mutable seenSubmissions : int
    [<DefaultValue(false)>] val mutable creationBindings : ArrayList
    [<DefaultValue(false)>] val mutable orbitDefaults : Orbit
    [<DefaultValue(false)>] val mutable namedObjects : HashMap
    [<DefaultValue(false)>] val mutable dungeonImages : HashMap
    [<DefaultValue(false)>] val mutable sliceImages : HashMap
    [<DefaultValue(false)>] val mutable recolorImages : GDWorldImage[][]
    [<DefaultValue(false)>] val mutable recolorNames : string[][]
    [<DefaultValue(false)>] val mutable targetCollision : int
    [<DefaultValue(false)>] val mutable maskAnchorX : float
    [<DefaultValue(false)>] val mutable maskAnchorY : float
    [<DefaultValue(false)>] val mutable collisionContext : GDGameLayer[]
    [<DefaultValue(false)>] val mutable createSource : GDGameLayer[]
    [<DefaultValue(false)>] val mutable collisionActionOffset : int
    [<DefaultValue(false)>] val mutable choiceBounds : int[]
    [<DefaultValue(false)>] val mutable choiceName : string
    [<DefaultValue(false)>] val mutable selectionBoxes : GDExtensionObjectList[]
    [<DefaultValue(false)>] val mutable boxColor : int
    [<DefaultValue(false)>] val mutable drawingStyle : bool
    [<DefaultValue(false)>] val mutable roomView : bool
    [<DefaultValue(false)>] val mutable initialMotionSetting : float
    [<DefaultValue(false)>] val mutable floodTiles : GDExtensionObjectList[]
    [<DefaultValue(false)>] val mutable bubble : GDChatBubble
    [<DefaultValue(false)>] val mutable bubbleText : GDExtensionObjectList[]
    [<DefaultValue(false)>] val mutable bubbleInitial : string[]
    [<DefaultValue(false)>] val mutable resultNode : int
    [<DefaultValue(false)>] val mutable saveBindings : Definition
    [<DefaultValue(false)>] val mutable sceneConditionArguments : int
    [<DefaultValue(false)>] val mutable noticeDistance : float
    [<DefaultValue(false)>] val mutable noticeSeconds : float
    [<DefaultValue(false)>] val mutable directoryResult : string
    [<DefaultValue(false)>] val mutable testerControls : string[][]
    [<DefaultValue(false)>] val mutable testerWidth : int
    [<DefaultValue(false)>] val mutable testerHeight : int
    [<DefaultValue(false)>] val mutable testerSceneWidth : int
    [<DefaultValue(false)>] val mutable testerSceneHeight : int
    [<DefaultValue(false)>] val mutable absorptionSource : int
    [<DefaultValue(false)>] val mutable absorptionTarget : int
    [<DefaultValue(false)>] val mutable numberFilters : ArrayList
    [<DefaultValue(false)>] val mutable stringFilters : ArrayList
    [<DefaultValue(false)>] val mutable captionFilters : ArrayList
    [<DefaultValue(false)>] val mutable behaviorExpressions : HashMap
    [<DefaultValue(false)>] val mutable behaviorAction : bool
    [<DefaultValue(false)>] val mutable behaviorDefaults : string[]
    [<DefaultValue(false)>] val mutable accumulatedForce : bool
    [<DefaultValue(false)>] val mutable healthDefaults : string[][]
    [<DefaultValue(false)>] val mutable swipeSeconds : float
    [<DefaultValue(false)>] val mutable swipeDistance : float
    [<DefaultValue(false)>] val mutable pointerFilter : bool
    [<DefaultValue(false)>] val mutable buttonFilter : string
    [<DefaultValue(false)>] val mutable buttonInverted : bool
    [<DefaultValue(false)>] val mutable originX : float
    [<DefaultValue(false)>] val mutable originY : float
    [<DefaultValue(false)>] val mutable objectSlot : int
    [<DefaultValue(false)>] val mutable createdOrbitTarget : bool
    [<DefaultValue(false)>] val mutable fieldCellWidth : int
    [<DefaultValue(false)>] val mutable fieldCellHeight : int
    [<DefaultValue(false)>] val mutable newestStackMember : bool
    [<DefaultValue(false)>] val mutable platformCollisionSelection : bool
    [<DefaultValue(false)>] val mutable collisionSlot : int
    [<DefaultValue(false)>] val mutable iteratedCollisionTarget : bool
    [<DefaultValue(false)>] val mutable pairSelection : bool
    [<DefaultValue(false)>] val mutable movingPair : bool
    [<DefaultValue(false)>] val mutable pairFrame : int64
    [<DefaultValue(false)>] val mutable previousPairX : int
    [<DefaultValue(false)>] val mutable previousPairY : int
    [<DefaultValue(false)>] val mutable unlinkOnDelete : bool
    [<DefaultValue(false)>] val mutable cameraPointer : int
    [<DefaultValue(false)>] val mutable previousPointerX : int
    [<DefaultValue(false)>] val mutable previousPointerY : int
    [<DefaultValue(false)>] val mutable distanceTargets : bool
    [<DefaultValue(false)>] val mutable spawnTarget : GDExtensionObjectList[]
    [<DefaultValue(false)>] val mutable rayMasks : RayMask[]
    [<DefaultValue(false)>] static val mutable private jcell_NO_PICK : GDGameLayer[]
    static member NO_PICK with get() : GDGameLayer[] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_PICK) and set (jvalue: GDGameLayer[]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_PICK <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_ORBIT : Orbit
    static member NO_ORBIT with get() : Orbit = (GDInstruction.jclinit(); GDInstruction.jcell_NO_ORBIT) and set (jvalue: Orbit) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_ORBIT <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_RECOLOR_IMAGES : GDWorldImage[][]
    static member NO_RECOLOR_IMAGES with get() : GDWorldImage[][] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_RECOLOR_IMAGES) and set (jvalue: GDWorldImage[][]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_RECOLOR_IMAGES <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_RECOLOR_NAMES : string[][]
    static member NO_RECOLOR_NAMES with get() : string[][] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_RECOLOR_NAMES) and set (jvalue: string[][]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_RECOLOR_NAMES <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_SAVE_BINDINGS : Definition
    static member NO_SAVE_BINDINGS with get() : Definition = (GDInstruction.jclinit(); GDInstruction.jcell_NO_SAVE_BINDINGS) and set (jvalue: Definition) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_SAVE_BINDINGS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_TESTER_CONTROLS : string[][]
    static member NO_TESTER_CONTROLS with get() : string[][] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_TESTER_CONTROLS) and set (jvalue: string[][]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_TESTER_CONTROLS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_DEFAULTS : string[]
    static member NO_DEFAULTS with get() : string[] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_DEFAULTS) and set (jvalue: string[]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_DEFAULTS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_HEALTH_DEFAULTS : string[][]
    static member NO_HEALTH_DEFAULTS with get() : string[][] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_HEALTH_DEFAULTS) and set (jvalue: string[][]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_HEALTH_DEFAULTS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_CONTACT : float[]
    static member NO_CONTACT with get() : float[] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_CONTACT) and set (jvalue: float[]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_CONTACT <- jvalue)
    static member BOMB_CELL : int = 48
    static member BOMB_CLEARANCE : int = 59
    static member BOMB_DEPTH : int = 10
    [<DefaultValue(false)>] static val mutable private jcell_NO_MASKS : RayMask[]
    static member NO_MASKS with get() : RayMask[] = (GDInstruction.jclinit(); GDInstruction.jcell_NO_MASKS) and set (jvalue: RayMask[]) = (GDInstruction.jclinit(); GDInstruction.jcell_NO_MASKS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInstruction.jclinitDone then GDInstruction.jclinitRun()
    static member private jclinitRun() : unit =
        GDInstruction.jclinitDone <- true
        try GDInstruction.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDInstruction.jcell_NO_PICK <- (Array.zeroCreate<GDGameLayer> (0))
        GDInstruction.jcell_NO_ORBIT <- (new Orbit())
        GDInstruction.jcell_NO_RECOLOR_IMAGES <- (JR.newArray2<GDWorldImage>(0, 0))
        GDInstruction.jcell_NO_RECOLOR_NAMES <- (JR.newArray2<string>(0, 0))
        GDInstruction.jcell_NO_SAVE_BINDINGS <- (new Definition())
        GDInstruction.jcell_NO_TESTER_CONTROLS <- (JR.newArray2<string>(0, 0))
        GDInstruction.jcell_NO_DEFAULTS <- (Array.zeroCreate<string> (0))
        GDInstruction.jcell_NO_HEALTH_DEFAULTS <- (JR.newArray2<string>(0, 0))
        GDInstruction.jcell_NO_CONTACT <- (Array.zeroCreate<float> (0))
        GDInstruction.jcell_NO_MASKS <- (Array.zeroCreate<RayMask> (0))
        ()
    member this.jfields_GDInstruction() : unit =
        this.creationBindings <- (new ArrayList())
        this.orbitDefaults <- GDInstruction.NO_ORBIT
        this.namedObjects <- (new HashMap())
        this.dungeonImages <- (new HashMap())
        this.sliceImages <- (new HashMap())
        this.recolorImages <- GDInstruction.NO_RECOLOR_IMAGES
        this.recolorNames <- GDInstruction.NO_RECOLOR_NAMES
        this.targetCollision <- -1
        this.collisionContext <- GDInstruction.NO_PICK
        this.createSource <- GDInstruction.NO_PICK
        this.collisionActionOffset <- -1
        this.choiceBounds <- (Array.zeroCreate<int> (0))
        this.choiceName <- ""
        this.selectionBoxes <- (Array.zeroCreate<GDExtensionObjectList> (0))
        this.floodTiles <- (Array.zeroCreate<GDExtensionObjectList> (0))
        this.bubble <- GDChatBubble.NONE
        this.bubbleText <- (Array.zeroCreate<GDExtensionObjectList> (0))
        this.bubbleInitial <- (Array.zeroCreate<string> (0))
        this.resultNode <- -1
        this.saveBindings <- GDInstruction.NO_SAVE_BINDINGS
        this.sceneConditionArguments <- -1
        this.directoryResult <- ""
        this.testerControls <- GDInstruction.NO_TESTER_CONTROLS
        this.absorptionSource <- -1
        this.absorptionTarget <- -1
        this.numberFilters <- (new ArrayList())
        this.stringFilters <- (new ArrayList())
        this.captionFilters <- (new ArrayList())
        this.behaviorExpressions <- (new HashMap())
        this.behaviorDefaults <- GDInstruction.NO_DEFAULTS
        this.healthDefaults <- GDInstruction.NO_HEALTH_DEFAULTS
        this.buttonFilter <- ""
        this.objectSlot <- -1
        this.collisionSlot <- -1
        this.pairFrame <- int64 (-1)
        this.cameraPointer <- -1
        this.spawnTarget <- (Array.zeroCreate<GDExtensionObjectList> (1))
        this.rayMasks <- GDInstruction.NO_MASKS
        ()
    
    new (scene: GDSceneGlobals, game: GDGlobals, channels: BasicArrayList[], type_: string, inverted: bool, parameters: string[]) as this =
        GDInstruction.jclinit()
        { inherit GDInstructionOperands(scene, game) }
        then
            this.jfields_GDInstruction()
            this.jctor1(scene, game, channels, type_, inverted, parameters)
    member this.jctor1(scene: GDSceneGlobals, game: GDGlobals, channels: BasicArrayList[], type_: string, inverted: bool, parameters: string[]) : unit =
        ()
        this.type_ <- type_
        if ((((JString.equals("DialogueTree::KeyPressed", type_) || JString.equals("DialogueTree::KeyReleased", type_)) || JString.equals("KeyFromTextPressed", type_)) || JString.equals("KeyFromTextReleased", type_)) || JString.equals("AnyKeyPressed", type_)) || JString.equals("AnyKeyReleased", type_) then
            GDGameInputProcessor.registerLetterInput(scene)
        this.inverted <- inverted
        this.channels <- channels
        this.parameters <- parameters
        ()
    
    member this.isSubmitted(layer: GDGameLayer) : bool =
        let mutable submissions : int = GDTextInputFocus.getInstance().submissions(layer)
        let mutable submitted : bool = submissions > this.seenSubmissions
        this.seenSubmissions <- submissions
        submitted
    
    member this.withDungeonObject(name: string, image: string, binding: GDExtensionObjectList) : GDInstruction =
        ignore (this.dungeonImages.put(name, image))
        this.withNamedObject(name, binding)
    
    member this.withRecolorFrames(names: string[][]) : GDInstruction =
        this.recolorNames <- names
        this
    
    member this.recolor(layer: GDGameLayer) : unit =
        if this.recolorImages.Length = 0 then
            if this.recolorNames.Length = 0 then
                raise ((new JIllegalStateException((JR.nn("Missing Recolorizer frames ") + JR.nn(layer.gdObject.name)))))
            let mutable images : GDWorldImage[][] = (Array.zeroCreate<GDWorldImage[]> (this.recolorNames.Length))
            let mutable i : int = 0
            while i < this.recolorNames.Length do
                let mutable names : string[] = this.recolorNames.[i]
                if names.Length = 0 then
                    raise ((new JIllegalStateException((JR.nn("Empty Recolorizer animation ") + JR.str(i)))))
                images.[i] <- (Array.zeroCreate<GDWorldImage> (names.Length))
                let mutable j : int = 0
                while j < names.Length do
                    images.[i].[j] <- this.state.worldImage(names.[j]).[0]
                    j <- j + 1
                i <- i + 1
            this.recolorImages <- images
        let mutable from : int = GDInstruction.tintColor(this.s(2))
        let mutable to_ : int = (if JString.contains(this.p(3), "RandomColor::") then this.util.Random(0xffffff) else GDInstruction.tintColor(this.s(3)))
        layer.recolorizer <- (new GDRecolorizer(layer.recolorizer, this.recolorImages, (new Rule(from, to_, this.n(4), this.n(5), this.n(6)))))
    
    member this.withSliceSource(name: string, resource: string) : GDInstruction =
        ignore (this.sliceImages.put(name, resource))
        this
    
    member this.sliceObjects(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable factory : GDExtensionObjectList = (box (this.namedObjects.get(this.p(2))) :?> GDExtensionObjectList)
        if (JR.same(factory, null)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.collect(this.p(1), this.selection)
            if this.selection.isEmpty() then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable source : GDGameLayer = this.sourceLayer(this.selection)
                if ((JR.same(source, null))) || (not (source.isVisible())) then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    let mutable path : string = (box (this.sliceImages.get(source.gdObject.name)) :?> string)
                    if ((JR.same(path, null))) || JString.isEmpty(path) then
                        jret <- false
                        jflow <- 1
                    if jflow = 0 then
                        let mutable image : Image = GDWorldImage.load(path)
                        let mutable width : int = source.gdObject.width
                        let mutable height : int = source.gdObject.height
                        let mutable columns : int = JMath.max(1, JR.d2i(float (this.n(3))))
                        let mutable rows : int = JMath.max(1, JR.d2i(float (this.n((if JString.isEmpty(this.p(6)) then 4 else 6)))))
                        let mutable dx : int = JMath.max(1, JMath.round((float32 (width) / (float32 (columns)))))
                        let mutable dy : int = JMath.max(1, JMath.round((float32 (height) / (float32 (rows)))))
                        let mutable pixels : int[] = (Array.zeroCreate<int> (image.getWidth() * image.getHeight()))
                        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight())
                        let mutable surface : GDWorldImage[] = ([| (new GDWorldImage(Image.createRGBImage(([| 0xffffffff |] : int[]), 1, 1, true))) |] : GDWorldImage[])
                        let mutable created : bool = false
                        let mutable y : int = 0
                        while jflow = 0 && (y < height) do
                            let mutable h : int = JMath.min((height - y), dy)
                            let mutable scan : int = (JR.idiv(((y + (h / 2)) * image.getHeight()), height)) * image.getWidth()
                            let mutable x : int = 0
                            while jflow = 0 && (x < width) do
                                let mutable w : int = JMath.min((width - x), dx)
                                let mutable pixel : int = pixels.[scan + (JR.idiv(((x + (w / 2)) * image.getWidth()), width))]
                                if (int (uint32 (pixel) >>> 24)) = 0 then
                                    jflow <- 200004
                                if jflow = 0 then
                                    let mutable part : GDGameLayer = factory.create(this.state, (source.gdObject.X() + x), (source.gdObject.Y() + y), source.gdObject.gdLayerName)
                                    part.gdObject.updateSize(w, h)
                                    part.updateSize()
                                    part.worldImage <- surface
                                    part.gdObject.basicColor <- this.util.createTint(pixel)
                                    part.setBasicColor(part.gdObject.basicColor)
                                    ignore (part.linkedGDGameLayerList.add(source))
                                    ignore (source.linkedGDGameLayerList.add(part))
                                    this.pick(picked, part)
                                    created <- true
                                if jflow = 200004 then jflow <- 0
                                if jflow = 0 then x <- x + dx
                            if jflow = 100004 then jflow <- 0
                            if jflow = 200003 then jflow <- 0
                            if jflow = 0 then y <- y + dy
                        if jflow = 100003 then jflow <- 0
                        if jflow = 0 then
                            jret <- created
                            jflow <- 1
        jret
    
    member this.withNamedObject(name: string, binding: GDExtensionObjectList) : GDInstruction =
        ignore (this.namedObjects.put(name, binding))
        this
    
    member this.withMaskAnchor(x: float, y: float) : GDInstruction =
        this.maskAnchorX <- x
        this.maskAnchorY <- y
        this
    
    member this.withCreateSource(context: GDGameLayer[]) : GDInstruction =
        this.createSource <- context
        this
    
    member this.withCollisionActionContext(context: GDGameLayer[], secondOffset: int) : GDInstruction =
        this.collisionContext <- context
        this.collisionActionOffset <- secondOffset
        this
    
    member this.withCollisionTargets(node: int, context: GDGameLayer[]) : GDInstruction =
        this.targetCollision <- node
        this.collisionContext <- context
        this
    
    member this.withChoices(name: string, bounds: int[]) : GDInstruction =
        this.choiceName <- name
        this.choiceBounds <- bounds
        this
    
    member this.withDrawingStyle() : GDInstruction =
        this.drawingStyle <- true
        this
    
    member this.withSelectionBox(binding: GDExtensionObjectList, color: int) : GDInstruction =
        this.selectionBoxes <- ([| binding |] : GDExtensionObjectList[])
        this.boxColor <- color
        this
    
    member this.gridCell() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable snap : bool = JString.equals(this.type_, "TileMapTools::SnapOnTile")
        let mutable remove : bool = JString.equals(this.type_, "TileMapTools::RemoveTileAtObject")
        let mutable cursorIndex : int = (if snap || remove then 1 else 3)
        this.collect(this.p(cursorIndex), this.selection)
        let mutable maps : ArrayList = (new ArrayList())
        this.collect(this.p((cursorIndex + 1)), maps)
        if maps.isEmpty() || this.selection.isEmpty() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable map : GDGameLayer = (box (maps.get(0)) :?> GDGameLayer)
            let mutable cursor : GDGameLayer = this.sourceLayer(this.selection)
            let mutable cell : int = map.grid.at(map, cursor)
            if snap then
                map.grid.snap(map, cursor, cell)
            elif remove then
                map.grid.set(map, cell, -1)
            elif JString.equals(this.type_, "TileMapTools::TileIdAtObject") then
                jret <- this.inverted <> ((cell >= 0) && this.matches(float (map.grid.id(cell)), 1))
                jflow <- 1
            else
                map.grid.set(map, cell, JR.d2i(float (this.adjusted(float (map.grid.id(cell)), 1))))
            if jflow = 0 then
                jret <- true
                jflow <- 1
        jret
    
    member this.withMotionSetting(initial: float) : GDInstruction =
        this.initialMotionSetting <- initial
        this
    
    member this.withRoomView() : GDInstruction =
        this.roomView <- true
        this
    
    member this.withFloodTiles(tiles: GDExtensionObjectList) : GDInstruction =
        this.floodTiles <- ([| tiles |] : GDExtensionObjectList[])
        this
    
    member this.withBubbleText(binding: GDExtensionObjectList, initial: string) : GDInstruction =
        let mutable count : int = this.bubbleText.Length
        let mutable labels : GDExtensionObjectList[] = (Array.zeroCreate<GDExtensionObjectList> (count + 1))
        let mutable initialValues : string[] = (Array.zeroCreate<string> (count + 1))
        JSystem.arraycopy(this.bubbleText, 0, labels, 0, count)
        JSystem.arraycopy(this.bubbleInitial, 0, initialValues, 0, count)
        labels.[count] <- binding
        initialValues.[count] <- initial
        this.bubbleText <- labels
        this.bubbleInitial <- initialValues
        this
    
    member this.withBubbleColor(background: string, tag: string) : GDInstruction =
        this.bubble <- (new GDChatBubble(background, tag))
        this
    
    member this.bubbleString(index: int) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if index >= this.bubbleText.Length then
            jret <- ""
            jflow <- 1
        if jflow = 0 then
            let mutable label : GDExtensionObjectList = this.bubbleText.[index]
            if label.instances.size() = 0 then
                let mutable layer : GDGameLayer = label.create(this.state, 0, 0, this.s(5))
                layer.setText(this.bubbleInitial.[index])
            let mutable layer : GDGameLayer = (box (label.instances.get(0)) :?> GDGameLayer)
            if index = 0 then
                layer.chatBubble <- this.bubble
            else
                this.bubble.nameLayer(layer)
                layer.gdObject.setX(((-(layer.gdObject.width)) - 32))
                layer.updatePosition()
            jret <- layer.Text()
            jflow <- 1
        jret
    
    member this.withSatellite(binding: GDExtensionObjectList) : GDInstruction =
        ignore (this.creationBindings.add(binding))
        this
    
    member this.withOrbit(quantity: float, speed: float, radiusX: float, radiusY: float, spin: float, offset: float, depth: float, fillGap: bool) : GDInstruction =
        let mutable defaults : Orbit = (new Orbit())
        defaults.quantity <- quantity
        defaults.speed <- speed
        defaults.radiusX <- radiusX
        defaults.radiusY <- radiusY
        defaults.spin <- spin
        defaults.angle <- offset
        defaults.depth <- JR.d2i(float (depth))
        defaults.fillGap <- fillGap
        this.orbitDefaults <- defaults
        this
    
    member this.orbit(layer: GDGameLayer) : unit =
        let mutable jflow = 0
        if not (this.state.orbits.containsKey(layer)) then
            ignore (this.state.orbits.put(layer, (new HashMap())))
        let mutable behaviors : HashMap = (box (this.state.orbits.get(layer)) :?> HashMap)
        let mutable name : string = this.p(1)
        if not (behaviors.containsKey(name)) then
            let mutable defaults : Orbit = this.orbitDefaults
            let mutable initial : Orbit = (new Orbit())
            initial.quantity <- defaults.quantity
            initial.speed <- defaults.speed
            initial.radiusX <- defaults.radiusX
            initial.radiusY <- defaults.radiusY
            initial.spin <- defaults.spin
            initial.angle <- defaults.angle
            initial.depth <- defaults.depth
            initial.fillGap <- defaults.fillGap
            ignore (behaviors.put(name, initial))
        let mutable orbit : Orbit = (box (behaviors.get(name)) :?> Orbit)
        let jsw5 = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
        let mutable jfall5 = false
        if jflow = 0 && (jfall5 || jsw5 = "SetRadiusX") then
            orbit.radiusX <- this.adjusted(orbit.radiusX, 2)
            jflow <- 100005
            jfall5 <- true
        if jflow = 0 && (jfall5 || jsw5 = "SetRadiusY") then
            orbit.radiusY <- this.adjusted(orbit.radiusY, 2)
            jflow <- 100005
            jfall5 <- true
        if jflow = 0 && (jfall5 || jsw5 = "SetQuantity") then
            orbit.quantity <- this.adjusted(orbit.quantity, 2)
            jflow <- 100005
            jfall5 <- true
        if jflow = 0 && (jfall5 || jsw5 = "SetOrbitAngularSpeed") then
            orbit.speed <- this.adjusted(orbit.speed, 2)
            jflow <- 100005
            jfall5 <- true
        if jflow = 0 && (jfall5 || jsw5 = "SetSpiningSpeed") then
            orbit.spin <- this.adjusted(orbit.spin, 2)
            jflow <- 100005
            jfall5 <- true
        if jflow = 0 && (jfall5 || jsw5 = "AnimateOrbitingObjects") then
            if not (this.creationBindings.isEmpty()) then
                orbit.animate(this.state, layer, (box (this.creationBindings.get(0)) :?> GDExtensionObjectList), this.util.TimeDelta())
            jflow <- 100005
            jfall5 <- true
        if jflow = 0 && (jfall5 || not (false || jsw5 = "SetRadiusX" || jsw5 = "SetRadiusY" || jsw5 = "SetQuantity" || jsw5 = "SetOrbitAngularSpeed" || jsw5 = "SetSpiningSpeed" || jsw5 = "AnimateOrbitingObjects")) then
            raise ((new JIllegalArgumentException(this.type_)))
            jfall5 <- true
        if jflow = 100005 then jflow <- 0
    
    member this.withJoystick(binding: GDExtensionObjectList) : GDInstruction =
        ignore (this.creationBindings.add(binding))
        this
    
    member this.withPoint(x: int, y: int) : GDInstruction =
        this.pointOffsetX <- x
        this.pointOffsetY <- y
        this
    
    member this.withInstanceFilters(outputNode: int, inputs: int[]) : GDInstruction =
        if outputNode >= 0 then
            this.resultNode <- outputNode
        if this.instanceFilters.Length = 0 then
            this.instanceFilters <- inputs
        elif inputs.Length > 0 then
            let mutable combined : int[] = (Array.zeroCreate<int> (this.instanceFilters.Length + inputs.Length))
            JSystem.arraycopy(this.instanceFilters, 0, combined, 0, this.instanceFilters.Length)
            JSystem.arraycopy(inputs, 0, combined, this.instanceFilters.Length, inputs.Length)
            this.instanceFilters <- combined
        this
    
    member this.withPositionFilter(target: string, horizontal: bool, op: string, threshold: string, inverted: bool) : GDInstruction =
        this.addPositionFilter(target, horizontal, op, threshold, inverted)
        this
    
    member this.parameterCount() : int =
        this.parameters.Length
    
    member this.p(index: int) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable value : string = (if index < this.parameters.Length then this.parameters.[index] else "")
        if JString.isEmpty(value) && (index < this.behaviorDefaults.Length) then
            jret <- this.behaviorDefaults.[index]
            jflow <- 1
        if jflow = 0 then
            jret <- value
            jflow <- 1
        jret
    
    member this.n(index: int) : float =
        this.number(this.p(index))
    
    member this.s(index: int) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable expression : string = this.p(index)
        if (JString.startsWith(expression, "ObjectVarToJSON(") || JString.startsWith(expression, "this.gdUtil.ObjectVarToJSON(")) && JString.endsWith(expression, ")") then
            let mutable comma : int = JString.indexOf(expression, int (','))
            if comma > 0 then
                let mutable source : string = this.structurePath(JString.substring(expression, (JString.indexOf(expression, int ('(')) + 1), comma))
                let mutable path : string = this.structurePath(JString.substring(expression, (comma + 1), (JString.length(expression) - 1)))
                let mutable layers : ArrayList = (new ArrayList())
                this.collect(source, layers)
                if layers.isEmpty() then
                    jret <- ""
                    jflow <- 1
                if jflow = 0 then
                    let mutable anyType : GDObject = this.sourceLayer(layers).gdObject
                    if not (this.variables.has(anyType, path)) then
                        jret <- ""
                        jflow <- 1
                    if jflow = 0 then
                        let mutable wrapper : JSONArray = (new JSONArray())
                        ignore (wrapper.put(this.storageJson(this.variables.get(anyType, path))))
                        let mutable encoded : string = wrapper.ToString()
                        jret <- JString.substring(encoded, 1, (JString.length(encoded) - 1))
                        jflow <- 1
        if jflow = 0 then
            if (JString.startsWith(expression, "GlobalVarToJSON(") || JString.startsWith(expression, "this.gdUtil.GlobalVarToJSON(")) && JString.endsWith(expression, ")") then
                let mutable path : string = this.structurePath(JString.substring(expression, (JString.indexOf(expression, int ('(')) + 1), (JString.length(expression) - 1)))
                jret <- (if this.variables.has(this.game, path) then GDInstructionOperands.stringValue(this.storageJson(this.variables.get(this.game, path))) else "")
                jflow <- 1
            if jflow = 0 then
                jret <- this.text(expression)
                jflow <- 1
        jret
    
    member this.executeAwaited(continuation: GDNode[]) : bool =
        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation)
        true
    
    member this.execute() : bool =
        this.execute(-1, GDInstruction.NO_PICK)
    
    member this.executeIndex(index: int) : bool =
        this.execute(index, GDInstruction.NO_PICK)
    
    member this.executePicked(picked: GDGameLayer[]) : bool =
        this.execute(-1, picked)
    
    member this.executeLinkSource(picked: GDGameLayer[], slot: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (((slot < 0) || (slot >= picked.Length)) || ((JR.same(picked.[slot], null)))) || picked.[slot].isDestroyed() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            jret <- this.execute(-1, ([| picked.[slot] |] : GDGameLayer[]))
            jflow <- 1
        jret
    
    member this.linkCreated(created: GDGameLayer, source: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if ((((JR.same(created, null))) || ((JR.same(source, null)))) || created.isDestroyed()) || source.isDestroyed() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            GDInstruction.link(created, source)
            jret <- true
            jflow <- 1
        jret
    
    member this.scaleCreatedText(created: GDGameLayer[]) : bool =
        this.context <- GDInstruction.NO_PICK
        this.selection.clear()
        let jarr6 = created
        let mutable ji6 = 0
        while ji6 < jarr6.Length do
            let mutable layer : GDGameLayer = jarr6.[ji6]
            ji6 <- ji6 + 1
            if (not (JR.same(layer, null))) && (not (layer.isDestroyed())) then
                ignore (this.selection.add(layer))
        this.selected <- 0
        while this.selected < this.selection.size() do
            this.change((box (this.selection.get(this.selected)) :?> GDGameLayer))
            this.selected <- this.selected + 1
        not (this.selection.isEmpty())
    
    member this.executeExtension(names: string[], objects: obj[], ints: int[], longs: int64[], floats: float32[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.arguments.clear()
        let mutable first : int = (if (names.Length > 0) && JString.isEmpty(names.[0]) then 1 else 0)
        if JString.equals(this.type_, "BuiltinAsync::ResolveAsyncEventsFunction") then
            if (((first = 1) && (not (JR.same(objects, null)))) && (objects.Length > 0)) && ((box (objects.[0]) :? Runnable)) then
                ((box (objects.[0]) :?> Runnable)).run()
            jret <- true
            jflow <- 1
        if jflow = 0 then
            let mutable i : int = first
            while i < names.Length do
                if ((not (JR.same(objects, null))) && (i < objects.Length)) && (not (JR.same(objects.[i], null))) then
                    let mutable argument : obj = objects.[i]
                    if JString.equals(this.type_, "CopyArgumentToVariable2") && JClass.isArray(JR.getClass(argument)) then
                        let mutable length : int = JArray.getLength(argument)
                        let mutable copy : obj = JArray.newInstance(JClass.getComponentType(JR.getClass(argument)), length)
                        JSystem.arraycopy(argument, 0, copy, 0, length)
                        ignore (this.arguments.put(names.[i], copy))
                    else
                        ignore (this.arguments.put(names.[i], argument))
                elif (not (JR.same(ints, null))) && (i < ints.Length) then
                    ignore (this.arguments.put(names.[i], Integer.valueOf(ints.[i])))
                elif (not (JR.same(floats, null))) && (i < floats.Length) then
                    ignore (this.arguments.put(names.[i], Float.valueOf(floats.[i])))
                elif (not (JR.same(longs, null))) && (i < longs.Length) then
                    ignore (this.arguments.put(names.[i], Long.valueOf(longs.[i])))
                i <- i + 1
            jret <- this.execute()
            jflow <- 1
        jret
    
    member this.storagePicked(client: obj, layers: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.context <- layers
        try
            jret <- this.storage((box (client) :?> AbeClientInformationInterface))
            jflow <- 1
        finally
            this.context <- GDInstruction.NO_PICK
        jret
    
    member this.storageExists(client: obj) : bool =
        this.storagePicked(client, GDInstruction.NO_PICK)
    
    member this.withSavedVariable(name: string, global_: bool) : GDInstruction =
        if (JR.same(this.saveBindings, GDInstruction.NO_SAVE_BINDINGS)) then
            this.saveBindings <- (new Definition())
        this.saveBindings.variable(name, global_)
        this
    
    member this.withSavedSprite(name: string, factory: GDExtensionObjectList, standard: bool, profiles: string) : GDInstruction =
        if (JR.same(this.saveBindings, GDInstruction.NO_SAVE_BINDINGS)) then
            this.saveBindings <- (new Definition())
        ignore (this.saveBindings.anyType(name, factory, standard, profiles))
        this
    
    member this.storage(client: AbeClientInformationInterface) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.equals("SaveState::CreateGameSaveStateInStorage", this.type_) || JString.equals("SaveState::RestoreGameSaveStateFromStorage", this.type_) then
            ignore (this.state.saves.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), JString.equals("SaveState::CreateGameSaveStateInStorage", this.type_), client))
            jret <- true
            jflow <- 1
        if jflow = 0 then
            if JString.equals("DeleteFichier", this.type_) then
                this.state.deleteStorage(this.s(0), client)
                jret <- true
                jflow <- 1
            if jflow = 0 then
                let mutable cache : bool = JString.equals(this.type_, "LoadFile")
                let mutable record : JSONObject = this.state.load(this.s(0), client, cache)
                if JString.equals("GroupExists", this.type_) then
                    let mutable current : JSONObject = record
                    let mutable key : string = this.s(1)
                    while jflow = 0 && (not (current.has(key))) do
                        let mutable split : int = JString.indexOf(key, int ('/'))
                        if split < 0 then
                            jret <- false
                            jflow <- 1
                        if jflow = 0 then
                            let mutable group : string = JString.substring(key, 0, split)
                            if (not (current.has(group))) || (not (((box (current.get(group)) :? JSONObject)))) then
                                jret <- false
                                jflow <- 1
                            if jflow = 0 then
                                current <- current.getJSONObject(group)
                                key <- JString.substring(key, (split + 1))
                        if jflow = 200009 then jflow <- 0
                    if jflow = 100009 then jflow <- 0
                    if jflow = 0 then
                        jret <- true
                        jflow <- 1
                if jflow = 0 then
                    if JString.equals("EcrireFichierExp", this.type_) then
                        this.state.storeValue(this.s(0), record, this.s(1), Double.valueOf(this.n(2)), client)
                        jret <- true
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equals("EcrireFichierTxt", this.type_) then
                            let mutable text : string = this.p(2)
                            let mutable serialized : string = null
                            if (JString.startsWith(text, "ToJSON(") || JString.startsWith(text, "this.gdUtil.ToJSON(")) && JString.endsWith(text, ")") then
                                let mutable path : string = this.structurePath(JString.substring(text, (JString.indexOf(text, int ('(')) + 1), (JString.length(text) - 1)))
                                serialized <- this.storageJson(this.variables.get(this.owner(path), path)).ToString()
                            else
                                serialized <- this.s(2)
                            this.state.storeValue(this.s(0), record, this.s(1), serialized, client)
                            jret <- true
                            jflow <- 1
                        if jflow = 0 then
                            jret <- cache || this.readNumber(record, this.s(1))
                            jflow <- 1
        jret
    
    member this.storageJson(value: obj) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        if (JR.same(value, null)) then
            jret <- box (Integer.valueOf(0))
            jflow <- 1
        if jflow = 0 then
            if (box (value) :? Map) then
                let mutable fields : JSONObject = (new JSONObject())
                let jarr10 = JR.toArray(((box (value) :?> Map)).entrySet())
                let mutable ji10 = 0
                while ji10 < jarr10.Length do
                    let mutable entry : Entry = (box (jarr10.[ji10]) :?> Entry)
                    ji10 <- ji10 + 1
                    ignore (fields.put(entry.getKey().ToString(), this.storageJson(entry.getValue())))
                jret <- box (fields)
                jflow <- 1
            if jflow = 0 then
                if JClass.isArray(JR.getClass(value)) then
                    let mutable items : JSONArray = (new JSONArray())
                    let mutable index : int = 0
                    while index < JArray.getLength(value) do
                        ignore (items.put(this.storageJson(JArray.get(value, index))))
                        index <- index + 1
                    jret <- box (items)
                    jflow <- 1
                if jflow = 0 then
                    if (box (value) :? GDStructure) then
                        let mutable fields : JSONObject = (new JSONObject())
                        let jarr12 = JClass.getDeclaredFields(JR.getClass(value))
                        let mutable ji12 = 0
                        while jflow = 0 && (ji12 < jarr12.Length) do
                            let mutable field : JField = jarr12.[ji12]
                            ji12 <- ji12 + 1
                            let mutable key : string = field.getName()
                            if (((not (Modifier.isPublic(field.getModifiers()))) || Modifier.isStatic(field.getModifiers())) || field.isSynthetic()) || (JString.endsWith(key, "Index") && this.variables.has(value, JString.substring(key, 0, (JString.length(key) - 5)))) then
                                jflow <- 200012
                            if jflow = 0 then
                                if (not (JString.endsWith(key, "JSONObject"))) && (not (JString.endsWith(key, "JSONArray"))) then
                                    ignore (fields.put(key, this.storageJson(field.get(value))))
                            if jflow = 200012 then jflow <- 0
                        if jflow = 100012 then jflow <- 0
                        if jflow = 0 then
                            let jarr13 = this.variables.structureKeys(value, (Array.zeroCreate<string> (0)))
                            let mutable ji13 = 0
                            while ji13 < jarr13.Length do
                                let mutable member_ : string = jarr13.[ji13]
                                ji13 <- ji13 + 1
                                if not (fields.has(member_)) then
                                    ignore (fields.put(member_, this.storageJson(this.variables.get(value, member_))))
                            jret <- box (fields)
                            jflow <- 1
                    if jflow = 0 then
                        jret <- box (value)
                        jflow <- 1
        jret
    
    member this.readNumber(record: JSONObject, path: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable current : JSONObject = record
        let mutable key : string = path
        while jflow = 0 && (not (current.has(key))) do
            let mutable slash : int = JString.indexOf(key, int ('/'))
            if slash < 0 then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable segment : string = JString.substring(key, 0, slash)
                if (not (current.has(segment))) || (not (((box (current.get(segment)) :? JSONObject)))) then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    current <- current.getJSONObject(segment)
                    key <- JString.substring(key, (slash + 1))
            if jflow = 200014 then jflow <- 0
        if jflow = 100014 then jflow <- 0
        if jflow = 0 then
            if (box (current.get(key)) :? JSONObject) then
                current <- current.getJSONObject(key)
                key <- "value"
                if not (current.has(key)) then
                    jret <- false
                    jflow <- 1
            if jflow = 0 then
                let mutable value : obj = current.get(key)
                if JString.equals("ReadStringFromStorage", this.type_) || JString.equals("LireFichierTxt", this.type_) then
                    this.variables.set(this.owner(this.p(3)), this.p(3), value.ToString())
                    jret <- true
                    jflow <- 1
                if jflow = 0 then
                    if (not (((box (value) :? Number)))) && (not (((box (value) :? string)))) then
                        jret <- false
                        jflow <- 1
                    if jflow = 0 then
                        let mutable number : float = 0.0
                        try
                            number <- Double.parseDouble(value.ToString())
                        with jex ->
                            match JR.throwable(jex) with
                            | :? JNumberFormatException as invalid ->
                                jret <- false
                                jflow <- 1
                            | _ -> reraise ()
                        if jflow = 0 then
                            if Double.isNaN_jstatic(number) || Double.isInfinite_jstatic(number) then
                                jret <- false
                                jflow <- 1
                            if jflow = 0 then
                                this.variables.set(this.scene, this.p(3), Double.valueOf(number))
                                jret <- true
                                jflow <- 1
        jret
    
    static member copyValue(source: obj) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        if (box (source) :? Map) then
            let mutable result : HashMap = (new HashMap())
            let mutable values : Map = (box (source) :?> Map)
            let jarr15 = JR.toArray(values.keySet())
            let mutable ji15 = 0
            while ji15 < jarr15.Length do
                let mutable key : obj = (box (jarr15.[ji15]) :?> obj)
                ji15 <- ji15 + 1
                ignore (result.put(key.ToString(), GDInstruction.copyValue(values.get(key))))
            jret <- box (result)
            jflow <- 1
        if jflow = 0 then
            if (box (source) :? ArrayList) then
                let mutable copy : ArrayList = (new ArrayList())
                let jarr16 = JR.toArray((box (source) :?> ArrayList))
                let mutable ji16 = 0
                while ji16 < jarr16.Length do
                    let mutable child : obj = (box (jarr16.[ji16]) :?> obj)
                    ji16 <- ji16 + 1
                    ignore (copy.add(GDInstruction.copyValue(child)))
                jret <- box (copy)
                jflow <- 1
            if jflow = 0 then
                if JClass.isArray(JR.getClass(source)) then
                    let mutable length : int = JArray.getLength(source)
                    let mutable component_ : string = JClass.getComponentType(JR.getClass(source))
                    let mutable copy : obj = JArray.newInstance(component_, length)
                    if JClass.isPrimitive(component_) then
                        JSystem.arraycopy(source, 0, copy, 0, length)
                    else
                        let mutable i : int = 0
                        while i < length do
                            let mutable child : obj = JArray.get(source, i)
                            if not (JR.same(child, null)) then
                                JArray.set(copy, i, GDInstruction.copyValue(child))
                            i <- i + 1
                    jret <- box (copy)
                    jflow <- 1
                if jflow = 0 then
                    jret <- box (source)
                    jflow <- 1
        jret
    
    member this.copyToArgument(argument: string, source: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable target : obj = this.arguments.get(GDInstructionOperands.unquote(argument))
        if (JR.same(target, null)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable owner : obj = (if JString.equals(this.type_, "CopyVariableToArgument") then (box (this.scene)) else (box (this.owner(source))))
            if not (this.variables.has(owner, source)) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable copy : obj = GDInstruction.copyValue(this.variables.get(owner, source))
                if (box (target) :? string) then
                    let mutable path : string = (box (target) :?> string)
                    this.variables.set(this.owner(path), path, copy)
                    jret <- true
                    jflow <- 1
                if jflow = 0 then
                    if ((box (target) :? Map)) && ((box (copy) :? Map)) then
                        let mutable destination : Map = (box (target) :?> Map)
                        ignore (destination.clear())
                        ignore (destination.putAll((box (copy) :?> Map)))
                        jret <- true
                        jflow <- 1
                    if jflow = 0 then
                        if ((box (target) :? ArrayList)) && ((box (copy) :? ArrayList)) then
                            let mutable destination : ArrayList = (box (target) :?> ArrayList)
                            ignore (destination.clear())
                            ignore (destination.addAll((box (copy) :?> ArrayList)))
                            jret <- true
                            jflow <- 1
                        if jflow = 0 then
                            if (((JR.same(JR.getClass(target), JR.getClass(copy)))) && JClass.isArray(JR.getClass(target))) && (JArray.getLength(target) = JArray.getLength(copy)) then
                                JSystem.arraycopy(copy, 0, target, 0, JArray.getLength(copy))
                                jret <- true
                                jflow <- 1
                            if jflow = 0 then
                                jret <- false
                                jflow <- 1
        jret
    
    member this.adjusted(original: float) : float =
        this.adjusted(original, 2)
    
    member this.adjusted(original: float, operator: int) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable delta : float = this.n((operator + 1))
        let jsw18 = this.p(operator)
        let mutable jfall18 = false
        if jflow = 0 && (jfall18 || jsw18 = "+") then
            jret <- original + delta
            jflow <- 1
            jfall18 <- true
        if jflow = 0 && (jfall18 || jsw18 = "-") then
            jret <- original - delta
            jflow <- 1
            jfall18 <- true
        if jflow = 0 && (jfall18 || jsw18 = "*") then
            jret <- original * delta
            jflow <- 1
            jfall18 <- true
        if jflow = 0 && (jfall18 || jsw18 = "/") then
            jret <- (if delta = (0.0) then original else original / delta)
            jflow <- 1
            jfall18 <- true
        if jflow = 0 && (jfall18 || jsw18 = "=") then
            jret <- delta
            jflow <- 1
            jfall18 <- true
        if jflow = 0 && (jfall18 || not (false || jsw18 = "+" || jsw18 = "-" || jsw18 = "*" || jsw18 = "/" || jsw18 = "=")) then
            raise ((new JIllegalArgumentException((JR.nn("Audio operator ") + JR.nn(this.p(operator))))))
            jfall18 <- true
        if jflow = 100018 then jflow <- 0
        jret
    
    member this.adjustAudioChannel() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable index : int = JR.d2i(float (this.n(1)))
        let mutable channel : GDGlobals_Channel = (box (((if (JString.equals("ModPlayingOffsetSoundChannel", this.type_) || JString.equals("SetSoundChannelPitch", this.type_)) || JString.equals("SetSoundChannelVolume", this.type_) then this.game.soundChannels else this.game.musicChannels)).get(Integer.valueOf(index))) :?> GDGlobals_Channel)
        if (JR.same(channel, null)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if JString.equals("ModPitchMusicChannel", this.type_) || JString.equals("SetSoundChannelPitch", this.type_) then
                GDGlobals.applyPitch(channel.player, this.adjusted(GDGlobals.pitch(channel)))
            elif JString.startsWith(this.type_, "ModPlayingOffset") then
                let mutable position : float = this.adjusted(((float (channel.player.getMediaTime())) / 1000000.0))
                ignore (channel.player.setMediaTime(JR.d2l(float ((JMath.max(0.0, position) * (1000000.0))))))
            else
                let mutable music : GDGlobals_Channel = channel
                let mutable volume : float = JMath.max(0.0, JMath.min(100.0, this.adjusted(((float (music.volume)) + music.volumeFraction))))
                let mutable rounded : int = int (JMath.round(volume))
                if rounded <> music.volume then
                    ignore (music.setVolume(rounded))
                music.volume <- rounded
                music.volumeFraction <- volume - (float (rounded))
            jret <- true
            jflow <- 1
        jret
    
    member this.flag(current: bool) : bool =
        (if JString.equals("Toggle", this.p(1)) then not (current) else Boolean.parseBoolean(this.p(1)))
    
    member this.toggle(owner: obj, path: string) : unit =
        this.variables.set(owner, path, Boolean.valueOf(not (JR.equals(true, this.variables.get(owner, path)))))
        ()
    
    member this.matches(left: float, op: int) : bool =
        GDInstructionOperands.compare(left, this.p(op), this.n((op + 1)))
    
    member this.readStructure(destination: obj, source: JSONObject) : unit =
        let mutable jflow = 0
        let jarr19 = source.keysAsArray()
        let mutable ji19 = 0
        while jflow = 0 && (ji19 < jarr19.Length) do
            let mutable key : obj = jarr19.[ji19]
            ji19 <- ji19 + 1
            let mutable child : string = key.ToString()
            let mutable value : obj = source.get(child)
            if ((box (value) :? JSONObject)) && this.variables.has(destination, child) then
                let mutable nested : obj = this.variables.get(destination, child)
                if ((not (((box (nested) :? string)))) && (not (((box (nested) :? Number))))) && (not (((box (nested) :? Boolean)))) then
                    this.readStructure(nested, (box (value) :?> JSONObject))
                    jflow <- 200019
            if jflow = 0 then
                this.variables.set(destination, child, this.jsonValue(value))
            if jflow = 200019 then jflow <- 0
        if jflow = 100019 then jflow <- 0
    
    member this.jsonValue(item: obj) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        if (JR.same(item, JSONObject.NULL)) then
            jret <- box ("")
            jflow <- 1
        if jflow = 0 then
            if (box (item) :? JSONObject) then
                let mutable structure : HashMap = (new HashMap())
                this.readStructure(structure, (box (item) :?> JSONObject))
                jret <- box (structure)
                jflow <- 1
            if jflow = 0 then
                if (box (item) :? JSONArray) then
                    let mutable array_ : JSONArray = (box (item) :?> JSONArray)
                    let mutable values : obj[] = (Array.zeroCreate<obj> (array_.length()))
                    let mutable i : int = 0
                    while i < array_.length() do
                        values.[i] <- this.jsonValue(array_.get(i))
                        i <- i + 1
                    jret <- box (values)
                    jflow <- 1
                if jflow = 0 then
                    jret <- box (item)
                    jflow <- 1
        jret
    
    member this.followGroup() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(1), this.selection)
        if this.selection.isEmpty() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable layerName : string = ((box (this.selection.get(0)) :?> GDGameLayer)).gdObject.gdLayerName
            let mutable left : float = Double.POSITIVE_INFINITY
            let mutable top : float = Double.POSITIVE_INFINITY
            let mutable right : float = Double.NEGATIVE_INFINITY
            let mutable bottom : float = Double.NEGATIVE_INFINITY
            let jarr21 = JR.toArray(this.selection)
            let mutable ji21 = 0
            while jflow = 0 && (ji21 < jarr21.Length) do
                let mutable layer : GDGameLayer = (box (jarr21.[ji21]) :?> GDGameLayer)
                ji21 <- ji21 + 1
                if layer.isDestroyed() then
                    jflow <- 200021
                if jflow = 0 then
                    let mutable anyType : GDObject = layer.gdObject
                    left <- JMath.min(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"))
                    top <- JMath.min(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"))
                    right <- JMath.max(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"))
                    bottom <- JMath.max(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"))
                if jflow = 200021 then jflow <- 0
            if jflow = 100021 then jflow <- 0
            if jflow = 0 then
                if not (Double.isFinite(left)) then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    let mutable width : float = (right - left) + ((2.0) * this.n(2))
                    let mutable height : float = (bottom - top) + ((2.0) * this.n(3))
                    let mutable wrapper : bool = JString.equals(this.type_, "FollowObjectsWithCamera::FollowObjectsWithCamera")
                    let mutable maximum : float = this.n((if wrapper then 5 else 4))
                    let mutable speed : float = this.n((if wrapper then 8 else 5))
                    let mutable ratio : float = (if speed > (0.0) then speed else 0.05)
                    let mutable screenWidth : int = this.util.SceneWindowWidth()
                    let mutable screenHeight : int = this.util.SceneWindowHeight()
                    let mutable targetZoom : float = JMath.min((if maximum = (0.0) then 1.0 else maximum), JMath.min(((float (screenWidth)) / JMath.max(1.0, width)), ((float (screenHeight)) / JMath.max(1.0, height))))
                    this.variables.set(this.scene, "__FollowObjects.CameraWidth", Double.valueOf(width))
                    this.variables.set(this.scene, "__FollowObjects.CameraHeight", Double.valueOf(height))
                    this.variables.set(this.scene, "__FollowObjects.CameraZoom", Double.valueOf(targetZoom))
                    this.state.easeView(layerName, (((left + right) - (float (screenWidth))) / (2.0)), (((top + bottom) - (float (screenHeight))) / (2.0)), targetZoom, ratio)
                    jret <- true
                    jflow <- 1
        jret
    
    member this.copyView() : bool =
        let mutable source : string = this.s(1)
        let mutable destination : string = this.s(3)
        let mutable left : int = (if this.copySetting(5) then this.state.cameraLeft(source) else this.state.cameraLeft(destination))
        let mutable top : int = (if this.copySetting(6) then this.state.cameraTop(source) else this.state.cameraTop(destination))
        this.state.centerWorldView(destination, left, top)
        if this.copySetting(7) then
            this.state.setCameraZoom(destination, this.state.cameraZoom(source))
        if this.copySetting(8) then
            ignore (this.state.cameraAngles.put(destination, (box (this.state.cameraAngles.getOrDefault(source, Double.valueOf(0.0))) :?> Double)))
        true
    
    member this.copySetting(index: int) : bool =
        let mutable flag : string = this.p(index)
        ((JString.isEmpty(flag) || JString.equalsIgnoreCase("yes", flag)) || JString.equalsIgnoreCase("true", flag)) || JString.equalsIgnoreCase("oui", flag)
    
    member this.travel(index: int, picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(1), this.selection)
        if this.selection.isEmpty() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.selected <- 0
            while jflow = 0 && (this.selected < this.selection.size()) do
                let mutable actor : GDGameLayer = (box (this.selection.get(this.selected)) :?> GDGameLayer)
                if (index >= 0) && (index <> this.selected) then
                    jflow <- 200022
                if jflow = 0 then
                    if (picked.Length > 0) && (not (JR.same(actor, this.sourceLayerForTravel(picked)))) then
                        jflow <- 200022
                    if jflow = 0 then
                        if (this.state.paths.speed(actor) > (0.0)) || this.state.paths.found(actor) then
                            jflow <- 200022
                        if jflow = 0 then
                            let mutable minimum : int = JR.d2i(float (JMath.abs(this.n(3))))
                            let mutable maximum : int = JR.d2i(float (JMath.abs(this.n(4))))
                            let mutable distance : int = this.util.RandomInRange((if minimum = 0 then 100 else minimum), (if maximum = 0 then 200 else maximum))
                            let mutable spread : int = JR.d2i(float (((180.0) * ((1.0) - this.n(6)))))
                            let mutable direction : float = JMath.toRadians((this.n(5) + (float (this.util.RandomInRange(-(spread), spread)))))
                            this.state.paths.destination(actor, (actor.getXP() + int (JMath.round(((float (distance)) * JMath.cos(direction))))), (actor.getYP() + int (JMath.round(((float (distance)) * JMath.sin(direction))))))
                if jflow = 200022 then jflow <- 0
                if jflow = 0 then this.selected <- this.selected + 1
            if jflow = 100022 then jflow <- 0
            if jflow = 0 then
                jret <- true
                jflow <- 1
        jret
    
    member this.sourceLayerForTravel(picked: GDGameLayer[]) : GDGameLayer =
        let mutable jflow = 0
        let mutable jret : GDGameLayer = Unchecked.defaultof<GDGameLayer>
        let jarr23 = picked
        let mutable ji23 = 0
        while jflow = 0 && (ji23 < jarr23.Length) do
            let mutable layer : GDGameLayer = jarr23.[ji23]
            ji23 <- ji23 + 1
            if (not (JR.same(layer, null))) && this.selection.contains(layer) then
                jret <- layer
                jflow <- 1
            if jflow = 200023 then jflow <- 0
        if jflow = 100023 then jflow <- 0
        if jflow = 0 then
            jret <- (box (this.selection.get(this.selected)) :?> GDGameLayer)
            jflow <- 1
        jret
    
    member this.withSceneCondition(node: GDNode, count: int) : GDInstruction =
        ignore (this.behaviorExpressions.put(this.type_, node))
        this.sceneConditionArguments <- count
        this
    
    member this.evaluateSceneCondition(index: int, picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable node : GDNode = (box (this.behaviorExpressions.get(this.type_)) :?> GDNode)
        if this.sceneConditionArguments = 0 then
            ignore (node.processExtensionParams((Array.zeroCreate<obj> (1)), (Array.zeroCreate<int> (1)), (Array.zeroCreate<int64> (1)), (Array.zeroCreate<float32> (1))))
            jret <- this.inverted <> JR.equals(true, node.getReturnValue())
            jflow <- 1
        if jflow = 0 then
            this.collect(this.p(1), this.selection)
            let mutable i : int = 0
            while jflow = 0 && (i < this.selection.size()) do
                let mutable layer : GDGameLayer = (box (this.selection.get(i)) :?> GDGameLayer)
                if (index >= 0) && (index <> i) then
                    jflow <- 200024
                if jflow = 0 then
                    if (picked.Length > 0) && (not (JR.same(this.sourceLayer(this.selection), layer))) then
                        jflow <- 200024
                    if jflow = 0 then
                        ignore (node.processExtensionParams(([| ""; layer |] : obj[]), (Array.zeroCreate<int> (2)), (Array.zeroCreate<int64> (2)), (Array.zeroCreate<float32> (2))))
                        if JR.equals(true, node.getReturnValue()) then
                            jret <- not (this.inverted)
                            jflow <- 1
                if jflow = 200024 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100024 then jflow <- 0
            if jflow = 0 then
                jret <- this.inverted
                jflow <- 1
        jret
    
    member this.withSettingsClient(client: AbeClientInformationInterface) : GDInstruction =
        this.state.dialogs.bind(client)
        this
    
    member this.withFloatingLabel(distance: float, seconds: float) : GDInstruction =
        this.noticeDistance <- distance
        this.noticeSeconds <- seconds
        this
    
    member this.afterDirectoryCreation(result: string) : GDInstruction =
        this.directoryResult <- result
        this
    
    member this.transition(start: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(0), this.selection)
        let mutable matched : bool = false
        let jarr25 = JR.toArray(this.selection)
        let mutable ji25 = 0
        while jflow = 0 && (ji25 < jarr25.Length) do
            let mutable layer : GDGameLayer = (box (jarr25.[ji25]) :?> GDGameLayer)
            ji25 <- ji25 + 1
            if layer.isDestroyed() then
                jflow <- 200025
            if jflow = 0 then
                if not (start) then
                    matched <- (let jl = matched in let jr = ((layer.transition.Length <> 0) && layer.transition.[0].ended()) in jl || jr)
                elif (layer.transition.Length = 0) || layer.transition.[0].ended() then
                    let mutable color : string = this.s(2)
                    layer.transition <- ([| (new GDFlashTransition(this.state, (if JString.isEmpty(color) then 0 else GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), (if JString.isEmpty(this.p(6)) then 255 else JR.d2i(float (this.n(6)))))) |] : GDFlashTransition[])
                    matched <- true
            if jflow = 200025 then jflow <- 0
        if jflow = 100025 then jflow <- 0
        if jflow = 0 then
            jret <- this.inverted <> matched
            jflow <- 1
        jret
    
    member this.dialogueBox() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(0), this.selection)
        let mutable operation : string = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
        let mutable frame : int64 = this.state.frameIndex()
        let mutable matches : bool = false
        let jarr26 = JR.toArray(this.selection)
        let mutable ji26 = 0
        while jflow = 0 && (ji26 < jarr26.Length) do
            let mutable layer : GDGameLayer = (box (jarr26.[ji26]) :?> GDGameLayer)
            ji26 <- ji26 + 1
            let mutable box_ : GDDialogueBox = layer.dialogueBox
            if (JR.same(box_, GDDialogueBox.EMPTY)) then
                jflow <- 200026
            if jflow = 0 then
                ignore (box_.input(this.state, layer))
                let jsw27 = operation
                let mutable jfall27 = false
                if jflow = 0 && (jfall27 || jsw27 = "IsOpen") then
                    matches <- (let jl = matches in let jr = box_.isOpen() in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "IsTyping") then
                    matches <- (let jl = matches in let jr = box_.typing() in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "IsWaitingForChoice") then
                    matches <- (let jl = matches in let jr = box_.waiting() in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "WasFinished") then
                    matches <- (let jl = matches in let jr = box_.finished(frame) in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "HasJustAdvanced") then
                    matches <- (let jl = matches in let jr = box_.advanced(frame) in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "WasTypedCharacter") then
                    matches <- (let jl = matches in let jr = box_.typed(frame) in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "WasChoicePicked") then
                    matches <- (let jl = matches in let jr = box_.chose(frame) in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "IsChoicePicked") then
                    matches <- (let jl = matches in let jr = (box_.chose(frame) && JString.equals(box_.picked(frame), this.s(1))) in jl || jr)
                    jflow <- 200026
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "Open") then
                    box_.open_(this.state)
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "Close") then
                    box_.close(this.state)
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "Clear") then
                    box_.clear()
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "SkipTyping") then
                    box_.skip()
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "Advance") then
                    box_.advance(this.state)
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "AddLine" || jsw27 = "ShowLine") then
                    box_.addLine(this.state, this.s(1), this.s(2), this.s(3), JString.equals(operation, "ShowLine"))
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "AddChoice") then
                    box_.addChoice(this.s(1), this.s(2))
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "SetTypingSpeed") then
                    box_.setSpeed(this.n(1))
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "SetShouldPauseGame") then
                    box_.setPause(this.state, (JString.equalsIgnoreCase("yes", this.p(1)) || Boolean.parseBoolean(this.p(1))))
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || jsw27 = "SetShouldShowPortrait") then
                    box_.setPortrait((JString.equalsIgnoreCase("yes", this.p(1)) || Boolean.parseBoolean(this.p(1))))
                    jflow <- 100027
                    jfall27 <- true
                if jflow = 0 && (jfall27 || not (false || jsw27 = "IsOpen" || jsw27 = "IsTyping" || jsw27 = "IsWaitingForChoice" || jsw27 = "WasFinished" || jsw27 = "HasJustAdvanced" || jsw27 = "WasTypedCharacter" || jsw27 = "WasChoicePicked" || jsw27 = "IsChoicePicked" || jsw27 = "Open" || jsw27 = "Close" || jsw27 = "Clear" || jsw27 = "SkipTyping" || jsw27 = "Advance" || jsw27 = "AddLine" || jsw27 = "ShowLine" || jsw27 = "AddChoice" || jsw27 = "SetTypingSpeed" || jsw27 = "SetShouldPauseGame" || jsw27 = "SetShouldShowPortrait")) then
                    jret <- false
                    jflow <- 1
                    jfall27 <- true
                if jflow = 100027 then jflow <- 0
                if jflow = 0 then
                    matches <- true
            if jflow = 200026 then jflow <- 0
        if jflow = 100026 then jflow <- 0
        if jflow = 0 then
            jret <- this.inverted <> matches
            jflow <- 1
        jret
    
    member this.withGamepadTester(controls: string[][], width: int, height: int, sceneWidth: int, sceneHeight: int) : GDInstruction =
        this.testerControls <- controls
        this.testerWidth <- width
        this.testerHeight <- height
        this.testerSceneWidth <- sceneWidth
        this.testerSceneHeight <- sceneHeight
        this
    
    member this.weaponHud() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(0), this.selection)
        let mutable operation : string = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
        let mutable matched : bool = false
        let jarr28 = JR.toArray(this.selection)
        let mutable ji28 = 0
        while jflow = 0 && (ji28 < jarr28.Length) do
            let mutable layer : GDGameLayer = (box (jarr28.[ji28]) :?> GDGameLayer)
            ji28 <- ji28 + 1
            let mutable hud : GDWeaponHud = layer.weaponHud
            if (JR.same(hud, GDWeaponHud.EMPTY)) then
                jflow <- 200028
            if jflow = 0 then
                let jsw29 = operation
                let mutable jfall29 = false
                if jflow = 0 && (jfall29 || jsw29 = "WasWeaponChanged") then
                    matched <- (let jl = matched in let jr = hud.changed(this.state, layer) in jl || jr)
                    jflow <- 200028
                    jfall29 <- true
                if jflow = 0 && (jfall29 || jsw29 = "SetSlot") then
                    hud.setSlot(JR.d2i(float (this.n(1))), this.s(3), JR.d2i(float (this.n(5))), JR.d2i(float (this.n(6))), JR.d2i(float (this.n(7))), (JString.equals("yes", this.p(8)) || Boolean.parseBoolean(this.p(8))))
                    jflow <- 100029
                    jfall29 <- true
                if jflow = 0 && (jfall29 || jsw29 = "SelectSlot") then
                    hud.select_(JR.d2i(float (this.n(1))), this.state.frameIndex())
                    jflow <- 100029
                    jfall29 <- true
                if jflow = 0 && (jfall29 || jsw29 = "SetAmmo") then
                    hud.ammo(JR.d2i(float (this.n(1))), JR.d2i(float (this.n(2))), JR.d2i(float (this.n(3))))
                    jflow <- 100029
                    jfall29 <- true
                if jflow = 0 && (jfall29 || jsw29 = "SetReloadTimeLeft") then
                    hud.reload(this.n(1), this.n(2))
                    jflow <- 100029
                    jfall29 <- true
                if jflow = 0 && (jfall29 || jsw29 = "TriggerFireFlash" || jsw29 = "TriggerEmptyFlash") then
                    hud.flash(JSystem.currentTimeMillis(), JString.equals(operation, "TriggerEmptyFlash"))
                    jflow <- 100029
                    jfall29 <- true
                if jflow = 0 && (jfall29 || not (false || jsw29 = "WasWeaponChanged" || jsw29 = "SetSlot" || jsw29 = "SelectSlot" || jsw29 = "SetAmmo" || jsw29 = "SetReloadTimeLeft" || jsw29 = "TriggerFireFlash" || jsw29 = "TriggerEmptyFlash")) then
                    jret <- false
                    jflow <- 1
                    jfall29 <- true
                if jflow = 100029 then jflow <- 0
                if jflow = 0 then
                    matched <- true
            if jflow = 200028 then jflow <- 0
        if jflow = 100028 then jflow <- 0
        if jflow = 0 then
            jret <- this.inverted <> matched
            jflow <- 1
        jret
    
    member this.upgradePicker() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(0), this.selection)
        let mutable operation : string = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
        let mutable frame : int64 = this.state.frameIndex()
        let mutable matches : bool = false
        let jarr30 = JR.toArray(this.selection)
        let mutable ji30 = 0
        while jflow = 0 && (ji30 < jarr30.Length) do
            let mutable layer : GDGameLayer = (box (jarr30.[ji30]) :?> GDGameLayer)
            ji30 <- ji30 + 1
            let mutable picker : GDUpgradePicker = layer.upgradePicker
            if (JR.same(picker, GDUpgradePicker.EMPTY)) then
                jflow <- 200030
            if jflow = 0 then
                ignore (picker.input(this.state, layer))
                let jsw31 = operation
                let mutable jfall31 = false
                if jflow = 0 && (jfall31 || jsw31 = "IsOpen") then
                    matches <- (let jl = matches in let jr = picker.isOpen() in jl || jr)
                    jflow <- 200030
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "WasCardPicked") then
                    matches <- (let jl = matches in let jr = picker.wasPicked(frame) in jl || jr)
                    jflow <- 200030
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "IsCardPicked") then
                    matches <- (let jl = matches in let jr = picker.picked(frame, this.s(1)) in jl || jr)
                    jflow <- 200030
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "WasRerolled") then
                    matches <- (let jl = matches in let jr = picker.rerolled(frame) in jl || jr)
                    jflow <- 200030
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "Clear") then
                    picker.clear()
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "AddCard") then
                    picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7))
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "SetTitle") then
                    picker.title <- this.s(1)
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "SetSubtitle") then
                    picker.subtitle <- this.s(1)
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "SetRerollText") then
                    picker.rerollText <- this.s(1)
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "SetRerollCount") then
                    picker.rerolls <- JMath.max(0, JR.d2i(float (this.n(1))))
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "Open") then
                    picker.open_(this.state)
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || jsw31 = "Close") then
                    picker.close(this.state)
                    jflow <- 100031
                    jfall31 <- true
                if jflow = 0 && (jfall31 || not (false || jsw31 = "IsOpen" || jsw31 = "WasCardPicked" || jsw31 = "IsCardPicked" || jsw31 = "WasRerolled" || jsw31 = "Clear" || jsw31 = "AddCard" || jsw31 = "SetTitle" || jsw31 = "SetSubtitle" || jsw31 = "SetRerollText" || jsw31 = "SetRerollCount" || jsw31 = "Open" || jsw31 = "Close")) then
                    jret <- false
                    jflow <- 1
                    jfall31 <- true
                if jflow = 100031 then jflow <- 0
                if jflow = 0 then
                    matches <- true
            if jflow = 200030 then jflow <- 0
        if jflow = 100030 then jflow <- 0
        if jflow = 0 then
            jret <- this.inverted <> matches
            jflow <- 1
        jret
    
    member this.inventory() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(0), this.selection)
        let mutable op : string = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
        let mutable matched : bool = false
        let jarr32 = JR.toArray(this.selection)
        let mutable ji32 = 0
        while jflow = 0 && (ji32 < jarr32.Length) do
            let mutable layer : GDGameLayer = (box (jarr32.[ji32]) :?> GDGameLayer)
            ji32 <- ji32 + 1
            let mutable shop : GDShopDialog = layer.shop
            if (JR.same(shop, GDShopDialog.EMPTY)) then
                jflow <- 200032
            if jflow = 0 then
                ignore (shop.input(this.state, layer))
                let jsw33 = op
                let mutable jfall33 = false
                if jflow = 0 && (jfall33 || jsw33 = "IsOpen") then
                    matched <- (let jl = matched in let jr = layer.isVisible() in jl || jr)
                    jflow <- 200032
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "IsItemBought") then
                    matched <- (let jl = matched in let jr = (not (JString.isEmpty(shop.bought()))) in jl || jr)
                    jflow <- 200032
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "WasItemBought") then
                    matched <- (let jl = matched in let jr = JString.equals(shop.bought(), this.s(1)) in jl || jr)
                    jflow <- 200032
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "IsPurchaseFailed") then
                    matched <- (let jl = matched in let jr = (not (JString.isEmpty(shop.failure()))) in jl || jr)
                    jflow <- 200032
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "WasClosed") then
                    matched <- (let jl = matched in let jr = shop.closed(this.state.frameIndex()) in jl || jr)
                    jflow <- 200032
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "IsItemLocked") then
                    matched <- (let jl = matched in let jr = (shop.known(this.s(1)) && shop.item(this.s(1)).locked) in jl || jr)
                    jflow <- 200032
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "Open") then
                    shop.open_(layer, this.state.frameIndex())
                    jflow <- 100033
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "Amount") then
                    matched <- (let jl = matched in let jr = this.matches(float (shop.amount()), 1) in jl || jr)
                    jflow <- 200032
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "SetAmount") then
                    shop.amount(JR.d2i(float (this.adjusted(float (shop.amount()), 1))))
                    jflow <- 100033
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "SetAmountInstantly") then
                    shop.amount(JR.d2i(float (this.n(1))))
                    jflow <- 100033
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "SetMoney") then
                    shop.money(this.s(1), JR.d2i(float (this.n(2))))
                    jflow <- 100033
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "AddItem") then
                    shop.add(this.s(1), this.s(2), this.s(3), JR.d2i(float (this.n(4))), this.s(5), this.s(6))
                    jflow <- 100033
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "AddItemsFromVariable") then
                    let mutable source : string = this.p(1)
                    let mutable values : obj = this.variables.get(this.owner(source), source)
                    let mutable i : int = 0
                    while this.variables.has(values, Integer.toString_jstatic(i)) do
                        let mutable row : obj = this.variables.get(values, Integer.toString_jstatic(i))
                        shop.add(this.variables.get(row, "Id").ToString(), this.variables.get(row, "Title").ToString(), this.variables.get(row, "Description").ToString(), JR.d2i(float (this.numericVariable(row, "Price"))), this.variables.get(row, "Icon").ToString(), this.variables.get(row, "Category").ToString())
                        i <- i + 1
                    jflow <- 100033
                    jfall33 <- true
                if jflow = 0 && (jfall33 || jsw33 = "SaveToVariable" || jsw33 = "LoadFromVariable") then
                    let mutable path : string = JR.nn(this.p(1)) + JR.nn(".ShopInventory")
                    if JString.equals("SaveToVariable", op) then
                        this.variables.set(this.owner(path), path, shop.save())
                    elif this.variables.has(this.owner(path), path) then
                        ignore (shop.load(this.variables.get(this.owner(path), path).ToString()))
                    jflow <- 100033
                    jfall33 <- true
                if jflow = 0 && (jfall33 || not (false || jsw33 = "IsOpen" || jsw33 = "IsItemBought" || jsw33 = "WasItemBought" || jsw33 = "IsPurchaseFailed" || jsw33 = "WasClosed" || jsw33 = "IsItemLocked" || jsw33 = "Open" || jsw33 = "Amount" || jsw33 = "SetAmount" || jsw33 = "SetAmountInstantly" || jsw33 = "SetMoney" || jsw33 = "AddItem" || jsw33 = "AddItemsFromVariable" || jsw33 = "SaveToVariable" || jsw33 = "LoadFromVariable")) then
                    let mutable id_ : string = this.s(1)
                    if not (shop.known(id_)) then
                        jflow <- 200032
                    if jflow = 0 then
                        let mutable item : GDShopDialog_Item = shop.item(id_)
                        let jsw35 = op
                        let mutable jfall35 = false
                        if jflow = 0 && (jfall35 || jsw35 = "SetItemMaxLevel") then
                            item.max <- JMath.max(0, JR.d2i(float (this.n(2))))
                            jflow <- 100035
                            jfall35 <- true
                        if jflow = 0 && (jfall35 || jsw35 = "SetItemLevel") then
                            item.level <- JMath.max(0, JR.d2i(float (this.n(2))))
                            jflow <- 100035
                            jfall35 <- true
                        if jflow = 0 && (jfall35 || jsw35 = "SetItemPriceMultiplier") then
                            item.multiplier <- JMath.max(0.0, this.n(2))
                            jflow <- 100035
                            jfall35 <- true
                        if jflow = 0 && (jfall35 || jsw35 = "SetItemCurrency") then
                            item.currency <- this.s(2)
                            jflow <- 100035
                            jfall35 <- true
                        if jflow = 0 && (jfall35 || jsw35 = "SetItemCanBeEquipped") then
                            item.equip <- JString.equals("yes", this.p(2)) || Boolean.parseBoolean(this.p(2))
                            jflow <- 100035
                            jfall35 <- true
                        if jflow = 0 && (jfall35 || jsw35 = "EquipItem") then
                            shop.equip(item)
                            jflow <- 100035
                            jfall35 <- true
                        if jflow = 0 && (jfall35 || jsw35 = "LockItem") then
                            item.locked <- JString.equals("yes", this.p(2)) || Boolean.parseBoolean(this.p(2))
                            item.lockReason <- this.s(3)
                            jflow <- 100035
                            jfall35 <- true
                        if jflow = 0 && (jfall35 || not (false || jsw35 = "SetItemMaxLevel" || jsw35 = "SetItemLevel" || jsw35 = "SetItemPriceMultiplier" || jsw35 = "SetItemCurrency" || jsw35 = "SetItemCanBeEquipped" || jsw35 = "EquipItem" || jsw35 = "LockItem")) then
                            jret <- false
                            jflow <- 1
                            jfall35 <- true
                        if jflow = 100035 then jflow <- 0
                        if jflow = 0 then
                            jflow <- 100033
                    jfall33 <- true
                if jflow = 100033 then jflow <- 0
                if jflow = 0 then
                    matched <- true
            if jflow = 200032 then jflow <- 0
        if jflow = 100032 then jflow <- 0
        if jflow = 0 then
            jret <- this.inverted <> matched
            jflow <- 1
        jret
    
    member this.dialog() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.equals(this.type_, "SettingsDialog::IsToggleOn") then
            jret <- this.inverted <> (this.state.dialogs.number(this.s(1)) >= 0.5)
            jflow <- 1
        if jflow = 0 then
            if JString.equals(this.type_, "SettingsDialog::ChoiceValue") then
                jret <- this.inverted <> GDInstructionOperands.compare(float (JString.compareTo(this.state.dialogs.label(this.s(3)), this.s(2))), this.p(1), 0.0)
                jflow <- 1
            if jflow = 0 then
                this.collect(this.p(0), this.selection)
                let mutable operation : string = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
                let mutable matched : bool = false
                let jarr36 = JR.toArray(this.selection)
                let mutable ji36 = 0
                while jflow = 0 && (ji36 < jarr36.Length) do
                    let mutable layer : GDGameLayer = (box (jarr36.[ji36]) :?> GDGameLayer)
                    ji36 <- ji36 + 1
                    let mutable dialog : GDSettingsDialog = layer.dialog
                    if (JR.same(dialog, GDSettingsDialog.EMPTY)) then
                        jflow <- 200036
                    if jflow = 0 then
                        ignore (dialog.input(this.state, layer))
                        let jsw37 = operation
                        let mutable jfall37 = false
                        if jflow = 0 && (jfall37 || jsw37 = "AddSlider") then
                            dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8))
                            jflow <- 100037
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "AddChoice") then
                            dialog.choice(this.state, this.s(1), this.s(2), this.s(3), JR.d2i(float (this.n(4))), this.s(5))
                            jflow <- 100037
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "AddToggle") then
                            dialog.toggle(this.state, this.s(1), this.s(2), (JString.equalsIgnoreCase("yes", this.p(3)) || Boolean.parseBoolean(this.p(3))), this.s(4))
                            jflow <- 100037
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "SetDescription") then
                            dialog.describe(this.s(1), this.s(2))
                            jflow <- 100037
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "Open") then
                            dialog.open_(this.state, layer)
                            jflow <- 100037
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "IsOpen") then
                            matched <- (let jl = matched in let jr = layer.isVisible() in jl || jr)
                            jflow <- 200036
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "WasClosed") then
                            matched <- (let jl = matched in let jr = dialog.wasClosed(this.state.frameIndex()) in jl || jr)
                            jflow <- 200036
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "WasAnySettingChanged") then
                            matched <- (let jl = matched in let jr = dialog.changed(this.state.frameIndex()) in jl || jr)
                            jflow <- 200036
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "IsSelectionMoved") then
                            matched <- (let jl = matched in let jr = dialog.moved(this.state.frameIndex()) in jl || jr)
                            jflow <- 200036
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || jsw37 = "IsButtonClicked") then
                            matched <- (let jl = matched in let jr = dialog.clicked(this.s(1)) in jl || jr)
                            jflow <- 200036
                            jfall37 <- true
                        if jflow = 0 && (jfall37 || not (false || jsw37 = "AddSlider" || jsw37 = "AddChoice" || jsw37 = "AddToggle" || jsw37 = "SetDescription" || jsw37 = "Open" || jsw37 = "IsOpen" || jsw37 = "WasClosed" || jsw37 = "WasAnySettingChanged" || jsw37 = "IsSelectionMoved" || jsw37 = "IsButtonClicked")) then
                            jret <- false
                            jflow <- 1
                            jfall37 <- true
                        if jflow = 100037 then jflow <- 0
                        if jflow = 0 then
                            matched <- true
                    if jflow = 200036 then jflow <- 0
                if jflow = 100036 then jflow <- 0
                if jflow = 0 then
                    jret <- this.inverted <> matched
                    jflow <- 1
        jret
    
    member this.withAbsorptionSlots(source: int, target: int) : GDInstruction =
        this.absorptionSource <- source
        this.absorptionTarget <- target
        this
    
    member this.execute(index: int, picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.context <- picked
        this.selection.clear()
        this.selected <- 0
        if (not (JString.isEmpty(this.directoryResult))) && (not (JString.equals(GDDirectories.OK, this.variables.get(this.scene, this.directoryResult)))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if ((JString.equals(this.type_, "Absorbus::PlaceImage") || JString.equals(this.type_, "Absorbus::RemoveWithImage")) || JString.equals(this.type_, "Absorbus::Absorb")) || JString.equals(this.type_, "Absorbus::AreGoingNearer") then
                jret <- this.inverted <> GDAbsorbus.execute(this, this.type_, picked, this.absorptionSource, this.absorptionTarget)
                jflow <- 1
            if jflow = 0 then
                if JString.startsWith(this.type_, "JointConnector::") then
                    jret <- GDJointConnector.execute(this, this.type_, picked, index)
                    jflow <- 1
                if jflow = 0 then
                    if JString.equals(this.type_, "DungeonGenerator::GenerateDungeonRooms") || JString.equals(this.type_, "DungeonGenerator::GenerateDungeonCave") then
                        jret <- GDDungeonGenerator.generate(this, JString.endsWith(this.type_, "Cave"), this.namedObjects, this.dungeonImages)
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equals(this.type_, "DungeonGenerator::IsRoomEntrance") then
                            this.collect(this.p(1), this.selection)
                            jret <- this.inverted <> ((not (this.selection.isEmpty())) && (this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") <> (0.0)))
                            jflow <- 1
                        if jflow = 0 then
                            if JString.startsWith(this.type_, "DialogueTree::") then
                                jret <- this.inverted <> this.state.dialogue.execute(this, JString.substring(this.type_, JString.length("DialogueTree::")), this.state.frameIndex())
                                jflow <- 1
                            if jflow = 0 then
                                if JString.startsWith(this.type_, "BoidsMovement::BoidsMovement::") then
                                    let mutable operation : string = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
                                    if JString.equals("MoveToObject", operation) then
                                        this.collect(this.p(2), this.selection)
                                        if this.selection.isEmpty() then
                                            jret <- false
                                            jflow <- 1
                                        if jflow = 0 then
                                            let mutable target : GDGameLayer = (box (this.selection.get(0)) :?> GDGameLayer)
                                            this.collect(this.p(0), this.selection)
                                            let mutable weight : float = this.n(3)
                                            let jarr42 = JR.toArray(this.selection)
                                            let mutable ji42 = 0
                                            while ji42 < jarr42.Length do
                                                let mutable bird : GDGameLayer = (box (jarr42.[ji42]) :?> GDGameLayer)
                                                ji42 <- ji42 + 1
                                                this.state.flock.seek(bird, target, weight)
                                    elif JString.equals("MoveToPosition", operation) then
                                        let mutable x : float = this.n(2)
                                        let mutable y : float = this.n(3)
                                        let mutable weight : float = this.n(4)
                                        this.collect(this.p(0), this.selection)
                                        let jarr41 = JR.toArray(this.selection)
                                        let mutable ji41 = 0
                                        while ji41 < jarr41.Length do
                                            let mutable bird : GDGameLayer = (box (jarr41.[ji41]) :?> GDGameLayer)
                                            ji41 <- ji41 + 1
                                            this.state.flock.seek(bird, x, y, weight)
                                    elif JString.equals("AvoidObject", operation) then
                                        let mutable radius : float = this.n(3)
                                        let mutable weight : float = this.n(4)
                                        let mutable obstacles : ArrayList = (new ArrayList())
                                        this.collect(this.p(2), obstacles)
                                        this.collect(this.p(0), this.selection)
                                        let jarr39 = JR.toArray(this.selection)
                                        let mutable ji39 = 0
                                        while ji39 < jarr39.Length do
                                            let mutable bird : GDGameLayer = (box (jarr39.[ji39]) :?> GDGameLayer)
                                            ji39 <- ji39 + 1
                                            let jarr40 = JR.toArray(obstacles)
                                            let mutable ji40 = 0
                                            while ji40 < jarr40.Length do
                                                let mutable obstacle : GDGameLayer = (box (jarr40.[ji40]) :?> GDGameLayer)
                                                ji40 <- ji40 + 1
                                                if not (JR.same(bird, obstacle)) then
                                                    this.state.flock.avoid(bird, float (obstacle.gdObject.CenterX()), float (obstacle.gdObject.CenterY()), radius, weight)
                                    elif JString.startsWith(operation, "Set") then
                                        this.collect(this.p(0), this.selection)
                                        let mutable key : string = JString.substring(operation, 3)
                                        let mutable value : float = this.n(2)
                                        let jarr38 = JR.toArray(this.selection)
                                        let mutable ji38 = 0
                                        while ji38 < jarr38.Length do
                                            let mutable bird : GDGameLayer = (box (jarr38.[ji38]) :?> GDGameLayer)
                                            ji38 <- ji38 + 1
                                            this.state.flock.set(bird, key, value)
                                    if jflow = 0 then
                                        jret <- true
                                        jflow <- 1
                                if jflow = 0 then
                                    if JString.equals(this.type_, "GameOverDialog::GameOverDialog::SetScore") || JString.equals(this.type_, "GameOverDialog::GameOverDialog::IsRetryClicked") then
                                        this.collect(this.p(0), this.selection)
                                        let mutable accepted : bool = false
                                        let jarr43 = JR.toArray(this.selection)
                                        let mutable ji43 = 0
                                        while jflow = 0 && (ji43 < jarr43.Length) do
                                            let mutable dialogLayer : GDGameLayer = (box (jarr43.[ji43]) :?> GDGameLayer)
                                            ji43 <- ji43 + 1
                                            let mutable gameOver : GDGameOverDialog = dialogLayer.gameOverDialog
                                            if (JR.same(gameOver, GDGameOverDialog.EMPTY)) then
                                                jflow <- 200043
                                            if jflow = 0 then
                                                if JString.endsWith(this.type_, "::SetScore") then
                                                    gameOver.setScore(JR.d2i(float (this.n(1))))
                                                    accepted <- true
                                                else
                                                    accepted <- (let jl = accepted in let jr = gameOver.retryClicked(this.state, dialogLayer) in jl || jr)
                                            if jflow = 200043 then jflow <- 0
                                        if jflow = 100043 then jflow <- 0
                                        if jflow = 0 then
                                            jret <- this.inverted <> accepted
                                            jflow <- 1
                                    if jflow = 0 then
                                        if this.state.quests.enabled && ((((((JString.startsWith(this.type_, "InventoryUI::") || JString.startsWith(this.type_, "Objectives::")) || JString.startsWith(this.type_, "ObjectiveMarker::")) || JString.startsWith(this.type_, "PauseMenu::PauseDialog::")) || JString.equals(this.type_, "Inventories::SetItemCount")) || JString.equals(this.type_, "Inventories::SetIsItemEquipped")) || JString.equals(this.type_, "Inventories::RemoveItem")) then
                                            jret <- this.inverted <> this.state.quests.process_(this, this.type_)
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.startsWith(this.type_, "CharacterSelector::CharacterSelector::") then
                                                this.collect(this.p(0), this.selection)
                                                let mutable operation : string = JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2))
                                                let mutable matched : bool = false
                                                let jarr44 = JR.toArray(this.selection)
                                                let mutable ji44 = 0
                                                while ji44 < jarr44.Length do
                                                    let mutable layer : GDGameLayer = (box (jarr44.[ji44]) :?> GDGameLayer)
                                                    ji44 <- ji44 + 1
                                                    if not (JR.same(layer.characterSelector, GDCharacterSelector.EMPTY)) then
                                                        matched <- (let jl = matched in let jr = layer.characterSelector.process_(this, layer, operation) in jl || jr)
                                                jret <- this.inverted <> matched
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.startsWith(this.type_, "WeaponHUD::WeaponHUD::") then
                                                    jret <- this.weaponHud()
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.startsWith(this.type_, "UpgradePicker::UpgradePicker::") then
                                                        jret <- this.upgradePicker()
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if JString.startsWith(this.type_, "DialogueBox::DialogueBox::") then
                                                            jret <- this.dialogueBox()
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if JString.equals(this.type_, "FlashTransitionPainter::FlashTransitionPainter::PaintEffect") then
                                                                jret <- this.transition(true)
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                if JString.equals(this.type_, "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd") then
                                                                    jret <- this.transition(false)
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    if JString.startsWith(this.type_, "Shop::ShopDialog::") || JString.startsWith(this.type_, "Shop::CurrencyCounter::") then
                                                                        jret <- this.inventory()
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        if JString.equals(this.type_, "FloatingText::FloatingText::SetText") then
                                                                            this.collect(this.p(0), this.selection)
                                                                            if this.selection.isEmpty() then
                                                                                jret <- false
                                                                                jflow <- 1
                                                                            if jflow = 0 then
                                                                                let mutable label : GDGameLayer = (box (this.selection.get((this.selection.size() - 1))) :?> GDGameLayer)
                                                                                label.floatingLabel <- this.s(2)
                                                                                this.state.tweens.start(label, "Notice", false, ((float (label.getYP())) - this.noticeDistance), "easeOutQuad", this.state.sceneTime(), JR.d2l(float (((1000.0) * this.noticeSeconds))), true)
                                                                                jret <- true
                                                                                jflow <- 1
                                                                        if jflow = 0 then
                                                                            if JString.startsWith(this.type_, "SettingsDialog::") || JString.startsWith(this.type_, "PauseMenu::PauseDialog::") then
                                                                                jret <- this.dialog()
                                                                                jflow <- 1
                                                                            if jflow = 0 then
                                                                                if JString.startsWith(this.type_, "TitleMenu::TitleMenu::") then
                                                                                    let mutable name : string = this.p(0)
                                                                                    this.collect(name, this.selection)
                                                                                    let mutable check : bool = JString.endsWith(this.type_, "::WasAnyButtonClicked")
                                                                                    let mutable clicked : bool = false
                                                                                    let jarr45 = JR.toArray(this.selection)
                                                                                    let mutable ji45 = 0
                                                                                    while jflow = 0 && (ji45 < jarr45.Length) do
                                                                                        let mutable layer : GDGameLayer = (box (jarr45.[ji45]) :?> GDGameLayer)
                                                                                        ji45 <- ji45 + 1
                                                                                        let mutable menu : GDTitleMenu = layer.titleMenu
                                                                                        if (JR.same(menu, GDTitleMenu.EMPTY)) then
                                                                                            jflow <- 200045
                                                                                        if jflow = 0 then
                                                                                            if check && menu.input(this.state, layer) then
                                                                                                ignore (this.state.titleClicks.put(name, menu.clicked()))
                                                                                                clicked <- true
                                                                                            elif JString.endsWith(this.type_, "::SetButtonEnabled") then
                                                                                                menu.enable(this.s(1), (JString.equalsIgnoreCase("yes", this.p(2)) || JString.equalsIgnoreCase("true", this.p(2))))
                                                                                            elif JString.endsWith(this.type_, "::ShowMenu") || JString.endsWith(this.type_, "::HideMenu") then
                                                                                                menu.show(layer, JString.endsWith(this.type_, "::ShowMenu"))
                                                                                        if jflow = 200045 then jflow <- 0
                                                                                    if jflow = 100045 then jflow <- 0
                                                                                    if jflow = 0 then
                                                                                        if check && (not (clicked)) then
                                                                                            ignore (this.state.titleClicks.remove(name))
                                                                                        jret <- (not (check)) || (this.inverted <> clicked)
                                                                                        jflow <- 1
                                                                                if jflow = 0 then
                                                                                    if this.choiceBounds.Length > 0 then
                                                                                        this.collect(this.choiceName, this.selection)
                                                                                        let jarr46 = JR.toArray(this.selection)
                                                                                        let mutable ji46 = 0
                                                                                        while jflow = 0 && (ji46 < jarr46.Length) do
                                                                                            let mutable choice : GDGameLayer = (box (jarr46.[ji46]) :?> GDGameLayer)
                                                                                            ji46 <- ji46 + 1
                                                                                            if this.state.choiceClicked(choice, this.choiceBounds) then
                                                                                                jret <- not (this.inverted)
                                                                                                jflow <- 1
                                                                                            if jflow = 200046 then jflow <- 0
                                                                                        if jflow = 100046 then jflow <- 0
                                                                                        if jflow = 0 then
                                                                                            jret <- this.inverted
                                                                                            jflow <- 1
                                                                                    if jflow = 0 then
                                                                                        if JString.equals("RTSUnitSelection::IsSelected", this.type_) || JString.equals("RTSUnitSelection::IsPreSelected", this.type_) then
                                                                                            this.collect(this.p(1), this.selection)
                                                                                            let mutable pending : bool = JString.endsWith(this.type_, "::IsPreSelected")
                                                                                            let jarr47 = picked
                                                                                            let mutable ji47 = 0
                                                                                            while jflow = 0 && (ji47 < jarr47.Length) do
                                                                                                let mutable unit_ : GDGameLayer = jarr47.[ji47]
                                                                                                ji47 <- ji47 + 1
                                                                                                if (not (JR.same(unit_, null))) && this.selection.contains(unit_) then
                                                                                                    jret <- this.inverted <> this.state.unitSelection.contains(unit_, pending)
                                                                                                    jflow <- 1
                                                                                                if jflow = 200047 then jflow <- 0
                                                                                            if jflow = 100047 then jflow <- 0
                                                                                            if jflow = 0 then
                                                                                                let mutable i : int = 0
                                                                                                while jflow = 0 && (i < this.selection.size()) do
                                                                                                    let mutable candidate : GDGameLayer = (box (this.selection.get(i)) :?> GDGameLayer)
                                                                                                    if (index >= 0) && (i <> index) then
                                                                                                        jflow <- 200048
                                                                                                    if jflow = 0 then
                                                                                                        if this.inverted <> this.state.unitSelection.contains(candidate, pending) then
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                    if jflow = 200048 then jflow <- 0
                                                                                                    if jflow = 0 then i <- i + 1
                                                                                                if jflow = 100048 then jflow <- 0
                                                                                                if jflow = 0 then
                                                                                                    jret <- false
                                                                                                    jflow <- 1
                                                                                        if jflow = 0 then
                                                                                            if JString.equals(this.type_, "TileMapTools::TileIdAtObject") then
                                                                                                jret <- this.gridCell()
                                                                                                jflow <- 1
                                                                                            if jflow = 0 then
                                                                                                if this.sceneConditionArguments >= 0 then
                                                                                                    jret <- this.evaluateSceneCondition(index, picked)
                                                                                                    jflow <- 1
                                                                                                if jflow = 0 then
                                                                                                    let mutable name : string = this.p(0)
                                                                                                    let jsw49 = this.type_
                                                                                                    let mutable jfall49 = false
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ObjectSlicer::SliceObjectIntoPieces") then
                                                                                                        jret <- this.sliceObjects(picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CreateByName") then
                                                                                                        if true then
                                                                                                            let mutable requested : string = this.s(2)
                                                                                                            if not (this.namedObjects.containsKey(requested)) then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable created : GDGameLayer = ((box (this.namedObjects.get(requested)) :?> GDExtensionObjectList)).create(this.state, JR.d2i(float (this.n(3))), JR.d2i(float (this.n(4))), this.s(5))
                                                                                                                this.pick(picked, created)
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "TileMapTools::SnapOnTile" || jsw49 = "TileMapTools::SetTileIdAtObject" || jsw49 = "TileMapTools::RemoveTileAtObject") then
                                                                                                        jret <- this.gridCell()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RTSUnitSelection::RTSUnitSelection") then
                                                                                                        if true then
                                                                                                            if this.selectionBoxes.Length = 0 then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable boxes : GDExtensionObjectList = this.selectionBoxes.[0]
                                                                                                                if boxes.instances.size() = 0 then
                                                                                                                    ignore (boxes.create(this.state, 0, 0, this.s(3)))
                                                                                                                let mutable painter : GDGameLayer = (box (boxes.instances.get(0)) :?> GDGameLayer)
                                                                                                                painter.gdObject.zOrder <- JR.d2i(float (this.n(4)))
                                                                                                                painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder)
                                                                                                                this.state.updateDepth(painter)
                                                                                                                this.collect(this.p(1), this.selection)
                                                                                                                this.state.unitSelection.update(this.state, this.selection, painter, this.util.MouseX(), this.util.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor)
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RoomBasedCameraMovement::ActiveRoomChanged") then
                                                                                                        jret <- this.inverted <> this.state.roomCamera.changed
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RoomBasedCameraMovement::IsCameraMoving") then
                                                                                                        jret <- this.inverted <> this.state.roomCamera.moving
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RoomBasedCameraMovement::IsCameraZooming") then
                                                                                                        jret <- this.inverted <> this.state.roomCamera.zooming
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RoomBasedCameraMovement::MoveCameraToActiveRoom") then
                                                                                                        if true then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            let mutable triggers : ArrayList = (new ArrayList())
                                                                                                            this.collect(this.p(2), triggers)
                                                                                                            if triggers.isEmpty() then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                this.state.roomCamera.follow(this.state, this.selection, ((box (triggers.get(0)) :?> GDGameLayer)).gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util.SceneWindowWidth(), this.util.SceneWindowHeight())
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Noise::Create") then
                                                                                                        ignore (this.state.noiseFrequencies.putIfAbsent(this.s(1), Double.valueOf(1.0)))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Noise::SetSeed") then
                                                                                                        this.state.noise.setSeed(JR.d2i(float (this.n(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Noise::SetFrequency") then
                                                                                                        ignore (this.state.noiseFrequencies.put(this.s(2), Double.valueOf(this.n(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Noise::SetOctaves") then
                                                                                                        ignore (this.state.noiseOctaves.put(this.s(2), Integer.valueOf(JMath.max(1, JR.d2i(float (this.n(1)))))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Noise::SetPersistence") then
                                                                                                        ignore (this.state.noisePersistence.put(this.s(2), Double.valueOf(this.n(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Noise::SetLacunarity") then
                                                                                                        ignore (this.state.noiseLacunarity.put(this.s(2), Double.valueOf(this.n(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Checkpoints::SaveCheckpoint" || jsw49 = "Checkpoints::CheckpointExist" || jsw49 = "Checkpoints::LoadCheckpoint") then
                                                                                                        if true then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            let mutable save : bool = JString.endsWith(this.type_, "::SaveCheckpoint")
                                                                                                            let mutable exists : bool = JString.endsWith(this.type_, "::CheckpointExist")
                                                                                                            if this.selection.isEmpty() then
                                                                                                                jret <- exists && this.inverted
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable key : string = this.s((if save then 4 else (if exists then 2 else 3)))
                                                                                                                let mutable horizontal : string = JR.nn("__Checkpoints.Position.X") + JR.nn(key)
                                                                                                                let mutable vertical : string = JR.nn("__Checkpoints.Position.Y") + JR.nn(key)
                                                                                                                if save then
                                                                                                                    let mutable x : float = this.n(2)
                                                                                                                    let mutable y : float = this.n(3)
                                                                                                                    let mutable selectedOwner : bool = false
                                                                                                                    let jarr50 = this.context
                                                                                                                    let mutable ji50 = 0
                                                                                                                    while jflow = 0 && (ji50 < jarr50.Length) do
                                                                                                                        let mutable candidate : GDGameLayer = jarr50.[ji50]
                                                                                                                        ji50 <- ji50 + 1
                                                                                                                        if this.selection.contains(candidate) then
                                                                                                                            selectedOwner <- true
                                                                                                                            jflow <- 100050
                                                                                                                        if jflow = 200050 then jflow <- 0
                                                                                                                    if jflow = 100050 then jflow <- 0
                                                                                                                    if jflow = 0 then
                                                                                                                        let jarr51 = JR.toArray(this.selection)
                                                                                                                        let mutable ji51 = 0
                                                                                                                        while jflow = 0 && (ji51 < jarr51.Length) do
                                                                                                                            let mutable owner : GDGameLayer = (box (jarr51.[ji51]) :?> GDGameLayer)
                                                                                                                            ji51 <- ji51 + 1
                                                                                                                            if selectedOwner && (not (JR.same(owner, this.sourceLayer(this.selection)))) then
                                                                                                                                jflow <- 200051
                                                                                                                            if jflow = 0 then
                                                                                                                                this.variables.set(owner.gdObject, horizontal, Double.valueOf(x))
                                                                                                                                this.variables.set(owner.gdObject, vertical, Double.valueOf(y))
                                                                                                                            if jflow = 200051 then jflow <- 0
                                                                                                                        if jflow = 100051 then jflow <- 0
                                                                                                                        if jflow = 0 then
                                                                                                                            jret <- true
                                                                                                                            jflow <- 1
                                                                                                                if jflow = 0 then
                                                                                                                    let mutable owner : GDObject = this.sourceLayer(this.selection).gdObject
                                                                                                                    let mutable present : bool = this.variables.has(owner, horizontal) && this.variables.has(owner, vertical)
                                                                                                                    if exists then
                                                                                                                        jret <- this.inverted <> present
                                                                                                                        jflow <- 1
                                                                                                                    if jflow = 0 then
                                                                                                                        if (not (present)) && (JString.equalsIgnoreCase("yes", this.p(4)) || JString.equalsIgnoreCase("true", this.p(4))) then
                                                                                                                            jret <- true
                                                                                                                            jflow <- 1
                                                                                                                        if jflow = 0 then
                                                                                                                            let mutable x : int = (if present then JR.d2i(float (this.numericVariable(owner, horizontal))) else 0)
                                                                                                                            let mutable y : int = (if present then JR.d2i(float (this.numericVariable(owner, vertical))) else 0)
                                                                                                                            let mutable targets : ArrayList = (new ArrayList())
                                                                                                                            this.collect(this.p(2), targets)
                                                                                                                            let jarr52 = JR.toArray(targets)
                                                                                                                            let mutable ji52 = 0
                                                                                                                            while ji52 < jarr52.Length do
                                                                                                                                let mutable target : GDGameLayer = (box (jarr52.[ji52]) :?> GDGameLayer)
                                                                                                                                ji52 <- ji52 + 1
                                                                                                                                target.setPosition(x, y, target.getZP())
                                                                                                                                target.updateGDObject(0L)
                                                                                                                            jret <- true
                                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject") then
                                                                                                        if true then
                                                                                                            let mutable copies : GDExtensionObjectList = (box (this.namedObjects.get(this.p(1))) :?> GDExtensionObjectList)
                                                                                                            if (JR.same(copies, null)) then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                ignore (copies.createGrid(this.state, JR.d2i(float (this.n(2))), JR.d2i(float (this.n(3))), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), JR.d2i(float (this.n(10)))))
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RectangularFloodFill::RectangularFloodFill") then
                                                                                                        if true then
                                                                                                            if this.floodTiles.Length = 0 then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                this.collect(this.p(1), this.selection)
                                                                                                                let jarr53 = JR.toArray(this.selection)
                                                                                                                let mutable ji53 = 0
                                                                                                                while ji53 < jarr53.Length do
                                                                                                                    let mutable rectangle : GDGameLayer = (box (jarr53.[ji53]) :?> GDGameLayer)
                                                                                                                    ji53 <- ji53 + 1
                                                                                                                    this.floodTiles.[0].fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), JR.d2i(float (this.n(6))))
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ChatBubble::ChatBubble::DrawChatBubble" || jsw49 = "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag") then
                                                                                                        this.collect(name, this.selection)
                                                                                                        if this.selection.isEmpty() || ((JR.same(this.bubble, GDChatBubble.NONE))) then
                                                                                                            jret <- false
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            this.bubble.update(JR.d2i(float (this.n(2))), JR.d2i(float (this.n(3))), this.bubbleString(0), this.bubbleString(1))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SpriteMasking::Mask") then
                                                                                                        let mutable masks : ArrayList = (new ArrayList())
                                                                                                        this.collect(this.p(2), masks)
                                                                                                        if masks.isEmpty() then
                                                                                                            jret <- false
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            let jarr54 = JR.toArray(this.selection)
                                                                                                            let mutable ji54 = 0
                                                                                                            while ji54 < jarr54.Length do
                                                                                                                let mutable masked : GDGameLayer = (box (jarr54.[ji54]) :?> GDGameLayer)
                                                                                                                ji54 <- ji54 + 1
                                                                                                                masked.clipToSprite((box (masks.get(0)) :?> GDGameLayer), this.maskAnchorX, this.maskAnchorY)
                                                                                                            jret <- not (this.selection.isEmpty())
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SpriteMasking::MaskWithShapePainter") then
                                                                                                        let mutable painters : ArrayList = (new ArrayList())
                                                                                                        this.collect(this.p(2), painters)
                                                                                                        if painters.isEmpty() then
                                                                                                            jret <- false
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            let jarr55 = JR.toArray(this.selection)
                                                                                                            let mutable ji55 = 0
                                                                                                            while ji55 < jarr55.Length do
                                                                                                                let mutable masked : GDGameLayer = (box (jarr55.[ji55]) :?> GDGameLayer)
                                                                                                                ji55 <- ji55 + 1
                                                                                                                masked.fieldMask <- ((box (painters.get(0)) :?> GDGameLayer)).field
                                                                                                            jret <- not (this.selection.isEmpty())
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CurvedMovement::CreatePathFromSvg") then
                                                                                                        this.state.curves.create(this.s(1), this.s(2))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CurvedMovement::ScalePath") then
                                                                                                        this.state.curves.scale(this.s(1), this.n(2), this.n(3))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetSceneVariableAsBoolean") then
                                                                                                        let mutable beforeFlag : obj = (if this.variables.has(this.scene, name) then this.variables.get(this.scene, name) else null)
                                                                                                        let mutable sceneFlag : bool = this.flag((if (box (beforeFlag) :? Number) then ((box (beforeFlag) :?> Number)).doubleValue() <> (0.0) else JR.equals(true, beforeFlag)))
                                                                                                        if (box (beforeFlag) :? Number) then
                                                                                                            this.variables.set(this.scene, name, Integer.valueOf((if sceneFlag then 1 else 0)))
                                                                                                        else
                                                                                                            this.variables.set(this.scene, name, Boolean.valueOf(sceneFlag))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SceneVariableAsBoolean") then
                                                                                                        let mutable flagValue : obj = this.variables.get(this.scene, name)
                                                                                                        let mutable actualFlag : bool = (if (box (flagValue) :? Number) then ((box (flagValue) :?> Number)).doubleValue() <> (0.0) else JR.equals(true, flagValue))
                                                                                                        jret <- this.inverted <> (actualFlag = Boolean.parseBoolean(this.p(1)))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ToggleSceneVariableAsBoolean") then
                                                                                                        this.toggle(this.scene, name)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ToggleGlobalVariableAsBoolean") then
                                                                                                        this.toggle(this.game, name)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "PushNumber" || jsw49 = "SceneVariablePushNumber") then
                                                                                                        this.variables.resize((if JString.equals(this.type_, "PushNumber") then (box (this.owner(name))) else (box (this.scene))), name, 0, this.n(1), true)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "GlobalVariablePushString" || jsw49 = "PushString") then
                                                                                                        this.variables.pushString((if JString.equals(this.type_, "GlobalVariablePushString") then (box (this.game)) else (box (this.owner(name)))), name, this.s(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ArrayTools::AppendAll") then
                                                                                                        this.variables.appendAll(this.scene, this.p(1), this.p(2))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ArrayTools::ObjectShuffle") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        let jarr56 = JR.toArray(this.selection)
                                                                                                        let mutable ji56 = 0
                                                                                                        while ji56 < jarr56.Length do
                                                                                                            let mutable targetLayer : GDGameLayer = (box (jarr56.[ji56]) :?> GDGameLayer)
                                                                                                            ji56 <- ji56 + 1
                                                                                                            this.variables.reorder(targetLayer.gdObject, this.p(2), true)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ArrayTools::Shuffle" || jsw49 = "ArrayTools::Sort") then
                                                                                                        this.variables.reorder(this.scene, this.p(1), JString.equals(this.type_, "ArrayTools::Shuffle"))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VariableClearChildren" || jsw49 = "ClearVariableChildren") then
                                                                                                        let mutable owner : obj = this.owner(name)
                                                                                                        let mutable children : obj = this.variables.get(owner, name)
                                                                                                        if (box (children) :? string[][]) then
                                                                                                            this.variables.set(owner, name, (JR.newArray2<string>(0, 0)))
                                                                                                        elif (not (JR.same(children, null))) && JClass.isArray(JR.getClass(children)) then
                                                                                                            this.variables.set(owner, name, JArray.newInstance(JClass.getComponentType(JR.getClass(children)), 0))
                                                                                                        elif (box (children) :? HashMap) then
                                                                                                            ((box (children) :?> HashMap)).clear()
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SceneVariableRemoveAt" || jsw49 = "GlobalVariableRemoveAt") then
                                                                                                        this.variables.removeAt((if JString.equals(this.type_, "GlobalVariableRemoveAt") then (box (this.game)) else (box (this.scene))), name, JR.d2i(float (this.n(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SceneVariableChildCount") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.variables.count(this.scene, name)), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RemoveVariableAt") then
                                                                                                        this.variables.resize(this.owner(name), name, JR.d2i(float (this.n(1))), 0.0, false)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VariableRemoveChild") then
                                                                                                        this.variables.removeChild(this.owner(name), name, this.s(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VariableChildExists2") then
                                                                                                        jret <- this.inverted <> this.variables.has(this.owner(name), (JR.nn(JR.nn(name) + JR.nn(".")) + JR.nn(this.s(1))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VariableChildCount") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.variables.count(this.owner(name), name)), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CompareArgumentAsNumber") then
                                                                                                        jret <- this.inverted <> this.matches(this.number(GDInstructionOperands.unquote(name)), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CopyVariableToArgument" || jsw49 = "CopyVariableToArgument2") then
                                                                                                        jret <- this.copyToArgument(name, this.structurePath(this.p(1)))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CopyArgumentToVariable2") then
                                                                                                        let mutable key : string = GDInstructionOperands.unquote(name)
                                                                                                        if not (this.arguments.containsKey(key)) then
                                                                                                            jret <- false
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            let mutable destination : string = this.structurePath(this.p(1))
                                                                                                            this.variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(key)))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SendAsyncRequest") then
                                                                                                        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), (Array.zeroCreate<GDNode> (0)))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "UnloadFile") then
                                                                                                        this.state.unloadStorage(this.s(0))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SpatialSound::SetSoundPosition") then
                                                                                                        this.game.positionSound(JR.d2i(float (this.n(1))), this.n(2), this.n(3), this.n(4))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SpatialSound::SetListenerPosition") then
                                                                                                        this.game.moveListener(this.n(0), this.n(1), this.n(2))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "GlobalVariableAsBoolean") then
                                                                                                        let mutable globalFlag : obj = this.variables.get(this.game, name)
                                                                                                        let mutable activeFlag : bool = (if (box (globalFlag) :? Number) then ((box (globalFlag) :?> Number)).doubleValue() <> (0.0) else JR.equals(true, globalFlag))
                                                                                                        jret <- this.inverted <> (activeFlag = Boolean.parseBoolean(this.p(1)))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetGlobalVariableAsBoolean") then
                                                                                                        this.variables.set(this.game, name, Boolean.valueOf(Boolean.parseBoolean(this.p(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "GlobalVolume") then
                                                                                                        jret <- this.inverted <> this.matches(this.game.masterVolume(), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Toolbar::SelectedTool") then
                                                                                                        jret <- this.inverted <> GDInstructionOperands.compare(float (JString.compareTo(this.state.selectedTool, this.s(2))), this.p(1), 0.0)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Toolbar::SetTool") then
                                                                                                        this.state.selectedTool <- this.s(2)
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        let jarr57 = JR.toArray(this.selection)
                                                                                                        let mutable ji57 = 0
                                                                                                        while ji57 < jarr57.Length do
                                                                                                            let mutable button : GDGameLayer = (box (jarr57.[ji57]) :?> GDGameLayer)
                                                                                                            ji57 <- ji57 + 1
                                                                                                            this.state.setSwitch(button, JString.equals(this.state.selectedTool, this.variables.get(button.gdObject, "BuildingName")))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Toolbar::UpdateToolSelection") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        let jarr58 = JR.toArray(this.selection)
                                                                                                        let mutable ji58 = 0
                                                                                                        while jflow = 0 && (ji58 < jarr58.Length) do
                                                                                                            let mutable button : GDGameLayer = (box (jarr58.[ji58]) :?> GDGameLayer)
                                                                                                            ji58 <- ji58 + 1
                                                                                                            if this.state.justSwitched(button, true) then
                                                                                                                let jarr59 = JR.toArray(this.selection)
                                                                                                                let mutable ji59 = 0
                                                                                                                while ji59 < jarr59.Length do
                                                                                                                    let mutable otherButton : GDGameLayer = (box (jarr59.[ji59]) :?> GDGameLayer)
                                                                                                                    ji59 <- ji59 + 1
                                                                                                                    if not (JR.same(otherButton, button)) then
                                                                                                                        this.state.setSwitch(otherButton, false)
                                                                                                                jflow <- 100058
                                                                                                            if jflow = 200058 then jflow <- 0
                                                                                                        if jflow = 100058 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            this.state.selectedTool <- "None"
                                                                                                            let jarr60 = JR.toArray(this.selection)
                                                                                                            let mutable ji60 = 0
                                                                                                            while jflow = 0 && (ji60 < jarr60.Length) do
                                                                                                                let mutable button : GDGameLayer = (box (jarr60.[ji60]) :?> GDGameLayer)
                                                                                                                ji60 <- ji60 + 1
                                                                                                                if this.state.checked_(button) then
                                                                                                                    this.state.selectedTool <- JString.valueOf(this.variables.get(button.gdObject, "BuildingName"))
                                                                                                                    jflow <- 100060
                                                                                                                if jflow = 200060 then jflow <- 0
                                                                                                            if jflow = 100060 then jflow <- 0
                                                                                                            if jflow = 0 then
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetGlobalVolume" || jsw49 = "ModGlobalVolume") then
                                                                                                        this.game.setMasterVolume(this.adjusted(this.game.masterVolume(), 1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetSoundChannelPitch" || jsw49 = "SetSoundChannelVolume" || jsw49 = "SetMusicChannelVolume" || jsw49 = "ModVolumeMusicCanal" || jsw49 = "ModPitchMusicChannel" || jsw49 = "ModPlayingOffsetMusicChannel" || jsw49 = "ModPlayingOffsetSoundChannel") then
                                                                                                        jret <- this.adjustAudioChannel()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SoundChannelPlayingOffset" || jsw49 = "MusicChannelPlayingOffset") then
                                                                                                        let mutable playback : GDGlobals_Channel = (box (((if JString.equals("SoundChannelPlayingOffset", this.type_) then this.game.soundChannels else this.game.musicChannels)).get(Integer.valueOf(JR.d2i(float (this.n(1)))))) :?> GDGlobals_Channel)
                                                                                                        jret <- this.inverted <> this.matches((if (JR.same(playback, null)) then 0.0 else (float (playback.player.getMediaTime())) / 1000000.0), 2)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SoundChannelPitch") then
                                                                                                        jret <- this.inverted <> this.matches(GDGlobals.pitch((box (this.game.soundChannels.get(Integer.valueOf(JR.d2i(float (this.n(1)))))) :?> GDGlobals_Channel)), 2)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "StopSoundChannel") then
                                                                                                        this.game.stopSoundChannel(JR.d2i(float (this.n(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "StopMusicChannel") then
                                                                                                        this.game.stopMusicChannel(JR.d2i(float (this.n(1))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "UnloadAllAudio") then
                                                                                                        this.game.unloadAllAudio(this.channels)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MusicPlaying") then
                                                                                                        jret <- this.inverted <> this.game.musicPlaying(JR.d2i(float (this.n(1))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MusicPaused") then
                                                                                                        jret <- this.inverted <> this.game.musicPaused(JR.d2i(float (this.n(1))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SoundChannelVolume") then
                                                                                                        if true then
                                                                                                            let mutable channel : GDGlobals_Channel = (box (this.game.soundChannels.get(Integer.valueOf(JR.d2i(float (this.n(1)))))) :?> GDGlobals_Channel)
                                                                                                            jret <- this.inverted <> this.matches((if (JR.same(channel, null)) then 0.0 else (float (channel.volume)) + channel.volumeFraction), 2)
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MusicChannelVolume" || jsw49 = "MusicCanalVolume") then
                                                                                                        let mutable music : GDGlobals_Channel = (box (this.game.musicChannels.get(Integer.valueOf(JR.d2i(float (this.n(1)))))) :?> GDGlobals_Channel)
                                                                                                        jret <- this.inverted <> this.matches((if (JR.same(music, null)) then 0.0 else (float (music.volume)) + music.volumeFraction), 2)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "FileSystem::MakeDirectory" || jsw49 = "FileSystem.MakeDirectory") then
                                                                                                        if true then
                                                                                                            let mutable created : bool = GDDirectories.getInstance().makeDirectory(this.s(0))
                                                                                                            if not (JString.isEmpty(this.p(1))) then
                                                                                                                this.variables.set(this.scene, this.p(1), (if created then GDDirectories.OK else GDDirectories.ERROR))
                                                                                                            jret <- created
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Screenshot::TakeScreenshot") then
                                                                                                        GDScreenshot.getInstance().save(this.s(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ShowLayer" || jsw49 = "HideLayer") then
                                                                                                        this.state.setLayerVisible(this.s(1), JString.equals(this.type_, "ShowLayer"))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LayerVisible") then
                                                                                                        jret <- this.inverted <> this.state.layerVisible(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetWindowTitle") then
                                                                                                        ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetAdaptGameResolutionAtRuntime") then
                                                                                                        this.util.setAdaptResolution(((JString.equals("yes", this.p(1)) || JString.equals("oui", this.p(1))) || Boolean.parseBoolean(this.p(1))), (if this.parameters.Length >= 4 then JR.d2i(float (this.n(2))) else 0), (if this.parameters.Length >= 4 then JR.d2i(float (this.n(3))) else 0))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetGameResolutionResizeMode") then
                                                                                                        this.util.setResizeMode(this.s(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "HideCursor" || jsw49 = "CacheSouris") then
                                                                                                        GDPointer.getInstance().setVisible(false)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ShowCursor" || jsw49 = "MontreSouris") then
                                                                                                        GDPointer.getInstance().setVisible(true)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "IsMouseInsideCanvas") then
                                                                                                        jret <- this.inverted <> this.util.mouseInsideCanvas()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CameraBorderLeft") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.state.cameraLeft(this.s(1))), 3)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CameraBorderTop") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.state.cameraTop(this.s(1))), 3)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CameraBorderRight") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.state.cameraLeft(this.s(1)) + this.util.SceneWindowWidth()), 3)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CameraBorderBottom") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.state.cameraTop(this.s(1)) + this.util.SceneWindowHeight()), 3)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CameraAngle") then
                                                                                                        jret <- this.inverted <> this.matches(((box (this.state.cameraAngles.getOrDefault(this.s(3), Double.valueOf(0.0))) :?> Double)).doubleValue(), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetCameraAngle" || jsw49 = "RotateCamera") then
                                                                                                        let mutable angleLayer : string = this.s(3)
                                                                                                        let mutable previousAngle : float = ((box (this.state.cameraAngles.getOrDefault(angleLayer, Double.valueOf(0.0))) :?> Double)).doubleValue()
                                                                                                        let mutable angleValue : float = this.n(2)
                                                                                                        let jsw61 = this.p(1)
                                                                                                        let mutable jfall61 = false
                                                                                                        if jflow = 0 && (jfall61 || jsw61 = "+") then
                                                                                                            angleValue <- previousAngle + angleValue
                                                                                                            jflow <- 100061
                                                                                                            jfall61 <- true
                                                                                                        if jflow = 0 && (jfall61 || jsw61 = "-") then
                                                                                                            angleValue <- previousAngle - angleValue
                                                                                                            jflow <- 100061
                                                                                                            jfall61 <- true
                                                                                                        if jflow = 0 && (jfall61 || jsw61 = "*") then
                                                                                                            angleValue <- previousAngle * angleValue
                                                                                                            jflow <- 100061
                                                                                                            jfall61 <- true
                                                                                                        if jflow = 0 && (jfall61 || jsw61 = "/") then
                                                                                                            if angleValue = (0.0) then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                angleValue <- previousAngle / angleValue
                                                                                                                jflow <- 100061
                                                                                                            jfall61 <- true
                                                                                                        if jflow = 0 && (jfall61 || jsw61 = "=" || jsw61 = "") then
                                                                                                            jflow <- 100061
                                                                                                            jfall61 <- true
                                                                                                        if jflow = 0 && (jfall61 || not (false || jsw61 = "+" || jsw61 = "-" || jsw61 = "*" || jsw61 = "/" || jsw61 = "=" || jsw61 = "")) then
                                                                                                            raise ((new JIllegalArgumentException((JR.nn("Camera rotation operator ") + JR.nn(this.p(1))))))
                                                                                                            jfall61 <- true
                                                                                                        if jflow = 100061 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            ignore (this.state.cameraAngles.put(angleLayer, Double.valueOf(angleValue)))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetGameResolutionSize") then
                                                                                                        this.util.setResolution(JR.d2i(float (this.n(1))), JR.d2i(float (this.n(2))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "FollowObjectsWithCamera::FollowObjectsWithCamera" || jsw49 = "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera") then
                                                                                                        jret <- this.followGroup()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CopyCameraSettings::CopyCameraSettings") then
                                                                                                        jret <- this.copyView()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "TravelToRandomPositions::TravelToRandomPositions") then
                                                                                                        jret <- this.travel(index, picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Tween::TweenSceneVariableNumber3") then
                                                                                                        this.state.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state.sceneTime(), JMath.round(((1000.0) * this.n(5))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Tween::TweenCameraPosition") then
                                                                                                        this.state.tweens.startCamera(this.state, this.s(1), this.s(4), (this.n(2) - ((float (this.util.SceneWindowWidth())) / 2.0)), (this.n(3) - ((float (this.util.SceneWindowHeight())) / 2.0)), this.s(6), JMath.round(this.n(5)))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ZoomCamera") then
                                                                                                        this.state.setCameraZoom(this.s(2), this.n(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetCameraCenterX") then
                                                                                                        jret <- this.moveCamera(true)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetCameraCenterY") then
                                                                                                        jret <- this.moveCamera(false)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ClampCamera") then
                                                                                                        this.clampCamera()
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "DragCameraWithPointer::DragCameraWithPointer") then
                                                                                                        this.dragCamera()
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "PauseMusicChannel" || jsw49 = "ResumeMusicChannel" || jsw49 = "RePlaySoundCanal" || jsw49 = "PauseSoundCanal" || jsw49 = "FadeMusicVolume" || jsw49 = "FadeSoundVolume") then
                                                                                                        let mutable channel : int = JR.d2i(float (this.n(1)))
                                                                                                        if channel >= 0 then
                                                                                                            this.state.channel(this.game, channel, this.type_, JR.d2i(float (this.n(2))), this.n(3))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MouseX" || jsw49 = "CursorX") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.util.MouseX() + ((box (this.state.cameraX.getOrDefault(this.s(3), Integer.valueOf(0))) :?> Integer)).intValue()), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MouseY" || jsw49 = "SourisY") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.util.MouseY() + ((box (this.state.cameraY.getOrDefault(this.s(3), Integer.valueOf(0))) :?> Integer)).intValue()), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SoundPaused") then
                                                                                                        jret <- this.inverted <> this.game.soundPaused(JR.d2i(float (this.n(1))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SoundStopped") then
                                                                                                        jret <- this.inverted <> this.game.soundStopped(JR.d2i(float (this.n(1))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SoundPlaying") then
                                                                                                        let mutable soundIndex : int = JR.d2i(float (this.n(1)))
                                                                                                        jret <- this.inverted <> ((not (this.game.soundPaused(soundIndex))) && (not (this.game.soundStopped(soundIndex))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VarScene") then
                                                                                                        if JString.contains(name, "[") then
                                                                                                            let mutable reference : string = this.structurePath(name)
                                                                                                            let mutable left : float = (if this.variables.has(this.scene, reference) then ((box (this.variables.get(this.scene, reference)) :?> Number)).doubleValue() else 0.0)
                                                                                                            jret <- this.inverted <> this.matches(left, 1)
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "NumberVariable") then
                                                                                                        jret <- this.inverted <> this.matches(this.number(name), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "StringVariable") then
                                                                                                        let mutable stringField : string = (if JString.contains(name, "].") then this.structurePath(name) else name)
                                                                                                        let mutable stringOwner : obj = this.owner(stringField)
                                                                                                        let mutable currentText : string = (if this.variables.has(stringOwner, stringField) then this.variables.get(stringOwner, stringField).ToString() else "")
                                                                                                        jret <- this.inverted <> GDInstructionOperands.compare(float (JString.compareTo(currentText, this.s(2))), this.p(1), 0.0)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetStringVariable") then
                                                                                                        this.variables.set(this.owner(name), (if JString.contains(name, "].") then this.structurePath(name) else name), this.s(2))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "JSONToVariableStructure2" || jsw49 = "JSONToGlobalVariableStructure") then
                                                                                                        let mutable serialized : string = this.s(0)
                                                                                                        if JString.isEmpty(serialized) then
                                                                                                            jret <- false
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            let mutable parsed : JSONObject = (new JSONObject(serialized))
                                                                                                            let mutable destinationPath : string = this.p(1)
                                                                                                            let mutable destinationOwner : obj = (if JString.equals(this.type_, "JSONToVariableStructure2") then (box (this.scene)) else (box (this.game)))
                                                                                                            if this.variables.has(destinationOwner, destinationPath) then
                                                                                                                this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed)
                                                                                                            else
                                                                                                                this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ModVarGlobalTxt") then
                                                                                                        let mutable globalTextPath : string = this.structurePath(name)
                                                                                                        let mutable fieldDot : int = JString.indexOf(globalTextPath, int ('.'))
                                                                                                        let mutable rootField : string = (if fieldDot > 0 then JString.substring(globalTextPath, 0, fieldDot) else globalTextPath)
                                                                                                        if this.game.implicitStructureStrings.containsKey(globalTextPath) || (not (this.variables.has(this.game, rootField))) then
                                                                                                            ignore (this.game.implicitStructureStrings.put(globalTextPath, this.s(2)))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            this.variables.set(this.game, globalTextPath, this.s(2))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ModVarGlobal") then
                                                                                                        this.variables.set(this.game, name, Double.valueOf(this.adjusted(this.numericVariable(this.game, name), 1)))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ModVarSceneTxt") then
                                                                                                        let mutable textPath : string = this.structurePath(name)
                                                                                                        let mutable textPrefix : string = (if JString.equals("+", this.p(1)) && this.variables.has(this.scene, textPath) then JString.valueOf(this.variables.get(this.scene, textPath)) else "")
                                                                                                        this.variables.set(this.scene, textPath, (JR.nn(textPrefix) + JR.nn(this.s(2))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ModVarScene") then
                                                                                                        let mutable numericPath : string = this.structurePath(name)
                                                                                                        let mutable next : float = this.n(2)
                                                                                                        let mutable accumulate : bool = JString.contains(this.p(2), "TimeDelta(") && (JString.equals("+", this.p(1)) || JString.equals("-", this.p(1)))
                                                                                                        let mutable stored : float = (if JString.equals("=", this.p(1)) || (not (this.variables.has(this.scene, numericPath))) then 0.0 else ((box (this.variables.get(this.scene, numericPath)) :?> Number)).doubleValue())
                                                                                                        let mutable prior : float = (if accumulate then stored + ((box (this.state.sceneFractions.getOrDefault(numericPath, Double.valueOf(0.0))) :?> Double)).doubleValue() else stored)
                                                                                                        let mutable result : float = 0.0
                                                                                                        let jsw62 = this.p(1)
                                                                                                        let mutable jfall62 = false
                                                                                                        if jflow = 0 && (jfall62 || jsw62 = "+") then
                                                                                                            result <- prior + next
                                                                                                            jflow <- 100062
                                                                                                            jfall62 <- true
                                                                                                        if jflow = 0 && (jfall62 || jsw62 = "-") then
                                                                                                            result <- prior - next
                                                                                                            jflow <- 100062
                                                                                                            jfall62 <- true
                                                                                                        if jflow = 0 && (jfall62 || jsw62 = "*") then
                                                                                                            result <- prior * next
                                                                                                            jflow <- 100062
                                                                                                            jfall62 <- true
                                                                                                        if jflow = 0 && (jfall62 || jsw62 = "/") then
                                                                                                            result <- prior / next
                                                                                                            jflow <- 100062
                                                                                                            jfall62 <- true
                                                                                                        if jflow = 0 && (jfall62 || not (false || jsw62 = "+" || jsw62 = "-" || jsw62 = "*" || jsw62 = "/")) then
                                                                                                            result <- next
                                                                                                            jfall62 <- true
                                                                                                        if jflow = 100062 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            this.variables.set(this.scene, numericPath, Double.valueOf(result))
                                                                                                            if JString.contains(this.p(2), ".DraggableSliderControl::") || ((JString.equals("=", this.p(1)) && (JString.contains(this.p(2), "/") || JString.contains(this.p(2), "ExtendedMath::"))) && (result <> JMath.rint(result))) then
                                                                                                                ignore (this.state.sliderNumbers.put(numericPath, Double.valueOf(result)))
                                                                                                            else
                                                                                                                ignore (this.state.sliderNumbers.remove(numericPath))
                                                                                                            if accumulate then
                                                                                                                let mutable written : float = ((box (this.variables.get(this.scene, numericPath)) :?> Number)).doubleValue()
                                                                                                                ignore (this.state.sceneFractions.put(numericPath, Double.valueOf((result - written))))
                                                                                                            else
                                                                                                                ignore (this.state.sceneFractions.remove(numericPath))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetNumberVariable") then
                                                                                                        if JString.contains(name, "].") && (JString.indexOf(name, int ('[')) > 0) then
                                                                                                            let mutable field : string = this.structurePath(name)
                                                                                                            let mutable root : obj = this.owner(field)
                                                                                                            let mutable priorChildValue : float = (if JString.equals("=", this.p(1)) then 0.0 else this.numericVariable(root, field))
                                                                                                            this.variables.set(root, field, Double.valueOf(this.adjusted(priorChildValue, 1)))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            if ((JString.contains(name, ".") && (not (JString.startsWith(name, "this.")))) && this.variables.has(this.owner(name), JString.substring(name, 0, JString.indexOf(name, int ('.'))))) || (((JString.indexOf(name, int ('[')) > 0) && JString.endsWith(name, "]")) && this.variables.has(this.owner(name), JString.substring(name, 0, JString.indexOf(name, int ('['))))) then
                                                                                                                let mutable path : string = this.structurePath(name)
                                                                                                                let mutable variableOwner : obj = this.owner(path)
                                                                                                                let mutable oldValue : float = (if JString.equals("=", this.p(1)) then 0.0 else this.numericVariable(variableOwner, path))
                                                                                                                this.variables.set(variableOwner, path, Double.valueOf(this.adjusted(oldValue, 1)))
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                if JString.equals("=", this.p(1)) && this.variables.has(this.owner(name), name) then
                                                                                                                    this.variables.set(this.owner(name), name, Double.valueOf(this.n(2)))
                                                                                                                    jret <- true
                                                                                                                    jflow <- 1
                                                                                                                if jflow = 0 then
                                                                                                                    let mutable previous : float = ((box (this.state.eventNumbers.getOrDefault(name, Double.valueOf(0.0))) :?> Double)).doubleValue()
                                                                                                                    let mutable operand : float = this.n(2)
                                                                                                                    let jsw63 = this.p(1)
                                                                                                                    let mutable jfall63 = false
                                                                                                                    if jflow = 0 && (jfall63 || jsw63 = "+") then
                                                                                                                        ignore (this.state.eventNumbers.put(name, Double.valueOf((previous + operand))))
                                                                                                                        jflow <- 100063
                                                                                                                        jfall63 <- true
                                                                                                                    if jflow = 0 && (jfall63 || jsw63 = "-") then
                                                                                                                        ignore (this.state.eventNumbers.put(name, Double.valueOf((previous - operand))))
                                                                                                                        jflow <- 100063
                                                                                                                        jfall63 <- true
                                                                                                                    if jflow = 0 && (jfall63 || jsw63 = "*") then
                                                                                                                        ignore (this.state.eventNumbers.put(name, Double.valueOf((previous * operand))))
                                                                                                                        jflow <- 100063
                                                                                                                        jfall63 <- true
                                                                                                                    if jflow = 0 && (jfall63 || jsw63 = "/") then
                                                                                                                        ignore (this.state.eventNumbers.put(name, Double.valueOf((previous / operand))))
                                                                                                                        jflow <- 100063
                                                                                                                        jfall63 <- true
                                                                                                                    if jflow = 0 && (jfall63 || not (false || jsw63 = "+" || jsw63 = "-" || jsw63 = "*" || jsw63 = "/")) then
                                                                                                                        ignore (this.state.eventNumbers.put(name, Double.valueOf(operand)))
                                                                                                                        jfall63 <- true
                                                                                                                    if jflow = 100063 then jflow <- 0
                                                                                                                    if jflow = 0 then
                                                                                                                        jret <- true
                                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "PinchGesture::IsPinching") then
                                                                                                        jret <- this.inverted <> this.state.pinching()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "TouchX" || jsw49 = "TouchY") then
                                                                                                        let mutable horizontal : bool = JString.equals(this.type_, "TouchX")
                                                                                                        jret <- this.inverted <> this.matches(float (this.state.touchCoordinate(JR.d2i(float (this.n(1))), horizontal) + ((if horizontal then this.state.cameraLeft(this.s(4)) else this.state.cameraTop(this.s(4))))), 2)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "HasTouchEnded") then
                                                                                                        jret <- this.inverted <> this.state.ended(JR.d2i(float (this.n(1))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SystemInfo::HasTouchScreen") then
                                                                                                        let mutable touchScreenFactory : TouchScreenFactory = TouchScreenFactory.getInstance()
                                                                                                        jret <- this.inverted <> (touchScreenFactory.isTouch() && ((not (GDConfig.getInstance().isFingerControls())) || (not (JR.same(touchScreenFactory.getTouchScreenType(), TouchScreenTypesFactory.getInstance().NOTOUCH)))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SystemInfo::IsPreview") then
                                                                                                        jret <- this.inverted
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "AnyKeyReleased") then
                                                                                                        jret <- this.inverted <> this.state.anyKeyReleased()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VoiceRecognition::StartListening") then
                                                                                                        this.state.voiceRecognition.listen(this.s(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VoiceRecognition::OnSuccess") then
                                                                                                        jret <- this.inverted <> this.state.voiceRecognition.success()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VoiceRecognition::OnError") then
                                                                                                        jret <- this.inverted <> this.state.voiceRecognition.failed()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::C_Any_Button_pressed") then
                                                                                                        jret <- this.inverted <> this.state.buttonHeld(JR.d2i(float (this.n(1))), "")
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::C_Button_released") then
                                                                                                        jret <- this.inverted <> this.state.buttonReleased(JR.d2i(float (this.n(1))), this.s(2))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SpriteMultitouchJoystick::StickForce" || jsw49 = "SpriteMultitouchJoystick::StickAngle") then
                                                                                                        jret <- this.inverted <> GDInstructionOperands.compare(this.state.touchStick(JR.d2i(float (this.n(3))), this.s(4), JString.endsWith(this.type_, "StickAngle")), this.p(1), this.n(2))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::StickForce") then
                                                                                                        jret <- this.inverted <> GDInstructionOperands.compare(this.state.stick(JR.d2i(float (this.n(3))), this.s(4), false), this.p(1), this.n(2))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::IsButtonJustPressed") then
                                                                                                        jret <- this.inverted <> this.state.gamepadJustPressed(JR.d2i(float (this.n(1))), this.s(2))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::C_any_button_released") then
                                                                                                        jret <- this.inverted <> this.state.anyGamepadButtonReleased(JR.d2i(float (this.n(1))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide") then
                                                                                                        jret <- this.inverted <> this.state.touchBeganOnSide(JString.equalsIgnoreCase("Left", this.s(2)), this.util.SceneWindowWidth())
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Player::IsSteppingOnFloor") then
                                                                                                        if true then
                                                                                                            let mutable end_ : int = this.parameters.Length - 1
                                                                                                            let mutable animationIndex : int = Integer.parseInt(this.p(end_))
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            let jarr64 = JR.toArray(this.selection)
                                                                                                            let mutable ji64 = 0
                                                                                                            while jflow = 0 && (ji64 < jarr64.Length) do
                                                                                                                let mutable player : GDGameLayer = (box (jarr64.[ji64]) :?> GDGameLayer)
                                                                                                                ji64 <- ji64 + 1
                                                                                                                if (not (this.state.platforms.grounded(player))) || (not (JString.equals(this.p(animationIndex), player.gdObject.getAnimationFromIndex(player.gdObject.animation)))) then
                                                                                                                    jflow <- 200064
                                                                                                                if jflow = 0 then
                                                                                                                    let mutable frame : int = player.getIndexedAnimationInterface().getFrame()
                                                                                                                    let mutable i : int = animationIndex + 1
                                                                                                                    while jflow = 0 && (i < end_) do
                                                                                                                        if frame = Integer.parseInt(this.p(i)) then
                                                                                                                            jret <- not (this.inverted)
                                                                                                                            jflow <- 1
                                                                                                                        if jflow = 200065 then jflow <- 0
                                                                                                                        if jflow = 0 then i <- i + 1
                                                                                                                    if jflow = 100065 then jflow <- 0
                                                                                                                if jflow = 200064 then jflow <- 0
                                                                                                            if jflow = 100064 then jflow <- 0
                                                                                                            if jflow = 0 then
                                                                                                                jret <- this.inverted
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::RequestPointerLock") then
                                                                                                        this.state.relativePointer.request(this.util.MouseX(), this.util.MouseY())
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::ExitPointerLock") then
                                                                                                        this.state.relativePointer.exit()
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::isPointerActuallyLocked") then
                                                                                                        jret <- this.inverted
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::isPointerLockUnavailable") then
                                                                                                        jret <- not (this.inverted)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::isPointerLocked" || jsw49 = "MousePointerLock::isEmulatingPointerLock") then
                                                                                                        jret <- this.inverted <> this.state.relativePointer.active()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::IsMoving") then
                                                                                                        this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                                                                                                        jret <- this.inverted <> ((this.state.relativePointer.dx <> (0.0)) || (this.state.relativePointer.dy <> (0.0)))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::MovementX" || jsw49 = "MousePointerLock::MovementY") then
                                                                                                        this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                                                                                                        jret <- this.inverted <> this.matches((if JString.endsWith(this.type_, "MovementX") then this.state.relativePointer.dx else this.state.relativePointer.dy), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::TouchSpeedFactor") then
                                                                                                        jret <- this.inverted <> this.matches(this.state.relativePointer.touchSpeed, 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::SetMovementX") then
                                                                                                        this.state.relativePointer.dx <- this.adjusted(this.state.relativePointer.dx, 1)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::SetMovementY") then
                                                                                                        this.state.relativePointer.dy <- this.adjusted(this.state.relativePointer.dy, 1)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MousePointerLock::SetTouchSpeedFactor") then
                                                                                                        this.state.relativePointer.touchSpeed <- this.adjusted(this.state.relativePointer.touchSpeed, 1)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CursorMovement::CursorIsMoving") then
                                                                                                        jret <- this.inverted <> this.state.cursorMoving(this.util.MouseX(), this.util.MouseY())
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CursorMovement::CursorStayStill") then
                                                                                                        jret <- this.inverted <> this.state.cursorStill(this.util.MouseX(), this.util.MouseY(), this.n(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::C_Controller_X_is_connected") then
                                                                                                        jret <- this.inverted <> (not (JString.isEmpty(this.state.gamepadType(JR.d2i(float (this.n(1)))))))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::C_Controller_type") then
                                                                                                        if true then
                                                                                                            let mutable controllerPlayer : float = this.n(1)
                                                                                                            let mutable controllerType : string = this.s(2)
                                                                                                            if (((controllerPlayer < (1.0)) || (controllerPlayer > (5.0))) || (controllerPlayer <> (float (JR.d2i(float (controllerPlayer)))))) || JString.isEmpty(controllerType) then
                                                                                                                jret <- this.inverted
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable controllerName : string = this.state.gamepadType(JR.d2i(float (controllerPlayer)))
                                                                                                                let mutable length : int = JString.length(controllerType)
                                                                                                                let mutable offset : int = 0
                                                                                                                while jflow = 0 && (offset <= (JString.length(controllerName) - length)) do
                                                                                                                    if JString.regionMatches(controllerName, true, offset, controllerType, 0, length) then
                                                                                                                        jret <- not (this.inverted)
                                                                                                                        jflow <- 1
                                                                                                                    if jflow = 200066 then jflow <- 0
                                                                                                                    if jflow = 0 then offset <- offset + 1
                                                                                                                if jflow = 100066 then jflow <- 0
                                                                                                                if jflow = 0 then
                                                                                                                    jret <- this.inverted
                                                                                                                    jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::C_Axis_pushed" || jsw49 = "SpriteMultitouchJoystick::IsDirectionPushed4Way") then
                                                                                                        jret <- this.inverted <> this.state.held(this.s(3))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Gamepads::C_Button_pressed") then
                                                                                                        if this.state.gamepadCount() > 0 then
                                                                                                            jret <- this.inverted <> this.state.buttonHeld(JR.d2i(float (this.n(1))), this.s(2))
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            jret <- this.inverted <> this.state.held(this.s(2))
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SpriteMultitouchJoystick::IsButtonPressed") then
                                                                                                        jret <- this.inverted <> this.state.held(this.s(2))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "BackButton::onBackButtonPressed") then
                                                                                                        jret <- this.inverted <> this.state.justPressed("Escape")
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "KeyFromTextPressed" || jsw49 = "KeyPressed") then
                                                                                                        jret <- this.inverted <> this.state.held(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "DeviceVibration::StartVibration") then
                                                                                                        this.state.vibration.start(JR.d2i(float (this.n(0))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "DeviceVibration::StartVibrationPattern") then
                                                                                                        this.state.vibration.startPattern(this.s(0))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SaveState::SetVariableSaveConfiguration") then
                                                                                                        this.state.saves.configure(this.p(1), (JString.equalsIgnoreCase("yes", this.p(2)) || Boolean.parseBoolean(this.p(2))), this.s(3))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SaveState::SaveJustSucceeded" || jsw49 = "SaveState::SaveJustFailed" || jsw49 = "SaveState::LoadJustSucceeded" || jsw49 = "SaveState::LoadJustFailed") then
                                                                                                        jret <- this.inverted <> this.state.saves.completed(JString.startsWith(this.type_, "SaveState::Save"), JString.endsWith(this.type_, "Succeeded"), this.state.frameIndex())
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SaveState::TimeSinceLastSave" || jsw49 = "SaveState::TimeSinceLastLoad") then
                                                                                                        jret <- this.inverted <> this.matches(this.state.saves.elapsed(JString.endsWith(this.type_, "Save"), this.state.sceneTime()), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "DeviceSensors::ActivateOrientationListener") then
                                                                                                        this.state.listenForOrientation(true)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "DeviceSensors::DeactivateOrientationListener") then
                                                                                                        this.state.listenForOrientation(false)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "DeviceSensors::OrientationSensorActive") then
                                                                                                        jret <- this.inverted <> this.state.orientationActive()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "DeviceVibration::StopVibration") then
                                                                                                        this.state.vibration.stop()
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ResetTimer") then
                                                                                                        this.state.resetTimer(this.s(1))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "NoCollisionPoint" || jsw49 = "AnyCollisionPoint") then
                                                                                                        if true then
                                                                                                            let mutable requireHit : bool = JString.equals(this.type_, "AnyCollisionPoint")
                                                                                                            let mutable pointX : float = this.n(1)
                                                                                                            let mutable pointY : float = this.n(2)
                                                                                                            this.collect(name, this.selection)
                                                                                                            let jarr67 = JR.toArray(this.selection)
                                                                                                            let mutable ji67 = 0
                                                                                                            while jflow = 0 && (ji67 < jarr67.Length) do
                                                                                                                let mutable candidate : GDGameLayer = (box (jarr67.[ji67]) :?> GDGameLayer)
                                                                                                                ji67 <- ji67 + 1
                                                                                                                if (not (candidate.isDestroyed())) && this.state.platforms.contains(candidate, int (JMath.round((pointX + (this.originX * (float (JMath.abs(candidate.gdObject.scaleX))))))), int (JMath.round((pointY + (this.originY * (float (JMath.abs(candidate.gdObject.scaleY)))))))) then
                                                                                                                    jret <- this.inverted <> requireHit
                                                                                                                    jflow <- 1
                                                                                                                if jflow = 200067 then jflow <- 0
                                                                                                            if jflow = 100067 then jflow <- 0
                                                                                                            if jflow = 0 then
                                                                                                                jret <- this.inverted = requireHit
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "NoCursorOnVisibleObject" || jsw49 = "NoCursorOnObject" || jsw49 = "CursorOnAny") then
                                                                                                        let mutable matchRequired : bool = JString.equals(this.type_, "CursorOnAny")
                                                                                                        let mutable visibleOnly : bool = JString.equals(this.type_, "NoCursorOnVisibleObject")
                                                                                                        this.collect(name, this.selection)
                                                                                                        let jarr68 = JR.toArray(this.selection)
                                                                                                        let mutable ji68 = 0
                                                                                                        while jflow = 0 && (ji68 < jarr68.Length) do
                                                                                                            let mutable candidate : GDGameLayer = (box (jarr68.[ji68]) :?> GDGameLayer)
                                                                                                            ji68 <- ji68 + 1
                                                                                                            if visibleOnly && (not (candidate.isVisible())) then
                                                                                                                jflow <- 200068
                                                                                                            if jflow = 0 then
                                                                                                                if (not (candidate.isDestroyed())) && this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY()) then
                                                                                                                    jret <- this.inverted <> matchRequired
                                                                                                                    jflow <- 1
                                                                                                            if jflow = 200068 then jflow <- 0
                                                                                                        if jflow = 100068 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            jret <- this.inverted = matchRequired
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "NoJoystickPressed" || jsw49 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed") then
                                                                                                        this.collect(name, this.selection)
                                                                                                        let mutable joystickPressed : bool = false
                                                                                                        let jarr69 = JR.toArray(this.selection)
                                                                                                        let mutable ji69 = 0
                                                                                                        while jflow = 0 && (ji69 < jarr69.Length) do
                                                                                                            let mutable joystick : GDGameLayer = (box (jarr69.[ji69]) :?> GDGameLayer)
                                                                                                            ji69 <- ji69 + 1
                                                                                                            if this.state.pressing(joystick) then
                                                                                                                joystickPressed <- true
                                                                                                                jflow <- 100069
                                                                                                            if jflow = 200069 then jflow <- 0
                                                                                                        if jflow = 100069 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            jret <- this.inverted <> ((if JString.equals("NoJoystickPressed", this.type_) then not (joystickPressed) else joystickPressed))
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MouseButtonFromTextPressed" || jsw49 = "SourisBouton" || jsw49 = "MouseButtonPressed") then
                                                                                                        jret <- this.inverted <> this.state.pointerDown(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SwipeGesture::EnableSwipeDetection") then
                                                                                                        this.state.swipe.enabled <- Boolean.parseBoolean(this.p(1))
                                                                                                        if not (this.state.swipe.enabled) then
                                                                                                            this.state.swipe.active <- false
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SwipeGesture::SetLayer") then
                                                                                                        this.state.swipe.layer <- this.s(2)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SwipeGesture::DrawSwipe") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        if this.state.swipe.active then
                                                                                                            let jarr70 = JR.toArray(this.selection)
                                                                                                            let mutable ji70 = 0
                                                                                                            while ji70 < jarr70.Length do
                                                                                                                let mutable painter : GDGameLayer = (box (jarr70.[ji70]) :?> GDGameLayer)
                                                                                                                ji70 <- ji70 + 1
                                                                                                                if (box (painter.primitiveDrawing) :? GDPrimitiveDrawing) then
                                                                                                                    let mutable swipe : Swipe = this.state.swipe
                                                                                                                    ((box (painter.primitiveDrawing) :?> GDPrimitiveDrawing)).draw(false, (swipe.x - painter.getXP()), (swipe.y - painter.getYP()), (swipe.lastX - painter.getXP()), (swipe.lastY - painter.getYP()), JR.d2i(float (this.n(2))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SwipeGesture::IsSwipeInProgress") then
                                                                                                        jret <- this.inverted <> this.state.swipe.active
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SwipeGesture::HasSwipeJustEnded") then
                                                                                                        jret <- this.inverted <> (this.state.frameIndex() = this.state.swipe.endFrame)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SwipeGesture::SwipeDirection_4way") then
                                                                                                        jret <- this.inverted <> this.state.swipe.direction(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SwipeGesture::Distance" || jsw49 = "SwipeGesture::Duration") then
                                                                                                        jret <- this.inverted <> this.matches(this.state.swipe.value(this.type_, this.state.sceneTime()), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "AnyKeyPressed") then
                                                                                                        jret <- this.inverted <> this.state.anyKeyPressed()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "NbObjet") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.countInstances(name, (this.instanceFilters.Length > 0))), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "KeyReleased") then
                                                                                                        jret <- this.inverted <> this.state.justReleased(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MouseButtonReleased") then
                                                                                                        jret <- this.inverted <> this.state.pointerReleased(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::GravityY") then
                                                                                                        this.state.physics().changeGravityY(this)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::PrismaticJointLimitsEnabled" || jsw49 = "Physics2::PrismaticJointMotorEnabled" || jsw49 = "Physics2::RevoluteJointLimitsEnabled" || jsw49 = "Physics2::RevoluteJointMotorEnabled" || jsw49 = "Physics2::WheelJointMotorEnabled") then
                                                                                                        jret <- this.inverted <> (this.state.physics().jointValue(JString.substring(this.type_, JString.length("Physics2::")), JR.d2i(float (this.n(2)))) <> (0.0))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::DistanceJointDampingRatio" || jsw49 = "Physics2::DistanceJointFrequency" || jsw49 = "Physics2::DistanceJointLength" || jsw49 = "Physics2::EnablePrismaticJointLimits" || jsw49 = "Physics2::EnablePrismaticJointMotor" || jsw49 = "Physics2::EnableRevoluteJointMotor" || jsw49 = "Physics2::EnableWheelJointMotor" || jsw49 = "Physics2::FrictionJointMaxForce" || jsw49 = "Physics2::FrictionJointMaxTorque" || jsw49 = "Physics2::GearJointRatio" || jsw49 = "Physics2::MotorJointAngularOffset" || jsw49 = "Physics2::MotorJointCorrectionFactor" || jsw49 = "Physics2::MotorJointMaxForce" || jsw49 = "Physics2::MotorJointMaxTorque" || jsw49 = "Physics2::MotorJointOffset" || jsw49 = "Physics2::MouseJointDampingRatio" || jsw49 = "Physics2::MouseJointFrequency" || jsw49 = "Physics2::MouseJointMaxForce" || jsw49 = "Physics2::PrismaticJointLimits" || jsw49 = "Physics2::PrismaticJointMaxMotorForce" || jsw49 = "Physics2::PrismaticJointMotorSpeed" || jsw49 = "Physics2::RevoluteJointLimits" || jsw49 = "Physics2::RevoluteJointMaxMotorTorque" || jsw49 = "Physics2::RopeJointMaxLength" || jsw49 = "Physics2::WeldJointDampingRatio" || jsw49 = "Physics2::WeldJointFrequency" || jsw49 = "Physics2::WheelJointDampingRatio" || jsw49 = "Physics2::WheelJointFrequency" || jsw49 = "Physics2::RevoluteJointMotorSpeed" || jsw49 = "Physics2::EnableRevoluteJointLimits" || jsw49 = "Physics2::WheelJointMaxMotorTorque" || jsw49 = "Physics2::WheelJointMotorSpeed") then
                                                                                                        this.state.physics().adjustJoint(this.type_, this)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::Gravity") then
                                                                                                        this.state.physics().gravity(this.n(2), this.n(3))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::TimeScale") then
                                                                                                        this.state.physics().timeScale(this.n(2))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::JointReactionForce") then
                                                                                                        jret <- this.inverted <> this.matches(this.state.physics().reactionForce(JR.d2i(float (this.n(2)))), 3)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::MouseJointTarget") then
                                                                                                        ignore (this.state.physics().target(JR.d2i(float (this.n(2))), this.n(3), this.n(4)))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Physics2::Remove joint") then
                                                                                                        ignore (this.state.physics().remove(JR.d2i(float (this.n(2)))))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "HasAnyTouchOrMouseStarted" || jsw49 = "HasAnyTouchStarted") then
                                                                                                        jret <- this.inverted <> this.state.touchStarted
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "KeyFromTextJustPressed") then
                                                                                                        jret <- this.inverted <> this.state.justPressed(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SetBooleanVariable") then
                                                                                                        if JString.contains(name, ".") then
                                                                                                            let mutable booleanOwner : obj = this.owner(name)
                                                                                                            let mutable current : bool = this.variables.has(booleanOwner, name) && JR.equals(true, this.variables.get(booleanOwner, name))
                                                                                                            this.variables.set(booleanOwner, name, Boolean.valueOf(this.flag(current)))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            ignore (this.state.eventNumbers.put(name, Double.valueOf((if this.flag((((box (this.state.eventNumbers.getOrDefault(name, Double.valueOf(0.0))) :?> Double)).doubleValue() <> (0.0))) then 1.0 else 0.0))))
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "BooleanVariable") then
                                                                                                        if JString.contains(name, ".") then
                                                                                                            let mutable booleanOwner : obj = this.owner(name)
                                                                                                            let mutable current : bool = this.variables.has(booleanOwner, name) && JR.equals(true, this.variables.get(booleanOwner, name))
                                                                                                            jret <- this.inverted <> (current = Boolean.parseBoolean(this.p(1)))
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            jret <- this.inverted <> ((((box (this.state.eventNumbers.getOrDefault(name, Double.valueOf(0.0))) :?> Double)).doubleValue() <> (0.0)) = Boolean.parseBoolean(this.p(1)))
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "VarGlobalTxt") then
                                                                                                        if true then
                                                                                                            let mutable variable : string = this.structurePath(name)
                                                                                                            let mutable value : string = (if this.variables.has(this.game, variable) then JString.valueOf(this.variables.get(this.game, variable)) else ((box (this.game.implicitStructureStrings.getOrDefault(variable, "")) :?> string)))
                                                                                                            jret <- this.inverted <> GDInstructionOperands.compare(float (JString.compareTo(value, this.s(2))), this.p(1), 0.0)
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "BuiltinCommonInstructions::CompareStrings") then
                                                                                                        if JString.endsWith(name, ".ObjectName()") && this.state.hasPointerInput() then
                                                                                                            this.collect(JString.substring(name, 0, (JString.length(name) - JString.length(".ObjectName()"))), this.selection)
                                                                                                            let jarr71 = JR.toArray(this.selection)
                                                                                                            let mutable ji71 = 0
                                                                                                            while jflow = 0 && (ji71 < jarr71.Length) do
                                                                                                                let mutable candidate : GDGameLayer = (box (jarr71.[ji71]) :?> GDGameLayer)
                                                                                                                ji71 <- ji71 + 1
                                                                                                                if (this.state.pressing(candidate) || this.state.clicked(candidate)) && GDInstructionOperands.compare(float (JString.compareTo(candidate.gdObject.name, this.s(2))), this.p(1), 0.0) then
                                                                                                                    jret <- not (this.inverted)
                                                                                                                    jflow <- 1
                                                                                                                if jflow = 200071 then jflow <- 0
                                                                                                            if jflow = 100071 then jflow <- 0
                                                                                                            if jflow = 0 then
                                                                                                                jret <- this.inverted
                                                                                                                jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            jret <- this.inverted <> GDInstructionOperands.compare(float (JString.compareTo(this.s(0), this.s(2))), this.p(1), 0.0)
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "TimerPaused") then
                                                                                                        jret <- this.inverted <> this.state.timerPaused(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "PauseTimer") then
                                                                                                        this.state.pauseTimer(this.s(1), true)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "UnPauseTimer") then
                                                                                                        this.state.pauseTimer(this.s(1), false)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RepeatEveryXSeconds::Repeat") then
                                                                                                        jret <- this.inverted <> this.state.repeatEvery(this.s(1), this.n(2))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Timer") then
                                                                                                        jret <- this.inverted <> (this.state.timerSeconds(this.s(2)) >= this.n(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "KeyFromTextReleased") then
                                                                                                        jret <- this.inverted <> this.state.justReleased(this.s(1))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CompareTimer") then
                                                                                                        jret <- this.inverted <> this.matches(this.state.timerSeconds(this.s(1)), 2)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Inventories::HasItem") then
                                                                                                        let mutable item : string = this.s(2)
                                                                                                        let mutable itemCount : string = JR.nn(JR.nn(JR.nn(JR.nn("Inventories.") + JR.nn(this.s(1))) + JR.nn(".")) + JR.nn(item)) + JR.nn(".Count")
                                                                                                        jret <- this.inverted <> (((not (JString.isEmpty(item))) && this.variables.has(this.scene, itemCount)) && (((box (this.variables.get(this.scene, itemCount)) :?> Number)).doubleValue() > (0.0)))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Inventories::AddItem" || jsw49 = "Inventories::RemoveItem") then
                                                                                                        jret <- ((box (this.behaviorExpressions.get(this.type_)) :?> GDNode)).processExtensionParams(([| ""; this.s(1); this.s(2) |] : obj[]), (Array.zeroCreate<int> (3)), (Array.zeroCreate<int64> (3)), (Array.zeroCreate<float32> (3)))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Sticker::IsStuck" || jsw49 = "Sticker::Sticker::IsStuck") then
                                                                                                        if true then
                                                                                                            let mutable first : int = (if JString.equals(this.type_, "Sticker::IsStuck") then 1 else 0)
                                                                                                            this.collect(this.p(first), this.selection)
                                                                                                            let mutable parents : ArrayList = (new ArrayList())
                                                                                                            this.collect(this.p((first + 2)), parents)
                                                                                                            if this.resultNode >= 0 then
                                                                                                                let mutable matches : GDInstanceSelection = this.state.picks(this.resultNode)
                                                                                                                matches.reset()
                                                                                                                let mutable found : bool = false
                                                                                                                let jarr72 = JR.toArray(this.selection)
                                                                                                                let mutable ji72 = 0
                                                                                                                while jflow = 0 && (ji72 < jarr72.Length) do
                                                                                                                    let mutable child : GDGameLayer = (box (jarr72.[ji72]) :?> GDGameLayer)
                                                                                                                    ji72 <- ji72 + 1
                                                                                                                    matches.consider(child)
                                                                                                                    let mutable attached : bool = false
                                                                                                                    let jarr73 = JR.toArray(parents)
                                                                                                                    let mutable ji73 = 0
                                                                                                                    while jflow = 0 && (ji73 < jarr73.Length) do
                                                                                                                        let mutable parent : GDGameLayer = (box (jarr73.[ji73]) :?> GDGameLayer)
                                                                                                                        ji73 <- ji73 + 1
                                                                                                                        if this.state.attached(child, parent) then
                                                                                                                            attached <- true
                                                                                                                            jflow <- 100073
                                                                                                                        if jflow = 200073 then jflow <- 0
                                                                                                                    if jflow = 100073 then jflow <- 0
                                                                                                                    if jflow = 0 then
                                                                                                                        if attached <> this.inverted then
                                                                                                                            matches.include_(child)
                                                                                                                            found <- true
                                                                                                                    if jflow = 200072 then jflow <- 0
                                                                                                                if jflow = 100072 then jflow <- 0
                                                                                                                if jflow = 0 then
                                                                                                                    jret <- found
                                                                                                                    jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let jarr74 = JR.toArray(this.selection)
                                                                                                                let mutable ji74 = 0
                                                                                                                while jflow = 0 && (ji74 < jarr74.Length) do
                                                                                                                    let mutable child : GDGameLayer = (box (jarr74.[ji74]) :?> GDGameLayer)
                                                                                                                    ji74 <- ji74 + 1
                                                                                                                    let jarr75 = JR.toArray(parents)
                                                                                                                    let mutable ji75 = 0
                                                                                                                    while jflow = 0 && (ji75 < jarr75.Length) do
                                                                                                                        let mutable parent : GDGameLayer = (box (jarr75.[ji75]) :?> GDGameLayer)
                                                                                                                        ji75 <- ji75 + 1
                                                                                                                        if this.state.attached(child, parent) then
                                                                                                                            jret <- not (this.inverted)
                                                                                                                            jflow <- 1
                                                                                                                        if jflow = 200075 then jflow <- 0
                                                                                                                    if jflow = 100075 then jflow <- 0
                                                                                                                    if jflow = 200074 then jflow <- 0
                                                                                                                if jflow = 100074 then jflow <- 0
                                                                                                                if jflow = 0 then
                                                                                                                    jret <- this.inverted
                                                                                                                    jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Distance") then
                                                                                                        if this.distanceTargets then
                                                                                                            jret <- this.selectDistanceTargets()
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            if this.resultNode >= 0 then
                                                                                                                jret <- this.objects(name, index, picked)
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                this.collect(name, this.selection)
                                                                                                                let mutable destinationsForDistance : ArrayList = (new ArrayList())
                                                                                                                this.collect(this.p(1), destinationsForDistance)
                                                                                                                let mutable distanceLimit : float = this.n(2)
                                                                                                                let jarr76 = JR.toArray(this.selection)
                                                                                                                let mutable ji76 = 0
                                                                                                                while jflow = 0 && (ji76 < jarr76.Length) do
                                                                                                                    let mutable from : GDGameLayer = (box (jarr76.[ji76]) :?> GDGameLayer)
                                                                                                                    ji76 <- ji76 + 1
                                                                                                                    if from.isDestroyed() then
                                                                                                                        jflow <- 200076
                                                                                                                    if jflow = 0 then
                                                                                                                        let jarr77 = JR.toArray(destinationsForDistance)
                                                                                                                        let mutable ji77 = 0
                                                                                                                        while jflow = 0 && (ji77 < jarr77.Length) do
                                                                                                                            let mutable to_ : GDGameLayer = (box (jarr77.[ji77]) :?> GDGameLayer)
                                                                                                                            ji77 <- ji77 + 1
                                                                                                                            if ((JR.same(from, to_))) || to_.isDestroyed() then
                                                                                                                                jflow <- 200077
                                                                                                                            if jflow = 0 then
                                                                                                                                let mutable dx : float = float (to_.gdObject.CenterX() - from.gdObject.CenterX())
                                                                                                                                let mutable dy : float = float (to_.gdObject.CenterY() - from.gdObject.CenterY())
                                                                                                                                if this.inverted <> (JMath.sqrt(((dx * dx) + (dy * dy))) < distanceLimit) then
                                                                                                                                    this.pick(picked, from)
                                                                                                                                    jret <- true
                                                                                                                                    jflow <- 1
                                                                                                                            if jflow = 200077 then jflow <- 0
                                                                                                                        if jflow = 100077 then jflow <- 0
                                                                                                                    if jflow = 200076 then jflow <- 0
                                                                                                                if jflow = 100076 then jflow <- 0
                                                                                                                if jflow = 0 then
                                                                                                                    jret <- false
                                                                                                                    jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkTools::LinkPathFinding::MoveTo" || jsw49 = "LinkTools::LinkPathFinding::ForgetPath" || jsw49 = "LinkTools::LinkPathFinding::HasReachedNode" || jsw49 = "LinkTools::LinkPathFinding::HasReachedDestination" || jsw49 = "LinkTools::LinkPathFinding::IsMoving") then
                                                                                                        jret <- this.inverted <> GDLinkedGrid.pathAction(this, JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2)))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkTools::CanReach") then
                                                                                                        jret <- this.canReach(picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkTools::CanReachWithMaxWeight" || jsw49 = "LinkTools::CanReachWithMaxLength") then
                                                                                                        jret <- this.inverted <> GDLinkedGrid.reach(this, this.resultNode, JString.equals(this.type_, "LinkTools::CanReachWithMaxWeight"))
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Isometry::SnapObjectToIsometricVirtualGrid") then
                                                                                                        jret <- GDLinkedGrid.snap(this)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkTools::LinkIsometricRectangularNeighbors") then
                                                                                                        jret <- GDLinkedGrid.linkIsometric(this)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "MinesweeperFunctions::CalculateGridNeighbors") then
                                                                                                        jret <- this.calculateGridNeighbors()
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkTools::LinkHexagonalNeighbors") then
                                                                                                        jret <- this.linkHexagonalNeighbors(picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkedObjects::PickObjectsLinkedTo") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        let mutable sources : ArrayList = (new ArrayList())
                                                                                                        this.collect(this.p(2), sources)
                                                                                                        if (not (sources.isEmpty())) && (picked.Length > 0) then
                                                                                                            let mutable source : GDGameLayer = this.sourceLayer(sources)
                                                                                                            ignore (sources.clear())
                                                                                                            ignore (sources.add(source))
                                                                                                        let mutable linked : GDInstanceSelection = this.state.picks(this.resultNode)
                                                                                                        linked.reset()
                                                                                                        let mutable foundLink : bool = false
                                                                                                        let jarr78 = JR.toArray(this.selection)
                                                                                                        let mutable ji78 = 0
                                                                                                        while jflow = 0 && (ji78 < jarr78.Length) do
                                                                                                            let mutable candidate : GDGameLayer = (box (jarr78.[ji78]) :?> GDGameLayer)
                                                                                                            ji78 <- ji78 + 1
                                                                                                            linked.consider(candidate)
                                                                                                            let jarr79 = JR.toArray(sources)
                                                                                                            let mutable ji79 = 0
                                                                                                            while jflow = 0 && (ji79 < jarr79.Length) do
                                                                                                                let mutable source : GDGameLayer = (box (jarr79.[ji79]) :?> GDGameLayer)
                                                                                                                ji79 <- ji79 + 1
                                                                                                                if candidate.linkedGDGameLayerList.contains(source) || source.linkedGDGameLayerList.contains(candidate) then
                                                                                                                    linked.include_(candidate)
                                                                                                                    if not (foundLink) then
                                                                                                                        this.pick(picked, candidate)
                                                                                                                    foundLink <- true
                                                                                                                    jflow <- 100079
                                                                                                                if jflow = 200079 then jflow <- 0
                                                                                                            if jflow = 100079 then jflow <- 0
                                                                                                            if jflow = 200078 then jflow <- 0
                                                                                                        if jflow = 100078 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            jret <- this.inverted <> foundLink
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkedObjects::RemoveLinkBetween") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        let mutable linkedPartners : ArrayList = (new ArrayList())
                                                                                                        this.collect(this.p(2), linkedPartners)
                                                                                                        let jarr80 = JR.toArray(this.selection)
                                                                                                        let mutable ji80 = 0
                                                                                                        while ji80 < jarr80.Length do
                                                                                                            let mutable source : GDGameLayer = (box (jarr80.[ji80]) :?> GDGameLayer)
                                                                                                            ji80 <- ji80 + 1
                                                                                                            let jarr81 = JR.toArray(linkedPartners)
                                                                                                            let mutable ji81 = 0
                                                                                                            while ji81 < jarr81.Length do
                                                                                                                let mutable partner : GDGameLayer = (box (jarr81.[ji81]) :?> GDGameLayer)
                                                                                                                ji81 <- ji81 + 1
                                                                                                                ignore (source.linkedGDGameLayerList.remove(partner))
                                                                                                                ignore (partner.linkedGDGameLayerList.remove(source))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkedObjects::RemoveAllLinksOf") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        let jarr82 = picked
                                                                                                        let mutable ji82 = 0
                                                                                                        while jflow = 0 && (ji82 < jarr82.Length) do
                                                                                                            let mutable selectedOwner : GDGameLayer = jarr82.[ji82]
                                                                                                            ji82 <- ji82 + 1
                                                                                                            if (not (JR.same(selectedOwner, null))) && this.selection.contains(selectedOwner) then
                                                                                                                this.selection.clear()
                                                                                                                ignore (this.selection.add(selectedOwner))
                                                                                                                jflow <- 100082
                                                                                                            if jflow = 200082 then jflow <- 0
                                                                                                        if jflow = 100082 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            let jarr83 = JR.toArray(this.selection)
                                                                                                            let mutable ji83 = 0
                                                                                                            while ji83 < jarr83.Length do
                                                                                                                let mutable linkedOwner : GDGameLayer = (box (jarr83.[ji83]) :?> GDGameLayer)
                                                                                                                ji83 <- ji83 + 1
                                                                                                                GDInstruction.unlinkAll(linkedOwner)
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RectangleMovement::MoveToNearestCorner" || jsw49 = "RectangleMovement::MoveAlongBorderOfObject") then
                                                                                                        jret <- this.followRectangleBorder(picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LinkedObjects::LinkObjects") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        if this.createdOrbitTarget && (this.selection.size() > 1) then
                                                                                                            this.selection.subList(0, (this.selection.size() - 1)).clear()
                                                                                                        let mutable partners : ArrayList = (new ArrayList())
                                                                                                        this.collect(this.p(2), partners)
                                                                                                        if (this.instanceFilters.Length > 0) && (picked.Length = 1) then
                                                                                                            GDInstruction.restrictLinkSource(this.selection, picked.[0])
                                                                                                            GDInstruction.restrictLinkSource(partners, picked.[0])
                                                                                                        if (this.nearestNode >= 0) && this.state.nearestByNode.containsKey(Integer.valueOf(this.nearestNode)) then
                                                                                                            let mutable nearest : GDGameLayer = (box (this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))) :?> GDGameLayer)
                                                                                                            if this.selection.contains(nearest) then
                                                                                                                this.selection.clear()
                                                                                                                ignore (this.selection.add(nearest))
                                                                                                            if partners.contains(nearest) then
                                                                                                                ignore (partners.clear())
                                                                                                                ignore (partners.add(nearest))
                                                                                                        let jarr84 = JR.toArray(this.selection)
                                                                                                        let mutable ji84 = 0
                                                                                                        while ji84 < jarr84.Length do
                                                                                                            let mutable first : GDGameLayer = (box (jarr84.[ji84]) :?> GDGameLayer)
                                                                                                            ji84 <- ji84 + 1
                                                                                                            let jarr85 = JR.toArray(partners)
                                                                                                            let mutable ji85 = 0
                                                                                                            while ji85 < jarr85.Length do
                                                                                                                let mutable second : GDGameLayer = (box (jarr85.[ji85]) :?> GDGameLayer)
                                                                                                                ji85 <- ji85 + 1
                                                                                                                GDInstruction.link(first, second)
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CharacterMovement::ChooseAnimationDirection") then
                                                                                                        jret <- this.objects(this.p(1), index, picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "PickRandomInstance" || jsw49 = "AjoutHasard") then
                                                                                                        jret <- this.objects((if JString.isEmpty(this.p(1)) then name else this.p(1)), index, picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ObjectStack::Contains" || jsw49 = "ObjectStack::ContainsAt" || jsw49 = "ObjectStack::HasOnTop" || jsw49 = "ObjectStack::ContainsBetween") then
                                                                                                        jret <- this.objects(this.p(3), index, picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SnapToGrid::SnapObjectToVirtualGrid") then
                                                                                                        jret <- this.objects(this.p(1), index, picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "AjoutObjConcern" || jsw49 = "PickAllInstances") then
                                                                                                        this.collect((if JString.isEmpty(this.p(1)) then name else this.p(1)), this.selection)
                                                                                                        jret <- not (this.inverted)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "Raycaster3D::RaycastFromCameraCenter") then
                                                                                                        jret <- this.inverted <> this.castViewRay(picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SceneInstancesCount") then
                                                                                                        jret <- this.inverted <> this.matches(float (this.countInstances(this.p(1), false)), 2)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "BuiltinCommonInstructions::CompareNumbers" || jsw49 = "Egal") then
                                                                                                        jret <- this.inverted <> this.matches(this.n(0), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RenderToSprite::RenderObject") then
                                                                                                        if true then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            if this.selection.isEmpty() then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable sprites : ArrayList = (new ArrayList())
                                                                                                                this.collect(this.p(2), sprites)
                                                                                                                if sprites.isEmpty() then
                                                                                                                    jret <- false
                                                                                                                    jflow <- 1
                                                                                                                if jflow = 0 then
                                                                                                                    let mutable target : GDGameLayer = (if this.createdOrbitTarget then ((box (sprites.get((sprites.size() - 1))) :?> GDGameLayer)) else this.sourceLayer(sprites))
                                                                                                                    jret <- this.state.renderStroke(this.sourceLayer(this.selection), target)
                                                                                                                    jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "AllBinaryProject::Show") then
                                                                                                        if true then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            if this.selection.isEmpty() then
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable canvas : GDGameLayer = this.pickedViewLayer()
                                                                                                                if (JR.same(canvas.renderView, GDRenderView.EMPTY)) then
                                                                                                                    canvas.renderView <- (new GDRenderView())
                                                                                                                canvas.renderView.showProject(this.s(2), JR.d2i(float (this.n(3))), JR.d2i(float (this.n(4))))
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "RenderToSprite::RenderScene") then
                                                                                                        if true then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            if this.selection.isEmpty() then
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable target : GDGameLayer = this.pickedViewLayer()
                                                                                                                if (JR.same(target.renderView, GDRenderView.EMPTY)) then
                                                                                                                    target.renderView <- (new GDRenderView())
                                                                                                                target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2))
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "FixCamera") then
                                                                                                        if true then
                                                                                                            this.collect(this.p(1), this.selection)
                                                                                                            if this.selection.isEmpty() then
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable focus : GDObject = this.pickedViewLayer().gdObject
                                                                                                                let mutable camera : string = this.s(6)
                                                                                                                let mutable width : int = this.util.SceneWindowWidth()
                                                                                                                let mutable height : int = this.util.SceneWindowHeight()
                                                                                                                let mutable left : int = JMath.max(JR.d2i(float (this.n(2))), JMath.min((JR.d2i(float (this.n(4))) - width), (focus.X() + ((focus.width - width) / 2))))
                                                                                                                let mutable top : int = JMath.max(JR.d2i(float (this.n(3))), JMath.min((JR.d2i(float (this.n(5))) - height), (focus.Y() + ((focus.height - height) / 2))))
                                                                                                                this.state.centerWorldView(camera, left, top)
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CentreCamera" || jsw49 = "CenterCameraOnObject") then
                                                                                                        this.collect(this.p(1), this.selection)
                                                                                                        if not (this.selection.isEmpty()) then
                                                                                                            let mutable focus : GDObject = ((box (this.selection.get(0)) :?> GDGameLayer)).gdObject
                                                                                                            let mutable camera : string = this.s(3)
                                                                                                            let mutable left : int = (focus.X() + (focus.width / 2)) - (this.util.SceneWindowWidth() / 2)
                                                                                                            let mutable top : int = (focus.Y() + (focus.height / 2)) - (this.util.SceneWindowHeight() / 2)
                                                                                                            if this.roomView then
                                                                                                                this.state.centerWorldView(camera, left, top)
                                                                                                                jret <- true
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                let mutable physicsTarget : bool = this.state.hasPhysics() && this.state.physics().hasAnchor((box (this.selection.get(0)) :?> GDGameLayer), "Center")
                                                                                                                if physicsTarget && (JString.equalsIgnoreCase("yes", this.p(2)) || JString.equalsIgnoreCase("true", this.p(2))) then
                                                                                                                    this.state.physics().followCamera(camera, (box (this.selection.get(0)) :?> GDGameLayer))
                                                                                                                if ((this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies()) || this.state.topDown.usesGrid((box (this.selection.get(0)) :?> GDGameLayer))) || this.state.hasPhysics() then
                                                                                                                    this.state.centerWorldView(camera, left, top)
                                                                                                                else
                                                                                                                    this.setCameraOrigin(camera, (this.state.cameraLeft(camera) + left), (this.state.cameraTop(camera) + top))
                                                                                                        if jflow = 0 then
                                                                                                            jret <- true
                                                                                                            jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "SceneJustResumed") then
                                                                                                        jret <- this.inverted <> this.state.resumed
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "WithThreeJS::Rotate3DCameraLikeHead") then
                                                                                                        let mutable sign : int = (if JString.equals("-", this.p(1)) then -1 else 1)
                                                                                                        if JString.equals("=", this.p(1)) then
                                                                                                            this.state.cameraPitch <- 0.0
                                                                                                            this.state.cameraYaw <- 0.0
                                                                                                        if not (JString.isEmpty(this.p(2))) then
                                                                                                            this.state.cameraPitch <- this.state.cameraPitch + ((float (sign)) * this.n(2))
                                                                                                        if not (JString.isEmpty(this.p(3))) then
                                                                                                            this.state.cameraYaw <- this.state.cameraYaw + ((float (sign)) * this.n(3))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ChangeTimeScale") then
                                                                                                        let mutable scale : float = this.n(1)
                                                                                                        if (scale >= (0.0)) && Double.isFinite(scale) then
                                                                                                            this.state.timeScale <- scale
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "ChangeLayerTimeScale") then
                                                                                                        let mutable layerScale : float = this.n(2)
                                                                                                        if (layerScale >= (0.0)) && Double.isFinite(layerScale) then
                                                                                                            ignore (this.state.layerTimeScale.put(this.s(1), Double.valueOf(layerScale)))
                                                                                                        jret <- true
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "TimeScale") then
                                                                                                        jret <- this.inverted <> this.matches(this.state.timeScale, 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CameraCenterX") then
                                                                                                        jret <- this.inverted <> this.matches(((float (this.state.cameraLeft(this.s(3)))) + ((float (this.util.SceneWindowWidth())) / 2.0)), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "CameraCenterY") then
                                                                                                        jret <- this.inverted <> this.matches(((float (this.state.cameraTop(this.s(3)))) + ((float (this.util.SceneWindowHeight())) / 2.0)), 1)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || jsw49 = "LayerTimeScale") then
                                                                                                        jret <- this.inverted <> this.matches(((box (this.state.layerTimeScale.getOrDefault(this.s(1), Double.valueOf(1.0))) :?> Double)).doubleValue(), 2)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 0 && (jfall49 || not (false || jsw49 = "ObjectSlicer::SliceObjectIntoPieces" || jsw49 = "CreateByName" || jsw49 = "TileMapTools::SnapOnTile" || jsw49 = "TileMapTools::SetTileIdAtObject" || jsw49 = "TileMapTools::RemoveTileAtObject" || jsw49 = "RTSUnitSelection::RTSUnitSelection" || jsw49 = "RoomBasedCameraMovement::ActiveRoomChanged" || jsw49 = "RoomBasedCameraMovement::IsCameraMoving" || jsw49 = "RoomBasedCameraMovement::IsCameraZooming" || jsw49 = "RoomBasedCameraMovement::MoveCameraToActiveRoom" || jsw49 = "Noise::Create" || jsw49 = "Noise::SetSeed" || jsw49 = "Noise::SetFrequency" || jsw49 = "Noise::SetOctaves" || jsw49 = "Noise::SetPersistence" || jsw49 = "Noise::SetLacunarity" || jsw49 = "Checkpoints::SaveCheckpoint" || jsw49 = "Checkpoints::CheckpointExist" || jsw49 = "Checkpoints::LoadCheckpoint" || jsw49 = "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject" || jsw49 = "RectangularFloodFill::RectangularFloodFill" || jsw49 = "ChatBubble::ChatBubble::DrawChatBubble" || jsw49 = "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag" || jsw49 = "SpriteMasking::Mask" || jsw49 = "SpriteMasking::MaskWithShapePainter" || jsw49 = "CurvedMovement::CreatePathFromSvg" || jsw49 = "CurvedMovement::ScalePath" || jsw49 = "SetSceneVariableAsBoolean" || jsw49 = "SceneVariableAsBoolean" || jsw49 = "ToggleSceneVariableAsBoolean" || jsw49 = "ToggleGlobalVariableAsBoolean" || jsw49 = "PushNumber" || jsw49 = "SceneVariablePushNumber" || jsw49 = "GlobalVariablePushString" || jsw49 = "PushString" || jsw49 = "ArrayTools::AppendAll" || jsw49 = "ArrayTools::ObjectShuffle" || jsw49 = "ArrayTools::Shuffle" || jsw49 = "ArrayTools::Sort" || jsw49 = "VariableClearChildren" || jsw49 = "ClearVariableChildren" || jsw49 = "SceneVariableRemoveAt" || jsw49 = "GlobalVariableRemoveAt" || jsw49 = "SceneVariableChildCount" || jsw49 = "RemoveVariableAt" || jsw49 = "VariableRemoveChild" || jsw49 = "VariableChildExists2" || jsw49 = "VariableChildCount" || jsw49 = "CompareArgumentAsNumber" || jsw49 = "CopyVariableToArgument" || jsw49 = "CopyVariableToArgument2" || jsw49 = "CopyArgumentToVariable2" || jsw49 = "SendAsyncRequest" || jsw49 = "UnloadFile" || jsw49 = "SpatialSound::SetSoundPosition" || jsw49 = "SpatialSound::SetListenerPosition" || jsw49 = "GlobalVariableAsBoolean" || jsw49 = "SetGlobalVariableAsBoolean" || jsw49 = "GlobalVolume" || jsw49 = "Toolbar::SelectedTool" || jsw49 = "Toolbar::SetTool" || jsw49 = "Toolbar::UpdateToolSelection" || jsw49 = "SetGlobalVolume" || jsw49 = "ModGlobalVolume" || jsw49 = "SetSoundChannelPitch" || jsw49 = "SetSoundChannelVolume" || jsw49 = "SetMusicChannelVolume" || jsw49 = "ModVolumeMusicCanal" || jsw49 = "ModPitchMusicChannel" || jsw49 = "ModPlayingOffsetMusicChannel" || jsw49 = "ModPlayingOffsetSoundChannel" || jsw49 = "SoundChannelPlayingOffset" || jsw49 = "MusicChannelPlayingOffset" || jsw49 = "SoundChannelPitch" || jsw49 = "StopSoundChannel" || jsw49 = "StopMusicChannel" || jsw49 = "UnloadAllAudio" || jsw49 = "MusicPlaying" || jsw49 = "MusicPaused" || jsw49 = "SoundChannelVolume" || jsw49 = "MusicChannelVolume" || jsw49 = "MusicCanalVolume" || jsw49 = "FileSystem::MakeDirectory" || jsw49 = "FileSystem.MakeDirectory" || jsw49 = "Screenshot::TakeScreenshot" || jsw49 = "ShowLayer" || jsw49 = "HideLayer" || jsw49 = "LayerVisible" || jsw49 = "SetWindowTitle" || jsw49 = "SetAdaptGameResolutionAtRuntime" || jsw49 = "SetGameResolutionResizeMode" || jsw49 = "HideCursor" || jsw49 = "CacheSouris" || jsw49 = "ShowCursor" || jsw49 = "MontreSouris" || jsw49 = "IsMouseInsideCanvas" || jsw49 = "CameraBorderLeft" || jsw49 = "CameraBorderTop" || jsw49 = "CameraBorderRight" || jsw49 = "CameraBorderBottom" || jsw49 = "CameraAngle" || jsw49 = "SetCameraAngle" || jsw49 = "RotateCamera" || jsw49 = "SetGameResolutionSize" || jsw49 = "FollowObjectsWithCamera::FollowObjectsWithCamera" || jsw49 = "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera" || jsw49 = "CopyCameraSettings::CopyCameraSettings" || jsw49 = "TravelToRandomPositions::TravelToRandomPositions" || jsw49 = "Tween::TweenSceneVariableNumber3" || jsw49 = "Tween::TweenCameraPosition" || jsw49 = "ZoomCamera" || jsw49 = "SetCameraCenterX" || jsw49 = "SetCameraCenterY" || jsw49 = "ClampCamera" || jsw49 = "DragCameraWithPointer::DragCameraWithPointer" || jsw49 = "PauseMusicChannel" || jsw49 = "ResumeMusicChannel" || jsw49 = "RePlaySoundCanal" || jsw49 = "PauseSoundCanal" || jsw49 = "FadeMusicVolume" || jsw49 = "FadeSoundVolume" || jsw49 = "MouseX" || jsw49 = "CursorX" || jsw49 = "MouseY" || jsw49 = "SourisY" || jsw49 = "SoundPaused" || jsw49 = "SoundStopped" || jsw49 = "SoundPlaying" || jsw49 = "VarScene" || jsw49 = "NumberVariable" || jsw49 = "StringVariable" || jsw49 = "SetStringVariable" || jsw49 = "JSONToVariableStructure2" || jsw49 = "JSONToGlobalVariableStructure" || jsw49 = "ModVarGlobalTxt" || jsw49 = "ModVarGlobal" || jsw49 = "ModVarSceneTxt" || jsw49 = "ModVarScene" || jsw49 = "SetNumberVariable" || jsw49 = "PinchGesture::IsPinching" || jsw49 = "TouchX" || jsw49 = "TouchY" || jsw49 = "HasTouchEnded" || jsw49 = "SystemInfo::HasTouchScreen" || jsw49 = "SystemInfo::IsPreview" || jsw49 = "AnyKeyReleased" || jsw49 = "VoiceRecognition::StartListening" || jsw49 = "VoiceRecognition::OnSuccess" || jsw49 = "VoiceRecognition::OnError" || jsw49 = "Gamepads::C_Any_Button_pressed" || jsw49 = "Gamepads::C_Button_released" || jsw49 = "SpriteMultitouchJoystick::StickForce" || jsw49 = "SpriteMultitouchJoystick::StickAngle" || jsw49 = "Gamepads::StickForce" || jsw49 = "Gamepads::IsButtonJustPressed" || jsw49 = "Gamepads::C_any_button_released" || jsw49 = "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide" || jsw49 = "Player::IsSteppingOnFloor" || jsw49 = "MousePointerLock::RequestPointerLock" || jsw49 = "MousePointerLock::ExitPointerLock" || jsw49 = "MousePointerLock::isPointerActuallyLocked" || jsw49 = "MousePointerLock::isPointerLockUnavailable" || jsw49 = "MousePointerLock::isPointerLocked" || jsw49 = "MousePointerLock::isEmulatingPointerLock" || jsw49 = "MousePointerLock::IsMoving" || jsw49 = "MousePointerLock::MovementX" || jsw49 = "MousePointerLock::MovementY" || jsw49 = "MousePointerLock::TouchSpeedFactor" || jsw49 = "MousePointerLock::SetMovementX" || jsw49 = "MousePointerLock::SetMovementY" || jsw49 = "MousePointerLock::SetTouchSpeedFactor" || jsw49 = "CursorMovement::CursorIsMoving" || jsw49 = "CursorMovement::CursorStayStill" || jsw49 = "Gamepads::C_Controller_X_is_connected" || jsw49 = "Gamepads::C_Controller_type" || jsw49 = "Gamepads::C_Axis_pushed" || jsw49 = "SpriteMultitouchJoystick::IsDirectionPushed4Way" || jsw49 = "Gamepads::C_Button_pressed" || jsw49 = "SpriteMultitouchJoystick::IsButtonPressed" || jsw49 = "BackButton::onBackButtonPressed" || jsw49 = "KeyFromTextPressed" || jsw49 = "KeyPressed" || jsw49 = "DeviceVibration::StartVibration" || jsw49 = "DeviceVibration::StartVibrationPattern" || jsw49 = "SaveState::SetVariableSaveConfiguration" || jsw49 = "SaveState::SaveJustSucceeded" || jsw49 = "SaveState::SaveJustFailed" || jsw49 = "SaveState::LoadJustSucceeded" || jsw49 = "SaveState::LoadJustFailed" || jsw49 = "SaveState::TimeSinceLastSave" || jsw49 = "SaveState::TimeSinceLastLoad" || jsw49 = "DeviceSensors::ActivateOrientationListener" || jsw49 = "DeviceSensors::DeactivateOrientationListener" || jsw49 = "DeviceSensors::OrientationSensorActive" || jsw49 = "DeviceVibration::StopVibration" || jsw49 = "ResetTimer" || jsw49 = "NoCollisionPoint" || jsw49 = "AnyCollisionPoint" || jsw49 = "NoCursorOnVisibleObject" || jsw49 = "NoCursorOnObject" || jsw49 = "CursorOnAny" || jsw49 = "NoJoystickPressed" || jsw49 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed" || jsw49 = "MouseButtonFromTextPressed" || jsw49 = "SourisBouton" || jsw49 = "MouseButtonPressed" || jsw49 = "SwipeGesture::EnableSwipeDetection" || jsw49 = "SwipeGesture::SetLayer" || jsw49 = "SwipeGesture::DrawSwipe" || jsw49 = "SwipeGesture::IsSwipeInProgress" || jsw49 = "SwipeGesture::HasSwipeJustEnded" || jsw49 = "SwipeGesture::SwipeDirection_4way" || jsw49 = "SwipeGesture::Distance" || jsw49 = "SwipeGesture::Duration" || jsw49 = "AnyKeyPressed" || jsw49 = "NbObjet" || jsw49 = "KeyReleased" || jsw49 = "MouseButtonReleased" || jsw49 = "Physics2::GravityY" || jsw49 = "Physics2::PrismaticJointLimitsEnabled" || jsw49 = "Physics2::PrismaticJointMotorEnabled" || jsw49 = "Physics2::RevoluteJointLimitsEnabled" || jsw49 = "Physics2::RevoluteJointMotorEnabled" || jsw49 = "Physics2::WheelJointMotorEnabled" || jsw49 = "Physics2::DistanceJointDampingRatio" || jsw49 = "Physics2::DistanceJointFrequency" || jsw49 = "Physics2::DistanceJointLength" || jsw49 = "Physics2::EnablePrismaticJointLimits" || jsw49 = "Physics2::EnablePrismaticJointMotor" || jsw49 = "Physics2::EnableRevoluteJointMotor" || jsw49 = "Physics2::EnableWheelJointMotor" || jsw49 = "Physics2::FrictionJointMaxForce" || jsw49 = "Physics2::FrictionJointMaxTorque" || jsw49 = "Physics2::GearJointRatio" || jsw49 = "Physics2::MotorJointAngularOffset" || jsw49 = "Physics2::MotorJointCorrectionFactor" || jsw49 = "Physics2::MotorJointMaxForce" || jsw49 = "Physics2::MotorJointMaxTorque" || jsw49 = "Physics2::MotorJointOffset" || jsw49 = "Physics2::MouseJointDampingRatio" || jsw49 = "Physics2::MouseJointFrequency" || jsw49 = "Physics2::MouseJointMaxForce" || jsw49 = "Physics2::PrismaticJointLimits" || jsw49 = "Physics2::PrismaticJointMaxMotorForce" || jsw49 = "Physics2::PrismaticJointMotorSpeed" || jsw49 = "Physics2::RevoluteJointLimits" || jsw49 = "Physics2::RevoluteJointMaxMotorTorque" || jsw49 = "Physics2::RopeJointMaxLength" || jsw49 = "Physics2::WeldJointDampingRatio" || jsw49 = "Physics2::WeldJointFrequency" || jsw49 = "Physics2::WheelJointDampingRatio" || jsw49 = "Physics2::WheelJointFrequency" || jsw49 = "Physics2::RevoluteJointMotorSpeed" || jsw49 = "Physics2::EnableRevoluteJointLimits" || jsw49 = "Physics2::WheelJointMaxMotorTorque" || jsw49 = "Physics2::WheelJointMotorSpeed" || jsw49 = "Physics2::Gravity" || jsw49 = "Physics2::TimeScale" || jsw49 = "Physics2::JointReactionForce" || jsw49 = "Physics2::MouseJointTarget" || jsw49 = "Physics2::Remove joint" || jsw49 = "HasAnyTouchOrMouseStarted" || jsw49 = "HasAnyTouchStarted" || jsw49 = "KeyFromTextJustPressed" || jsw49 = "SetBooleanVariable" || jsw49 = "BooleanVariable" || jsw49 = "VarGlobalTxt" || jsw49 = "BuiltinCommonInstructions::CompareStrings" || jsw49 = "TimerPaused" || jsw49 = "PauseTimer" || jsw49 = "UnPauseTimer" || jsw49 = "RepeatEveryXSeconds::Repeat" || jsw49 = "Timer" || jsw49 = "KeyFromTextReleased" || jsw49 = "CompareTimer" || jsw49 = "Inventories::HasItem" || jsw49 = "Inventories::AddItem" || jsw49 = "Inventories::RemoveItem" || jsw49 = "Sticker::IsStuck" || jsw49 = "Sticker::Sticker::IsStuck" || jsw49 = "Distance" || jsw49 = "LinkTools::LinkPathFinding::MoveTo" || jsw49 = "LinkTools::LinkPathFinding::ForgetPath" || jsw49 = "LinkTools::LinkPathFinding::HasReachedNode" || jsw49 = "LinkTools::LinkPathFinding::HasReachedDestination" || jsw49 = "LinkTools::LinkPathFinding::IsMoving" || jsw49 = "LinkTools::CanReach" || jsw49 = "LinkTools::CanReachWithMaxWeight" || jsw49 = "LinkTools::CanReachWithMaxLength" || jsw49 = "Isometry::SnapObjectToIsometricVirtualGrid" || jsw49 = "LinkTools::LinkIsometricRectangularNeighbors" || jsw49 = "MinesweeperFunctions::CalculateGridNeighbors" || jsw49 = "LinkTools::LinkHexagonalNeighbors" || jsw49 = "LinkedObjects::PickObjectsLinkedTo" || jsw49 = "LinkedObjects::RemoveLinkBetween" || jsw49 = "LinkedObjects::RemoveAllLinksOf" || jsw49 = "RectangleMovement::MoveToNearestCorner" || jsw49 = "RectangleMovement::MoveAlongBorderOfObject" || jsw49 = "LinkedObjects::LinkObjects" || jsw49 = "CharacterMovement::ChooseAnimationDirection" || jsw49 = "PickRandomInstance" || jsw49 = "AjoutHasard" || jsw49 = "ObjectStack::Contains" || jsw49 = "ObjectStack::ContainsAt" || jsw49 = "ObjectStack::HasOnTop" || jsw49 = "ObjectStack::ContainsBetween" || jsw49 = "SnapToGrid::SnapObjectToVirtualGrid" || jsw49 = "AjoutObjConcern" || jsw49 = "PickAllInstances" || jsw49 = "Raycaster3D::RaycastFromCameraCenter" || jsw49 = "SceneInstancesCount" || jsw49 = "BuiltinCommonInstructions::CompareNumbers" || jsw49 = "Egal" || jsw49 = "RenderToSprite::RenderObject" || jsw49 = "AllBinaryProject::Show" || jsw49 = "RenderToSprite::RenderScene" || jsw49 = "FixCamera" || jsw49 = "CentreCamera" || jsw49 = "CenterCameraOnObject" || jsw49 = "SceneJustResumed" || jsw49 = "WithThreeJS::Rotate3DCameraLikeHead" || jsw49 = "ChangeTimeScale" || jsw49 = "ChangeLayerTimeScale" || jsw49 = "TimeScale" || jsw49 = "CameraCenterX" || jsw49 = "CameraCenterY" || jsw49 = "LayerTimeScale")) then
                                                                                                        jret <- this.objects(name, index, picked)
                                                                                                        jflow <- 1
                                                                                                        jfall49 <- true
                                                                                                    if jflow = 100049 then jflow <- 0
        jret
    
    member this.withNumberFilter(name: string, operator: string, value: string, inverted: bool) : GDInstruction =
        ignore (this.numberFilters.add(([| name; operator; value; Boolean.toString(inverted) |] : string[])))
        this
    
    member this.matchesNumbers(anyType: GDObject) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr86 = JR.toArray(this.numberFilters)
        let mutable ji86 = 0
        while jflow = 0 && (ji86 < jarr86.Length) do
            let mutable filter : string[] = (box (jarr86.[ji86]) :?> string[])
            ji86 <- ji86 + 1
            let mutable value : float = this.numericVariable(anyType, filter.[0])
            if Boolean.parseBoolean(filter.[3]) = GDInstructionOperands.compare(value, filter.[1], this.number(filter.[2])) then
                jret <- false
                jflow <- 1
            if jflow = 200086 then jflow <- 0
        if jflow = 100086 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.withStringFilter(name: string, operator: string, text: string, inverted: bool) : GDInstruction =
        ignore (this.stringFilters.add(([| name; operator; text; Boolean.toString(inverted) |] : string[])))
        this
    
    member this.withCaptionFilter(operator: string, text: string, inverted: bool) : GDInstruction =
        ignore (this.captionFilters.add(([| operator; text; Boolean.toString(inverted) |] : string[])))
        this
    
    member this.matchesCaptions(layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr87 = JR.toArray(this.captionFilters)
        let mutable ji87 = 0
        while jflow = 0 && (ji87 < jarr87.Length) do
            let mutable filter : string[] = (box (jarr87.[ji87]) :?> string[])
            ji87 <- ji87 + 1
            let mutable comparison : int = JString.compareTo(layer.Text(), this.text(filter.[1]))
            if Boolean.parseBoolean(filter.[2]) = GDInstructionOperands.compare(float (comparison), filter.[0], 0.0) then
                jret <- false
                jflow <- 1
            if jflow = 200087 then jflow <- 0
        if jflow = 100087 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.matchesStrings(anyType: GDObject) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr88 = JR.toArray(this.stringFilters)
        let mutable ji88 = 0
        while jflow = 0 && (ji88 < jarr88.Length) do
            let mutable filter : string[] = (box (jarr88.[ji88]) :?> string[])
            ji88 <- ji88 + 1
            let mutable stored : string = (if this.variables.has(anyType, filter.[0]) then this.variables.get(anyType, filter.[0]).ToString() else "")
            if Boolean.parseBoolean(filter.[3]) = GDInstructionOperands.compare(float (JString.compareTo(stored, this.text(filter.[2]))), filter.[1], 0.0) then
                jret <- false
                jflow <- 1
            if jflow = 200088 then jflow <- 0
        if jflow = 100088 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.withAccumulatedForce() : GDInstruction =
        this.accumulatedForce <- true
        this
    
    member this.withBehaviorAction(node: GDNode, defaults: string[]) : GDInstruction =
        this.behaviorAction <- true
        ignore (this.behaviorExpressions.put(this.type_, node))
        this.behaviorDefaults <- defaults
        this
    
    member this.withHealthDefaults(initial: string, maximum: string) : GDInstruction =
        this.healthDefaults <- ([| ([| "Health"; "Number"; initial |] : string[]); ([| "CurrentHealth"; "Number"; initial |] : string[]); ([| "MaxHealth"; "Number"; maximum |] : string[]) |] : string[][])
        this
    
    member this.withSwipe(seconds: float, distance: float) : GDInstruction =
        this.swipeSeconds <- seconds
        this.swipeDistance <- distance
        this
    
    member this.withBehaviorExpression(function_: string, node: GDNode) : GDInstruction =
        ignore (this.behaviorExpressions.put(function_, node))
        this
    
    override this.behaviorValue(layer: GDGameLayer, function_: string, argument: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable name : string = JString.replace(function_, "::this.gdUtil.", "::")
        if JString.endsWith(name, "::JoystickAngle") then
            jret <- this.state.joystick(layer, true)
            jflow <- 1
        if jflow = 0 then
            if JString.endsWith(name, "::JoystickForce") then
                jret <- this.state.joystick(layer, false)
                jflow <- 1
            if jflow = 0 then
                if JString.endsWith(name, ".ObjectStack::Height") then
                    jret <- float (this.state.stack(layer).size())
                    jflow <- 1
                if jflow = 0 then
                    if JString.endsWith(name, ".ObjectStack::HeightOf") then
                        let mutable elements : ArrayList = (new ArrayList())
                        this.collect(JString.trim(argument), elements)
                        if elements.isEmpty() then
                            jret <- float (-1)
                            jflow <- 1
                        if jflow = 0 then
                            let mutable stack : ArrayList = this.state.stack(layer)
                            if (this.selected < this.selection.size()) && elements.contains((box (this.selection.get(this.selected)) :?> GDGameLayer)) then
                                jret <- float (stack.indexOf((box (this.selection.get(this.selected)) :?> GDGameLayer)))
                                jflow <- 1
                            if jflow = 0 then
                                jret <- float (stack.indexOf(this.sourceLayer(elements)))
                                jflow <- 1
                    if jflow = 0 then
                        if JString.endsWith(name, ".ObjectSpawner::SpawnerCapacity") then
                            jret <- float (this.state.spawner(layer).capacity_jfield)
                            jflow <- 1
                        if jflow = 0 then
                            if JString.endsWith(name, ".ObjectSpawner::SpawnPeriod") then
                                jret <- this.state.spawner(layer).period_jfield
                                jflow <- 1
                            if jflow = 0 then
                                if JString.endsWith(name, "::AimingAngle") || JString.contains(name, ".PlayingCard::") then
                                    jret <- base.behaviorValue(layer, function_, argument)
                                    jflow <- 1
                                if jflow = 0 then
                                    let mutable expression : GDNode = (box (this.behaviorExpressions.get(name)) :?> GDNode)
                                    if (JR.same(expression, null)) then
                                        jret <- base.behaviorValue(layer, function_, argument)
                                        jflow <- 1
                                    if jflow = 0 then
                                        let mutable behavior : string = JString.substring(name, (JString.indexOf(name, int ('.')) + 1), JString.indexOf(name, "::"))
                                        let mutable arguments : obj[] = (if JString.isEmpty(argument) then ([| ""; layer; behavior |] : obj[]) else ([| ""; layer; behavior; Double.valueOf(this.number(argument)) |] : obj[]))
                                        ignore (expression.processExtensionParams(arguments, (Array.zeroCreate<int> (arguments.Length)), (Array.zeroCreate<int64> (arguments.Length)), (Array.zeroCreate<float32> (arguments.Length))))
                                        jret <- ((box (expression.getReturnValue()) :?> Number)).doubleValue()
                                        jflow <- 1
        jret
    
    member this.withButtonFilter(type_: string, inverted: bool) : GDInstruction =
        this.buttonFilter <- type_
        this.buttonInverted <- inverted
        this
    
    member this.buttonMatches(layer: GDGameLayer, type_: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.state.layerVisible(layer.gdObject.gdLayerName)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if JString.endsWith(type_, "::IsClicked") then
                jret <- this.state.clicked(layer)
                jflow <- 1
            if jflow = 0 then
                if JString.endsWith(type_, "::IsPressed") then
                    jret <- this.state.pressing(layer)
                    jflow <- 1
                if jflow = 0 then
                    if JString.endsWith(type_, "::IsPressedOutside") then
                        jret <- this.state.pressedOutside(layer)
                        jflow <- 1
                    if jflow = 0 then
                        let mutable over : bool = this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
                        if JString.endsWith(type_, "::IsHovered") then
                            jret <- over && (not (this.state.pressing(layer)))
                            jflow <- 1
                        if jflow = 0 then
                            jret <- ((not (over)) && (not (this.state.pressing(layer)))) && (not (this.state.pressedOutside(layer)))
                            jflow <- 1
        jret
    
    member this.withPointerSelection(name: string) : GDInstruction =
        this.pointerSelection <- name
        this
    
    member this.withCollisionOrigin(x: float, y: float) : GDInstruction =
        this.originX <- x
        this.originY <- y
        this
    
    member this.withPointerSource() : GDInstruction =
        this.pointerSource <- true
        this
    
    member this.withPointerFilter() : GDInstruction =
        this.pointerFilter <- true
        this
    
    member this.withCreatedMarchingField(width: int, height: int) : GDInstruction =
        this.fieldCellWidth <- width
        this.fieldCellHeight <- height
        this.withNewestInstance()
    
    member this.withNewestStackMember() : GDInstruction =
        this.newestStackMember <- true
        this
    
    member this.withCreatedOrbitTarget() : GDInstruction =
        this.withNewestInstance()
    
    member this.withNewestInstance() : GDInstruction =
        this.createdOrbitTarget <- true
        this
    
    member this.withPlatformCollisionSelection() : GDInstruction =
        this.platformCollisionSelection <- true
        this
    
    member this.withIteratedCollisionTarget() : GDInstruction =
        this.iteratedCollisionTarget <- true
        this
    
    member this.withCollisionSlot(slot: int) : GDInstruction =
        this.collisionSlot <- slot
        this
    
    static member tileOverlap(map: GDGameLayer, left: float, top: float, right: float, bottom: float) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable surfaces : int[] = map.tileSurfaces
        let mutable i : int = 0
        while jflow = 0 && (i < surfaces.Length) do
            if (((right > (float (map.getXP() + surfaces.[i]))) && (bottom > (float (map.getYP() + surfaces.[i + 1])))) && (left < (float (map.getXP() + surfaces.[i + 2])))) && (top < (float (map.getYP() + surfaces.[i + 3]))) then
                jret <- true
                jflow <- 1
            if jflow = 200089 then jflow <- 0
            if jflow = 0 then i <- i + 4
        if jflow = 100089 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    static member intersectsTiles(map: GDGameLayer, other: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable surfaces : int[] = other.tileSurfaces
        if (JR.same(surfaces, GDGameLayer.NO_TILE_SURFACES)) then
            jret <- GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"))
            jflow <- 1
        if jflow = 0 then
            let mutable i : int = 0
            while jflow = 0 && (i < surfaces.Length) do
                if GDInstruction.tileOverlap(map, float (other.getXP() + surfaces.[i]), float (other.getYP() + surfaces.[i + 1]), float (other.getXP() + surfaces.[i + 2]), float (other.getYP() + surfaces.[i + 3])) then
                    jret <- true
                    jflow <- 1
                if jflow = 200090 then jflow <- 0
                if jflow = 0 then i <- i + 4
            if jflow = 100090 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    static member orbitContact(surface: GDObject, moving: GDObject, contact: float[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable angle : float = JMath.toRadians(float (surface.Angle()))
        let mutable cos : float = JMath.cos(angle)
        let mutable sin : float = JMath.sin(angle)
        let mutable dx : float = float (moving.CenterX() - surface.CenterX())
        let mutable dy : float = float (moving.CenterY() - surface.CenterY())
        let mutable c : float = JMath.abs(cos)
        let mutable s : float = JMath.abs(sin)
        if (((2.0) * JMath.abs(dx)) > (((float (moving.width)) + (c * (float (surface.width)))) + (s * (float (surface.height))))) || (((2.0) * JMath.abs(dy)) > (((float (moving.height)) + (s * (float (surface.width)))) + (c * (float (surface.height))))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable u : float = (dx * cos) + (dy * sin)
            let mutable v : float = (dy * cos) - (dx * sin)
            let mutable along : float = ((((float (surface.width)) + (c * (float (moving.width)))) + (s * (float (moving.height)))) * 0.5) - JMath.abs(u)
            let mutable across : float = ((((float (surface.height)) + (s * (float (moving.width)))) + (c * (float (moving.height)))) * 0.5) - JMath.abs(v)
            if (along < (0.0)) || (across < (0.0)) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                if contact.Length = 3 then
                    let mutable sign : float = JMath.copySign(1.0, (if along < across then u else v))
                    contact.[0] <- sign * ((if along < across then cos else -(sin)))
                    contact.[1] <- sign * ((if along < across then sin else cos))
                    contact.[2] <- JMath.min(along, across) + (1.0)
                jret <- true
                jflow <- 1
        jret
    
    static member fieldContact(field: GDMarchingField, body: GDGameLayer, displacement: float[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable left : float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft")
        let mutable right : float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight")
        let mutable top : float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop")
        let mutable bottom : float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom")
        let mutable west : float = 0.0
        let mutable east : float = 0.0
        let mutable north : float = 0.0
        let mutable south : float = 0.0
        let mutable bounds : int[] = field.hitboxes()
        let mutable i : int = 0
        while jflow = 0 && (i < bounds.Length) do
            let mutable x : int = bounds.[i]
            let mutable y : int = bounds.[i + 1]
            let mutable endX : int = x + bounds.[i + 2]
            let mutable endY : int = y + bounds.[i + 3]
            if (((right <= (float (x))) || (left >= (float (endX)))) || (top >= (float (endY)))) || (bottom <= (float (y))) then
                jflow <- 200091
            if jflow = 0 then
                if displacement.Length = 0 then
                    jret <- true
                    jflow <- 1
                if jflow = 0 then
                    west <- JMath.max(west, (right - (float (x))))
                    east <- JMath.max(east, ((float (endX)) - left))
                    north <- JMath.max(north, (bottom - (float (y))))
                    south <- JMath.max(south, ((float (endY)) - top))
            if jflow = 200091 then jflow <- 0
            if jflow = 0 then i <- i + 4
        if jflow = 100091 then jflow <- 0
        if jflow = 0 then
            if west = (0.0) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable dx : float = (if west < east then -(JMath.ceil(west)) else JMath.ceil(east))
                let mutable dy : float = (if north < south then -(JMath.ceil(north)) else JMath.ceil(south))
                displacement.[0] <- (if JMath.abs(dx) < JMath.abs(dy) then dx else 0.0)
                displacement.[1] <- (if JMath.abs(dx) < JMath.abs(dy) then 0.0 else dy)
                jret <- true
                jflow <- 1
        jret
    
    static member intersects(first: GDGameLayer, second: GDGameLayer) : bool =
        GDInstruction.jclinit()
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (((JR.same(first, second))) || first.isDestroyed()) || second.isDestroyed() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if not (JR.same(first.field, GDMarchingField.EMPTY)) then
                jret <- GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT)
                jflow <- 1
            if jflow = 0 then
                if not (JR.same(second.field, GDMarchingField.EMPTY)) then
                    jret <- GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT)
                    jflow <- 1
                if jflow = 0 then
                    if first.hasPathBox() && second.hasPathBox() then
                        jret <- first.pathContact(second)
                        jflow <- 1
                    if jflow = 0 then
                        let mutable a : GDObject = first.gdObject
                        let mutable b : GDObject = second.gdObject
                        if b.orbitSurface && ((int (a.Angle())) = 0) then
                            jret <- GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT)
                            jflow <- 1
                        if jflow = 0 then
                            if a.orbitSurface && ((int (b.Angle())) = 0) then
                                jret <- GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT)
                                jflow <- 1
                            if jflow = 0 then
                                if ((((((int (a.Angle())) = 0) && ((int (b.Angle())) = 0)) && (a.width > 0)) && (a.height > 0)) && (b.width > 0)) && (b.height > 0) then
                                    if (a.collisionParts().Length > 0) && (b.collisionParts().Length = 0) then
                                        jret <- a.intersectsCenteredParts(b)
                                        jflow <- 1
                                    if jflow = 0 then
                                        if (b.collisionParts().Length > 0) && (a.collisionParts().Length = 0) then
                                            jret <- b.intersectsCenteredParts(a)
                                            jflow <- 1
                                if jflow = 0 then
                                    if ((((a.width > 0) && (b.width > 0)) && (a.height > 0)) && (b.height > 0)) && ((((GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft")) || (GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft"))) || (GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop"))) || (GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop"))) then
                                        jret <- false
                                        jflow <- 1
                                    if jflow = 0 then
                                        if not (JR.same(first.tileSurfaces, GDGameLayer.NO_TILE_SURFACES)) then
                                            jret <- GDInstruction.intersectsTiles(first, second)
                                            jflow <- 1
                                        if jflow = 0 then
                                            if not (JR.same(second.tileSurfaces, GDGameLayer.NO_TILE_SURFACES)) then
                                                jret <- GDInstruction.intersectsTiles(second, first)
                                                jflow <- 1
                                            if jflow = 0 then
                                                if (((b.width = 0) && (b.height = 0)) && (a.width > 0)) && (a.height > 0) then
                                                    jret <- second.getCollidableInferface().isCollision(second, first)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- first.getCollidableInferface().isCollision(first, second)
                                                    jflow <- 1
        jret
    
    static member restrictLinkSource(layers: ArrayList, source: GDGameLayer) : unit =
        if layers.contains(source) then
            ignore (layers.clear())
            ignore (layers.add(source))
    
    member this.followRectangleBorder(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(1), this.selection)
        if picked.Length = 1 then
            GDInstruction.restrictLinkSource(this.selection, picked.[0])
        let mutable centers : ArrayList = (new ArrayList())
        this.collect(this.p(3), centers)
        let mutable chooseCorner : bool = JString.equals(this.type_, "RectangleMovement::MoveToNearestCorner")
        let jarr92 = JR.toArray(this.selection)
        let mutable ji92 = 0
        while jflow = 0 && (ji92 < jarr92.Length) do
            let mutable moving : GDGameLayer = (box (jarr92.[ji92]) :?> GDGameLayer)
            ji92 <- ji92 + 1
            if moving.isDestroyed() || ((JR.same(moving.rectanglePath, GDRectanglePath.EMPTY))) then
                jflow <- 200092
            if jflow = 0 then
                let mutable selectedCenter : int = -1
                let mutable distance : float = Double.POSITIVE_INFINITY
                let mutable i : int = 0
                while jflow = 0 && (i < centers.size()) do
                    let mutable center : GDGameLayer = (box (centers.get(i)) :?> GDGameLayer)
                    if ((JR.same(moving, center))) || center.isDestroyed() then
                        jflow <- 200093
                    if jflow = 0 then
                        if moving.linkedGDGameLayerList.contains(center) then
                            selectedCenter <- i
                            jflow <- 100093
                        if jflow = 0 then
                            let mutable nextDistance : float = GDInstructionOperands.distanceToClosestEdge(center, moving)
                            if nextDistance < distance then
                                distance <- nextDistance
                                selectedCenter <- i
                    if jflow = 200093 then jflow <- 0
                    if jflow = 0 then i <- i + 1
                if jflow = 100093 then jflow <- 0
                if jflow = 0 then
                    if selectedCenter < 0 then
                        jflow <- 200092
                    if jflow = 0 then
                        let mutable center : GDGameLayer = (box (centers.get(selectedCenter)) :?> GDGameLayer)
                        if not (moving.linkedGDGameLayerList.contains(center)) then
                            GDInstruction.link(moving, center)
                            this.variables.set(moving.gdObject, "__RectangleMovement.Linked", Boolean.valueOf(true))
                            this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", Double.valueOf(distance))
                        let mutable path : GDRectanglePath = moving.rectanglePath
                        ignore (path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")))
                        ignore (path.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")))
                        ignore (path.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")))
                        ignore (path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")))
                        if chooseCorner then
                            path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false))
            if jflow = 200092 then jflow <- 0
        if jflow = 100092 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.withUnlinkOnDelete() : GDInstruction =
        this.unlinkOnDelete <- true
        this
    
    static member unlinkAll(owner: GDGameLayer) : unit =
        let mutable links : BasicArrayList = owner.linkedGDGameLayerList
        let mutable n : int = links.size() - 1
        while n >= 0 do
            let mutable partner : GDGameLayer = (box (links.get(n)) :?> GDGameLayer)
            ignore (partner.linkedGDGameLayerList.remove(owner))
            n <- n - 1
        links.clear()
        ()
    
    static member link(first: GDGameLayer, second: GDGameLayer) : unit =
        GDInstruction.jclinit()
        let mutable jflow = 0
        if (((JR.same(first, second))) || first.isDestroyed()) || second.isDestroyed() then
            jflow <- 1
        if jflow = 0 then
            if not (first.linkedGDGameLayerList.contains(second)) then
                ignore (first.linkedGDGameLayerList.add(second))
            if not (second.linkedGDGameLayerList.contains(first)) then
                ignore (second.linkedGDGameLayerList.add(first))
    
    static member bombCoordinate(position: int) : int =
        int (JMath.round(((float (position)) / float (GDInstruction.BOMB_CELL)))) * GDInstruction.BOMB_CELL
    
    member this.canPutBomb(player: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable settings : string = JR.nn(JR.nn("__behavior.") + JR.nn(this.p(1))) + JR.nn(".")
        let mutable capacity : int = JR.d2i(float (this.numericVariable(player.gdObject, (JR.nn(settings) + JR.nn("BombCapacity")))))
        let mutable id_ : int = JR.d2i(float (this.numericVariable(player.gdObject, (JR.nn(settings) + JR.nn("Id")))))
        let mutable x : int = GDInstruction.bombCoordinate(player.gdObject.X())
        let mutable y : int = GDInstruction.bombCoordinate(player.gdObject.Y())
        this.collectScene(this.p(2), this.state.bombCandidates)
        let mutable owned : int = 0
        let jarr95 = JR.toArray(this.state.bombCandidates)
        let mutable ji95 = 0
        while jflow = 0 && (ji95 < jarr95.Length) do
            let mutable bomb : GDGameLayer = (box (jarr95.[ji95]) :?> GDGameLayer)
            ji95 <- ji95 + 1
            if bomb.isDestroyed() then
                jflow <- 200095
            if jflow = 0 then
                if (bomb.gdObject.X() = x) && (bomb.gdObject.Y() = y) then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    if this.numericVariable(bomb.gdObject, (JR.nn(JR.nn("__behavior.") + JR.nn(this.p(3))) + JR.nn(".PlayerId"))) = (float (id_)) then
                        owned <- owned + 1
            if jflow = 200095 then jflow <- 0
        if jflow = 100095 then jflow <- 0
        if jflow = 0 then
            jret <- owned < capacity
            jflow <- 1
        jret
    
    member this.putBomb(player: GDGameLayer) : unit =
        let mutable jflow = 0
        let mutable factory : GDExtensionObjectList = (box (this.namedObjects.get(this.p(2))) :?> GDExtensionObjectList)
        if ((JR.same(factory, null))) || (not (this.canPutBomb(player))) then
            jflow <- 1
        if jflow = 0 then
            let mutable settings : string = JR.nn(JR.nn("__behavior.") + JR.nn(this.p(1))) + JR.nn(".")
            let mutable id_ : int = JR.d2i(float (this.numericVariable(player.gdObject, (JR.nn(settings) + JR.nn("Id")))))
            let mutable range : int = JR.d2i(float (this.numericVariable(player.gdObject, (JR.nn(settings) + JR.nn("BombRange")))))
            let mutable x : int = GDInstruction.bombCoordinate(player.gdObject.X())
            let mutable y : int = GDInstruction.bombCoordinate(player.gdObject.Y())
            let mutable bomb : GDGameLayer = factory.create(this.state, x, y, "")
            let mutable behavior : string = JR.nn(JR.nn("__behavior.") + JR.nn(this.p(3))) + JR.nn(".")
            this.variables.set(bomb.gdObject, (JR.nn(behavior) + JR.nn("PlayerId")), Integer.valueOf(id_))
            this.variables.set(bomb.gdObject, (JR.nn(this.p(3)) + JR.nn("::PlayerId")), Integer.valueOf(id_))
            this.variables.set(bomb.gdObject, (JR.nn(behavior) + JR.nn("ExplosionRange")), Integer.valueOf(range))
            this.variables.set(bomb.gdObject, (JR.nn("IsOverlaping.") + JR.str(id_)), Boolean.valueOf(true))
            this.state.resetObjectTimer(bomb, "Detonator")
            bomb.gdObject.zOrder <- (bomb.gdObject.placementDepthBase + y) + GDInstruction.BOMB_DEPTH
            bomb.moveDXYZ(0, 0, (bomb.gdObject.zOrder - bomb.getZP()))
            this.state.updateDepth(bomb)
        ()
    
    member this.bombContact(player: GDGameLayer, allow: bool) : unit =
        let mutable jflow = 0
        let mutable key : string = JR.nn("IsOverlaping.") + JR.str(JR.d2i(float (this.numericVariable(player.gdObject, (JR.nn(JR.nn("__behavior.") + JR.nn(this.p(1))) + JR.nn(".Id"))))))
        this.collectScene(this.p(2), this.state.bombCandidates)
        let jarr96 = JR.toArray(this.state.bombCandidates)
        let mutable ji96 = 0
        while jflow = 0 && (ji96 < jarr96.Length) do
            let mutable bomb : GDGameLayer = (box (jarr96.[ji96]) :?> GDGameLayer)
            ji96 <- ji96 + 1
            if bomb.isDestroyed() then
                jflow <- 200096
            if jflow = 0 then
                let mutable touching : bool = GDInstruction.intersects(player, bomb)
                if allow then
                    if touching then
                        this.variables.set(bomb.gdObject, key, Boolean.valueOf(true))
                    jflow <- 200096
                if jflow = 0 then
                    if JR.equals(true, this.variables.get(bomb.gdObject, key)) then
                        let mutable distance : float = JMath.hypot(float (player.gdObject.CenterX() - bomb.gdObject.CenterX()), float (player.gdObject.CenterY() - bomb.gdObject.CenterY()))
                        if distance <= (float (GDInstruction.BOMB_CLEARANCE)) then
                            jflow <- 200096
                        if jflow = 0 then
                            this.variables.set(bomb.gdObject, key, Boolean.valueOf(false))
                    if jflow = 0 then
                        if touching then
                            this.state.topDown.separate(player, bomb)
            if jflow = 200096 then jflow <- 0
        if jflow = 100096 then jflow <- 0
    
    member this.calculateGridNeighbors() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(1), this.selection)
        let mutable neighbors : ArrayList = (new ArrayList())
        this.collect(this.p(2), neighbors)
        let jarr97 = JR.toArray(this.selection)
        let mutable ji97 = 0
        while jflow = 0 && (ji97 < jarr97.Length) do
            let mutable cell : GDGameLayer = (box (jarr97.[ji97]) :?> GDGameLayer)
            ji97 <- ji97 + 1
            if cell.isDestroyed() then
                jflow <- 200097
            if jflow = 0 then
                let mutable tile : GDObject = cell.gdObject
                let mutable centerX : int = tile.CenterX()
                let mutable centerY : int = tile.CenterY()
                let mutable count : int = 0
                let mutable row : int = -1
                while jflow = 0 && (row <= 1) do
                    let mutable column : int = -1
                    while jflow = 0 && (column <= 1) do
                        let mutable x : int = centerX + (column * tile.width)
                        let mutable y : int = centerY + (row * tile.width)
                        let jarr100 = JR.toArray(neighbors)
                        let mutable ji100 = 0
                        while jflow = 0 && (ji100 < jarr100.Length) do
                            let mutable neighbor : GDGameLayer = (box (jarr100.[ji100]) :?> GDGameLayer)
                            ji100 <- ji100 + 1
                            if ((JR.same(neighbor, cell))) || neighbor.isDestroyed() then
                                jflow <- 200100
                            if jflow = 0 then
                                if this.linkPoint(neighbor, ((float (x)) + (this.originX * (float (JMath.abs(neighbor.gdObject.scaleX))))), ((float (y)) + (this.originY * (float (JMath.abs(neighbor.gdObject.scaleY)))))) then
                                    count <- count + 1
                                    jflow <- 100100
                            if jflow = 200100 then jflow <- 0
                        if jflow = 100100 then jflow <- 0
                        if jflow = 200099 then jflow <- 0
                        if jflow = 0 then column <- column + 1
                    if jflow = 100099 then jflow <- 0
                    if jflow = 200098 then jflow <- 0
                    if jflow = 0 then row <- row + 1
                if jflow = 100098 then jflow <- 0
                if jflow = 0 then
                    this.variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, Integer.valueOf(count))
            if jflow = 200097 then jflow <- 0
        if jflow = 100097 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.linkHexagonalNeighbors(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(1), this.selection)
        if picked.Length = 1 then
            GDInstruction.restrictLinkSource(this.selection, picked.[0])
        let mutable neighbors : ArrayList = (new ArrayList())
        this.collect(this.p(2), neighbors)
        let mutable width : float = this.n(3)
        let mutable row : float = this.n(4) * 0.75
        let jarr101 = JR.toArray(this.selection)
        let mutable ji101 = 0
        while jflow = 0 && (ji101 < jarr101.Length) do
            let mutable source : GDGameLayer = (box (jarr101.[ji101]) :?> GDGameLayer)
            ji101 <- ji101 + 1
            if source.isDestroyed() then
                jflow <- 200101
            if jflow = 0 then
                let jarr102 = JR.toArray(neighbors)
                let mutable ji102 = 0
                while jflow = 0 && (ji102 < jarr102.Length) do
                    let mutable neighbor : GDGameLayer = (box (jarr102.[ji102]) :?> GDGameLayer)
                    ji102 <- ji102 + 1
                    if ((JR.same(neighbor, source))) || neighbor.isDestroyed() then
                        jflow <- 200102
                    if jflow = 0 then
                        let mutable x : float = (float (source.gdObject.X())) + (this.originX * (float (JMath.abs(neighbor.gdObject.scaleX))))
                        let mutable y : float = (float (source.gdObject.Y())) + (this.originY * (float (JMath.abs(neighbor.gdObject.scaleY))))
                        if ((((this.linkPoint(neighbor, (x + width), y) || this.linkPoint(neighbor, (x - width), y)) || this.linkPoint(neighbor, (x + (width / (2.0))), (y + row))) || this.linkPoint(neighbor, (x - (width / (2.0))), (y + row))) || this.linkPoint(neighbor, (x + (width / (2.0))), (y - row))) || this.linkPoint(neighbor, (x - (width / (2.0))), (y - row)) then
                            GDInstruction.link(source, neighbor)
                    if jflow = 200102 then jflow <- 0
                if jflow = 100102 then jflow <- 0
            if jflow = 200101 then jflow <- 0
        if jflow = 100101 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.linkPoint(neighbor: GDGameLayer, x: float, y: float) : bool =
        this.state.platforms.contains(neighbor, int (JMath.round(x)), int (JMath.round(y)))
    
    member this.canReach(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable result : GDInstanceSelection = this.state.picks(this.resultNode)
        ignore (result.reset())
        this.collectScene(this.p(1), this.selection)
        let jarr103 = JR.toArray(this.selection)
        let mutable ji103 = 0
        while ji103 < jarr103.Length do
            let mutable candidate : GDGameLayer = (box (jarr103.[ji103]) :?> GDGameLayer)
            ji103 <- ji103 + 1
            ignore (result.consider(candidate))
        this.collect(this.p(1), this.selection)
        let mutable remaining : IdentityHashMap = (new IdentityHashMap())
        let jarr104 = JR.toArray(this.selection)
        let mutable ji104 = 0
        while ji104 < jarr104.Length do
            let mutable candidate : GDGameLayer = (box (jarr104.[ji104]) :?> GDGameLayer)
            ji104 <- ji104 + 1
            if not (candidate.isDestroyed()) then
                ignore (remaining.put(candidate, true))
        let mutable queue : ArrayList = (new ArrayList())
        this.collect(this.p(2), queue)
        let mutable head : int = 0
        let mutable distance : int = 0
        let mutable found : bool = false
        while jflow = 0 && (head < queue.size()) do
            let mutable end_ : int = queue.size()
            while jflow = 0 && (head < end_) do
                let mutable source : GDGameLayer = (box (queue.get((let jt = head in head <- head + 1; jt))) :?> GDGameLayer)
                if source.isDestroyed() then
                    jflow <- 200106
                if jflow = 0 then
                    if distance = 0 then
                        this.variables.set(source.gdObject, "__linkTools.weightSum", Integer.valueOf(0))
                    let mutable links : BasicArrayList = source.linkedGDGameLayerList
                    let mutable i : int = 0
                    while jflow = 0 && (i < links.size()) do
                        let mutable adjacent : GDGameLayer = (box (links.get(i)) :?> GDGameLayer)
                        if (JR.same(((box (remaining.remove(adjacent)) :?> Boolean)), null)) then
                            jflow <- 200107
                        if jflow = 0 then
                            ignore (result.include_(adjacent))
                            this.variables.set(adjacent.gdObject, "__linkTools.weightSum", Integer.valueOf((distance + 1)))
                            ignore (queue.add(adjacent))
                            if not (found) then
                                this.pick(picked, adjacent)
                            found <- true
                        if jflow = 200107 then jflow <- 0
                        if jflow = 0 then i <- i + 1
                    if jflow = 100107 then jflow <- 0
                if jflow = 200106 then jflow <- 0
            if jflow = 100106 then jflow <- 0
            if jflow = 0 then
                distance <- distance + 1
            if jflow = 200105 then jflow <- 0
        if jflow = 100105 then jflow <- 0
        if jflow = 0 then
            jret <- this.inverted <> found
            jflow <- 1
        jret
    
    member this.withCollisionPair(output: int, moving: bool) : GDInstruction =
        this.resultNode <- output
        this.pairSelection <- true
        this.movingPair <- moving
        this
    
    member this.selectPhysicsPairs() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable matches : GDInstanceSelection = this.state.picks(this.resultNode)
        matches.reset()
        let mutable targets : ArrayList = (new ArrayList())
        this.collect(this.p(2), targets)
        let mutable started : bool = JString.equals(this.type_, "Physics2::CollisionStarted")
        let jarr108 = JR.toArray(this.selection)
        let mutable ji108 = 0
        while ji108 < jarr108.Length do
            let mutable layer : GDGameLayer = (box (jarr108.[ji108]) :?> GDGameLayer)
            ji108 <- ji108 + 1
            matches.consider(layer)
        if not (this.inverted) then
            let jarr109 = JR.toArray(targets)
            let mutable ji109 = 0
            while ji109 < jarr109.Length do
                let mutable target : GDGameLayer = (box (jarr109.[ji109]) :?> GDGameLayer)
                ji109 <- ji109 + 1
                matches.consider(target)
        let mutable found : bool = false
        let jarr110 = JR.toArray(this.selection)
        let mutable ji110 = 0
        while jflow = 0 && (ji110 < jarr110.Length) do
            let mutable layer : GDGameLayer = (box (jarr110.[ji110]) :?> GDGameLayer)
            ji110 <- ji110 + 1
            if layer.isDestroyed() then
                jflow <- 200110
            if jflow = 0 then
                let mutable hit : bool = false
                let jarr111 = JR.toArray(targets)
                let mutable ji111 = 0
                while ji111 < jarr111.Length do
                    let mutable target : GDGameLayer = (box (jarr111.[ji111]) :?> GDGameLayer)
                    ji111 <- ji111 + 1
                    if ((not (JR.same(layer, target))) && (not (target.isDestroyed()))) && this.state.physics().touching(layer, target, started) then
                        hit <- true
                        if not (this.inverted) then
                            matches.include_(target)
                if hit <> this.inverted then
                    matches.include_(layer)
                    found <- true
            if jflow = 200110 then jflow <- 0
        if jflow = 100110 then jflow <- 0
        if jflow = 0 then
            jret <- found
            jflow <- 1
        jret
    
    member this.selectPair() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable matches : GDInstanceSelection = this.state.picks(this.resultNode)
        matches.reset()
        let mutable targets : ArrayList = (new ArrayList())
        this.collect(this.p(1), targets)
        let jarr112 = JR.toArray(this.selection)
        let mutable ji112 = 0
        while ji112 < jarr112.Length do
            let mutable layer : GDGameLayer = (box (jarr112.[ji112]) :?> GDGameLayer)
            ji112 <- ji112 + 1
            matches.consider(layer)
        let jarr113 = JR.toArray(targets)
        let mutable ji113 = 0
        while ji113 < jarr113.Length do
            let mutable layer : GDGameLayer = (box (jarr113.[ji113]) :?> GDGameLayer)
            ji113 <- ji113 + 1
            matches.consider(layer)
        let mutable found : bool = false
        let jarr114 = JR.toArray(this.selection)
        let mutable ji114 = 0
        while jflow = 0 && (ji114 < jarr114.Length) do
            let mutable source : GDGameLayer = (box (jarr114.[ji114]) :?> GDGameLayer)
            ji114 <- ji114 + 1
            if source.isDestroyed() then
                jflow <- 200114
            if jflow = 0 then
                let mutable blocked : bool = false
                let jarr115 = JR.toArray(targets)
                let mutable ji115 = 0
                while jflow = 0 && (ji115 < jarr115.Length) do
                    let mutable target : GDGameLayer = (box (jarr115.[ji115]) :?> GDGameLayer)
                    ji115 <- ji115 + 1
                    if ((JR.same(source, target))) || target.isDestroyed() then
                        jflow <- 200115
                    if jflow = 0 then
                        let mutable a : GDObject = source.gdObject
                        let mutable b : GDObject = target.gdObject
                        let mutable x : float = (float (a.X())) - (a.boxOriginX * (float (JMath.abs(a.scaleX))))
                        let mutable y : float = (float (a.Y())) - (a.boxOriginY * (float (JMath.abs(a.scaleY))))
                        let mutable u : float = (float (b.X())) - (b.boxOriginX * (float (JMath.abs(b.scaleX))))
                        let mutable v : float = (float (b.Y())) - (b.boxOriginY * (float (JMath.abs(b.scaleY))))
                        if ((((x + (float (a.width))) <= u) || (x >= (u + (float (b.width))))) || ((y + (float (a.height))) <= v)) || (y >= (v + (float (b.height)))) then
                            jflow <- 200115
                        if jflow = 0 then
                            if this.inverted then
                                blocked <- true
                                jflow <- 100115
                            if jflow = 0 then
                                if this.movingPair then
                                    if ((this.pairFrame = this.state.frameIndex()) && (this.previousPairX = a.X())) && (this.previousPairY = a.Y()) then
                                        raise ((new JIllegalStateException((JR.nn("Collision loop did not move ") + JR.nn(a.name)))))
                                    this.pairFrame <- this.state.frameIndex()
                                    this.previousPairX <- a.X()
                                    this.previousPairY <- a.Y()
                                matches.include_(source)
                                matches.include_(target)
                                jret <- true
                                jflow <- 1
                    if jflow = 200115 then jflow <- 0
                if jflow = 100115 then jflow <- 0
                if jflow = 0 then
                    if this.inverted && (not (blocked)) then
                        matches.include_(source)
                        found <- true
            if jflow = 200114 then jflow <- 0
        if jflow = 100114 then jflow <- 0
        if jflow = 0 then
            jret <- found
            jflow <- 1
        jret
    
    member this.saveActionPair(source: GDGameLayer, target: GDGameLayer) : unit =
        this.collisionContext.[0] <- source
        this.collisionContext.[1] <- target
        this.pick(this.collisionContext, source)
        let mutable targetIndex : int = this.collisionActionOffset + this.collisionSlot
        if (this.collisionSlot >= 0) && (targetIndex < this.collisionContext.Length) then
            this.collisionContext.[targetIndex] <- target
    
    member this.filteredContact(source: GDGameLayer, target: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable a : GDObject = source.gdObject
        let mutable b : GDObject = target.gdObject
        if ((this.parameters.Length > 4) && ((int (a.Angle())) = 0)) && ((int (b.Angle())) = 0) then
            let mutable tolerance : int = (if JString.equals("yes", this.p(4)) then 1 else 0)
            jret <- ((((a.X() + a.width) >= (b.X() + tolerance)) && ((b.X() + b.width) >= (a.X() + tolerance))) && ((a.Y() + a.height) >= (b.Y() + tolerance))) && ((b.Y() + b.height) >= (a.Y() + tolerance))
            jflow <- 1
        if jflow = 0 then
            jret <- GDInstruction.intersects(source, target)
            jflow <- 1
        jret
    
    member this.collisionSelection(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable targets : ArrayList = (new ArrayList())
        this.collect(this.p(1), targets)
        let mutable filter : bool = JString.equals(this.type_, "CollisionNP")
        let mutable selection : GDInstanceSelection = this.state.picks(this.resultNode)
        if filter then
            selection.reset()
        let mutable matched : bool = false
        let jarr116 = JR.toArray(this.selection)
        let mutable ji116 = 0
        while jflow = 0 && (ji116 < jarr116.Length) do
            let mutable source : GDGameLayer = (box (jarr116.[ji116]) :?> GDGameLayer)
            ji116 <- ji116 + 1
            if source.isDestroyed() then
                jflow <- 200116
            if jflow = 0 then
                let mutable overlap : bool = false
                let jarr117 = JR.toArray(targets)
                let mutable ji117 = 0
                while jflow = 0 && (ji117 < jarr117.Length) do
                    let mutable target : GDGameLayer = (box (jarr117.[ji117]) :?> GDGameLayer)
                    ji117 <- ji117 + 1
                    if ((JR.same(source, target))) || target.isDestroyed() then
                        jflow <- 200117
                    if jflow = 0 then
                        overlap <- (if filter then this.filteredContact(source, target) else GDInstruction.intersects(source, target))
                        if overlap then
                            if ((filter && (not (matched))) && (not (this.inverted))) && (this.collisionActionOffset >= 0) then
                                this.saveActionPair(source, target)
                            jflow <- 100117
                    if jflow = 200117 then jflow <- 0
                if jflow = 100117 then jflow <- 0
                if jflow = 0 then
                    if filter then
                        selection.consider(source)
                        if this.inverted <> overlap then
                            if not (matched) then
                                this.pick(picked, source)
                                this.pick(this.createSource, source)
                            selection.include_(source)
                            matched <- true
                    elif overlap <> JString.equals(this.type_, "AllCollide") then
                        jret <- this.inverted
                        jflow <- 1
            if jflow = 200116 then jflow <- 0
        if jflow = 100116 then jflow <- 0
        if jflow = 0 then
            jret <- (if filter then matched else not (this.inverted))
            jflow <- 1
        jret
    
    member this.colliding(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable candidates : ArrayList = (new ArrayList())
        this.collect(this.p(1), candidates)
        if (this.iteratedCollisionTarget && (this.collisionSlot >= 0)) && (this.collisionSlot < picked.Length) then
            let mutable iteration : GDGameLayer = picked.[this.collisionSlot]
            if not (candidates.contains(iteration)) then
                jret <- this.inverted
                jflow <- 1
            if jflow = 0 then
                ignore (candidates.clear())
                ignore (candidates.add(iteration))
        if jflow = 0 then
            if this.targetCollision >= 0 then
                let mutable hits : GDInstanceSelection = this.state.picks(this.targetCollision)
                hits.reset()
                let mutable found : bool = false
                let jarr118 = JR.toArray(candidates)
                let mutable ji118 = 0
                while jflow = 0 && (ji118 < jarr118.Length) do
                    let mutable second : GDGameLayer = (box (jarr118.[ji118]) :?> GDGameLayer)
                    ji118 <- ji118 + 1
                    hits.consider(second)
                    if second.isDestroyed() then
                        jflow <- 200118
                    if jflow = 0 then
                        let mutable contact : bool = false
                        let jarr119 = JR.toArray(this.selection)
                        let mutable ji119 = 0
                        while jflow = 0 && (ji119 < jarr119.Length) do
                            let mutable first : GDGameLayer = (box (jarr119.[ji119]) :?> GDGameLayer)
                            ji119 <- ji119 + 1
                            if ((not (JR.same(first, second))) && (not (first.isDestroyed()))) && this.filteredContact(first, second) then
                                contact <- true
                                if this.collisionActionOffset >= 0 then
                                    this.saveActionPair(first, second)
                                else
                                    this.pick(this.collisionContext, first)
                                if (this.collisionSlot >= 0) && (this.collisionSlot < this.collisionContext.Length) then
                                    this.collisionContext.[this.collisionSlot] <- second
                                jflow <- 100119
                            if jflow = 200119 then jflow <- 0
                        if jflow = 100119 then jflow <- 0
                        if jflow = 0 then
                            if contact <> this.inverted then
                                hits.include_(second)
                                found <- true
                    if jflow = 200118 then jflow <- 0
                if jflow = 100118 then jflow <- 0
                if jflow = 0 then
                    jret <- found
                    jflow <- 1
            if jflow = 0 then
                let jarr120 = JR.toArray(this.selection)
                let mutable ji120 = 0
                while jflow = 0 && (ji120 < jarr120.Length) do
                    let mutable first : GDGameLayer = (box (jarr120.[ji120]) :?> GDGameLayer)
                    ji120 <- ji120 + 1
                    if first.isDestroyed() then
                        jflow <- 200120
                    if jflow = 0 then
                        let jarr121 = JR.toArray(candidates)
                        let mutable ji121 = 0
                        while jflow = 0 && (ji121 < jarr121.Length) do
                            let mutable second : GDGameLayer = (box (jarr121.[ji121]) :?> GDGameLayer)
                            ji121 <- ji121 + 1
                            if ((JR.same(first, second))) || second.isDestroyed() then
                                jflow <- 200121
                            if jflow = 0 then
                                if GDInstruction.intersects(first, second) then
                                    if this.inverted then
                                        jret <- false
                                        jflow <- 1
                                    if jflow = 0 then
                                        if this.collisionActionOffset >= 0 then
                                            this.saveActionPair(first, second)
                                        this.pick(picked, first)
                                        if (this.collisionSlot >= 0) && (this.collisionSlot < picked.Length) then
                                            picked.[this.collisionSlot] <- second
                                        jret <- true
                                        jflow <- 1
                            if jflow = 200121 then jflow <- 0
                        if jflow = 100121 then jflow <- 0
                    if jflow = 200120 then jflow <- 0
                if jflow = 100120 then jflow <- 0
                if jflow = 0 then
                    jret <- this.inverted
                    jflow <- 1
        jret
    
    member this.dragCamera() : unit =
        let mutable jflow = 0
        if (this.state.startedTouches() > 0) && (not (this.state.hasPointer(this.cameraPointer))) then
            this.cameraPointer <- this.state.startedId(0)
            this.previousPointerX <- this.state.touchCoordinate(this.cameraPointer, true)
            this.previousPointerY <- this.state.touchCoordinate(this.cameraPointer, false)
        if not (this.state.hasPointer(this.cameraPointer)) then
            this.cameraPointer <- -1
            jflow <- 1
        if jflow = 0 then
            let mutable name : string = this.s(2)
            let mutable direction : string = this.s(3)
            let mutable x : int = this.state.touchCoordinate(this.cameraPointer, true)
            let mutable y : int = this.state.touchCoordinate(this.cameraPointer, false)
            let mutable dx : int = (if JString.equals(direction, "vertical") then 0 else this.previousPointerX - x)
            let mutable dy : int = (if JString.equals(direction, "horizontal") then 0 else this.previousPointerY - y)
            this.previousPointerX <- x
            this.previousPointerY <- y
            if this.roomView then
                let mutable zoom : float = this.state.cameraZoom(name)
                this.state.centerWorldView(name, (this.state.cameraLeft(name) + int (JMath.round(((float (dx)) / zoom)))), (this.state.cameraTop(name) + int (JMath.round(((float (dy)) / zoom)))))
                jflow <- 1
            if jflow = 0 then
                this.setCameraOrigin(name, (this.state.cameraLeft(name) + dx), (this.state.cameraTop(name) + dy))
        ()
    
    member this.withDistanceTargets(output: int) : GDInstruction =
        this.distanceTargets <- true
        this.resultNode <- output
        this
    
    member this.selectDistanceTargets() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable result : GDInstanceSelection = this.state.picks(this.resultNode)
        ignore (result.reset())
        this.collect(this.p(1), this.selection)
        let mutable nearest : GDGameLayer = (box (this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))) :?> GDGameLayer)
        let mutable matched : bool = false
        this.selected <- 0
        while jflow = 0 && (this.selected < this.selection.size()) do
            let mutable target : GDGameLayer = (box (this.selection.get(this.selected)) :?> GDGameLayer)
            ignore (result.consider(target))
            if ((((JR.same(nearest, null))) || ((JR.same(nearest, target)))) || nearest.isDestroyed()) || target.isDestroyed() then
                jflow <- 200122
            if jflow = 0 then
                let mutable dx : float = float (target.gdObject.CenterX() - nearest.gdObject.CenterX())
                let mutable dy : float = float (target.gdObject.CenterY() - nearest.gdObject.CenterY())
                if this.inverted <> (JMath.hypot(dx, dy) < this.n(2)) then
                    ignore (result.include_(target))
                    matched <- true
            if jflow = 200122 then jflow <- 0
            if jflow = 0 then this.selected <- this.selected + 1
        if jflow = 100122 then jflow <- 0
        if jflow = 0 then
            jret <- matched
            jflow <- 1
        jret
    
    member this.withNearestNode(node: int) : GDInstruction =
        this.nearestNode <- node
        this
    
    member this.withObjectSlot(slot: int) : GDInstruction =
        this.objectSlot <- slot
        this
    
    member this.pick(picked: GDGameLayer[], layer: GDGameLayer) : unit =
        if (this.objectSlot >= 0) && (this.objectSlot < picked.Length) then
            picked.[this.objectSlot] <- layer
    
    member this.objects(name: string, index: int, picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable sceneIndex : bool = ((index >= 0) && JString.equals(name, this.pointerSelection)) && (not (JString.isEmpty(name)))
        if (box (this.arguments.get(name)) :? GDGameLayer) then
            ignore (this.selection.add((box (this.arguments.get(name)) :?> GDGameLayer)))
        elif sceneIndex then
            this.collectScene(name, this.selection)
        else
            this.collect(name, this.selection)
        if (((((((((JString.equals(this.type_, "VarObjet") && JString.contains(this.p(3), ".Variable(")) && (not (JString.startsWith(this.p(3), (JR.nn(name) + JR.nn(".")))))) || this.platformCollisionSelection) || JString.equals(this.type_, "Raycast")) || JString.equals(this.type_, "RaycastToPosition")) || JString.equals(this.type_, "CollisionPoint")) || JString.equals(this.type_, "PickRandomInstance")) || JString.equals(this.type_, "AjoutHasard")) || JString.startsWith(this.type_, "ObjectStack::Contains")) || JString.equals(this.type_, "ObjectStack::HasOnTop") then
            ()
        elif (this.objectSlot >= 0) && (this.objectSlot < picked.Length) then
            let mutable layer : GDGameLayer = picked.[this.objectSlot]
            if (((not (JR.same(layer, null))) && (this.instanceFilters.Length > 0)) && JString.equals(name, layer.gdObject.name)) && (not (this.selection.contains(layer))) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                if (not (JR.same(layer, null))) && (JString.equals(name, layer.gdObject.name) || this.selection.contains(layer)) then
                    this.selection.clear()
                    ignore (this.selection.add(layer))
        else
            let jarr123 = picked
            let mutable ji123 = 0
            while jflow = 0 && (ji123 < jarr123.Length) do
                let mutable layer : GDGameLayer = jarr123.[ji123]
                ji123 <- ji123 + 1
                if (((not (JR.same(layer, null))) && (this.instanceFilters.Length > 0)) && JString.equals(name, layer.gdObject.name)) && (not (this.selection.contains(layer))) then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    if (not (JR.same(layer, null))) && (JString.equals(name, layer.gdObject.name) || this.selection.contains(layer)) then
                        this.selection.clear()
                        ignore (this.selection.add(layer))
                        jflow <- 100123
                if jflow = 200123 then jflow <- 0
            if jflow = 100123 then jflow <- 0
        if jflow = 0 then
            if (this.createdOrbitTarget && (index < 0)) && (this.selection.size() > 1) then
                this.selection.subList(0, (this.selection.size() - 1)).clear()
            if index >= 0 then
                if index >= this.selection.size() then
                    this.selection.clear()
                else
                    let mutable layer : GDGameLayer = (box (this.selection.get(index)) :?> GDGameLayer)
                    this.selection.clear()
                    if (not (sceneIndex)) || this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY()) then
                        ignore (this.selection.add(layer))
                        if sceneIndex then
                            let jarr124 = this.instanceFilters
                            let mutable ji124 = 0
                            while ji124 < jarr124.Length do
                                let mutable node : int = jarr124.[ji124]
                                ji124 <- ji124 + 1
                                this.state.picks(node).restrict(this.selection)
            if this.behaviorAction then
                let mutable action : GDExtensionExpression = (box (this.behaviorExpressions.get(this.type_)) :?> GDExtensionExpression)
                let mutable i : int = 0
                while i < this.selection.size() do
                    this.selected <- i
                    action.applyTo(this, (box (this.selection.get(i)) :?> GDGameLayer), this.healthDefaults)
                    i <- i + 1
                jret <- true
                jflow <- 1
            if jflow = 0 then
                if this.pairSelection then
                    jret <- this.selectPair()
                    jflow <- 1
                if jflow = 0 then
                    if (this.resultNode >= 0) && (JString.equals(this.type_, "Physics2::Collision") || JString.equals(this.type_, "Physics2::CollisionStarted")) then
                        jret <- this.selectPhysicsPairs()
                        jflow <- 1
                    if jflow = 0 then
                        if (JString.equals(this.type_, "NoneCollide") || JString.equals(this.type_, "AllCollide")) || (JString.equals(this.type_, "CollisionNP") && (this.resultNode >= 0)) then
                            jret <- this.collisionSelection(picked)
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equals(this.type_, "CollisionNP") then
                                jret <- this.colliding(picked)
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals(this.type_, "RaycastToPosition") || JString.equals(this.type_, "Raycast") then
                                    if this.resultNode >= 0 then
                                        this.state.picks(this.resultNode).reset()
                                    jret <- this.raycast(picked)
                                    jflow <- 1
                                if jflow = 0 then
                                    if (((this.resultNode >= 0) || JString.equals(this.type_, "PickRandomInstance")) || JString.equals(this.type_, "AjoutHasard")) || JString.equals(this.type_, "EstTourne") then
                                        let mutable matches : GDInstanceSelection = this.state.picks(this.resultNode)
                                        matches.reset()
                                        if JString.equals(this.type_, "PickRandomInstance") || JString.equals(this.type_, "AjoutHasard") then
                                            let mutable chosen : bool = matches.choose(this.selection, this.state.instanceRandom)
                                            if chosen && (not (this.inverted)) then
                                                matches.restrict(this.selection)
                                                this.pick(picked, (box (this.selection.get(0)) :?> GDGameLayer))
                                            jret <- this.inverted <> chosen
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals(this.type_, "EstTourne") then
                                                let mutable targets : ArrayList = (new ArrayList())
                                                this.collect(this.p(1), targets)
                                                jret <- matches.facing(this.selection, targets, this.n(2), this.inverted)
                                                jflow <- 1
                                            if jflow = 0 then
                                                let mutable found : bool = false
                                                this.selected <- 0
                                                while this.selected < this.selection.size() do
                                                    let mutable layer : GDGameLayer = (box (this.selection.get(this.selected)) :?> GDGameLayer)
                                                    matches.consider(layer)
                                                    if (not (layer.isDestroyed())) && (this.inverted <> this.test(layer)) then
                                                        matches.include_(layer)
                                                        if not (found) then
                                                            if JString.equals("CollisionPoint", this.type_) then
                                                                this.pick(picked, layer)
                                                            this.pick(this.createSource, layer)
                                                        found <- true
                                                    this.selected <- this.selected + 1
                                                jret <- found
                                                jflow <- 1
                                    if jflow = 0 then
                                        if JString.equals(this.type_, "PickNearest") then
                                            ignore (this.state.nearestByNode.remove(Integer.valueOf(this.nearestNode)))
                                            if this.selection.isEmpty() then
                                                jret <- false
                                                jflow <- 1
                                            if jflow = 0 then
                                                let mutable x : float = this.n(1)
                                                let mutable y : float = this.n(2)
                                                let mutable nearest : GDGameLayer = (box (this.selection.get(0)) :?> GDGameLayer)
                                                let mutable best : float = JMath.hypot(((float (nearest.gdObject.CenterX())) - x), ((float (nearest.gdObject.CenterY())) - y))
                                                let jarr127 = JR.toArray(this.selection)
                                                let mutable ji127 = 0
                                                while ji127 < jarr127.Length do
                                                    let mutable candidate : GDGameLayer = (box (jarr127.[ji127]) :?> GDGameLayer)
                                                    ji127 <- ji127 + 1
                                                    let mutable distance : float = JMath.hypot(((float (candidate.gdObject.CenterX())) - x), ((float (candidate.gdObject.CenterY())) - y))
                                                    if (if this.inverted then distance > best else distance < best) then
                                                        nearest <- candidate
                                                        best <- distance
                                                this.pick(picked, nearest)
                                                if this.nearestNode >= 0 then
                                                    ignore (this.state.nearestByNode.put(Integer.valueOf(this.nearestNode), nearest))
                                                jret <- true
                                                jflow <- 1
                                        if jflow = 0 then
                                            if (this.nearestNode >= 0) && this.selection.contains((box (this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))) :?> GDGameLayer)) then
                                                this.selection.clear()
                                                ignore (this.selection.add((box (this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))) :?> GDGameLayer)))
                                            if JString.equals(this.type_, "PickedInstancesCount") then
                                                jret <- this.inverted <> this.matches(float (this.pickedCount(name, this.selection)), 1)
                                                jflow <- 1
                                            if jflow = 0 then
                                                let mutable action : bool = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((JString.startsWith(this.type_, "LevelSelector::LevelSelector::") && (not (JString.endsWith(this.type_, "::IsAnyLevelChosen")))) || (not (JR.same(this.orbitDefaults, GDInstruction.NO_ORBIT)))) || JString.equals(this.type_, "ObjectStack::ObjectStack::AddOnTop")) || JString.equals(this.type_, "ObjectStack::ObjectStack::Remove")) || JString.equals(this.type_, "ObjectStack::ObjectStack::Clear")) || JString.startsWith(this.type_, "Recolorizer::")) || JString.equals(this.type_, "PlayingCard::PlayingCard::SetCardId")) || JString.equals(this.type_, "GamepadTester::GamepadTester::SetPlayerId")) || JString.equals(this.type_, "CancellableDraggable::CancellableDraggable::CancelLastDragging")) || JString.equals(this.type_, "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) || JString.equals(this.type_, "Sticker::Sticker::Unstick")) || JString.equals(this.type_, "ObjectStack::ObjectStack::MoveInto")) || JString.equals(this.type_, "ObjectStack::ObjectStack::Shuffle")) || JString.equals(this.type_, "ThreeDFlip::ThreeDFlip::Flip")) || JString.equals(this.type_, "Territory::Territory::Initialize")) || JString.equals(this.type_, "PathPainter::PathPainter::Abort")) || JString.equals(this.type_, "PathPainter::PathPainter::Reset")) || JString.equals(this.type_, "PathPainter::PathPainter::DrawPathOnField")) || JString.equals(this.type_, "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) || (JString.startsWith(this.type_, "Turret::Turret::") && (not (JString.equals(this.type_, "Turret::Turret::IsMoving"))))) || JString.equals(this.type_, "ThreeDFlip::ThreeDFlip::FlipToSecond")) || (JString.startsWith(this.type_, "Flash::Flash") && (not (JString.endsWith(this.type_, "::IsFlashing"))))) || JString.equals(this.type_, "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) || JString.startsWith(this.type_, "VideoAction::")) || JString.equals(this.type_, "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) || JString.equals(this.type_, "ObjectSpawner::ObjectSpawner::SpawnObject")) || (((JString.startsWith(this.type_, "MarchingSquares::MarchingSquaresBehavior::") && (not (JString.endsWith(this.type_, "::ContainsPoint")))) && (not (JString.endsWith(this.type_, "::CheckFieldValue")))) && (not (JString.endsWith(this.type_, "::CheckFillOutside"))))) || JString.startsWith(this.type_, "PrimitiveDrawing::")) || (JString.startsWith(this.type_, "Physics2::Add") && JString.contains(this.type_, "Joint"))) || JString.equals(this.type_, "Physics2::SetFixedRotation")) || JString.equals(this.type_, "Physics2::SetDynamic")) || JString.equals(this.type_, "Physics2::ApplyImpulse")) || JString.equals(this.type_, "Physics2::ApplyForceTowardPosition")) || JString.equals(this.type_, "Physics2::SetStatic")) || JString.equals(this.type_, "Physics2::LinearVelocityX")) || JString.equals(this.type_, "Physics2::LinearVelocityY")) || JString.equals(this.type_, "Physics2::LinearVelocityAngle")) || JString.equals(this.type_, "Physics2::LinearDamping")) || JString.equals(this.type_, "Physics2::ApplyForce")) || JString.equals(this.type_, "Physics2::ApplyImpulseTowardPosition")) || JString.equals(this.type_, "Physics2::ApplyPolarImpulse")) || JString.equals(this.type_, "Physics2::ApplyPolarForce")) || JString.equals(this.type_, "Physics2::ApplyTorque")) || JString.equals(this.type_, "ModVarObjet")) || JString.equals(this.type_, "OpacityCapability::OpacityBehavior::SetValue")) || JString.equals(this.type_, "Player::PlayerBehavior::PutBomb")) || JString.equals(this.type_, "Player::PlayerBehavior::AllowToWalkOnBomb")) || JString.equals(this.type_, "Player::PlayerBehavior::SeparateFromBomb")) || JString.equals(this.type_, "PauseObjectTimer")) || JString.equals(this.type_, "UnPauseObjectTimer")) || JString.equals(this.type_, "RemoveObjectTimer")) || JString.equals(this.type_, "Delete")) || JString.equals(this.type_, "ResetObjectTimer")) || JString.equals(this.type_, "SetNumberObjectVariable")) || JString.equals(this.type_, "Tween::TweenBehavior::AddObjectPositionTween2")) || JString.equals(this.type_, "Tween::TweenBehavior::AddObjectOpacityTween2")) || JString.equals(this.type_, "Tween::AddObjectOpacityTween")) || JString.equals(this.type_, "Tween::AddObjectScaleTween")) || JString.equals(this.type_, "Tween::AddObjectAngleTween")) || JString.equals(this.type_, "Tween::AddObjectPositionTween")) || JString.equals(this.type_, "Tween::AddObjectPositionXTween")) || JString.equals(this.type_, "Tween::AddObjectPositionYTween")) || JString.equals(this.type_, "Tween::TweenBehavior::AddObjectPositionXTween2")) || JString.equals(this.type_, "Tween::TweenBehavior::AddObjectPositionYTween2")) || JString.equals(this.type_, "Tween::TweenBehavior::AddObjectScaleTween2")) || JString.equals(this.type_, "SetCenter")) || JString.equals(this.type_, "SetCenterX")) || JString.equals(this.type_, "SetCenterY")) || JString.equals(this.type_, "FlippableCapability::FlippableBehavior::FlipY")) || JString.equals(this.type_, "FlippableCapability::FlippableBehavior::FlipX")) || JString.equals(this.type_, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) || JString.equals(this.type_, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) || JString.equals(this.type_, "ActivateBehavior")) || JString.startsWith(this.type_, "TopDownMovementBehavior::Simulate")) || JString.equals(this.type_, "AdvancedJump::HorizontalDash::SimulateDashKey")) || JString.equals(this.type_, "AdvancedJump::DiveDash::SimulateDiveKey")) || JString.startsWith(this.type_, "HedgehogPlatformer::HedgehogCharacter::Simulate")) || JString.equals(this.type_, "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) || JString.equals(this.type_, "PlatformBehavior::SimulateLeftKey")) || JString.equals(this.type_, "PlatformBehavior::SimulateRightKey")) || JString.equals(this.type_, "PlatformBehavior::SimulateJumpKey")) || JString.equals(this.type_, "PlatformBehavior::SimulateUpKey")) || JString.equals(this.type_, "PlatformBehavior::SimulateDownKey")) || JString.equals(this.type_, "PlatformBehavior::SimulateLadderKey")) || JString.equals(this.type_, "TextContainerCapability::TextContainerBehavior::SetValue")) || JString.equals(this.type_, "TextInput::TextInputObject::SetText")) || JString.equals(this.type_, "TextInput::TextInputObject::Focus")) || JString.equals(this.type_, "TextObject::String")) || JString.equals(this.type_, "EnableEffect")) || JString.equals(this.type_, "SetEffectStringParameter")) || JString.equals(this.type_, "SetEffectDoubleParameter")) || JString.equals(this.type_, "SnapToGrid::SnapObjectToVirtualGrid")) || JString.equals(this.type_, "SetStringObjectVariable")) || JString.equals(this.type_, "SetBooleanObjectVariable")) || JString.equals(this.type_, "SetObjectVariableAsBoolean")) || JString.equals(this.type_, "Sticker::Sticker::Stick")) || JString.equals(this.type_, "ToggleObjectVariableAsBoolean")) || JString.equals(this.type_, "PushStringToObjectVariable")) || JString.equals(this.type_, "PushNumberToObjectVariable")) || JString.equals(this.type_, "ObjectVariableRemoveAt")) || JString.equals(this.type_, "PlatformBehavior::SetCanJump")) || JString.equals(this.type_, "PlatformBehavior::JumpSpeed")) || JString.equals(this.type_, "PlatformBehavior::SimulateControl")) || JString.equals(this.type_, "PlatformBehavior::JumpSustainTime")) || JString.equals(this.type_, "PlatformBehavior::Gravity")) || JString.equals(this.type_, "PlatformBehavior::MaxFallingSpeed")) || JString.equals(this.type_, "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) || JString.equals(this.type_, "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) || JString.equals(this.type_, "SetX")) || JString.equals(this.type_, "SetY")) || JString.equals(this.type_, "Show")) || JString.equals(this.type_, "Hide")) || JString.equals(this.type_, "BehaviorRemapper::RemapForPlatformer::SetCustom")) || JString.equals(this.type_, "PauseAnimation")) || JString.equals(this.type_, "PlayAnimation")) || JString.equals(this.type_, "AnimatableCapability::AnimatableBehavior::PauseAnimation")) || JString.equals(this.type_, "AnimatableCapability::AnimatableBehavior::PlayAnimation")) || JString.equals(this.type_, "BBText::SetWrappingWidth")) || JString.equals(this.type_, "BBText::SetColor")) || JString.equals(this.type_, "TextObject::Text::SetFontSize")) || JString.equals(this.type_, "TextObject::Scale")) || JString.equals(this.type_, "TextObject::WrappingWidth")) || JString.equals(this.type_, "ResourceBar::ResourceBar::SetValue")) || JString.equals(this.type_, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) || JString.equals(this.type_, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) || JString.equals(this.type_, "Tween::StopTween")) || JString.equals(this.type_, "Tween::TweenBehavior::AddObjectVariableTween3")) || JString.equals(this.type_, "Tween::TweenBehavior::AddObjectOpacityTween3")) || (JString.startsWith(this.type_, "AbilityBar::AbilityBar::") && (not (JString.endsWith(this.type_, "::WasTriggered"))))) || JString.equals(this.type_, "ScoreCounter::ScoreCounter::SetScore")) || JString.equals(this.type_, "PanelSpriteButton::PanelSpriteButton::SetLabelText")) || JString.equals(this.type_, "PanelSpriteButton::PanelSpriteButton::SetOpacity")) || JString.equals(this.type_, "PanelSpriteButton::PanelSpriteButton::Activate")) || JString.equals(this.type_, "TopDownMovementBehavior::MaxSpeed")) || JString.equals(this.type_, "TopDownMovementBehavior::Deceleration")) || JString.startsWith(this.type_, "TileMap::Set")) || JString.equals(this.type_, "TopDownMovementBehavior::IgnoreDefaultControls")) || JString.equals(this.type_, "ChangeLayer")) || JString.equals(this.type_, "ChangeScaleWidth")) || JString.equals(this.type_, "ChangeScaleHeight")) || JString.equals(this.type_, "SetXY")) || JString.equals(this.type_, "MettreXY")) || JString.equals(this.type_, "MettreX")) || JString.equals(this.type_, "MettreY")) || JString.equals(this.type_, "Health::Health::Hit")) || JString.equals(this.type_, "Health::Health::SetHealth")) || JString.equals(this.type_, "MagneticEffect::MagneticEffect::Attraction")) || JString.equals(this.type_, "MagneticEffect::MagneticEffect::StopAttraction")) || (JString.startsWith(this.type_, "RectangleMovement::RectangleMovement::") && (not (JString.contains(this.type_, "::Is"))))) || JString.equals(this.type_, "CurvedMovement::SpeedPathMovement::SetPath")) || JString.equals(this.type_, "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) || JString.equals(this.type_, "CurvedMovement::SpeedPathMovement::AccelarateAt")) || JString.equals(this.type_, "AddForceVers")) || JString.equals(this.type_, "AddForceTowardObject")) || JString.equals(this.type_, "PutAroundPosition")) || JString.equals(this.type_, "PutAroundObject")) || JString.equals(this.type_, "AddForceAL")) || JString.equals(this.type_, "AddForceXY")) || JString.equals(this.type_, "ChangeScale")) || JString.equals(this.type_, "ChangePlan")) || JString.equals(this.type_, "SetZOrder")) || JString.equals(this.type_, "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) || JString.equals(this.type_, "SpineObject::SpineObject::SetAnimation")) || JString.equals(this.type_, "ChangeAnimationSpeedScale")) || JString.equals(this.type_, "PlatformBehavior::MaxSpeed")) || JString.equals(this.type_, "FlipX")) || JString.equals(this.type_, "AnimatableCapability::AnimatableBehavior::SetName")) || JString.startsWith(this.type_, "Bounce::Bounce::BounceOff")) || JString.equals(this.type_, "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) || JString.equals(this.type_, "DraggablePhysics::DraggablePhysics::SetMaxForce")) || JString.equals(this.type_, "DraggablePhysics::DraggablePhysics::SetMouseButton")) || JString.equals(this.type_, "DraggablePhysics::DraggablePhysics::SetFrequency")) || JString.equals(this.type_, "DraggablePhysics::DraggablePhysics::SetDamping")) || JString.equals(this.type_, "DraggablePhysics::DraggablePhysics::ReleaseDrag")) || JString.equals(this.type_, "PanelSpriteSlider::PanelSpriteSlider::SetValue")) || JString.equals(this.type_, "PanelSpriteSlider::PanelSpriteSlider::Activate")) || JString.equals(this.type_, "ScalableCapability::ScalableBehavior::SetX")) || JString.equals(this.type_, "ScalableCapability::ScalableBehavior::SetY")) || JString.equals(this.type_, "ResizableCapability::ResizableBehavior::SetWidth")) || JString.equals(this.type_, "ResizableCapability::ResizableBehavior::SetHeight")) || JString.equals(this.type_, "FaceForward::FaceForward::SetRotationSpeed")) || JString.equals(this.type_, "Checkbox::Checkbox::SetChecked")) || JString.equals(this.type_, "DraggableSliderControl::DraggableSliderControl::SetValue")) || JString.equals(this.type_, "DraggableSliderControl::DraggableSliderControl::SetValueMax")) || JString.equals(this.type_, "BitmapText::SetTint")) || JString.equals(this.type_, "BitmapText::BitmapTextObject::SetText")) || JString.equals(this.type_, "BitmapText::BitmapTextObject::SetOpacity")) || JString.equals(this.type_, "ScalableCapability::ScalableBehavior::SetValue")) || JString.equals(this.type_, "ChangeColor")) || JString.equals(this.type_, "Opacity")) || JString.equals(this.type_, "Rotate")) || JString.equals(this.type_, "RotateTowardPosition")) || JString.equals(this.type_, "TourneVersPos")) || JString.equals(this.type_, "TourneVers")) || JString.equals(this.type_, "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) || JString.equals(this.type_, "RotateTowardAngle")) || JString.equals(this.type_, "TiledUnitsBar::TiledUnitsBar::SetValue")) || JString.equals(this.type_, "TiledSpriteObject::Width")) || JString.equals(this.type_, "TiledSpriteObject::SetOpacity")) || JString.equals(this.type_, "TiledSpriteObject::XOffset")) || JString.equals(this.type_, "TiledSpriteObject::YOffset")) || JString.equals(this.type_, "SeparateFromObjects")) || JString.equals(this.type_, "AddForceTowardPosition")) || JString.equals(this.type_, "PathfindingBehavior::MaxSpeed")) || JString.equals(this.type_, "PathfindingBehavior::SetDestination")) || JString.equals(this.type_, "NavMeshPathfinding::MoveTo")) || JString.equals(this.type_, "CharacterMovement::ChooseAnimationDirection")) || JString.equals(this.type_, "DrawPathfinding::DrawPathfinding::DrawPathfinding")) || JString.equals(this.type_, "SetAngle")) || JString.equals(this.type_, "ChangeDirection")) || JString.equals(this.type_, "Arreter")) || JString.equals(this.type_, "ClearForces")) || JString.equals(this.type_, "ChangeSprite")) || JString.equals(this.type_, "ChangeAnimation")) || JString.equals(this.type_, "SetAnimationName")) || JString.equals(this.type_, "AnimatableCapability::AnimatableBehavior::SetIndex")
                                                let mutable end_ : int = this.selection.size()
                                                this.selected <- 0
                                                while jflow = 0 && (this.selected < end_) do
                                                    let mutable layer : GDGameLayer = (box (this.selection.get(this.selected)) :?> GDGameLayer)
                                                    if action then
                                                        if (not (JString.isEmpty(this.buttonFilter))) && (this.buttonInverted = this.buttonMatches(layer, this.buttonFilter)) then
                                                            jflow <- 200128
                                                        if jflow = 0 then
                                                            if (this.matchesNumbers(layer.gdObject) && this.matchesStrings(layer.gdObject)) && this.matchesCaptions(layer) then
                                                                this.change(layer)
                                                    elif this.pointerFilter && (not (this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY()))) then
                                                        jflow <- 200128
                                                    elif this.inverted <> this.test(layer) then
                                                        this.pick(picked, layer)
                                                        jret <- true
                                                        jflow <- 1
                                                    if jflow = 200128 then jflow <- 0
                                                    if jflow = 0 then this.selected <- this.selected + 1
                                                if jflow = 100128 then jflow <- 0
                                                if jflow = 0 then
                                                    jret <- action
                                                    jflow <- 1
        jret
    
    member this.test(layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.equals("GamepadTester::GamepadTester::PlayerId", this.type_) then
            jret <- (layer.gamepadTester.Length > 0) && this.matches(float (layer.gamepadTester.[0].player), 1)
            jflow <- 1
        if jflow = 0 then
            if JString.equals("ResizableCapability::ResizableBehavior::Width", this.type_) then
                jret <- this.matches(float ((if (JR.same(layer.strokeSurface, GDStrokeSurface.EMPTY)) then layer.gdObject.width else layer.strokeSurface.width())), 2)
                jflow <- 1
            if jflow = 0 then
                if JString.equals("ResizableCapability::ResizableBehavior::Height", this.type_) then
                    jret <- this.matches(float ((if (JR.same(layer.strokeSurface, GDStrokeSurface.EMPTY)) then layer.gdObject.height else layer.strokeSurface.height())), 2)
                    jflow <- 1
                if jflow = 0 then
                    if JString.startsWith(this.type_, "PathPainter::PathPainter::") then
                        if not (this.state.fieldPaths.containsKey(layer)) then
                            jret <- false
                            jflow <- 1
                        if jflow = 0 then
                            let mutable path : GDFieldPath = (box (this.state.fieldPaths.get(layer)) :?> GDFieldPath)
                            let mutable x : float = this.number("CursorX()")
                            let mutable y : float = this.number("CursorY()")
                            if path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y) then
                                path.display(layer, x, y)
                            if JString.endsWith(this.type_, "::HasIntersectionWithBall") then
                                let mutable fields : ArrayList = (new ArrayList())
                                this.collect(this.p(2), fields)
                                let jarr129 = JR.toArray(fields)
                                let mutable ji129 = 0
                                while jflow = 0 && (ji129 < jarr129.Length) do
                                    let mutable field : GDGameLayer = (box (jarr129.[ji129]) :?> GDGameLayer)
                                    ji129 <- ji129 + 1
                                    if (not (field.isDestroyed())) && path.intersects(field.field, x, y) then
                                        jret <- true
                                        jflow <- 1
                                    if jflow = 200129 then jflow <- 0
                                if jflow = 100129 then jflow <- 0
                                if jflow = 0 then
                                    jret <- false
                                    jflow <- 1
                            if jflow = 0 then
                                jret <- path.condition(this.type_)
                                jflow <- 1
                    if jflow = 0 then
                        let mutable anyType : GDObject = layer.gdObject
                        if JString.startsWith(this.type_, "PlayingCard::PlayingCard::Check") then
                            jret <- this.checkCard(layer, this.type_, this.p(1), this.p(2))
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equals("ObjectStack::ObjectStack::CheckHeight", this.type_) then
                                jret <- (float (this.state.stack(layer).size())) = this.n(2)
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", this.type_) then
                                    jret <- layer.field.contains(this.n(2), this.n(3))
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equals("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", this.type_) then
                                        jret <- layer.field.valueAt(this.n(2), this.n(3)) > this.n(4)
                                        jflow <- 1
                                    if jflow = 0 then
                                        if JString.equals("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", this.type_) then
                                            jret <- layer.field.fillOutside() = this.copySetting(2)
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals("ToggleSwitch::ToggleSwitch::IsChecked", this.type_) then
                                                jret <- layer.control().checked_()
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", this.type_) then
                                                    jret <- this.state.justSwitched(layer, this.state.checked_(layer))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.equals("PanelSpriteButton::PanelSpriteButton::IsActivated", this.type_) then
                                                        jret <- this.state.enabled(layer, "ButtonFSM")
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if (JString.startsWith(this.type_, "ButtonStates::ButtonFSM::") || JString.startsWith(this.type_, "PanelSpriteButton::PanelSpriteButton::")) && ((((JString.endsWith(this.type_, "::IsIdle") || JString.endsWith(this.type_, "::IsClicked")) || JString.endsWith(this.type_, "::IsPressed")) || JString.endsWith(this.type_, "::IsPressedOutside")) || JString.endsWith(this.type_, "::IsHovered")) then
                                                            let mutable buttonBehavior : string = (if JString.startsWith(this.type_, "PanelSpriteButton::") then "ButtonFSM" else this.p(1))
                                                            jret <- this.state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type_)
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if JString.equals(this.type_, "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned") then
                                                                jret <- this.state.spawner(layer).spawned
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                if JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", this.type_) then
                                                                    jret <- this.state.checked_(layer)
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    if JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", this.type_) then
                                                                        jret <- this.state.justSwitched(layer, true)
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        if JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", this.type_) then
                                                                            jret <- this.state.justSwitched(layer, false)
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            if JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", this.type_) then
                                                                                jret <- layer.isVisible() && this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
                                                                                jflow <- 1
                                                                            if jflow = 0 then
                                                                                if JString.equals("DraggablePhysics::DraggablePhysics::IsBeingDragged", this.type_) then
                                                                                    jret <- this.state.physics().dragging(layer)
                                                                                    jflow <- 1
                                                                                if jflow = 0 then
                                                                                    if JString.equals("MultitouchJoystick::MultitouchJoystick::IsPressed", this.type_) || JString.equals("MultitouchJoystick::MultitouchButton::IsPressed", this.type_) then
                                                                                        jret <- this.state.pressing(layer)
                                                                                        jflow <- 1
                                                                                    if jflow = 0 then
                                                                                        if JString.equals("MultitouchJoystick::MultitouchButton::IsReleased", this.type_) then
                                                                                            jret <- this.state.clicked(layer)
                                                                                            jflow <- 1
                                                                                        if jflow = 0 then
                                                                                            if JString.equals("ObjectStack::ObjectStack::Height", this.type_) then
                                                                                                jret <- this.matches(float (this.state.stack(layer).size()), 2)
                                                                                                jflow <- 1
                                                                                            if jflow = 0 then
                                                                                                if JString.equals("ObjectStack::ObjectStack::IsEmpty", this.type_) then
                                                                                                    jret <- this.state.stack(layer).isEmpty()
                                                                                                    jflow <- 1
                                                                                                if jflow = 0 then
                                                                                                    if ((JString.equals("ObjectStack::Contains", this.type_) || JString.equals("ObjectStack::ContainsAt", this.type_)) || JString.equals("ObjectStack::HasOnTop", this.type_)) || JString.equals("ObjectStack::ContainsBetween", this.type_) then
                                                                                                        let mutable owners : ArrayList = (new ArrayList())
                                                                                                        this.collect(this.p(1), owners)
                                                                                                        let jarr130 = this.context
                                                                                                        let mutable ji130 = 0
                                                                                                        while jflow = 0 && (ji130 < jarr130.Length) do
                                                                                                            let mutable candidate : GDGameLayer = jarr130.[ji130]
                                                                                                            ji130 <- ji130 + 1
                                                                                                            if (not (JR.same(candidate, null))) && owners.contains(candidate) then
                                                                                                                ignore (owners.clear())
                                                                                                                ignore (owners.add(candidate))
                                                                                                                jflow <- 100130
                                                                                                            if jflow = 200130 then jflow <- 0
                                                                                                        if jflow = 100130 then jflow <- 0
                                                                                                        if jflow = 0 then
                                                                                                            let mutable interval : bool = JString.equals(this.type_, "ObjectStack::ContainsBetween")
                                                                                                            let mutable at : bool = JString.equals(this.type_, "ObjectStack::ContainsAt")
                                                                                                            let mutable low : int = (if interval || at then JR.d2i(float (this.n(4))) else 0)
                                                                                                            let mutable high : int = (if interval then JR.d2i(float (this.n(5))) else (if at then low else Integer.MAX_VALUE))
                                                                                                            let jarr131 = JR.toArray(owners)
                                                                                                            let mutable ji131 = 0
                                                                                                            while jflow = 0 && (ji131 < jarr131.Length) do
                                                                                                                let mutable owner : GDGameLayer = (box (jarr131.[ji131]) :?> GDGameLayer)
                                                                                                                ji131 <- ji131 + 1
                                                                                                                let mutable stack : ArrayList = this.state.stack(owner)
                                                                                                                let mutable position : int = stack.indexOf(layer)
                                                                                                                if position < 0 then
                                                                                                                    jflow <- 200131
                                                                                                                if jflow = 0 then
                                                                                                                    if JString.equals(this.type_, "ObjectStack::HasOnTop") then
                                                                                                                        if position = (stack.size() - 1) then
                                                                                                                            jret <- true
                                                                                                                            jflow <- 1
                                                                                                                    elif (position >= low) && (position <= high) then
                                                                                                                        jret <- true
                                                                                                                        jflow <- 1
                                                                                                                if jflow = 200131 then jflow <- 0
                                                                                                            if jflow = 100131 then jflow <- 0
                                                                                                            if jflow = 0 then
                                                                                                                jret <- false
                                                                                                                jflow <- 1
                                                                                                    if jflow = 0 then
                                                                                                        if JString.equals("ThreeDFlip::ThreeDFlip::IsFlipped", this.type_) then
                                                                                                            jret <- this.state.flipped(layer)
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            if JString.equals("AdvancedJump::AdvancedJump::CanCoyoteJump", this.type_) then
                                                                                                                jret <- this.state.platforms.canCoyoteJump(layer)
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                if JString.equals("AbilityBar::AbilityBar::WasTriggered", this.type_) then
                                                                                                                    jret <- layer.abilities.triggered(this.s(1))
                                                                                                                    jflow <- 1
                                                                                                                if jflow = 0 then
                                                                                                                    if JString.equals("ScoreCounter::ScoreCounter::Score", this.type_) then
                                                                                                                        jret <- this.matches(layer.score(), 1)
                                                                                                                        jflow <- 1
                                                                                                                    if jflow = 0 then
                                                                                                                        if JString.equals(this.type_, "Swipe::Swipe::IsDone") then
                                                                                                                            let mutable gesture : Swipe = this.state.objectSwipe
                                                                                                                            gesture.enabled <- true
                                                                                                                            jret <- ((gesture.endFrame = this.state.frameIndex()) && ((float (gesture.end_ - gesture.start)) <= (this.swipeSeconds * (1000.0)))) && (gesture.measure("Length") >= this.swipeDistance)
                                                                                                                            jflow <- 1
                                                                                                                        if jflow = 0 then
                                                                                                                            if JString.equals("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", this.type_) && this.state.hasViewControl(layer) then
                                                                                                                                jret <- this.state.draggingControl(layer)
                                                                                                                                jflow <- 1
                                                                                                                            if jflow = 0 then
                                                                                                                                if JString.startsWith(this.type_, "RectangleMovement::RectangleMovement::Is") then
                                                                                                                                    jret <- layer.rectanglePath.matches(JString.substring(this.type_, (JString.lastIndexOf(this.type_, int (':')) + 1)))
                                                                                                                                    jflow <- 1
                                                                                                                                if jflow = 0 then
                                                                                                                                    if JString.startsWith(this.type_, "Flash::Flash") && JString.endsWith(this.type_, "::IsFlashing") then
                                                                                                                                        let mutable kind : string = JString.substring(this.type_, 7, JString.lastIndexOf(this.type_, "::"))
                                                                                                                                        jret <- this.state.flash(layer, this.p(1), kind, 0.1).running()
                                                                                                                                        jflow <- 1
                                                                                                                                    if jflow = 0 then
                                                                                                                                        if JString.equals(this.type_, "CurvedMovement::SpeedPathMovement::Speed") then
                                                                                                                                            jret <- this.matches(this.state.curves.speed(layer), 2)
                                                                                                                                            jflow <- 1
                                                                                                                                        if jflow = 0 then
                                                                                                                                            if JString.equals(this.type_, "Player::PlayerBehavior::CanPutBomb") then
                                                                                                                                                jret <- this.canPutBomb(layer)
                                                                                                                                                jflow <- 1
                                                                                                                                            if jflow = 0 then
                                                                                                                                                if this.behaviorExpressions.containsKey(this.type_) then
                                                                                                                                                    let mutable node : GDNode = (box (this.behaviorExpressions.get(this.type_)) :?> GDNode)
                                                                                                                                                    let mutable args : obj[] = (Array.zeroCreate<obj> (this.parameters.Length + 1))
                                                                                                                                                    args.[1] <- layer
                                                                                                                                                    args.[2] <- this.p(1)
                                                                                                                                                    let mutable others : ArrayList = (new ArrayList())
                                                                                                                                                    let mutable p : int = 2
                                                                                                                                                    while p < this.parameters.Length do
                                                                                                                                                        this.collect(this.p(p), others)
                                                                                                                                                        args.[p + 1] <- (if others.isEmpty() then (box (this.s(p))) else (box (others.get(0))))
                                                                                                                                                        p <- p + 1
                                                                                                                                                    ignore (node.processExtensionParams(args, (Array.zeroCreate<int> (args.Length)), (Array.zeroCreate<int64> (args.Length)), (Array.zeroCreate<float32> (args.Length))))
                                                                                                                                                    let mutable result : obj = node.getReturnValue()
                                                                                                                                                    if ((box (result) :? string)) && (this.parameters.Length >= 4) then
                                                                                                                                                        jret <- GDInstructionOperands.compare(float (JString.compareTo(((box (result) :?> string)), this.s(3))), this.p(2), 0.0)
                                                                                                                                                        jflow <- 1
                                                                                                                                                    if jflow = 0 then
                                                                                                                                                        if (((box (result) :? Number)) && (this.parameters.Length >= 4)) && (((JString.equals("=", this.p(2)) || JString.equals("!=", this.p(2))) || JString.startsWith(this.p(2), "<")) || JString.startsWith(this.p(2), ">")) then
                                                                                                                                                            jret <- this.matches(((box (result) :?> Number)).doubleValue(), 2)
                                                                                                                                                            jflow <- 1
                                                                                                                                                        if jflow = 0 then
                                                                                                                                                            jret <- JR.equals(true, result)
                                                                                                                                                            jflow <- 1
                                                                                                                                                if jflow = 0 then
                                                                                                                                                    let jsw133 = this.type_
                                                                                                                                                    let mutable jfall133 = false
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Tween::Exists" || jsw133 = "Tween::HasFinished") then
                                                                                                                                                        jret <- this.state.tweens.finished(layer, this.s(2))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Tween::IsPlaying") then
                                                                                                                                                        jret <- this.state.tweens.playing(layer, this.s(2))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "CompareObjectTimer") then
                                                                                                                                                        jret <- this.matches(this.state.objectSeconds(layer, this.s(1)), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "AnimatableCapability::AnimatableBehavior::Index") then
                                                                                                                                                        jret <- this.matches(float (anyType.animation), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "OpacityCapability::OpacityBehavior::Value") then
                                                                                                                                                        jret <- this.matches(float (anyType.opacity), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" || jsw133 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way") then
                                                                                                                                                        if (not (((box (anyType) :? SoftJoystickInterface)))) || (not (this.state.pointerDown())) then
                                                                                                                                                            jret <- false
                                                                                                                                                            jflow <- 1
                                                                                                                                                        if jflow = 0 then
                                                                                                                                                            let mutable stick : SoftJoystickInterface = (box (anyType) :?> SoftJoystickInterface)
                                                                                                                                                            if not (this.state.hasPointer(stick.getId())) then
                                                                                                                                                                jret <- false
                                                                                                                                                                jflow <- 1
                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                let mutable stickX : float = float (stick.StickForceX())
                                                                                                                                                                let mutable stickY : float = float (stick.StickForceY())
                                                                                                                                                                if JMath.max(JMath.abs(stickX), JMath.abs(stickY)) < 0.1 then
                                                                                                                                                                    jret <- false
                                                                                                                                                                    jflow <- 1
                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                    if JString.endsWith(this.type_, "8Way") then
                                                                                                                                                                        let mutable vertical : string = (if JMath.abs(stickY) > (0.4142 * JMath.abs(stickX)) then ((if stickY < (0.0) then "Down" else "Up")) else "")
                                                                                                                                                                        let mutable horizontal : string = (if JMath.abs(stickX) > (0.4142 * JMath.abs(stickY)) then ((if stickX < (0.0) then "Left" else "Right")) else "")
                                                                                                                                                                        jret <- JString.equalsIgnoreCase((JR.nn(vertical) + JR.nn(horizontal)), this.s(1))
                                                                                                                                                                        jflow <- 1
                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                        let mutable pushed : string = (if JMath.abs(stickX) > JMath.abs(stickY) then ((if stickX < (0.0) then "Left" else "Right")) else ((if stickY < (0.0) then "Down" else "Up")))
                                                                                                                                                                        jret <- JString.equalsIgnoreCase(pushed, this.s(1))
                                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround") then
                                                                                                                                                        jret <- this.state.topDown.movingAround(layer, this.n(2), this.n(3))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TopDownMovementBehavior::IsMoving") then
                                                                                                                                                        jret <- (this.state.topDown.moving(layer) || (layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() <> (0L))) || (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() <> (0L))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Distance") then
                                                                                                                                                        let mutable distanceTargets : ArrayList = (new ArrayList())
                                                                                                                                                        this.collect(this.p(1), distanceTargets)
                                                                                                                                                        let mutable limit : float = this.n(2)
                                                                                                                                                        let jarr134 = JR.toArray(distanceTargets)
                                                                                                                                                        let mutable ji134 = 0
                                                                                                                                                        while jflow = 0 && (ji134 < jarr134.Length) do
                                                                                                                                                            let mutable otherLayer : GDGameLayer = (box (jarr134.[ji134]) :?> GDGameLayer)
                                                                                                                                                            ji134 <- ji134 + 1
                                                                                                                                                            if ((not (JR.same(layer, otherLayer))) && (not (otherLayer.isDestroyed()))) && (JMath.hypot(float (otherLayer.gdObject.CenterX() - anyType.CenterX()), float (otherLayer.gdObject.CenterY() - anyType.CenterY())) < limit) then
                                                                                                                                                                jret <- true
                                                                                                                                                                jflow <- 1
                                                                                                                                                            if jflow = 200134 then jflow <- 0
                                                                                                                                                        if jflow = 100134 then jflow <- 0
                                                                                                                                                        if jflow = 0 then
                                                                                                                                                            jret <- false
                                                                                                                                                            jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ZOrder" || jsw133 = "Plan") then
                                                                                                                                                        jret <- this.matches(float (anyType.zOrder - anyType.placementDepthBase), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TileMap::TilemapJsonFile") then
                                                                                                                                                        jret <- JString.equals(layer.tiledScene.file, this.p(1))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TileMap::DisplayMode") then
                                                                                                                                                        jret <- JString.equals(layer.tiledScene.mode, this.s(1))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TileMap::LayerIndex") then
                                                                                                                                                        jret <- this.matches(float (layer.tiledScene.index), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Sprite") then
                                                                                                                                                        jret <- this.matches(float (layer.getIndexedAnimationInterface().getFrame()), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround") then
                                                                                                                                                        jret <- this.state.paths.movingAround(layer, this.n(2), this.n(3))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PathfindingBehavior::Speed") then
                                                                                                                                                        jret <- this.matches(this.state.paths.speed(layer), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "BehaviorActivated") then
                                                                                                                                                        jret <- this.state.enabled(layer, this.p(1))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "CharacterMovement::IsMoving") then
                                                                                                                                                        jret <- this.state.topDown.moving(layer) || (this.state.enabled(layer, this.p(2)) && (this.state.navigation.distanceSquared(layer) > 9))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "NavMeshPathfinding::DestinationReached") then
                                                                                                                                                        jret <- this.state.navigation.reached(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "NavMeshPathfinding::PathFound") then
                                                                                                                                                        jret <- this.state.navigation.found(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Physics2::IsSleeping") then
                                                                                                                                                        jret <- this.state.physics().sleeping(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Physics2::JointFirstObject") then
                                                                                                                                                        jret <- this.state.physics().firstJointBody(layer, JR.d2i(float (this.n(2))))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PathfindingBehavior::PathFound") then
                                                                                                                                                        jret <- this.state.paths.found(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ScalableCapability::ScalableBehavior::X") then
                                                                                                                                                        jret <- this.matches(float (anyType.scaleX), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ScalableCapability::ScalableBehavior::Y") then
                                                                                                                                                        jret <- this.matches(float (anyType.scaleY), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ResizableCapability::ResizableBehavior::Width") then
                                                                                                                                                        jret <- this.matches(float (anyType.width), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ResizableCapability::ResizableBehavior::Height") then
                                                                                                                                                        jret <- this.matches(float (anyType.height), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ScaleWidth") then
                                                                                                                                                        jret <- this.matches(float (anyType.scaleX), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "BBText::IsWrappingWidth") then
                                                                                                                                                        jret <- this.matches(float (layer.textStyle().wrap), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::ToggleRequested") then
                                                                                                                                                        if true then
                                                                                                                                                            if not (this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) then
                                                                                                                                                                jret <- anyType.video.toggleRequested(false)
                                                                                                                                                                jflow <- 1
                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                if this.state.held("Space") then
                                                                                                                                                                    jret <- anyType.video.toggleRequested(true)
                                                                                                                                                                    jflow <- 1
                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                    if not (this.state.pointerReleased("Left")) then
                                                                                                                                                                        jret <- anyType.video.toggleRequested(false)
                                                                                                                                                                        jflow <- 1
                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                        let mutable videoControls : ArrayList = (new ArrayList())
                                                                                                                                                                        this.collect(this.p(1), videoControls)
                                                                                                                                                                        let jarr135 = JR.toArray(videoControls)
                                                                                                                                                                        let mutable ji135 = 0
                                                                                                                                                                        while jflow = 0 && (ji135 < jarr135.Length) do
                                                                                                                                                                            let mutable button : GDGameLayer = (box (jarr135.[ji135]) :?> GDGameLayer)
                                                                                                                                                                            ji135 <- ji135 + 1
                                                                                                                                                                            if this.state.clicked(button) then
                                                                                                                                                                                jret <- anyType.video.toggleRequested(true)
                                                                                                                                                                                jflow <- 1
                                                                                                                                                                            if jflow = 200135 then jflow <- 0
                                                                                                                                                                        if jflow = 100135 then jflow <- 0
                                                                                                                                                                        if jflow = 0 then
                                                                                                                                                                            this.collect(this.p(2), videoControls)
                                                                                                                                                                            let jarr136 = JR.toArray(videoControls)
                                                                                                                                                                            let mutable ji136 = 0
                                                                                                                                                                            while jflow = 0 && (ji136 < jarr136.Length) do
                                                                                                                                                                                let mutable control : GDGameLayer = (box (jarr136.[ji136]) :?> GDGameLayer)
                                                                                                                                                                                ji136 <- ji136 + 1
                                                                                                                                                                                if this.state.clicked(control) then
                                                                                                                                                                                    jret <- anyType.video.toggleRequested(false)
                                                                                                                                                                                    jflow <- 1
                                                                                                                                                                                if jflow = 200136 then jflow <- 0
                                                                                                                                                                            if jflow = 100136 then jflow <- 0
                                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                                jret <- anyType.video.toggleRequested(this.state.clicked(layer))
                                                                                                                                                                                jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::WasPlaying") then
                                                                                                                                                        jret <- anyType.video.wasPlaying()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::WasPaused") then
                                                                                                                                                        jret <- not (anyType.video.wasPlaying())
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::Play") then
                                                                                                                                                        jret <- anyType.video.playing()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::Pause") then
                                                                                                                                                        jret <- not (anyType.video.playing())
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::Mute") then
                                                                                                                                                        jret <- anyType.video.muted()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::Loop") then
                                                                                                                                                        jret <- anyType.video.looping()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::Volume") then
                                                                                                                                                        jret <- this.matches(anyType.video.volume(), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Video::CurrentTime") then
                                                                                                                                                        jret <- this.matches(anyType.video.time(), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Opacity" || jsw133 = "CompareOpacity" || jsw133 = "TextObject::Opacity") then
                                                                                                                                                        jret <- this.matches(float (anyType.opacity), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PosX") then
                                                                                                                                                        jret <- this.matches(float (anyType.X()), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PosY") then
                                                                                                                                                        jret <- this.matches(float (anyType.Y()), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ObjectVariableChildCount") then
                                                                                                                                                        jret <- this.matches(float (this.variables.count(anyType, this.structurePath(this.p(1)))), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "BooleanObjectVariable") then
                                                                                                                                                        let mutable booleanPath : string = (if JString.contains(this.p(1), "[") then this.structurePath(this.p(1)) else this.p(1))
                                                                                                                                                        jret <- (this.variables.has(anyType, booleanPath) && JR.equals(true, this.variables.get(anyType, booleanPath))) = Boolean.parseBoolean(this.p(2))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ObjectVariableAsBoolean") then
                                                                                                                                                        jret <- JR.equals(true, this.variables.get(anyType, this.p(1))) = Boolean.parseBoolean(this.p(2))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TextInput::TextInputObject::IsInputSubmitted") then
                                                                                                                                                        jret <- this.isSubmitted(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TextInput::TextInputObject::Focused") then
                                                                                                                                                        jret <- layer.getDimensionalBehavior().getAnimationBehavior().hasFocus()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "CompareObjectText" || jsw133 = "TextInput::TextInputObject::Text") then
                                                                                                                                                        jret <- GDInstructionOperands.compare(float (JString.compareTo(layer.Text(), this.s(2))), this.p(1), 0.0)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TextContainerCapability::TextContainerBehavior::Value") then
                                                                                                                                                        jret <- GDInstructionOperands.compare(float (JString.compareTo(layer.Text(), this.s(3))), this.p(2), 0.0)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "VarObjet") then
                                                                                                                                                        if JString.contains(this.p(3), ".Variable(") || ((box (this.variables.get(anyType, this.p(1))) :? string)) then
                                                                                                                                                            jret <- this.matches(this.numericVariable(anyType, this.p(1)), 2)
                                                                                                                                                            jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "NumberObjectVariable") then
                                                                                                                                                        let mutable objectNumber : obj = this.variables.get(anyType, this.p(1))
                                                                                                                                                        jret <- this.matches((if (box (objectNumber) :? Number) then ((box (objectNumber) :?> Number)).doubleValue() else 0.0), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "StringObjectVariable") then
                                                                                                                                                        let mutable value : string = (if this.variables.has(anyType, this.p(1)) then this.variables.get(anyType, this.p(1)).ToString() else "")
                                                                                                                                                        jret <- GDInstructionOperands.compare(float (JString.compareTo(value, this.s(3))), this.p(2), 0.0)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "IsEffectEnabled") then
                                                                                                                                                        let mutable effect : string = this.s(1)
                                                                                                                                                        jret <- anyType.hasEffect(effect) && (not (JString.equals("false", (box (this.state.effects(layer).get(effect)) :?> string))))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Checkbox::Checkbox::IsChecked") then
                                                                                                                                                        jret <- layer.control().checked_()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged") then
                                                                                                                                                        jret <- this.state.enabled(layer, "PanelSpriteSlider") && this.state.pressing(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "LevelSelector::LevelSelector::IsAnyLevelChosen") then
                                                                                                                                                        jret <- layer.selector.chosen > 0
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TopDownMovementBehavior::XVelocity") then
                                                                                                                                                        jret <- this.matches(this.state.topDown.velocity(layer, true), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "TopDownMovementBehavior::YVelocity") then
                                                                                                                                                        jret <- this.matches(this.state.topDown.velocity(layer, false), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Visible") then
                                                                                                                                                        jret <- layer.isVisible()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Invisible") then
                                                                                                                                                        jret <- not (layer.isVisible())
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Arret") then
                                                                                                                                                        jret <- ((layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() = (0L)) && (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() = (0L))) && (layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() = (0L))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Animation") then
                                                                                                                                                        jret <- this.matches(float (anyType.animation), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PlatformBehavior::CanJump") then
                                                                                                                                                        jret <- this.state.platforms.canJump(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PlatformBehavior::IsJumping") then
                                                                                                                                                        jret <- this.state.platforms.jumping(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Turret::Turret::IsMoving") then
                                                                                                                                                        jret <- layer.gdObject.turret(this.p(1)).moving()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PlatformBehavior::IsMoving") then
                                                                                                                                                        jret <- this.state.platforms.moving(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle") then
                                                                                                                                                        jret <- this.state.platforms.movingEvenALittle(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PlatformBehavior::IsFalling") then
                                                                                                                                                        jret <- this.state.platforms.falling(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PlatformBehavior::IsOnLadder") then
                                                                                                                                                        jret <- this.state.platforms.onLadder(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PlatformBehavior::IsOnFloor") then
                                                                                                                                                        jret <- this.state.platforms.grounded(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PanelSpriteButton::PanelSpriteButton::IsClicked" || jsw133 = "ButtonStates::ButtonFSM::IsClicked") then
                                                                                                                                                        jret <- this.state.clicked(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ObjectTimerPaused") then
                                                                                                                                                        jret <- this.state.objectTimerPaused(layer, this.s(1))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ObjectTimer") then
                                                                                                                                                        jret <- this.state.objectTimerReached(layer, this.s(1), this.n(2))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "ButtonStates::ButtonFSM::IsHovered") then
                                                                                                                                                        jret <- this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "PanelSpriteButton::PanelSpriteButton::IsPressed" || jsw133 = "ButtonStates::ButtonFSM::IsPressed") then
                                                                                                                                                        jret <- this.state.pressing(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "FlippableCapability::FlippableBehavior::FlippedX") then
                                                                                                                                                        jret <- anyType.scaleX < (0.0f)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "FlippableCapability::FlippableBehavior::FlippedY") then
                                                                                                                                                        jret <- anyType.scaleY < (0.0f)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "HasNoForces") then
                                                                                                                                                        jret <- ((this.state.eventForces.speed(layer) = (0.0)) && (layer.isMovingX() = 0)) && (layer.isMovingY() = 0)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "DraggableBehavior::Dragged") then
                                                                                                                                                        jret <- this.state.dragging(layer, this.p(1))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "CancellableDraggable::CancellableDraggable::DraggingIsCancelled") then
                                                                                                                                                        jret <- this.state.dragCancelled(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "DraggableBehavior::Dropped") then
                                                                                                                                                        jret <- this.state.dropped(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Physics2::IsStatic") then
                                                                                                                                                        jret <- this.state.physics().stationary(layer)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Physics2::LinearVelocityLength") then
                                                                                                                                                        jret <- this.matches(JMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false)), 2)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "Physics2::CollisionStarted" || jsw133 = "Physics2::Collision") then
                                                                                                                                                        let mutable colliders : ArrayList = (new ArrayList())
                                                                                                                                                        this.collect(this.p(2), colliders)
                                                                                                                                                        jret <- this.state.physics().touching(layer, colliders, JString.equals("Physics2::CollisionStarted", this.type_))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "CollisionPoint") then
                                                                                                                                                        jret <- this.state.platforms.contains(layer, int (JMath.round((this.n(1) + (this.originX * (float (JMath.abs(anyType.scaleX))))))), int (JMath.round((this.n(2) + (this.originY * (float (JMath.abs(anyType.scaleY))))))))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "SpineObject::SpineObject::Animation") then
                                                                                                                                                        jret <- GDInstructionOperands.compare(float (anyType.animationMixingDuration), this.p(1), float (float32 (this.n(2))))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "AnimatableCapability::AnimatableBehavior::Name") then
                                                                                                                                                        jret <- GDInstructionOperands.compare(float (JString.compareTo(anyType.getAnimationFromIndex(anyType.animation), this.s(3))), this.p(2), 0.0)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "AnimationName") then
                                                                                                                                                        jret <- JString.equals(this.s(1), anyType.getAnimationFromIndex(anyType.animation))
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "SourisSurObjet" || jsw133 = "IsCursorOnObject") then
                                                                                                                                                        jret <- this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "AnimatableCapability::AnimatableBehavior::HasAnimationEnded") then
                                                                                                                                                        jret <- layer.singleFrameEnded() || layer.hasAnimationEnded()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "AnimationEnded" || jsw133 = "AnimationEnded2") then
                                                                                                                                                        jret <- layer.hasAnimationEnded()
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || jsw133 = "AngleOfDisplacement" || jsw133 = "IsTotalForceAngleAround") then
                                                                                                                                                        let mutable vx : float = float (layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled())
                                                                                                                                                        let mutable vy : float = float (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled())
                                                                                                                                                        let mutable angle : float = (if this.state.eventForces.speed(layer) > (0.0) then this.state.eventForces.angle(layer) else JMath.toDegrees(JMath.atan2(vy, vx)))
                                                                                                                                                        if JString.equals("AngleOfDisplacement", this.type_) then
                                                                                                                                                            jret <- JMath.abs((this.n(1) - ((if angle < (0.0) then angle + (360.0) else angle)))) < (this.n(2) / (2.0))
                                                                                                                                                            jflow <- 1
                                                                                                                                                        if jflow = 0 then
                                                                                                                                                            jret <- GDInstruction.around(angle, this.n(1), this.n(2))
                                                                                                                                                            jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 0 && (jfall133 || not (false || jsw133 = "Tween::Exists" || jsw133 = "Tween::HasFinished" || jsw133 = "Tween::IsPlaying" || jsw133 = "CompareObjectTimer" || jsw133 = "AnimatableCapability::AnimatableBehavior::Index" || jsw133 = "OpacityCapability::OpacityBehavior::Value" || jsw133 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" || jsw133 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way" || jsw133 = "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround" || jsw133 = "TopDownMovementBehavior::IsMoving" || jsw133 = "Distance" || jsw133 = "ZOrder" || jsw133 = "Plan" || jsw133 = "TileMap::TilemapJsonFile" || jsw133 = "TileMap::DisplayMode" || jsw133 = "TileMap::LayerIndex" || jsw133 = "Sprite" || jsw133 = "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround" || jsw133 = "PathfindingBehavior::Speed" || jsw133 = "BehaviorActivated" || jsw133 = "CharacterMovement::IsMoving" || jsw133 = "NavMeshPathfinding::DestinationReached" || jsw133 = "NavMeshPathfinding::PathFound" || jsw133 = "Physics2::IsSleeping" || jsw133 = "Physics2::JointFirstObject" || jsw133 = "PathfindingBehavior::PathFound" || jsw133 = "ScalableCapability::ScalableBehavior::X" || jsw133 = "ScalableCapability::ScalableBehavior::Y" || jsw133 = "ResizableCapability::ResizableBehavior::Width" || jsw133 = "ResizableCapability::ResizableBehavior::Height" || jsw133 = "ScaleWidth" || jsw133 = "BBText::IsWrappingWidth" || jsw133 = "Video::ToggleRequested" || jsw133 = "Video::WasPlaying" || jsw133 = "Video::WasPaused" || jsw133 = "Video::Play" || jsw133 = "Video::Pause" || jsw133 = "Video::Mute" || jsw133 = "Video::Loop" || jsw133 = "Video::Volume" || jsw133 = "Video::CurrentTime" || jsw133 = "Opacity" || jsw133 = "CompareOpacity" || jsw133 = "TextObject::Opacity" || jsw133 = "PosX" || jsw133 = "PosY" || jsw133 = "ObjectVariableChildCount" || jsw133 = "BooleanObjectVariable" || jsw133 = "ObjectVariableAsBoolean" || jsw133 = "TextInput::TextInputObject::IsInputSubmitted" || jsw133 = "TextInput::TextInputObject::Focused" || jsw133 = "CompareObjectText" || jsw133 = "TextInput::TextInputObject::Text" || jsw133 = "TextContainerCapability::TextContainerBehavior::Value" || jsw133 = "VarObjet" || jsw133 = "NumberObjectVariable" || jsw133 = "StringObjectVariable" || jsw133 = "IsEffectEnabled" || jsw133 = "Checkbox::Checkbox::IsChecked" || jsw133 = "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged" || jsw133 = "LevelSelector::LevelSelector::IsAnyLevelChosen" || jsw133 = "TopDownMovementBehavior::XVelocity" || jsw133 = "TopDownMovementBehavior::YVelocity" || jsw133 = "Visible" || jsw133 = "Invisible" || jsw133 = "Arret" || jsw133 = "Animation" || jsw133 = "PlatformBehavior::CanJump" || jsw133 = "PlatformBehavior::IsJumping" || jsw133 = "Turret::Turret::IsMoving" || jsw133 = "PlatformBehavior::IsMoving" || jsw133 = "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" || jsw133 = "PlatformBehavior::IsFalling" || jsw133 = "PlatformBehavior::IsOnLadder" || jsw133 = "PlatformBehavior::IsOnFloor" || jsw133 = "PanelSpriteButton::PanelSpriteButton::IsClicked" || jsw133 = "ButtonStates::ButtonFSM::IsClicked" || jsw133 = "ObjectTimerPaused" || jsw133 = "ObjectTimer" || jsw133 = "ButtonStates::ButtonFSM::IsHovered" || jsw133 = "PanelSpriteButton::PanelSpriteButton::IsPressed" || jsw133 = "ButtonStates::ButtonFSM::IsPressed" || jsw133 = "FlippableCapability::FlippableBehavior::FlippedX" || jsw133 = "FlippableCapability::FlippableBehavior::FlippedY" || jsw133 = "HasNoForces" || jsw133 = "DraggableBehavior::Dragged" || jsw133 = "CancellableDraggable::CancellableDraggable::DraggingIsCancelled" || jsw133 = "DraggableBehavior::Dropped" || jsw133 = "Physics2::IsStatic" || jsw133 = "Physics2::LinearVelocityLength" || jsw133 = "Physics2::CollisionStarted" || jsw133 = "Physics2::Collision" || jsw133 = "CollisionPoint" || jsw133 = "SpineObject::SpineObject::Animation" || jsw133 = "AnimatableCapability::AnimatableBehavior::Name" || jsw133 = "AnimationName" || jsw133 = "SourisSurObjet" || jsw133 = "IsCursorOnObject" || jsw133 = "AnimatableCapability::AnimatableBehavior::HasAnimationEnded" || jsw133 = "AnimationEnded" || jsw133 = "AnimationEnded2" || jsw133 = "AngleOfDisplacement" || jsw133 = "IsTotalForceAngleAround")) then
                                                                                                                                                        jret <- this.matches(GDInstructionOperands.property(anyType, this.type_), 1)
                                                                                                                                                        jflow <- 1
                                                                                                                                                        jfall133 <- true
                                                                                                                                                    if jflow = 100133 then jflow <- 0
        jret
    
    static member around(angle: float, target: float, tolerance: float) : bool =
        GDInstruction.jclinit()
        JMath.abs(JMath.IEEEremainder((angle - target), 360.0)) <= tolerance
    
    member this.centerPosition(position: int, size: int, op: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable center : float = (float (position)) + ((float (size)) * 0.5)
        let mutable value : float = this.n((op + 1))
        let jsw137 = this.p(op)
        let mutable jfall137 = false
        if jflow = 0 && (jfall137 || jsw137 = "+") then
            jret <- position + JR.d2i(float (value))
            jflow <- 1
            jfall137 <- true
        if jflow = 0 && (jfall137 || jsw137 = "-") then
            jret <- position - JR.d2i(float (value))
            jflow <- 1
            jfall137 <- true
        if jflow = 0 && (jfall137 || jsw137 = "*") then
            jret <- JR.d2i(float (((center * value) - ((float (size)) * 0.5))))
            jflow <- 1
            jfall137 <- true
        if jflow = 0 && (jfall137 || jsw137 = "/") then
            jret <- (if value = (0.0) then position else JR.d2i(float (((center / value) - ((float (size)) * 0.5)))))
            jflow <- 1
            jfall137 <- true
        if jflow = 0 && (jfall137 || not (false || jsw137 = "+" || jsw137 = "-" || jsw137 = "*" || jsw137 = "/")) then
            jret <- JR.d2i(float ((value - ((float (size)) * 0.5))))
            jflow <- 1
            jfall137 <- true
        if jflow = 100137 then jflow <- 0
        jret
    
    member this.reflect(factory: GDExtensionObjectList) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        this.collect(this.p(5), this.selection)
        if this.selection.isEmpty() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable surface : int = ((box (this.selection.get(0)) :?> GDGameLayer)).getYP()
            this.collect(this.p(2), this.selection)
            this.selected <- 0
            while jflow = 0 && (this.selected < this.selection.size()) do
                let mutable source : GDGameLayer = (box (this.selection.get(this.selected)) :?> GDGameLayer)
                if source.isDestroyed() then
                    jflow <- 200138
                if jflow = 0 then
                    if not (this.state.reflections.containsKey(source)) then
                        ignore (this.state.reflections.put(source, (new HashMap())))
                    let mutable copies : HashMap = (box (this.state.reflections.get(source)) :?> HashMap)
                    let mutable target : string = this.p(1)
                    let mutable x : int = source.getXP()
                    let mutable y : int = (((2 * surface) - source.getYP()) - source.gdObject.height) + JR.d2i(float (this.n(3)))
                    if (not (copies.containsKey(target))) || ((box (copies.get(target)) :?> GDGameLayer)).isDestroyed() then
                        ignore (copies.put(target, factory.create(this.state, x, y, this.s(7))))
                    let mutable mirror : GDGameLayer = (box (copies.get(target)) :?> GDGameLayer)
                    if JString.equals("yes", this.p(8)) || JString.equals("true", this.p(8)) then
                        mirror.setDestroyed(true)
                        ignore (copies.remove(target))
                        jflow <- 200138
                    if jflow = 0 then
                        mirror.setVisible((source.isVisible() && ((float (y)) >= ((float (source.getYP())) + this.n(9)))))
                        mirror.reflect(source, x, y, JR.d2i(float (this.n(4))))
                if jflow = 200138 then jflow <- 0
                if jflow = 0 then this.selected <- this.selected + 1
            if jflow = 100138 then jflow <- 0
            if jflow = 0 then
                jret <- true
                jflow <- 1
        jret
    
    member this.bounce(layer: GDGameLayer) : unit =
        let mutable jflow = 0
        let mutable obstacles : ArrayList = (new ArrayList())
        this.collect(this.p(2), obstacles)
        let jarr139 = JR.toArray(obstacles)
        let mutable ji139 = 0
        while jflow = 0 && (ji139 < jarr139.Length) do
            let mutable obstacle : GDGameLayer = (box (jarr139.[ji139]) :?> GDGameLayer)
            ji139 <- ji139 + 1
            if ((JR.same(obstacle, layer))) || obstacle.isDestroyed() then
                jflow <- 200139
            if jflow = 0 then
                if not (JR.same(obstacle.field, GDMarchingField.EMPTY)) then
                    let mutable shift : float[] = (Array.zeroCreate<float> (2))
                    if not (GDInstruction.fieldContact(obstacle.field, layer, shift)) then
                        jflow <- 200139
                    if jflow = 0 then
                        let mutable horizontal : bool = shift.[0] <> (0.0)
                        let mutable sign : int = (if ((if horizontal then shift.[0] else shift.[1])) < (0.0) then -1 else 1)
                        if horizontal then
                            let mutable value : int64 = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                            ignore (layer.getVelocityProperties().getVelocityXBasicDecimalP().setint((sign * int (JMath.abs(value)))))
                        else
                            let mutable value : int64 = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                            ignore (layer.getVelocityProperties().getVelocityYBasicDecimalP().setint((sign * int (JMath.abs(value)))))
                        this.state.eventForces.reflect(layer, horizontal, sign)
                        layer.setPosition((layer.getXP() + JR.d2i(float (shift.[0]))), (layer.getYP() + JR.d2i(float (shift.[1]))), layer.getZP())
                        layer.gdObject.forceAngle <- layer.linearVelocityAngle()
                        layer.updateGDObject(0L)
                        jflow <- 100139
                if jflow = 0 then
                    if ((obstacle.gdObject.orbitSurface && ((int (layer.gdObject.Angle())) = 0)) && (this.state.eventForces.speed(layer) > (0.0))) && JString.equals(this.type_, "Bounce::Bounce::BounceOff") then
                        let mutable contact : float[] = (Array.zeroCreate<float> (3))
                        if not (GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) then
                            jflow <- 200139
                        if jflow = 0 then
                            this.state.eventForces.reflectNormal(layer, contact.[0], contact.[1])
                            layer.setPosition((layer.getXP() + int (JMath.round((contact.[0] * contact.[2])))), (layer.getYP() + int (JMath.round((contact.[1] * contact.[2])))), layer.getZP())
                            layer.updateGDObject(0L)
                            jflow <- 100139
                    if jflow = 0 then
                        let mutable dx : int = JMath.min(layer.getX2(), obstacle.getX2()) - JMath.max(layer.getXP(), obstacle.getXP())
                        let mutable dy : int = JMath.min(layer.getY2(), obstacle.getY2()) - JMath.max(layer.getYP(), obstacle.getYP())
                        if (dx < 0) || (dy < 0) then
                            jflow <- 200139
                        if jflow = 0 then
                            let mutable horizontal : bool = JString.endsWith(this.type_, "Horizontally") || ((not (JString.endsWith(this.type_, "Vertically"))) && (dx < dy))
                            let mutable x : int = layer.getXP()
                            let mutable y : int = layer.getYP()
                            if horizontal then
                                let mutable sign : int = (if (x + layer.getX2()) < (obstacle.getXP() + obstacle.getX2()) then -1 else 1)
                                let mutable value : int64 = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                                ignore (layer.getVelocityProperties().getVelocityXBasicDecimalP().setint((sign * int (JMath.abs(value)))))
                                this.state.eventForces.reflect(layer, true, sign)
                                layer.setPosition((x + (sign * (dx + 1))), y, layer.getZP())
                            else
                                let mutable sign : int = (if (y + layer.getY2()) < (obstacle.getYP() + obstacle.getY2()) then -1 else 1)
                                let mutable value : int64 = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                                ignore (layer.getVelocityProperties().getVelocityYBasicDecimalP().setint((sign * int (JMath.abs(value)))))
                                this.state.eventForces.reflect(layer, false, sign)
                                layer.setPosition(x, (y + (sign * (dy + 1))), layer.getZP())
                            layer.gdObject.forceAngle <- layer.linearVelocityAngle()
                            layer.updateGDObject(0L)
                            jflow <- 100139
            if jflow = 200139 then jflow <- 0
        if jflow = 100139 then jflow <- 0
    
    member this.speedValue(current: float, operator: int) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable operand : float = this.n((operator + 1))
        let jsw140 = this.p(operator)
        let mutable jfall140 = false
        if jflow = 0 && (jfall140 || jsw140 = "+") then
            jret <- current + operand
            jflow <- 1
            jfall140 <- true
        if jflow = 0 && (jfall140 || jsw140 = "-") then
            jret <- current - operand
            jflow <- 1
            jfall140 <- true
        if jflow = 0 && (jfall140 || jsw140 = "*") then
            jret <- current * operand
            jflow <- 1
            jfall140 <- true
        if jflow = 0 && (jfall140 || jsw140 = "/") then
            jret <- (if operand = (0.0) then current else current / operand)
            jflow <- 1
            jfall140 <- true
        if jflow = 0 && (jfall140 || not (false || jsw140 = "+" || jsw140 = "-" || jsw140 = "*" || jsw140 = "/")) then
            jret <- operand
            jflow <- 1
            jfall140 <- true
        if jflow = 100140 then jflow <- 0
        jret
    
    member this.spawn(index: int, picked: GDGameLayer[], target: GDExtensionObjectList) : bool =
        this.spawnTarget.[0] <- target
        this.execute(index, picked)
    
    static member moveStackRange(destination: ArrayList, height: int, source: ArrayList, lower: int, upper: int) : unit =
        GDInstruction.jclinit()
        let mutable jflow = 0
        let mutable first : int = JMath.max(0, lower)
        let mutable last : int = JMath.min(upper, (source.size() - 1))
        if first > last then
            jflow <- 1
        if jflow = 0 then
            let mutable position : int = (if height < 0 then JMath.max(0, (destination.size() + height)) else JMath.min(height, destination.size()))
            let mutable moved : ArrayList = (new ArrayList(source.subList(first, (last + 1))))
            source.subList(first, (last + 1)).clear()
            ignore (destination.addAll(JMath.min(position, destination.size()), moved))
        ()
    
    member this.change(layer: GDGameLayer) : unit =
        let mutable jflow = 0
        if (not (JR.same(layer.strokeSurface, GDStrokeSurface.EMPTY))) && JString.startsWith(this.type_, "PrimitiveDrawing::") then
            let mutable surface : GDStrokeSurface = layer.strokeSurface
            let jsw141 = this.type_
            let mutable jfall141 = false
            if jflow = 0 && (jfall141 || jsw141 = "PrimitiveDrawing::Drawer::ClearShapes") then
                surface.clear()
                jflow <- 1
                jfall141 <- true
            if jflow = 0 && (jfall141 || jsw141 = "PrimitiveDrawing::OutlineColor" || jsw141 = "PrimitiveDrawing::FillColor") then
                surface.setColor(GDRichText.rgb(this.s(1)))
                jflow <- 1
                jfall141 <- true
            if jflow = 0 && (jfall141 || jsw141 = "PrimitiveDrawing::LineV2") then
                if true then
                    let mutable x : float = this.n(3)
                    let mutable y : float = this.n(4)
                    let mutable start : bool = (surface.width() = 0) && (this.state.pressNumber() > (0L))
                    let mutable priorX : float = (if start then x else this.n(1))
                    let mutable priorY : float = (if start then y else this.n(2))
                    surface.stroke((priorX - (float (layer.getXP()))), (priorY - (float (layer.getYP()))), (x - (float (layer.getXP()))), (y - (float (layer.getYP()))), this.n(5))
                    jflow <- 1
                jfall141 <- true
            if jflow = 0 && (jfall141 || jsw141 = "PrimitiveDrawing::Circle") then
                let mutable centerX : float = this.n(1) - (float (layer.getXP()))
                let mutable centerY : float = this.n(2) - (float (layer.getYP()))
                surface.stroke(centerX, centerY, centerX, centerY, ((2.0) * this.n(3)))
                jflow <- 1
                jfall141 <- true
            if jflow = 0 && (jfall141 || not (false || jsw141 = "PrimitiveDrawing::Drawer::ClearShapes" || jsw141 = "PrimitiveDrawing::OutlineColor" || jsw141 = "PrimitiveDrawing::FillColor" || jsw141 = "PrimitiveDrawing::LineV2" || jsw141 = "PrimitiveDrawing::Circle")) then
                jflow <- 100141
                jfall141 <- true
            if jflow = 100141 then jflow <- 0
        if jflow = 0 then
            if (this.fieldCellWidth > 0) && ((JR.same(layer.field, GDMarchingField.EMPTY))) then
                layer.initField(this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight)
                layer.field.setInterpolated(true)
                layer.field.setFill(255, 255, 255, 255)
            if JString.startsWith(this.type_, "Flash::Flash") then
                let mutable kind : string = JString.substring(this.type_, 7, JString.lastIndexOf(this.type_, "::"))
                let mutable flash : GDFlash = this.state.flash(layer, this.p(1), kind, 0.1)
                if JString.endsWith(this.type_, "::Stop") then
                    flash.stop(layer, this.state)
                elif JString.endsWith(this.type_, "::SetHalfPeriodTime") then
                    flash.period(this.adjusted(flash.period(), 2))
                elif JString.endsWith(this.type_, "::Flash") then
                    let mutable opacity : bool = JString.equals(kind, "FlashOpacity")
                    flash.start(layer, this.state, this.n((if opacity then 3 else 2)), (if JString.equals(kind, "FlashColor") then this.util.createTint(GDInstruction.tintColor(this.s(3))) else layer.gdObject.basicColor), (if opacity then this.n(4) else 0.0), (if JString.equals(kind, "FlashEffect") then this.s(3) else ""))
                jflow <- 1
            if jflow = 0 then
                let jsw142 = this.type_
                let mutable jfall142 = false
                if jflow = 0 && (jfall142 || jsw142 = "PlayingCard::PlayingCard::SetCardId") then
                    this.setCardId(layer, this.p(1), this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "GamepadTester::GamepadTester::SetPlayerId") then
                    let mutable priorId : int = (if layer.gamepadTester.Length = 0 then 1 else layer.gamepadTester.[0].player)
                    let mutable playerId : int = JR.d2i(float (this.adjusted(float (priorId), 1)))
                    layer.gamepadTester <- ([| (new GDGamepadTester(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight)) |] : GDGamepadTester[])
                    layer.setTextGeometry(this.testerWidth, this.testerHeight)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Player::PlayerBehavior::PutBomb") then
                    this.putBomb(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Player::PlayerBehavior::AllowToWalkOnBomb") then
                    this.bombContact(layer, true)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Player::PlayerBehavior::SeparateFromBomb") then
                    this.bombContact(layer, false)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectStack::ObjectStack::MoveInto") then
                    if true then
                        let mutable sources : ArrayList = (new ArrayList())
                        this.collect(this.p(3), sources)
                        let mutable height : int = JR.d2i(float (this.n(2)))
                        let mutable lower : int = JR.d2i(float (this.n(5)))
                        let mutable upper : int = JR.d2i(float (this.n(6)))
                        let jarr143 = JR.toArray(sources)
                        let mutable ji143 = 0
                        while ji143 < jarr143.Length do
                            let mutable source : GDGameLayer = (box (jarr143.[ji143]) :?> GDGameLayer)
                            ji143 <- ji143 + 1
                            GDInstruction.moveStackRange(this.state.stack(layer), height, this.state.stack(source), lower, upper)
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectStack::ObjectStack::AddOnTop") then
                    let mutable additions : ArrayList = (new ArrayList())
                    this.collect(this.p(2), additions)
                    if this.newestStackMember && (additions.size() > 1) then
                        additions.subList(0, (additions.size() - 1)).clear()
                    let mutable stack : ArrayList = this.state.stack(layer)
                    let jarr144 = JR.toArray(additions)
                    let mutable ji144 = 0
                    while ji144 < jarr144.Length do
                        let mutable addition : GDGameLayer = (box (jarr144.[ji144]) :?> GDGameLayer)
                        ji144 <- ji144 + 1
                        if not (stack.contains(addition)) then
                            ignore (stack.add(addition))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectStack::ObjectStack::Remove") then
                    let mutable removals : ArrayList = (new ArrayList())
                    this.collect(this.p(2), removals)
                    ignore (this.state.stack(layer).removeAll(removals))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectStack::ObjectStack::Clear") then
                    this.state.stack(layer).clear()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectStack::ObjectStack::Shuffle") then
                    if true then
                        let mutable cards : ArrayList = this.state.stack(layer)
                        let mutable i : int = cards.size() - 1
                        while i > 0 do
                            let mutable otherIndex : int = JR.d2i(float ((JMath.random() * (float ((i + 1))))))
                            let mutable card : GDGameLayer = (box (cards.get(i)) :?> GDGameLayer)
                            ignore (cards.set(i, (box (cards.get(otherIndex)) :?> GDGameLayer)))
                            ignore (cards.set(otherIndex, card))
                            i <- i - 1
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ThreeDFlip::ThreeDFlip::Flip") then
                    layer.gdObject.scaleX <- -(layer.gdObject.scaleX)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ThreeDFlip::ThreeDFlip::FlipToSecond") then
                    this.state.flip(layer, (JString.equals("yes", this.p(2)) || JString.equals("true", this.p(2))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") then
                    let mutable owner : GDObjectSpawner = this.state.spawner(layer)
                    owner.capacity_jfield <- JR.d2i(float (this.adjusted(float (owner.capacity_jfield), 2)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") then
                    this.state.spawner(layer).period_jfield <- JMath.max(0.0, this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectSpawner::ObjectSpawner::SpawnObject") then
                    ignore (this.state.spawner(layer).spawn(this.state, layer, this.spawnTarget.[0]))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "FlipX") then
                    let mutable legacyFlip : bool = (JString.equals("yes", this.p(1)) || JString.equals("oui", this.p(1))) || Boolean.parseBoolean(this.p(1))
                    layer.gdObject.scaleX <- JMath.abs(layer.gdObject.scaleX) * (float32 (((if legacyFlip then -1 else 1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "FlippableCapability::FlippableBehavior::FlipX" || jsw142 = "FlippableCapability::FlippableBehavior::FlipY") then
                    let mutable flip : bool = (JString.equals("yes", this.p(2)) || JString.equals("oui", this.p(2))) || Boolean.parseBoolean(this.p(2))
                    if JString.endsWith(this.type_, "FlipY") then
                        layer.gdObject.scaleY <- JMath.abs(layer.gdObject.scaleY) * (float32 (((if flip then -1 else 1))))
                    else
                        layer.gdObject.scaleX <- JMath.abs(layer.gdObject.scaleX) * (float32 (((if flip then -1 else 1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::ClearField") then
                    layer.field.clear()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetCellWidth") then
                    layer.field.setCellSize(this.n(2), layer.field.cellHeight())
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetCellHeight") then
                    layer.field.setCellSize(layer.field.cellWidth(), this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetFillOutside") then
                    layer.field.setFillOutside(this.copySetting(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetThreshold") then
                    layer.field.setThreshold(this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::MergeField") then
                    if true then
                        let mutable fields : ArrayList = (new ArrayList())
                        this.collect(this.p(2), fields)
                        let mutable operation : string = this.s(4)
                        let jarr146 = JR.toArray(fields)
                        let mutable ji146 = 0
                        while ji146 < jarr146.Length do
                            let mutable field : GDGameLayer = (box (jarr146.[ji146]) :?> GDGameLayer)
                            ji146 <- ji146 + 1
                            if not (field.isDestroyed()) then
                                layer.field.merge(field.field, operation)
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::TransformField") then
                    layer.field.transform(this.n(2), this.n(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::FloodFrom" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom") then
                    layer.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), (if JString.isEmpty(this.p(6)) then 0.0 else this.n(6)), JString.endsWith(this.type_, "::UpsidedownFloodFrom"))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Territory::Territory::Initialize") then
                    layer.field.initializeTerritory(19.0)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PathPainter::PathPainter::DrawPathOnField") then
                    if true then
                        if not (this.state.fieldPaths.containsKey(layer)) then
                            jflow <- 100142
                        if jflow = 0 then
                            let mutable fields : ArrayList = (new ArrayList())
                            this.collect(this.p(2), fields)
                            let jarr147 = JR.toArray(fields)
                            let mutable ji147 = 0
                            while ji147 < jarr147.Length do
                                let mutable field : GDGameLayer = (box (jarr147.[ji147]) :?> GDGameLayer)
                                ji147 <- ji147 + 1
                                if not (field.isDestroyed()) then
                                    ((box (this.state.fieldPaths.get(layer)) :?> GDFieldPath)).deposit(field.field)
                            jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PathPainter::PathPainter::Abort" || jsw142 = "PathPainter::PathPainter::Reset") then
                    if true then
                        if not (this.state.fieldPaths.containsKey(layer)) then
                            jflow <- 100142
                        if jflow = 0 then
                            let mutable path : GDFieldPath = (box (this.state.fieldPaths.get(layer)) :?> GDFieldPath)
                            let mutable cursorX : float = this.number("CursorX()")
                            let mutable cursorY : float = this.number("CursorY()")
                            path.reset((JString.endsWith(this.type_, "::Reset") && this.state.pointerDown("Left")), cursorX, cursorY)
                            path.display(layer, cursorX, cursorY)
                            jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") then
                    this.state.setSwitch(layer, not (this.state.checked_(layer)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::ClampField") then
                    layer.field.clamp(this.n(2), this.n(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetGridValue") then
                    layer.field.setGridValue(JR.d2i(float (this.n(2))), JR.d2i(float (this.n(3))), this.n(4))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::AddHill") then
                    layer.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::AddLine") then
                    layer.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::AddDisk" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::MaskDisk") then
                    let mutable diskX : float = this.n(2)
                    let mutable diskY : float = this.n(3)
                    layer.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), JString.endsWith(this.type_, "MaskDisk"), (JString.endsWith(this.type_, "AddDisk") && JString.equals("Addition", this.s(6))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::DrawField") then
                    layer.field.draw()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes") then
                    layer.field.updateHitboxes()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SnapToGrid::SnapObjectToVirtualGrid") then
                    if true then
                        let mutable cellWidth : float = this.n(2)
                        let mutable cellHeight : float = this.n(3)
                        if (cellWidth <= (0.0)) || (cellHeight <= (0.0)) then
                            jflow <- 100142
                        if jflow = 0 then
                            let mutable offsetX : float = this.n(4)
                            let mutable offsetY : float = this.n(5)
                            let mutable x : int = int (JMath.round(((cellWidth * JMath.floor(((((float (layer.gdObject.X())) - offsetX) / cellWidth) + 0.5))) + offsetX)))
                            let mutable y : int = int (JMath.round(((cellHeight * JMath.floor(((((float (layer.gdObject.Y())) - offsetY) / cellHeight) + 0.5))) + offsetY)))
                            layer.setPosition(x, y, layer.getZP())
                            layer.updateGDObject(0L)
                            jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PrimitiveDrawing::OutlineOpacity") then
                    if (box (layer.primitiveDrawing) :? GDPrimitiveDrawing) then
                        let mutable outline : GDPrimitiveDrawing = (box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)
                        outline.outlineOpacity <- JMath.max(0, JMath.min(255, JR.d2i(float (this.adjusted(float (outline.outlineOpacity), 1)))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PrimitiveDrawing::OutlineSize") then
                    if this.drawingStyle && ((box (layer.primitiveDrawing) :? GDPrimitiveDrawing)) then
                        let mutable outlines : GDPrimitiveDrawing = (box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)
                        outlines.outlineSize <- JMath.max(0, JR.d2i(float (this.adjusted(float (outlines.outlineSize), 1))))
                        jflow <- 100142
                    if jflow = 0 then
                        layer.control().thickness <- JMath.max(0, int (JMath.round(this.adjusted(float (layer.control().thickness), 1))))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PrimitiveDrawing::Rectangle") then
                    if this.drawingStyle && ((box (layer.primitiveDrawing) :? GDPrimitiveDrawing)) then
                        let mutable rectangles : GDPrimitiveDrawing = (box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)
                        let mutable ox : int = (if rectangles.absolute then layer.getXP() else 0)
                        let mutable oy : int = (if rectangles.absolute then layer.getYP() else 0)
                        rectangles.rectangle((JR.d2i(float (this.n(1))) - ox), (JR.d2i(float (this.n(2))) - oy), (JR.d2i(float (this.n(3))) - ox), (JR.d2i(float (this.n(4))) - oy))
                        jflow <- 100142
                    if jflow = 0 then
                        this.state.addViewControl(layer)
                        let mutable absolute : bool = ((box (layer.primitiveDrawing) :? GDPrimitiveDrawing)) && ((box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)).absolute
                        let mutable shiftX : int = (if absolute then layer.getXP() else 0)
                        let mutable shiftY : int = (if absolute then layer.getYP() else 0)
                        layer.control().rectangle((JR.d2i(float (this.n(1))) - shiftX), (JR.d2i(float (this.n(2))) - shiftY), (JR.d2i(float (this.n(3))) - shiftX), (JR.d2i(float (this.n(4))) - shiftY), layer.control().outline)
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PrimitiveDrawing::FillOpacity") then
                    if not (JR.same(layer.field, GDMarchingField.EMPTY)) then
                        layer.field.setFillOpacity(JR.d2i(float (this.adjusted(float (layer.field.fillOpacity()), 1))))
                    if (box (layer.primitiveDrawing) :? GDPrimitiveDrawing) then
                        let mutable painter : GDPrimitiveDrawing = (box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)
                        painter.fillOpacity <- JMath.max(0, JMath.min(255, JR.d2i(float (this.adjusted(float (painter.fillOpacity), 1)))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PrimitiveDrawing::OutlineColor" || jsw142 = "PrimitiveDrawing::FillColor" || jsw142 = "PrimitiveDrawing::LineV2" || jsw142 = "PrimitiveDrawing::Line" || jsw142 = "PrimitiveDrawing::Circle") then
                    if (not (JR.same(layer.field, GDMarchingField.EMPTY))) && JString.equals(this.type_, "PrimitiveDrawing::FillColor") then
                        layer.field.setFillColor(GDRichText.rgb(this.s(1)))
                        jflow <- 100142
                    if jflow = 0 then
                        if (box (layer.primitiveDrawing) :? GDPrimitiveDrawing) then
                            let mutable drawing : GDPrimitiveDrawing = (box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)
                            if JString.endsWith(this.type_, "Color") then
                                let mutable rgb : string = this.s(1)
                                drawing.color(JString.endsWith(this.type_, "FillColor"), (if JString.equals(";;", rgb) then 0 else GDRichText.rgb(rgb)))
                            else
                                let mutable originX : int = (if drawing.absolute then layer.getXP() else 0)
                                let mutable originY : int = (if drawing.absolute then layer.getYP() else 0)
                                let mutable circle : bool = JString.endsWith(this.type_, "Circle")
                                drawing.draw(circle, (int (JMath.round(this.n(1))) - originX), (int (JMath.round(this.n(2))) - originY), (if circle then 0 else int (JMath.round(this.n(3))) - originX), (if circle then 0 else int (JMath.round(this.n(4))) - originY), int (JMath.round(this.n((if circle then 3 else 5)))))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::AddDistanceJoint" || jsw142 = "Physics2::AddRevoluteJointBetweenTwoBodies" || jsw142 = "Physics2::AddPrismaticJoint" || jsw142 = "Physics2::AddPulleyJoint" || jsw142 = "Physics2::AddGearJoint" || jsw142 = "Physics2::AddWheelJoint" || jsw142 = "Physics2::AddWeldJoint" || jsw142 = "Physics2::AddRopeJoint" || jsw142 = "Physics2::AddFrictionJoint" || jsw142 = "Physics2::AddMotorJoint") then
                    let mutable jointId : int = 0
                    if JString.equals("Physics2::AddGearJoint", this.type_) then
                        jointId <- this.state.physics().gear(this)
                    else
                        let mutable partners : ArrayList = (new ArrayList())
                        this.collect(this.p((if JString.equals("Physics2::AddMotorJoint", this.type_) then 2 else 4)), partners)
                        if partners.isEmpty() then
                            jflow <- 100142
                        if jflow = 0 then
                            jointId <- this.state.physics().connect(this.type_, layer, this.sourceLayer(partners), this)
                    if jflow = 0 then
                        let mutable output : string = this.p((this.parameters.Length - 1))
                        if (jointId > 0) && (not (JString.isEmpty(output))) then
                            this.variables.set(this.scene, output, Integer.valueOf(jointId))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::AddMouseJoint") then
                    let mutable handle : int = this.state.physics().mouse(layer, this.n(2), this.n(3), (if JString.isEmpty(this.p(4)) then 500.0 else this.n(4)), (if JString.isEmpty(this.p(5)) then 10.0 else this.n(5)), (if JString.isEmpty(this.p(6)) then 1.0 else this.n(6)))
                    if not (JString.isEmpty(this.p(7))) then
                        this.variables.set(this.scene, this.p(7), Integer.valueOf(handle))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::AddRevoluteJoint") then
                    if not (this.state.physics().ready()) then
                        this.state.afterSeconds(0.0, (new GDInstruction_jAnon1(this)))
                        jflow <- 100142
                    if jflow = 0 then
                        let mutable joint : int = this.state.physics().pivot(layer, this.n(2), this.n(3), JString.equals("yes", this.p(4)), this.n(5), this.n(6), this.n(7), JString.equals("yes", this.p(8)), this.n(9), this.n(10))
                        if not (JString.isEmpty(this.p(11))) then
                            this.variables.set(this.scene, this.p(11), Integer.valueOf(joint))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::SetFixedRotation") then
                    this.state.physics().fixedRotation(layer, (JString.equals("yes", this.p(2)) || Boolean.parseBoolean(this.p(2))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::SetDynamic") then
                    this.state.physics().dynamic(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::SetStatic") then
                    this.state.physics().stationaryMode(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::LinearVelocityX" || jsw142 = "Physics2::LinearVelocityY") then
                    let mutable physics : GDPhysicsWorld = this.state.physics()
                    let mutable velocityX : bool = JString.endsWith(this.type_, "X")
                    let mutable v : float = this.speedValue(physics.velocity(layer, velocityX), 2)
                    physics.velocity(layer, (if velocityX then v else physics.velocity(layer, true)), (if velocityX then physics.velocity(layer, false) else v))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::LinearVelocityAngle") then
                    let mutable radians : float = JMath.toRadians(this.n(2))
                    let mutable velocity : float = this.n(3)
                    this.state.physics().velocity(layer, (velocity * JMath.cos(radians)), (velocity * JMath.sin(radians)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::LinearDamping") then
                    this.state.physics().damping(layer, this.speedValue(this.state.physics().damping(layer), 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::ApplyForce") then
                    this.state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::ApplyPolarImpulse" || jsw142 = "Physics2::ApplyPolarForce") then
                    let mutable forceAngleRadians : float = JMath.toRadians(this.n(2))
                    let mutable magnitude : float = this.n(3)
                    if JString.equals(this.type_, "Physics2::ApplyPolarImpulse") then
                        this.state.physics().impulseAt(layer, (JMath.cos(forceAngleRadians) * magnitude), (JMath.sin(forceAngleRadians) * magnitude), this.n(4), this.n(5))
                    else
                        this.state.physics().forceAt(layer, (JMath.cos(forceAngleRadians) * magnitude), (JMath.sin(forceAngleRadians) * magnitude), this.n(4), this.n(5))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::ApplyTorque") then
                    this.state.physics().torque(layer, this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::ApplyImpulse") then
                    this.state.physics().impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::ApplyImpulseTowardPosition") then
                    this.state.physics().impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Physics2::ApplyForceTowardPosition") then
                    this.state.physics().force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ActivateBehavior") then
                    let mutable enabled : bool = (JString.equals("yes", this.p(2)) || JString.equals("oui", this.p(2))) || Boolean.parseBoolean(this.p(2))
                    if JString.equals("PlatformerObject", this.p(1)) then
                        this.state.platforms.active(layer, enabled)
                    else
                        this.state.enableBehavior(layer, this.p(1), enabled)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PanelSpriteButton::PanelSpriteButton::Activate") then
                    this.state.enableBehavior(layer, "ButtonFSM", ((JString.equals("yes", this.p(1)) || JString.equals("oui", this.p(1))) || Boolean.parseBoolean(this.p(1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") then
                    this.state.enableBehavior(layer, "Joystick", (JString.equals("yes", this.p(1)) || Boolean.parseBoolean(this.p(1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") then
                    if ((box (layer.gdObject) :? SoftJoystickInterface)) && (this.state.startedTouches() > 0) then
                        let mutable id_ : int = this.state.startedId(0)
                        ((box (layer.gdObject) :?> SoftJoystickInterface)).setId(id_)
                        layer.setPosition((this.state.touchCoordinate(id_, true) - (layer.gdObject.width / 2)), (this.state.touchCoordinate(id_, false) - (layer.gdObject.height / 2)), layer.getZP())
                        layer.updateGDObject(0L)
                        this.state.enableBehavior(layer, "Joystick", true)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TileMap::SetAnimationSpeedScale") then
                    layer.tiledScene.speed <- this.adjusted(layer.tiledScene.speed, 1)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TileMap::SetDisplayMode") then
                    layer.tiledScene.mode <- this.s(1)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TileMap::SetLayerIndex") then
                    layer.tiledScene.index <- JR.d2i(float (this.adjusted(float (layer.tiledScene.index), 1)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TileMap::SetTilemapJsonFile") then
                    layer.tiledScene.file <- this.p(1)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TopDownMovementBehavior::IgnoreDefaultControls") then
                    this.state.topDown.ignoreDefaultControls(layer, (JString.equals("yes", this.p(2)) || JString.equalsIgnoreCase("true", this.p(2))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TopDownMovementBehavior::MaxSpeed" || jsw142 = "TopDownMovementBehavior::Deceleration") then
                    let mutable speedSetting : bool = JString.endsWith(this.type_, "::MaxSpeed")
                    let mutable motionSetting : float = this.state.topDown.setting(layer, speedSetting, this.initialMotionSetting)
                    this.state.topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TopDownMovementBehavior::SimulateLeftKey") then
                    this.state.topDown.control(layer, "Left")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TopDownMovementBehavior::SimulateRightKey") then
                    this.state.topDown.control(layer, "Right")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TopDownMovementBehavior::SimulateUpKey") then
                    this.state.topDown.control(layer, "Up")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TopDownMovementBehavior::SimulateDownKey") then
                    this.state.topDown.control(layer, "Down")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TopDownMovementBehavior::SimulateControl") then
                    this.state.topDown.control(layer, this.s(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AdvancedJump::HorizontalDash::SimulateDashKey") then
                    if this.state.enabled(layer, this.p(1)) then
                        this.state.platforms.dash(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AdvancedJump::DiveDash::SimulateDiveKey") then
                    if this.state.enabled(layer, this.p(1)) then
                        this.state.platforms.dive(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey") then
                    this.state.hedgehog.control(layer, "Left")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey") then
                    this.state.hedgehog.control(layer, "Right")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" || jsw142 = "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") then
                    this.state.hedgehog.control(layer, "Jump")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SimulateLeftKey") then
                    this.state.platforms.control(layer, "Left")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SimulateRightKey") then
                    this.state.platforms.control(layer, "Right")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SimulateUpKey") then
                    this.state.platforms.control(layer, "Up")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SimulateDownKey") then
                    this.state.platforms.control(layer, "Down")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SimulateLadderKey") then
                    this.state.platforms.control(layer, "Ladder")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SimulateJumpKey") then
                    this.state.platforms.control(layer, "Jump")
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::StopTween") then
                    this.state.tweens.stop(layer, this.s(2), (JString.equals("yes", this.p(3)) || Boolean.parseBoolean(this.p(3))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::TweenBehavior::AddObjectVariableTween3") then
                    this.state.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state.sceneTime(), JR.d2l(float (((1000.0) * this.n(6)))), (JString.equals("yes", this.p(7)) || Boolean.parseBoolean(this.p(7))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::TweenBehavior::AddObjectOpacityTween3") then
                    this.state.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state.sceneTime(), JR.d2l(float (((1000.0) * this.n(6)))), (JString.equals("yes", this.p(7)) || Boolean.parseBoolean(this.p(7))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::TweenBehavior::AddObjectOpacityTween2" || jsw142 = "Tween::AddObjectOpacityTween") then
                    this.state.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(float ((this.n(5) * (float (((if JString.endsWith(this.type_, "Tween2") then 1000 else 1))))))), ((JString.equals("yes", this.p(6)) || JString.equals("oui", this.p(6))) || Boolean.parseBoolean(this.p(6))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::TweenBehavior::AddObjectScaleTween2" || jsw142 = "Tween::AddObjectScaleTween") then
                    this.state.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), JMath.round((this.n(6) * (float (((if JString.endsWith(this.type_, "Tween2") then 1000 else 1)))))), ((JString.equals("yes", this.p(7)) || JString.equals("oui", this.p(7))) || Boolean.parseBoolean(this.p(7))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::AddObjectAngleTween") then
                    this.state.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(float (this.n(5))), (JString.equals("yes", this.p(6)) || JString.equals("oui", this.p(6))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::TweenBehavior::AddObjectPositionTween2" || jsw142 = "Tween::AddObjectPositionTween") then
                    this.state.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), JR.d2l(float ((this.n(6) * (float (((if JString.endsWith(this.type_, "Tween2") then 1000 else 1))))))), (JString.equals("yes", this.p(7)) || JString.equals("oui", this.p(7))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::TweenBehavior::AddObjectPositionXTween2" || jsw142 = "Tween::TweenBehavior::AddObjectPositionYTween2") then
                    this.state.tweens.start(layer, this.s(2), JString.endsWith(this.type_, "XTween2"), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(float ((this.n(5) * (1000.0)))), ((JString.equals("yes", this.p(6)) || JString.equals("oui", this.p(6))) || Boolean.parseBoolean(this.p(6))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Tween::AddObjectPositionXTween" || jsw142 = "Tween::AddObjectPositionYTween") then
                    this.state.tweens.start(layer, this.s(2), JString.endsWith(this.type_, "XTween"), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(float (this.n(5))), (JString.equals("yes", this.p(6)) || JString.equals("oui", this.p(6))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SetCenter" || jsw142 = "SetCenterX" || jsw142 = "SetCenterY") then
                    let mutable x : int = (if JString.equals(this.type_, "SetCenterY") then layer.getXP() else this.centerPosition(layer.getXP(), layer.gdObject.width, 1))
                    let mutable y : int = (if JString.equals(this.type_, "SetCenterX") then layer.getYP() else this.centerPosition(layer.getYP(), layer.gdObject.height, (if JString.equals(this.type_, "SetCenter") then 3 else 1)))
                    layer.setPosition(x, y, layer.getZP())
                    layer.updateGDObject(0L)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::MaxSpeed") then
                    this.state.platforms.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SpineObject::SpineObject::SetAnimation") then
                    let mutable duration : float32 = float32 (this.adjusted(float (layer.gdObject.animationMixingDuration), 1))
                    if Float.isFinite(duration) then
                        layer.gdObject.animationMixingDuration <- JMath.max(0.0f, duration)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ChangeAnimationSpeedScale" || jsw142 = "AnimatableCapability::AnimatableBehavior::SetSpeedScale") then
                    layer.gdObject.timeScale <- float32 (this.speedValue(float (layer.gdObject.timeScale), (if JString.equals("ChangeAnimationSpeedScale", this.type_) then 1 else 2)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Show" || jsw142 = "Hide") then
                    layer.setVisible(JString.equals(this.type_, "Show"))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PauseAnimation" || jsw142 = "AnimatableCapability::AnimatableBehavior::PauseAnimation") then
                    layer.pauseAnimation()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlayAnimation" || jsw142 = "AnimatableCapability::AnimatableBehavior::PlayAnimation") then
                    layer.animationPaused <- false
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ChangeSprite") then
                    layer.changeFrame(JR.d2i(float (this.n(2))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ChangeAnimation" || jsw142 = "AnimatableCapability::AnimatableBehavior::SetIndex") then
                    let mutable animationOperand : int = (if JString.equals("ChangeAnimation", this.type_) then 2 else 3)
                    if JString.equals("=", this.p((animationOperand - 1))) && JString.startsWith(this.p(animationOperand), "\"") then
                        if layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(animationOperand))) then
                            layer.resetAnimation()
                        jflow <- 100142
                    if jflow = 0 then
                        let mutable oldAnimation : int = layer.gdObject.animation
                        let mutable change : int = JR.d2i(float (this.n(animationOperand)))
                        let mutable nextAnimation : int = 0
                        let jsw148 = this.p((animationOperand - 1))
                        let mutable jfall148 = false
                        if jflow = 0 && (jfall148 || jsw148 = "+") then
                            nextAnimation <- oldAnimation + change
                            jflow <- 100148
                            jfall148 <- true
                        if jflow = 0 && (jfall148 || jsw148 = "-") then
                            nextAnimation <- oldAnimation - change
                            jflow <- 100148
                            jfall148 <- true
                        if jflow = 0 && (jfall148 || jsw148 = "*") then
                            nextAnimation <- oldAnimation * change
                            jflow <- 100148
                            jfall148 <- true
                        if jflow = 0 && (jfall148 || jsw148 = "/") then
                            if change = 0 then
                                jflow <- 1
                            if jflow = 0 then
                                nextAnimation <- JR.idiv(oldAnimation, change)
                                jflow <- 100148
                            jfall148 <- true
                        if jflow = 0 && (jfall148 || not (false || jsw148 = "+" || jsw148 = "-" || jsw148 = "*" || jsw148 = "/")) then
                            nextAnimation <- change
                            jfall148 <- true
                        if jflow = 100148 then jflow <- 0
                        if jflow = 0 then
                            if layer.gdObject.setAnimationByIndex(nextAnimation) then
                                layer.resetAnimation()
                            jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AnimatableCapability::AnimatableBehavior::SetName" || jsw142 = "SetAnimationName") then
                    let mutable nameIndex : int = (if JString.equals(this.type_, "SetAnimationName") then 1 else 3)
                    if layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(nameIndex))) then
                        layer.resetAnimation()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TextContainerCapability::TextContainerBehavior::SetValue") then
                    layer.setText(this.s(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TextInput::TextInputObject::Focus") then
                    GDTextInputFocus.getInstance().focus(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TextInput::TextInputObject::SetText" || jsw142 = "TextObject::String") then
                    layer.setText((if JString.equals("+", this.p(1)) then JR.nn(layer.Text()) + JR.nn(this.s(2)) else this.s(2)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::JumpSpeed") then
                    this.state.platforms.jumpSpeed(layer, this.adjusted(this.state.platforms.jumpSpeed(layer), 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::Gravity") then
                    this.state.platforms.gravity(layer, this.adjusted(this.state.platforms.gravity(layer), 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::MaxFallingSpeed") then
                    this.state.platforms.maxFall(layer, this.adjusted(this.state.platforms.maxFall(layer), 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::JumpSustainTime") then
                    this.state.platforms.sustain(layer, this.adjusted(this.state.platforms.sustain(layer), 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") then
                    this.state.platforms.jumpHeight(layer, this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformerTrajectory::PlatformerEvaluator::DrawJump") then
                    if true then
                        let mutable jumpPainters : ArrayList = (new ArrayList())
                        this.collect(this.p(2), jumpPainters)
                        let jarr149 = JR.toArray(jumpPainters)
                        let mutable ji149 = 0
                        while ji149 < jarr149.Length do
                            let mutable jumpPainter : GDGameLayer = (box (jarr149.[ji149]) :?> GDGameLayer)
                            ji149 <- ji149 + 1
                            if (box (jumpPainter.primitiveDrawing) :? GDPrimitiveDrawing) then
                                this.state.platforms.drawJump(layer, (box (jumpPainter.primitiveDrawing) :?> GDPrimitiveDrawing))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PrimitiveDrawing::Drawer::ClearShapes") then
                    if (box (layer.primitiveDrawing) :? GDPrimitiveDrawing) then
                        ((box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)).clearShapes()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SetCanJump") then
                    this.state.platforms.allowJump(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PlatformBehavior::SimulateControl") then
                    this.state.platforms.control(layer, this.s(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ChangeLayer") then
                    if true then
                        let mutable destination : string = this.s(1)
                        let mutable anyType : GDObject = layer.gdObject
                        if JString.equals(destination, anyType.gdLayerName) then
                            jflow <- 100142
                        if jflow = 0 then
                            let mutable offset : int = this.state.layerDepthOffset(destination)
                            anyType.gdLayerName <- destination
                            if (offset > 200) || (anyType.placementDepthBase > 200) then
                                let mutable logical : int = anyType.zOrder - anyType.placementDepthBase
                                anyType.placementDepthBase <- offset
                                anyType.zOrder <- logical + offset
                                if layer.getZP() <> anyType.zOrder then
                                    layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder)
                                    this.state.updateDepth(layer)
                            jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SetXY" || jsw142 = "MettreXY") then
                    if JString.equals("+", this.p(1)) && JString.equals("+", this.p(3)) then
                        this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        jflow <- 100142
                    if jflow = 0 then
                        let mutable nextX : int = JR.d2i(float ((this.n(2) * (float (((if JString.equals("*", this.p(1)) then layer.gdObject.X() else 1)))))))
                        let mutable nextY : int = JR.d2i(float ((this.n(4) * (float (((if JString.equals("*", this.p(3)) then layer.gdObject.Y() else 1)))))))
                        layer.gdObject.setX(nextX)
                        layer.gdObject.setY(nextY)
                        layer.updatePosition()
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SetX" || jsw142 = "SetY" || jsw142 = "MettreX" || jsw142 = "MettreY") then
                    let mutable horizontal : bool = JString.equals(this.type_, "MettreX") || JString.equals(this.type_, "SetX")
                    let mutable current : int = (if horizontal then layer.gdObject.X() else layer.gdObject.Y())
                    let mutable operand : float = this.n(2)
                    let mutable result : int = 0
                    let jsw150 = this.p(1)
                    let mutable jfall150 = false
                    if jflow = 0 && (jfall150 || jsw150 = "=" || jsw150 = "") then
                        result <- JR.d2i(float (operand))
                        jflow <- 100150
                        jfall150 <- true
                    if jflow = 0 && (jfall150 || jsw150 = "+") then
                        result <- JR.d2i(float (((float (current)) + operand)))
                        jflow <- 100150
                        jfall150 <- true
                    if jflow = 0 && (jfall150 || jsw150 = "-") then
                        result <- JR.d2i(float (((float (current)) - operand)))
                        jflow <- 100150
                        jfall150 <- true
                    if jflow = 0 && (jfall150 || jsw150 = "*") then
                        result <- JR.d2i(float (((float (current)) * operand)))
                        jflow <- 100150
                        jfall150 <- true
                    if jflow = 0 && (jfall150 || jsw150 = "/") then
                        if operand = (0.0) then
                            jflow <- 1
                        if jflow = 0 then
                            result <- JR.d2i(float (((float (current)) / operand)))
                            jflow <- 100150
                        jfall150 <- true
                    if jflow = 0 && (jfall150 || not (false || jsw150 = "=" || jsw150 = "" || jsw150 = "+" || jsw150 = "-" || jsw150 = "*" || jsw150 = "/")) then
                        raise ((new JIllegalArgumentException(this.p(1))))
                        jfall150 <- true
                    if jflow = 100150 then jflow <- 0
                    if jflow = 0 then
                        if horizontal then
                            layer.gdObject.setX(result)
                        else
                            layer.gdObject.setY(result)
                        layer.updatePosition()
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "VideoAction::Play") then
                    layer.gdObject.video.play()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "VideoAction::Pause") then
                    layer.gdObject.video.pause()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "VideoAction::Mute") then
                    layer.gdObject.video.mute((JString.equalsIgnoreCase("yes", this.p(1)) || JString.equalsIgnoreCase("true", this.p(1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "VideoAction::Loop") then
                    layer.gdObject.video.loop((JString.equalsIgnoreCase("yes", this.p(1)) || JString.equalsIgnoreCase("true", this.p(1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "VideoAction::SetVolume") then
                    layer.gdObject.video.volume(this.adjusted(layer.gdObject.video.volume(), 1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "VideoAction::SetTime") then
                    layer.gdObject.video.seek(this.adjusted(layer.gdObject.video.time(), 1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ModVarObjet" || jsw142 = "SetNumberObjectVariable") then
                    let mutable field : string = (if JString.contains(this.p(1), "[") then this.structurePath(this.p(1)) else this.p(1))
                    let mutable number : float = this.n(3)
                    let mutable priorNumber : float = (if JString.equals("=", this.p(2)) || (not (this.variables.has(layer.gdObject, field))) then 0.0 else ((box (this.variables.get(layer.gdObject, field)) :?> Number)).doubleValue())
                    let mutable updated : float = 0.0
                    let jsw151 = this.p(2)
                    let mutable jfall151 = false
                    if jflow = 0 && (jfall151 || jsw151 = "+") then
                        updated <- priorNumber + number
                        jflow <- 100151
                        jfall151 <- true
                    if jflow = 0 && (jfall151 || jsw151 = "-") then
                        updated <- priorNumber - number
                        jflow <- 100151
                        jfall151 <- true
                    if jflow = 0 && (jfall151 || jsw151 = "*") then
                        updated <- priorNumber * number
                        jflow <- 100151
                        jfall151 <- true
                    if jflow = 0 && (jfall151 || jsw151 = "/") then
                        if number = (0.0) then
                            jflow <- 1
                        if jflow = 0 then
                            updated <- priorNumber / number
                            jflow <- 100151
                        jfall151 <- true
                    if jflow = 0 && (jfall151 || not (false || jsw151 = "+" || jsw151 = "-" || jsw151 = "*" || jsw151 = "/")) then
                        updated <- number
                        jfall151 <- true
                    if jflow = 100151 then jflow <- 0
                    if jflow = 0 then
                        this.variables.set(layer.gdObject, field, Double.valueOf(updated))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Bounce::Bounce::BounceOff" || jsw142 = "Bounce::Bounce::BounceOffHorizontally" || jsw142 = "Bounce::Bounce::BounceOffVertically") then
                    this.bounce(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") then
                    layer.control().setMaximum(this.adjusted(layer.control().maximum(), 1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") then
                    if layer.viewControl.isMeter() then
                        layer.control().setValue(this.adjusted(layer.control().value(), 1))
                        jflow <- 100142
                    if jflow = 0 then
                        layer.setBarValue(this.adjusted(layer.barValue(), 1))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ResourceBar::ResourceBar::SetValue") then
                    layer.setBarValue(this.adjusted(layer.barValue(), 1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AbilityBar::AbilityBar::AddAbility") then
                    layer.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), JR.d2i(float (this.n(6))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AbilityBar::AbilityBar::SetLocked") then
                    layer.abilities.lock(this.s(1), ((JString.equals("yes", this.p(2)) || JString.equals("oui", this.p(2))) || Boolean.parseBoolean(this.p(2))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AbilityBar::AbilityBar::SetHighlighted") then
                    layer.abilities.highlight(this.s(1), ((JString.equals("yes", this.p(2)) || JString.equals("oui", this.p(2))) || Boolean.parseBoolean(this.p(2))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AbilityBar::AbilityBar::ResetAllCooldowns") then
                    layer.abilities.reset()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ScoreCounter::ScoreCounter::SetScore") then
                    layer.setScore(this.adjusted(layer.score(), 1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PanelSpriteButton::PanelSpriteButton::SetLabelText") then
                    if layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(1))) then
                        layer.resetAnimation()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TextObject::Text::SetFontSize") then
                    layer.textStyle().fontPixels <- this.adjusted(layer.textStyle().fontPixels, 1)
                    layer.textStyle().refreshDimensions()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TextObject::Scale") then
                    layer.textStyle().fontScale <- JMath.abs(this.adjusted(layer.textStyle().fontScale, 1))
                    layer.textStyle().refreshDimensions()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TextObject::WrappingWidth") then
                    layer.textStyle().naturalWrap <- this.adjusted(layer.textStyle().naturalWrap, 1)
                    layer.textStyle().refreshDimensions()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "BBText::SetWrappingWidth") then
                    layer.textStyle().wrap <- JMath.max(0, JR.d2i(float (this.adjusted(float (layer.textStyle().wrap), 1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "BBText::SetColor") then
                    layer.textStyle().color <- GDRichText.rgb(this.s(1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects") then
                    this.orbit(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ScalableCapability::ScalableBehavior::SetY" || jsw142 = "ChangeScaleHeight") then
                    layer.gdObject.scaleY <- float32 (JMath.max(0.0, this.adjusted(float (layer.gdObject.scaleY), (if JString.equals(this.type_, "ChangeScaleHeight") then 1 else 2))))
                    layer.setScalable()
                    layer.updateGDObject(0L)
                    layer.updateSize()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ScalableCapability::ScalableBehavior::SetX" || jsw142 = "ChangeScaleWidth") then
                    layer.setScaleWidth(float32 (JMath.max(0.0, this.adjusted(float (layer.gdObject.scaleX), (if JString.equals(this.type_, "ChangeScaleWidth") then 1 else 2)))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ChangeScale") then
                    let mutable scaleValue : float32 = float32 (this.n(2))
                    layer.gdObject.scaleX <- scaleValue
                    layer.gdObject.scaleY <- scaleValue
                    layer.updateSize()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "LevelSelector::LevelSelector::SetUnlockedLevelCount") then
                    layer.selector.unlocked <- JR.d2i(float (this.adjusted(float (layer.selector.unlocked), 1)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "LevelSelector::LevelSelector::SetStarsFromArray") then
                    let mutable starPath : string = this.structurePath(this.p(1))
                    let mutable stars : obj = this.variables.get(this.owner(starPath), starPath)
                    if (box (stars) :? obj[]) then
                        layer.selector.setStars((box (stars) :?> obj[]))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "LevelSelector::LevelSelector::GoToPageOfLevel") then
                    layer.selector.goToLevel(JR.d2i(float (this.n(1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SetZOrder" || jsw142 = "ChangePlan") then
                    let mutable operandZ : float = this.n(2)
                    layer.gdObject.zOrder <- JR.d2i(float (((if JString.equals("+", this.p(1)) then (float (layer.gdObject.zOrder)) + operandZ else (if JString.equals("-", this.p(1)) then (float (layer.gdObject.zOrder)) - operandZ else operandZ)))))
                    if JString.equals("=", this.p(1)) then
                        layer.gdObject.zOrder <- layer.gdObject.zOrder + layer.gdObject.placementDepthBase
                    if layer.getZP() <> layer.gdObject.zOrder then
                        layer.moveDXYZ(0, 0, (layer.gdObject.zOrder - layer.getZP()))
                        this.state.updateDepth(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Health::Health::Hit") then
                    let mutable hitArgs : obj[] = ([| this.healthDefaults; layer; this.p(1); Double.valueOf(this.n(2)); this.p(3); this.p(4) |] : obj[])
                    ignore (((box (this.behaviorExpressions.get(this.type_)) :?> GDNode)).processExtensionParams(hitArgs, (Array.zeroCreate<int> (6)), (Array.zeroCreate<int64> (6)), (Array.zeroCreate<float32> (6))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Health::Health::SetHealth") then
                    let mutable healthArgs : obj[] = ([| ""; layer; this.p(1); Double.valueOf(this.n(2)) |] : obj[])
                    ignore (((box (this.behaviorExpressions.get(this.type_)) :?> GDNode)).processExtensionParams(healthArgs, (Array.zeroCreate<int> (4)), (Array.zeroCreate<int64> (4)), (Array.zeroCreate<float32> (4))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Turret::Turret::MoveClockwise") then
                    layer.gdObject.turret(this.p(1)).moveClockwise()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Turret::Turret::MoveCounterClockwise") then
                    layer.gdObject.turret(this.p(1)).moveCounterClockwise()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Turret::Turret::MoveToward") then
                    layer.gdObject.turret(this.p(1)).moveToward(layer.gdObject, this.n(2), this.n(3), this.n(4))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Turret::Turret::SetAimingAngleToward") then
                    layer.gdObject.turret(this.p(1)).aimToward(layer, this.n(2), this.n(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Turret::Turret::SetAimingAngle") then
                    layer.gdObject.turret(this.p(1)).aim(layer, this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PutAroundObject") then
                    if true then
                        let mutable centers : ArrayList = (new ArrayList())
                        this.collect(this.p(1), centers)
                        if centers.isEmpty() then
                            jflow <- 100142
                        if jflow = 0 then
                            let mutable pivot : GDObject = this.sourceLayer(centers).gdObject
                            let mutable radius : float = this.n(2)
                            let mutable bearing : float = JMath.toRadians(this.n(3))
                            layer.setPosition((int (JMath.round(((float (pivot.CenterX())) + (radius * JMath.cos(bearing))))) - (layer.gdObject.width / 2)), (int (JMath.round(((float (pivot.CenterY())) + (radius * JMath.sin(bearing))))) - (layer.gdObject.height / 2)), layer.getZP())
                            layer.updateGDObject(0L)
                            jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PutAroundPosition") then
                    if true then
                        let mutable radius : float = this.n(3)
                        let mutable bearing : float = JMath.toRadians(this.n(4))
                        layer.setPosition((int (JMath.round((this.n(1) + (radius * JMath.cos(bearing))))) - (layer.gdObject.width / 2)), (int (JMath.round((this.n(2) + (radius * JMath.sin(bearing))))) - (layer.gdObject.height / 2)), layer.getZP())
                        layer.updateGDObject(0L)
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MagneticEffect::MagneticEffect::StopAttraction") then
                    ignore (this.state.attracted.remove(layer))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MagneticEffect::MagneticEffect::Attraction") then
                    let mutable magnets : ArrayList = (new ArrayList())
                    this.collect(this.p(2), magnets)
                    if magnets.isEmpty() then
                        jflow <- 100142
                    if jflow = 0 then
                        let mutable magnet : GDGameLayer = this.sourceLayer(magnets)
                        let mutable magneticX : float = float (magnet.gdObject.CenterX() - layer.gdObject.CenterX())
                        let mutable magneticY : float = float (magnet.gdObject.CenterY() - layer.gdObject.CenterY())
                        let mutable separation : float = JMath.hypot(magneticX, magneticY)
                        if separation < this.n(3) then
                            ignore (this.state.attracted.put(layer, true))
                        if this.state.attracted.containsKey(layer) then
                            if (separation = (0.0)) || GDInstruction.intersects(layer, magnet) then
                                this.state.eventForces.stop(layer)
                            else
                                let mutable speed : float = this.n(4)
                                if Double.isFinite(speed) then
                                    this.state.eventForces.impulse(layer, JMath.toDegrees(JMath.atan2(magneticY, magneticX)), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta)
                            if ((not (JString.equals("yes", this.p(5)))) && (not (Boolean.parseBoolean(this.p(5))))) && (separation >= this.n(3)) then
                                ignore (this.state.attracted.remove(layer))
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "RectangleMovement::RectangleMovement::ToogleClockwise") then
                    layer.rectanglePath.toggle()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "RectangleMovement::RectangleMovement::TeleportToCorner") then
                    layer.rectanglePath.corner(this.s(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "RectangleMovement::RectangleMovement::SetLeft" || jsw142 = "RectangleMovement::RectangleMovement::SetRight" || jsw142 = "RectangleMovement::RectangleMovement::SetTop" || jsw142 = "RectangleMovement::RectangleMovement::SetBottom" || jsw142 = "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" || jsw142 = "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration") then
                    ignore (layer.rectanglePath.set(JString.substring(this.type_, (JString.lastIndexOf(this.type_, int (':')) + 1)), this.n(2)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "CurvedMovement::SpeedPathMovement::SetPath") then
                    this.state.curves.assign(layer, this.s(2), (JString.equals("yes", this.p(4)) || JString.equals("true", this.p(4))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "CurvedMovement::SpeedPathMovement::SetPositionOnPath") then
                    this.state.curves.position(layer, this.n(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "CurvedMovement::SpeedPathMovement::AccelarateAt") then
                    this.state.curves.accelerate(layer, this.n(2), this.n(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TourneVers" || jsw142 = "AddForceTowardObject" || jsw142 = "AddForceVers") then
                    let mutable destinations : ArrayList = (new ArrayList())
                    this.collect(this.p(1), destinations)
                    if destinations.isEmpty() then
                        jflow <- 100142
                    if jflow = 0 then
                        let mutable target : GDObject = ((box (destinations.get(0)) :?> GDGameLayer)).gdObject
                        let mutable heading : float = JMath.toDegrees(JMath.atan2(float (target.CenterY() - layer.gdObject.CenterY()), float (target.CenterX() - layer.gdObject.CenterX())))
                        if JString.equals("TourneVers", this.type_) then
                            if (target.CenterX() <> layer.gdObject.CenterX()) || (target.CenterY() <> layer.gdObject.CenterY()) then
                                layer.gdObject.setAngle(int16 (JMath.round(heading)), layer)
                            jflow <- 100142
                        if jflow = 0 then
                            if this.n(3) = (0.0) then
                                this.state.eventForces.impulse(layer, heading, this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                            elif JString.equals(this.type_, "AddForceTowardObject") && JString.equals("1", this.p(3)) then
                                this.state.eventForces.add(layer, heading, this.n(2))
                            else
                                layer.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3))
                            jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AddForceAL") then
                    if ((this.accumulatedForce || this.createdOrbitTarget) || JString.contains(this.p(2), ".Value(")) && (this.n(3) <> (0.0)) then
                        this.state.eventForces.add(layer, this.n(1), this.n(2))
                    elif (this.n(3) = (0.0)) && (not (JString.contains(this.p(1), "LinearVelocityAngle("))) then
                        this.state.eventForces.impulse(layer, this.n(1), this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    else
                        layer.AddForceUsingPolarCoordinates((if JString.contains(this.p(1), "LinearVelocityAngle(") then float (layer.linearVelocityAngle()) else this.n(1)), this.n(2), this.n(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AddForceXY") then
                    let mutable forceX : float = this.n(1)
                    let mutable forceY : float = this.n(2)
                    if JString.equals("1", this.p(3)) then
                        this.state.eventForces.setVelocity(layer, forceX, forceY)
                    else
                        this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex())
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Delete") then
                    if this.unlinkOnDelete then
                        GDInstruction.unlinkAll(layer)
                    this.state.forgetStroke(layer)
                    ignore (this.state.flock.remove(layer))
                    layer.setDestroyed(true)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PauseObjectTimer" || jsw142 = "UnPauseObjectTimer") then
                    this.state.pauseObjectTimer(layer, this.s(1), JString.equals("PauseObjectTimer", this.type_))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "RemoveObjectTimer") then
                    this.state.removeObjectTimer(layer, this.s(1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ResetObjectTimer") then
                    this.state.resetObjectTimer(layer, this.s(1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "DrawPathfinding::DrawPathfinding::DrawPathfinding") then
                    layer.pathOverlay <- this.state.paths
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PathfindingBehavior::MaxSpeed") then
                    this.state.paths.setSpeedLimit(layer, this.adjusted(this.state.paths.limit(layer), 2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "CharacterMovement::ChooseAnimationDirection") then
                    let mutable walking : bool = this.state.topDown.moving(layer)
                    let mutable navigating : bool = this.state.enabled(layer, this.p(2)) && (this.state.navigation.distanceSquared(layer) > 9)
                    this.state.enableBehavior(layer, this.p(4), walking)
                    this.state.enableBehavior(layer, this.p(5), navigating)
                    if ((not (walking)) && (not (navigating))) && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle")) then
                        layer.resetAnimation()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "NavMeshPathfinding::MoveTo") then
                    if this.state.enabled(layer, this.p(1)) then
                        this.state.navigation.destination(layer, int (JMath.round(this.n(2))), int (JMath.round(this.n(3))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PathfindingBehavior::SetDestination") then
                    this.state.paths.destination(layer, JR.d2i(float (this.n(3))), JR.d2i(float (this.n(4))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") then
                    if not (this.creationBindings.isEmpty()) then
                        this.state.activateJoystick(layer, (box (this.creationBindings.get(0)) :?> GDExtensionObjectList))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "RotateTowardAngle") then
                    let mutable fromAngle : float = float (layer.gdObject.Angle())
                    let mutable angleDistance : float = JMath.IEEEremainder((this.n(1) - fromAngle), 360.0)
                    let mutable turnLimit : float = (if this.n(2) = (0.0) then 180.0 else JMath.abs(this.n(2)) * this.util.TimeDelta())
                    layer.gdObject.setAngle(int16 (JMath.round((fromAngle + JMath.max(-(turnLimit), JMath.min(turnLimit, angleDistance))))), layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TiledUnitsBar::TiledUnitsBar::SetValue") then
                    layer.setUnits(this.n(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TiledSpriteObject::XOffset") then
                    layer.textureOffsetX <- this.adjusted(layer.textureOffsetX, 1)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TiledSpriteObject::YOffset") then
                    layer.textureOffsetY <- this.adjusted(layer.textureOffsetY, 1)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SeparateFromObjects") then
                    let mutable barriers : ArrayList = (new ArrayList())
                    this.collect(this.p(1), barriers)
                    let jarr152 = JR.toArray(barriers)
                    let mutable ji152 = 0
                    while ji152 < jarr152.Length do
                        let mutable barrier : GDGameLayer = (box (jarr152.[ji152]) :?> GDGameLayer)
                        ji152 <- ji152 + 1
                        if (not (JR.same(barrier, layer))) && (not (barrier.isDestroyed())) then
                            if this.state.navigation.containsObstacle(barrier) then
                                this.state.topDown.useNavigationCollision(layer)
                            else
                                this.state.topDown.separate(layer, barrier)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "AddForceTowardPosition") then
                    let mutable aimX : float = this.n(1) - (float (layer.gdObject.CenterX()))
                    let mutable aimY : float = this.n(2) - (float (layer.gdObject.CenterY()))
                    if (aimX <> (0.0)) || (aimY <> (0.0)) then
                        let mutable targetHeading : float = JMath.toDegrees(JMath.atan2(aimY, aimX))
                        if JString.equals("1", this.p(4)) then
                            this.state.eventForces.add(layer, targetHeading, this.n(3))
                        else
                            this.state.eventForces.impulse(layer, targetHeading, this.n(3), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TourneVersPos" || jsw142 = "RotateTowardPosition") then
                    let mutable dx : float = (this.n(1) - (float (layer.gdObject.X()))) - ((float (layer.gdObject.width)) * 0.5)
                    let mutable dy : float = (this.n(2) - (float (layer.gdObject.Y()))) - ((float (layer.gdObject.height)) * 0.5)
                    if (dx <> (0.0)) || (dy <> (0.0)) then
                        let mutable destination : float = JMath.toDegrees(JMath.atan2(dy, dx))
                        let mutable speed : float = JMath.abs(this.n(3))
                        let mutable limit : float = (if speed = (0.0) then 180.0 else speed * this.util.TimeDelta())
                        let mutable rotation : float = JMath.IEEEremainder((destination - (float (layer.gdObject.Angle()))), 360.0)
                        let mutable angle : float = (float (layer.gdObject.Angle())) + JMath.max(-(limit), JMath.min(limit, rotation))
                        layer.gdObject.setAngle(int16 (JMath.round(angle)), layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") then
                    let mutable setting : string = (if (this.parameters.Length > 2) && (not (JString.isEmpty(this.p(2)))) then this.p(2) else this.p(1))
                    this.state.setSwitch(layer, (JString.equalsIgnoreCase("yes", setting) || Boolean.parseBoolean(setting)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "DraggablePhysics::DraggablePhysics::SetMouseButton") then
                    this.state.physics().dragButton(layer, this.s(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "DraggablePhysics::DraggablePhysics::ReleaseDrag") then
                    this.state.physics().release(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "DraggablePhysics::DraggablePhysics::SetMaxForce" || jsw142 = "DraggablePhysics::DraggablePhysics::SetFrequency" || jsw142 = "DraggablePhysics::DraggablePhysics::SetDamping") then
                    this.state.physics().dragSetting(layer, JString.substring(this.type_, (JString.lastIndexOf(this.type_, "::") + 2)), this.n(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "FaceForward::FaceForward::SetRotationSpeed") then
                    this.variables.set(layer.gdObject, (JR.nn(JR.nn("__behavior.") + JR.nn(this.p(1))) + JR.nn(".RotationSpeed")), Double.valueOf(this.n(2)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PanelSpriteSlider::PanelSpriteSlider::SetValue") then
                    ignore (this.state.panelControls.set(layer, this.n(2)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PanelSpriteSlider::PanelSpriteSlider::Activate") then
                    this.state.enableBehavior(layer, "PanelSpriteSlider", ((JString.equals("yes", this.p(1)) || JString.equals("oui", this.p(1))) || Boolean.parseBoolean(this.p(1))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Checkbox::Checkbox::SetChecked") then
                    layer.control().setChecked(this.copySetting(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "DraggableSliderControl::DraggableSliderControl::SetValue") then
                    let mutable inputValue : float = JMath.min(this.n(2), ((box (this.state.sliderMaximum.getOrDefault(layer, Double.valueOf(Double.MAX_VALUE))) :?> Double)).doubleValue())
                    ignore (this.state.sliderValues.put(layer, Double.valueOf(inputValue)))
                    if this.state.hasViewControl(layer) then
                        layer.control().setValue(inputValue)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "DraggableSliderControl::DraggableSliderControl::SetValueMax") then
                    if true then
                        let mutable maximum : float = this.n(2)
                        ignore (this.state.sliderMaximum.put(layer, Double.valueOf(maximum)))
                        ignore (this.state.sliderValues.put(layer, Double.valueOf(JMath.min(maximum, ((box (this.state.sliderValues.getOrDefault(layer, Double.valueOf(0.0))) :?> Double)).doubleValue()))))
                        if this.state.hasViewControl(layer) then
                            layer.control().setMaximum(maximum)
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "BitmapText::SetTint") then
                    layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "BitmapText::BitmapTextObject::SetText") then
                    layer.bitmapText.setText((JR.nn(((if JString.equals("+", this.p(1)) then layer.bitmapText.text() else ""))) + JR.nn(this.s(2))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "BehaviorRemapper::RemapForPlatformer::SetCustom") then
                    this.state.platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Recolorizer::SpriteRecolorizer::Recolorize" || jsw142 = "Recolorizer::PanelSpriteRecolorizer::Recolorize" || jsw142 = "Recolorizer::TiledSpriteRecolorizer::Recolorize") then
                    this.recolor(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Recolorizer::SpriteRecolorizer::ResetColor" || jsw142 = "Recolorizer::PanelSpriteRecolorizer::ResetColor" || jsw142 = "Recolorizer::TiledSpriteRecolorizer::ResetColor") then
                    layer.recolorizer <- GDRecolorizer.EMPTY
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ChangeColor") then
                    let mutable tint : int = (if JString.contains(this.p(1), "RandomColor::") then (0xff000000 ||| this.util.Random(0xffffff)) else GDInstruction.tintColor(this.s(1)))
                    layer.gdObject.basicColor <- this.util.createTint(tint)
                    layer.setBasicColor(layer.gdObject.basicColor)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ResizableCapability::ResizableBehavior::SetWidth" || jsw142 = "ResizableCapability::ResizableBehavior::SetHeight") then
                    let mutable changeWidth : bool = JString.endsWith(this.type_, "::SetWidth")
                    let mutable dimension : int = JMath.max(0, int (JMath.round(this.adjusted(float ((if changeWidth then layer.gdObject.width else layer.gdObject.height)), 2))))
                    layer.gdObject.updateSize((if changeWidth then dimension else layer.gdObject.width), (if changeWidth then layer.gdObject.height else dimension))
                    layer.updateSize()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "TiledSpriteObject::Width") then
                    layer.gdObject.updateSize(JMath.max(0, int (JMath.round(this.adjusted(float (layer.gdObject.width), 1)))), layer.gdObject.height)
                    layer.updateSize()
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "OpacityCapability::OpacityBehavior::SetValue" || jsw142 = "TiledSpriteObject::SetOpacity" || jsw142 = "PanelSpriteButton::PanelSpriteButton::SetOpacity" || jsw142 = "BitmapText::BitmapTextObject::SetOpacity" || jsw142 = "Opacity") then
                    let mutable operatorIndex : int = (if JString.equals(this.type_, "OpacityCapability::OpacityBehavior::SetValue") then 2 else 1)
                    let mutable value : float = this.n((operatorIndex + 1))
                    let mutable opacity : float = 0.0
                    let jsw153 = this.p(operatorIndex)
                    let mutable jfall153 = false
                    if jflow = 0 && (jfall153 || jsw153 = "+") then
                        opacity <- (float (layer.gdObject.opacity)) + value
                        jflow <- 100153
                        jfall153 <- true
                    if jflow = 0 && (jfall153 || jsw153 = "-") then
                        opacity <- (float (layer.gdObject.opacity)) - value
                        jflow <- 100153
                        jfall153 <- true
                    if jflow = 0 && (jfall153 || jsw153 = "*") then
                        opacity <- (float (layer.gdObject.opacity)) * value
                        jflow <- 100153
                        jfall153 <- true
                    if jflow = 0 && (jfall153 || jsw153 = "/") then
                        opacity <- (if value = (0.0) then float (layer.gdObject.opacity) else (float (layer.gdObject.opacity)) / value)
                        jflow <- 100153
                        jfall153 <- true
                    if jflow = 0 && (jfall153 || not (false || jsw153 = "+" || jsw153 = "-" || jsw153 = "*" || jsw153 = "/")) then
                        opacity <- value
                        jfall153 <- true
                    if jflow = 100153 then jflow <- 0
                    if jflow = 0 then
                        layer.gdObject.opacity <- float32 (JMath.max(0.0, JMath.min(255.0, opacity)))
                        layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ScalableCapability::ScalableBehavior::SetValue") then
                    let mutable scale : float32 = float32 (this.adjusted(float (layer.gdObject.scaleX), 2))
                    layer.gdObject.scaleX <- scale
                    layer.gdObject.scaleY <- scale
                    layer.setScalable()
                    layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Rotate") then
                    this.state.eventForces.rotate(layer, (this.n(1) * this.util.TimeDelta()))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ChangeDirection" || jsw142 = "SetAngle") then
                    let mutable delta : float = this.n(2)
                    let mutable previous : int16 = layer.gdObject.Angle()
                    layer.gdObject.setAngle(int16 (JR.d2i(float (((if JString.equals("+", this.p(1)) then (float (previous)) + delta else (if JString.equals("-", this.p(1)) then (float (previous)) - delta else delta)))))), layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Arreter" || jsw142 = "ClearForces") then
                    this.state.eventForces.stop(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SetStringObjectVariable") then
                    let mutable prefix : string = (if JString.equals("+", this.p(2)) && this.variables.has(layer.gdObject, this.p(1)) then this.variables.get(layer.gdObject, this.p(1)).ToString() else "")
                    this.variables.set(layer.gdObject, this.p(1), (JR.nn(prefix) + JR.nn(this.s(3))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "CancellableDraggable::CancellableDraggable::CancelLastDragging" || jsw142 = "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") then
                    if (this.selection.size() = 1) || this.state.dropped(layer) then
                        let mutable milliseconds : float = this.n(2) * (float (((if JString.endsWith(this.type_, "DraggingS") then 1000 else 1))))
                        this.state.cancelDrag(layer, JMath.round(milliseconds), this.s(3))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Sticker::Sticker::Unstick") then
                    this.state.unstick(layer)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "Sticker::Sticker::Stick") then
                    let mutable bases : ArrayList = (new ArrayList())
                    this.collect(this.p(2), bases)
                    if not (bases.isEmpty()) then
                        let mutable base_ : GDGameLayer = this.sourceLayer(bases)
                        if (this.instanceFilters.Length > 0) && (bases.size() > 1) then
                            let jarr154 = JR.toArray(bases)
                            let mutable ji154 = 0
                            while jflow = 0 && (ji154 < jarr154.Length) do
                                let mutable candidate : GDGameLayer = (box (jarr154.[ji154]) :?> GDGameLayer)
                                ji154 <- ji154 + 1
                                if GDInstruction.intersects(layer, candidate) then
                                    base_ <- candidate
                                    jflow <- 100154
                                if jflow = 200154 then jflow <- 0
                            if jflow = 100154 then jflow <- 0
                        if jflow = 0 then
                            this.state.stick(layer, base_)
                    if jflow = 0 then
                        jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "SetObjectVariableAsBoolean" || jsw142 = "SetBooleanObjectVariable") then
                    if JString.equalsIgnoreCase("Toggle", this.p(2)) then
                        this.toggle(layer.gdObject, this.p(1))
                    else
                        this.variables.set(layer.gdObject, this.p(1), Boolean.valueOf((Boolean.parseBoolean(this.p(2)) || JString.equals("yes", this.p(2)))))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ToggleObjectVariableAsBoolean") then
                    this.toggle(layer.gdObject, this.p(1))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PushStringToObjectVariable") then
                    this.variables.pushString(layer.gdObject, this.p(1), this.s(2))
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "ObjectVariableRemoveAt") then
                    this.variables.resize(layer.gdObject, this.p(1), JR.d2i(float (this.n(2))), 0.0, false)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || jsw142 = "PushNumberToObjectVariable") then
                    this.variables.resize(layer.gdObject, this.p(1), 0, this.n(2), true)
                    jflow <- 100142
                    jfall142 <- true
                if jflow = 0 && (jfall142 || not (false || jsw142 = "PlayingCard::PlayingCard::SetCardId" || jsw142 = "GamepadTester::GamepadTester::SetPlayerId" || jsw142 = "Player::PlayerBehavior::PutBomb" || jsw142 = "Player::PlayerBehavior::AllowToWalkOnBomb" || jsw142 = "Player::PlayerBehavior::SeparateFromBomb" || jsw142 = "ObjectStack::ObjectStack::MoveInto" || jsw142 = "ObjectStack::ObjectStack::AddOnTop" || jsw142 = "ObjectStack::ObjectStack::Remove" || jsw142 = "ObjectStack::ObjectStack::Clear" || jsw142 = "ObjectStack::ObjectStack::Shuffle" || jsw142 = "ThreeDFlip::ThreeDFlip::Flip" || jsw142 = "ThreeDFlip::ThreeDFlip::FlipToSecond" || jsw142 = "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity" || jsw142 = "ObjectSpawner::ObjectSpawner::SetSpawnPeriod" || jsw142 = "ObjectSpawner::ObjectSpawner::SpawnObject" || jsw142 = "FlipX" || jsw142 = "FlippableCapability::FlippableBehavior::FlipX" || jsw142 = "FlippableCapability::FlippableBehavior::FlipY" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::ClearField" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetCellWidth" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetCellHeight" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetFillOutside" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetThreshold" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::MergeField" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::TransformField" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::FloodFrom" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom" || jsw142 = "Territory::Territory::Initialize" || jsw142 = "PathPainter::PathPainter::DrawPathOnField" || jsw142 = "PathPainter::PathPainter::Abort" || jsw142 = "PathPainter::PathPainter::Reset" || jsw142 = "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::ClampField" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::SetGridValue" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::AddHill" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::AddLine" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::AddDisk" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::MaskDisk" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::DrawField" || jsw142 = "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes" || jsw142 = "SnapToGrid::SnapObjectToVirtualGrid" || jsw142 = "PrimitiveDrawing::OutlineOpacity" || jsw142 = "PrimitiveDrawing::OutlineSize" || jsw142 = "PrimitiveDrawing::Rectangle" || jsw142 = "PrimitiveDrawing::FillOpacity" || jsw142 = "PrimitiveDrawing::OutlineColor" || jsw142 = "PrimitiveDrawing::FillColor" || jsw142 = "PrimitiveDrawing::LineV2" || jsw142 = "PrimitiveDrawing::Line" || jsw142 = "PrimitiveDrawing::Circle" || jsw142 = "Physics2::AddDistanceJoint" || jsw142 = "Physics2::AddRevoluteJointBetweenTwoBodies" || jsw142 = "Physics2::AddPrismaticJoint" || jsw142 = "Physics2::AddPulleyJoint" || jsw142 = "Physics2::AddGearJoint" || jsw142 = "Physics2::AddWheelJoint" || jsw142 = "Physics2::AddWeldJoint" || jsw142 = "Physics2::AddRopeJoint" || jsw142 = "Physics2::AddFrictionJoint" || jsw142 = "Physics2::AddMotorJoint" || jsw142 = "Physics2::AddMouseJoint" || jsw142 = "Physics2::AddRevoluteJoint" || jsw142 = "Physics2::SetFixedRotation" || jsw142 = "Physics2::SetDynamic" || jsw142 = "Physics2::SetStatic" || jsw142 = "Physics2::LinearVelocityX" || jsw142 = "Physics2::LinearVelocityY" || jsw142 = "Physics2::LinearVelocityAngle" || jsw142 = "Physics2::LinearDamping" || jsw142 = "Physics2::ApplyForce" || jsw142 = "Physics2::ApplyPolarImpulse" || jsw142 = "Physics2::ApplyPolarForce" || jsw142 = "Physics2::ApplyTorque" || jsw142 = "Physics2::ApplyImpulse" || jsw142 = "Physics2::ApplyImpulseTowardPosition" || jsw142 = "Physics2::ApplyForceTowardPosition" || jsw142 = "ActivateBehavior" || jsw142 = "PanelSpriteButton::PanelSpriteButton::Activate" || jsw142 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl" || jsw142 = "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress" || jsw142 = "TileMap::SetAnimationSpeedScale" || jsw142 = "TileMap::SetDisplayMode" || jsw142 = "TileMap::SetLayerIndex" || jsw142 = "TileMap::SetTilemapJsonFile" || jsw142 = "TopDownMovementBehavior::IgnoreDefaultControls" || jsw142 = "TopDownMovementBehavior::MaxSpeed" || jsw142 = "TopDownMovementBehavior::Deceleration" || jsw142 = "TopDownMovementBehavior::SimulateLeftKey" || jsw142 = "TopDownMovementBehavior::SimulateRightKey" || jsw142 = "TopDownMovementBehavior::SimulateUpKey" || jsw142 = "TopDownMovementBehavior::SimulateDownKey" || jsw142 = "TopDownMovementBehavior::SimulateControl" || jsw142 = "AdvancedJump::HorizontalDash::SimulateDashKey" || jsw142 = "AdvancedJump::DiveDash::SimulateDiveKey" || jsw142 = "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey" || jsw142 = "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey" || jsw142 = "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" || jsw142 = "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey" || jsw142 = "PlatformBehavior::SimulateLeftKey" || jsw142 = "PlatformBehavior::SimulateRightKey" || jsw142 = "PlatformBehavior::SimulateUpKey" || jsw142 = "PlatformBehavior::SimulateDownKey" || jsw142 = "PlatformBehavior::SimulateLadderKey" || jsw142 = "PlatformBehavior::SimulateJumpKey" || jsw142 = "Tween::StopTween" || jsw142 = "Tween::TweenBehavior::AddObjectVariableTween3" || jsw142 = "Tween::TweenBehavior::AddObjectOpacityTween3" || jsw142 = "Tween::TweenBehavior::AddObjectOpacityTween2" || jsw142 = "Tween::AddObjectOpacityTween" || jsw142 = "Tween::TweenBehavior::AddObjectScaleTween2" || jsw142 = "Tween::AddObjectScaleTween" || jsw142 = "Tween::AddObjectAngleTween" || jsw142 = "Tween::TweenBehavior::AddObjectPositionTween2" || jsw142 = "Tween::AddObjectPositionTween" || jsw142 = "Tween::TweenBehavior::AddObjectPositionXTween2" || jsw142 = "Tween::TweenBehavior::AddObjectPositionYTween2" || jsw142 = "Tween::AddObjectPositionXTween" || jsw142 = "Tween::AddObjectPositionYTween" || jsw142 = "SetCenter" || jsw142 = "SetCenterX" || jsw142 = "SetCenterY" || jsw142 = "PlatformBehavior::MaxSpeed" || jsw142 = "SpineObject::SpineObject::SetAnimation" || jsw142 = "ChangeAnimationSpeedScale" || jsw142 = "AnimatableCapability::AnimatableBehavior::SetSpeedScale" || jsw142 = "Show" || jsw142 = "Hide" || jsw142 = "PauseAnimation" || jsw142 = "AnimatableCapability::AnimatableBehavior::PauseAnimation" || jsw142 = "PlayAnimation" || jsw142 = "AnimatableCapability::AnimatableBehavior::PlayAnimation" || jsw142 = "ChangeSprite" || jsw142 = "ChangeAnimation" || jsw142 = "AnimatableCapability::AnimatableBehavior::SetIndex" || jsw142 = "AnimatableCapability::AnimatableBehavior::SetName" || jsw142 = "SetAnimationName" || jsw142 = "TextContainerCapability::TextContainerBehavior::SetValue" || jsw142 = "TextInput::TextInputObject::Focus" || jsw142 = "TextInput::TextInputObject::SetText" || jsw142 = "TextObject::String" || jsw142 = "PlatformBehavior::JumpSpeed" || jsw142 = "PlatformBehavior::Gravity" || jsw142 = "PlatformBehavior::MaxFallingSpeed" || jsw142 = "PlatformBehavior::JumpSustainTime" || jsw142 = "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight" || jsw142 = "PlatformerTrajectory::PlatformerEvaluator::DrawJump" || jsw142 = "PrimitiveDrawing::Drawer::ClearShapes" || jsw142 = "PlatformBehavior::SetCanJump" || jsw142 = "PlatformBehavior::SimulateControl" || jsw142 = "ChangeLayer" || jsw142 = "SetXY" || jsw142 = "MettreXY" || jsw142 = "SetX" || jsw142 = "SetY" || jsw142 = "MettreX" || jsw142 = "MettreY" || jsw142 = "VideoAction::Play" || jsw142 = "VideoAction::Pause" || jsw142 = "VideoAction::Mute" || jsw142 = "VideoAction::Loop" || jsw142 = "VideoAction::SetVolume" || jsw142 = "VideoAction::SetTime" || jsw142 = "ModVarObjet" || jsw142 = "SetNumberObjectVariable" || jsw142 = "Bounce::Bounce::BounceOff" || jsw142 = "Bounce::Bounce::BounceOffHorizontally" || jsw142 = "Bounce::Bounce::BounceOffVertically" || jsw142 = "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue" || jsw142 = "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue" || jsw142 = "ResourceBar::ResourceBar::SetValue" || jsw142 = "AbilityBar::AbilityBar::AddAbility" || jsw142 = "AbilityBar::AbilityBar::SetLocked" || jsw142 = "AbilityBar::AbilityBar::SetHighlighted" || jsw142 = "AbilityBar::AbilityBar::ResetAllCooldowns" || jsw142 = "ScoreCounter::ScoreCounter::SetScore" || jsw142 = "PanelSpriteButton::PanelSpriteButton::SetLabelText" || jsw142 = "TextObject::Text::SetFontSize" || jsw142 = "TextObject::Scale" || jsw142 = "TextObject::WrappingWidth" || jsw142 = "BBText::SetWrappingWidth" || jsw142 = "BBText::SetColor" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" || jsw142 = "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects" || jsw142 = "ScalableCapability::ScalableBehavior::SetY" || jsw142 = "ChangeScaleHeight" || jsw142 = "ScalableCapability::ScalableBehavior::SetX" || jsw142 = "ChangeScaleWidth" || jsw142 = "ChangeScale" || jsw142 = "LevelSelector::LevelSelector::SetUnlockedLevelCount" || jsw142 = "LevelSelector::LevelSelector::SetStarsFromArray" || jsw142 = "LevelSelector::LevelSelector::GoToPageOfLevel" || jsw142 = "SetZOrder" || jsw142 = "ChangePlan" || jsw142 = "Health::Health::Hit" || jsw142 = "Health::Health::SetHealth" || jsw142 = "Turret::Turret::MoveClockwise" || jsw142 = "Turret::Turret::MoveCounterClockwise" || jsw142 = "Turret::Turret::MoveToward" || jsw142 = "Turret::Turret::SetAimingAngleToward" || jsw142 = "Turret::Turret::SetAimingAngle" || jsw142 = "PutAroundObject" || jsw142 = "PutAroundPosition" || jsw142 = "MagneticEffect::MagneticEffect::StopAttraction" || jsw142 = "MagneticEffect::MagneticEffect::Attraction" || jsw142 = "RectangleMovement::RectangleMovement::ToogleClockwise" || jsw142 = "RectangleMovement::RectangleMovement::TeleportToCorner" || jsw142 = "RectangleMovement::RectangleMovement::SetLeft" || jsw142 = "RectangleMovement::RectangleMovement::SetRight" || jsw142 = "RectangleMovement::RectangleMovement::SetTop" || jsw142 = "RectangleMovement::RectangleMovement::SetBottom" || jsw142 = "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" || jsw142 = "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration" || jsw142 = "CurvedMovement::SpeedPathMovement::SetPath" || jsw142 = "CurvedMovement::SpeedPathMovement::SetPositionOnPath" || jsw142 = "CurvedMovement::SpeedPathMovement::AccelarateAt" || jsw142 = "TourneVers" || jsw142 = "AddForceTowardObject" || jsw142 = "AddForceVers" || jsw142 = "AddForceAL" || jsw142 = "AddForceXY" || jsw142 = "Delete" || jsw142 = "PauseObjectTimer" || jsw142 = "UnPauseObjectTimer" || jsw142 = "RemoveObjectTimer" || jsw142 = "ResetObjectTimer" || jsw142 = "DrawPathfinding::DrawPathfinding::DrawPathfinding" || jsw142 = "PathfindingBehavior::MaxSpeed" || jsw142 = "CharacterMovement::ChooseAnimationDirection" || jsw142 = "NavMeshPathfinding::MoveTo" || jsw142 = "PathfindingBehavior::SetDestination" || jsw142 = "MultitouchJoystick::MultitouchJoystick::ActivateJoystick" || jsw142 = "RotateTowardAngle" || jsw142 = "TiledUnitsBar::TiledUnitsBar::SetValue" || jsw142 = "TiledSpriteObject::XOffset" || jsw142 = "TiledSpriteObject::YOffset" || jsw142 = "SeparateFromObjects" || jsw142 = "AddForceTowardPosition" || jsw142 = "TourneVersPos" || jsw142 = "RotateTowardPosition" || jsw142 = "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked" || jsw142 = "DraggablePhysics::DraggablePhysics::SetMouseButton" || jsw142 = "DraggablePhysics::DraggablePhysics::ReleaseDrag" || jsw142 = "DraggablePhysics::DraggablePhysics::SetMaxForce" || jsw142 = "DraggablePhysics::DraggablePhysics::SetFrequency" || jsw142 = "DraggablePhysics::DraggablePhysics::SetDamping" || jsw142 = "FaceForward::FaceForward::SetRotationSpeed" || jsw142 = "PanelSpriteSlider::PanelSpriteSlider::SetValue" || jsw142 = "PanelSpriteSlider::PanelSpriteSlider::Activate" || jsw142 = "Checkbox::Checkbox::SetChecked" || jsw142 = "DraggableSliderControl::DraggableSliderControl::SetValue" || jsw142 = "DraggableSliderControl::DraggableSliderControl::SetValueMax" || jsw142 = "BitmapText::SetTint" || jsw142 = "BitmapText::BitmapTextObject::SetText" || jsw142 = "BehaviorRemapper::RemapForPlatformer::SetCustom" || jsw142 = "Recolorizer::SpriteRecolorizer::Recolorize" || jsw142 = "Recolorizer::PanelSpriteRecolorizer::Recolorize" || jsw142 = "Recolorizer::TiledSpriteRecolorizer::Recolorize" || jsw142 = "Recolorizer::SpriteRecolorizer::ResetColor" || jsw142 = "Recolorizer::PanelSpriteRecolorizer::ResetColor" || jsw142 = "Recolorizer::TiledSpriteRecolorizer::ResetColor" || jsw142 = "ChangeColor" || jsw142 = "ResizableCapability::ResizableBehavior::SetWidth" || jsw142 = "ResizableCapability::ResizableBehavior::SetHeight" || jsw142 = "TiledSpriteObject::Width" || jsw142 = "OpacityCapability::OpacityBehavior::SetValue" || jsw142 = "TiledSpriteObject::SetOpacity" || jsw142 = "PanelSpriteButton::PanelSpriteButton::SetOpacity" || jsw142 = "BitmapText::BitmapTextObject::SetOpacity" || jsw142 = "Opacity" || jsw142 = "ScalableCapability::ScalableBehavior::SetValue" || jsw142 = "Rotate" || jsw142 = "ChangeDirection" || jsw142 = "SetAngle" || jsw142 = "Arreter" || jsw142 = "ClearForces" || jsw142 = "SetStringObjectVariable" || jsw142 = "CancellableDraggable::CancellableDraggable::CancelLastDragging" || jsw142 = "CancellableDraggable::CancellableDraggable::CancelLastDraggingS" || jsw142 = "Sticker::Sticker::Unstick" || jsw142 = "Sticker::Sticker::Stick" || jsw142 = "SetObjectVariableAsBoolean" || jsw142 = "SetBooleanObjectVariable" || jsw142 = "ToggleObjectVariableAsBoolean" || jsw142 = "PushStringToObjectVariable" || jsw142 = "ObjectVariableRemoveAt" || jsw142 = "PushNumberToObjectVariable")) then
                    let mutable effect : string = this.s(1)
                    if not (layer.gdObject.hasEffect(effect)) then
                        jflow <- 1
                    if jflow = 0 then
                        let mutable effects : HashMap = this.state.effects(layer)
                        if JString.equals(this.type_, "EnableEffect") then
                            ignore (effects.put(effect, Boolean.toString((JString.equals("yes", this.p(2)) || JString.equals("oui", this.p(2))))))
                        else
                            ignore (effects.put((JR.nn(JR.nn(effect) + JR.nn("/")) + JR.nn(this.s(2))), (if JString.equals(this.type_, "SetEffectDoubleParameter") then Double.toString_jstatic(this.n(3)) else this.s(3))))
                        this.applyEffectColor(layer, effect, effects)
                    jfall142 <- true
                if jflow = 100142 then jflow <- 0
    
    static member tintColor(color: string) : int =
        GDInstruction.jclinit()
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if (JString.length(color) = 7) && JString.startsWith(color, "#") then
            jret <- 0xff000000 ||| Integer.parseInt(JString.substring(color, 1), 16)
            jflow <- 1
        if jflow = 0 then
            let mutable first : int = JString.indexOf(color, int (';'))
            let mutable last : int = JString.lastIndexOf(color, int (';'))
            if (first < 1) || (last <= first) then
                raise ((new JNumberFormatException(color)))
            jret <- BasicColorUtil.getInstance().getARGB(255, Integer.parseInt(JString.trim(JString.substring(color, 0, first))), Integer.parseInt(JString.trim(JString.substring(color, (first + 1), last))), Integer.parseInt(JString.trim(JString.substring(color, (last + 1)))))
            jflow <- 1
        jret
    
    member this.applyEffectColor(layer: GDGameLayer, effect: string, effects: HashMap) : unit =
        let mutable jflow = 0
        let mutable color : string = (box (effects.getOrDefault((JR.nn(effect) + JR.nn("/color")), "")) :?> string)
        if JString.equals("false", (box (effects.get(effect)) :?> string)) then
            if JString.equals(effect, (box (effects.get("/activeColor")) :?> string)) && this.state.originalColors.containsKey(layer) then
                layer.gdObject.basicColor <- (box (this.state.originalColors.remove(layer)) :?> BasicColor)
                layer.setBasicColor(layer.gdObject.basicColor)
                ignore (effects.remove("/activeColor"))
            jflow <- 1
        if jflow = 0 then
            if JString.isEmpty(color) then
                jflow <- 1
            if jflow = 0 then
                let mutable argb : int = 0
                try
                    argb <- GDInstruction.tintColor(color)
                with jex ->
                    match JR.throwable(jex) with
                    | :? JNumberFormatException as invalidColor ->
                        jflow <- 1
                    | _ -> reraise ()
                if jflow = 0 then
                    if not (this.state.originalColors.containsKey(layer)) then
                        ignore (this.state.originalColors.put(layer, layer.gdObject.basicColor))
                    ignore (effects.put("/activeColor", effect))
                    layer.gdObject.basicColor <- SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb)
                    layer.setBasicColor(layer.gdObject.basicColor)
        ()
    
    static member clamp(offset: int, min_: int, max_: int, size: int) : int =
        GDInstruction.jclinit()
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if (max_ - min_) < size then
            jret <- min_ + (((max_ - min_) - size) / 2)
            jflow <- 1
        if jflow = 0 then
            jret <- JMath.max(min_, JMath.min(offset, (max_ - size)))
            jflow <- 1
        jret
    
    override this.expressionProperty(anyType: GDObject, name: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (JString.equals("ClampCamera", this.type_) || JString.equals("SetCameraCenterX", this.type_)) || JString.equals("SetCameraCenterY", this.type_) then
            if JString.equals("X", name) then
                jret <- float ((anyType.X() + this.state.cameraLeft(anyType.gdLayerName)) - this.state.projectedOrigin(anyType.gdLayerName, true))
                jflow <- 1
            if jflow = 0 then
                if JString.equals("Y", name) then
                    jret <- float ((anyType.Y() + this.state.cameraTop(anyType.gdLayerName)) - this.state.projectedOrigin(anyType.gdLayerName, false))
                    jflow <- 1
        if jflow = 0 then
            jret <- base.expressionProperty(anyType, name)
            jflow <- 1
        jret
    
    member this.pickedViewLayer() : GDGameLayer =
        let mutable jflow = 0
        let mutable jret : GDGameLayer = Unchecked.defaultof<GDGameLayer>
        let jarr155 = this.context
        let mutable ji155 = 0
        while jflow = 0 && (ji155 < jarr155.Length) do
            let mutable layer : GDGameLayer = jarr155.[ji155]
            ji155 <- ji155 + 1
            if (not (JR.same(layer, null))) && this.selection.contains(layer) then
                jret <- layer
                jflow <- 1
            if jflow = 200155 then jflow <- 0
        if jflow = 100155 then jflow <- 0
        if jflow = 0 then
            jret <- (box (this.selection.get(0)) :?> GDGameLayer)
            jflow <- 1
        jret
    
    member this.clampCamera() : unit =
        let mutable name : string = this.s(5)
        let mutable width : int = this.util.SceneWindowWidth()
        let mutable height : int = this.util.SceneWindowHeight()
        let mutable zoom : float = this.state.cameraZoom(name)
        let mutable visibleWidth : int = JMath.max(1, int (JMath.round(((float (width)) / zoom))))
        let mutable visibleHeight : int = JMath.max(1, int (JMath.round(((float (height)) / zoom))))
        let mutable dx : int = (width - visibleWidth) / 2
        let mutable dy : int = (height - visibleHeight) / 2
        let mutable left : int = JR.d2i(float (this.n(1))) - dx
        let mutable top : int = JR.d2i(float (this.n(2))) - dy
        let mutable right : int = JR.d2i(float (this.n(3))) - dx
        let mutable bottom : int = JR.d2i(float (this.n(4))) - dy
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        this.setCameraOrigin(name, GDInstruction.clamp(this.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state.cameraTop(name), top, bottom, visibleHeight))
        ()
    
    member this.moveCamera(horizontal: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable name : string = this.s(3)
        let mutable left : int = this.state.cameraLeft(name)
        let mutable top : int = this.state.cameraTop(name)
        let mutable halfSize : int = ((if horizontal then this.util.SceneWindowWidth() else this.util.SceneWindowHeight())) / 2
        let mutable center : int = ((if horizontal then left else top)) + halfSize
        let mutable operand : float = this.n(2)
        let mutable next : int = 0
        let jsw156 = this.p(1)
        let mutable jfall156 = false
        if jflow = 0 && (jfall156 || jsw156 = "+") then
            next <- JR.d2i(float (((float (center)) + operand)))
            jflow <- 100156
            jfall156 <- true
        if jflow = 0 && (jfall156 || jsw156 = "-") then
            next <- JR.d2i(float (((float (center)) - operand)))
            jflow <- 100156
            jfall156 <- true
        if jflow = 0 && (jfall156 || jsw156 = "*") then
            next <- JR.d2i(float (((float (center)) * operand)))
            jflow <- 100156
            jfall156 <- true
        if jflow = 0 && (jfall156 || jsw156 = "/") then
            if operand = (0.0) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                next <- JR.d2i(float (((float (center)) / operand)))
                jflow <- 100156
            jfall156 <- true
        if jflow = 0 && (jfall156 || jsw156 = "=" || jsw156 = "") then
            next <- JR.d2i(float (operand))
            jflow <- 100156
            jfall156 <- true
        if jflow = 0 && (jfall156 || not (false || jsw156 = "+" || jsw156 = "-" || jsw156 = "*" || jsw156 = "/" || jsw156 = "=" || jsw156 = "")) then
            raise ((new JIllegalArgumentException((JR.nn("Camera operator ") + JR.nn(this.p(1))))))
            jfall156 <- true
        if jflow = 100156 then jflow <- 0
        if jflow = 0 then
            if this.roomView then
                this.state.centerWorldView(name, (if horizontal then next - halfSize else left), (if horizontal then top else next - halfSize))
            else
                this.setCameraOrigin(name, (if horizontal then next - halfSize else left), (if horizontal then top else next - halfSize))
            jret <- true
            jflow <- 1
        jret
    
    member this.setCameraOrigin(name: string, nextX: int, nextY: int) : unit =
        let mutable jflow = 0
        if this.state.hasPhysics() || this.state.platforms.hasBodies() then
            this.state.centerWorldView(name, nextX, nextY)
            jflow <- 1
        if jflow = 0 then
            let mutable deltaX : int = this.state.cameraLeft(name) - nextX
            let mutable deltaY : int = this.state.cameraTop(name) - nextY
            if (deltaX = 0) && (deltaY = 0) then
                jflow <- 1
            if jflow = 0 then
                let mutable manager : AllBinaryGameLayerManager = this.state.layerManager
                if not (JR.same(manager, null)) then
                    let mutable i : int = 0
                    while i < manager.getSize() do
                        if (box (manager.getLayerAt(i)) :? GDGameLayer) then
                            let mutable layer : GDGameLayer = (box (manager.getLayerAt(i)) :?> GDGameLayer)
                            if JString.equals(name, layer.gdObject.gdLayerName) then
                                layer.setPosition((layer.getXP() + deltaX), (layer.getYP() + deltaY), layer.getZP())
                                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        i <- i + 1
                ignore (this.state.cameraX.put(name, Integer.valueOf(nextX)))
                ignore (this.state.cameraY.put(name, Integer.valueOf(nextY)))
        ()
    
    static member hit(x: float, y: float, dx: float, dy: float, left: float, top: float, right: float, bottom: float, far: bool) : float =
        GDInstruction.jclinit()
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable enter : float = 0.0
        let mutable exit_ : float = 1.0
        if dx = (0.0) then
            if (x < left) || (x > right) then
                jret <- Double.NaN
                jflow <- 1
        else
            enter <- JMath.max(enter, ((((if dx > (0.0) then left else right)) - x) / dx))
            exit_ <- JMath.min(exit_, ((((if dx > (0.0) then right else left)) - x) / dx))
        if jflow = 0 then
            if dy = (0.0) then
                if (y < top) || (y > bottom) then
                    jret <- Double.NaN
                    jflow <- 1
            else
                enter <- JMath.max(enter, ((((if dy > (0.0) then top else bottom)) - y) / dy))
                exit_ <- JMath.min(exit_, ((((if dy > (0.0) then bottom else top)) - y) / dy))
            if jflow = 0 then
                jret <- (if enter > exit_ then Double.NaN else (if far then exit_ else enter))
                jflow <- 1
        jret
    
    static member boxHit(state: GDInstructionState, distance: float, left: float, top: float, right: float, bottom: float, z: float, depth: float) : float =
        GDInstruction.jclinit()
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable dx : float = state.rayDX * distance
        let mutable dy : float = state.rayDY * distance
        let mutable entry : float = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false)
        let mutable exit_ : float = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true)
        let mutable dz : float = state.rayDZ * distance
        if dz = (0.0) then
            if (state.rayZ < z) || (state.rayZ > (z + depth)) then
                jret <- Double.NaN
                jflow <- 1
        else
            entry <- JMath.max(entry, ((((if dz > (0.0) then z else z + depth)) - state.rayZ) / dz))
            exit_ <- JMath.min(exit_, ((((if dz > (0.0) then z + depth else z)) - state.rayZ) / dz))
        if jflow = 0 then
            jret <- (if entry <= exit_ then entry * distance else Double.NaN)
            jflow <- 1
        jret
    
    member this.castViewRay(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.state.hasViewRay) then
            raise ((new JIllegalStateException("Camera view ray unavailable")))
        let mutable range : float = this.n(2)
        if not ((range > (0.0))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.collect(this.p(1), this.selection)
            let mutable best : int = -1
            let mutable nearest : float = Double.POSITIVE_INFINITY
            let mutable index : int = 0
            while jflow = 0 && (index < this.selection.size()) do
                let mutable layer : GDGameLayer = (box (this.selection.get(index)) :?> GDGameLayer)
                if layer.isDestroyed() then
                    jflow <- 200158
                if jflow = 0 then
                    let mutable anyType : GDObject = layer.gdObject
                    if not (this.variables.has(anyType, "ProjectionDepth")) then
                        jflow <- 200158
                    if jflow = 0 then
                        let mutable z : float = ((box (this.variables.get(anyType, "ProjectionZ")) :?> Number)).doubleValue()
                        let mutable depth : float = ((box (this.variables.get(anyType, "ProjectionDepth")) :?> Number)).doubleValue()
                        let mutable hit : float = GDInstruction.boxHit(this.state, range, float (anyType.X()), float (anyType.Y()), float (anyType.X2()), float (anyType.Y2()), z, depth)
                        if hit < nearest then
                            nearest <- hit
                            best <- index
                if jflow = 200158 then jflow <- 0
                if jflow = 0 then index <- index + 1
            if jflow = 100158 then jflow <- 0
            if jflow = 0 then
                if best < 0 then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    this.state.intersectionX <- this.state.rayX + (nearest * this.state.rayDX)
                    this.state.intersectionY <- this.state.rayY + (nearest * this.state.rayDY)
                    this.pick(picked, (box (this.selection.get(best)) :?> GDGameLayer))
                    jret <- true
                    jflow <- 1
        jret
    
    member this.withRayMask(name: string, animation: int, polygons: float[][]) : GDInstruction =
        let mutable masks : RayMask[] = (Array.zeroCreate<RayMask> (this.rayMasks.Length + 1))
        JSystem.arraycopy(this.rayMasks, 0, masks, 0, this.rayMasks.Length)
        masks.[this.rayMasks.Length] <- (new RayMask(name, animation, polygons))
        this.rayMasks <- masks
        this
    
    static member hitPolygon(points: float[], x: float, y: float, dx: float, dy: float, far: bool) : float =
        GDInstruction.jclinit()
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable best : float = Double.NaN
        let mutable i : int = 0
        while jflow = 0 && (i < points.Length) do
            let mutable next : int = JR.irem((i + 2), points.Length)
            let mutable edgeX : float = points.[next] - points.[i]
            let mutable edgeY : float = points.[next + 1] - points.[i + 1]
            let mutable cross : float = (dx * edgeY) - (dy * edgeX)
            if JMath.abs(cross) < 1e-10 then
                jflow <- 200159
            if jflow = 0 then
                let mutable px : float = points.[i] - x
                let mutable py : float = points.[i + 1] - y
                let mutable t : float = ((px * edgeY) - (py * edgeX)) / cross
                let mutable u : float = ((px * dy) - (py * dx)) / cross
                if (((u < (0.0)) || (u > (1.0))) || (t < (0.0))) || (t > (1.0)) then
                    jflow <- 200159
                if jflow = 0 then
                    if Double.isNaN_jstatic(best) || ((if far then t > best else t < best)) then
                        best <- t
            if jflow = 200159 then jflow <- 0
            if jflow = 0 then i <- i + 2
        if jflow = 100159 then jflow <- 0
        if jflow = 0 then
            jret <- best
            jflow <- 1
        jret
    
    member this.spriteHit(anyType: GDObject, x: float, y: float, dx: float, dy: float, far: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let jarr160 = this.rayMasks
        let mutable ji160 = 0
        while jflow = 0 && (ji160 < jarr160.Length) do
            let mutable mask : RayMask = jarr160.[ji160]
            ji160 <- ji160 + 1
            if (not (JString.equals(mask.name, anyType.name))) || (mask.animation <> anyType.animation) then
                jflow <- 200160
            if jflow = 0 then
                if (anyType.scaleX = (0.0f)) || (anyType.scaleY = (0.0f)) then
                    jret <- Double.NaN
                    jflow <- 1
                if jflow = 0 then
                    let mutable originX : float = float ((if anyType.scaleX < (0.0f) then anyType.X2() else anyType.X()))
                    let mutable originY : float = float ((if anyType.scaleY < (0.0f) then anyType.Y2() else anyType.Y()))
                    let mutable best : float = Double.NaN
                    let jarr161 = mask.polygons
                    let mutable ji161 = 0
                    while ji161 < jarr161.Length do
                        let mutable polygon : float[] = jarr161.[ji161]
                        ji161 <- ji161 + 1
                        let mutable t : float = GDInstruction.hitPolygon(polygon, ((x - originX) / (float (anyType.scaleX))), ((y - originY) / (float (anyType.scaleY))), (dx / (float (anyType.scaleX))), (dy / (float (anyType.scaleY))), far)
                        if Double.isNaN_jstatic(best) || ((if far then t > best else t < best)) then
                            best <- t
                    jret <- best
                    jflow <- 1
            if jflow = 200160 then jflow <- 0
        if jflow = 100160 then jflow <- 0
        if jflow = 0 then
            jret <- GDInstruction.hit(x, y, dx, dy, float (anyType.X()), float (anyType.Y()), float (anyType.X2()), float (anyType.Y2()), far)
            jflow <- 1
        jret
    
    member this.raycast(picked: GDGameLayer[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable x : float = this.n(1)
        let mutable y : float = this.n(2)
        let mutable polar : bool = JString.equals(this.type_, "Raycast")
        let mutable first : float = this.n(3)
        let mutable second : float = this.n(4)
        let mutable dx : float = (if polar then JMath.cos(JMath.toRadians(first)) * second else first - x)
        let mutable dy : float = (if polar then JMath.sin(JMath.toRadians(first)) * second else second - y)
        let mutable far : bool = this.inverted
        let mutable best : float = float ((if far then -1 else 2))
        let mutable found : int = -1
        let mutable i : int = 0
        while i < this.selection.size() do
            let mutable anyType : GDObject = ((box (this.selection.get(i)) :?> GDGameLayer)).gdObject
            let mutable radians : float = JMath.toRadians(float ((if polar then anyType.Angle() else int16 (0))))
            let mutable cos : float = JMath.cos(radians)
            let mutable sin : float = JMath.sin(radians)
            let mutable ox : float = (x + (this.originX * (float (JMath.abs(anyType.scaleX))))) - (float (anyType.CenterX()))
            let mutable oy : float = (y + (this.originY * (float (JMath.abs(anyType.scaleY))))) - (float (anyType.CenterY()))
            let mutable fraction : float = this.spriteHit(anyType, (((float (anyType.CenterX())) + (ox * cos)) + (oy * sin)), (((float (anyType.CenterY())) + (oy * cos)) - (ox * sin)), ((dx * cos) + (dy * sin)), ((dy * cos) - (dx * sin)), far)
            if (if far then fraction >= best else fraction <= best) then
                best <- fraction
                found <- i
            i <- i + 1
        if found < 0 then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.variables.set(this.scene, this.p(5), Double.valueOf((x + (best * dx))))
            this.variables.set(this.scene, this.p(6), Double.valueOf((y + (best * dy))))
            if this.resultNode >= 0 then
                let mutable hits : GDInstanceSelection = this.state.picks(this.resultNode)
                let jarr163 = JR.toArray(this.selection)
                let mutable ji163 = 0
                while ji163 < jarr163.Length do
                    let mutable target : GDGameLayer = (box (jarr163.[ji163]) :?> GDGameLayer)
                    ji163 <- ji163 + 1
                    hits.consider(target)
                hits.include_((box (this.selection.get(found)) :?> GDGameLayer))
            this.pick(picked, (box (this.selection.get(found)) :?> GDGameLayer))
            jret <- true
            jflow <- 1
        jret


[<AllowNullLiteral>]
type RayMask =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable animation : int
    [<DefaultValue(false)>] val mutable polygons : float[][]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not RayMask.jclinitDone then
            RayMask.jclinitDone <- true
            RayMask.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (name: string, animation: int, polygons: float[][]) as this =
        {  }
        then
            this.jctor1(name, animation, polygons)
    member this.jctor1(name: string, animation: int, polygons: float[][]) : unit =
        this.name <- name
        this.animation <- animation
        this.polygons <- polygons
        ()


[<AllowNullLiteral>]
type GDInstruction_jAnon1 =
    [<DefaultValue(false)>] val mutable jouter : GDInstruction
    new (jouter: GDInstruction) as this =
        {  }
        then
            this.jouter <- jouter
            ()
    member this.run() : unit =
        try
            ignore (this.jouter.execute())
        with jex ->
            match JR.throwable(jex) with
            | :? JException as error ->
                raise ((new JIllegalStateException(error)))
            | _ -> reraise ()
    interface Runnable with
        member this.run() : unit = this.run()



namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDExtensionExpression =
    inherit GDNode
    [<DefaultValue(false)>] val mutable game : GDGlobals
    [<DefaultValue(false)>] val mutable registry : obj
    [<DefaultValue(false)>] val mutable names : string[]
    [<DefaultValue(false)>] val mutable result : obj
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExtensionExpression.jclinitDone then
            GDExtensionExpression.jclinitDone <- true
            GDExtensionExpression.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDExtensionExpression() : unit =
        this.result <- Integer.valueOf(0)
        ()
    
    new (id_: int, game: GDGlobals, registry: obj, names: string[]) as this =
        { inherit GDNode(id_) }
        then
            this.jfields_GDExtensionExpression()
            this.jctor1(id_, game, registry, names)
    member this.jctor1(id_: int, game: GDGlobals, registry: obj, names: string[]) : unit =
        ()
        this.game <- game
        this.names <- names
        this.registry <- registry
        ()
    
    override this.processExtensionParams(objects: obj[], ints: int[], longs: int64[], floats: float32[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable frame : GDExtensionExpression_Frame = (new GDExtensionExpression_Frame(GDSceneGlobals.current(), this.game, this.registry))
        if ((not (JR.same(objects, null))) && (objects.Length > 0)) && ((box (objects.[0]) :? HashMap)) then
            let jarr1 = JR.toArray(((box (objects.[0]) :?> HashMap)).entrySet())
            let mutable ji1 = 0
            while ji1 < jarr1.Length do
                let mutable entry : Entry = (box (jarr1.[ji1]) :?> Entry)
                ji1 <- ji1 + 1
                if (box (entry.getValue()) :? GDGameLayer) then
                    frame.bind(JString.valueOf(entry.getKey()), entry.getValue())
        let mutable i : int = 1
        while i < this.names.Length do
            if ((not (JR.same(objects, null))) && (i < objects.Length)) && (not (JR.same(objects.[i], null))) then
                frame.bind(this.names.[i], objects.[i])
            elif (not (JR.same(ints, null))) && (i < ints.Length) then
                frame.bind(this.names.[i], Integer.valueOf(ints.[i]))
            i <- i + 1
        try
            if ((not (JR.same(objects, null))) && (objects.Length > 0)) && ((box (objects.[0]) :? string[][])) then
                let jarr3 = (box (objects.[0]) :?> string[][])
                let mutable ji3 = 0
                while ji3 < jarr3.Length do
                    let mutable entry : string[] = jarr3.[ji3]
                    ji3 <- ji3 + 1
                    frame.defaultValue(entry.[0], entry.[1], entry.[2])
            this.evaluate(frame)
            this.result <- (if frame.hasReturn then (box (frame.returned)) else (box (Double.valueOf(frame.result))))
            jret <- true
            jflow <- 1
        with jex ->
            match JR.throwable(jex) with
            | :? JException as problem ->
                raise ((new JIllegalStateException(problem)))
            | _ -> reraise ()
        jret
    
    abstract applyTo : caller: GDInstruction * layer: GDGameLayer * defaults: string[][] -> unit
    default this.applyTo(caller: GDInstruction, layer: GDGameLayer, defaults: string[][]) : unit =
        let mutable args : obj[] = (Array.zeroCreate<obj> (this.names.Length))
        args.[0] <- defaults
        args.[1] <- layer
        args.[2] <- caller.p(1)
        let mutable i : int = 3
        while i < args.Length do
            let mutable argument : string = caller.p((i - 1))
            if this.numericParameter(i) then
                args.[i] <- Double.valueOf(caller.n((i - 1)))
            else
                args.[i] <- argument
            i <- i + 1
        ignore (this.processExtensionParams(args, (Array.zeroCreate<int> (args.Length)), (Array.zeroCreate<int64> (args.Length)), (Array.zeroCreate<float32> (args.Length))))
        ()
    
    abstract processBehavior : scene: GDSceneGlobals * params_: string[] * types: string[] * index: int * picks: GDGameLayer[] * factories: GDExtensionObjectList[] -> bool
    default this.processBehavior(scene: GDSceneGlobals, params_: string[], types: string[], index: int, picks: GDGameLayer[], factories: GDExtensionObjectList[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable frame : GDExtensionExpression_Frame = (new GDExtensionExpression_Frame(scene, this.game, this.registry))
        let mutable layers : ArrayList = (new ArrayList())
        frame.context <- picks
        frame.collect(params_.[0], layers)
        let mutable i : int = 0
        while jflow = 0 && (i < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if (index >= 0) && (i <> index) then
                jflow <- 200005
            if jflow = 0 then
                if ((picks.Length > 0) && (not (GDExtensionExpression.contains(picks, layer)))) && GDExtensionExpression.hasSelection(picks, layers) then
                    jflow <- 200005
                if jflow = 0 then
                    let mutable args : obj[] = (Array.zeroCreate<obj> (this.names.Length))
                    args.[1] <- layer
                    let mutable p : int = 1
                    while (p < types.Length) && (p < params_.Length) do
                        if (JString.equals("objectListOrEmptyIfJustDeclared", types.[p]) || JString.equals("objectList", types.[p])) && (factories.Length > 0) then
                            args.[p + 1] <- factories.[0]
                        elif JString.equals("expression", types.[p]) then
                            args.[p + 1] <- Double.valueOf(frame.number(params_.[p]))
                        else
                            args.[p + 1] <- frame.text(params_.[p])
                        p <- p + 1
                    if ((args.Length = (types.Length + 2)) && JString.equals("Value", this.names.[this.names.Length - 1])) && (params_.Length > types.Length) then
                        let mutable valueIndex : int = (if JString.equals("=", params_.[types.Length - 1]) then types.Length else types.Length + 1)
                        if valueIndex < params_.Length then
                            args.[args.Length - 1] <- Double.valueOf(frame.number(params_.[valueIndex]))
                    ignore (this.processExtensionParams(args, (Array.zeroCreate<int> (args.Length)), (Array.zeroCreate<int64> (args.Length)), (Array.zeroCreate<float32> (args.Length))))
            if jflow = 200005 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100005 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    static member contains(picks: GDGameLayer[], layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr7 = picks
        let mutable ji7 = 0
        while jflow = 0 && (ji7 < jarr7.Length) do
            let mutable picked : GDGameLayer = jarr7.[ji7]
            ji7 <- ji7 + 1
            if (JR.same(picked, layer)) then
                jret <- true
                jflow <- 1
            if jflow = 200007 then jflow <- 0
        if jflow = 100007 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    static member hasSelection(picks: GDGameLayer[], layers: ArrayList) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr8 = picks
        let mutable ji8 = 0
        while jflow = 0 && (ji8 < jarr8.Length) do
            let mutable picked : GDGameLayer = jarr8.[ji8]
            ji8 <- ji8 + 1
            if layers.contains(picked) then
                jret <- true
                jflow <- 1
            if jflow = 200008 then jflow <- 0
        if jflow = 100008 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    abstract initializeBehavior : layers: BasicArrayList * behavior: string * defaults: string[][] -> unit
    default this.initializeBehavior(layers: BasicArrayList, behavior: string, defaults: string[][]) : unit =
        let mutable jflow = 0
        let mutable variables : GDInstructionVariables = GDSceneGlobals.current().instructions.variables
        let mutable initialized : string = JR.nn(JR.nn("__behavior.") + JR.nn(behavior)) + JR.nn(".__initialized")
        let mutable i : int = 0
        while jflow = 0 && (i < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if variables.has(layer.gdObject, initialized) then
                jflow <- 200009
            if jflow = 0 then
                let mutable parameters : obj[] = ([| defaults; layer; behavior |] : obj[])
                ignore (this.processExtensionParams(parameters, (Array.zeroCreate<int> (3)), (Array.zeroCreate<int64> (3)), (Array.zeroCreate<float32> (3))))
                variables.set(layer.gdObject, initialized, Boolean.valueOf(true))
            if jflow = 200009 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100009 then jflow <- 0
    
    abstract stepBehavior : layers: BasicArrayList * behavior: string * defaults: string[][] -> unit
    default this.stepBehavior(layers: BasicArrayList, behavior: string, defaults: string[][]) : unit =
        let mutable jflow = 0
        let mutable i : int = 0
        while jflow = 0 && (i < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if not (GDSceneGlobals.current().instructions.enabled(layer, behavior)) then
                jflow <- 200010
            if jflow = 0 then
                let mutable parameters : obj[] = ([| defaults; layer; behavior |] : obj[])
                ignore (this.processExtensionParams(parameters, (Array.zeroCreate<int> (3)), (Array.zeroCreate<int64> (3)), (Array.zeroCreate<float32> (3))))
            if jflow = 200010 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100010 then jflow <- 0
    
    abstract operatorGetter : unit -> string
    default this.operatorGetter() : string =
        ""
    
    abstract numericParameter : position: int -> bool
    default this.numericParameter(position: int) : bool =
        false
    
    abstract evaluate : frame: GDExtensionExpression_Frame -> unit
    default this.evaluate(frame: GDExtensionExpression_Frame) : unit =
        raise ((new JUnsupportedOperationException("Missing expression body")))
    
    override this.getReturnValue() : obj =
        box (this.result)


[<AllowNullLiteral>]
type GDExtensionExpression_Frame =
    inherit GDInstructionOperands
    [<DefaultValue(false)>] val mutable groups : HashMap
    [<DefaultValue(false)>] val mutable factories : HashMap
    [<DefaultValue(false)>] val mutable iterationCount : int
    [<DefaultValue(false)>] val mutable result : float
    [<DefaultValue(false)>] val mutable returned : obj
    [<DefaultValue(false)>] val mutable hasReturn : bool
    [<DefaultValue(false)>] val mutable receiverDeleted : bool
    [<DefaultValue(false)>] val mutable registry : obj
    [<DefaultValue(false)>] val mutable extension : string
    [<DefaultValue(false)>] val mutable behaviorType : string
    [<DefaultValue(false)>] val mutable opacity : int
    [<DefaultValue(false)>] val mutable outlineOpacity : int
    [<DefaultValue(false)>] val mutable outlineWidth : int
    [<DefaultValue(false)>] val mutable fillColor : string
    [<DefaultValue(false)>] val mutable outlineColor : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExtensionExpression_Frame.jclinitDone then
            GDExtensionExpression_Frame.jclinitDone <- true
            GDExtensionExpression_Frame.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDExtensionExpression_Frame() : unit =
        this.groups <- (new HashMap())
        this.factories <- (new HashMap())
        this.returned <- Integer.valueOf(0)
        this.extension <- ""
        this.behaviorType <- ""
        this.opacity <- 255
        this.outlineOpacity <- 255
        this.fillColor <- "255;255;255"
        this.outlineColor <- "0;0;0"
        ()
    
    member this.canContinue() : bool =
        if ((this.iterationCount <- this.iterationCount + 1; this.iterationCount)) > 1000000 then
            raise ((new JIllegalStateException("Extension loop did not finish")))
        true
    
    member this.repetitions(expression: string) : int =
        JMath.max(0, JR.d2i(float (this.number(expression))))
    
    member this.indexedPath(path: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable start : int = JString.indexOf(path, int ('['))
        if start < 0 then
            jret <- path
            jflow <- 1
        if jflow = 0 then
            let mutable result : StringBuilder = (new StringBuilder(JString.substring(path, 0, start)))
            while start >= 0 do
                let mutable end_ : int = JString.indexOf(path, int (']'), (start + 1))
                if end_ < 0 then
                    raise ((new JIllegalArgumentException(path)))
                let mutable key : string = JString.substring(path, (start + 1), end_)
                if JString.contains(key, "GetArgumentAsString(") then
                    ignore (result.append('.').append(this.text(key)))
                elif (box (this.arguments.get(key)) :? string) then
                    ignore (result.append('.').append(this.arguments.get(key)))
                else
                    ignore (result.append('.').append(JR.d2i(float (this.number(key)))))
                start <- JString.indexOf(path, int ('['), (end_ + 1))
                ignore (result.append(path, (end_ + 1), (if start < 0 then JString.length(path) else start)))
            jret <- result.ToString()
            jflow <- 1
        jret
    
    new (scene: GDSceneGlobals, game: GDGlobals, registry: obj) as this =
        { inherit GDInstructionOperands(scene, game) }
        then
            this.jfields_GDExtensionExpression_Frame()
            this.jctor1(scene, game, registry)
    member this.jctor1(scene: GDSceneGlobals, game: GDGlobals, registry: obj) : unit =
        ()
        this.registry <- registry
        ()
    
    member this.bind(name: string, value: obj) : unit =
        let mutable jflow = 0
        let mutable layers : ArrayList = (new ArrayList())
        if (box (value) :? GDExtensionObjectList) then
            let mutable factory : GDExtensionObjectList = (box (value) :?> GDExtensionObjectList)
            ignore (this.factories.put(name, factory))
            this.bind(name, factory.instances)
            jflow <- 1
        if jflow = 0 then
            if (box (value) :? BasicArrayList) then
                let mutable group : BasicArrayList = (box (value) :?> BasicArrayList)
                let mutable i : int = 0
                while i < group.size() do
                    ignore (layers.add((box (group.get(i)) :?> GDGameLayer)))
                    i <- i + 1
            elif (box (value) :? GDGameLayer[]) then
                let jarr12 = (box (value) :?> GDGameLayer[])
                let mutable ji12 = 0
                while ji12 < jarr12.Length do
                    let mutable layer : GDGameLayer = jarr12.[ji12]
                    ji12 <- ji12 + 1
                    if not (JR.same(layer, null)) then
                        ignore (layers.add(layer))
            elif (box (value) :? GDGameLayer) then
                ignore (layers.add((box (value) :?> GDGameLayer)))
            else
                ignore (this.arguments.put(name, value))
                jflow <- 1
            if jflow = 0 then
                ignore (this.groups.put(name, layers))
                if not (layers.isEmpty()) then
                    this.select_(name, (box (layers.get(0)) :?> GDGameLayer))
    
    member this.layers(name: string) : ArrayList =
        if not (this.groups.containsKey(name)) then
            raise ((new JIllegalArgumentException((JR.nn("No object argument ") + JR.nn(name)))))
        (box (this.groups.get(name)) :?> ArrayList)
    
    member this.snapshot(name: string) : ArrayList =
        (new ArrayList(this.layers(name)))
    
    member this.select_(name: string, layer: GDGameLayer) : unit =
        ignore (this.arguments.put(name, layer))
        ()
    
    override this.collect(name: string, list_: ArrayList) : unit =
        if this.groups.containsKey(name) then
            ignore (list_.clear())
            if (box (this.arguments.get(name)) :? GDGameLayer) then
                ignore (list_.add((box (this.arguments.get(name)) :?> GDGameLayer)))
        else
            base.collect(name, list_)
    
    override this.countInstances(name: string, picked: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if this.groups.containsKey(name) then
            jret <- ((box (this.groups.get(name)) :?> ArrayList)).size()
            jflow <- 1
        if jflow = 0 then
            jret <- base.countInstances(name, picked)
            jflow <- 1
        jret
    
    member this.childKeys(source: string) : ArrayList =
        let mutable keys : ArrayList = (new ArrayList())
        let mutable container : obj = this.variables.get(this.scene, source)
        if (box (container) :? Map) then
            let jarr15 = JR.toArray(((box (container) :?> Map)).keySet())
            let mutable ji15 = 0
            while ji15 < jarr15.Length do
                let mutable key : obj = (box (jarr15.[ji15]) :?> obj)
                ji15 <- ji15 + 1
                ignore (keys.add(JString.valueOf(key)))
        elif JClass.isArray(JR.getClass(container)) then
            let mutable i : int = 0
            while i < JArray.getLength(container) do
                ignore (keys.add(Integer.toString_jstatic(i)))
                i <- i + 1
        keys
    
    member this.bindChild(source: string, key: string, keyName: string, valueName: string) : unit =
        let mutable container : obj = this.variables.get(this.scene, source)
        let mutable child : obj = (if (box (container) :? Map) then box (((box (container) :?> Map)).get(key)) else box (JArray.get(container, Integer.parseInt(key))))
        if not (JString.isEmpty(keyName)) then
            ignore (this.arguments.put(keyName, key))
        if not (JString.isEmpty(valueName)) then
            ignore (this.arguments.put(valueName, child))
    
    member this.animateClones() : unit =
        let mutable jflow = 0
        let mutable source : GDGameLayer = this.target("Object")
        if source.isDestroyed() then
            jflow <- 1
        if jflow = 0 then
            let mutable shadows : GDShadowClones = (box (this.state.shadows.get(source)) :?> GDShadowClones)
            if (JR.same(shadows, null)) then
                shadows <- (new GDShadowClones(source))
                ignore (this.state.shadows.put(source, shadows))
            shadows.animate(this.state, (box (this.factories.get("Clone")) :?> GDExtensionObjectList), JR.d2i(float (this.number("ClonesCount"))), JR.d2i(float (this.number("FramesGap"))), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), JR.equals(true, this.behaviorField("MatchScaleX")), JR.equals(true, this.behaviorField("MatchScaleY")), JR.equals(true, this.behaviorField("MatchAngle")), JR.equals(true, this.behaviorField("MatchAnimation")), JR.equals(true, this.behaviorField("MatchAnimationFrame")), JR.equals(true, this.behaviorField("MatchHorizontalFlip")), JR.equals(true, this.behaviorField("MatchVerticalFlip")))
        ()
    
    member this.snapPointyGrid() : unit =
        let mutable jflow = 0
        let mutable width : float = this.number("CellWidth")
        let mutable height : float = this.number("CellHeight")
        if (width <= (0.0)) || (height <= (0.0)) then
            jflow <- 1
        if jflow = 0 then
            let mutable offsetX : float = this.number("OffsetX")
            let mutable offsetY : float = this.number("OffsetY")
            let jarr16 = JR.toArray(this.layers("Object"))
            let mutable ji16 = 0
            while ji16 < jarr16.Length do
                let mutable layer : GDGameLayer = (box (jarr16.[ji16]) :?> GDGameLayer)
                ji16 <- ji16 + 1
                let mutable z : float = (((float (layer.gdObject.Y())) - offsetY) * (4.0)) / ((3.0) * height)
                let mutable x : float = (((float (layer.gdObject.X())) - offsetX) / width) - (0.5 * z)
                let mutable y : float = (-(x)) - z
                let mutable column : float = JMath.floor((x + 0.5))
                let mutable row : float = JMath.floor((z + 0.5))
                let mutable diagonal : float = JMath.floor((y + 0.5))
                let mutable dx : float = JMath.abs((column - x))
                let mutable dy : float = JMath.abs((diagonal - y))
                let mutable dz : float = JMath.abs((row - z))
                if (dx > dy) && (dx > dz) then
                    column <- (-(diagonal)) - row
                elif dy <= dz then
                    row <- (-(column)) - diagonal
                let mutable px : int = int (JMath.round((((column + (row * 0.5)) * width) + offsetX)))
                let mutable py : int = int (JMath.round((((row * 0.75) * height) + offsetY)))
                layer.setPosition(px, py, layer.getZP())
                layer.updateGDObject(0L)
    
    member this.setNoiseFrequency() : unit =
        let mutable name : string = JR.nn(JR.nn(this.extension) + JR.nn("/")) + JR.str(this.arguments.get("Name"))
        ignore (this.state.noiseFrequencies.put(name, Double.valueOf(Double.parseDouble(JString.valueOf(this.arguments.get("Frequency"))))))
        ()
    
    member this.readNoiseFrequency() : unit =
        let mutable name : string = JR.nn(JR.nn(this.extension) + JR.nn("/")) + JR.str(this.arguments.get("Name"))
        this.result <- ((box (this.state.noiseFrequencies.getOrDefault(name, Double.valueOf(0.0))) :?> Double)).doubleValue()
    
    member this.assign(path: string, op: string, source: string) : unit =
        this.assign(this.scene, this.indexedPath(path), op, source)
        ()
    
    member this.assign(owner: obj, path: string, op: string, source: string) : unit =
        let mutable jflow = 0
        let mutable right : float = this.number(source)
        if JString.equals("=", op) then
            this.variables.set(owner, path, Double.valueOf(right))
            jflow <- 1
        if jflow = 0 then
            let mutable left : float = (if this.variables.has(owner, path) then ((box (this.variables.get(owner, path)) :?> Number)).doubleValue() else 0.0)
            let jsw17 = op
            let mutable jfall17 = false
            if jflow = 0 && (jfall17 || jsw17 = "+") then
                this.variables.set(owner, path, Double.valueOf((left + right)))
                jflow <- 100017
                jfall17 <- true
            if jflow = 0 && (jfall17 || jsw17 = "-") then
                this.variables.set(owner, path, Double.valueOf((left - right)))
                jflow <- 100017
                jfall17 <- true
            if jflow = 0 && (jfall17 || jsw17 = "*") then
                this.variables.set(owner, path, Double.valueOf((left * right)))
                jflow <- 100017
                jfall17 <- true
            if jflow = 0 && (jfall17 || jsw17 = "/") then
                this.variables.set(owner, path, Double.valueOf((left / right)))
                jflow <- 100017
                jfall17 <- true
            if jflow = 0 && (jfall17 || not (false || jsw17 = "+" || jsw17 = "-" || jsw17 = "*" || jsw17 = "/")) then
                raise ((new JIllegalArgumentException((JR.nn("Assignment ") + JR.nn(op)))))
                jfall17 <- true
            if jflow = 100017 then jflow <- 0
    
    member this.firstStep(event_: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable layer : GDGameLayer = this.target("Object")
        let mutable key : string = this.propertyPath(JString.valueOf(this.arguments.get("Behavior")), (JR.nn("firstStep") + JR.nn(event_)))
        if this.variables.has(layer.gdObject, key) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.variables.set(layer.gdObject, key, true)
            jret <- true
            jflow <- 1
        jret
    
    member this.timerSeconds(params_: string[]) : float =
        this.state.objectSeconds(this.target(params_.[0]), this.text(params_.[1]))
    
    member this.dispatch(type_: string, parameters: string[]) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        let mutable function_ : GDNode = this.game.extensionNode((JR.nn(JString.replace(type_, "::", "__")) + JR.nn("GDNode")), this.registry)
        let mutable callerSlot : bool = ((((box (function_) :? GDExtensionExpression)) && (JString.indexOf(type_, "::") = JString.lastIndexOf(type_, "::"))) && (parameters.Length > ((box (function_) :?> GDExtensionExpression)).names.Length)) && ((box (this.arguments.get(parameters.[0])) :? GDGameLayer))
        let mutable start : int = (if (parameters.Length > 0) && (JString.isEmpty(parameters.[0]) || callerSlot) then 1 else 0)
        let mutable args : obj[] = (Array.zeroCreate<obj> (parameters.Length + 1))
        let mutable i : int = start
        while i < parameters.Length do
            let mutable token : string = parameters.[i]
            let mutable dot : int = JString.indexOf(token, int ('.'))
            if this.factories.containsKey(token) then
                args.[(i - start) + 1] <- this.factories.get(token)
            elif (dot > 0) && ((box (this.arguments.get(JString.substring(token, 0, dot))) :? Map)) then
                args.[(i - start) + 1] <- this.variables.get(this.arguments.get(JString.substring(token, 0, dot)), JString.substring(token, (dot + 1)))
            elif this.arguments.containsKey(token) then
                args.[(i - start) + 1] <- this.arguments.get(token)
            elif (((box (function_) :? GDExtensionExpression)) && ((box (function_) :?> GDExtensionExpression)).numericParameter(((i - start) + 1))) && (not (JString.isEmpty(token))) then
                args.[(i - start) + 1] <- Double.valueOf(this.number(token))
            elif JString.contains(token, "::") then
                args.[(i - start) + 1] <- this.property(JString.replace(token, "::this.gdUtil.", "::"))
            else
                args.[(i - start) + 1] <- this.text(token)
            i <- i + 1
        if (box (function_) :? GDExtensionExpression) then
            let mutable action : GDExtensionExpression = (box (function_) :?> GDExtensionExpression)
            let mutable getterName : string = action.operatorGetter()
            if ((not (JString.isEmpty(getterName))) && (args.Length > 2)) && (parameters.Length >= (start + 2)) then
                let mutable operator : string = parameters.[start]
                let mutable operand : float = this.number(parameters.[start + 1])
                let mutable target : int = action.names.Length - 1
                JSystem.arraycopy(args, 3, args, 1, (target - 1))
                let mutable value : float = operand
                if not (JString.equals("=", operator)) then
                    let mutable getter : GDNode = this.game.extensionNode(getterName, this.registry)
                    ignore (getter.processExtensionParams(args, (Array.zeroCreate<int> (args.Length)), (Array.zeroCreate<int64> (args.Length)), (Array.zeroCreate<float32> (args.Length))))
                    let mutable previous : float = ((box (getter.getReturnValue()) :?> Number)).doubleValue()
                    let jsw19 = operator
                    let mutable jfall19 = false
                    if jflow = 0 && (jfall19 || jsw19 = "+") then
                        value <- previous + operand
                        jflow <- 100019
                        jfall19 <- true
                    if jflow = 0 && (jfall19 || jsw19 = "-") then
                        value <- previous - operand
                        jflow <- 100019
                        jfall19 <- true
                    if jflow = 0 && (jfall19 || jsw19 = "*") then
                        value <- previous * operand
                        jflow <- 100019
                        jfall19 <- true
                    if jflow = 0 && (jfall19 || jsw19 = "/") then
                        value <- previous / operand
                        jflow <- 100019
                        jfall19 <- true
                    if jflow = 0 && (jfall19 || not (false || jsw19 = "+" || jsw19 = "-" || jsw19 = "*" || jsw19 = "/")) then
                        raise ((new JIllegalArgumentException((JR.nn("Unsupported operator ") + JR.nn(operator)))))
                        jfall19 <- true
                    if jflow = 100019 then jflow <- 0
                if jflow = 0 then
                    args.[target] <- Double.valueOf(value)
        if jflow = 0 then
            ignore (function_.processExtensionParams(args, (Array.zeroCreate<int> (args.Length)), (Array.zeroCreate<int64> (args.Length)), (Array.zeroCreate<float32> (args.Length))))
            jret <- box (function_.getReturnValue())
            jflow <- 1
        jret
    
    member this.condition(type_: string, inverted: bool, parameters: string[]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.receiverDeleted then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if JString.startsWith(type_, "PlayingCard::PlayingCard::Check") then
                jret <- inverted <> this.checkCard(this.target(parameters.[0]), type_, JString.valueOf(this.arguments.getOrDefault(parameters.[1], parameters.[1])), parameters.[2])
                jflow <- 1
            if jflow = 0 then
                if JString.equals("GlobalVolume", type_) then
                    jret <- inverted <> GDInstructionOperands.compare(this.game.masterVolume(), parameters.[1], this.number(parameters.[2]))
                    jflow <- 1
                if jflow = 0 then
                    if JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", type_) || JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", type_) then
                        jret <- inverted <> this.state.justSwitched(this.target(parameters.[0]), JString.endsWith(type_, "BeenChecked"))
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", type_) then
                            let mutable button : GDGameLayer = this.target(parameters.[0])
                            jret <- inverted <> (button.isVisible() && this.state.hovered(button, this.util.MouseX(), this.util.MouseY()))
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equals("ObjectTimer", type_) then
                                jret <- inverted <> (this.timerSeconds(parameters) > this.number(parameters.[2]))
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals("CompareObjectTimer", type_) then
                                    jret <- inverted <> GDInstructionOperands.compare(this.timerSeconds(parameters), parameters.[2], this.number(parameters.[3]))
                                    jflow <- 1
                                if jflow = 0 then
                                    let jsw20 = type_
                                    let mutable jfall20 = false
                                    if jflow = 0 && (jfall20 || jsw20 = "VarGlobal") then
                                        jret <- inverted <> GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters.[0])), parameters.[1], this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "NumberVariable" || jsw20 = "BuiltinCommonInstructions::CompareNumbers") then
                                        jret <- inverted <> GDInstructionOperands.compare(this.number(parameters.[0]), parameters.[1], this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "BehaviorActivated") then
                                        jret <- inverted <> this.state.enabled(this.target(parameters.[0]), JString.valueOf(this.arguments.getOrDefault(parameters.[1], parameters.[1])))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "Speed" || jsw20 = "Vitesse") then
                                        jret <- inverted <> GDInstructionOperands.compare(this.state.eventForces.speed(this.target(parameters.[0])), parameters.[1], this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "MouseButtonPressed") then
                                        jret <- inverted <> this.state.pointerDown()
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "IsCursorOnObject") then
                                        jret <- inverted <> this.state.hovered(this.target(parameters.[0]), this.util.MouseX(), this.util.MouseY())
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "CompareObjectText" || jsw20 = "TextObject::String") then
                                        jret <- inverted <> GDInstructionOperands.compare(float (JString.compareTo(this.target(parameters.[0]).Text(), this.text(parameters.[2]))), parameters.[1], 0.0)
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "VarObjet") then
                                        let mutable layer : GDGameLayer = this.target(parameters.[0])
                                        let mutable path : string = this.indexedPath(parameters.[1])
                                        let mutable current : obj = (if this.variables.has(layer.gdObject, path) then (box (this.variables.get(layer.gdObject, path))) else (box (Integer.valueOf(0))))
                                        let mutable numericText : string = JString.trim(JString.valueOf(current))
                                        let mutable number : float = (if JString.isEmpty(numericText) then 0.0 else Double.parseDouble(numericText))
                                        jret <- inverted <> GDInstructionOperands.compare(number, parameters.[2], this.number(parameters.[3]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "VariableChildExists2") then
                                        if this.arguments.containsKey(parameters.[0]) then
                                            jret <- inverted <> this.variables.has(this.arguments.get(parameters.[0]), this.text(parameters.[1]))
                                            jflow <- 1
                                        if jflow = 0 then
                                            jflow <- 100020
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "BooleanVariable") then
                                        if JString.contains(parameters.[0], "[") then
                                            jret <- inverted <> (JR.equals(true, this.variables.get(this.scene, this.indexedPath(parameters.[0]))) = this.truth(parameters.[1]))
                                            jflow <- 1
                                        if jflow = 0 then
                                            if this.arguments.containsKey(parameters.[0]) then
                                                jret <- inverted <> (this.truth(JString.valueOf(this.arguments.get(parameters.[0]))) = this.truth(parameters.[1]))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if this.hasBehaviorField(parameters.[0]) then
                                                    jret <- inverted <> (JR.equals(true, this.behaviorField(parameters.[0])) = this.truth(parameters.[1]))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jflow <- 100020
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "StringVariable") then
                                        if this.arguments.containsKey(parameters.[0]) || this.hasBehaviorField(parameters.[0]) then
                                            let mutable source : obj = (if this.arguments.containsKey(parameters.[0]) then box (this.arguments.get(parameters.[0])) else box (this.behaviorField(parameters.[0])))
                                            jret <- inverted <> GDInstructionOperands.compare(float (JString.compareTo(JString.valueOf(source), this.text(parameters.[2]))), parameters.[1], 0.0)
                                            jflow <- 1
                                        if jflow = 0 then
                                            jflow <- 100020
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "CompareArgumentAsString") then
                                        let mutable argument : string = JString.valueOf(this.arguments.getOrDefault(this.text(parameters.[0]), ""))
                                        jret <- inverted <> GDInstructionOperands.compare(float (JString.compareTo(argument, this.text(parameters.[2]))), parameters.[1], 0.0)
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "TiledSpriteObject::Opacity") then
                                        jret <- inverted <> GDInstructionOperands.compare(float (this.target(parameters.[0]).gdObject.opacity), parameters.[1], this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "SceneVariableAsBoolean") then
                                        jret <- inverted <> (JR.equals(true, this.variables.get(this.scene, parameters.[0])) = this.truth(parameters.[1]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "DepartScene") then
                                        jret <- inverted <> this.state.sceneStarted
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "KeyFromTextPressed") then
                                        jret <- inverted <> this.state.held(this.text(parameters.[1]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "KeyFromTextReleased") then
                                        jret <- inverted <> this.state.justReleased(this.text(parameters.[1]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "CollisionNP") then
                                        jret <- inverted <> this.collides(parameters.[0], parameters.[1])
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "FlippableCapability::FlippableBehavior::FlippedY" || jsw20 = "FlippedY") then
                                        jret <- inverted <> (this.target(parameters.[0]).gdObject.scaleY < (0.0f))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "FlippableCapability::FlippableBehavior::FlippedX" || jsw20 = "FlippedX") then
                                        jret <- inverted <> (this.target(parameters.[0]).gdObject.scaleX < (0.0f))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "Distance") then
                                        let mutable dx : float = this.number((JR.nn(parameters.[0]) + JR.nn(".CenterX()"))) - this.number((JR.nn(parameters.[1]) + JR.nn(".CenterX()")))
                                        let mutable dy : float = this.number((JR.nn(parameters.[0]) + JR.nn(".CenterY()"))) - this.number((JR.nn(parameters.[1]) + JR.nn(".CenterY()")))
                                        jret <- inverted <> (JMath.hypot(dx, dy) <= this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "ObjectVariableAsBoolean") then
                                        let mutable flag : obj = this.variables.get(this.target(parameters.[0]).gdObject, parameters.[1])
                                        jret <- inverted <> (JR.equals(true, flag) = this.truth(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "PosX" || jsw20 = "PosY") then
                                        let mutable position : float = this.number((JR.nn(JR.nn(JR.nn(parameters.[0]) + JR.nn(".")) + JR.nn(JString.substring(type_, 3))) + JR.nn("()")))
                                        jret <- inverted <> GDInstructionOperands.compare(position, parameters.[1], this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "BoundingBoxCenterX" || jsw20 = "BoundingBoxLeft" || jsw20 = "BoundingBoxRight" || jsw20 = "BoundingBoxCenterY" || jsw20 = "BoundingBoxTop" || jsw20 = "BoundingBoxBottom") then
                                        jret <- inverted <> GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters.[0]).gdObject, type_), parameters.[1], this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "PickedInstancesCount") then
                                        jret <- inverted <> GDInstructionOperands.compare(float (this.layers(parameters.[0]).size()), parameters.[1], this.number(parameters.[2]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle") then
                                        jret <- inverted <> this.scene.instructions.platforms.moving(this.target(parameters.[0]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "PlatformBehavior::CanJump") then
                                        jret <- inverted <> this.state.platforms.canJump(this.target(parameters.[0]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "PlatformBehavior::IsJumping") then
                                        jret <- inverted <> this.state.platforms.jumping(this.target(parameters.[0]))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || jsw20 = "GetArgumentAsBoolean") then
                                        jret <- inverted <> this.truth(JString.valueOf(this.arguments.get(GDInstructionOperands.unquote(parameters.[0]))))
                                        jflow <- 1
                                        jfall20 <- true
                                    if jflow = 0 && (jfall20 || not (false || jsw20 = "VarGlobal" || jsw20 = "NumberVariable" || jsw20 = "BuiltinCommonInstructions::CompareNumbers" || jsw20 = "BehaviorActivated" || jsw20 = "Speed" || jsw20 = "Vitesse" || jsw20 = "MouseButtonPressed" || jsw20 = "IsCursorOnObject" || jsw20 = "CompareObjectText" || jsw20 = "TextObject::String" || jsw20 = "VarObjet" || jsw20 = "VariableChildExists2" || jsw20 = "BooleanVariable" || jsw20 = "StringVariable" || jsw20 = "CompareArgumentAsString" || jsw20 = "TiledSpriteObject::Opacity" || jsw20 = "SceneVariableAsBoolean" || jsw20 = "DepartScene" || jsw20 = "KeyFromTextPressed" || jsw20 = "KeyFromTextReleased" || jsw20 = "CollisionNP" || jsw20 = "FlippableCapability::FlippableBehavior::FlippedY" || jsw20 = "FlippedY" || jsw20 = "FlippableCapability::FlippableBehavior::FlippedX" || jsw20 = "FlippedX" || jsw20 = "Distance" || jsw20 = "ObjectVariableAsBoolean" || jsw20 = "PosX" || jsw20 = "PosY" || jsw20 = "BoundingBoxCenterX" || jsw20 = "BoundingBoxLeft" || jsw20 = "BoundingBoxRight" || jsw20 = "BoundingBoxCenterY" || jsw20 = "BoundingBoxTop" || jsw20 = "BoundingBoxBottom" || jsw20 = "PickedInstancesCount" || jsw20 = "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" || jsw20 = "PlatformBehavior::CanJump" || jsw20 = "PlatformBehavior::IsJumping" || jsw20 = "GetArgumentAsBoolean")) then
                                        jflow <- 100020
                                        jfall20 <- true
                                    if jflow = 100020 then jflow <- 0
                                    if jflow = 0 then
                                        if JString.equals(type_, "LayerVisible") then
                                            let mutable layer : GDGameLayer = this.target("Object")
                                            jret <- inverted <> (layer.isVisible() && JString.equals(layer.gdObject.gdLayerName, this.text(parameters.[1])))
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals(type_, "Visible") then
                                                jret <- inverted <> this.target(parameters.[0]).isVisible()
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals(type_, "SourisX") || JString.equals(type_, "SourisY") then
                                                    let mutable layer : string = this.text(parameters.[3])
                                                    let mutable coordinate : float = float ((if JString.equals(type_, "SourisX") then this.util.MouseX() + this.state.cameraLeft(layer) else this.util.MouseY() + this.state.cameraTop(layer)))
                                                    jret <- inverted <> GDInstructionOperands.compare(coordinate, parameters.[1], this.number(parameters.[2]))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.equals(type_, "SourisBouton") then
                                                        jret <- inverted <> this.state.touchStarted
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if JString.equals(type_, "Egal") then
                                                            jret <- inverted <> GDInstructionOperands.compare(this.number(parameters.[0]), parameters.[1], this.number(parameters.[2]))
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            let mutable property : int = JString.lastIndexOf(type_, "::Property")
                                                            if property > 0 then
                                                                let mutable name : string = this.propertyPath(JString.valueOf(this.arguments.get(parameters.[1])), JString.substring(type_, (property + 10)))
                                                                let mutable value : obj = this.variables.get(this.target(parameters.[0]).gdObject, name)
                                                                if parameters.Length = 2 then
                                                                    jret <- inverted <> JR.equals(true, value)
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    if (box (value) :? string) then
                                                                        jret <- inverted <> GDInstructionOperands.compare(float (JString.compareTo(((box (value) :?> string)), this.text(parameters.[3]))), parameters.[2], 0.0)
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        jret <- inverted <> GDInstructionOperands.compare(((box (value) :?> Number)).doubleValue(), parameters.[2], this.number(parameters.[3]))
                                                                        jflow <- 1
                                                            if jflow = 0 then
                                                                if JString.startsWith(type_, (JR.nn(this.extension) + JR.nn("::"))) then
                                                                    jret <- inverted <> JR.equals(true, this.dispatch(type_, parameters))
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    if JString.equals("VarScene", type_) then
                                                                        if JString.endsWith(parameters.[0], "]") then
                                                                            jret <- inverted <> GDInstructionOperands.compare(this.number(parameters.[0]), parameters.[1], this.number(parameters.[2]))
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            let mutable path : string = this.indexedPath(parameters.[0])
                                                                            let mutable left : obj = (if this.variables.has(this.scene, path) then (box (this.variables.get(this.scene, path))) else (box (Integer.valueOf(0))))
                                                                            jret <- inverted <> GDInstructionOperands.compare(((box (left) :?> Number)).doubleValue(), parameters.[1], this.number(parameters.[2]))
                                                                            jflow <- 1
                                                                    if jflow = 0 then
                                                                        if JString.equals("Angle", type_) then
                                                                            let mutable layer : GDGameLayer = (box (this.arguments.get(parameters.[0])) :?> GDGameLayer)
                                                                            jret <- inverted <> GDInstructionOperands.compare(float (layer.gdObject.Angle()), parameters.[1], this.number(parameters.[2]))
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            let mutable instruction : GDInstruction = (new GDInstruction(this.scene, this.game, (Array.zeroCreate<BasicArrayList> (0)), type_, inverted, parameters))
                                                                            instruction.arguments.putAll(this.arguments)
                                                                            jret <- instruction.execute()
                                                                            jflow <- 1
        jret
    
    member this.truth(value: string) : bool =
        (JString.equalsIgnoreCase("true", value) || JString.equalsIgnoreCase("yes", value)) || JString.equals("1", value)
    
    member this.overlap(a: GDGameLayer, b: GDGameLayer) : bool =
        ((((not (JR.same(a, b))) && (a.gdObject.X() < b.gdObject.X2())) && (a.gdObject.X2() > b.gdObject.X())) && (a.gdObject.Y() < b.gdObject.Y2())) && (a.gdObject.Y2() > b.gdObject.Y())
    
    member this.collides(first: string, second: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.arguments.containsKey(first)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable a : GDGameLayer = this.target(first)
            let jarr21 = JR.toArray(this.layers(second))
            let mutable ji21 = 0
            while jflow = 0 && (ji21 < jarr21.Length) do
                let mutable b : GDGameLayer = (box (jarr21.[ji21]) :?> GDGameLayer)
                ji21 <- ji21 + 1
                if this.overlap(a, b) then
                    jret <- true
                    jflow <- 1
                if jflow = 200021 then jflow <- 0
            if jflow = 100021 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    member this.separate(a: GDGameLayer, b: GDGameLayer) : unit =
        let mutable jflow = 0
        if not (this.overlap(a, b)) then
            jflow <- 1
        if jflow = 0 then
            let mutable left : int = b.gdObject.X() - a.gdObject.X2()
            let mutable right : int = b.gdObject.X2() - a.gdObject.X()
            let mutable top : int = b.gdObject.Y() - a.gdObject.Y2()
            let mutable bottom : int = b.gdObject.Y2() - a.gdObject.Y()
            let mutable dx : int = (if JMath.abs(left) < JMath.abs(right) then left else right)
            let mutable dy : int = (if JMath.abs(top) < JMath.abs(bottom) then top else bottom)
            let mutable horizontal : bool = JMath.abs(dx) < JMath.abs(dy)
            a.setPosition((a.gdObject.X() + ((if horizontal then dx else 0))), (a.gdObject.Y() + ((if horizontal then 0 else dy))), a.getZP())
            a.updateGDObject(0L)
        ()
    
    member this.target(name: string) : GDGameLayer =
        let mutable value : obj = this.arguments.get(name)
        if not (((box (value) :? GDGameLayer))) then
            raise ((new JIllegalArgumentException((JR.nn("Missing object ") + JR.nn(name)))))
        (box (value) :?> GDGameLayer)
    
    member this.propertyPath(behavior: string, property: string) : string =
        JR.nn(JR.nn(JR.nn("__behavior.") + JR.nn(behavior)) + JR.nn(".")) + JR.nn(property)
    
    member this.defaultValue(key: string, type_: string, value: string) : unit =
        let mutable path : string = this.propertyPath(JString.valueOf(this.arguments.get("Behavior")), key)
        let mutable owner : GDGameLayer = this.target("Object")
        if not (this.variables.has(owner.gdObject, path)) then
            let mutable initial : obj = null
            if JString.equals(type_, "Number") then
                initial <- Double.valueOf((if JString.isEmpty(value) then 0.0 else Double.parseDouble(JString.replace(value, ',', '.'))))
            elif JString.equals(type_, "Boolean") then
                initial <- Boolean.valueOf(value)
            else
                initial <- value
            this.variables.set(owner.gdObject, path, initial)
    
    member this.fieldPath(key: string) : string =
        this.propertyPath(JString.valueOf(this.arguments.get("Behavior")), key)
    
    member this.hasBehaviorField(key: string) : bool =
        (this.arguments.containsKey("Behavior") && ((box (this.arguments.get("Object")) :? GDGameLayer))) && this.variables.has(this.target("Object").gdObject, this.fieldPath(key))
    
    member this.behaviorField(key: string) : obj =
        box (this.variables.get(this.target("Object").gdObject, this.fieldPath(key)))
    
    override this.text(value: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable expression : string = JString.trim(value)
        if (not (this.arguments.containsKey(expression))) && this.hasBehaviorField(expression) then
            let mutable field : obj = this.behaviorField(expression)
            if (box (field) :? string) then
                jret <- (box (field) :?> string)
                jflow <- 1
        if jflow = 0 then
            let mutable dot : int = JString.indexOf(expression, int ('.'))
            let mutable separator : int = JString.indexOf(expression, "::")
            if ((((((dot > 0) && (separator > dot)) && JString.endsWith(expression, "()")) && (JString.indexOf(expression, int ('(')) = (JString.length(expression) - 2))) && ((box (this.arguments.get(JString.substring(expression, 0, dot))) :? GDGameLayer))) && (JString.indexOf(expression, int (' ')) < 0)) && (JString.indexOf(expression, int ('+')) < 0) then
                jret <- JString.valueOf(this.property(JString.replace(expression, "::this.gdUtil.", "::")))
                jflow <- 1
            if jflow = 0 then
                jret <- base.text(value)
                jflow <- 1
        jret
    
    member this.property(expression: string) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        let mutable dot : int = JString.indexOf(expression, int ('.'))
        let mutable marker : int = JString.indexOf(expression, "::")
        let mutable name : string = JString.substring(expression, (dot + 1), marker)
        let mutable behavior : string = JString.valueOf(this.arguments.getOrDefault(name, name))
        let mutable owner : GDGameLayer = this.target(JString.substring(expression, 0, dot))
        let mutable member_ : string = JString.substring(expression, (marker + 2), (JString.length(expression) - 2))
        if JString.equals("PlayingCard", behavior) || (JString.equals("Behavior", name) && JString.equals("PlayingCard", this.behaviorType)) then
            if (JString.equals("Value", member_) || JString.equals("SuiteId", member_)) || JString.equals("Id", member_) then
                jret <- box (Double.valueOf(GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member_)))
                jflow <- 1
        if jflow = 0 then
            if JString.equals(member_, "MaxSpeed") then
                jret <- box (Double.valueOf(this.state.platforms.maximumSpeed(owner)))
                jflow <- 1
            if jflow = 0 then
                if JString.startsWith(member_, "Property") then
                    jret <- box (this.variables.get(owner.gdObject, this.propertyPath(behavior, JString.substring(member_, 8))))
                    jflow <- 1
                if jflow = 0 then
                    let mutable type_ : string = (if JString.equals("Behavior", name) && (not (JString.isEmpty(this.behaviorType))) then this.behaviorType else behavior)
                    let mutable node : GDNode = this.game.extensionNode((JR.nn(JR.nn(JR.nn(JR.nn(JR.nn(this.extension) + JR.nn("__")) + JR.nn(type_)) + JR.nn("__")) + JR.nn(member_)) + JR.nn("GDNode")), this.registry)
                    ignore (node.processExtensionParams(([| this; owner; behavior |] : obj[]), (Array.zeroCreate<int> (3)), (Array.zeroCreate<int64> (3)), (Array.zeroCreate<float32> (3))))
                    jret <- box (node.getReturnValue())
                    jflow <- 1
        jret
    
    override this.number(source: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable expression : string = JString.replace(JString.replace(JString.trim(source), "::this.gdUtil.", "::"), "this.gdUtil.", "")
        if JString.startsWith(expression, "PlayingCard::") then
            jret <- base.number(expression)
            jflow <- 1
        if jflow = 0 then
            if this.hasBehaviorField(expression) && ((box (this.behaviorField(expression)) :? Number)) then
                jret <- ((box (this.behaviorField(expression)) :?> Number)).doubleValue()
                jflow <- 1
            if jflow = 0 then
                if JString.startsWith(expression, "Inventories[") then
                    jret <- base.number(this.structurePath(expression))
                    jflow <- 1
                if jflow = 0 then
                    if JString.startsWith(expression, "round(") && JString.endsWith(expression, ")") then
                        jret <- float (JMath.round(this.number(JString.substring(expression, 6, (JString.length(expression) - 1)))))
                        jflow <- 1
                    if jflow = 0 then
                        if JString.startsWith(expression, "RandomFloatInRange(") && JString.endsWith(expression, ")") then
                            let mutable args : string = JString.substring(expression, 19, (JString.length(expression) - 1))
                            let mutable split : int = GDInstructionOperands.operator(args, ",")
                            jret <- float (this.util.RandomFloatInRange(this.number(JString.substring(args, 0, split)), this.number(JString.substring(args, (split + 1)))))
                            jflow <- 1
                        if jflow = 0 then
                            if JString.startsWith(expression, "max(") && JString.endsWith(expression, ")") then
                                let mutable args : string = JString.substring(expression, 4, (JString.length(expression) - 1))
                                let mutable split : int = GDInstructionOperands.operator(args, ",")
                                jret <- JMath.max(this.number(JString.substring(args, 0, split)), this.number(JString.substring(args, (split + 1))))
                                jflow <- 1
                            if jflow = 0 then
                                let mutable dot : int = JString.indexOf(expression, int ('.'))
                                if ((((((((dot > 0) && (JString.indexOf(expression, "::") > dot)) && ((box (this.arguments.get(JString.substring(expression, 0, dot))) :? GDGameLayer))) && JString.endsWith(expression, "()")) && (JString.indexOf(expression, int ('(')) = (JString.length(expression) - 2))) && (JString.indexOf(expression, int ('*')) < 0)) && (JString.indexOf(expression, int ('/')) < 0)) && (JString.indexOf(expression, int ('+')) < 0)) && (JString.indexOf(expression, int ('-')) < 0) then
                                    jret <- ((box (this.property(expression)) :?> Number)).doubleValue()
                                    jflow <- 1
                                if jflow = 0 then
                                    jret <- base.number(expression)
                                    jflow <- 1
        jret
    
    member this.paintColor(drawing: GDPrimitiveDrawing, color: string, alpha: int) : unit =
        let mutable first : int = JString.indexOf(color, int (';'))
        let mutable last : int = JString.lastIndexOf(color, int (';'))
        let mutable rgb : int = ((Integer.parseInt(JString.substring(color, 0, first)) * 65536) + (Integer.parseInt(JString.substring(color, (first + 1), last)) * 256)) + Integer.parseInt(JString.substring(color, (last + 1)))
        drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA((alpha <<< 24), rgb))
        ()
    
    member this.draw(kind: string, args: string[]) : unit =
        let mutable jflow = 0
        let mutable drawing : GDPrimitiveDrawing = (box (this.target(args.[0]).primitiveDrawing) :?> GDPrimitiveDrawing)
        let jsw22 = kind
        let mutable jfall22 = false
        if jflow = 0 && (jfall22 || jsw22 = "FillOpacity") then
            this.opacity <- JR.d2i(float (this.number(args.[2])))
            jflow <- 1
            jfall22 <- true
        if jflow = 0 && (jfall22 || jsw22 = "OutlineOpacity") then
            this.outlineOpacity <- JR.d2i(float (this.number(args.[2])))
            jflow <- 1
            jfall22 <- true
        if jflow = 0 && (jfall22 || jsw22 = "OutlineSize") then
            this.outlineWidth <- JR.d2i(float (this.number(args.[2])))
            jflow <- 1
            jfall22 <- true
        if jflow = 0 && (jfall22 || jsw22 = "FillColor") then
            this.fillColor <- this.color(args.[1])
            jflow <- 1
            jfall22 <- true
        if jflow = 0 && (jfall22 || jsw22 = "OutlineColor") then
            this.outlineColor <- this.color(args.[1])
            jflow <- 1
            jfall22 <- true
        if jflow = 0 && (jfall22 || jsw22 = "Rectangle") then
            let mutable x : int = JR.d2i(float (this.number(args.[1])))
            let mutable y : int = JR.d2i(float (this.number(args.[2])))
            let mutable right : int = JR.d2i(float (this.number(args.[3])))
            let mutable bottom : int = JR.d2i(float (this.number(args.[4])))
            let mutable border : int = this.outlineWidth
            if border > 0 then
                this.paintColor(drawing, this.outlineColor, this.outlineOpacity)
                drawing.addFillRectangle(x, y, right, bottom)
            this.paintColor(drawing, this.fillColor, this.opacity)
            drawing.addFillRectangle((x + border), (y + border), (right - border), (bottom - border))
            jflow <- 1
            jfall22 <- true
        if jflow = 0 && (jfall22 || jsw22 = "Circle") then
            let mutable cx : int = JR.d2i(float (this.number(args.[1])))
            let mutable cy : int = JR.d2i(float (this.number(args.[2])))
            let mutable radius : int = JR.d2i(float (this.number(args.[3])))
            this.paintColor(drawing, this.fillColor, this.opacity)
            let mutable row : int = -(radius)
            while row <= radius do
                let mutable chord : int = JR.d2i(float (JMath.sqrt(((float (radius) * (float (radius))) - (float (row) * (float (row)))))))
                drawing.addFillRectangle((cx - chord), (cy + row), ((cx + chord) + 1), ((cy + row) + 1))
                row <- row + 1
            jflow <- 1
            jfall22 <- true
        if jflow = 0 && (jfall22 || not (false || jsw22 = "FillOpacity" || jsw22 = "OutlineOpacity" || jsw22 = "OutlineSize" || jsw22 = "FillColor" || jsw22 = "OutlineColor" || jsw22 = "Rectangle" || jsw22 = "Circle")) then
            raise ((new JUnsupportedOperationException((JR.nn("Primitive drawing ") + JR.nn(kind)))))
            jfall22 <- true
        if jflow = 100022 then jflow <- 0
    
    member this.color(arg: string) : string =
        (if JString.contains(arg, "::") then JString.valueOf(this.property(JString.replace(arg, "::this.gdUtil.", "::"))) else this.text(arg))
    
    member this.action(type_: string, inverted: bool, parameters: string[]) : unit =
        let mutable jflow = 0
        if this.receiverDeleted then
            jflow <- 1
        if jflow = 0 then
            let jsw24 = type_
            let mutable jfall24 = false
            if jflow = 0 && (jfall24 || jsw24 = "PlayingCard::PlayingCard::SetCardId") then
                this.setCardId(this.target(parameters.[0]), JString.valueOf(this.arguments.getOrDefault(parameters.[1], parameters.[1])), this.number(parameters.[2]))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "Tween::TweenBehavior::AddObjectWidthTween2" || jsw24 = "Tween::TweenBehavior::AddObjectHeightTween2") then
                ignore (this.state.tweens.startSize(this.target(parameters.[0]), this.text(parameters.[2]), JString.endsWith(type_, "WidthTween2"), this.number(parameters.[3]), this.text(parameters.[4]), this.state.sceneTime(), JR.d2l(float (((1000.0) * this.number(parameters.[5])))), this.truth(parameters.[6])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TextObject::ChangeColor") then
                this.target(parameters.[0]).textStyle().color <- GDRichText.rgb(this.text(parameters.[1]))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TextObject::ShowShadow") then
                this.target(parameters.[0]).textStyle().shadow <- JString.equals("yes", parameters.[1]) || Boolean.parseBoolean(parameters.[1])
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TextObject::SetOutline") then
                let mutable outline : GDRichText = this.target(parameters.[0]).textStyle()
                outline.outline <- GDRichText.rgb(this.text(parameters.[1]))
                outline.outlineWidth <- JR.d2i(float (this.number(parameters.[2])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TextObject::SetShadow") then
                let mutable shadow : GDRichText = this.target(parameters.[0]).textStyle()
                shadow.shadowColor <- GDRichText.rgb(this.text(parameters.[1]))
                shadow.distance <- JR.d2i(float (this.number(parameters.[3])))
                shadow.direction <- this.number(parameters.[4])
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TextObject::Text::SetFontSize") then
                this.target(parameters.[0]).textStyle().size <- JMath.max(1, JR.d2i(float (this.number(parameters.[2]))))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TextObject::String") then
                let mutable label : GDGameLayer = this.target(parameters.[0])
                let mutable content : string = this.text(parameters.[2])
                label.setText((if JString.equals("+", parameters.[1]) then JR.nn(label.Text()) + JR.nn(content) else content))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TiledSpriteObject::Opacity" || jsw24 = "SetX" || jsw24 = "SetY") then
                let mutable eventAction : string = (if JString.equals(type_, "SetX") then "MettreX" else (if JString.equals(type_, "SetY") then "MettreY" else (if JString.equals(type_, "TiledSpriteObject::Opacity") then "Opacity" else type_)))
                let mutable actionArgs : string[] = (box (Arrays.copyOf((box (parameters) :?> obj[]), parameters.Length)) :?> string[])
                if JString.equals(type_, "SetX") || JString.equals(type_, "SetY") then
                    actionArgs.[2] <- Double.toString_jstatic(this.number(parameters.[2]))
                let mutable action : GDInstruction = (new GDInstruction(this.scene, this.game, (Array.zeroCreate<BasicArrayList> (0)), eventAction, false, actionArgs))
                action.arguments.putAll(this.arguments)
                ignore (action.execute())
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "RotateTowardAngle") then
                let mutable turning : GDGameLayer = this.target(parameters.[0])
                let mutable difference : float = JMath.IEEEremainder((this.number(parameters.[1]) - (float (turning.gdObject.Angle()))), 360.0)
                let mutable speedLimit : float = JMath.abs(this.number(parameters.[2]))
                let mutable maxTurn : float = (if speedLimit = (0.0) then 180.0 else speedLimit * this.util.TimeDelta())
                ignore (this.state.eventForces.rotate(turning, JMath.max(-(maxTurn), JMath.min(maxTurn, difference))))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetAngle") then
                let mutable rotated : GDGameLayer = this.target(parameters.[0])
                rotated.gdObject.setAngle(int16 (JMath.round(this.number(parameters.[2]))), rotated)
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "AddForceTowardPosition" || jsw24 = "RotateTowardPosition") then
                let mutable aimed : GDGameLayer = this.target(parameters.[0])
                let mutable dx : float = this.number(parameters.[1]) - (float (aimed.gdObject.CenterX()))
                let mutable dy : float = this.number(parameters.[2]) - (float (aimed.gdObject.CenterY()))
                if (dx = (0.0)) && (dy = (0.0)) then
                    jflow <- 1
                if jflow = 0 then
                    let mutable direction : float = JMath.toDegrees(JMath.atan2(dy, dx))
                    if JString.equals("AddForceTowardPosition", type_) then
                        ignore (this.state.eventForces.add(aimed, direction, this.number(parameters.[3])))
                    else
                        let mutable current : float = float (aimed.gdObject.Angle())
                        let mutable speed : float = JMath.abs(this.number(parameters.[3]))
                        let mutable limit : float = (if speed = (0.0) then 180.0 else speed * this.util.TimeDelta())
                        let mutable turn : float = JMath.IEEEremainder((direction - current), 360.0)
                        aimed.gdObject.setAngle(int16 (JMath.round((current + JMath.max(-(limit), JMath.min(limit, turn))))), aimed)
                    jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "AddForceAL") then
                ignore (this.state.eventForces.add(this.target(parameters.[0]), this.number(parameters.[1]), this.number(parameters.[2])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "ClearForces" || jsw24 = "Arreter") then
                ignore (this.state.eventForces.stop(this.target(parameters.[0])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetNumberVariable") then
                if this.hasBehaviorField(parameters.[0]) then
                    this.assign(this.target("Object").gdObject, this.fieldPath(parameters.[0]), parameters.[1], parameters.[2])
                    jflow <- 1
                if jflow = 0 then
                    this.assign(parameters.[0], parameters.[1], parameters.[2])
                    jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetBooleanVariable") then
                if this.hasBehaviorField(parameters.[0]) then
                    this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters.[0]), Boolean.valueOf(this.truth(parameters.[1])))
                    jflow <- 1
                if jflow = 0 then
                    jflow <- 100024
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetStringVariable") then
                if (not (this.hasBehaviorField(parameters.[0]))) && JString.equals("=", parameters.[1]) then
                    this.variables.set(this.scene, this.indexedPath(parameters.[0]), this.text(parameters.[2]))
                    jflow <- 1
                if jflow = 0 then
                    if this.hasBehaviorField(parameters.[0]) then
                        let mutable prefix : string = (if JString.equals("+", parameters.[1]) then JString.valueOf(this.behaviorField(parameters.[0])) else "")
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters.[0]), (JR.nn(prefix) + JR.nn(this.text(parameters.[2]))))
                        jflow <- 1
                    if jflow = 0 then
                        jflow <- 100024
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "PlaySound") then
                this.game.playExtensionSound(parameters.[1])
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SceneVariablePushNumber" || jsw24 = "SceneVariableRemoveAt" || jsw24 = "GlobalVariableRemoveAt" || jsw24 = "GlobalVariablePushString" || jsw24 = "PushStringToObjectVariable" || jsw24 = "CopyVariableToArgument" || jsw24 = "CopyVariableToArgument2" || jsw24 = "CopyArgumentToVariable" || jsw24 = "CopyArgumentToVariable2" || jsw24 = "SetZOrder" || jsw24 = "VariableRemoveChild") then
                let mutable operation : string = (if JString.equals("CopyArgumentToVariable", type_) then "CopyArgumentToVariable2" else type_)
                let mutable copyOut : bool = JString.equals(type_, "CopyVariableToArgument") || JString.equals(type_, "CopyVariableToArgument2")
                let mutable operands : string[] = (if copyOut then ([| parameters.[0]; this.indexedPath(parameters.[1]) |] : string[]) else parameters)
                let mutable instruction : GDInstruction = (new GDInstruction(this.scene, this.game, (Array.zeroCreate<BasicArrayList> (0)), operation, false, operands))
                instruction.arguments.putAll(this.arguments)
                ignore (instruction.execute())
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "ResetTimer") then
                this.state.resetTimer(this.text(parameters.[1]))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "RemoveTimer") then
                this.state.removeTimer(this.text(parameters.[1]))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "ModVarGlobal") then
                this.assign(this.game, this.indexedPath(parameters.[0]), parameters.[1], parameters.[2])
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "ModVarGlobalTxt") then
                if true then
                    let mutable path : string = this.indexedPath(parameters.[0])
                    let mutable before : string = (if JString.equals("+", parameters.[1]) && this.variables.has(this.game, path) then this.variables.get(this.game, path).ToString() else "")
                    this.variables.set(this.game, path, (JR.nn(before) + JR.nn(this.text(parameters.[2]))))
                    jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetGlobalVariableAsBoolean") then
                this.variables.set(this.game, this.indexedPath(parameters.[0]), Boolean.valueOf(this.truth(parameters.[1])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "ResetObjectTimer") then
                this.state.resetObjectTimer(this.target(parameters.[0]), this.text(parameters.[1]))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "RemoveObjectTimer") then
                this.state.removeObjectTimer(this.target(parameters.[0]), this.text(parameters.[1]))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetReturnBoolean") then
                this.returned <- Boolean.valueOf(this.truth(parameters.[0]))
                this.hasReturn <- true
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetReturnString") then
                this.returned <- this.text(parameters.[0])
                this.hasReturn <- true
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "EnableEffect" || jsw24 = "SetEffectStringParameter") then
                let mutable effect : GDInstruction = (new GDInstruction(this.scene, this.game, (Array.zeroCreate<BasicArrayList> (0)), type_, false, parameters))
                effect.arguments.putAll(this.arguments)
                ignore (effect.execute())
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetSceneVariableAsBoolean") then
                this.variables.set(this.scene, this.indexedPath(parameters.[0]), Boolean.valueOf(this.truth(parameters.[1])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "Create") then
                let mutable name : string = parameters.[1]
                if not (this.factories.containsKey(name)) then
                    raise ((new JIllegalArgumentException((JR.nn("No creation binding for ") + JR.nn(name)))))
                let mutable created : GDGameLayer = ((box (this.factories.get(name)) :?> GDExtensionObjectList)).create(this.state, JR.d2i(float (this.number(parameters.[2]))), JR.d2i(float (this.number(parameters.[3]))), this.text(parameters.[4]))
                ignore (this.layers(name).add(created))
                this.select_(name, created)
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "ChangeWidth" || jsw24 = "ChangeHeight") then
                let mutable target : GDGameLayer = this.target(parameters.[0])
                let mutable size : int = JR.d2i(float (this.number(parameters.[2])))
                if not (JString.equals("=", parameters.[1])) then
                    raise ((new JUnsupportedOperationException((JR.nn(JR.nn(type_) + JR.nn(" ")) + JR.nn(parameters.[1])))))
                target.gdObject.updateSize((if JString.equals(type_, "ChangeWidth") then size else target.gdObject.width), (if JString.equals(type_, "ChangeHeight") then size else target.gdObject.height))
                target.updateSize()
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "Delete") then
                let jarr25 = JR.toArray(this.layers(parameters.[0]))
                let mutable ji25 = 0
                while ji25 < jarr25.Length do
                    let mutable anyType : GDGameLayer = (box (jarr25.[ji25]) :?> GDGameLayer)
                    ji25 <- ji25 + 1
                    if not (anyType.isDestroyed()) then
                        anyType.setDestroyed(true)
                this.layers(parameters.[0]).clear()
                if JString.equals("Object", parameters.[0]) && this.arguments.containsKey("Behavior") then
                    this.receiverDeleted <- true
                ignore (this.arguments.remove(parameters.[0]))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "TopDownMovementBehavior::SimulateLeftKey" || jsw24 = "TopDownMovementBehavior::SimulateRightKey" || jsw24 = "TopDownMovementBehavior::SimulateUpKey" || jsw24 = "TopDownMovementBehavior::SimulateDownKey") then
                ignore (this.state.topDown.control(this.target(parameters.[0]), JString.substring(type_, (JString.indexOf(type_, "::Simulate") + 10), (JString.length(type_) - 3))))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "PlatformBehavior::SimulateRightKey" || jsw24 = "PlatformBehavior::SimulateLeftKey") then
                ignore (this.state.platforms.control(this.target(parameters.[0]), (if JString.endsWith(type_, "RightKey") then "Right" else "Left")))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "PlatformBehavior::MaxSpeed") then
                ignore (this.state.platforms.setMaximumSpeed(this.target(parameters.[0]), this.number(parameters.[3])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "PlatformBehavior::IgnoreDefaultControls") then
                ignore (this.state.platforms.ignoreControls(this.target(parameters.[0]), this.truth(parameters.[2])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "PlatformBehavior::ChangePlatformType") then
                ignore (this.state.platforms.jumpThrough(this.target(parameters.[0]), JString.equals("Jumpthru", this.text(parameters.[2]))))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetBooleanObjectVariable" || jsw24 = "SetObjectVariableAsBoolean") then
                this.variables.set(this.target(parameters.[0]).gdObject, parameters.[1], Boolean.valueOf(this.truth(parameters.[2])))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SeparateFromObjects") then
                let jarr26 = JR.toArray(this.layers(parameters.[1]))
                let mutable ji26 = 0
                while ji26 < jarr26.Length do
                    let mutable other : GDGameLayer = (box (jarr26.[ji26]) :?> GDGameLayer)
                    ji26 <- ji26 + 1
                    this.separate(this.target(parameters.[0]), other)
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetStringObjectVariable") then
                let mutable ownerLayer : GDGameLayer = this.target(parameters.[0])
                let mutable fieldName : string = this.indexedPath(parameters.[1])
                let mutable prefix : string = (if JString.equals("+", parameters.[2]) && this.variables.has(ownerLayer.gdObject, fieldName) then JString.valueOf(this.variables.get(ownerLayer.gdObject, fieldName)) else "")
                this.variables.set(ownerLayer.gdObject, fieldName, (JR.nn(prefix) + JR.nn(this.text(parameters.[3]))))
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || jsw24 = "SetNumberObjectVariable" || jsw24 = "ModVarObjet") then
                this.assign(this.target(parameters.[0]).gdObject, parameters.[1], parameters.[2], parameters.[3])
                jflow <- 1
                jfall24 <- true
            if jflow = 0 && (jfall24 || not (false || jsw24 = "PlayingCard::PlayingCard::SetCardId" || jsw24 = "Tween::TweenBehavior::AddObjectWidthTween2" || jsw24 = "Tween::TweenBehavior::AddObjectHeightTween2" || jsw24 = "TextObject::ChangeColor" || jsw24 = "TextObject::ShowShadow" || jsw24 = "TextObject::SetOutline" || jsw24 = "TextObject::SetShadow" || jsw24 = "TextObject::Text::SetFontSize" || jsw24 = "TextObject::String" || jsw24 = "TiledSpriteObject::Opacity" || jsw24 = "SetX" || jsw24 = "SetY" || jsw24 = "RotateTowardAngle" || jsw24 = "SetAngle" || jsw24 = "AddForceTowardPosition" || jsw24 = "RotateTowardPosition" || jsw24 = "AddForceAL" || jsw24 = "ClearForces" || jsw24 = "Arreter" || jsw24 = "SetNumberVariable" || jsw24 = "SetBooleanVariable" || jsw24 = "SetStringVariable" || jsw24 = "PlaySound" || jsw24 = "SceneVariablePushNumber" || jsw24 = "SceneVariableRemoveAt" || jsw24 = "GlobalVariableRemoveAt" || jsw24 = "GlobalVariablePushString" || jsw24 = "PushStringToObjectVariable" || jsw24 = "CopyVariableToArgument" || jsw24 = "CopyVariableToArgument2" || jsw24 = "CopyArgumentToVariable" || jsw24 = "CopyArgumentToVariable2" || jsw24 = "SetZOrder" || jsw24 = "VariableRemoveChild" || jsw24 = "ResetTimer" || jsw24 = "RemoveTimer" || jsw24 = "ModVarGlobal" || jsw24 = "ModVarGlobalTxt" || jsw24 = "SetGlobalVariableAsBoolean" || jsw24 = "ResetObjectTimer" || jsw24 = "RemoveObjectTimer" || jsw24 = "SetReturnBoolean" || jsw24 = "SetReturnString" || jsw24 = "EnableEffect" || jsw24 = "SetEffectStringParameter" || jsw24 = "SetSceneVariableAsBoolean" || jsw24 = "Create" || jsw24 = "ChangeWidth" || jsw24 = "ChangeHeight" || jsw24 = "Delete" || jsw24 = "TopDownMovementBehavior::SimulateLeftKey" || jsw24 = "TopDownMovementBehavior::SimulateRightKey" || jsw24 = "TopDownMovementBehavior::SimulateUpKey" || jsw24 = "TopDownMovementBehavior::SimulateDownKey" || jsw24 = "PlatformBehavior::SimulateRightKey" || jsw24 = "PlatformBehavior::SimulateLeftKey" || jsw24 = "PlatformBehavior::MaxSpeed" || jsw24 = "PlatformBehavior::IgnoreDefaultControls" || jsw24 = "PlatformBehavior::ChangePlatformType" || jsw24 = "SetBooleanObjectVariable" || jsw24 = "SetObjectVariableAsBoolean" || jsw24 = "SeparateFromObjects" || jsw24 = "SetStringObjectVariable" || jsw24 = "SetNumberObjectVariable" || jsw24 = "ModVarObjet")) then
                jflow <- 100024
                jfall24 <- true
            if jflow = 100024 then jflow <- 0
            if jflow = 0 then
                if JString.startsWith(type_, "PrimitiveDrawing::") then
                    this.draw(JString.substring(type_, JString.length("PrimitiveDrawing::")), parameters)
                    jflow <- 1
                if jflow = 0 then
                    if ((JString.equals(type_, "Montre") || JString.equals(type_, "Cache")) || JString.equals(type_, "Show")) || JString.equals(type_, "Hide") then
                        this.target(parameters.[0]).setVisible((JString.equals(type_, "Montre") || JString.equals(type_, "Show")))
                        jflow <- 1
                    if jflow = 0 then
                        let mutable separator : int = JString.lastIndexOf(type_, "::")
                        if separator > 0 then
                            let mutable member_ : string = JString.substring(type_, (separator + 2))
                            if JString.startsWith(member_, "SetProperty") && (parameters.Length = 3) then
                                let mutable behavior : string = JString.valueOf(this.arguments.getOrDefault(parameters.[1], parameters.[1]))
                                let mutable path : string = this.propertyPath(behavior, JString.substring(member_, JString.length("SetProperty")))
                                this.variables.set(this.target(parameters.[0]).gdObject, path, Boolean.valueOf(this.truth(parameters.[2])))
                                jflow <- 1
                            if jflow = 0 then
                                if JString.startsWith(member_, "SetProperty") && (parameters.Length = 4) then
                                    let mutable behavior : string = JString.valueOf(this.arguments.getOrDefault(parameters.[1], parameters.[1]))
                                    let mutable path : string = this.propertyPath(behavior, JString.substring(member_, JString.length("SetProperty")))
                                    let mutable owner : obj = this.target(parameters.[0]).gdObject
                                    if (box (this.variables.get(owner, path)) :? string) then
                                        this.variables.set(owner, path, this.text(parameters.[3]))
                                    else
                                        this.assign(owner, path, parameters.[2], parameters.[3])
                                    jflow <- 1
                                if jflow = 0 then
                                    if (parameters.Length >= 4) && JString.equals(parameters.[2], "=") then
                                        let mutable node : GDNode = this.game.extensionNode((JR.nn(JString.replace(type_, "::", "__")) + JR.nn("GDNode")), this.registry)
                                        let mutable objects : obj[] = ([| this; this.target(parameters.[0]); parameters.[1]; Double.valueOf(this.number(parameters.[3])) |] : obj[])
                                        ignore (node.processExtensionParams(objects, (Array.zeroCreate<int> (4)), (Array.zeroCreate<int64> (4)), (Array.zeroCreate<float32> (4))))
                                        jflow <- 1
                        if jflow = 0 then
                            if JString.startsWith(type_, (JR.nn(this.extension) + JR.nn("::"))) then
                                ignore (this.dispatch(type_, parameters))
                                jflow <- 1
                            if jflow = 0 then
                                raise ((new JUnsupportedOperationException((JR.nn("Extension action ") + JR.nn(type_)))))
    
    member this.setResult(expression: string) : unit =
        this.result <- this.number(expression)



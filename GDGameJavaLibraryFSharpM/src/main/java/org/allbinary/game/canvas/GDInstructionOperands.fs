namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDInstructionOperands =
    [<DefaultValue(false)>] val mutable scene : GDSceneGlobals
    [<DefaultValue(false)>] val mutable game : GDGlobals
    [<DefaultValue(false)>] val mutable state : GDInstructionState
    [<DefaultValue(false)>] val mutable variables : GDInstructionVariables
    [<DefaultValue(false)>] val mutable util : GDUtil
    [<DefaultValue(false)>] val mutable arguments : HashMap
    [<DefaultValue(false)>] val mutable selection : ArrayList
    [<DefaultValue(false)>] val mutable other : ArrayList
    [<DefaultValue(false)>] val mutable context : GDGameLayer[]
    [<DefaultValue(false)>] val mutable selected : int
    [<DefaultValue(false)>] val mutable nearestNode : int
    [<DefaultValue(false)>] val mutable instanceFilters : int[]
    [<DefaultValue(false)>] val mutable pointerSource : bool
    [<DefaultValue(false)>] val mutable pointerSelection : string
    [<DefaultValue(false)>] val mutable countLayers : ArrayList
    [<DefaultValue(false)>] val mutable positionFilters : ArrayList
    [<DefaultValue(false)>] val mutable pointOffsetX : int
    [<DefaultValue(false)>] val mutable pointOffsetY : int
    static member RANKS_PER_SUIT : int = 13
    static member SUITS : int = 4
    static member GRID_NEIGHBORS : string = "__Minesweeper.Neighbors"
    [<DefaultValue(false)>] static val mutable private jcell_NO_FILTERS : int[]
    static member NO_FILTERS with get() : int[] = (GDInstructionOperands.jclinit(); GDInstructionOperands.jcell_NO_FILTERS) and set (jvalue: int[]) = (GDInstructionOperands.jclinit(); GDInstructionOperands.jcell_NO_FILTERS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInstructionOperands.jclinitDone then GDInstructionOperands.jclinitRun()
    static member private jclinitRun() : unit =
        GDInstructionOperands.jclinitDone <- true
        try GDInstructionOperands.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDInstructionOperands.jcell_NO_FILTERS <- (Array.zeroCreate<int> (0))
        ()
    member this.jfields_GDInstructionOperands() : unit =
        this.util <- GDUtil.getInstance()
        this.arguments <- (new HashMap())
        this.selection <- (new ArrayList())
        this.other <- (new ArrayList())
        this.context <- (Array.zeroCreate<GDGameLayer> (0))
        this.nearestNode <- -1
        this.instanceFilters <- GDInstructionOperands.NO_FILTERS
        this.pointerSelection <- ""
        this.countLayers <- (new ArrayList())
        this.positionFilters <- (new ArrayList())
        ()
    
    static member cardColor(id_: float) : string =
        GDInstructionOperands.jclinit()
        (if id_ <= (float ((2 * GDInstructionOperands.RANKS_PER_SUIT) - 1)) then "Red" else "Black")
    
    abstract cardId : layer: GDGameLayer * behavior: string -> float
    default this.cardId(layer: GDGameLayer, behavior: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable path : string = JR.nn(JR.nn("__behavior.") + JR.nn(behavior)) + JR.nn(".CardId")
        if not (this.variables.has(layer.gdObject, path)) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            jret <- this.numericVariable(layer.gdObject, path)
            jflow <- 1
        jret
    
    abstract setCardId : layer: GDGameLayer * behavior: string * id_: float -> unit
    default this.setCardId(layer: GDGameLayer, behavior: string, id_: float) : unit =
        this.variables.set(layer.gdObject, (JR.nn(JR.nn("__behavior.") + JR.nn(behavior)) + JR.nn(".CardId")), Double.valueOf(id_))
        ()
    
    static member cardNumber(id_: float, member_: string) : float =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if JString.equals("Value", member_) then
            jret <- id_ % (float (GDInstructionOperands.RANKS_PER_SUIT))
            jflow <- 1
        if jflow = 0 then
            if JString.equals("SuiteId", member_) then
                jret <- JMath.floor((id_ / (float (GDInstructionOperands.RANKS_PER_SUIT))))
                jflow <- 1
            if jflow = 0 then
                if JString.equals("Id", member_) then
                    jret <- id_
                    jflow <- 1
                if jflow = 0 then
                    raise ((new JIllegalArgumentException((JR.nn("Unknown card property ") + JR.nn(member_)))))
        jret
    
    abstract checkCard : layer: GDGameLayer * type_: string * behavior: string * expression: string -> bool
    default this.checkCard(layer: GDGameLayer, type_: string, behavior: string, expression: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable id_ : float = this.cardId(layer, behavior)
        if JString.endsWith(type_, "::CheckColor") then
            jret <- JString.equals(GDInstructionOperands.cardColor(id_), this.text(expression))
            jflow <- 1
        if jflow = 0 then
            jret <- GDInstructionOperands.cardNumber(id_, JString.substring(type_, (JString.lastIndexOf(type_, "::Check") + 7))) = this.number(expression)
            jflow <- 1
        jret
    
    abstract sourceLayer : candidates: ArrayList -> GDGameLayer
    default this.sourceLayer(candidates: ArrayList) : GDGameLayer =
        let mutable jflow = 0
        let mutable jret : GDGameLayer = Unchecked.defaultof<GDGameLayer>
        if this.pointerSource then
            let jarr1 = JR.toArray(candidates)
            let mutable ji1 = 0
            while jflow = 0 && (ji1 < jarr1.Length) do
                let mutable candidate : GDGameLayer = (box (jarr1.[ji1]) :?> GDGameLayer)
                ji1 <- ji1 + 1
                if this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY()) then
                    jret <- candidate
                    jflow <- 1
                if jflow = 200001 then jflow <- 0
            if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            if (this.nearestNode >= 0) && this.state.nearestByNode.containsKey(Integer.valueOf(this.nearestNode)) then
                let mutable nearest : GDGameLayer = (box (this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))) :?> GDGameLayer)
                if candidates.contains(nearest) then
                    jret <- nearest
                    jflow <- 1
            if jflow = 0 then
                if (this.selected < this.selection.size()) && candidates.contains((box (this.selection.get(this.selected)) :?> GDGameLayer)) then
                    jret <- (box (this.selection.get(this.selected)) :?> GDGameLayer)
                    jflow <- 1
                if jflow = 0 then
                    let jarr2 = this.context
                    let mutable ji2 = 0
                    while jflow = 0 && (ji2 < jarr2.Length) do
                        let mutable candidate : GDGameLayer = jarr2.[ji2]
                        ji2 <- ji2 + 1
                        if (not (JR.same(candidate, null))) && candidates.contains(candidate) then
                            jret <- candidate
                            jflow <- 1
                        if jflow = 200002 then jflow <- 0
                    if jflow = 100002 then jflow <- 0
                    if jflow = 0 then
                        jret <- (box (candidates.get(0)) :?> GDGameLayer)
                        jflow <- 1
        jret
    
    abstract addPositionFilter : target: string * horizontal: bool * op: string * threshold: string * inverted: bool -> unit
    default this.addPositionFilter(target: string, horizontal: bool, op: string, threshold: string, inverted: bool) : unit =
        ignore (this.positionFilters.add((new PositionFilter(target, horizontal, op, threshold, inverted))))
        ()
    
    abstract pickedCount : target: string * candidates: ArrayList -> int
    default this.pickedCount(target: string, candidates: ArrayList) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if this.positionFilters.isEmpty() then
            jret <- candidates.size()
            jflow <- 1
        if jflow = 0 then
            let mutable count : int = 0
            let jarr3 = JR.toArray(candidates)
            let mutable ji3 = 0
            while jflow = 0 && (ji3 < jarr3.Length) do
                let mutable candidate : GDGameLayer = (box (jarr3.[ji3]) :?> GDGameLayer)
                ji3 <- ji3 + 1
                let mutable picked : bool = true
                let jarr4 = JR.toArray(this.positionFilters)
                let mutable ji4 = 0
                while jflow = 0 && (ji4 < jarr4.Length) do
                    let mutable filter : PositionFilter = (box (jarr4.[ji4]) :?> PositionFilter)
                    ji4 <- ji4 + 1
                    if JString.equals(filter.target, target) then
                        let mutable position : float = float ((if filter.horizontal then candidate.gdObject.X() else candidate.gdObject.Y()))
                        if filter.inverted = GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold)) then
                            picked <- false
                            jflow <- 100004
                    if jflow = 200004 then jflow <- 0
                if jflow = 100004 then jflow <- 0
                if jflow = 0 then
                    if picked then
                        count <- count + 1
                if jflow = 200003 then jflow <- 0
            if jflow = 100003 then jflow <- 0
            if jflow = 0 then
                jret <- count
                jflow <- 1
        jret
    
    abstract countInstances : target: string * picked: bool -> int
    default this.countInstances(target: string, picked: bool) : int =
        if picked then
            this.collect(target, this.countLayers)
        else
            this.collectScene(target, this.countLayers)
        (if picked then this.pickedCount(target, this.countLayers) else this.countLayers.size())
    
    new (scene: GDSceneGlobals, game: GDGlobals) as this =
        GDInstructionOperands.jclinit()
        {  }
        then
            this.jfields_GDInstructionOperands()
            this.jctor1(scene, game)
    member this.jctor1(scene: GDSceneGlobals, game: GDGlobals) : unit =
        this.scene <- scene
        this.game <- game
        this.state <- scene.instructions
        this.variables <- this.state.variables
        ()
    
    abstract collect : name: string * list_: ArrayList -> unit
    default this.collect(name: string, list_: ArrayList) : unit =
        this.collectScene(name, list_)
        if (not (JString.isEmpty(this.pointerSelection))) && JString.equals(this.pointerSelection, name) then
            let mutable n : int = list_.size() - 1
            while n >= 0 do
                if not (this.state.overPointer((box (list_.get(n)) :?> GDGameLayer), this.util.MouseX(), this.util.MouseY())) then
                    ignore (list_.remove(n))
                n <- n - 1
        let jarr6 = this.instanceFilters
        let mutable ji6 = 0
        while ji6 < jarr6.Length do
            let mutable node : int = jarr6.[ji6]
            ji6 <- ji6 + 1
            this.state.picks(node).restrict(list_)
    
    abstract copyGridFields : source: GDGameLayer * target: GDGameLayer * fields: string[][] -> bool
    default this.copyGridFields(source: GDGameLayer, target: GDGameLayer, fields: string[][]) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if ((((JR.same(source, null))) || ((JR.same(target, null)))) || source.isDestroyed()) || target.isDestroyed() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let jarr7 = fields
            let mutable ji7 = 0
            while jflow = 0 && (ji7 < jarr7.Length) do
                let mutable field : string[] = jarr7.[ji7]
                ji7 <- ji7 + 1
                if not (JString.equals(source.gdObject.name, field.[0])) then
                    jflow <- 200007
                if jflow = 0 then
                    let mutable path : string = field.[1]
                    let mutable value : obj = (if this.variables.has(source.gdObject, path) then (box (this.variables.get(source.gdObject, path))) else (box (field.[2])))
                    this.variables.set(target.gdObject, path, value)
                if jflow = 200007 then jflow <- 0
            if jflow = 100007 then jflow <- 0
            if jflow = 0 then
                jret <- true
                jflow <- 1
        jret
    
    abstract collectScene : name: string * list_: ArrayList -> unit
    default this.collectScene(name: string, list_: ArrayList) : unit =
        let mutable jflow = 0
        ignore (list_.clear())
        if this.state.releasedGroups.containsKey(name) then
            let mutable picked : GDGameLayer = (box (this.state.releasedGroups.get(name)) :?> GDGameLayer)
            if not (picked.isDestroyed()) then
                ignore (list_.add(picked))
            jflow <- 1
        if jflow = 0 then
            this.variables.collect(this.scene, name, list_)
            if list_.isEmpty() then
                this.variables.collect(this.game, name, list_)
    
    abstract owner : path: string -> obj
    default this.owner(path: string) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        let mutable dot : int = JString.indexOf(path, int ('.'))
        let mutable bracket : int = JString.indexOf(path, int ('['))
        let mutable end_ : int = (if bracket < 0 then dot else (if dot < 0 then bracket else JMath.min(dot, bracket)))
        let mutable root : string = (if end_ < 0 then path else JString.substring(path, 0, end_))
        if (not (this.variables.has(this.scene, root))) && this.variables.has(this.game, root) then
            jret <- box (this.game)
            jflow <- 1
        if jflow = 0 then
            jret <- box (this.scene)
            jflow <- 1
        jret
    
    static member unquote(value: string) : string =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if ((JString.length(value) >= 2) && JString.startsWith(value, "\"")) && JString.endsWith(value, "\"") then
            let mutable literal : string = JString.substring(value, 1, (JString.length(value) - 1))
            if JString.indexOf(literal, int ('\\')) < 0 then
                jret <- literal
                jflow <- 1
            if jflow = 0 then
                let mutable text : StringBuilder = (new StringBuilder())
                let mutable i : int = 0
                while i < JString.length(literal) do
                    let mutable ch : char = JString.charAt(literal, i)
                    if ((int (ch)) = int ('\\')) && ((i + 1) < JString.length(literal)) then
                        let mutable escaped : char = JString.charAt(literal, (i <- i + 1; i))
                        if ((int (escaped)) <> int ('\\')) && ((int (escaped)) <> int ('"')) then
                            ignore (text.append('\\'))
                        ignore (text.append(escaped))
                    else
                        ignore (text.append(ch))
                    i <- i + 1
                jret <- text.ToString()
                jflow <- 1
        if jflow = 0 then
            jret <- value
            jflow <- 1
        jret
    
    static member compare(left: float, op: string, right: float) : bool =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jsw9 = op
        let mutable jfall9 = false
        if jflow = 0 && (jfall9 || jsw9 = "=" || jsw9 = "==") then
            jret <- left = right
            jflow <- 1
            jfall9 <- true
        if jflow = 0 && (jfall9 || jsw9 = "!=" || jsw9 = "<>") then
            jret <- left <> right
            jflow <- 1
            jfall9 <- true
        if jflow = 0 && (jfall9 || jsw9 = "<") then
            jret <- left < right
            jflow <- 1
            jfall9 <- true
        if jflow = 0 && (jfall9 || jsw9 = "<=") then
            jret <- left <= right
            jflow <- 1
            jfall9 <- true
        if jflow = 0 && (jfall9 || jsw9 = ">") then
            jret <- left > right
            jflow <- 1
            jfall9 <- true
        if jflow = 0 && (jfall9 || jsw9 = ">=") then
            jret <- left >= right
            jflow <- 1
            jfall9 <- true
        if jflow = 0 && (jfall9 || not (false || jsw9 = "=" || jsw9 = "==" || jsw9 = "!=" || jsw9 = "<>" || jsw9 = "<" || jsw9 = "<=" || jsw9 = ">" || jsw9 = ">=")) then
            raise ((new JIllegalArgumentException((JR.nn("Comparison ") + JR.nn(op)))))
            jfall9 <- true
        if jflow = 100009 then jflow <- 0
        jret
    
    abstract expressionProperty : anyType: GDObject * name: string -> float
    default this.expressionProperty(anyType: GDObject, name: string) : float =
        GDInstructionOperands.property(anyType, name)
    
    static member halfExtent(anyType: GDObject, horizontal: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable width : float = float ((if horizontal then anyType.width else anyType.height))
        let mutable height : float = float ((if horizontal then anyType.height else anyType.width))
        let mutable angle : int = (int (anyType.Angle())) % 180
        if angle = 0 then
            jret <- width * 0.5
            jflow <- 1
        if jflow = 0 then
            if JMath.abs(angle) = 90 then
                jret <- height * 0.5
                jflow <- 1
            if jflow = 0 then
                let mutable radians : float = JMath.toRadians(float (angle))
                jret <- ((JMath.abs(JMath.cos(radians)) * width) + (JMath.abs(JMath.sin(radians)) * height)) * 0.5
                jflow <- 1
        jret
    
    static member edgeCoordinate(layer: GDGameLayer, side: string) : float =
        GDInstructionOperands.jclinit()
        let mutable horizontal : bool = JString.equals("BoundingBoxLeft", side) || JString.equals("BoundingBoxRight", side)
        GDInstructionOperands.property(layer.gdObject, side) - (float (((if horizontal then layer.spriteOriginX() else layer.spriteOriginY()))))
    
    static member movingCenter(layer: GDGameLayer, horizontal: bool) : float =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable origin : int = (if horizontal then layer.spriteOriginX() else layer.spriteOriginY())
        if origin = 0 then
            jret <- GDInstructionOperands.property(layer.gdObject, (if horizontal then "BoundingBoxCenterX" else "BoundingBoxCenterY"))
            jflow <- 1
        if jflow = 0 then
            jret <- ((if horizontal then (float (layer.gdObject.X())) + ((float (layer.gdObject.width)) * 0.5) else (float (layer.gdObject.Y())) + ((float (layer.gdObject.height)) * 0.5))) - (float (origin))
            jflow <- 1
        jret
    
    static member distanceToClosestEdge(center: GDGameLayer, moving: GDGameLayer) : float =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable x : float = GDInstructionOperands.movingCenter(moving, true)
        let mutable y : float = GDInstructionOperands.movingCenter(moving, false)
        let mutable left : float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")
        let mutable right : float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")
        let mutable top : float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")
        let mutable bottom : float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")
        if (((x >= left) && (x <= right)) && (y >= top)) && (y <= bottom) then
            jret <- JMath.min(JMath.min((x - left), (right - x)), JMath.min((y - top), (bottom - y)))
            jflow <- 1
        if jflow = 0 then
            jret <- JMath.hypot((x - JMath.max(left, JMath.min(right, x))), (y - JMath.max(top, JMath.min(bottom, y))))
            jflow <- 1
        jret
    
    member this.rectangleObjects(name: string) : unit =
        if (box (this.arguments.get(name)) :? GDGameLayer) then
            ignore (this.other.clear())
            ignore (this.other.add((box (this.arguments.get(name)) :?> GDGameLayer)))
        else
            this.collect(name, this.other)
    
    static member property(anyType: GDObject, name: string) : float =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let jsw10 = name
        let mutable jfall10 = false
        if jflow = 0 && (jfall10 || jsw10 = "Opacity") then
            jret <- float (anyType.opacity)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "CurrentTime") then
            jret <- anyType.video.time()
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Duration") then
            jret <- anyType.video.duration()
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Volume") then
            jret <- anyType.video.volume()
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "PlaybackSpeed") then
            jret <- 1.0
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Width") then
            jret <- float (anyType.width)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Height") then
            jret <- float (anyType.height)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "X") then
            jret <- float (anyType.X())
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Y") then
            jret <- float (anyType.Y())
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "BoundingBoxLeft") then
            jret <- ((float (anyType.X())) + ((float (anyType.width)) * 0.5)) - GDInstructionOperands.halfExtent(anyType, true)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "BoundingBoxTop") then
            jret <- ((float (anyType.Y())) + ((float (anyType.height)) * 0.5)) - GDInstructionOperands.halfExtent(anyType, false)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "CenterX" || jsw10 = "BoundingBoxCenterX") then
            jret <- (float (anyType.X())) + ((float (anyType.width)) * (0.5 - anyType.maskAnchorX))
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "CenterY" || jsw10 = "BoundingBoxCenterY") then
            jret <- (float (anyType.Y())) + ((float (anyType.height)) * (0.5 - anyType.maskAnchorY))
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "BoundingBoxRight") then
            jret <- ((float (anyType.X())) + ((float (anyType.width)) * 0.5)) + GDInstructionOperands.halfExtent(anyType, true)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "BoundingBoxBottom") then
            jret <- ((float (anyType.Y())) + ((float (anyType.height)) * 0.5)) + GDInstructionOperands.halfExtent(anyType, false)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Animation") then
            jret <- float (anyType.animation)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "AnimationSpeedScale") then
            jret <- float (anyType.timeScale)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "SpineObject::Animation" || jsw10 = "SpineObject::SpineObject::Animation") then
            jret <- float (anyType.animationMixingDuration)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "ZOrder") then
            jret <- float (anyType.zOrder - anyType.placementDepthBase)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Direction") then
            jret <- float (anyType.directionOrAngle())
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "ScaleX") then
            jret <- float (anyType.scaleX)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "ScaleY") then
            jret <- float (anyType.scaleY)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "Angle") then
            jret <- float (anyType.Angle())
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || not (false || jsw10 = "Opacity" || jsw10 = "CurrentTime" || jsw10 = "Duration" || jsw10 = "Volume" || jsw10 = "PlaybackSpeed" || jsw10 = "Width" || jsw10 = "Height" || jsw10 = "X" || jsw10 = "Y" || jsw10 = "BoundingBoxLeft" || jsw10 = "BoundingBoxTop" || jsw10 = "CenterX" || jsw10 = "BoundingBoxCenterX" || jsw10 = "CenterY" || jsw10 = "BoundingBoxCenterY" || jsw10 = "BoundingBoxRight" || jsw10 = "BoundingBoxBottom" || jsw10 = "Animation" || jsw10 = "AnimationSpeedScale" || jsw10 = "SpineObject::Animation" || jsw10 = "SpineObject::SpineObject::Animation" || jsw10 = "ZOrder" || jsw10 = "Direction" || jsw10 = "ScaleX" || jsw10 = "ScaleY" || jsw10 = "Angle")) then
            raise ((new JIllegalArgumentException((JR.nn("Object property ") + JR.nn(name)))))
            jfall10 <- true
        if jflow = 100010 then jflow <- 0
        jret
    
    static member operator(expression: string, operators: string) : int =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable depth : int = 0
        let mutable last : int = -1
        let mutable quoted : bool = false
        let mutable i : int = 0
        while jflow = 0 && (i < JString.length(expression)) do
            let mutable ch : char = JString.charAt(expression, i)
            if quoted && ((int (ch)) = int ('\\')) then
                i <- i + 1
                jflow <- 200011
            if jflow = 0 then
                if (int (ch)) = int ('"') then
                    quoted <- not (quoted)
                if quoted then
                    jflow <- 200011
                if jflow = 0 then
                    if ((int (ch)) = int ('(')) || ((int (ch)) = int ('[')) then
                        depth <- depth + 1
                    if ((int (ch)) = int (')')) || ((int (ch)) = int (']')) then
                        depth <- depth - 1
                    if depth < 0 then
                        raise ((new JIllegalArgumentException((JR.nn("Unbalanced expression ") + JR.nn(expression)))))
                    if (depth = 0) && (JString.indexOf(operators, int (ch)) >= 0) then
                        let mutable previous : int = i - 1
                        while (previous >= 0) && Character.isWhitespace(JString.charAt(expression, previous)) do
                            previous <- previous - 1
                        if (previous < 0) || (JString.indexOf("+-*/(", int (JString.charAt(expression, previous))) >= 0) then
                            jflow <- 200011
                        if jflow = 0 then
                            if (((previous > 0) && (JString.indexOf("eE", int (JString.charAt(expression, previous))) >= 0)) && Character.isDigit(JString.charAt(expression, (previous - 1)))) && (((int (ch)) = int ('+')) || ((int (ch)) = int ('-'))) then
                                jflow <- 200011
                            if jflow = 0 then
                                last <- i
            if jflow = 200011 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100011 then jflow <- 0
        if jflow = 0 then
            if (depth <> 0) || quoted then
                raise ((new JIllegalArgumentException((JR.nn("Unbalanced expression ") + JR.nn(expression)))))
            jret <- last
            jflow <- 1
        jret
    
    static member term(value: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable term : string = JString.trim(value)
        if JString.startsWith(term, "this.gdUtil.") then
            jret <- JString.substring(term, JString.length("this.gdUtil."))
            jflow <- 1
        if jflow = 0 then
            if JString.startsWith(term, "gdUtil.") then
                jret <- JString.substring(term, JString.length("gdUtil."))
                jflow <- 1
            if jflow = 0 then
                jret <- term
                jflow <- 1
        jret
    
    static member path(value: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable name : string = JString.trim(value)
        if JString.startsWith(name, "this.globals.") then
            jret <- JString.substring(name, JString.length("this.globals."))
            jflow <- 1
        if jflow = 0 then
            if JString.startsWith(name, "this.gameGlobals.") then
                jret <- JString.substring(name, JString.length("this.gameGlobals."))
                jflow <- 1
            if jflow = 0 then
                if JString.startsWith(name, "globals.") then
                    jret <- JString.substring(name, JString.length("globals."))
                    jflow <- 1
                if jflow = 0 then
                    if JString.startsWith(name, "gameGlobals.") then
                        jret <- JString.substring(name, JString.length("gameGlobals."))
                        jflow <- 1
                    if jflow = 0 then
                        if JString.startsWith(name, "this.") then
                            jret <- JString.substring(name, JString.length("this."))
                            jflow <- 1
                        if jflow = 0 then
                            jret <- name
                            jflow <- 1
        jret
    
    member this.scope(expression: string) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        if JString.startsWith(expression, "this.gameGlobals.") || JString.startsWith(expression, "gameGlobals.") then
            jret <- box (this.game)
            jflow <- 1
        if jflow = 0 then
            if JString.startsWith(expression, "this.") || JString.startsWith(expression, "globals.") then
                jret <- box (this.scene)
                jflow <- 1
            if jflow = 0 then
                jret <- box (this.owner(expression))
                jflow <- 1
        jret
    
    static member stringValue(value: obj) : string =
        GDInstructionOperands.jclinit()
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if (box (value) :? Number) then
            let mutable number : Number = (box (value) :?> Number)
            if number.doubleValue() = (float (number.longValue())) then
                jret <- Long.toString_jstatic(number.longValue())
                jflow <- 1
        if jflow = 0 then
            jret <- JString.valueOf(value)
            jflow <- 1
        jret
    
    member this.variableText(owner: obj, path: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable open_ : int = JString.indexOf(path, int ('['))
        if ((open_ > 0) && JString.endsWith(path, "]")) && (not (JString.contains(path, "]["))) then
            let mutable base_ : string = JString.substring(path, 0, open_)
            if this.variables.has(owner, base_) then
                let mutable array_ : obj = this.variables.get(owner, base_)
                if JClass.isArray(JR.getClass(array_)) then
                    let mutable index : int = JR.d2i(float (this.number(JString.substring(path, (open_ + 1), (JString.length(path) - 1)))))
                    if (index < 0) || (index >= JArray.getLength(array_)) then
                        jret <- ""
                        jflow <- 1
                    if jflow = 0 then
                        jret <- GDInstructionOperands.stringValue(JArray.get(array_, index))
                        jflow <- 1
        if jflow = 0 then
            if not (this.variables.has(owner, path)) then
                jret <- ""
                jflow <- 1
            if jflow = 0 then
                jret <- GDInstructionOperands.stringValue(this.variables.get(owner, path))
                jflow <- 1
        jret
    
    static member channel(hue: float, saturation: float, lightness: float, offset: int) : int =
        GDInstructionOperands.jclinit()
        let mutable k : float = ((float (offset)) + (hue / (30.0))) % (12.0)
        let mutable amplitude : float = saturation * JMath.min(lightness, ((1.0) - lightness))
        let mutable factor : float = JMath.max(float (-1), JMath.min(1.0, JMath.min((k - (3.0)), ((9.0) - k))))
        int (JMath.round(((255.0) * (lightness - (amplitude * factor)))))
    
    member this.rgbMean(arguments: string) : string =
        let mutable last : int = GDInstructionOperands.operator(arguments, ",")
        let mutable first : int = GDInstructionOperands.operator(JString.substring(arguments, 0, last), ",")
        let mutable low : int = GDRichText.rgb(this.text(JString.substring(arguments, 0, first)))
        let mutable high : int = GDRichText.rgb(this.text(JString.substring(arguments, (first + 1), last)))
        let mutable ratio : float = this.number(JString.substring(arguments, (last + 1)))
        let mutable color : StringBuilder = (new StringBuilder())
        let mutable shift : int = 16
        while shift >= 0 do
            if shift < 16 then
                ignore (color.append(';'))
            let mutable a : int = (int (uint32 (low) >>> shift)) &&& 255
            let mutable b : int = (int (uint32 (high) >>> shift)) &&& 255
            ignore (color.append(JMath.max(0, JMath.min(255, int (JMath.round(((float (a)) + (ratio * (float ((b - a)))))))))))
            shift <- shift - 8
        color.ToString()
    
    member this.hslToRgb(arguments: string) : string =
        let mutable last : int = GDInstructionOperands.operator(arguments, ",")
        if last <= 0 then
            raise ((new JIllegalArgumentException("Expected HSL components")))
        let mutable first : int = GDInstructionOperands.operator(JString.substring(arguments, 0, last), ",")
        if (first <= 0) || (GDInstructionOperands.operator(JString.substring(arguments, 0, first), ",") >= 0) then
            raise ((new JIllegalArgumentException("Expected three HSL components")))
        let mutable hue : float = ((this.number(JString.substring(arguments, 0, first)) % (360.0)) + (360.0)) % (360.0)
        let mutable saturation : float = JMath.max(0.0, JMath.min(100.0, this.number(JString.substring(arguments, (first + 1), last)))) / (100.0)
        let mutable lightness : float = JMath.max(0.0, JMath.min(100.0, this.number(JString.substring(arguments, (last + 1))))) / (100.0)
        JR.nn(JR.nn(JR.nn(JR.str(GDInstructionOperands.channel(hue, saturation, lightness, 0)) + JR.nn(";")) + JR.str(GDInstructionOperands.channel(hue, saturation, lightness, 8))) + JR.nn(";")) + JR.str(GDInstructionOperands.channel(hue, saturation, lightness, 4))
    
    member this.cameraLayer(arguments: string) : string =
        let mutable comma : int = GDInstructionOperands.operator(arguments, ",")
        this.text((if comma < 0 then arguments else JString.substring(arguments, 0, comma)))
    
    abstract structurePath : raw: string -> string
    default this.structurePath(raw: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable path : string = GDInstructionOperands.path(raw)
        let mutable result : StringBuilder = (new StringBuilder())
        let mutable start : int = 0
        let mutable open_ : int = JString.indexOf(path, int ('['))
        while jflow = 0 && (open_ >= 0) do
            let mutable end_ : int = JString.indexOf(path, int (']'), open_)
            if end_ = (-1) then
                jret <- path
                jflow <- 1
            if jflow = 0 then
                let mutable identifier : string = JString.substring(path, (open_ + 1), end_)
                let mutable base_ : string = JString.substring(path, 0, open_)
                let mutable arrayOwner : obj = this.owner(base_)
                if ((start = 0) && this.variables.has(arrayOwner, base_)) && JClass.isArray(JR.getClass(this.variables.get(arrayOwner, base_))) then
                    ignore (result.append(base_).append('.').append(JR.d2i(float (this.number(identifier)))))
                elif (JString.indexOf(identifier, int ('.')) > 0) && (not (JString.startsWith(identifier, "\""))) then
                    ignore (result.append(path, start, open_).append('.').append(this.text(identifier)))
                elif this.arguments.containsKey(identifier) then
                    ignore (result.append(path, start, open_).append('.').append(this.arguments.get(identifier)))
                elif JString.startsWith(identifier, "\"") || JString.endsWith(identifier, ")") then
                    ignore (result.append(path, start, open_).append('.').append(this.text(identifier)))
                else
                    ignore (result.append(path, start, open_).append('.').append(identifier))
                start <- end_ + 1
                open_ <- JString.indexOf(path, int ('['), start)
            if jflow = 200014 then jflow <- 0
        if jflow = 100014 then jflow <- 0
        if jflow = 0 then
            jret <- result.append(JString.substring(path, start)).ToString()
            jflow <- 1
        jret
    
    member this.objectText(name: string, field: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        this.collect(name, this.other)
        if this.other.isEmpty() then
            jret <- ""
            jflow <- 1
        if jflow = 0 then
            let mutable owner : GDObject = this.sourceLayer(this.other).gdObject
            jret <- (if this.variables.has(owner, field) then this.variableText(owner, field) else "")
            jflow <- 1
        jret
    
    member this.choose(argument: string) : string =
        let mutable choices : string[] = JString.split(this.text(argument), ",", -1)
        choices.[this.util.Random((choices.Length - 1))]
    
    static member parseChoice(raw: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable value : string = JString.trim(raw)
        let mutable index : int = (if JString.startsWith(value, "+") || JString.startsWith(value, "-") then 1 else 0)
        let mutable start : int = index
        while ((index < JString.length(value)) && ((int (JString.charAt(value, index))) >= int ('0'))) && ((int (JString.charAt(value, index))) <= int ('9')) do
            index <- index + 1
        let mutable digits : int = index - start
        if (index < JString.length(value)) && ((int (JString.charAt(value, index))) = int ('.')) then
            index <- index + 1
            while ((index < JString.length(value)) && ((int (JString.charAt(value, index))) >= int ('0'))) && ((int (JString.charAt(value, index))) <= int ('9')) do
                index <- index + 1
                digits <- digits + 1
        if digits = 0 then
            jret <- Double.NaN
            jflow <- 1
        if jflow = 0 then
            if (index < JString.length(value)) && (((int (JString.charAt(value, index))) = int ('E')) || ((int (JString.charAt(value, index))) = int ('e'))) then
                let mutable exp : int = (let jt = index in index <- index + 1; jt)
                if (index < JString.length(value)) && (((int (JString.charAt(value, index))) = int ('-')) || ((int (JString.charAt(value, index))) = int ('+'))) then
                    index <- index + 1
                let mutable after : int = index
                while ((index < JString.length(value)) && ((int (JString.charAt(value, index))) >= int ('0'))) && ((int (JString.charAt(value, index))) <= int ('9')) do
                    index <- index + 1
                if index = after then
                    index <- exp
            jret <- Double.parseDouble(JString.substring(value, 0, index))
            jflow <- 1
        jret
    
    member this.digits(value: int64, size: int) : string =
        let mutable text : string = Long.toString_jstatic(value)
        (if JString.length(text) < size then JR.nn(JString.substring("000", 0, (size - JString.length(text)))) + JR.nn(text) else text)
    
    abstract text : value: string -> string
    default this.text(value: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable expression : string = GDInstructionOperands.term(value)
        if JString.isEmpty(expression) || JString.equals(expression, "EMPTY_STRING") then
            jret <- ""
            jflow <- 1
        if jflow = 0 then
            let mutable plus : int = GDInstructionOperands.operator(expression, "+")
            if plus > 0 then
                jret <- JR.nn(this.text(JString.substring(expression, 0, plus))) + JR.nn(this.text(JString.substring(expression, (plus + 1))))
                jflow <- 1
            if jflow = 0 then
                if JString.startsWith(expression, "\"") then
                    jret <- GDInstructionOperands.unquote(expression)
                    jflow <- 1
                if jflow = 0 then
                    if JString.endsWith(expression, ".ClickedButtonId()") then
                        let mutable objectName : string = GDInstructionOperands.path(JString.substring(expression, 0, JString.indexOf(expression, ".ClickedButtonId()")))
                        jret <- (box (this.state.titleClicks.getOrDefault(objectName, "")) :?> string)
                        jflow <- 1
                    if jflow = 0 then
                        let mutable open_ : int = JString.indexOf(expression, int ('('))
                        if (open_ >= 0) && JString.endsWith(expression, ")") then
                            let mutable function_ : string = JString.substring(expression, 0, open_)
                            let mutable arg : string = JString.trim(JString.substring(expression, (open_ + 1), (JString.length(expression) - 1)))
                            if JString.startsWith(function_, "DialogueTree::") then
                                let mutable operation : string = GDInstructionOperands.term(JString.substring(function_, JString.length("DialogueTree::")))
                                if JString.equals("Option", operation) then
                                    jret <- this.state.dialogue.option(JR.d2i(float (this.number(arg))))
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equals("OptionsCount", operation) then
                                        jret <- Integer.toString_jstatic(this.state.dialogue.optionCount())
                                        jflow <- 1
                                    if jflow = 0 then
                                        jret <- this.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg))
                                        jflow <- 1
                            if jflow = 0 then
                                if ((JString.endsWith(function_, ".PickedChoice") || JString.endsWith(function_, ".FocusedChoice")) || JString.endsWith(function_, ".Speaker")) || JString.endsWith(function_, ".Portrait") then
                                    this.collect(JString.substring(function_, 0, JString.indexOf(function_, int ('.'))), this.other)
                                    if not (this.other.isEmpty()) then
                                        let mutable box_ : GDDialogueBox = this.sourceLayer(this.other).dialogueBox
                                        if not (JR.same(box_, GDDialogueBox.EMPTY)) then
                                            if JString.endsWith(function_, ".PickedChoice") then
                                                jret <- box_.picked(this.state.frameIndex())
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.endsWith(function_, ".FocusedChoice") then
                                                    jret <- box_.focusedChoice()
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.endsWith(function_, ".Speaker") then
                                                        jret <- box_.speaker()
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        jret <- box_.portrait()
                                                        jflow <- 1
                                if jflow = 0 then
                                    if (JString.endsWith(function_, ".SelectedItem") || JString.endsWith(function_, ".LockedItemChoice")) || JString.endsWith(function_, ".FocusedItem") then
                                        this.collect(JString.substring(function_, 0, JString.indexOf(function_, int ('.'))), this.other)
                                        if this.other.isEmpty() then
                                            jret <- ""
                                            jflow <- 1
                                        if jflow = 0 then
                                            let mutable owner : GDGameLayer = this.sourceLayer(this.other)
                                            if not (JR.same(owner.characterSelector, GDCharacterSelector.EMPTY)) then
                                                if JString.endsWith(function_, ".LockedItemChoice") then
                                                    jret <- owner.characterSelector.lockedChoice()
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.endsWith(function_, ".FocusedItem") then
                                                        jret <- owner.characterSelector.focused()
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        jret <- owner.characterSelector.selected()
                                                        jflow <- 1
                                            if jflow = 0 then
                                                jret <- this.variableText(owner.gdObject, "SelectedItemId")
                                                jflow <- 1
                                    if jflow = 0 then
                                        if (JString.endsWith(function_, ".ItemIcon") || JString.endsWith(function_, ".EquippedItem")) || JString.endsWith(function_, ".FailureReason") then
                                            this.collect(JString.substring(function_, 0, JString.indexOf(function_, int ('.'))), this.other)
                                            if this.other.isEmpty() then
                                                jret <- ""
                                                jflow <- 1
                                            if jflow = 0 then
                                                let mutable shop : GDShopDialog = ((box (this.other.get(0)) :?> GDGameLayer)).shop
                                                if JString.endsWith(function_, ".FailureReason") then
                                                    jret <- shop.failure()
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- (if JString.endsWith(function_, ".ItemIcon") then shop.image(this.text(arg)) else shop.equipped(this.text(arg)))
                                                    jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals(function_, "SettingsDialog::ChoiceValue") || JString.equals(function_, "SettingsDialog::this.gdUtil.ChoiceValue") then
                                                jret <- this.state.dialogs.label(this.text(arg))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.contains(function_, ".Swipe::") && JString.endsWith(function_, "Average4Direction") then
                                                    jret <- this.state.objectSwipe.average(false)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.contains(function_, ".Swipe::") && JString.endsWith(function_, "Average8Direction") then
                                                        jret <- this.state.objectSwipe.average(true)
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        let jsw18 = function_
                                                        let mutable jfall18 = false
                                                        if jflow = 0 && (jfall18 || jsw18 = "") then
                                                            jret <- this.text(arg)
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "FileSystem.DesktopPath" || jsw18 = "FileSystem::DesktopPath" || jsw18 = "FileSystem::this.gdUtil.DesktopPath") then
                                                            jret <- GDDirectories.getInstance().desktopPath()
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "FileSystem.DocumentsPath" || jsw18 = "FileSystem::DocumentsPath" || jsw18 = "FileSystem::this.gdUtil.DocumentsPath") then
                                                            jret <- GDDirectories.getInstance().documentsPath()
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "FileSystem.PathDelimiter" || jsw18 = "FileSystem::PathDelimiter" || jsw18 = "FileSystem::this.gdUtil.PathDelimiter") then
                                                            jret <- JString.valueOf(FileSystem.PathDelimiter())
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "FileSystem.UserHomePath" || jsw18 = "FileSystem::UserHomePath" || jsw18 = "FileSystem::this.gdUtil.UserHomePath") then
                                                            jret <- FileSystem.UserHomePath()
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "FileSystem.DirectoryName" || jsw18 = "FileSystem::DirectoryName" || jsw18 = "FileSystem::this.gdUtil.DirectoryName") then
                                                            jret <- FileSystem.DirectoryName(this.text(arg))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "FileSystem.ExtensionName" || jsw18 = "FileSystem::ExtensionName" || jsw18 = "FileSystem::this.gdUtil.ExtensionName") then
                                                            jret <- FileSystem.ExtensionName(this.text(arg))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "LastPressedKey") then
                                                            jret <- this.state.lastPressedKey()
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "Toolbar::SelectedTool" || jsw18 = "Toolbar::this.gdUtil.SelectedTool") then
                                                            jret <- this.state.selectedTool
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "NewLine") then
                                                            jret <- "\n"
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "GetArgumentAsString") then
                                                            jret <- GDInstructionOperands.stringValue(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "VariableString") then
                                                            jret <- this.variableText(this.scope(arg), (if JString.contains(arg, "[") then this.structurePath(arg) else GDInstructionOperands.path(arg)))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "GlobalVariableString") then
                                                            let mutable globalTextPath : string = (if JString.contains(arg, "][") || JString.contains(arg, ".") then this.structurePath(arg) else GDInstructionOperands.path(arg))
                                                            if this.game.implicitStructureStrings.containsKey(globalTextPath) then
                                                                jret <- (box (this.game.implicitStructureStrings.get(globalTextPath)) :?> string)
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                jret <- this.variableText(this.game, globalTextPath)
                                                                jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "Choose::RandomString" || jsw18 = "Choose::this.gdUtil.RandomString") then
                                                            jret <- this.choose(arg)
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "ArrayTools::Join" || jsw18 = "ArrayTools::this.gdUtil.Join") then
                                                            let mutable comma : int = GDInstructionOperands.operator(arg, ",")
                                                            let mutable source : string = JString.trim(JString.substring(arg, 0, comma))
                                                            let mutable values : obj = this.variables.get(this.scope(source), GDInstructionOperands.path(source))
                                                            if not (((box (values) :? string[]))) then
                                                                jret <- ""
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                jret <- JString.join(this.text(JString.substring(arg, (comma + 1))), (box ((box (values) :?> string[])) :?> string[]))
                                                                jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "StrReplaceAll" || jsw18 = "StrReplaceOne") then
                                                            let mutable last : int = GDInstructionOperands.operator(arg, ",")
                                                            let mutable first : int = GDInstructionOperands.operator(JString.substring(arg, 0, last), ",")
                                                            let mutable whole : string = this.text(JString.substring(arg, 0, first))
                                                            let mutable find : string = this.text(JString.substring(arg, (first + 1), last))
                                                            let mutable replacement : string = this.text(JString.substring(arg, (last + 1)))
                                                            if JString.equals(function_, "StrReplaceAll") then
                                                                jret <- JString.replace(whole, find, replacement)
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                let mutable found : int = JString.indexOf(whole, find)
                                                                jret <- (if found < 0 then whole else JR.nn(JR.nn(JString.substring(whole, 0, found)) + JR.nn(replacement)) + JR.nn(JString.substring(whole, (found + JString.length(find)))))
                                                                jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "SubStr") then
                                                            let mutable end_ : int = GDInstructionOperands.operator(arg, ",")
                                                            let mutable split : int = GDInstructionOperands.operator(JString.substring(arg, 0, end_), ",")
                                                            let mutable original : string = this.text(JString.substring(arg, 0, split))
                                                            let mutable begin_ : int = JMath.min(JString.length(original), JMath.max(0, JR.d2i(float (this.number(JString.substring(arg, (split + 1), end_))))))
                                                            let mutable length : int = JMath.max(0, JR.d2i(float (this.number(JString.substring(arg, (end_ + 1))))))
                                                            jret <- JString.substring(original, begin_, (begin_ + JMath.min(length, (JString.length(original) - begin_))))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "VoiceRecognition::RetrieveStatus" || jsw18 = "VoiceRecognition::this.gdUtil.RetrieveStatus") then
                                                            jret <- this.state.voiceRecognition.status()
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "VoiceRecognition::RetrieveError" || jsw18 = "VoiceRecognition::this.gdUtil.RetrieveError") then
                                                            jret <- this.state.voiceRecognition.error()
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "VoiceRecognition::RetrievetResultText" || jsw18 = "VoiceRecognition::this.gdUtil.RetrievetResultText") then
                                                            jret <- this.state.voiceRecognition.result()
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "Gamepads::this.gdUtil.GamepadType") then
                                                            jret <- this.state.gamepadType(JR.d2i(float (this.number(arg))))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "Gamepads::this.gdUtil.LastButtonString") then
                                                            let mutable layoutComma : int = GDInstructionOperands.operator(arg, ",")
                                                            jret <- this.state.lastGamepadButton(JR.d2i(float (this.number(JString.substring(arg, 0, layoutComma)))), this.text(JString.substring(arg, (layoutComma + 1))))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "CommonUtils::this.gdUtil.ToLocaleString") then
                                                            jret <- NumberFormat.getNumberInstance().format(this.number(arg))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "TimeFormatter::ClipTime" || jsw18 = "TimeFormatter::this.gdUtil.ClipTime") then
                                                            if true then
                                                                let mutable seconds : int64 = JMath.max(0L, JMath.round(this.number(arg)))
                                                                let mutable partial : string = JR.nn(JR.nn(this.digits((JR.irem((JR.idiv(seconds, (60L))), (60L))), 2)) + JR.nn(":")) + JR.nn(this.digits((JR.irem(seconds, (60L))), 2))
                                                                jret <- (if seconds < (3600L) then partial else JR.nn(JR.nn(this.digits((JR.idiv(seconds, (3600L))), 2)) + JR.nn(":")) + JR.nn(partial))
                                                                jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "TimeFormatter::this.gdUtil.SecondsToHHMMSS000") then
                                                            let mutable millis : int64 = JMath.floorMod(JR.d2l(float ((this.number(arg) * (1000.0)))), 86400000L)
                                                            let mutable clock : string = JR.nn(JR.nn(JR.nn(JR.nn(JR.nn(JR.nn(this.digits((JR.idiv(millis, (3600000L))), 2)) + JR.nn(":")) + JR.nn(this.digits((JR.irem((JR.idiv(millis, (60000L))), (60L))), 2))) + JR.nn(":")) + JR.nn(this.digits((JR.irem((JR.idiv(millis, (1000L))), (60L))), 2))) + JR.nn(".")) + JR.nn(this.digits((JR.irem(millis, (1000L))), 3))
                                                            jret <- (if millis < (3600000L) then JString.substring(clock, 3) else clock)
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "PlayerAuthentication::this.gdUtil.Username") then
                                                            jret <- ""
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "SwipeGesture::Layer" || jsw18 = "SwipeGesture::this.gdUtil.Layer") then
                                                            jret <- this.state.swipe.layer
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "LargeNumberToString" || jsw18 = "ToString") then
                                                            jret <- GDInstructionOperands.stringValue(Double.valueOf(this.number(arg)))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "PlayingCard::Color" || jsw18 = "PlayingCard::this.gdUtil.Color") then
                                                            jret <- GDInstructionOperands.cardColor(this.number(arg))
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "ColorConversion::HslToRgb" || jsw18 = "ColorConversion::this.gdUtil.HslToRgb") then
                                                            jret <- this.hslToRgb(arg)
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || jsw18 = "ColorConversion::RgbMean" || jsw18 = "ColorConversion::this.gdUtil.RgbMean") then
                                                            jret <- this.rgbMean(arg)
                                                            jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 0 && (jfall18 || not (false || jsw18 = "" || jsw18 = "FileSystem.DesktopPath" || jsw18 = "FileSystem::DesktopPath" || jsw18 = "FileSystem::this.gdUtil.DesktopPath" || jsw18 = "FileSystem.DocumentsPath" || jsw18 = "FileSystem::DocumentsPath" || jsw18 = "FileSystem::this.gdUtil.DocumentsPath" || jsw18 = "FileSystem.PathDelimiter" || jsw18 = "FileSystem::PathDelimiter" || jsw18 = "FileSystem::this.gdUtil.PathDelimiter" || jsw18 = "FileSystem.UserHomePath" || jsw18 = "FileSystem::UserHomePath" || jsw18 = "FileSystem::this.gdUtil.UserHomePath" || jsw18 = "FileSystem.DirectoryName" || jsw18 = "FileSystem::DirectoryName" || jsw18 = "FileSystem::this.gdUtil.DirectoryName" || jsw18 = "FileSystem.ExtensionName" || jsw18 = "FileSystem::ExtensionName" || jsw18 = "FileSystem::this.gdUtil.ExtensionName" || jsw18 = "LastPressedKey" || jsw18 = "Toolbar::SelectedTool" || jsw18 = "Toolbar::this.gdUtil.SelectedTool" || jsw18 = "NewLine" || jsw18 = "GetArgumentAsString" || jsw18 = "VariableString" || jsw18 = "GlobalVariableString" || jsw18 = "Choose::RandomString" || jsw18 = "Choose::this.gdUtil.RandomString" || jsw18 = "ArrayTools::Join" || jsw18 = "ArrayTools::this.gdUtil.Join" || jsw18 = "StrReplaceAll" || jsw18 = "StrReplaceOne" || jsw18 = "SubStr" || jsw18 = "VoiceRecognition::RetrieveStatus" || jsw18 = "VoiceRecognition::this.gdUtil.RetrieveStatus" || jsw18 = "VoiceRecognition::RetrieveError" || jsw18 = "VoiceRecognition::this.gdUtil.RetrieveError" || jsw18 = "VoiceRecognition::RetrievetResultText" || jsw18 = "VoiceRecognition::this.gdUtil.RetrievetResultText" || jsw18 = "Gamepads::this.gdUtil.GamepadType" || jsw18 = "Gamepads::this.gdUtil.LastButtonString" || jsw18 = "CommonUtils::this.gdUtil.ToLocaleString" || jsw18 = "TimeFormatter::ClipTime" || jsw18 = "TimeFormatter::this.gdUtil.ClipTime" || jsw18 = "TimeFormatter::this.gdUtil.SecondsToHHMMSS000" || jsw18 = "PlayerAuthentication::this.gdUtil.Username" || jsw18 = "SwipeGesture::Layer" || jsw18 = "SwipeGesture::this.gdUtil.Layer" || jsw18 = "LargeNumberToString" || jsw18 = "ToString" || jsw18 = "PlayingCard::Color" || jsw18 = "PlayingCard::this.gdUtil.Color" || jsw18 = "ColorConversion::HslToRgb" || jsw18 = "ColorConversion::this.gdUtil.HslToRgb" || jsw18 = "ColorConversion::RgbMean" || jsw18 = "ColorConversion::this.gdUtil.RgbMean")) then
                                                            if JString.endsWith(function_, ".VariableString") && (this.selected < this.selection.size()) then
                                                                let mutable anyType : GDObject = ((box (this.selection.get(this.selected)) :?> GDGameLayer)).gdObject
                                                                if JString.equals(function_, (JR.nn(anyType.name) + JR.nn(".VariableString"))) then
                                                                    jret <- this.variableText(anyType, GDInstructionOperands.path(arg))
                                                                    jflow <- 1
                                                            if jflow = 0 then
                                                                if JString.endsWith(function_, ".AnimationName") then
                                                                    this.collect(JString.substring(function_, 0, (JString.length(function_) - JString.length(".AnimationName"))), this.other)
                                                                    if this.other.isEmpty() then
                                                                        jret <- ""
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        let mutable anyType : GDObject = this.sourceLayer(this.other).gdObject
                                                                        jret <- anyType.getAnimationFromIndex(anyType.animation)
                                                                        jflow <- 1
                                                                if jflow = 0 then
                                                                    if JString.endsWith(function_, ".ObjectName") then
                                                                        this.collect(JString.substring(function_, 0, (JString.length(function_) - JString.length(".ObjectName"))), this.other)
                                                                        jret <- (if this.other.isEmpty() then "" else ((box (this.other.get(0)) :?> GDGameLayer)).gdObject.name)
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        if JString.endsWith(function_, ".String") then
                                                                            this.collect(JString.substring(function_, 0, (JString.length(function_) - JString.length(".String"))), this.other)
                                                                            jret <- (if this.other.isEmpty() then "" else ((box (this.other.get(0)) :?> GDGameLayer)).Text())
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            if JString.endsWith(function_, "GDGameLayer.Text") then
                                                                                this.collect(JString.substring(function_, 0, (JString.length(function_) - JString.length("GDGameLayer.Text"))), this.other)
                                                                                jret <- (if this.other.isEmpty() then "" else this.sourceLayer(this.other).Text())
                                                                                jflow <- 1
                                                                            if jflow = 0 then
                                                                                if JString.endsWith(function_, ".VariableString") then
                                                                                    jret <- this.objectText(JString.substring(function_, 0, JString.indexOf(function_, int ('.'))), arg)
                                                                                    jflow <- 1
                                                                                if jflow = 0 then
                                                                                    if JString.endsWith(function_, ".Animation::Name") || JString.endsWith(function_, ".Animation::this.gdUtil.Name") then
                                                                                        this.collect(JString.substring(function_, 0, JString.indexOf(function_, int ('.'))), this.other)
                                                                                        if this.other.isEmpty() then
                                                                                            jret <- ""
                                                                                            jflow <- 1
                                                                                        if jflow = 0 then
                                                                                            let mutable animated : GDObject = this.sourceLayer(this.other).gdObject
                                                                                            jret <- animated.getAnimationFromIndex(animated.animation)
                                                                                            jflow <- 1
                                                                                    if jflow = 0 then
                                                                                        if JString.endsWith(function_, ".AnimationName") then
                                                                                            this.collect(JString.substring(function_, 0, (JString.length(function_) - JString.length(".AnimationName"))), this.other)
                                                                                            if this.other.isEmpty() then
                                                                                                jret <- ""
                                                                                                jflow <- 1
                                                                                            if jflow = 0 then
                                                                                                let mutable anyType : GDObject = this.sourceLayer(this.other).gdObject
                                                                                                jret <- anyType.getAnimationFromIndex(anyType.animation)
                                                                                                jflow <- 1
                                                                                        if jflow = 0 then
                                                                                            if JString.endsWith(function_, ".ObjectName") then
                                                                                                if not (JString.isEmpty(this.state.clickedObject)) then
                                                                                                    jret <- this.state.clickedObject
                                                                                                    jflow <- 1
                                                                                                if jflow = 0 then
                                                                                                    this.collect(JString.substring(function_, 0, (JString.length(function_) - 11)), this.other)
                                                                                                    jret <- (if this.other.isEmpty() then "" else ((box (this.other.get(0)) :?> GDGameLayer)).gdObject.name)
                                                                                                    jflow <- 1
                                                                                            if jflow = 0 then
                                                                                                if JString.endsWith(function_, ".Layer") then
                                                                                                    let mutable name : string = JString.substring(function_, 0, (JString.length(function_) - 6))
                                                                                                    if (box (this.arguments.get(name)) :? GDGameLayer) then
                                                                                                        jret <- ((box (this.arguments.get(name)) :?> GDGameLayer)).gdObject.gdLayerName
                                                                                                        jflow <- 1
                                                                                                    if jflow = 0 then
                                                                                                        if (this.selected < this.selection.size()) && JString.equals(name, ((box (this.selection.get(this.selected)) :?> GDGameLayer)).gdObject.name) then
                                                                                                            jret <- ((box (this.selection.get(this.selected)) :?> GDGameLayer)).gdObject.gdLayerName
                                                                                                            jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            this.collect(name, this.other)
                                                                                                            jret <- (if this.other.isEmpty() then "" else ((box (this.other.get(0)) :?> GDGameLayer)).gdObject.gdLayerName)
                                                                                                            jflow <- 1
                                                                                                if jflow = 0 then
                                                                                                    jret <- GDInstructionOperands.stringValue(Double.valueOf(this.number(expression)))
                                                                                                    jflow <- 1
                                                            jfall18 <- true
                                                        if jflow = 100018 then jflow <- 0
                        if jflow = 0 then
                            if this.state.eventNumbers.containsKey(expression) then
                                jret <- GDInstructionOperands.stringValue((box (this.state.eventNumbers.get(expression)) :?> Double))
                                jflow <- 1
                            if jflow = 0 then
                                if this.arguments.containsKey(expression) then
                                    jret <- GDInstructionOperands.stringValue(this.arguments.get(expression))
                                    jflow <- 1
                                if jflow = 0 then
                                    let mutable name : string = GDInstructionOperands.path(expression)
                                    let mutable separator : int = JString.indexOf(expression, int ('.'))
                                    if (((separator > 0) && (not (JString.startsWith(expression, "this.")))) && (not (JString.startsWith(expression, "globals.")))) && (not (JString.startsWith(expression, "gameGlobals."))) then
                                        this.collect(JString.substring(expression, 0, separator), this.other)
                                        if not (this.other.isEmpty()) then
                                            let mutable data : GDObject = this.sourceLayer(this.other).gdObject
                                            let mutable property : string = JString.substring(expression, (separator + 1))
                                            let mutable arrayStart : int = JString.indexOf(property, int ('['))
                                            if ((arrayStart > 0) && JString.endsWith(property, "]")) && this.variables.has(data, JString.substring(property, 0, arrayStart)) then
                                                jret <- this.variableText(data, property)
                                                jflow <- 1
                                            if jflow = 0 then
                                                if this.variables.has(data, property) then
                                                    jret <- this.variableText(data, property)
                                                    jflow <- 1
                                    if jflow = 0 then
                                        let mutable bracket : int = JString.indexOf(name, int ('['))
                                        if ((bracket > 0) && JString.endsWith(name, "]")) && this.variables.has(this.owner(name), JString.substring(name, 0, bracket)) then
                                            jret <- this.variableText(this.owner(name), name)
                                            jflow <- 1
                                        if jflow = 0 then
                                            let mutable close : int = JString.indexOf(name, "].", (bracket + 1))
                                            if (bracket > 0) && (close > bracket) then
                                                let mutable index : int = JR.d2i(float (this.number(JString.substring(name, (bracket + 1), close))))
                                                let mutable field : string = JR.nn(JR.nn(JString.substring(name, 0, (bracket + 1))) + JR.str(index)) + JR.nn(JString.substring(name, close))
                                                if this.state.structureStrings.containsKey(field) then
                                                    jret <- (box (this.state.structureStrings.get(field)) :?> string)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    let mutable childPath : string = this.structurePath(field)
                                                    let mutable childOwner : obj = this.scope(expression)
                                                    if this.variables.has(childOwner, childPath) then
                                                        jret <- this.variableText(childOwner, childPath)
                                                        jflow <- 1
                                            if jflow = 0 then
                                                let mutable scope : obj = this.scope(expression)
                                                if this.variables.has(scope, name) then
                                                    jret <- this.variableText(scope, name)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    let mutable field : int = JString.indexOf(expression, int ('.'))
                                                    if (field > 0) && Character.isJavaIdentifierStart(JString.charAt(expression, 0)) then
                                                        jret <- this.objectText(JString.substring(expression, 0, field), JString.substring(expression, (field + 1)))
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        jret <- expression
                                                        jflow <- 1
        jret
    
    abstract numericVariable : scope: obj * path: string -> float
    default this.numericVariable(scope: obj, path: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if ((JR.same(scope, this.scene))) && this.state.sliderNumbers.containsKey(path) then
            jret <- ((box (this.state.sliderNumbers.get(path)) :?> Double)).doubleValue()
            jflow <- 1
        if jflow = 0 then
            if not (this.variables.has(scope, path)) then
                jret <- 0.0
                jflow <- 1
            if jflow = 0 then
                let mutable value : obj = this.variables.get(scope, path)
                if (box (value) :? Number) then
                    jret <- ((box (value) :?> Number)).doubleValue()
                    jflow <- 1
                if jflow = 0 then
                    if (box (value) :? Boolean) then
                        jret <- float ((if JR.equals(true, value) then 1 else 0))
                        jflow <- 1
                    if jflow = 0 then
                        let mutable literal : string = JString.trim(value.ToString())
                        if JString.isEmpty(literal) then
                            jret <- 0.0
                            jflow <- 1
                        if jflow = 0 then
                            jret <- Double.parseDouble(literal)
                            jflow <- 1
        jret
    
    abstract behaviorValue : layer: GDGameLayer * function_: string * argument: string -> float
    default this.behaviorValue(layer: GDGameLayer, function_: string, argument: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable method_ : string = JString.replace(function_, "::this.gdUtil.", "::")
        if JString.contains(method_, ".PlayingCard::") then
            jret <- GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), JString.substring(method_, (JString.lastIndexOf(method_, "::") + 2)))
            jflow <- 1
        if jflow = 0 then
            if JString.endsWith(method_, "::AimingAngle") then
                jret <- layer.gdObject.turret(JString.substring(method_, (JString.indexOf(method_, int ('.')) + 1), JString.indexOf(method_, "::"))).angle()
                jflow <- 1
            if jflow = 0 then
                if JString.endsWith(method_, ".PathPainter::IntersectionX") || JString.endsWith(method_, ".PathPainter::IntersectionY") then
                    if this.state.fieldPaths.containsKey(layer) then
                        let mutable path : GDFieldPath = (box (this.state.fieldPaths.get(layer)) :?> GDFieldPath)
                        jret <- (if JString.endsWith(method_, "IntersectionX") then path.hitX else path.hitY)
                        jflow <- 1
                    if jflow = 0 then
                        let mutable field : string = JR.nn("__behavior.PathPainter.MarchingSquare") + JR.nn(JString.substring(method_, (JString.indexOf(method_, "::") + 2)))
                        if this.variables.has(layer.gdObject, field) then
                            jret <- this.numericVariable(layer.gdObject, field)
                            jflow <- 1
                if jflow = 0 then
                    raise ((new JIllegalArgumentException((JR.nn("Unknown behavior expression ") + JR.nn(function_)))))
        jret
    
    member this.groupCenter(group: string, horizontal: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable layers : ArrayList = (new ArrayList())
        this.collect(JString.trim(group), layers)
        let mutable min_ : float = Double.POSITIVE_INFINITY
        let mutable max_ : float = Double.NEGATIVE_INFINITY
        let jarr19 = JR.toArray(layers)
        let mutable ji19 = 0
        while jflow = 0 && (ji19 < jarr19.Length) do
            let mutable layer : GDGameLayer = (box (jarr19.[ji19]) :?> GDGameLayer)
            ji19 <- ji19 + 1
            if layer.isDestroyed() then
                jflow <- 200019
            if jflow = 0 then
                min_ <- JMath.min(min_, GDInstructionOperands.property(layer.gdObject, (if horizontal then "BoundingBoxLeft" else "BoundingBoxTop")))
                max_ <- JMath.max(max_, GDInstructionOperands.property(layer.gdObject, (if horizontal then "BoundingBoxRight" else "BoundingBoxBottom")))
            if jflow = 200019 then jflow <- 0
        if jflow = 100019 then jflow <- 0
        if jflow = 0 then
            jret <- (if min_ <= max_ then (min_ + max_) * 0.5 else 0.0)
            jflow <- 1
        jret
    
    member this.betweenPositions(coordinates: string, distance: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable third : int = GDInstructionOperands.operator(coordinates, ",")
        let mutable second : int = GDInstructionOperands.operator(JString.substring(coordinates, 0, third), ",")
        let mutable first : int = GDInstructionOperands.operator(JString.substring(coordinates, 0, second), ",")
        let mutable x1 : float = this.number(JString.substring(coordinates, 0, first))
        let mutable y1 : float = this.number(JString.substring(coordinates, (first + 1), second))
        let mutable x2 : float = this.number(JString.substring(coordinates, (second + 1), third))
        let mutable y2 : float = this.number(JString.substring(coordinates, (third + 1)))
        if distance then
            jret <- JMath.hypot((x2 - x1), (y2 - y1))
            jflow <- 1
        if jflow = 0 then
            jret <- JMath.toDegrees(JMath.atan2((y2 - y1), (x2 - x1)))
            jflow <- 1
        jret
    
    abstract number : value: string -> float
    default this.number(value: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable expression : string = GDInstructionOperands.term(value)
        if JString.isEmpty(expression) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            if JString.equals(expression, "gameTickTimeDelayHelper.startTime") || JString.equals(expression, "this.gameTickTimeDelayHelper.startTime") then
                jret <- float (this.util.globalsGameTickTimeDelayHelper.startTime)
                jflow <- 1
            if jflow = 0 then
                try
                    jret <- Double.parseDouble(expression)
                    jflow <- 1
                with jex ->
                    match JR.throwable(jex) with
                    | :? JNumberFormatException as notLiteral ->
                        ()
                    | _ -> reraise ()
                if jflow = 0 then
                    let mutable split : int = GDInstructionOperands.operator(expression, "+-")
                    if split < 0 then
                        split <- GDInstructionOperands.operator(expression, "*/")
                    if split > 0 then
                        let mutable left : float = this.number(JString.substring(expression, 0, split))
                        let mutable right : float = this.number(JString.substring(expression, (split + 1)))
                        let jsw20 = JString.charAt(expression, split)
                        let mutable jfall20 = false
                        if jflow = 0 && (jfall20 || jsw20 = '+') then
                            jret <- left + right
                            jflow <- 1
                            jfall20 <- true
                        if jflow = 0 && (jfall20 || jsw20 = '-') then
                            jret <- left - right
                            jflow <- 1
                            jfall20 <- true
                        if jflow = 0 && (jfall20 || jsw20 = '*') then
                            jret <- left * right
                            jflow <- 1
                            jfall20 <- true
                        if jflow = 0 && (jfall20 || not (false || jsw20 = '+' || jsw20 = '-' || jsw20 = '*')) then
                            jret <- left / right
                            jflow <- 1
                            jfall20 <- true
                        if jflow = 100020 then jflow <- 0
                    if jflow = 0 then
                        if JString.startsWith(expression, "-") then
                            jret <- -(this.number(JString.substring(expression, 1)))
                            jflow <- 1
                        if jflow = 0 then
                            let mutable open_ : int = JString.indexOf(expression, int ('('))
                            if (open_ >= 0) && JString.endsWith(expression, ")") then
                                let mutable function_ : string = JString.substring(expression, 0, open_)
                                let mutable arg : string = JString.substring(expression, (open_ + 1), (JString.length(expression) - 1))
                                if JString.contains(function_, ".Swipe::") then
                                    jret <- this.state.objectSwipe.measure(function_)
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.startsWith(function_, "SwipeGesture::") then
                                        jret <- this.state.swipe.value(function_, this.state.sceneTime())
                                        jflow <- 1
                                    if jflow = 0 then
                                        let jsw21 = function_
                                        let mutable jfall21 = false
                                        if jflow = 0 && (jfall21 || jsw21 = "Gamepads::GamepadCount" || jsw21 = "Gamepads::this.gdUtil.GamepadCount") then
                                            jret <- float (this.state.gamepadCount())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "SpriteMultitouchJoystick::StickAngle" || jsw21 = "SpriteMultitouchJoystick::this.gdUtil.StickAngle" || jsw21 = "SpriteMultitouchJoystick::StickForce" || jsw21 = "SpriteMultitouchJoystick::this.gdUtil.StickForce") then
                                            if true then
                                                let mutable separator : int = GDInstructionOperands.operator(arg, ",")
                                                if separator < 0 then
                                                    jret <- 0.0
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- this.state.touchStick(JR.d2i(float (this.number(JString.substring(arg, 0, separator)))), this.text(JString.substring(arg, (separator + 1))), JString.endsWith(function_, "StickAngle"))
                                                    jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Gamepads::StickAngle" || jsw21 = "Gamepads::this.gdUtil.StickAngle" || jsw21 = "Gamepads::StickForce" || jsw21 = "Gamepads::this.gdUtil.StickForce") then
                                            if true then
                                                let mutable stickComma : int = GDInstructionOperands.operator(arg, ",")
                                                jret <- this.state.stick(JR.d2i(float (this.number(JString.substring(arg, 0, stickComma)))), this.text(JString.substring(arg, (stickComma + 1))), JString.endsWith(function_, "StickAngle"))
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Gamepads::LastButtonID" || jsw21 = "Gamepads::this.gdUtil.LastButtonID") then
                                            jret <- float (this.state.lastButtonId(JR.d2i(float (this.number(arg)))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Gamepads::AxisValue" || jsw21 = "Gamepads::this.gdUtil.AxisValue") then
                                            if true then
                                                let mutable lastComma : int = GDInstructionOperands.operator(arg, ",")
                                                let mutable firstComma : int = GDInstructionOperands.operator(JString.substring(arg, 0, lastComma), ",")
                                                jret <- float (this.state.axisValue(JR.d2i(float (this.number(JString.substring(arg, 0, firstComma)))), this.text(JString.substring(arg, (firstComma + 1), lastComma)), this.text(JString.substring(arg, (lastComma + 1)))))
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "SettingsDialog::NumberValue" || jsw21 = "SettingsDialog::this.gdUtil.NumberValue") then
                                            jret <- this.state.dialogs.number(this.text(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "StrFind") then
                                            if true then
                                                let mutable separator : int = GDInstructionOperands.operator(arg, ",")
                                                if separator < 0 then
                                                    jret <- float (-1)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    let mutable searched : string = this.text(JString.substring(arg, 0, separator))
                                                    jret <- float (JString.indexOf(searched, this.text(JString.substring(arg, (separator + 1)))))
                                                    jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "StrLength") then
                                            jret <- float (JString.length(this.text(arg)))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "DistanceBetweenPositions") then
                                            jret <- this.betweenPositions(arg, true)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "DeviceSensors::OrientationAlpha" || jsw21 = "DeviceSensors::this.gdUtil.OrientationAlpha") then
                                            jret <- this.state.orientationAlpha()
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "DeviceSensors::OrientationBeta" || jsw21 = "DeviceSensors::this.gdUtil.OrientationBeta") then
                                            jret <- this.state.orientationBeta()
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "DeviceSensors::OrientationGamma" || jsw21 = "DeviceSensors::this.gdUtil.OrientationGamma") then
                                            jret <- this.state.orientationGamma()
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "SaveState::TimeSinceLastSave" || jsw21 = "SaveState::this.gdUtil.TimeSinceLastSave") then
                                            jret <- this.state.saves.elapsed(true, this.state.sceneTime())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "SaveState::TimeSinceLastLoad" || jsw21 = "SaveState::this.gdUtil.TimeSinceLastLoad") then
                                            jret <- this.state.saves.elapsed(false, this.state.sceneTime())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ToRad") then
                                            jret <- JMath.toRadians(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ToDeg") then
                                            jret <- JMath.toDegrees(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "cos") then
                                            jret <- JMath.cos(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "sign") then
                                            jret <- JMath.signum(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "sin") then
                                            jret <- JMath.sin(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "atan2") then
                                            let mutable axes : int = GDInstructionOperands.operator(arg, ",")
                                            jret <- JMath.atan2(this.number(JString.substring(arg, 0, axes)), this.number(JString.substring(arg, (axes + 1))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "AngleBetweenPositions") then
                                            jret <- this.betweenPositions(arg, false)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "FindCenterOfObjects::CenterOfObjectsX" || jsw21 = "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" || jsw21 = "FindCenterOfObjects::CenterOfObjectsY" || jsw21 = "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY") then
                                            if true then
                                                this.collect(GDInstructionOperands.path(arg), this.other)
                                                let mutable horizontal : bool = JString.endsWith(function_, "X")
                                                let mutable min_ : int = Integer.MAX_VALUE
                                                let mutable max_ : int = Integer.MIN_VALUE
                                                let jarr22 = JR.toArray(this.other)
                                                let mutable ji22 = 0
                                                while ji22 < jarr22.Length do
                                                    let mutable item : GDGameLayer = (box (jarr22.[ji22]) :?> GDGameLayer)
                                                    ji22 <- ji22 + 1
                                                    if not (item.isDestroyed()) then
                                                        min_ <- JMath.min(min_, (if horizontal then item.getXP() else item.getYP()))
                                                        max_ <- JMath.max(max_, (if horizontal then item.getX2() else item.getY2()))
                                                if max_ < min_ then
                                                    jret <- float (((if horizontal then this.state.cameraLeft("") + (this.util.SceneWindowWidth() / 2) else this.state.cameraTop("") + (this.util.SceneWindowHeight() / 2))))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- ((float (max_)) + float (min_)) / (2.0)
                                                    jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "DungeonGenerator::RoomID" || jsw21 = "DungeonGenerator::this.gdUtil.RoomID" || jsw21 = "DungeonGenerator::NeighborCount" || jsw21 = "DungeonGenerator::this.gdUtil.NeighborCount") then
                                            this.collect(GDInstructionOperands.path(arg), this.other)
                                            jret <- (if this.other.isEmpty() then 0.0 else this.numericVariable(this.sourceLayer(this.other).gdObject, (if JString.endsWith(function_, "RoomID") then "__DungeonGenerator.RoomID" else "__DungeonGenerator.Neighbors")))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "MinesweeperFunctions::NeighborCount" || jsw21 = "MinesweeperFunctions::this.gdUtil.NeighborCount") then
                                            this.collect(GDInstructionOperands.path(arg), this.other)
                                            jret <- (if this.other.isEmpty() then 0.0 else this.numericVariable(this.sourceLayer(this.other).gdObject, GDInstructionOperands.GRID_NEIGHBORS))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Count") then
                                            jret <- float (this.countInstances(GDInstructionOperands.path(arg), true))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "" || jsw21 = "Variable" || jsw21 = "VariableNumber") then
                                            if ((JString.contains(arg, "][") || JString.contains(arg, "].")) || JString.contains(arg, ".VariableString(")) || JString.contains(arg, "[\"") then
                                                jret <- this.numericVariable(this.scope(arg), this.structurePath(arg))
                                                jflow <- 1
                                            if jflow = 0 then
                                                jret <- this.number(arg)
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "GlobalVariable") then
                                            jret <- this.numericVariable(this.game, GDInstructionOperands.path(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "GetArgumentAsNumber") then
                                            if true then
                                                let mutable argument : string = JString.trim(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), Integer.valueOf(0)).ToString())
                                                jret <- (if JString.isEmpty(argument) then 0.0 else Double.parseDouble(argument))
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "SceneWindowWidth" || jsw21 = "CameraWidth") then
                                            jret <- float (this.util.SceneWindowWidth())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ScreenHeight" || jsw21 = "SceneWindowHeight" || jsw21 = "CameraHeight") then
                                            jret <- float (this.util.SceneWindowHeight())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "MouseX" || jsw21 = "CursorX") then
                                            let mutable centerX : float = (float (this.util.SceneWindowWidth())) / 2.0
                                            let mutable mouseLayerX : string = this.cameraLayer(arg)
                                            jret <- ((float (this.state.projectedOrigin(mouseLayerX, true))) + centerX) + (((float (this.util.MouseX())) - centerX) / this.state.cameraZoom(mouseLayerX))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "MouseY" || jsw21 = "CursorY") then
                                            let mutable centerY : float = (float (this.util.SceneWindowHeight())) / 2.0
                                            let mutable mouseLayerY : string = this.cameraLayer(arg)
                                            jret <- ((float (this.state.projectedOrigin(mouseLayerY, false))) + centerY) + (((float (this.util.MouseY())) - centerY) / this.state.cameraZoom(mouseLayerY))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "min" || jsw21 = "max") then
                                            let mutable divider : int = GDInstructionOperands.operator(arg, ",")
                                            let mutable lhs : float = this.number(JString.substring(arg, 0, divider))
                                            let mutable rhs : float = this.number(JString.substring(arg, (divider + 1)))
                                            jret <- (if JString.equals("min", function_) then JMath.min(lhs, rhs) else JMath.max(lhs, rhs))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "lerp") then
                                            let mutable weight : int = GDInstructionOperands.operator(arg, ",")
                                            let mutable boundary : int = GDInstructionOperands.operator(JString.substring(arg, 0, weight), ",")
                                            let mutable from : float = this.number(JString.substring(arg, 0, boundary))
                                            jret <- from + ((this.number(JString.substring(arg, (boundary + 1), weight)) - from) * this.number(JString.substring(arg, (weight + 1))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "clamp") then
                                            let mutable last : int = GDInstructionOperands.operator(arg, ",")
                                            let mutable first : int = GDInstructionOperands.operator(JString.substring(arg, 0, last), ",")
                                            jret <- JMath.max(this.number(JString.substring(arg, (first + 1), last)), JMath.min(this.number(JString.substring(arg, (last + 1))), this.number(JString.substring(arg, 0, first))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "PinchGesture::CurrentCenterX" || jsw21 = "PinchGesture::this.gdUtil.CurrentCenterX") then
                                            jret <- this.state.pinchCenter(true, this.text(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "PinchGesture::CurrentCenterY" || jsw21 = "PinchGesture::this.gdUtil.CurrentCenterY") then
                                            jret <- this.state.pinchCenter(false, this.text(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "StartedTouchOrMouseCount" || jsw21 = "StartedTouchCount") then
                                            jret <- float (this.state.startedTouches())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "StartedTouchOrMouseId" || jsw21 = "StartedTouchId") then
                                            jret <- float (this.state.startedId(JR.d2i(float (this.number(arg)))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "TouchX" || jsw21 = "TouchY") then
                                            let mutable idExpression : string = arg
                                            let mutable touchSeparator : int = GDInstructionOperands.operator(idExpression, ",")
                                            while touchSeparator >= 0 do
                                                idExpression <- JString.substring(idExpression, 0, touchSeparator)
                                                touchSeparator <- GDInstructionOperands.operator(idExpression, ",")
                                            let mutable touchId : int = JR.d2i(float (this.number(idExpression)))
                                            jret <- float (this.state.touchCoordinate(touchId, JString.equals("TouchX", function_)))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ToNumber") then
                                            try
                                                jret <- Double.parseDouble(this.text(arg))
                                                jflow <- 1
                                            with jex ->
                                                match JR.throwable(jex) with
                                                | :? JNumberFormatException as invalid ->
                                                    jret <- 0.0
                                                    jflow <- 1
                                                | _ -> reraise ()
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "sqrt") then
                                            jret <- JMath.sqrt(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "mod") then
                                            let mutable moduloComma : int = GDInstructionOperands.operator(arg, ",")
                                            let mutable divisor : float = this.number(JString.substring(arg, (moduloComma + 1)))
                                            jret <- (if divisor = (0.0) then 0.0 else this.number(JString.substring(arg, 0, moduloComma)) % divisor)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "pow") then
                                            let mutable powerComma : int = GDInstructionOperands.operator(arg, ",")
                                            jret <- JMath.pow(this.number(JString.substring(arg, 0, powerComma)), this.number(JString.substring(arg, (powerComma + 1))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "floor") then
                                            jret <- JMath.floor(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ReadPixels::this.gdUtil.ReadPixelRed" || jsw21 = "ReadPixels::this.gdUtil.ReadPixelGreen" || jsw21 = "ReadPixels::this.gdUtil.ReadPixelBlue" || jsw21 = "ReadPixels::this.gdUtil.ReadPixelAlpha" || jsw21 = "ReadPixels::ReadPixelRed" || jsw21 = "ReadPixels::ReadPixelGreen" || jsw21 = "ReadPixels::ReadPixelBlue" || jsw21 = "ReadPixels::ReadPixelAlpha") then
                                            let mutable pixelComma : int = GDInstructionOperands.operator(arg, ",")
                                            let mutable px : int = JR.d2i(float (this.number(JString.substring(arg, 0, pixelComma))))
                                            let mutable py : int = JR.d2i(float (this.number(JString.substring(arg, (pixelComma + 1)))))
                                            jret <- float (this.state.channel(function_, px, py))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "roundTo") then
                                            let mutable roundSeparator : int = GDInstructionOperands.operator(arg, ",")
                                            let mutable precision : float = JMath.pow(10.0, this.number(JString.substring(arg, (roundSeparator + 1))))
                                            jret <- JMath.floor(((this.number(JString.substring(arg, 0, roundSeparator)) * precision) + 0.5)) / precision
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "round") then
                                            jret <- JMath.floor((this.number(arg) + 0.5))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ceil") then
                                            jret <- JMath.ceil(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" || jsw21 = "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" || jsw21 = "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" || jsw21 = "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY") then
                                            jret <- this.groupCenter(arg, JString.endsWith(function_, "X"))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "PlayingCard::Value" || jsw21 = "PlayingCard::this.gdUtil.Value" || jsw21 = "PlayingCard::SuiteId" || jsw21 = "PlayingCard::this.gdUtil.SuiteId") then
                                            jret <- GDInstructionOperands.cardNumber(this.number(arg), JString.replace(JString.substring(function_, (JString.lastIndexOf(function_, "::") + 2)), "this.gdUtil.", ""))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "PlayingCard::Count" || jsw21 = "PlayingCard::this.gdUtil.Count") then
                                            jret <- float (GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "RectangleMovement::DistanceToClosestEdge" || jsw21 = "RectangleMovement::this.gdUtil.DistanceToClosestEdge") then
                                            if true then
                                                let mutable edgeSeparator : int = GDInstructionOperands.operator(arg, ",")
                                                if edgeSeparator < 0 then
                                                    jret <- 0.0
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    this.rectangleObjects(JString.trim(JString.substring(arg, 0, edgeSeparator)))
                                                    if this.other.isEmpty() then
                                                        jret <- 0.0
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        let mutable center : GDGameLayer = this.sourceLayer(this.other)
                                                        this.rectangleObjects(JString.trim(JString.substring(arg, (edgeSeparator + 1))))
                                                        if this.other.isEmpty() then
                                                            jret <- 0.0
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            jret <- GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other))
                                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "PlayingCard::MaxValue" || jsw21 = "PlayingCard::this.gdUtil.MaxValue") then
                                            jret <- float (GDInstructionOperands.RANKS_PER_SUIT - 1)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CurvedMovement::PathEndX" || jsw21 = "CurvedMovement::PathEndY" || jsw21 = "CurvedMovement::this.gdUtil.PathEndX" || jsw21 = "CurvedMovement::this.gdUtil.PathEndY") then
                                            jret <- this.state.curves.endpoint(this.text(arg), JString.endsWith(function_, "X"))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "XFromAngleAndDistance" || jsw21 = "YFromAngleAndDistance") then
                                            if true then
                                                let mutable splitAt : int = GDInstructionOperands.operator(arg, ",")
                                                if splitAt < 0 then
                                                    raise ((new JIllegalArgumentException("Expected angle and distance")))
                                                let mutable radians : float = JMath.toRadians(this.number(JString.substring(arg, 0, splitAt)))
                                                let mutable distance : float = this.number(JString.substring(arg, (splitAt + 1)))
                                                jret <- distance * ((if JString.startsWith(function_, "X") then JMath.cos(radians) else JMath.sin(radians)))
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Choose::RandomNumber" || jsw21 = "Choose::this.gdUtil.RandomNumber") then
                                            jret <- GDInstructionOperands.parseChoice(this.choose(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "RandomWithStep") then
                                            let mutable stepSeparator : int = GDInstructionOperands.operator(arg, ",")
                                            let mutable limitSeparator : int = GDInstructionOperands.operator(JString.substring(arg, 0, stepSeparator), ",")
                                            jret <- float (this.util.RandomWithStep(JR.d2i(float (this.number(JString.substring(arg, 0, limitSeparator)))), JR.d2i(float (this.number(JString.substring(arg, (limitSeparator + 1), stepSeparator)))), JR.d2i(float (this.number(JString.substring(arg, (stepSeparator + 1)))))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Noise::Seed" || jsw21 = "Noise::this.gdUtil.Seed") then
                                            jret <- float (this.state.noise.seed())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Noise::Simplex2" || jsw21 = "Noise::this.gdUtil.Simplex2") then
                                            if true then
                                                let mutable noiseSeparator : int = GDInstructionOperands.operator(arg, ",")
                                                jret <- this.state.noise2d("", this.number(JString.substring(arg, 0, noiseSeparator)), this.number(JString.substring(arg, (noiseSeparator + 1))))
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Noise::Noise2d" || jsw21 = "Noise::this.gdUtil.Noise2d") then
                                            if true then
                                                let mutable noiseSecondComma : int = GDInstructionOperands.operator(arg, ",")
                                                let mutable noiseFirstComma : int = GDInstructionOperands.operator(JString.substring(arg, 0, noiseSecondComma), ",")
                                                let mutable generator : string = this.text(JString.substring(arg, 0, noiseFirstComma))
                                                jret <- this.state.noise2d(generator, this.number(JString.substring(arg, (noiseFirstComma + 1), noiseSecondComma)), this.number(JString.substring(arg, (noiseSecondComma + 1))))
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ExtendedMath::Map" || jsw21 = "ExtendedMath::this.gdUtil.Map") then
                                            if true then
                                                let mutable numbers : float[] = (Array.zeroCreate<float> (5))
                                                let mutable end_ : int = JString.length(arg)
                                                let mutable index : int = 4
                                                while index >= 0 do
                                                    let mutable start : int = GDInstructionOperands.operator(JString.substring(arg, 0, end_), ",")
                                                    numbers.[index] <- this.number(JString.substring(arg, (start + 1), end_))
                                                    end_ <- start
                                                    index <- index - 1
                                                if numbers.[2] = numbers.[1] then
                                                    jret <- numbers.[3]
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- numbers.[3] + (((numbers.[0] - numbers.[1]) * (numbers.[4] - numbers.[3])) / (numbers.[2] - numbers.[1]))
                                                    jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "RandomFloat") then
                                            jret <- float (this.util.RandomFloat(this.number(arg)))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "RandomFloatInRange") then
                                            let mutable floatComma : int = GDInstructionOperands.operator(arg, ",")
                                            jret <- float (this.util.RandomFloatInRange(this.number(JString.substring(arg, 0, floatComma)), this.number(JString.substring(arg, (floatComma + 1)))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "RandomInRange") then
                                            let mutable comma : int = GDInstructionOperands.operator(arg, ",")
                                            jret <- float (this.util.RandomInRange(JR.d2i(float (this.number(JString.substring(arg, 0, comma)))), JR.d2i(float (this.number(JString.substring(arg, (comma + 1)))))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Random") then
                                            jret <- float (this.util.Random(JR.d2i(float (this.number(arg)))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "DialogueTree::OptionsCount" || jsw21 = "DialogueTree::this.gdUtil.OptionsCount") then
                                            jret <- float (this.state.dialogue.optionCount())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "AngleDifference") then
                                            let mutable angleSeparator : int = GDInstructionOperands.operator(arg, ",")
                                            jret <- JMath.IEEEremainder((this.number(JString.substring(arg, 0, angleSeparator)) - this.number(JString.substring(arg, (angleSeparator + 1)))), 360.0)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "exp") then
                                            jret <- JMath.exp(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "abs") then
                                            jret <- JMath.abs(this.number(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "MousePointerLock::MovementX" || jsw21 = "MousePointerLock::this.gdUtil.MovementX" || jsw21 = "MousePointerLock::MovementY" || jsw21 = "MousePointerLock::this.gdUtil.MovementY") then
                                            this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                                            jret <- (if JString.endsWith(function_, "MovementX") then this.state.relativePointer.dx else this.state.relativePointer.dy)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "MousePointerLock::TouchSpeedFactor" || jsw21 = "MousePointerLock::this.gdUtil.TouchSpeedFactor") then
                                            jret <- this.state.relativePointer.touchSpeed
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "MousePointerLock::TouchX" || jsw21 = "MousePointerLock::this.gdUtil.TouchX" || jsw21 = "MousePointerLock::TouchY" || jsw21 = "MousePointerLock::this.gdUtil.TouchY") then
                                            jret <- float (this.state.touchCoordinate(JR.d2i(float (this.number(arg))), JString.endsWith(function_, "TouchX")))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "WithThreeJS::this.gdUtil.CameraAngle") then
                                            let mutable axis : string = this.text(arg)
                                            if JString.equals("X", axis) then
                                                jret <- -(JMath.IEEEremainder(this.state.cameraPitch, 360.0))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals("Y", axis) then
                                                    jret <- JMath.IEEEremainder(this.state.cameraYaw, 360.0)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    raise ((new JUnsupportedOperationException((JR.nn("Camera axis ") + JR.nn(axis)))))
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "TimerElapsedTime") then
                                            jret <- this.state.timerSeconds(this.text(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Raycaster3D::IntersectionX" || jsw21 = "Raycaster3D::this.gdUtil.IntersectionX") then
                                            jret <- this.state.intersectionX
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Raycaster3D::IntersectionY" || jsw21 = "Raycaster3D::this.gdUtil.IntersectionY") then
                                            jret <- this.state.intersectionY
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ColorConversion::Hue" || jsw21 = "ColorConversion::this.gdUtil.Hue") then
                                            jret <- (new Hsl(GDInstruction.tintColor(this.text(arg)))).hue * (360.0)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ColorConversion::Saturation" || jsw21 = "ColorConversion::this.gdUtil.Saturation") then
                                            jret <- (new Hsl(GDInstruction.tintColor(this.text(arg)))).saturation * (100.0)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ColorConversion::Lightness" || jsw21 = "ColorConversion::this.gdUtil.Lightness") then
                                            jret <- (new Hsl(GDInstruction.tintColor(this.text(arg)))).lightness * (100.0)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "LinkTools::CostSum" || jsw21 = "LinkTools::this.gdUtil.CostSum") then
                                            this.collect(JString.trim(arg), this.other)
                                            if this.other.isEmpty() then
                                                jret <- 0.0
                                                jflow <- 1
                                            if jflow = 0 then
                                                jret <- this.numericVariable(this.sourceLayer(this.other).gdObject, GDLinkedGrid.DISTANCE)
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "FPS::FPS" || jsw21 = "FPS::PreciseFPS") then
                                            jret <- this.state.frameRate()
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "TimeDelta") then
                                            jret <- this.util.TimeDelta()
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "SoundChannelVolume" || jsw21 = "MusicChannelVolume") then
                                            if true then
                                                let mutable volumeChannel : GDGlobals_Channel = (box (((if JString.equals("SoundChannelVolume", function_) then this.game.soundChannels else this.game.musicChannels)).get(Integer.valueOf(JR.d2i(float (this.number(arg)))))) :?> GDGlobals_Channel)
                                                jret <- (if (JR.same(volumeChannel, null)) then 0.0 else (float (volumeChannel.volume)) + volumeChannel.volumeFraction)
                                                jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "MusicChannelPlayingOffset") then
                                            let mutable music : GDGlobals_Channel = (box (this.game.musicChannels.get(Integer.valueOf(JR.d2i(float (this.number(arg)))))) :?> GDGlobals_Channel)
                                            jret <- (if (JR.same(music, null)) then 0.0 else (float (music.player.getMediaTime())) / 1000000.0)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "TimeFromStart") then
                                            jret <- (float (this.state.sceneTime())) * 0.001
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "TimeScale") then
                                            jret <- this.state.timeScale
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "LayerTimeScale") then
                                            jret <- ((box (this.state.layerTimeScale.getOrDefault(this.text(arg), Double.valueOf(1.0))) :?> Double)).doubleValue()
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Time") then
                                            jret <- float (this.util.Time(this.text(arg)))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraZoom") then
                                            jret <- this.state.cameraZoom(this.cameraLayer(arg))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraX" || jsw21 = "CameraCenterX") then
                                            jret <- (float (this.state.cameraLeft(this.cameraLayer(arg)))) + ((float (this.util.SceneWindowWidth())) / 2.0)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraY" || jsw21 = "CameraCenterY") then
                                            jret <- (float (this.state.cameraTop(this.cameraLayer(arg)))) + ((float (this.util.SceneWindowHeight())) / 2.0)
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraRotation" || jsw21 = "VueRotation" || jsw21 = "CameraAngle") then
                                            jret <- ((box (this.state.cameraAngles.getOrDefault(this.cameraLayer(arg), Double.valueOf(0.0))) :?> Double)).doubleValue()
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraBorderLeft") then
                                            jret <- float (this.state.cameraLeft(this.cameraLayer(arg)))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraBorderTop") then
                                            jret <- float (this.state.cameraTop(this.cameraLayer(arg)))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraBorderRight") then
                                            jret <- float (this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "CameraBorderBottom") then
                                            jret <- float (this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight())
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "ArrayTools::IndexOf" || jsw21 = "ArrayTools::this.gdUtil.IndexOf") then
                                            let mutable splitAt : int = GDInstructionOperands.operator(arg, ",")
                                            if splitAt < 0 then
                                                jret <- float (-1)
                                                jflow <- 1
                                            if jflow = 0 then
                                                let mutable sourceName : string = GDInstructionOperands.path(JString.trim(JString.substring(arg, 0, splitAt)))
                                                let mutable items : obj = this.variables.get(this.scope(sourceName), sourceName)
                                                if not (JClass.isArray(JR.getClass(items))) then
                                                    jret <- float (-1)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    let mutable sought : float = this.number(JString.substring(arg, (splitAt + 1)))
                                                    let mutable at : int = 0
                                                    while jflow = 0 && (at < JArray.getLength(items)) do
                                                        let mutable item : obj = JArray.get(items, at)
                                                        if ((box (item) :? Number)) && (((box (item) :?> Number)).doubleValue() = sought) then
                                                            jret <- float (at)
                                                            jflow <- 1
                                                        if jflow = 200025 then jflow <- 0
                                                        if jflow = 0 then at <- at + 1
                                                    if jflow = 100025 then jflow <- 0
                                                    if jflow = 0 then
                                                        jret <- float (-1)
                                                        jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "Inventory::Count" || jsw21 = "Inventories::ItemCount" || jsw21 = "Inventories::this.gdUtil.ItemCount" || jsw21 = "Inventories::ItemCapacity" || jsw21 = "Inventories::this.gdUtil.ItemCapacity") then
                                            let mutable separator : int = GDInstructionOperands.operator(arg, ",")
                                            if separator < 0 then
                                                jret <- 0.0
                                                jflow <- 1
                                            if jflow = 0 then
                                                let mutable inventoryName : string = this.text(JString.substring(arg, 0, separator))
                                                let mutable itemName : string = this.text(JString.substring(arg, (separator + 1)))
                                                if JString.isEmpty(itemName) then
                                                    jret <- 0.0
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- this.numericVariable(this.scene, (JR.nn(JR.nn(JR.nn(JR.nn("Inventories.") + JR.nn(inventoryName)) + JR.nn(".")) + JR.nn(itemName)) + JR.nn(((if JString.endsWith(function_, "ItemCapacity") then ".Capacity" else ".Count")))))
                                                    jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "SceneInstancesCount") then
                                            jret <- float (this.countInstances(GDInstructionOperands.path(arg), false))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "PickedInstancesCount") then
                                            jret <- float (this.countInstances(GDInstructionOperands.path(arg), true))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "VariableChildCount") then
                                            jret <- float (this.variables.count(this.scope(arg), (if JString.contains(arg, "][") then this.structurePath(arg) else GDInstructionOperands.path(arg))))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || jsw21 = "GlobalVariableChildCount") then
                                            jret <- float (this.variables.count(this.game, GDInstructionOperands.path(arg)))
                                            jflow <- 1
                                            jfall21 <- true
                                        if jflow = 0 && (jfall21 || not (false || jsw21 = "Gamepads::GamepadCount" || jsw21 = "Gamepads::this.gdUtil.GamepadCount" || jsw21 = "SpriteMultitouchJoystick::StickAngle" || jsw21 = "SpriteMultitouchJoystick::this.gdUtil.StickAngle" || jsw21 = "SpriteMultitouchJoystick::StickForce" || jsw21 = "SpriteMultitouchJoystick::this.gdUtil.StickForce" || jsw21 = "Gamepads::StickAngle" || jsw21 = "Gamepads::this.gdUtil.StickAngle" || jsw21 = "Gamepads::StickForce" || jsw21 = "Gamepads::this.gdUtil.StickForce" || jsw21 = "Gamepads::LastButtonID" || jsw21 = "Gamepads::this.gdUtil.LastButtonID" || jsw21 = "Gamepads::AxisValue" || jsw21 = "Gamepads::this.gdUtil.AxisValue" || jsw21 = "SettingsDialog::NumberValue" || jsw21 = "SettingsDialog::this.gdUtil.NumberValue" || jsw21 = "StrFind" || jsw21 = "StrLength" || jsw21 = "DistanceBetweenPositions" || jsw21 = "DeviceSensors::OrientationAlpha" || jsw21 = "DeviceSensors::this.gdUtil.OrientationAlpha" || jsw21 = "DeviceSensors::OrientationBeta" || jsw21 = "DeviceSensors::this.gdUtil.OrientationBeta" || jsw21 = "DeviceSensors::OrientationGamma" || jsw21 = "DeviceSensors::this.gdUtil.OrientationGamma" || jsw21 = "SaveState::TimeSinceLastSave" || jsw21 = "SaveState::this.gdUtil.TimeSinceLastSave" || jsw21 = "SaveState::TimeSinceLastLoad" || jsw21 = "SaveState::this.gdUtil.TimeSinceLastLoad" || jsw21 = "ToRad" || jsw21 = "ToDeg" || jsw21 = "cos" || jsw21 = "sign" || jsw21 = "sin" || jsw21 = "atan2" || jsw21 = "AngleBetweenPositions" || jsw21 = "FindCenterOfObjects::CenterOfObjectsX" || jsw21 = "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" || jsw21 = "FindCenterOfObjects::CenterOfObjectsY" || jsw21 = "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY" || jsw21 = "DungeonGenerator::RoomID" || jsw21 = "DungeonGenerator::this.gdUtil.RoomID" || jsw21 = "DungeonGenerator::NeighborCount" || jsw21 = "DungeonGenerator::this.gdUtil.NeighborCount" || jsw21 = "MinesweeperFunctions::NeighborCount" || jsw21 = "MinesweeperFunctions::this.gdUtil.NeighborCount" || jsw21 = "Count" || jsw21 = "" || jsw21 = "Variable" || jsw21 = "VariableNumber" || jsw21 = "GlobalVariable" || jsw21 = "GetArgumentAsNumber" || jsw21 = "SceneWindowWidth" || jsw21 = "CameraWidth" || jsw21 = "ScreenHeight" || jsw21 = "SceneWindowHeight" || jsw21 = "CameraHeight" || jsw21 = "MouseX" || jsw21 = "CursorX" || jsw21 = "MouseY" || jsw21 = "CursorY" || jsw21 = "min" || jsw21 = "max" || jsw21 = "lerp" || jsw21 = "clamp" || jsw21 = "PinchGesture::CurrentCenterX" || jsw21 = "PinchGesture::this.gdUtil.CurrentCenterX" || jsw21 = "PinchGesture::CurrentCenterY" || jsw21 = "PinchGesture::this.gdUtil.CurrentCenterY" || jsw21 = "StartedTouchOrMouseCount" || jsw21 = "StartedTouchCount" || jsw21 = "StartedTouchOrMouseId" || jsw21 = "StartedTouchId" || jsw21 = "TouchX" || jsw21 = "TouchY" || jsw21 = "ToNumber" || jsw21 = "sqrt" || jsw21 = "mod" || jsw21 = "pow" || jsw21 = "floor" || jsw21 = "ReadPixels::this.gdUtil.ReadPixelRed" || jsw21 = "ReadPixels::this.gdUtil.ReadPixelGreen" || jsw21 = "ReadPixels::this.gdUtil.ReadPixelBlue" || jsw21 = "ReadPixels::this.gdUtil.ReadPixelAlpha" || jsw21 = "ReadPixels::ReadPixelRed" || jsw21 = "ReadPixels::ReadPixelGreen" || jsw21 = "ReadPixels::ReadPixelBlue" || jsw21 = "ReadPixels::ReadPixelAlpha" || jsw21 = "roundTo" || jsw21 = "round" || jsw21 = "ceil" || jsw21 = "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" || jsw21 = "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" || jsw21 = "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" || jsw21 = "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY" || jsw21 = "PlayingCard::Value" || jsw21 = "PlayingCard::this.gdUtil.Value" || jsw21 = "PlayingCard::SuiteId" || jsw21 = "PlayingCard::this.gdUtil.SuiteId" || jsw21 = "PlayingCard::Count" || jsw21 = "PlayingCard::this.gdUtil.Count" || jsw21 = "RectangleMovement::DistanceToClosestEdge" || jsw21 = "RectangleMovement::this.gdUtil.DistanceToClosestEdge" || jsw21 = "PlayingCard::MaxValue" || jsw21 = "PlayingCard::this.gdUtil.MaxValue" || jsw21 = "CurvedMovement::PathEndX" || jsw21 = "CurvedMovement::PathEndY" || jsw21 = "CurvedMovement::this.gdUtil.PathEndX" || jsw21 = "CurvedMovement::this.gdUtil.PathEndY" || jsw21 = "XFromAngleAndDistance" || jsw21 = "YFromAngleAndDistance" || jsw21 = "Choose::RandomNumber" || jsw21 = "Choose::this.gdUtil.RandomNumber" || jsw21 = "RandomWithStep" || jsw21 = "Noise::Seed" || jsw21 = "Noise::this.gdUtil.Seed" || jsw21 = "Noise::Simplex2" || jsw21 = "Noise::this.gdUtil.Simplex2" || jsw21 = "Noise::Noise2d" || jsw21 = "Noise::this.gdUtil.Noise2d" || jsw21 = "ExtendedMath::Map" || jsw21 = "ExtendedMath::this.gdUtil.Map" || jsw21 = "RandomFloat" || jsw21 = "RandomFloatInRange" || jsw21 = "RandomInRange" || jsw21 = "Random" || jsw21 = "DialogueTree::OptionsCount" || jsw21 = "DialogueTree::this.gdUtil.OptionsCount" || jsw21 = "AngleDifference" || jsw21 = "exp" || jsw21 = "abs" || jsw21 = "MousePointerLock::MovementX" || jsw21 = "MousePointerLock::this.gdUtil.MovementX" || jsw21 = "MousePointerLock::MovementY" || jsw21 = "MousePointerLock::this.gdUtil.MovementY" || jsw21 = "MousePointerLock::TouchSpeedFactor" || jsw21 = "MousePointerLock::this.gdUtil.TouchSpeedFactor" || jsw21 = "MousePointerLock::TouchX" || jsw21 = "MousePointerLock::this.gdUtil.TouchX" || jsw21 = "MousePointerLock::TouchY" || jsw21 = "MousePointerLock::this.gdUtil.TouchY" || jsw21 = "WithThreeJS::this.gdUtil.CameraAngle" || jsw21 = "TimerElapsedTime" || jsw21 = "Raycaster3D::IntersectionX" || jsw21 = "Raycaster3D::this.gdUtil.IntersectionX" || jsw21 = "Raycaster3D::IntersectionY" || jsw21 = "Raycaster3D::this.gdUtil.IntersectionY" || jsw21 = "ColorConversion::Hue" || jsw21 = "ColorConversion::this.gdUtil.Hue" || jsw21 = "ColorConversion::Saturation" || jsw21 = "ColorConversion::this.gdUtil.Saturation" || jsw21 = "ColorConversion::Lightness" || jsw21 = "ColorConversion::this.gdUtil.Lightness" || jsw21 = "LinkTools::CostSum" || jsw21 = "LinkTools::this.gdUtil.CostSum" || jsw21 = "FPS::FPS" || jsw21 = "FPS::PreciseFPS" || jsw21 = "TimeDelta" || jsw21 = "SoundChannelVolume" || jsw21 = "MusicChannelVolume" || jsw21 = "MusicChannelPlayingOffset" || jsw21 = "TimeFromStart" || jsw21 = "TimeScale" || jsw21 = "LayerTimeScale" || jsw21 = "Time" || jsw21 = "CameraZoom" || jsw21 = "CameraX" || jsw21 = "CameraCenterX" || jsw21 = "CameraY" || jsw21 = "CameraCenterY" || jsw21 = "CameraRotation" || jsw21 = "VueRotation" || jsw21 = "CameraAngle" || jsw21 = "CameraBorderLeft" || jsw21 = "CameraBorderTop" || jsw21 = "CameraBorderRight" || jsw21 = "CameraBorderBottom" || jsw21 = "ArrayTools::IndexOf" || jsw21 = "ArrayTools::this.gdUtil.IndexOf" || jsw21 = "Inventory::Count" || jsw21 = "Inventories::ItemCount" || jsw21 = "Inventories::this.gdUtil.ItemCount" || jsw21 = "Inventories::ItemCapacity" || jsw21 = "Inventories::this.gdUtil.ItemCapacity" || jsw21 = "SceneInstancesCount" || jsw21 = "PickedInstancesCount" || jsw21 = "VariableChildCount" || jsw21 = "GlobalVariableChildCount")) then
                                            let mutable dot : int = JString.indexOf(function_, int ('.'))
                                            if dot > 0 then
                                                let mutable name : string = JString.substring(function_, 0, dot)
                                                let mutable method_ : string = JString.substring(function_, (dot + 1))
                                                let mutable layer : GDGameLayer = null
                                                if (this.selected < this.selection.size()) && JString.equals(name, ((box (this.selection.get(this.selected)) :?> GDGameLayer)).gdObject.name) then
                                                    layer <- (box (this.selection.get(this.selected)) :?> GDGameLayer)
                                                else
                                                    this.collect(name, this.other)
                                                    if this.other.isEmpty() then
                                                        jret <- 0.0
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        layer <- this.sourceLayer(this.other)
                                                if jflow = 0 then
                                                    let mutable behaviorSeparator : int = JString.indexOf(method_, "::")
                                                    if not (JR.same(layer.dialogueBox, GDDialogueBox.EMPTY)) then
                                                        if JString.equals(method_, "LineCount") then
                                                            jret <- float (layer.dialogueBox.lineCount())
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if JString.equals(method_, "CurrentLineIndex") then
                                                                jret <- float (layer.dialogueBox.lineIndex())
                                                                jflow <- 1
                                                    if jflow = 0 then
                                                        if (not (JR.same(layer.weaponHud, GDWeaponHud.EMPTY))) && JString.equals(method_, "ActiveSlot") then
                                                            jret <- float (layer.weaponHud.selected())
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if JString.startsWith(method_, "FireBullet::") then
                                                                let mutable stat : string = GDInstructionOperands.term(JString.substring(method_, JString.length("FireBullet::")))
                                                                if JString.equals(stat, "ReloadTimeLeft") then
                                                                    jret <- JMath.max(0.0, (this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer")))
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    if ((JString.equals(stat, "ShotsPerReload") || JString.equals(stat, "ShotsBeforeNextReload")) || JString.equals(stat, "AmmoQuantity")) || JString.equals(stat, "ReloadDuration") then
                                                                        jret <- this.numericVariable(layer.gdObject, (JR.nn("__behavior.FireBullet.") + JR.nn(stat)))
                                                                        jflow <- 1
                                                            if jflow = 0 then
                                                                if not (JR.same(layer.upgradePicker, GDUpgradePicker.EMPTY)) then
                                                                    if JString.equals(method_, "RerollCount") || JString.equals(method_, "this.gdUtil.RerollCount") then
                                                                        jret <- float (layer.upgradePicker.rerolls)
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        if JString.equals(method_, "CardCount") || JString.equals(method_, "this.gdUtil.CardCount") then
                                                                            jret <- float (layer.upgradePicker.count())
                                                                            jflow <- 1
                                                                if jflow = 0 then
                                                                    if JString.startsWith(method_, "PlayingCard::") then
                                                                        jret <- this.behaviorValue(layer, function_, arg)
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        if ((behaviorSeparator > 0) && JString.endsWith(method_, "Id")) && JString.isEmpty(arg) then
                                                                            let mutable behavior : string = JString.substring(method_, 0, (behaviorSeparator + 2))
                                                                            let mutable property : string = GDInstructionOperands.term(JString.substring(method_, (behaviorSeparator + 2)))
                                                                            jret <- this.numericVariable(layer.gdObject, (JR.nn(behavior) + JR.nn(property)))
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            if JString.equals(method_, "TweenBehavior::Progress") || JString.equals(method_, "TweenBehavior::this.gdUtil.Progress") then
                                                                                jret <- this.state.tweens.progress(layer, this.text(arg), this.state.sceneTime())
                                                                                jflow <- 1
                                                                            if jflow = 0 then
                                                                                if (JString.equals("JoystickAngle", method_) || JString.equals("JoystickForce", method_)) || JString.equals("StickAngle", method_) then
                                                                                    jret <- this.state.joystick(layer, not (JString.equals("JoystickForce", method_)))
                                                                                    jflow <- 1
                                                                                if jflow = 0 then
                                                                                    if JString.equals("StickForce", method_) && ((box (layer.gdObject) :? SoftJoystickInterface)) then
                                                                                        jret <- this.state.joystick(layer, false)
                                                                                        jflow <- 1
                                                                                    if jflow = 0 then
                                                                                        if JString.equals(method_, "PlatformerObject::MaxSpeed") || JString.equals(method_, "PlatformerObject::this.gdUtil.MaxSpeed") then
                                                                                            jret <- this.state.platforms.maximumSpeed(layer)
                                                                                            jflow <- 1
                                                                                        if jflow = 0 then
                                                                                            if JString.startsWith(method_, "PlatformerObject::") then
                                                                                                let mutable setting : string = JString.replace(JString.substring(method_, (behaviorSeparator + 2)), "this.gdUtil.", "")
                                                                                                let jsw26 = setting
                                                                                                let mutable jfall26 = false
                                                                                                if jflow = 0 && (jfall26 || jsw26 = "Gravity") then
                                                                                                    jret <- this.state.platforms.gravity(layer)
                                                                                                    jflow <- 1
                                                                                                    jfall26 <- true
                                                                                                if jflow = 0 && (jfall26 || jsw26 = "MaxFallingSpeed") then
                                                                                                    jret <- this.state.platforms.maxFall(layer)
                                                                                                    jflow <- 1
                                                                                                    jfall26 <- true
                                                                                                if jflow = 0 && (jfall26 || jsw26 = "JumpSustainTime") then
                                                                                                    jret <- this.state.platforms.sustain(layer)
                                                                                                    jflow <- 1
                                                                                                    jfall26 <- true
                                                                                                if jflow = 0 && (jfall26 || jsw26 = "JumpSpeed") then
                                                                                                    jret <- this.state.platforms.jumpSpeed(layer)
                                                                                                    jflow <- 1
                                                                                                    jfall26 <- true
                                                                                                if jflow = 100026 then jflow <- 0
                                                                                            if jflow = 0 then
                                                                                                if JString.startsWith(method_, "PlatformerEvaluator::") then
                                                                                                    let mutable measurement : string = JString.replace(JString.substring(method_, (behaviorSeparator + 2)), "this.gdUtil.", "")
                                                                                                    let mutable jumpSeparator : int = GDInstructionOperands.operator(arg, ",")
                                                                                                    if JString.equals(measurement, "JumpPeakY") || JString.equals(measurement, "JumpPeakTime") then
                                                                                                        jret <- this.state.platforms.evaluateJump(layer, measurement, 0.0, this.number(arg))
                                                                                                        jflow <- 1
                                                                                                    if jflow = 0 then
                                                                                                        if (jumpSeparator >= 0) && ((JString.equals(measurement, "JumpY") || JString.equals(measurement, "JumpUpTime")) || JString.equals(measurement, "JumpDownTime")) then
                                                                                                            jret <- this.state.platforms.evaluateJump(layer, measurement, this.number(JString.substring(arg, 0, jumpSeparator)), this.number(JString.substring(arg, (jumpSeparator + 1))))
                                                                                                            jflow <- 1
                                                                                                if jflow = 0 then
                                                                                                    if JString.endsWith(method_, "::CurrentSpeed") || JString.endsWith(method_, "::this.gdUtil.CurrentSpeed") then
                                                                                                        jret <- this.state.platforms.horizontalSpeed(layer)
                                                                                                        jflow <- 1
                                                                                                    if jflow = 0 then
                                                                                                        if JString.startsWith(method_, "Physics2::") || JString.startsWith(method_, "Physics2Behavior::") then
                                                                                                            let mutable property : string = JString.replace(JString.substring(method_, (JString.indexOf(method_, "::") + 2)), "this.gdUtil.", "")
                                                                                                            if JString.equals(property, "TimeScale") then
                                                                                                                jret <- this.state.physics().timeScale()
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                if JString.contains(property, "Joint") && (not (JString.equals(property, "JointReactionForce"))) then
                                                                                                                    jret <- this.state.physics().jointValue(property, JR.d2i(float (this.number(arg))))
                                                                                                                    jflow <- 1
                                                                                                                if jflow = 0 then
                                                                                                                    if JString.equals(property, "Mass") then
                                                                                                                        jret <- this.state.physics().mass(layer)
                                                                                                                        jflow <- 1
                                                                                                                    if jflow = 0 then
                                                                                                                        if JString.equals(property, "MassCenterX") then
                                                                                                                            jret <- this.state.physics().massCenter(layer, true)
                                                                                                                            jflow <- 1
                                                                                                                        if jflow = 0 then
                                                                                                                            if JString.equals(property, "MassCenterY") then
                                                                                                                                jret <- this.state.physics().massCenter(layer, false)
                                                                                                                                jflow <- 1
                                                                                                                            if jflow = 0 then
                                                                                                                                if JString.equals(property, "LinearVelocityAngle") then
                                                                                                                                    if not (this.state.physics().ready()) then
                                                                                                                                        jret <- 0.0
                                                                                                                                        jflow <- 1
                                                                                                                                    if jflow = 0 then
                                                                                                                                        jret <- JMath.toDegrees(JMath.atan2(this.state.physics().velocity(layer, false), this.state.physics().velocity(layer, true)))
                                                                                                                                        jflow <- 1
                                                                                                                                if jflow = 0 then
                                                                                                                                    if JString.equals(property, "LinearVelocity") || JString.equals(property, "LinearVelocityLength") then
                                                                                                                                        if not (this.state.physics().ready()) then
                                                                                                                                            jret <- 0.0
                                                                                                                                            jflow <- 1
                                                                                                                                        if jflow = 0 then
                                                                                                                                            jret <- JMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false))
                                                                                                                                            jflow <- 1
                                                                                                                                    if jflow = 0 then
                                                                                                                                        if JString.equals(property, "LinearVelocityX") || JString.equals(property, "LinearVelocityY") then
                                                                                                                                            if this.state.physics().ready() then
                                                                                                                                                jret <- this.state.physics().velocity(layer, JString.endsWith(property, "X"))
                                                                                                                                                jflow <- 1
                                                                                                        if jflow = 0 then
                                                                                                            if JString.endsWith(method_, "::JointReactionForce") || JString.endsWith(method_, "::this.gdUtil.JointReactionForce") then
                                                                                                                jret <- this.state.physics().reactionForce(JR.d2i(float (this.number(arg))))
                                                                                                                jflow <- 1
                                                                                                            if jflow = 0 then
                                                                                                                if JString.startsWith(method_, "RectangleMovement::") then
                                                                                                                    jret <- layer.rectanglePath.value(JString.replace(JString.substring(method_, (JString.lastIndexOf(method_, int (':')) + 1)), "this.gdUtil.", ""))
                                                                                                                    jflow <- 1
                                                                                                                if jflow = 0 then
                                                                                                                    if JString.startsWith(method_, "SpeedPathMovement::") && JString.endsWith(method_, "MovementAngle") then
                                                                                                                        jret <- this.state.curves.angle(layer)
                                                                                                                        jflow <- 1
                                                                                                                    if jflow = 0 then
                                                                                                                        if JString.startsWith(method_, "SpeedPathMovement::") && JString.endsWith(method_, "Speed") then
                                                                                                                            jret <- this.state.curves.speed(layer)
                                                                                                                            jflow <- 1
                                                                                                                        if jflow = 0 then
                                                                                                                            if JString.equals("TopDownMovement::Angle", method_) || JString.equals("TopDownMovement::this.gdUtil.Angle", method_) then
                                                                                                                                jret <- this.state.topDown.angle(layer)
                                                                                                                                jflow <- 1
                                                                                                                            if jflow = 0 then
                                                                                                                                if JString.equals(method_, "Territory::Completion") || JString.equals(method_, "Territory::this.gdUtil.Completion") then
                                                                                                                                    jret <- float (layer.field.completion())
                                                                                                                                    jflow <- 1
                                                                                                                                if jflow = 0 then
                                                                                                                                    if JString.startsWith(method_, "MarchingSquaresBehavior::") then
                                                                                                                                        let mutable fieldMethod : string = GDInstructionOperands.term(JString.substring(method_, (JString.indexOf(method_, "::") + 2)))
                                                                                                                                        if JString.equals("CellWidth", fieldMethod) then
                                                                                                                                            jret <- layer.field.cellWidth()
                                                                                                                                            jflow <- 1
                                                                                                                                        if jflow = 0 then
                                                                                                                                            if JString.equals("CellHeight", fieldMethod) then
                                                                                                                                                jret <- layer.field.cellHeight()
                                                                                                                                                jflow <- 1
                                                                                                                                            if jflow = 0 then
                                                                                                                                                if JString.equals("ContourThreshold", fieldMethod) then
                                                                                                                                                    jret <- layer.field.threshold()
                                                                                                                                                    jflow <- 1
                                                                                                                                                if jflow = 0 then
                                                                                                                                                    if JString.equals("DimensionX", fieldMethod) then
                                                                                                                                                        jret <- float (layer.field.columns())
                                                                                                                                                        jflow <- 1
                                                                                                                                                    if jflow = 0 then
                                                                                                                                                        if JString.equals("DimensionY", fieldMethod) then
                                                                                                                                                            jret <- float (layer.field.rows())
                                                                                                                                                            jflow <- 1
                                                                                                                                                        if jflow = 0 then
                                                                                                                                                            if JString.equals("AreaLeft", fieldMethod) || JString.equals("AreaTop", fieldMethod) then
                                                                                                                                                                jret <- 0.0
                                                                                                                                                                jflow <- 1
                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                if JString.equals("AreaRight", fieldMethod) then
                                                                                                                                                                    jret <- float (layer.field.width())
                                                                                                                                                                    jflow <- 1
                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                    if JString.equals("AreaBottom", fieldMethod) then
                                                                                                                                                                        jret <- float (layer.field.height())
                                                                                                                                                                        jflow <- 1
                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                        if (JString.equals("NormalX", fieldMethod) || JString.equals("NormalY", fieldMethod)) || JString.equals("NormalZ", fieldMethod) then
                                                                                                                                                                            let mutable normalSeparator : int = GDInstructionOperands.operator(arg, ",")
                                                                                                                                                                            jret <- layer.field.normal(this.number(JString.substring(arg, 0, normalSeparator)), this.number(JString.substring(arg, (normalSeparator + 1))), ((int (JString.charAt(fieldMethod, 6))) - int ('X')))
                                                                                                                                                                            jflow <- 1
                                                                                                                                                                        if jflow = 0 then
                                                                                                                                                                            if JString.equals("FieldValue", fieldMethod) then
                                                                                                                                                                                let mutable pointComma : int = GDInstructionOperands.operator(arg, ",")
                                                                                                                                                                                jret <- layer.field.valueAt(this.number(JString.substring(arg, 0, pointComma)), this.number(JString.substring(arg, (pointComma + 1))))
                                                                                                                                                                                jflow <- 1
                                                                                                                                    if jflow = 0 then
                                                                                                                                        if (JString.contains(method_, "::") && (not (JString.startsWith(method_, "DraggableSliderControl::")))) && (not (JString.startsWith(method_, "Physics2::this.gdUtil.LinearVelocity"))) then
                                                                                                                                            jret <- this.behaviorValue(layer, function_, arg)
                                                                                                                                            jflow <- 1
                                                                                                                                        if jflow = 0 then
                                                                                                                                            if JString.equals(method_, "Charges") || JString.equals(method_, "this.gdUtil.Charges") then
                                                                                                                                                jret <- float (layer.abilities.charges(this.text(arg)))
                                                                                                                                                jflow <- 1
                                                                                                                                            if jflow = 0 then
                                                                                                                                                if JString.equals(method_, "ForceLength") then
                                                                                                                                                    jret <- this.state.eventForces.speed(layer)
                                                                                                                                                    jflow <- 1
                                                                                                                                                if jflow = 0 then
                                                                                                                                                    if JString.equals(method_, "ForceX") || JString.equals(method_, "ForceY") then
                                                                                                                                                        jret <- this.state.eventForces.component_(layer, JString.equals(method_, "ForceX"), this.state.frameIndex())
                                                                                                                                                        jflow <- 1
                                                                                                                                                    if jflow = 0 then
                                                                                                                                                        if JString.equals(method_, "ForceAngle") then
                                                                                                                                                            jret <- this.state.eventForces.angle(layer)
                                                                                                                                                            jflow <- 1
                                                                                                                                                        if jflow = 0 then
                                                                                                                                                            if JString.equals(method_, "ObjectTimerElapsedTime") then
                                                                                                                                                                jret <- this.state.readObjectTimer(layer, this.text(arg))
                                                                                                                                                                jflow <- 1
                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                if JString.equals(method_, "AngleToObject") then
                                                                                                                                                                    this.collect(JString.trim(arg), this.other)
                                                                                                                                                                    if this.other.isEmpty() then
                                                                                                                                                                        jret <- 0.0
                                                                                                                                                                        jflow <- 1
                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                        let mutable center : GDObject = this.sourceLayer(this.other).gdObject
                                                                                                                                                                        jret <- JMath.toDegrees(JMath.atan2(float (center.CenterY() - layer.gdObject.CenterY()), float (center.CenterX() - layer.gdObject.CenterX())))
                                                                                                                                                                        jflow <- 1
                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                    if JString.equals(method_, "AngleToPosition") then
                                                                                                                                                                        let mutable angleSeparatorForPoint : int = GDInstructionOperands.operator(arg, ",")
                                                                                                                                                                        jret <- JMath.toDegrees(JMath.atan2((this.number(JString.substring(arg, (angleSeparatorForPoint + 1))) - (float (layer.gdObject.CenterY()))), (this.number(JString.substring(arg, 0, angleSeparatorForPoint)) - (float (layer.gdObject.CenterX())))))
                                                                                                                                                                        jflow <- 1
                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                        if JString.equals(method_, "VariableChildCount") then
                                                                                                                                                                            jret <- float (this.variables.count(layer.gdObject, GDInstructionOperands.path(arg)))
                                                                                                                                                                            jflow <- 1
                                                                                                                                                                        if jflow = 0 then
                                                                                                                                                                            if JString.equals(method_, "Sprite") then
                                                                                                                                                                                jret <- float (layer.getIndexedAnimationInterface().getFrame())
                                                                                                                                                                                jflow <- 1
                                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                                if JString.equals(method_, "XOffset") then
                                                                                                                                                                                    jret <- layer.textureOffsetX
                                                                                                                                                                                    jflow <- 1
                                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                                    if JString.equals(method_, "YOffset") then
                                                                                                                                                                                        jret <- layer.textureOffsetY
                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                                        if JString.equals(method_, "ClaimedReward") then
                                                                                                                                                                                            jret <- this.numericVariable(layer.gdObject, "ClaimedAmount")
                                                                                                                                                                                            jflow <- 1
                                                                                                                                                                                        if jflow = 0 then
                                                                                                                                                                                            if JString.equals(method_, "ActiveSlot") then
                                                                                                                                                                                                jret <- this.numericVariable(layer.gdObject, "ActiveSlotNum")
                                                                                                                                                                                                jflow <- 1
                                                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                                                if JString.equals(method_, "Variable") then
                                                                                                                                                                                                    jret <- this.numericVariable(layer.gdObject, arg)
                                                                                                                                                                                                    jflow <- 1
                                                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                                                    if JString.equals("Physics2::this.gdUtil.LinearVelocityX", method_) then
                                                                                                                                                                                                        jret <- float (layer.isMovingX())
                                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                                                        if JString.equals("Physics2::this.gdUtil.LinearVelocityY", method_) then
                                                                                                                                                                                                            jret <- float (layer.isMovingY())
                                                                                                                                                                                                            jflow <- 1
                                                                                                                                                                                                        if jflow = 0 then
                                                                                                                                                                                                            if JString.equals("DistanceToPosition", method_) then
                                                                                                                                                                                                                let mutable distanceComma : int = GDInstructionOperands.operator(arg, ",")
                                                                                                                                                                                                                jret <- JMath.hypot((this.number(JString.substring(arg, 0, distanceComma)) - (float (layer.gdObject.CenterX()))), (this.number(JString.substring(arg, (distanceComma + 1))) - (float (layer.gdObject.CenterY()))))
                                                                                                                                                                                                                jflow <- 1
                                                                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                                                                if JString.equals("Distance", method_) then
                                                                                                                                                                                                                    this.collect(arg, this.other)
                                                                                                                                                                                                                    if this.other.isEmpty() then
                                                                                                                                                                                                                        jret <- 0.0
                                                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                                                                        let mutable target : GDObject = ((box (this.other.get(0)) :?> GDGameLayer)).gdObject
                                                                                                                                                                                                                        jret <- JMath.hypot(float (target.CenterX() - layer.gdObject.CenterX()), float (target.CenterY() - layer.gdObject.CenterY()))
                                                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                                                                    if JString.equals("ChosenLevel", method_) then
                                                                                                                                                                                                                        jret <- float (layer.selector.chosen)
                                                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                                                                        if JString.equals("ItemLevel", method_) then
                                                                                                                                                                                                                            jret <- float (layer.shop.level(this.text(arg)))
                                                                                                                                                                                                                            jflow <- 1
                                                                                                                                                                                                                        if jflow = 0 then
                                                                                                                                                                                                                            if JString.equals("Money", method_) then
                                                                                                                                                                                                                                jret <- float (layer.shop.money(this.text(arg)))
                                                                                                                                                                                                                                jflow <- 1
                                                                                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                                                                                if JString.equals("Scale::Value", method_) || JString.equals("Scale::this.gdUtil.Value", method_) then
                                                                                                                                                                                                                                    jret <- float (layer.gdObject.scaleX)
                                                                                                                                                                                                                                    jflow <- 1
                                                                                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                                                                                    if JString.equals("Value", method_) || JString.equals("this.gdUtil.Value", method_) then
                                                                                                                                                                                                                                        jret <- this.state.panelControls.get(layer)
                                                                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                                                                                        if JString.equals("DraggableSliderControl::this.gdUtil.Value", method_) || JString.equals("DraggableSliderControl::Value", method_) then
                                                                                                                                                                                                                                            jret <- ((box (this.state.sliderValues.getOrDefault(layer, Double.valueOf(0.0))) :?> Double)).doubleValue()
                                                                                                                                                                                                                                            jflow <- 1
                                                                                                                                                                                                                                        if jflow = 0 then
                                                                                                                                                                                                                                            if ((JString.equals("PointX", method_) || JString.equals("PointY", method_)) && this.state.hasPhysics()) && this.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg))) then
                                                                                                                                                                                                                                                jret <- this.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), JString.equals("PointX", method_))
                                                                                                                                                                                                                                                jflow <- 1
                                                                                                                                                                                                                                            if jflow = 0 then
                                                                                                                                                                                                                                                if JString.equals("PointX", method_) || JString.equals("PointY", method_) then
                                                                                                                                                                                                                                                    let mutable horizontal : bool = JString.equals("PointX", method_)
                                                                                                                                                                                                                                                    let mutable point : string = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))
                                                                                                                                                                                                                                                    if this.state.hasOffsetOrigin(layer.gdObject, point) && (not (this.state.platforms.usesLayerBounds(layer))) then
                                                                                                                                                                                                                                                        jret <- float (this.state.spriteWorldPoint(layer.gdObject, point, horizontal))
                                                                                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                                                                                    if jflow = 0 then
                                                                                                                                                                                                                                                        let mutable coordinate : int = this.state.pointOffset(layer, point, (if horizontal then 0 else 1), (if horizontal then this.pointOffsetX else this.pointOffsetY))
                                                                                                                                                                                                                                                        let mutable scale : float32 = (if horizontal then layer.gdObject.scaleX else layer.gdObject.scaleY)
                                                                                                                                                                                                                                                        let mutable offset : int = JMath.round((JMath.abs(scale) * (float32 (coordinate))))
                                                                                                                                                                                                                                                        let mutable dimension : int = (if horizontal then layer.gdObject.width else layer.gdObject.height)
                                                                                                                                                                                                                                                        jret <- float (((if horizontal then layer.getXP() else layer.getYP())) + ((if scale < (0.0f) then dimension - offset else offset)))
                                                                                                                                                                                                                                                        jflow <- 1
                                                                                                                                                                                                                                                if jflow = 0 then
                                                                                                                                                                                                                                                    jret <- this.expressionProperty(layer.gdObject, method_)
                                                                                                                                                                                                                                                    jflow <- 1
                                            jfall21 <- true
                                        if jflow = 100021 then jflow <- 0
                                        if jflow = 0 then
                                            raise ((new JIllegalArgumentException((JR.nn("Unsupported numeric expression ") + JR.nn(expression)))))
                            if jflow = 0 then
                                if this.arguments.containsKey(expression) then
                                    jret <- Double.parseDouble(this.arguments.get(expression).ToString())
                                    jflow <- 1
                                if jflow = 0 then
                                    if this.state.eventNumbers.containsKey(expression) then
                                        jret <- ((box (this.state.eventNumbers.get(expression)) :?> Double)).doubleValue()
                                        jflow <- 1
                                    if jflow = 0 then
                                        let mutable arrayStart : int = JString.indexOf(expression, int ('['))
                                        let mutable arrayEnd : int = JString.indexOf(expression, "].", (arrayStart + 1))
                                        if ((arrayStart > 0) && (arrayEnd > arrayStart)) && (not (this.state.structureStrings.isEmpty())) then
                                            let mutable arrayName : string = GDInstructionOperands.path(JString.substring(expression, 0, arrayStart))
                                            let mutable item : int = JR.d2i(float (this.number(JString.substring(expression, (arrayStart + 1), arrayEnd))))
                                            let mutable key : string = JR.nn(JR.nn(JR.nn(arrayName) + JR.str('[')) + JR.str(item)) + JR.nn(JString.substring(expression, arrayEnd))
                                            if this.state.structureStrings.containsKey(key) then
                                                let mutable valueText : string = (box (this.state.structureStrings.get(key)) :?> string)
                                                jret <- (if JString.isEmpty(valueText) then 0.0 else Double.parseDouble(valueText))
                                                jflow <- 1
                                        if jflow = 0 then
                                            let mutable dot : int = JString.indexOf(expression, int ('.'))
                                            if (dot > 0) && (not (JString.startsWith(expression, "this."))) then
                                                this.collect(JString.substring(expression, 0, dot), this.other)
                                                if not (this.other.isEmpty()) then
                                                    let mutable owner : GDObject = this.sourceLayer(this.other).gdObject
                                                    let mutable path : string = JString.substring(expression, (dot + 1))
                                                    let mutable bracket : int = JString.indexOf(path, int ('['))
                                                    if (bracket > 0) && JString.endsWith(path, "]") then
                                                        let mutable fieldName : string = JString.substring(path, 0, bracket)
                                                        if not (this.variables.has(owner, fieldName)) then
                                                            jret <- 0.0
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            let mutable array_ : obj = this.variables.get(owner, fieldName)
                                                            let mutable index : int = JR.d2i(float (this.number(JString.substring(path, (bracket + 1), (JString.length(path) - 1)))))
                                                            if ((not (JClass.isArray(JR.getClass(array_)))) || (index < 0)) || (index >= JArray.getLength(array_)) then
                                                                jret <- 0.0
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                jret <- Double.parseDouble(JArray.get(array_, index).ToString())
                                                                jflow <- 1
                                                    if jflow = 0 then
                                                        jret <- this.numericVariable(owner, path)
                                                        jflow <- 1
                                            if jflow = 0 then
                                                let mutable bracketStart : int = JString.indexOf(expression, int ('['))
                                                if (bracketStart > 0) && JString.endsWith(expression, "]") then
                                                    let mutable container : string = JString.substring(expression, 0, bracketStart)
                                                    let mutable parent : obj = this.scope(container)
                                                    let mutable field : string = GDInstructionOperands.path(container)
                                                    if not (this.variables.has(parent, field)) then
                                                        jret <- 0.0
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        let mutable values : obj = this.variables.get(parent, field)
                                                        if (not (JClass.isArray(JR.getClass(values)))) && JString.contains(JString.substring(expression, bracketStart), ".") then
                                                            jret <- this.numericVariable(parent, this.structurePath(expression))
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            let mutable nested : int = JString.indexOf(expression, "][", (bracketStart + 1))
                                                            if (nested > 0) && ((box (values) :? string[][])) then
                                                                let mutable row : int = JR.d2i(float (this.number(JString.substring(expression, (bracketStart + 1), nested))))
                                                                let mutable col : int = JR.d2i(float (this.number(JString.substring(expression, (nested + 2), (JString.length(expression) - 1)))))
                                                                let mutable rows : string[][] = (box (values) :?> string[][])
                                                                if (((row < 0) || (row >= rows.Length)) || (col < 0)) || (col >= rows.[row].Length) then
                                                                    jret <- 0.0
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    jret <- Double.parseDouble(rows.[row].[col])
                                                                    jflow <- 1
                                                            if jflow = 0 then
                                                                let mutable index : int = JR.d2i(float (this.number(JString.substring(expression, (bracketStart + 1), (JString.length(expression) - 1)))))
                                                                if ((not (JClass.isArray(JR.getClass(values)))) || (index < 0)) || (index >= JArray.getLength(values)) then
                                                                    jret <- 0.0
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    let mutable entry : obj = JArray.get(values, index)
                                                                    if (JR.same(entry, null)) then
                                                                        jret <- 0.0
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        if (box (entry) :? Number) then
                                                                            jret <- ((box (entry) :?> Number)).doubleValue()
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            jret <- Double.parseDouble(entry.ToString())
                                                                            jflow <- 1
                                                if jflow = 0 then
                                                    jret <- this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression))
                                                    jflow <- 1
        jret


[<AllowNullLiteral>]
type PositionFilter =
    [<DefaultValue(false)>] val mutable target : string
    [<DefaultValue(false)>] val mutable horizontal : bool
    [<DefaultValue(false)>] val mutable op : string
    [<DefaultValue(false)>] val mutable threshold : string
    [<DefaultValue(false)>] val mutable inverted : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not PositionFilter.jclinitDone then
            PositionFilter.jclinitDone <- true
            PositionFilter.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (target: string, horizontal: bool, op: string, threshold: string, inverted: bool) as this =
        {  }
        then
            this.jctor1(target, horizontal, op, threshold, inverted)
    member this.jctor1(target: string, horizontal: bool, op: string, threshold: string, inverted: bool) : unit =
        this.target <- target
        this.horizontal <- horizontal
        this.op <- op
        this.threshold <- threshold
        this.inverted <- inverted
        ()



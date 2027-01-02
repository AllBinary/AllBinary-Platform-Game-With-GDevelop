namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPositionTweens =
    [<DefaultValue(false)>] val mutable lockObject : obj
    [<DefaultValue(false)>] val mutable active : ArrayList
    [<DefaultValue(false)>] val mutable sceneTransitions : ArrayList
    [<DefaultValue(false)>] val mutable cameraTransitions : ArrayList
    [<DefaultValue(false)>] val mutable completed : WeakHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPositionTweens.jclinitDone then
            GDPositionTweens.jclinitDone <- true
            GDPositionTweens.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDPositionTweens()
    member this.jfields_GDPositionTweens() : unit =
        this.lockObject <- (new obj())
        this.active <- (new ArrayList())
        this.sceneTransitions <- (new ArrayList())
        this.cameraTransitions <- (new ArrayList())
        this.completed <- (new WeakHashMap())
        ()
    
    static member eased(t: float, easing: string) : float =
        let mutable progress : float = 0.0
        if JString.equals("swingFrom", easing) || JString.equals("easeInBack", easing) then
            progress <- (t * t) * ((2.70158 * t) - 1.70158)
        elif JString.equals("swingTo", easing) || JString.equals("easeOutBack", easing) then
            let mutable u : float = t - (1.0)
            progress <- ((u * u) * ((2.70158 * u) + 1.70158)) + (1.0)
        elif JString.equals("bouncePast", easing) then
            let mutable center : float = (if t < ((1.0) / 2.75) then 0.0 else (if t < ((2.0) / 2.75) then 1.5 else (if t < (2.5 / 2.75) then 2.25 else 2.625)))
            let mutable distance : float = (2.75 * t) - center
            progress <- (if center = (0.0) then distance * distance else ((if center = 1.5 then 1.25 else (if center = 2.25 then 1.0625 else 1.015625))) - (distance * distance))
        elif JString.equals("easeOutQuad", easing) then
            progress <- t * ((2.0) - t)
        elif JString.equals("easeInOutQuad", easing) then
            progress <- (if t < 0.5 then ((2.0) * t) * t else (1.0) - (((2.0) * ((1.0) - t)) * ((1.0) - t)))
        elif JString.equals("easeInOutCubic", easing) then
            progress <- (if t < 0.5 then (((4.0) * t) * t) * t else (1.0) - ((((4.0) * ((1.0) - t)) * ((1.0) - t)) * ((1.0) - t)))
        elif JString.equals("easeInOutSine", easing) then
            progress <- ((1.0) - JMath.cos((t * JMath.PI))) / (2.0)
        elif JString.equals("easeOutSine", easing) then
            progress <- JMath.sin(((t * JMath.PI) / (2.0)))
        elif JString.equals("easeOutExpo", easing) then
            progress <- (if t >= (1.0) then 1.0 else (1.0) - JMath.pow(2.0, ((float (-10)) * t)))
        elif JString.equals("easeOutCubic", easing) then
            let mutable inverse : float = (1.0) - t
            progress <- (1.0) - ((inverse * inverse) * inverse)
        elif JString.equals("easeInCirc", easing) then
            progress <- (1.0) - JMath.sqrt(JMath.max(0.0, ((1.0) - (t * t))))
        elif JString.equals("easeInCubic", easing) then
            progress <- (t * t) * t
        else
            progress <- t
        progress
    
    member this.startCamera(state: GDInstructionState, name: string, layer: string, x: float, y: float, easing: string, duration: int64) : unit =
        lock (this.lockObject) (fun () ->
            let mutable i : int = this.cameraTransitions.size() - 1
            while i >= 0 do
                let mutable prior : CameraTransition = (box (this.cameraTransitions.get(i)) :?> CameraTransition)
                if JString.equals(prior.name, name) || JString.equals(prior.layer, layer) then
                    ignore (this.cameraTransitions.remove(i))
                i <- i - 1
            let mutable camera : CameraTransition = (new CameraTransition(state, name, layer, x, y, easing, duration))
            if not (camera.update(camera.start)) then
                ignore (this.cameraTransitions.add(camera)))
    
    member this.startSceneVariable(scene: GDSceneGlobals, variables: GDInstructionVariables, name: string, path: string, target: float, easing: string, start: int64, duration: int64) : unit =
        lock (this.lockObject) (fun () ->
            let mutable index : int = this.sceneTransitions.size() - 1
            while index >= 0 do
                if JString.equals(((box (this.sceneTransitions.get(index)) :?> SceneTransition)).name, name) then
                    ignore (this.sceneTransitions.remove(index))
                index <- index - 1
            let mutable transition : SceneTransition = (new SceneTransition(scene, variables, name, path, target, easing, start, duration))
            if not (transition.update(start)) then
                ignore (this.sceneTransitions.add(transition)))
    
    member this.startVariable(layer: GDGameLayer, name: string, path: string, variables: GDInstructionVariables, target: float, easing: string, start: int64, duration: int64, destroy: bool) : unit =
        this.schedule((new VariableTransition(layer, name, path, variables, target, easing, start, duration, destroy)))
        ()
    
    member this.stop(layer: GDGameLayer, name: string, finish: bool) : unit =
        lock (this.lockObject) (fun () ->
            let mutable index : int = this.active.size() - 1
            while index >= 0 do
                let mutable item : Transition = (box (this.active.get(index)) :?> Transition)
                if ((JR.same(item.layer, layer))) && JString.equals(item.name, name) then
                    ignore (this.active.remove(index))
                    if finish && item.update((item.start + item.duration)) then
                        this.complete(item)
                index <- index - 1)
    
    member this.clear() : unit =
        lock (this.lockObject) (fun () ->
            ignore (this.active.clear())
            ignore (this.sceneTransitions.clear())
            ignore (this.cameraTransitions.clear())
            this.completed.clear())
    
    member this.finished(layer: GDGameLayer, name: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        lock (this.lockObject) (fun () ->
            jret <- this.completed.containsKey(layer.gdObject) && ((box (this.completed.get(layer.gdObject)) :?> HashSet)).contains(name)
            jflow <- 1)
        jret
    
    member this.complete(transition: Transition) : unit =
        let mutable jflow = 0
        if (not (JR.same(transition.layer.gdObject, transition.owner))) || transition.layer.isDestroyed() then
            ignore (this.completed.remove(transition.owner))
            jflow <- 1
        if jflow = 0 then
            if not (this.completed.containsKey(transition.layer.gdObject)) then
                ignore (this.completed.put(transition.layer.gdObject, (new HashSet())))
            ignore (((box (this.completed.get(transition.layer.gdObject)) :?> HashSet)).add(transition.name))
        ()
    
    member this.progress(layer: GDGameLayer, name: string, now: int64) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        lock (this.lockObject) (fun () ->
            let jarr4 = JR.toArray(this.active)
            let mutable ji4 = 0
            while jflow = 0 && (ji4 < jarr4.Length) do
                let mutable item : Transition = (box (jarr4.[ji4]) :?> Transition)
                ji4 <- ji4 + 1
                if (((JR.same(item.layer, layer))) && ((JR.same(item.owner, layer.gdObject)))) && JString.equals(item.name, name) then
                    jret <- item.progress(now)
                    jflow <- 1
                if jflow = 200004 then jflow <- 0
            if jflow = 100004 then jflow <- 0
            if jflow = 0 then
                jret <- (if this.finished(layer, name) then 1.0 else 0.0)
                jflow <- 1)
        jret
    
    member this.playing(layer: GDGameLayer, name: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        lock (this.lockObject) (fun () ->
            let jarr5 = JR.toArray(this.active)
            let mutable ji5 = 0
            while jflow = 0 && (ji5 < jarr5.Length) do
                let mutable item : Transition = (box (jarr5.[ji5]) :?> Transition)
                ji5 <- ji5 + 1
                if (((JR.same(item.layer, layer))) && ((JR.same(item.owner, layer.gdObject)))) && JString.equals(item.name, name) then
                    jret <- true
                    jflow <- 1
                if jflow = 200005 then jflow <- 0
            if jflow = 100005 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1)
        jret
    
    member this.start(layer: GDGameLayer, name: string, horizontal: bool, target: float, easing: string, now: int64, duration: int64, destroy: bool) : unit =
        this.schedule((new Transition(layer, name, horizontal, target, easing, now, duration, destroy)))
        ()
    
    member this.startSize(layer: GDGameLayer, name: string, width: bool, target: float, easing: string, now: int64, duration: int64, destroy: bool) : unit =
        let mutable item : Transition = (new Transition(layer, name, width, target, easing, now, duration, destroy))
        item.resizing <- true
        item.initialSize <- (if width then layer.gdObject.width else layer.gdObject.height)
        item.distance <- target - (float (item.initialSize))
        this.schedule(item)
        ()
    
    member this.startOpacity(layer: GDGameLayer, name: string, target: float, easing: string, now: int64, duration: int64, destroy: bool) : unit =
        let mutable transition : Transition = (new Transition(layer, name, true, float (layer.getXP()), easing, now, duration, destroy))
        transition.alpha <- true
        transition.initialOpacity <- layer.gdObject.opacity
        transition.distance <- JMath.max(0.0, JMath.min(255.0, target)) - (float (transition.initialOpacity))
        this.schedule(transition)
        ()
    
    member this.startScale(layer: GDGameLayer, name: string, x: float, y: float, easing: string, now: int64, duration: int64, destroy: bool) : unit =
        let mutable transition : Transition = (new Transition(layer, name, true, float (layer.getXP()), easing, now, duration, destroy))
        transition.scaling <- true
        transition.initialScaleX <- layer.gdObject.scaleX
        transition.initialScaleY <- layer.gdObject.scaleY
        transition.distance <- x - (float (transition.initialScaleX))
        transition.otherDistance <- y - (float (transition.initialScaleY))
        layer.setScalable()
        this.schedule(transition)
        ()
    
    member this.startAngle(layer: GDGameLayer, name: string, target: float, easing: string, now: int64, duration: int64, destroy: bool) : unit =
        let mutable transition : Transition = (new Transition(layer, name, true, float (layer.getXP()), easing, now, duration, destroy))
        transition.angular <- true
        transition.initialAngle <- int (layer.gdObject.Angle())
        transition.distance <- target - (float (transition.initialAngle))
        this.schedule(transition)
        ()
    
    member this.startPosition(layer: GDGameLayer, name: string, x: float, y: float, easing: string, now: int64, duration: int64, destroy: bool) : unit =
        let mutable transition : Transition = (new Transition(layer, name, true, x, easing, now, duration, destroy))
        transition.otherDistance <- y - (float (layer.getYP()))
        this.schedule(transition)
        ()
    
    member this.schedule(next: Transition) : unit =
        lock (this.lockObject) (fun () ->
            let mutable index : int = this.active.size() - 1
            while index >= 0 do
                let mutable item : Transition = (box (this.active.get(index)) :?> Transition)
                if ((JR.same(item.layer, next.layer))) && JString.equals(item.name, next.name) then
                    ignore (this.active.remove(index))
                index <- index - 1
            if this.completed.containsKey(next.layer.gdObject) then
                ignore (((box (this.completed.get(next.layer.gdObject)) :?> HashSet)).remove(next.name))
            if next.update(next.start) then
                this.complete(next)
            else
                ignore (this.active.add(next)))
    
    member this.update(now: int64) : unit =
        lock (this.lockObject) (fun () ->
            let mutable index : int = this.cameraTransitions.size() - 1
            while index >= 0 do
                if ((box (this.cameraTransitions.get(index)) :?> CameraTransition)).update(now) then
                    ignore (this.cameraTransitions.remove(index))
                index <- index - 1
            let mutable index : int = this.sceneTransitions.size() - 1
            while index >= 0 do
                if ((box (this.sceneTransitions.get(index)) :?> SceneTransition)).update(now) then
                    ignore (this.sceneTransitions.remove(index))
                index <- index - 1
            let mutable index : int = this.active.size() - 1
            while index >= 0 do
                let mutable transition : Transition = (box (this.active.get(index)) :?> Transition)
                if transition.update(now) then
                    ignore (this.active.remove(index))
                    this.complete(transition)
                index <- index - 1)


[<AllowNullLiteral>]
type CameraTransition =
    [<DefaultValue(false)>] val mutable state : GDInstructionState
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable layer : string
    [<DefaultValue(false)>] val mutable easing : string
    [<DefaultValue(false)>] val mutable fromX : int
    [<DefaultValue(false)>] val mutable fromY : int
    [<DefaultValue(false)>] val mutable toX : float
    [<DefaultValue(false)>] val mutable toY : float
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable duration : int64
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not CameraTransition.jclinitDone then
            CameraTransition.jclinitDone <- true
            CameraTransition.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (state: GDInstructionState, name: string, layer: string, x: float, y: float, easing: string, duration: int64) as this =
        {  }
        then
            this.jctor1(state, name, layer, x, y, easing, duration)
    member this.jctor1(state: GDInstructionState, name: string, layer: string, x: float, y: float, easing: string, duration: int64) : unit =
        this.state <- state
        this.name <- name
        this.layer <- layer
        this.easing <- easing
        this.fromX <- state.cameraLeft(layer)
        this.fromY <- state.cameraTop(layer)
        this.toX <- x
        this.toY <- y
        this.start <- state.sceneTime()
        this.duration <- duration
        ()
    
    member this.update(now: int64) : bool =
        let mutable t : float = (if this.duration <= (0L) then 1.0 else JMath.max(0.0, JMath.min(1.0, ((float ((now - this.start))) / float (this.duration)))))
        let mutable progress : float = (if t >= (1.0) then 1.0 else GDPositionTweens.eased(t, this.easing))
        this.state.centerWorldView(this.layer, int (JMath.round(((float (this.fromX)) + ((this.toX - (float (this.fromX))) * progress)))), int (JMath.round(((float (this.fromY)) + ((this.toY - (float (this.fromY))) * progress)))))
        t >= (1.0)


[<AllowNullLiteral>]
type SceneTransition =
    [<DefaultValue(false)>] val mutable scene : GDSceneGlobals
    [<DefaultValue(false)>] val mutable variables : GDInstructionVariables
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable path : string
    [<DefaultValue(false)>] val mutable easing : string
    [<DefaultValue(false)>] val mutable initial : float
    [<DefaultValue(false)>] val mutable target : float
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable duration : int64
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not SceneTransition.jclinitDone then
            SceneTransition.jclinitDone <- true
            SceneTransition.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (scene: GDSceneGlobals, variables: GDInstructionVariables, name: string, path: string, target: float, easing: string, start: int64, duration: int64) as this =
        {  }
        then
            this.jctor1(scene, variables, name, path, target, easing, start, duration)
    member this.jctor1(scene: GDSceneGlobals, variables: GDInstructionVariables, name: string, path: string, target: float, easing: string, start: int64, duration: int64) : unit =
        this.scene <- scene
        this.variables <- variables
        this.name <- name
        this.path <- path
        this.target <- target
        this.easing <- easing
        this.start <- start
        this.duration <- duration
        let mutable value : obj = variables.get(scene, path)
        this.initial <- (if (box (value) :? Number) then ((box (value) :?> Number)).doubleValue() else 0.0)
        ()
    
    member this.update(now: int64) : bool =
        let mutable t : float = (if this.duration <= (0L) then 1.0 else JMath.min(1.0, JMath.max(0.0, ((float ((now - this.start))) / float (this.duration)))))
        let mutable value : float = (if t >= (1.0) then this.target else this.initial + ((this.target - this.initial) * GDPositionTweens.eased(t, this.easing)))
        this.variables.set(this.scene, this.path, Double.valueOf(value))
        t >= (1.0)


[<AllowNullLiteral>]
type Transition =
    [<DefaultValue(false)>] val mutable layer : GDGameLayer
    [<DefaultValue(false)>] val mutable owner : GDObject
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable horizontal : bool
    [<DefaultValue(false)>] val mutable distance : float
    [<DefaultValue(false)>] val mutable angular : bool
    [<DefaultValue(false)>] val mutable resizing : bool
    [<DefaultValue(false)>] val mutable scaling : bool
    [<DefaultValue(false)>] val mutable initialScaleX : float32
    [<DefaultValue(false)>] val mutable initialScaleY : float32
    [<DefaultValue(false)>] val mutable initialSize : int
    [<DefaultValue(false)>] val mutable alpha : bool
    [<DefaultValue(false)>] val mutable initialOpacity : float32
    [<DefaultValue(false)>] val mutable initialAngle : int
    [<DefaultValue(false)>] val mutable easing : string
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable duration : int64
    [<DefaultValue(false)>] val mutable destroy : bool
    [<DefaultValue(false)>] val mutable advanced : int
    [<DefaultValue(false)>] val mutable otherDistance : float
    [<DefaultValue(false)>] val mutable otherAdvanced : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Transition.jclinitDone then
            Transition.jclinitDone <- true
            Transition.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layer: GDGameLayer, name: string, horizontal: bool, target: float, easing: string, start: int64, duration: int64, destroy: bool) as this =
        {  }
        then
            this.jctor1(layer, name, horizontal, target, easing, start, duration, destroy)
    member this.jctor1(layer: GDGameLayer, name: string, horizontal: bool, target: float, easing: string, start: int64, duration: int64, destroy: bool) : unit =
        this.layer <- layer
        this.owner <- layer.gdObject
        this.name <- name
        this.horizontal <- horizontal
        this.distance <- target - (float (((if horizontal then layer.getXP() else layer.getYP()))))
        this.easing <- easing
        this.start <- start
        this.duration <- duration
        this.destroy <- destroy
        ()
    
    abstract progress : now: int64 -> float
    default this.progress(now: int64) : float =
        (if this.duration <= (0L) then 1.0 else JMath.max(0.0, JMath.min(1.0, ((float ((now - this.start))) / float (this.duration)))))
    
    abstract update : now: int64 -> bool
    default this.update(now: int64) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (not (JR.same(this.layer.gdObject, this.owner))) || this.layer.isDestroyed() then
            jret <- true
            jflow <- 1
        if jflow = 0 then
            let mutable t : float = this.progress(now)
            this.apply(GDPositionTweens.eased(t, this.easing))
            if (t >= (1.0)) && this.destroy then
                this.layer.setDestroyed(true)
            jret <- t >= (1.0)
            jflow <- 1
        jret
    
    abstract apply : progress: float -> unit
    default this.apply(progress: float) : unit =
        let mutable amount : int = int (JMath.round((this.distance * progress)))
        let mutable delta : int = amount - this.advanced
        this.advanced <- amount
        let mutable otherAmount : int = int (JMath.round((this.otherDistance * progress)))
        let mutable otherDelta : int = otherAmount - this.otherAdvanced
        this.otherAdvanced <- otherAmount
        if this.scaling then
            this.owner.scaleX <- float32 (((float (this.initialScaleX)) + (this.distance * progress)))
            this.owner.scaleY <- float32 (((float (this.initialScaleY)) + (this.otherDistance * progress)))
            this.layer.updateGDObject(0L)
        elif this.resizing then
            let mutable dimension : int = JMath.max(0, (this.initialSize + amount))
            this.layer.gdObject.updateSize((if this.horizontal then dimension else this.layer.gdObject.width), (if this.horizontal then this.layer.gdObject.height else dimension))
            this.layer.updateSize()
        elif this.alpha then
            this.layer.gdObject.opacity <- float32 (((float (this.initialOpacity)) + (this.distance * progress)))
            this.layer.updateGDObject(0L)
        elif this.angular then
            if delta <> 0 then
                this.layer.gdObject.setAngle(int16 ((this.initialAngle + amount)), this.layer)
        elif (delta <> 0) || (otherDelta <> 0) then
            this.layer.setPosition((this.layer.getXP() + ((if this.horizontal then delta else otherDelta))), (this.layer.getYP() + ((if this.horizontal then otherDelta else delta))), this.layer.getZP())
            this.layer.updateGDObject(0L)


[<AllowNullLiteral>]
type VariableTransition =
    inherit Transition
    [<DefaultValue(false)>] val mutable variables : GDInstructionVariables
    [<DefaultValue(false)>] val mutable path : string
    [<DefaultValue(false)>] val mutable initial : float
    [<DefaultValue(false)>] val mutable target : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not VariableTransition.jclinitDone then
            VariableTransition.jclinitDone <- true
            VariableTransition.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layer: GDGameLayer, name: string, path: string, variables: GDInstructionVariables, target: float, easing: string, start: int64, duration: int64, destroy: bool) as this =
        { inherit Transition(layer, name, true, float (layer.getXP()), easing, start, duration, destroy) }
        then
            this.jctor1(layer, name, path, variables, target, easing, start, duration, destroy)
    member this.jctor1(layer: GDGameLayer, name: string, path: string, variables: GDInstructionVariables, target: float, easing: string, start: int64, duration: int64, destroy: bool) : unit =
        ()
        this.variables <- variables
        this.path <- path
        this.target <- target
        let mutable value : obj = variables.get(this.owner, path)
        this.initial <- (if (box (value) :? Number) then ((box (value) :?> Number)).doubleValue() else 0.0)
        ()
    
    override this.apply(progress: float) : unit =
        this.variables.set(this.owner, this.path, Double.valueOf((if progress = 1.0 then this.target else this.initial + ((this.target - this.initial) * progress))))
        ()



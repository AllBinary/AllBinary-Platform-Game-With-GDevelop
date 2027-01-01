namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDShadowClones =
    [<DefaultValue(false)>] val mutable owner : GDGameLayer
    [<DefaultValue(false)>] val mutable clones : ArrayList
    [<DefaultValue(false)>] val mutable history : ArrayList
    [<DefaultValue(false)>] val mutable head : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDShadowClones.jclinitDone then
            GDShadowClones.jclinitDone <- true
            GDShadowClones.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDShadowClones() : unit =
        this.clones <- (new ArrayList())
        this.history <- (new ArrayList())
        ()
    
    new (owner: GDGameLayer) as this =
        {  }
        then
            this.jfields_GDShadowClones()
            this.jctor1(owner)
    member this.jctor1(owner: GDGameLayer) : unit =
        this.owner <- owner
        ()
    
    member this.trim(count: int) : unit =
        while this.clones.size() > count do
            let mutable clone : GDGameLayer = (box (this.clones.remove((this.clones.size() - 1))) :?> GDGameLayer)
            ignore (this.owner.linkedGDGameLayerList.remove(clone))
            ignore (clone.linkedGDGameLayerList.remove(this.owner))
            if not (clone.isDestroyed()) then
                clone.setDestroyed(true)
    
    member this.expired() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.owner.isDestroyed()) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.trim(0)
            jret <- true
            jflow <- 1
        jret
    
    static member scale(value: float32, end_: float, ratio: float, copyScale: bool, copyFlip: bool) : float32 =
        let mutable magnitude : float = (if end_ <> float (1.0) then (float (float (JMath.abs(value))) * (float (1.0) - ratio)) + (end_ * ratio) else (if copyScale then JMath.abs(value) else float32 (1)))
        float32 (((if copyFlip && (value < float32 (0.0f)) then -(magnitude) else magnitude)))
    
    member this.animate(state: GDInstructionState, factory: GDExtensionObjectList, count: int, gap: int, start: float, end_: float, targetScale: float, scaleX: bool, scaleY: bool, angle: bool, animation: bool, frame: bool, horizontal: bool, vertical: bool) : unit =
        if ((count < 0) || (gap < 0)) || ((int64 (count) * int64 (int64 (JMath.max(gap, 1)))) >= int64 (int64 (Integer.MAX_VALUE))) then
            raise ((new JIllegalArgumentException("Invalid shadow history size")))
        let mutable source : GDObject = this.owner.gdObject
        let mutable size : int = (count * gap) + 1
        if this.history.size() <> size then
            ignore (this.history.clear())
            this.head <- 0
            let mutable i : int = 0
            while i < size do
                let mutable initial : Pose = (new Pose())
                initial.read(this.owner)
                ignore (this.history.add(initial))
                i <- i + 1
        this.history.get(this.head).read(this.owner)
        this.trim(count)
        let mutable lastOpacity : float = JMath.max(end_, ((start - end_) / float (float ((count + 1)))))
        let mutable lastScale : float = JMath.max(targetScale, (1.0 / float (float ((count + 1)))))
        let mutable i : int = 0
        while i < count do
            let mutable pose : Pose = (box (this.history.get((JR.irem(((this.head + size) - ((i + 1) * gap)), size)))) :?> Pose)
            if (this.clones.size() = i) || this.clones.get(i).isDestroyed() then
                let mutable next : GDGameLayer = factory.create(state, pose.x, pose.y, source.gdLayerName)
                if this.clones.size() = i then
                    ignore (this.clones.add(next))
                else
                    ignore (this.owner.linkedGDGameLayerList.remove(this.clones.set(i, next)))
                ignore (this.owner.linkedGDGameLayerList.add(next))
                ignore (next.linkedGDGameLayerList.add(this.owner))
                next.gdObject.zOrder <- source.zOrder - 1
                next.moveDXYZ(0, 0, (next.gdObject.zOrder - next.getZP()))
                state.updateDepth(next)
            let mutable clone : GDGameLayer = (box (this.clones.get(i)) :?> GDGameLayer)
            let mutable anyType : GDObject = clone.gdObject
            let mutable ratio : float = (float (float (i)) + 1.0) / float (float (count))
            clone.setPosition(pose.x, pose.y, anyType.zOrder)
            anyType.opacity <- float32 ((float (float (source.opacity)) * ((start * (float (1.0) - ratio)) + (lastOpacity * ratio))))
            anyType.scaleX <- GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal)
            anyType.scaleY <- GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical)
            if angle then
                anyType.setAngle(pose.angle_jfield, clone)
            if animation && anyType.setAnimationByIndex(pose.animation) then
                clone.resetAnimation()
            if frame then
                clone.pauseAnimation()
                clone.changeFrame(pose.frame)
            clone.updateGDObject(0L)
            i <- i + 1
        this.head <- JR.irem((this.head + 1), size)


[<AllowNullLiteral>]
type Pose =
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] val mutable angle_jfield : int16
    [<DefaultValue(false)>] val mutable scaleX : float32
    [<DefaultValue(false)>] val mutable scaleY : float32
    [<DefaultValue(false)>] val mutable animation : int
    [<DefaultValue(false)>] val mutable frame : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Pose.jclinitDone then
            Pose.jclinitDone <- true
            Pose.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    member this.read(owner: GDGameLayer) : unit =
        let mutable anyType : GDObject = owner.gdObject
        this.x <- anyType.X()
        this.y <- anyType.Y()
        this.angle_jfield <- anyType.Angle()
        this.scaleX <- anyType.scaleX
        this.scaleY <- anyType.scaleY
        this.animation <- anyType.animation
        this.frame <- owner.getIndexedAnimationInterface().getFrame()



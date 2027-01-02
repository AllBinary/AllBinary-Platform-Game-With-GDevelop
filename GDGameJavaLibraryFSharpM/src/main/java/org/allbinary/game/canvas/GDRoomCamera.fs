namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRoomCamera =
    [<DefaultValue(false)>] val mutable active : ArrayList
    [<DefaultValue(false)>] val mutable centerX : float
    [<DefaultValue(false)>] val mutable centerY : float
    [<DefaultValue(false)>] val mutable changed : bool
    [<DefaultValue(false)>] val mutable moving : bool
    [<DefaultValue(false)>] val mutable zooming : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRoomCamera.jclinitDone then
            GDRoomCamera.jclinitDone <- true
            GDRoomCamera.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDRoomCamera()
    member this.jfields_GDRoomCamera() : unit =
        this.active <- (new ArrayList())
        ()
    
    member this.reset() : unit =
        ignore (this.active.clear())
        this.changed <- false
        this.moving <- false
        this.zooming <- false
    
    static member target(position: float, start: int, size: int, view: int, margin: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if ((float (size)) + ((2.0) * margin)) <= (float (view)) then
            jret <- (float (start)) + ((float (size)) * 0.5)
            jflow <- 1
        if jflow = 0 then
            jret <- JMath.max((((float (start)) - margin) + ((float (view)) * 0.5)), JMath.min(position, (((float (start + size)) + margin) - ((float (view)) * 0.5))))
            jflow <- 1
        jret
    
    member this.follow(state: GDInstructionState, rooms: ArrayList, trigger: GDObject, camera: string, speed: float, maxZoom: float, minZoom: float, margin: float, width: int, height: int) : unit =
        let mutable jflow = 0
        this.changed <- false
        this.moving <- false
        this.zooming <- false
        let mutable x : int = trigger.CenterX()
        let mutable y : int = trigger.CenterY()
        let jarr1 = JR.toArray(rooms)
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable layer : GDGameLayer = (box (jarr1.[ji1]) :?> GDGameLayer)
            ji1 <- ji1 + 1
            let mutable room : GDObject = layer.gdObject
            if (((layer.isDestroyed() || (x < room.X())) || (x >= (room.X() + room.width))) || (y < room.Y())) || (y >= (room.Y() + room.height)) then
                jflow <- 200001
            if jflow = 0 then
                if this.active.isEmpty() then
                    this.centerX <- (float (state.cameraLeft(camera))) + ((float (width)) * 0.5)
                    this.centerY <- (float (state.cameraTop(camera))) + ((float (height)) * 0.5)
                elif not (JR.same(((box (this.active.get(0)) :?> GDGameLayer)), layer)) then
                    this.changed <- true
                ignore (this.active.clear())
                ignore (this.active.add(layer))
                let mutable goalX : float = GDRoomCamera.target(float (x), room.X(), room.width, width, margin)
                let mutable goalY : float = GDRoomCamera.target(float (y), room.Y(), room.height, height, margin)
                let mutable fit : float = JMath.min(((float (width)) / ((float (room.width)) + ((2.0) * margin))), ((float (height)) / ((float (room.height)) + ((2.0) * margin))))
                let mutable goalZoom : float = JMath.max(minZoom, JMath.min((if maxZoom > (0.0) then maxZoom else 1.0), fit))
                let mutable ratio : float = (if speed > (0.0) then speed else 0.1)
                let mutable zoom : float = state.cameraZoom(camera)
                let mutable nextZoom : float = JMath.ceil(((zoom + ((goalZoom - zoom) * ratio)) * (1000.0))) / (1000.0)
                let mutable nextX : float = JMath.ceil(((this.centerX + ((goalX - this.centerX) * ratio)) * (100.0))) / (100.0)
                let mutable nextY : float = JMath.ceil(((this.centerY + ((goalY - this.centerY) * ratio)) * (100.0))) / (100.0)
                this.moving <- (nextX <> this.centerX) || (nextY <> this.centerY)
                this.zooming <- nextZoom <> zoom
                this.centerX <- nextX
                this.centerY <- nextY
                state.easeView(camera, (nextX - ((float (width)) * 0.5)), (nextY - ((float (height)) * 0.5)), nextZoom, 1.0)
                jflow <- 1
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0



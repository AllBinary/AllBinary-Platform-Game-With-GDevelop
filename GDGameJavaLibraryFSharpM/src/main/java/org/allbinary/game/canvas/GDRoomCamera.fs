namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRoomCamera =
    [<DefaultValue(false)>] val mutable active_jfield : ArrayList
    [<DefaultValue(false)>] val mutable centerX : float
    [<DefaultValue(false)>] val mutable centerY : float
    [<DefaultValue(false)>] val mutable changed_jfield : bool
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
        this.active_jfield <- (new ArrayList())
        ()
    
    member this.reset() : unit =
        ignore (this.active_jfield.clear())
        this.changed_jfield <- false
        this.moving <- false
        this.zooming <- false
    
    static member target(position: float, start: int, size: int, view: int, margin: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (float (float (size)) + (float (2.0) * margin)) <= float (float (view)) then
            jret <- float (float (start)) + (float (float (size)) * 0.5)
            jflow <- 1
        if jflow = 0 then
            jret <- JMath.max(((float (float (start)) - margin) + (float (float (view)) * 0.5)), JMath.min(position, ((float (float (start + size)) + margin) - (float (float (view)) * 0.5))))
            jflow <- 1
        jret
    
    member this.follow(state: GDInstructionState, rooms: ArrayList, trigger: GDObject, camera: string, speed: float, maxZoom: float, minZoom: float, margin: float, width: int, height: int) : unit =
        let mutable jflow = 0
        this.changed_jfield <- false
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
            if (((layer.isDestroyed() || (x < room.X())) || (x >= (room.X() + room.width_jfield))) || (y < room.Y())) || (y >= (room.Y() + room.height_jfield)) then
                jflow <- 200001
            if jflow = 0 then
                if this.active_jfield.isEmpty() then
                    this.centerX <- float (float (state.cameraLeft(camera))) + (float (float (width)) * 0.5)
                    this.centerY <- float (float (state.cameraTop(camera))) + (float (float (height)) * 0.5)
                elif not (JR.same(this.active_jfield.get(0), layer)) then
                    this.changed_jfield <- true
                ignore (this.active_jfield.clear())
                ignore (this.active_jfield.add(layer))
                let mutable goalX : float = GDRoomCamera.target(float (x), room.X(), room.width_jfield, width, margin)
                let mutable goalY : float = GDRoomCamera.target(float (y), room.Y(), room.height_jfield, height, margin)
                let mutable fit : float = JMath.min((float (float (width)) / (float (float (room.width_jfield)) + (float (2.0) * margin))), (float (float (height)) / (float (float (room.height_jfield)) + (float (2.0) * margin))))
                let mutable goalZoom : float = JMath.max(minZoom, JMath.min((if maxZoom > float (0.0) then maxZoom else float (1)), fit))
                let mutable ratio : float = (if speed > float (0.0) then speed else 0.1)
                let mutable zoom : float = state.cameraZoom(camera)
                let mutable nextZoom : float = JMath.ceil(((zoom + ((goalZoom - zoom) * ratio)) * float (1000.0))) / float (1000.0)
                let mutable nextX : float = JMath.ceil(((this.centerX + ((goalX - this.centerX) * ratio)) * float (100.0))) / float (100.0)
                let mutable nextY : float = JMath.ceil(((this.centerY + ((goalY - this.centerY) * ratio)) * float (100.0))) / float (100.0)
                this.moving <- (nextX <> this.centerX) || (nextY <> this.centerY)
                this.zooming <- nextZoom <> zoom
                this.centerX <- nextX
                this.centerY <- nextY
                state.easeView(camera, (nextX - (float (float (width)) * 0.5)), (nextY - (float (float (height)) * 0.5)), nextZoom, 1.0)
                jflow <- 1
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0



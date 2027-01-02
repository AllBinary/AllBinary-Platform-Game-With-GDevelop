namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDJointConnector =
    [<DefaultValue(false)>] val mutable joint : int
    [<DefaultValue(false)>] val mutable distance : float
    [<DefaultValue(false)>] val mutable frequency : float
    [<DefaultValue(false)>] val mutable damping : float
    [<DefaultValue(false)>] val mutable breakingForce : float
    [<DefaultValue(false)>] val mutable motor : bool
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable torque : float
    [<DefaultValue(false)>] val mutable limits : bool
    [<DefaultValue(false)>] val mutable lower : float
    [<DefaultValue(false)>] val mutable upper : float
    static member ID : string = "JointID"
    [<DefaultValue(false)>] static val mutable private jcell_WELD_FREQUENCY : float
    static member WELD_FREQUENCY with get() : float = (GDJointConnector.jclinit(); GDJointConnector.jcell_WELD_FREQUENCY) and set (jvalue: float) = (GDJointConnector.jclinit(); GDJointConnector.jcell_WELD_FREQUENCY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_WELD_DAMPING : float
    static member WELD_DAMPING with get() : float = (GDJointConnector.jclinit(); GDJointConnector.jcell_WELD_DAMPING) and set (jvalue: float) = (GDJointConnector.jclinit(); GDJointConnector.jcell_WELD_DAMPING <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDJointConnector.jclinitDone then GDJointConnector.jclinitRun()
    static member private jclinitRun() : unit =
        GDJointConnector.jclinitDone <- true
        try GDJointConnector.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDJointConnector.jcell_WELD_FREQUENCY <- 30.0
        GDJointConnector.jcell_WELD_DAMPING <- 1.0
        ()
    new () =
        GDJointConnector.jclinit()
        {  }
    
    member this.configure(distance: float, frequency: float, damping: float, breakingForce: float, motor: bool, speed: float, torque: float, limits: bool, lower: float, upper: float) : unit =
        this.distance <- distance
        this.frequency <- frequency
        this.damping <- damping
        this.breakingForce <- breakingForce
        this.motor <- motor
        this.speed <- speed
        this.torque <- torque
        this.limits <- limits
        this.lower <- lower
        this.upper <- upper
    
    static member contains(area: GDObject, point: GDObject) : bool =
        GDJointConnector.jclinit()
        let mutable angle : float = JMath.toRadians(float (area.Angle()))
        let mutable cos : float = JMath.cos(angle)
        let mutable sin : float = JMath.sin(angle)
        let mutable dx : float = float (point.CenterX() - area.CenterX())
        let mutable dy : float = float (point.CenterY() - area.CenterY())
        (JMath.abs(((dx * cos) + (dy * sin))) <= ((float (area.width)) * 0.5)) && (JMath.abs(((dy * cos) - (dx * sin))) <= ((float (area.height)) * 0.5))
    
    static member number(value: float) : string =
        Double.toString_jstatic(value)
    
    member this.create(data: GDInstruction, operation: string, marker: GDGameLayer, first: GDGameLayer, second: GDGameLayer, commonAnchor: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable a : GDObject = (if commonAnchor then marker.gdObject else first.gdObject)
        let mutable b : GDObject = (if commonAnchor then marker.gdObject else second.gdObject)
        let mutable x1 : string = Integer.toString_jstatic(a.CenterX())
        let mutable y1 : string = Integer.toString_jstatic(a.CenterY())
        let mutable x2 : string = Integer.toString_jstatic(b.CenterX())
        let mutable y2 : string = Integer.toString_jstatic(b.CenterY())
        let mutable angle : string = Integer.toString_jstatic(((int (second.gdObject.Angle())) - (int (first.gdObject.Angle()))))
        let mutable args : string[] = null
        let mutable type_ : string = null
        let jsw1 = operation
        let mutable jfall1 = false
        if jflow = 0 && (jfall1 || jsw1 = "CreateRevoluteJoints") then
            type_ <- "Physics2::AddRevoluteJointBetweenTwoBodies"
            args <- ([| ""; ""; x1; y1; ""; x2; y2; Boolean.toString(this.limits); angle; GDJointConnector.number(this.lower); GDJointConnector.number(this.upper); Boolean.toString(this.motor); GDJointConnector.number(this.speed); GDJointConnector.number(this.torque); "no"; "" |] : string[])
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "CreateWeldJoints") then
            type_ <- "Physics2::AddWeldJoint"
            args <- ([| ""; ""; x1; y1; ""; x2; y2; angle; GDJointConnector.number(GDJointConnector.WELD_FREQUENCY); GDJointConnector.number(GDJointConnector.WELD_DAMPING); "no"; "" |] : string[])
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "CreateDistanceJoints") then
            type_ <- "Physics2::AddDistanceJoint"
            args <- ([| ""; ""; x1; y1; ""; x2; y2; GDJointConnector.number(this.distance); GDJointConnector.number(this.frequency); GDJointConnector.number(this.damping); "no"; "" |] : string[])
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "CreateRopeJoints") then
            type_ <- "Physics2::AddRopeJoint"
            args <- ([| ""; ""; x1; y1; ""; x2; y2; GDJointConnector.number(this.distance); "no"; "" |] : string[])
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || not (false || jsw1 = "CreateRevoluteJoints" || jsw1 = "CreateWeldJoints" || jsw1 = "CreateDistanceJoints" || jsw1 = "CreateRopeJoints")) then
            jret <- 0
            jflow <- 1
            jfall1 <- true
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            let mutable action : GDInstruction = (new GDInstruction(data.scene, data.game, (Array.zeroCreate<BasicArrayList> (0)), type_, false, args))
            jret <- data.state.physics().connect(type_, first, second, action)
            jflow <- 1
        jret
    
    member this.connect(data: GDInstruction, operation: string, marker: GDGameLayer, bodies: ArrayList) : unit =
        let mutable jflow = 0
        if (this.joint <> 0) || marker.isDestroyed() then
            jflow <- 1
        if jflow = 0 then
            let mutable common : bool = JString.equals(operation, "CreateWeldJoints") || JString.equals(operation, "CreateRevoluteJoints")
            let mutable first : GDGameLayer = marker
            let jarr2 = JR.toArray(bodies)
            let mutable ji2 = 0
            while jflow = 0 && (ji2 < jarr2.Length) do
                let mutable candidate : GDGameLayer = (box (jarr2.[ji2]) :?> GDGameLayer)
                ji2 <- ji2 + 1
                if (((JR.same(candidate, first))) || ((JR.same(candidate, marker)))) || candidate.isDestroyed() then
                    jflow <- 200002
                if jflow = 0 then
                    if not (((if common then GDJointConnector.contains(candidate.gdObject, marker.gdObject) else GDJointConnector.contains(marker.gdObject, candidate.gdObject)))) then
                        jflow <- 200002
                    if jflow = 0 then
                        if (JR.same(first, marker)) then
                            first <- candidate
                            GDInstruction.link(first, marker)
                        else
                            this.joint <- this.create(data, operation, marker, first, candidate, common)
                            if this.joint <> 0 then
                                GDInstruction.link(candidate, marker)
                                data.variables.set(marker.gdObject, GDJointConnector.ID, Integer.valueOf(this.joint))
                            jflow <- 100002
                if jflow = 200002 then jflow <- 0
            if jflow = 100002 then jflow <- 0
    
    member this.update(data: GDInstruction, operation: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jsw3 = operation
        let mutable jfall3 = false
        if jflow = 0 && (jfall3 || jsw3 = "SetBreakingForce") then
            this.breakingForce <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetEnableMotor" || jsw3 = "SetMotorEnabled") then
            this.motor <- GDPhysicsJoints.enabled(data.p(2))
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetMotorStrength") then
            this.torque <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetMotorSpeed") then
            this.speed <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetEnableAngleLimits") then
            this.limits <- GDPhysicsJoints.enabled(data.p(2))
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetClockwiseAngleLimit") then
            this.upper <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetCounterClockwiseAngleLimit") then
            this.lower <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetFrequency") then
            this.frequency <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetDampingRatio") then
            this.damping <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SetMaxDistance") then
            this.distance <- data.n(2)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "BreakJointIfNeeded") then
            if (this.joint > 0) && (data.state.physics().reactionForce(this.joint) >= this.breakingForce) then
                ignore (data.state.physics().remove(this.joint))
                this.joint <- -1
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || not (false || jsw3 = "SetBreakingForce" || jsw3 = "SetEnableMotor" || jsw3 = "SetMotorEnabled" || jsw3 = "SetMotorStrength" || jsw3 = "SetMotorSpeed" || jsw3 = "SetEnableAngleLimits" || jsw3 = "SetClockwiseAngleLimit" || jsw3 = "SetCounterClockwiseAngleLimit" || jsw3 = "SetFrequency" || jsw3 = "SetDampingRatio" || jsw3 = "SetMaxDistance" || jsw3 = "BreakJointIfNeeded")) then
            jret <- false
            jflow <- 1
            jfall3 <- true
        if jflow = 100003 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    static member execute(data: GDInstruction, type_: string, picked: GDGameLayer[], index: int) : bool =
        GDJointConnector.jclinit()
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable operation : string = JString.substring(type_, (JString.lastIndexOf(type_, "::") + 2))
        if JString.startsWith(operation, "Create") then
            let mutable bodies : ArrayList = (new ArrayList())
            data.collect(data.p(1), bodies)
            data.collect(data.p(3), data.selection)
            let jarr4 = JR.toArray(data.selection)
            let mutable ji4 = 0
            while ji4 < jarr4.Length do
                let mutable marker : GDGameLayer = (box (jarr4.[ji4]) :?> GDGameLayer)
                ji4 <- ji4 + 1
                data.state.jointConnector(marker).connect(data, operation, marker, bodies)
            jret <- true
            jflow <- 1
        if jflow = 0 then
            data.collect(data.p(0), data.selection)
            if index >= 0 then
                jret <- (index < data.selection.size()) && data.state.jointConnector((box (data.selection.get(index)) :?> GDGameLayer)).update(data, operation)
                jflow <- 1
            if jflow = 0 then
                let jarr5 = picked
                let mutable ji5 = 0
                while jflow = 0 && (ji5 < jarr5.Length) do
                    let mutable marker : GDGameLayer = jarr5.[ji5]
                    ji5 <- ji5 + 1
                    if (not (JR.same(marker, null))) && data.selection.contains(marker) then
                        jret <- data.state.jointConnector(marker).update(data, operation)
                        jflow <- 1
                    if jflow = 200005 then jflow <- 0
                if jflow = 100005 then jflow <- 0
                if jflow = 0 then
                    let jarr6 = JR.toArray(data.selection)
                    let mutable ji6 = 0
                    while jflow = 0 && (ji6 < jarr6.Length) do
                        let mutable marker : GDGameLayer = (box (jarr6.[ji6]) :?> GDGameLayer)
                        ji6 <- ji6 + 1
                        if not (data.state.jointConnector(marker).update(data, operation)) then
                            jret <- false
                            jflow <- 1
                        if jflow = 200006 then jflow <- 0
                    if jflow = 100006 then jflow <- 0
                    if jflow = 0 then
                        jret <- true
                        jflow <- 1
        jret



namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPlatformerTrajectory =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPlatformerTrajectory.jclinitDone then
            GDPlatformerTrajectory.jclinitDone <- true
            GDPlatformerTrajectory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        {  }
    
    static member jumpY(time: float, sustain: float, speed: float, gravity: float, maxFall: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if gravity <= (0.0) then
            jret <- (-(speed)) * time
            jflow <- 1
        if jflow = 0 then
            let mutable fallTime : float = JMath.min(time, (maxFall / gravity))
            let mutable falling : float = (((gravity * fallTime) * fallTime) / (2.0)) + (maxFall * (time - fallTime))
            let mutable held : float = JMath.min(time, sustain)
            let mutable decay : float = JMath.min((time - held), (speed / gravity))
            jret <- (falling - (speed * (held + decay))) + (((gravity * decay) * decay) / (2.0))
            jflow <- 1
        jret
    
    static member peakTime(sustain: float, speed: float, gravity: float, maxFall: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if gravity <= (0.0) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            if speed <= JMath.min(maxFall, (gravity * sustain)) then
                jret <- speed / gravity
                jflow <- 1
            if jflow = 0 then
                let mutable peak : float = (sustain + (speed / gravity)) / (2.0)
                if peak <= (maxFall / gravity) then
                    jret <- peak
                    jflow <- 1
                if jflow = 0 then
                    jret <- sustain + ((speed - maxFall) / gravity)
                    jflow <- 1
        jret
    
    static member speedForHeight(height: float, sustain: float, gravity: float, maxFall: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if gravity <= (0.0) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable energy : float = ((2.0) * JMath.abs(height)) * gravity
            let mutable heldSpeed : float = JMath.sqrt(energy)
            let mutable change : float = gravity * sustain
            if heldSpeed <= JMath.min(change, maxFall) then
                jret <- heldSpeed
                jflow <- 1
            if jflow = 0 then
                let mutable common : float = JMath.sqrt(((2.0) * ((change * change) + energy)))
                if common <= ((2.0) * maxFall) then
                    jret <- common - change
                    jflow <- 1
                if jflow = 0 then
                    jret <- (maxFall - change) + JMath.sqrt(JMath.max(0.0, (((change * change) + energy) - (maxFall * maxFall))))
                    jflow <- 1
        jret
    
    static member crossingTime(y: float, descending: bool, sustain: float, speed: float, gravity: float, maxFall: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (gravity <= (0.0)) || (maxFall <= (0.0)) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable peak : float = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
            if y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall) then
                jret <- peak
                jflow <- 1
            if jflow = 0 then
                if (not (descending)) && (y >= (0.0)) then
                    jret <- 0.0
                    jflow <- 1
                if jflow = 0 then
                    let mutable left : float = (if descending then peak else 0.0)
                    let mutable right : float = (if descending then JMath.max((sustain + (speed / gravity)), (maxFall / gravity)) else peak)
                    if descending then
                        let mutable terminalY : float = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)
                        if y >= terminalY then
                            jret <- right + ((y - terminalY) / maxFall)
                            jflow <- 1
                    if jflow = 0 then
                        let mutable i : int = 0
                        while i < 48 do
                            let mutable middle : float = (left + right) / (2.0)
                            if (GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) = descending then
                                left <- middle
                            else
                                right <- middle
                            i <- i + 1
                        jret <- (left + right) / (2.0)
                        jflow <- 1
        jret



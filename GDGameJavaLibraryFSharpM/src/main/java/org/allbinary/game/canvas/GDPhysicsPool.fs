namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPhysicsPool =
    [<DefaultValue(false)>] val mutable pool : DefaultWorldPool
    [<DefaultValue(false)>] val mutable rotationStack : ArrayList
    [<DefaultValue(false)>] val mutable vectorStack : ArrayList
    [<DefaultValue(false)>] val mutable rotations : int
    [<DefaultValue(false)>] val mutable vectors : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPhysicsPool.jclinitDone then
            GDPhysicsPool.jclinitDone <- true
            GDPhysicsPool.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDPhysicsPool()
    member this.jfields_GDPhysicsPool() : unit =
        this.pool <- (new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE))
        this.rotationStack <- (new ArrayList())
        this.vectorStack <- (new ArrayList())
        ()
    
    member this.step(world: World, seconds: float32, velocityIterations: int, positionIterations: int) : unit =
        let mutable startRotations : int = this.rotations
        let mutable startVectors : int = this.vectors
        world.step(seconds, velocityIterations, positionIterations)
        if this.rotations > startRotations then
            this.pushRot((this.rotations - startRotations))
        if this.vectors > startVectors then
            this.pushVec2((this.vectors - startVectors))
    
    member this.popRot() : Rot =
        if this.rotations = this.rotationStack.size() then
            ignore (this.rotationStack.add((new Rot())))
        (box (this.rotationStack.get((let jt = this.rotations in this.rotations <- this.rotations + 1; jt))) :?> Rot)
    
    member this.pushRot(count: int) : unit =
        if (count < 0) || (count > this.rotations) then
            raise ((new JIllegalArgumentException("Rotation pool underflow")))
        this.rotations <- this.rotations - count
    
    member this.popVec2() : Vec2 =
        if this.vectors = this.vectorStack.size() then
            ignore (this.vectorStack.add((new Vec2())))
        (box (this.vectorStack.get((let jt = this.vectors in this.vectors <- this.vectors + 1; jt))) :?> Vec2)
    
    member this.popVec2Array(count: int) : Vec2[] =
        let mutable values : Vec2[] = (Array.zeroCreate<Vec2> (count))
        let mutable index : int = 0
        while index < count do
            values.[index] <- this.popVec2()
            index <- index + 1
        values
    
    member this.pushVec2(count: int) : unit =
        if (count < 0) || (count > this.vectors) then
            raise ((new JIllegalArgumentException("Vector pool underflow")))
        this.vectors <- this.vectors - count
    
    member this.getPolyContactStack() : IDynamicStack =
        this.pool.getPolyContactStack()
    
    member this.getCircleContactStack() : IDynamicStack =
        this.pool.getCircleContactStack()
    
    member this.getPolyCircleContactStack() : IDynamicStack =
        this.pool.getPolyCircleContactStack()
    
    member this.getEdgeCircleContactStack() : IDynamicStack =
        this.pool.getEdgeCircleContactStack()
    
    member this.getEdgePolyContactStack() : IDynamicStack =
        this.pool.getEdgePolyContactStack()
    
    member this.getChainCircleContactStack() : IDynamicStack =
        this.pool.getChainCircleContactStack()
    
    member this.getChainPolyContactStack() : IDynamicStack =
        this.pool.getChainPolyContactStack()
    
    member this.popVec3() : Vec3 =
        this.pool.popVec3()
    
    member this.popVec3Array(count: int) : Vec3[] =
        this.pool.popVec3Array(count)
    
    member this.pushVec3(count: int) : unit =
        this.pool.pushVec3(count)
        ()
    
    member this.popMat22() : Mat22 =
        this.pool.popMat22()
    
    member this.popMat22Array(count: int) : Mat22[] =
        this.pool.popMat22Array(count)
    
    member this.pushMat22(count: int) : unit =
        this.pool.pushMat22(count)
        ()
    
    member this.popMat33() : Mat33 =
        this.pool.popMat33()
    
    member this.pushMat33(count: int) : unit =
        this.pool.pushMat33(count)
        ()
    
    member this.popAABB() : AABB =
        this.pool.popAABB()
    
    member this.popAABBArray(count: int) : AABB[] =
        this.pool.popAABBArray(count)
    
    member this.pushAABB(count: int) : unit =
        this.pool.pushAABB(count)
        ()
    
    member this.getCollision() : Collision =
        this.pool.getCollision()
    
    member this.getTimeOfImpact() : TimeOfImpact =
        this.pool.getTimeOfImpact()
    
    member this.getDistance() : Distance =
        this.pool.getDistance()
    
    member this.getFloatArray(count: int) : float32[] =
        this.pool.getFloatArray(count)
    
    member this.getIntArray(count: int) : int[] =
        this.pool.getIntArray(count)
    
    member this.getVec2Array(count: int) : Vec2[] =
        this.pool.getVec2Array(count)
    interface IWorldPool with
        member this.getPolyContactStack() : IDynamicStack = this.getPolyContactStack()
        member this.getCircleContactStack() : IDynamicStack = this.getCircleContactStack()
        member this.getPolyCircleContactStack() : IDynamicStack = this.getPolyCircleContactStack()
        member this.getEdgeCircleContactStack() : IDynamicStack = this.getEdgeCircleContactStack()
        member this.getEdgePolyContactStack() : IDynamicStack = this.getEdgePolyContactStack()
        member this.getChainCircleContactStack() : IDynamicStack = this.getChainCircleContactStack()
        member this.getChainPolyContactStack() : IDynamicStack = this.getChainPolyContactStack()
        member this.popVec2() : Vec2 = this.popVec2()
        member this.popVec2Array(jp0: int) : Vec2[] = this.popVec2Array(jp0)
        member this.pushVec2(jp0: int) : unit = this.pushVec2(jp0)
        member this.popVec3() : Vec3 = this.popVec3()
        member this.popVec3Array(jp0: int) : Vec3[] = this.popVec3Array(jp0)
        member this.pushVec3(jp0: int) : unit = this.pushVec3(jp0)
        member this.popMat22() : Mat22 = this.popMat22()
        member this.popMat22Array(jp0: int) : Mat22[] = this.popMat22Array(jp0)
        member this.pushMat22(jp0: int) : unit = this.pushMat22(jp0)
        member this.popMat33() : Mat33 = this.popMat33()
        member this.pushMat33(jp0: int) : unit = this.pushMat33(jp0)
        member this.popAABB() : AABB = this.popAABB()
        member this.popAABBArray(jp0: int) : AABB[] = this.popAABBArray(jp0)
        member this.pushAABB(jp0: int) : unit = this.pushAABB(jp0)
        member this.popRot() : Rot = this.popRot()
        member this.pushRot(jp0: int) : unit = this.pushRot(jp0)
        member this.getCollision() : Collision = this.getCollision()
        member this.getTimeOfImpact() : TimeOfImpact = this.getTimeOfImpact()
        member this.getDistance() : Distance = this.getDistance()
        member this.getFloatArray(jp0: int) : float32[] = this.getFloatArray(jp0)
        member this.getIntArray(jp0: int) : int[] = this.getIntArray(jp0)
        member this.getVec2Array(jp0: int) : Vec2[] = this.getVec2Array(jp0)



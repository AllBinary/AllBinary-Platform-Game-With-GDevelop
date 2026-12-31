(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPhysicsPool extends Object implements IWorldPool*)
TYPE
  GDPhysicsPool* = POINTER TO GDPhysicsPoolDesc;
  GDPhysicsPoolDesc* = RECORD (ObjectDesc)
    f90pool*: Object;
    f90rotationStack*: Object;
    f90vectorStack*: Object;
    f90rotations*: INTEGER;
    f90vectors*: INTEGER;
  END;
VAR
  GDPhysicsPool9090sinit: BOOLEAN;
PROCEDURE GDPhysicsPool9090clinit*();
BEGIN
    IF GDPhysicsPool9090sinit THEN RETURN END;
    GDPhysicsPool9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsPool9090clinit;
PROCEDURE GDPhysicsPool9090initFields*(this: GDPhysicsPool);
BEGIN
    this.f90pool := DefaultWorldPool9090new9029090hII(World9090sget90WORLD90POOL90SIZE(), World9090sget90WORLD90POOL90CONTAINER90SIZE());
    IF jr90exc # NIL THEN RETURN END;
    this.f90rotationStack := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90vectorStack := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsPool9090initFields;
PROCEDURE GDPhysicsPool9090init9009090p*(this: GDPhysicsPool);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPhysicsPool9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPhysicsPool9090init9009090p;
PROCEDURE GDPhysicsPool9090new9009090p*(): Object;
  VAR this: GDPhysicsPool;
BEGIN
    GDPhysicsPool9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPhysicsPool9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPhysicsPool9090new9009090p;
(*jparams GDPhysicsPool__m_step_4__pOFII_rV World,_,_,_*)
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90step9049090pOFII90rV*(l90world: Object; l90seconds: REAL; l90velocityIterations: INTEGER; l90positionIterations: INTEGER);
  VAR
    l90startRotations: INTEGER;
    l90startVectors: INTEGER;
BEGIN
        l90startRotations := this.f90rotations;
        l90startVectors := this.f90vectors;
        jm90step9039090hFII9090cWorld(l90world, l90seconds, l90velocityIterations, l90positionIterations);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90rotations > l90startRotations) THEN
            GDPhysicsPool9090u90pushRot9019090hI(this.jself, (this.f90rotations - l90startRotations));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90vectors > l90startVectors) THEN
            GDPhysicsPool9090u90pushVec29019090hI(this.jself, (this.f90vectors - l90startVectors));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90step9049090pOFII90rV;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popRot9009090p90rO*(): Object;
BEGIN
        IF (this.f90rotations = jm90size9009090h9090cArrayList(this.f90rotationStack)) THEN
            jm90add9019090hO9090cArrayList(this.f90rotationStack, Rot9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hI9090cArrayList(this.f90rotationStack, jr90postincI(this.f90rotations));
    RETURN NIL;
END m90popRot9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90pushRot9019090pI90rV*(l90count: INTEGER);
BEGIN
        IF ((l90count < 0) OR (l90count > this.f90rotations)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Rotation pool underflow")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90rotations := (this.f90rotations - l90count);
        IF jr90exc # NIL THEN RETURN END;
END m90pushRot9019090pI90rV;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popVec29009090p90rO*(): Object;
BEGIN
        IF (this.f90vectors = jm90size9009090h9090cArrayList(this.f90vectorStack)) THEN
            jm90add9019090hO9090cArrayList(this.f90vectorStack, Vec29090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90get9019090hI9090cArrayList(this.f90vectorStack, jr90postincI(this.f90vectors));
    RETURN NIL;
END m90popVec29009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popVec2Array9019090pI90rAO*(l90count: INTEGER): JObjArray;
  VAR
    l90values: JObjArray;
    l90index: INTEGER;
BEGIN
        l90values := jr90newObjArray(l90count);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index < l90count) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            l90values.a[l90index] := GDPhysicsPool9090u90popVec29009090h(this.jself);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90values;
    RETURN NIL;
END m90popVec2Array9019090pI90rAO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90pushVec29019090pI90rV*(l90count: INTEGER);
BEGIN
        IF ((l90count < 0) OR (l90count > this.f90vectors)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Vector pool underflow")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90vectors := (this.f90vectors - l90count);
        IF jr90exc # NIL THEN RETURN END;
END m90pushVec29019090pI90rV;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getPolyContactStack9009090p90rO*(): Object;
BEGIN
        RETURN jm90getPolyContactStack9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getPolyContactStack9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getCircleContactStack9009090p90rO*(): Object;
BEGIN
        RETURN jm90getCircleContactStack9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getCircleContactStack9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getPolyCircleContactStack9009090p90rO*(): Object;
BEGIN
        RETURN jm90getPolyCircleContactStack9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getPolyCircleContactStack9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getEdgeCircleContactStack9009090p90rO*(): Object;
BEGIN
        RETURN jm90getEdgeCircleContactStack9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getEdgeCircleContactStack9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getEdgePolyContactStack9009090p90rO*(): Object;
BEGIN
        RETURN jm90getEdgePolyContactStack9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getEdgePolyContactStack9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getChainCircleContactStack9009090p90rO*(): Object;
BEGIN
        RETURN jm90getChainCircleContactStack9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getChainCircleContactStack9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getChainPolyContactStack9009090p90rO*(): Object;
BEGIN
        RETURN jm90getChainPolyContactStack9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getChainPolyContactStack9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popVec39009090p90rO*(): Object;
BEGIN
        RETURN jm90popVec39009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90popVec39009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popVec3Array9019090pI90rAO*(l90count: INTEGER): JObjArray;
BEGIN
        RETURN jm90popVec3Array9019090hI9090cDefaultWorldPool(this.f90pool, l90count);
    RETURN NIL;
END m90popVec3Array9019090pI90rAO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90pushVec39019090pI90rV*(l90count: INTEGER);
BEGIN
        jm90pushVec39019090hI9090cDefaultWorldPool(this.f90pool, l90count);
        IF jr90exc # NIL THEN RETURN END;
END m90pushVec39019090pI90rV;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popMat229009090p90rO*(): Object;
BEGIN
        RETURN jm90popMat229009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90popMat229009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popMat22Array9019090pI90rAO*(l90count: INTEGER): JObjArray;
BEGIN
        RETURN jm90popMat22Array9019090hI9090cDefaultWorldPool(this.f90pool, l90count);
    RETURN NIL;
END m90popMat22Array9019090pI90rAO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90pushMat229019090pI90rV*(l90count: INTEGER);
BEGIN
        jm90pushMat229019090hI9090cDefaultWorldPool(this.f90pool, l90count);
        IF jr90exc # NIL THEN RETURN END;
END m90pushMat229019090pI90rV;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popMat339009090p90rO*(): Object;
BEGIN
        RETURN jm90popMat339009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90popMat339009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90pushMat339019090pI90rV*(l90count: INTEGER);
BEGIN
        jm90pushMat339019090hI9090cDefaultWorldPool(this.f90pool, l90count);
        IF jr90exc # NIL THEN RETURN END;
END m90pushMat339019090pI90rV;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popAABB9009090p90rO*(): Object;
BEGIN
        RETURN jm90popAABB9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90popAABB9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90popAABBArray9019090pI90rAO*(l90count: INTEGER): JObjArray;
BEGIN
        RETURN jm90popAABBArray9019090hI9090cDefaultWorldPool(this.f90pool, l90count);
    RETURN NIL;
END m90popAABBArray9019090pI90rAO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90pushAABB9019090pI90rV*(l90count: INTEGER);
BEGIN
        jm90pushAABB9019090hI9090cDefaultWorldPool(this.f90pool, l90count);
        IF jr90exc # NIL THEN RETURN END;
END m90pushAABB9019090pI90rV;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getCollision9009090p90rO*(): Object;
BEGIN
        RETURN jm90getCollision9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getCollision9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getTimeOfImpact9009090p90rO*(): Object;
BEGIN
        RETURN jm90getTimeOfImpact9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getTimeOfImpact9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getDistance9009090p90rO*(): Object;
BEGIN
        RETURN jm90getDistance9009090h9090cDefaultWorldPool(this.f90pool);
    RETURN NIL;
END m90getDistance9009090p90rO;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getFloatArray9019090pI90rAF*(l90count: INTEGER): JFloatArray;
BEGIN
        RETURN jm90getFloatArray9019090hI9090cDefaultWorldPool(this.f90pool, l90count);
    RETURN NIL;
END m90getFloatArray9019090pI90rAF;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getIntArray9019090pI90rAI*(l90count: INTEGER): JIntArray;
BEGIN
        RETURN jm90getIntArray9019090hI9090cDefaultWorldPool(this.f90pool, l90count);
    RETURN NIL;
END m90getIntArray9019090pI90rAI;
PROCEDURE (VAR this: GDPhysicsPoolDesc) m90getVec2Array9019090pI90rAO*(l90count: INTEGER): JObjArray;
BEGIN
        RETURN jm90getVec2Array9019090hI9090cDefaultWorldPool(this.f90pool, l90count);
    RETURN NIL;
END m90getVec2Array9019090pI90rAO;


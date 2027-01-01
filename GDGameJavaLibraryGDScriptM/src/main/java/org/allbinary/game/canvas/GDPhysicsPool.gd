# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPhysicsPool
extends JObject

const jinterfaces_GDPhysicsPool = " IWorldPool "
const jclassname_GDPhysicsPool = "org.allbinary.game.canvas.GDPhysicsPool"
var pool_pGDPhysicsPool = null
var rotationStack_pGDPhysicsPool = null
var vectorStack_pGDPhysicsPool = null
var rotations_pGDPhysicsPool = 0
var vectors_pGDPhysicsPool = 0

func jfields_GDPhysicsPool():
    self.pool_pGDPhysicsPool = DefaultWorldPool.new().jinit_DefaultWorldPool_2(World.jget_WORLD_POOL_SIZE(), World.jget_WORLD_POOL_CONTAINER_SIZE())
    self.rotationStack_pGDPhysicsPool = ArrayList.new().jinit_ArrayList_0()
    self.vectorStack_pGDPhysicsPool = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDPhysicsPool_0():
    super.jinit_JObject_0()
    self.jfields_GDPhysicsPool()
    return self

func step_4(world, seconds, velocityIterations, positionIterations):
    var startRotations = self.rotations_pGDPhysicsPool
    var startVectors = self.vectors_pGDPhysicsPool
    world.step_3(seconds, velocityIterations, positionIterations)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.rotations_pGDPhysicsPool > startRotations):
        pushRot_1((((int(self.rotations_pGDPhysicsPool - startRotations) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.vectors_pGDPhysicsPool > startVectors):
        pushVec2_1((((int(self.vectors_pGDPhysicsPool - startVectors) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func popRot_0():
    if ((self.rotations_pGDPhysicsPool == self.rotationStack_pGDPhysicsPool.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN89357 = Rot.new().jinit_Rot_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.rotationStack_pGDPhysicsPool.add_1(jcN89357)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jtemp1 = self.rotations_pGDPhysicsPool
    self.rotations_pGDPhysicsPool = J.jint(self.rotations_pGDPhysicsPool + 1)
    return self.rotationStack_pGDPhysicsPool.get_1(jtemp1)

func pushRot_1(count):
    if ((count < 0) or (count > self.rotations_pGDPhysicsPool)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Rotation pool underflow"))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.rotations_pGDPhysicsPool = (((int(self.rotations_pGDPhysicsPool - count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
func pushRot_1_int(count):
    return pushRot_1(count)

func popVec2_0():
    if ((self.vectors_pGDPhysicsPool == self.vectorStack_pGDPhysicsPool.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN89669 = Vec2.new().jinit_Vec2_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.vectorStack_pGDPhysicsPool.add_1(jcN89669)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jtemp2 = self.vectors_pGDPhysicsPool
    self.vectors_pGDPhysicsPool = J.jint(self.vectors_pGDPhysicsPool + 1)
    return self.vectorStack_pGDPhysicsPool.get_1(jtemp2)

func popVec2Array_1(count):
    var values = J.jnewarray(count, null)
    if true:
        var index = 0
        while ((index < count)):
            var jcN89860 = popVec2_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            values[index] = jcN89860
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return values
func popVec2Array_1_int(count):
    return popVec2Array_1(count)

func pushVec2_1(count):
    if ((count < 0) or (count > self.vectors_pGDPhysicsPool)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Vector pool underflow"))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.vectors_pGDPhysicsPool = (((int(self.vectors_pGDPhysicsPool - count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
func pushVec2_1_int(count):
    return pushVec2_1(count)

func getPolyContactStack_0():
    return self.pool_pGDPhysicsPool.getPolyContactStack_0()

func getCircleContactStack_0():
    return self.pool_pGDPhysicsPool.getCircleContactStack_0()

func getPolyCircleContactStack_0():
    return self.pool_pGDPhysicsPool.getPolyCircleContactStack_0()

func getEdgeCircleContactStack_0():
    return self.pool_pGDPhysicsPool.getEdgeCircleContactStack_0()

func getEdgePolyContactStack_0():
    return self.pool_pGDPhysicsPool.getEdgePolyContactStack_0()

func getChainCircleContactStack_0():
    return self.pool_pGDPhysicsPool.getChainCircleContactStack_0()

func getChainPolyContactStack_0():
    return self.pool_pGDPhysicsPool.getChainPolyContactStack_0()

func popVec3_0():
    return self.pool_pGDPhysicsPool.popVec3_0()

func popVec3Array_1(count):
    return self.pool_pGDPhysicsPool.popVec3Array_1(count)
func popVec3Array_1_int(count):
    return popVec3Array_1(count)

func pushVec3_1(count):
    self.pool_pGDPhysicsPool.pushVec3_1(count)
    if jexc_pending[0] and JThrowable.pending != null: return
func pushVec3_1_int(count):
    return pushVec3_1(count)

func popMat22_0():
    return self.pool_pGDPhysicsPool.popMat22_0()

func popMat22Array_1(count):
    return self.pool_pGDPhysicsPool.popMat22Array_1(count)
func popMat22Array_1_int(count):
    return popMat22Array_1(count)

func pushMat22_1(count):
    self.pool_pGDPhysicsPool.pushMat22_1(count)
    if jexc_pending[0] and JThrowable.pending != null: return
func pushMat22_1_int(count):
    return pushMat22_1(count)

func popMat33_0():
    return self.pool_pGDPhysicsPool.popMat33_0()

func pushMat33_1(count):
    self.pool_pGDPhysicsPool.pushMat33_1(count)
    if jexc_pending[0] and JThrowable.pending != null: return
func pushMat33_1_int(count):
    return pushMat33_1(count)

func popAABB_0():
    return self.pool_pGDPhysicsPool.popAABB_0()

func popAABBArray_1(count):
    return self.pool_pGDPhysicsPool.popAABBArray_1(count)
func popAABBArray_1_int(count):
    return popAABBArray_1(count)

func pushAABB_1(count):
    self.pool_pGDPhysicsPool.pushAABB_1(count)
    if jexc_pending[0] and JThrowable.pending != null: return
func pushAABB_1_int(count):
    return pushAABB_1(count)

func getCollision_0():
    return self.pool_pGDPhysicsPool.getCollision_0()

func getTimeOfImpact_0():
    return self.pool_pGDPhysicsPool.getTimeOfImpact_0()

func getDistance_0():
    return self.pool_pGDPhysicsPool.getDistance_0()

func getFloatArray_1(count):
    return self.pool_pGDPhysicsPool.getFloatArray_1(count)
func getFloatArray_1_int(count):
    return getFloatArray_1(count)

func getIntArray_1(count):
    return self.pool_pGDPhysicsPool.getIntArray_1(count)
func getIntArray_1_int(count):
    return getIntArray_1(count)

func getVec2Array_1(count):
    return self.pool_pGDPhysicsPool.getVec2Array_1(count)
func getVec2Array_1_int(count):
    return getVec2Array_1(count)


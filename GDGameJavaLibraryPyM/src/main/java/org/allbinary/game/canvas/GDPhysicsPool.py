# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.jbox2d.pooling.IWorldPool import IWorldPool


# Keep solver scratch objects scoped to one Box2D step. 
class GDPhysicsPool(IWorldPool):

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from org.jbox2d.dynamics.World import World
        from org.jbox2d.pooling.normal.DefaultWorldPool import DefaultWorldPool
        self.pool: DefaultWorldPool = DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE)
        self.rotationStack: ArrayList[Rot] = ArrayList()
        self.vectorStack: ArrayList[Vec2] = ArrayList()
        if "rotations" not in vars(self): self.rotations: int = 0
        if "vectors" not in vars(self): self.vectors: int = 0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def step(self, world: World, seconds: float, velocityIterations: int, positionIterations: int) -> None:
        from org.jbox2d.dynamics.World import World
        startRotations: int = self.rotations
        startVectors: int = self.vectors
        world.step(seconds, velocityIterations, positionIterations)
        if self.rotations > startRotations:
            self.pushRot((_jw if (_jw := self.rotations - startRotations) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if self.vectors > startVectors:
            self.pushVec2((_jw if (_jw := self.vectors - startVectors) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def popRot(self) -> Rot:
        from org.jbox2d.common.Rot import Rot
        if self.rotations == self.rotationStack.size():
            self.rotationStack.add(Rot())
        return self.rotationStack.get((setattr(self, "rotations", _jo0 + 1 if (_jo0 := self.rotations) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0))
    

    def pushRot(self, count: int) -> None:
        if count < 0 or count > self.rotations:
            raise ValueError("Rotation pool underflow")
        self.rotations = (_jw if (_jw := self.rotations - count) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def popVec2_j0(self) -> Vec2:
        from org.jbox2d.common.Vec2 import Vec2
        if self.vectors == self.vectorStack.size():
            self.vectorStack.add(Vec2())
        return self.vectorStack.get((setattr(self, "vectors", _jo0 + 1 if (_jo0 := self.vectors) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0))
    

    def popVec2_j1(self, count: int) -> list[Vec2]:
        from org.jbox2d.common.Vec2 import Vec2
        values: list[Vec2] = [None] * (count)
        for index in range(0, count):
            values[index] = self.popVec2()
        return values

    def popVec2(self, *args):
        implementation = __class__.__dict__.get("popVec2_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().popVec2(*args)
    

    def pushVec2(self, count: int) -> None:
        if count < 0 or count > self.vectors:
            raise ValueError("Vector pool underflow")
        self.vectors = (_jw if (_jw := self.vectors - count) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def getPolyContactStack(self) -> IDynamicStack[Contact]:
        from org.jbox2d.dynamics.contacts.Contact import Contact
        from org.jbox2d.pooling.IDynamicStack import IDynamicStack
        return self.pool.getPolyContactStack()
    

    def getCircleContactStack(self) -> IDynamicStack[Contact]:
        from org.jbox2d.dynamics.contacts.Contact import Contact
        from org.jbox2d.pooling.IDynamicStack import IDynamicStack
        return self.pool.getCircleContactStack()
    

    def getPolyCircleContactStack(self) -> IDynamicStack[Contact]:
        from org.jbox2d.dynamics.contacts.Contact import Contact
        from org.jbox2d.pooling.IDynamicStack import IDynamicStack
        return self.pool.getPolyCircleContactStack()
    

    def getEdgeCircleContactStack(self) -> IDynamicStack[Contact]:
        from org.jbox2d.dynamics.contacts.Contact import Contact
        from org.jbox2d.pooling.IDynamicStack import IDynamicStack
        return self.pool.getEdgeCircleContactStack()
    

    def getEdgePolyContactStack(self) -> IDynamicStack[Contact]:
        from org.jbox2d.dynamics.contacts.Contact import Contact
        from org.jbox2d.pooling.IDynamicStack import IDynamicStack
        return self.pool.getEdgePolyContactStack()
    

    def getChainCircleContactStack(self) -> IDynamicStack[Contact]:
        from org.jbox2d.dynamics.contacts.Contact import Contact
        from org.jbox2d.pooling.IDynamicStack import IDynamicStack
        return self.pool.getChainCircleContactStack()
    

    def getChainPolyContactStack(self) -> IDynamicStack[Contact]:
        from org.jbox2d.dynamics.contacts.Contact import Contact
        from org.jbox2d.pooling.IDynamicStack import IDynamicStack
        return self.pool.getChainPolyContactStack()
    

    def popVec3_j0(self) -> Vec3:
        from org.jbox2d.common.Vec3 import Vec3
        return self.pool.popVec3()
    

    def popVec3_j1(self, count: int) -> list[Vec3]:
        from org.jbox2d.common.Vec3 import Vec3
        return self.pool.popVec3(count)

    def popVec3(self, *args):
        implementation = __class__.__dict__.get("popVec3_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().popVec3(*args)
    

    def pushVec3(self, count: int) -> None:
        self.pool.pushVec3(count)
    

    def popMat22_j0(self) -> Mat22:
        from org.jbox2d.common.Mat22 import Mat22
        return self.pool.popMat22()
    

    def popMat22_j1(self, count: int) -> list[Mat22]:
        from org.jbox2d.common.Mat22 import Mat22
        return self.pool.popMat22(count)

    def popMat22(self, *args):
        implementation = __class__.__dict__.get("popMat22_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().popMat22(*args)
    

    def pushMat22(self, count: int) -> None:
        self.pool.pushMat22(count)
    

    def popMat33(self) -> Mat33:
        from org.jbox2d.common.Mat33 import Mat33
        return self.pool.popMat33()
    

    def pushMat33(self, count: int) -> None:
        self.pool.pushMat33(count)
    

    def popAABB_j0(self) -> AABB:
        from org.jbox2d.collision.AABB import AABB
        return self.pool.popAABB()
    

    def popAABB_j1(self, count: int) -> list[AABB]:
        from org.jbox2d.collision.AABB import AABB
        return self.pool.popAABB(count)

    def popAABB(self, *args):
        implementation = __class__.__dict__.get("popAABB_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().popAABB(*args)
    

    def pushAABB(self, count: int) -> None:
        self.pool.pushAABB(count)
    

    def getCollision(self) -> Collision:
        from org.jbox2d.collision.Collision import Collision
        return self.pool.getCollision()
    

    def getTimeOfImpact(self) -> TimeOfImpact:
        from org.jbox2d.collision.TimeOfImpact import TimeOfImpact
        return self.pool.getTimeOfImpact()
    

    def getDistance(self) -> Distance:
        from org.jbox2d.collision.Distance import Distance
        return self.pool.getDistance()
    

    def getFloatArray(self, count: int) -> list[float]:
        return self.pool.getFloatArray(count)
    

    def getIntArray(self, count: int) -> list[int]:
        return self.pool.getIntArray(count)
    

    def getVec2Array(self, count: int) -> list[Vec2]:
        from org.jbox2d.common.Vec2 import Vec2
        return self.pool.getVec2Array(count)
# from java.util.ArrayList import ArrayList
# from org.jbox2d.collision.AABB import AABB
# from org.jbox2d.collision.Collision import Collision
# from org.jbox2d.collision.Distance import Distance
# from org.jbox2d.collision.TimeOfImpact import TimeOfImpact
# from org.jbox2d.common.Mat22 import Mat22
# from org.jbox2d.common.Mat33 import Mat33
# from org.jbox2d.common.Rot import Rot
# from org.jbox2d.common.Vec2 import Vec2
# from org.jbox2d.common.Vec3 import Vec3
# from org.jbox2d.dynamics.World import World
# from org.jbox2d.dynamics.contacts.Contact import Contact
# from org.jbox2d.pooling.IDynamicStack import IDynamicStack
# from org.jbox2d.pooling.normal.DefaultWorldPool import DefaultWorldPool



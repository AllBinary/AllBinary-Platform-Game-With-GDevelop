// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

// Keep solver scratch objects scoped to one Box2D step. 
type GDPhysicsPool struct {
    Pool *DefaultWorldPool
    RotationStack *ArrayList
    VectorStack *ArrayList
    Rotations int
    Vectors int
}

// Implements *IWorldPool


func (this *GDPhysicsPool) initFields() {
    this.Pool = NewDefaultWorldPool(World_WORLD_POOL_SIZE, World_WORLD_POOL_CONTAINER_SIZE)
    this.RotationStack = NewArrayList()
    this.VectorStack = NewArrayList()
    
    
}

func NewGDPhysicsPool() *GDPhysicsPool {
    this := &GDPhysicsPool{}
    this.initFields()
    return this
}


func (this *GDPhysicsPool) Step(world *World, seconds float32, velocityIterations int, positionIterations int) {
        var startRotations int = this.Rotations; _ = startRotations
        var startVectors int = this.Vectors; _ = startVectors
        world.Step(seconds, velocityIterations, positionIterations)
        if this.Rotations > startRotations {
            this.PushRot(this.Rotations - startRotations)
        }
        if this.Vectors > startVectors {
            this.PushVec2(this.Vectors - startVectors)
        }
}


func (this *GDPhysicsPool) PopRot() *Rot {
        if this.Rotations == this.RotationStack.Size() {
            this.RotationStack.Add(NewRot())
        }
        return this.RotationStack.Get(Java_PostIncrement(&this.Rotations))
}


func (this *GDPhysicsPool) PushRot(count int) {
        if count < 0 || count > this.Rotations {
            panic(errors.New(fmt.Sprint("Rotation pool underflow")))
        }
        this.Rotations -= count
}


func (this *GDPhysicsPool) PopVec2_1() *Vec2 {
        if this.Vectors == this.VectorStack.Size() {
            this.VectorStack.Add(NewVec2())
        }
        return this.VectorStack.Get(Java_PostIncrement(&this.Vectors))
}

// Java overloads of GDPhysicsPool.popVec2
func (this *GDPhysicsPool) PopVec2(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.PopVec2_1()
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.PopVec2_2(Java_Arg[int](args[0]))
        }
    }
    panic("No Java overload of GDPhysicsPool.popVec2 for the arguments")
}


func (this *GDPhysicsPool) PopVec2_2(count int) []*Vec2 {
        var values []*Vec2 = make([]*Vec2, count); _ = values
        for index := int(0); index < count; index++ {
            values[index] = this.PopVec2()
        }
        return values
}


func (this *GDPhysicsPool) PushVec2(count int) {
        if count < 0 || count > this.Vectors {
            panic(errors.New(fmt.Sprint("Vector pool underflow")))
        }
        this.Vectors -= count
}


func (this *GDPhysicsPool) GetPolyContactStack() *IDynamicStack[*Contact] {
        return this.Pool.GetPolyContactStack()
}


func (this *GDPhysicsPool) GetCircleContactStack() *IDynamicStack[*Contact] {
        return this.Pool.GetCircleContactStack()
}


func (this *GDPhysicsPool) GetPolyCircleContactStack() *IDynamicStack[*Contact] {
        return this.Pool.GetPolyCircleContactStack()
}


func (this *GDPhysicsPool) GetEdgeCircleContactStack() *IDynamicStack[*Contact] {
        return this.Pool.GetEdgeCircleContactStack()
}


func (this *GDPhysicsPool) GetEdgePolyContactStack() *IDynamicStack[*Contact] {
        return this.Pool.GetEdgePolyContactStack()
}


func (this *GDPhysicsPool) GetChainCircleContactStack() *IDynamicStack[*Contact] {
        return this.Pool.GetChainCircleContactStack()
}


func (this *GDPhysicsPool) GetChainPolyContactStack() *IDynamicStack[*Contact] {
        return this.Pool.GetChainPolyContactStack()
}


func (this *GDPhysicsPool) PopVec3_1() *Vec3 {
        return this.Pool.PopVec3()
}

// Java overloads of GDPhysicsPool.popVec3
func (this *GDPhysicsPool) PopVec3(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.PopVec3_1()
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.PopVec3_2(Java_Arg[int](args[0]))
        }
    }
    panic("No Java overload of GDPhysicsPool.popVec3 for the arguments")
}


func (this *GDPhysicsPool) PopVec3_2(count int) []*Vec3 {
        return this.Pool.PopVec3(count)
}


func (this *GDPhysicsPool) PushVec3(count int) {
        this.Pool.PushVec3(count)
}


func (this *GDPhysicsPool) PopMat22_1() *Mat22 {
        return this.Pool.PopMat22()
}

// Java overloads of GDPhysicsPool.popMat22
func (this *GDPhysicsPool) PopMat22(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.PopMat22_1()
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.PopMat22_2(Java_Arg[int](args[0]))
        }
    }
    panic("No Java overload of GDPhysicsPool.popMat22 for the arguments")
}


func (this *GDPhysicsPool) PopMat22_2(count int) []*Mat22 {
        return this.Pool.PopMat22(count)
}


func (this *GDPhysicsPool) PushMat22(count int) {
        this.Pool.PushMat22(count)
}


func (this *GDPhysicsPool) PopMat33() *Mat33 {
        return this.Pool.PopMat33()
}


func (this *GDPhysicsPool) PushMat33(count int) {
        this.Pool.PushMat33(count)
}


func (this *GDPhysicsPool) PopAABB_1() *AABB {
        return this.Pool.PopAABB()
}

// Java overloads of GDPhysicsPool.popAABB
func (this *GDPhysicsPool) PopAABB(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.PopAABB_1()
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.PopAABB_2(Java_Arg[int](args[0]))
        }
    }
    panic("No Java overload of GDPhysicsPool.popAABB for the arguments")
}


func (this *GDPhysicsPool) PopAABB_2(count int) []*AABB {
        return this.Pool.PopAABB(count)
}


func (this *GDPhysicsPool) PushAABB(count int) {
        this.Pool.PushAABB(count)
}


func (this *GDPhysicsPool) GetCollision() *Collision {
        return this.Pool.GetCollision()
}


func (this *GDPhysicsPool) GetTimeOfImpact() *TimeOfImpact {
        return this.Pool.GetTimeOfImpact()
}


func (this *GDPhysicsPool) GetDistance() *Distance {
        return this.Pool.GetDistance()
}


func (this *GDPhysicsPool) GetFloatArray(count int) []float32 {
        return this.Pool.GetFloatArray(count)
}


func (this *GDPhysicsPool) GetIntArray(count int) []int {
        return this.Pool.GetIntArray(count)
}


func (this *GDPhysicsPool) GetVec2Array(count int) []*Vec2 {
        return this.Pool.GetVec2Array(count)
}


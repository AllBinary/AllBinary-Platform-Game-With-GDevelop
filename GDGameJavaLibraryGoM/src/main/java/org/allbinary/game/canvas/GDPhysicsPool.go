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

// Implements IWorldPool


func (this *GDPhysicsPool) initFields() {
    this.Pool = NewDefaultWorldPool(World_WORLD_POOL_SIZE, World_WORLD_POOL_CONTAINER_SIZE)
    this.RotationStack = NewArrayList()
    this.VectorStack = NewArrayList()
    
    
}

func NewGDPhysicsPool() *GDPhysicsPool {
javaObject := new(GDPhysicsPool)
 return JavaInit_NewGDPhysicsPool(javaObject, javaObject) }
func JavaInit_NewGDPhysicsPool(this *GDPhysicsPool, javaSelf any) *GDPhysicsPool {
    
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
        return func() *Rot { value := any(this.RotationStack.Get(Java_PostIncrement(&this.Rotations))); if value == nil { var zero *Rot; return zero }; return value.(*Rot) }()
}


func (this *GDPhysicsPool) PushRot(count int) {
        if count < 0 || count > this.Rotations {
            panic(errors.New(JavaDesktopString("Rotation pool underflow")))
        }
        this.Rotations -= count
}


func (this *GDPhysicsPool) PopVec2() *Vec2 {
        if this.Vectors == this.VectorStack.Size() {
            this.VectorStack.Add(NewVec2())
        }
        return func() *Vec2 { value := any(this.VectorStack.Get(Java_PostIncrement(&this.Vectors))); if value == nil { var zero *Vec2; return zero }; return value.(*Vec2) }()
}


func (this *GDPhysicsPool) PopVec2Array(count int) []*Vec2 {
        var values []*Vec2 = make([]*Vec2, count); _ = values
        for index := int(0); index < count; index++ {
            values[index] = this.PopVec2()
        }
        return values
}


func (this *GDPhysicsPool) PushVec2(count int) {
        if count < 0 || count > this.Vectors {
            panic(errors.New(JavaDesktopString("Vector pool underflow")))
        }
        this.Vectors -= count
}


func (this *GDPhysicsPool) GetPolyContactStack() IDynamicStack[IContact] {
        return this.Pool.GetPolyContactStack()
}


func (this *GDPhysicsPool) GetCircleContactStack() IDynamicStack[IContact] {
        return this.Pool.GetCircleContactStack()
}


func (this *GDPhysicsPool) GetPolyCircleContactStack() IDynamicStack[IContact] {
        return this.Pool.GetPolyCircleContactStack()
}


func (this *GDPhysicsPool) GetEdgeCircleContactStack() IDynamicStack[IContact] {
        return this.Pool.GetEdgeCircleContactStack()
}


func (this *GDPhysicsPool) GetEdgePolyContactStack() IDynamicStack[IContact] {
        return this.Pool.GetEdgePolyContactStack()
}


func (this *GDPhysicsPool) GetChainCircleContactStack() IDynamicStack[IContact] {
        return this.Pool.GetChainCircleContactStack()
}


func (this *GDPhysicsPool) GetChainPolyContactStack() IDynamicStack[IContact] {
        return this.Pool.GetChainPolyContactStack()
}


func (this *GDPhysicsPool) PopVec3() *Vec3 {
        return this.Pool.PopVec3()
}


func (this *GDPhysicsPool) PopVec3Array(count int) []*Vec3 {
        return this.Pool.PopVec3Array(count)
}


func (this *GDPhysicsPool) PushVec3(count int) {
        this.Pool.PushVec3(count)
}


func (this *GDPhysicsPool) PopMat22() *Mat22 {
        return this.Pool.PopMat22()
}


func (this *GDPhysicsPool) PopMat22Array(count int) []*Mat22 {
        return this.Pool.PopMat22Array(count)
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


func (this *GDPhysicsPool) PopAABB() *AABB {
        return this.Pool.PopAABB()
}


func (this *GDPhysicsPool) PopAABBArray(count int) []*AABB {
        return this.Pool.PopAABBArray(count)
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


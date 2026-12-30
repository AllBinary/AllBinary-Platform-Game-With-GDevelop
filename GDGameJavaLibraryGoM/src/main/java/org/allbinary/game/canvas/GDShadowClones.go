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

// Per-emitter history in update frames, independent of render frequency. 
type GDShadowClones struct {
    Owner IGDGameLayer
    Clones *ArrayList
    History *ArrayList
    Head int
}


func (this *GDShadowClones) initFields() {
    
    this.Clones = NewArrayList()
    this.History = NewArrayList()
    
}


func NewGDShadowClones(owner IGDGameLayer) *GDShadowClones {
owner = JavaDesktopDynamic(owner)

javaObject := new(GDShadowClones)
 return JavaInit_NewGDShadowClones(javaObject, javaObject, owner) }
func JavaInit_NewGDShadowClones(this *GDShadowClones, javaSelf any, owner IGDGameLayer) *GDShadowClones {
owner = JavaDesktopDynamic(owner)

    
    this.initFields()
        this.Owner = owner
    return this
}


// throws Exception
func (this *GDShadowClones) Trim(count int) {
        for this.Clones.Size() > count {
            var clone IGDGameLayer = Java_CollectionValue[IGDGameLayer](this.Clones.Remove(this.Clones.Size() - 1)); _ = clone
            this.Owner.GDGameLayer_().LinkedGDGameLayerList.Remove(clone)
            clone.GDGameLayer_().LinkedGDGameLayerList.Remove(this.Owner)
            if !clone.IsDestroyed() {
                clone.SetDestroyed(true)
            }
        }
}


// throws Exception
func (this *GDShadowClones) Expired() bool {
        if !this.Owner.IsDestroyed() {
            return false
        }
        this.Trim(0)
        return true
}


func GDShadowClones_Scale(value float32, end float64, ratio float64, copyScale bool, copyFlip bool) float32 {
        var magnitude float64 = func() float64 { if end != 1.0 { return float64(max(value, -(value))) * (1.0 - ratio) + end * ratio }; return float64(func() float32 { if copyScale { return max(value, -(value)) }; return 1.0 }()) }(); _ = magnitude
        return float32((func() float64 { if copyFlip && value < 0.0 { return -magnitude }; return magnitude }()))
}


// throws Exception
func (this *GDShadowClones) Animate(state *GDInstructionState, factory *GDExtensionObjectList, count int, gap int, start float64, end float64, targetScale float64, scaleX bool, scaleY bool, angle bool, animation bool, frame bool, horizontal bool, vertical bool) {
        if count < 0 || gap < 0 || int64(count) * int64(max(gap, 1)) >= int64(Integer_MAX_VALUE) {
            panic(errors.New(JavaDesktopString("Invalid shadow history size")))
        }
        var source IGDObject = this.Owner.GDGameLayer_().GdObject; _ = source
        var size int = count * gap + 1; _ = size
        if this.History.Size() != size {
            this.History.Clear()
            this.Head = 0
            for i := int(0); i < size; i++ {
                var initial *Pose = NewPose(); _ = initial
                initial.Read(this.Owner)
                this.History.Add(initial)
            }
        }
        func() *Pose { value := any(this.History.Get(this.Head)); if value == nil { var zero *Pose; return zero }; return value.(*Pose) }().Read(this.Owner)
        this.Trim(count)
        var lastOpacity float64 = max(end, (start - end) / float64((count + 1))); _ = lastOpacity
        var lastScale float64 = max(targetScale, 1.0 / float64((count + 1))); _ = lastScale
        for i := int(0); i < count; i++ {
            var pose *Pose = func() *Pose { value := any(this.History.Get((this.Head + size - (i + 1) * gap) % size)); if value == nil { var zero *Pose; return zero }; return value.(*Pose) }(); _ = pose
            if this.Clones.Size() == i || func() IGDGameLayer { value := any(this.Clones.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }().IsDestroyed() {
                var next IGDGameLayer = factory.Create(state, pose.X, pose.Y, source.GDObject_().GdLayerName); _ = next
                if this.Clones.Size() == i {
                    this.Clones.Add(next)
                } else {
                    this.Owner.GDGameLayer_().LinkedGDGameLayerList.Remove(this.Clones.Set(i, next))
                }
                this.Owner.GDGameLayer_().LinkedGDGameLayerList.Add(next)
                next.GDGameLayer_().LinkedGDGameLayerList.Add(this.Owner)
                next.GDGameLayer_().GdObject.GDObject_().ZOrder = source.GDObject_().ZOrder - 1
                next.MoveDXYZ(0, 0, next.GDGameLayer_().GdObject.GDObject_().ZOrder - next.GetZP())
                state.UpdateDepth(next)
            }
            var clone IGDGameLayer = func() IGDGameLayer { value := any(this.Clones.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = clone
            var anyType IGDObject = clone.GDGameLayer_().GdObject; _ = anyType
            var ratio float64 = (float64(i) + 1.0) / float64(count); _ = ratio
            clone.SetPosition(pose.X, pose.Y, anyType.GDObject_().ZOrder)
            anyType.GDObject_().Opacity = float32((float64(source.GDObject_().Opacity) * (start * (1.0 - ratio) + lastOpacity * ratio)))
            anyType.GDObject_().ScaleX = GDShadowClones_Scale(pose.ScaleX, lastScale, ratio, scaleX, horizontal)
            anyType.GDObject_().ScaleY = GDShadowClones_Scale(pose.ScaleY, lastScale, ratio, scaleY, vertical)
            if angle {
                anyType.SetAngle(pose.Angle, clone)
            }
            if animation && anyType.SetAnimationByIndex(pose.Animation) {
                clone.ResetAnimation()
            }
            if frame {
                clone.PauseAnimation()
                clone.ChangeFrame(pose.Frame)
            }
            clone.UpdateGDObject(0)
        }
        this.Head = (this.Head + 1) % size
}

type Pose struct {
    X int
    Y int
    Angle int16
    ScaleX float32
    ScaleY float32
    Animation int
    Frame int
}


func (this *Pose) initFields() {
        
        
        
        
        
        
        
}

func NewPose() *Pose {
javaObject := new(Pose)
 return JavaInit_NewPose(javaObject, javaObject) }
func JavaInit_NewPose(this *Pose, javaSelf any) *Pose {
    
    this.initFields()
    return this
}
    

    func (this *Pose) Read(owner IGDGameLayer) {
owner = JavaDesktopDynamic(owner)

            var anyType IGDObject = owner.GDGameLayer_().GdObject; _ = anyType
            this.X = anyType.X()
            this.Y = anyType.Y()
            this.Angle = anyType.Angle()
            this.ScaleX = anyType.GDObject_().ScaleX
            this.ScaleY = anyType.GDObject_().ScaleY
            this.Animation = anyType.GDObject_().Animation
            this.Frame = owner.GetIndexedAnimationInterface().GetFrame()
    }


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

// Updates position relative to the layer's current position, including camera scrolling. 
type GDPositionTweens struct {
    LockObject any
    Active *ArrayList
    SceneTransitions *ArrayList
    CameraTransitions *ArrayList
    Completed *WeakHashMap[*GDObject, IHashSet]
}


func (this *GDPositionTweens) initFields() {
    this.LockObject = new(struct{})
    this.Active = NewArrayList()
    this.SceneTransitions = NewArrayList()
    this.CameraTransitions = NewArrayList()
    this.Completed = NewWeakHashMap()
}

func NewGDPositionTweens() *GDPositionTweens {
    this := &GDPositionTweens{}
    this.initFields()
    return this
}


func GDPositionTweens_Eased(t float64, easing string) float64 {
        var progress float64; _ = progress
        if ("swingFrom" == easing) || ("easeInBack" == easing) {
            progress = t * t * (2.70158 * t - 1.70158)
        } else if ("swingTo" == easing) || ("easeOutBack" == easing) {
            var u float64 = t - 1.0; _ = u
            progress = u * u * (2.70158 * u + 1.70158) + 1.0
        } else if ("bouncePast" == easing) {
            var center float64 = func() float64 { if t < 1.0 / 2.75 { return 0.0 }; return func() float64 { if t < 2.0 / 2.75 { return 1.5 }; return func() float64 { if t < 2.5 / 2.75 { return 2.25 }; return 2.625 }() }() }(); _ = center
            var distance float64 = 2.75 * t - center; _ = distance
            progress = func() float64 { if center == 0.0 { return distance * distance }; return (func() float64 { if center == 1.5 { return 1.25 }; return func() float64 { if center == 2.25 { return 1.0625 }; return 1.015625 }() }()) - distance * distance }()
        } else if ("easeOutQuad" == easing) {
            progress = t * (2.0 - t)
        } else if ("easeInOutQuad" == easing) {
            progress = func() float64 { if t < 0.5 { return 2.0 * t * t }; return 1.0 - 2.0 * (1.0 - t) * (1.0 - t) }()
        } else if ("easeInOutCubic" == easing) {
            progress = func() float64 { if t < 0.5 { return 4.0 * t * t * t }; return 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t) }()
        } else if ("easeInOutSine" == easing) {
            progress = (1.0 - math.Cos(float64(t * Math_PI))) / 2.0
        } else if ("easeOutSine" == easing) {
            progress = math.Sin(float64(t * Math_PI / 2.0))
        } else if ("easeOutExpo" == easing) {
            progress = func() float64 { if t >= 1.0 { return 1.0 }; return 1.0 - math.Pow(float64(2), float64(float64(-10) * t)) }()
        } else if ("easeOutCubic" == easing) {
            var inverse float64 = 1.0 - t; _ = inverse
            progress = 1.0 - inverse * inverse * inverse
        } else if ("easeInCirc" == easing) {
            progress = 1.0 - math.Sqrt(float64(max(0.0, 1.0 - t * t)))
        } else if ("easeInCubic" == easing) {
            progress = t * t * t
        } else {
            progress = t
        }
        return progress
}


func (this *GDPositionTweens) StartCamera(state *GDInstructionState, name string, layer string, x float64, y float64, easing string, duration int64) {
        { // synchronized (this.LockObject)
            for i := int(this.CameraTransitions.Size() - 1); i >= 0; i-- {
                var prior *CameraTransition = this.CameraTransitions.Get(i); _ = prior
                if Java_Equals(prior.Name, name) || Java_Equals(prior.Layer, layer) {
                    this.CameraTransitions.Remove(i)
                }
            }
            var camera *CameraTransition = NewCameraTransition(state, name, layer, x, y, easing, duration); _ = camera
            if !camera.Update(camera.Start) {
                this.CameraTransitions.Add(camera)
            }
        }
}


// throws Exception
func (this *GDPositionTweens) StartSceneVariable(scene *GDSceneGlobals, variables *GDInstructionVariables, name string, path string, target float64, easing string, start int64, duration int64) {
        { // synchronized (this.LockObject)
            for index := int(this.SceneTransitions.Size() - 1); index >= 0; index-- {
                if Java_Equals(this.SceneTransitions.Get(index).Name, name) {
                    this.SceneTransitions.Remove(index)
                }
            }
            var transition *SceneTransition = NewSceneTransition(scene, variables, name, path, target, easing, start, duration); _ = transition
            if !transition.Update(start) {
                this.SceneTransitions.Add(transition)
            }
        }
}


// throws Exception
func (this *GDPositionTweens) StartVariable(layer *GDGameLayer, name string, path string, variables *GDInstructionVariables, target float64, easing string, start int64, duration int64, destroy bool) {
        this.Schedule(NewVariableTransition(layer, name, path, variables, target, easing, start, duration, destroy))
}


// throws Exception
func (this *GDPositionTweens) Stop(layer *GDGameLayer, name string, finish bool) {
        { // synchronized (this.LockObject)
            for index := int(this.Active.Size() - 1); index >= 0; index-- {
                var item *GDPositionTweens_Transition = this.Active.Get(index); _ = item
                if item.Layer == layer && Java_Equals(item.Name, name) {
                    this.Active.Remove(index)
                    if finish && item.Update(item.Start + item.Duration) {
                        this.Complete(item)
                    }
                }
            }
        }
}


func (this *GDPositionTweens) Clear() {
        { // synchronized (this.LockObject)
            this.Active.Clear()
            this.SceneTransitions.Clear()
            this.CameraTransitions.Clear()
            this.Completed.Clear()
        }
}


func (this *GDPositionTweens) Finished(layer *GDGameLayer, name string) bool {
        { // synchronized (this.LockObject)
            return this.Completed.ContainsKey(layer.GdObject) && this.Completed.Get(layer.GdObject).Contains(name)
        }
    panic("unreachable")
}


// throws Exception
func (this *GDPositionTweens) Complete(transition *GDPositionTweens_Transition) {
        if transition.Layer.GdObject != transition.Owner || transition.Layer.IsDestroyed() {
            this.Completed.Remove(transition.Owner)
            return
        }
        if !this.Completed.ContainsKey(transition.Layer.GdObject) {
            this.Completed.Put(transition.Layer.GdObject, NewHashSet())
        }
        this.Completed.Get(transition.Layer.GdObject).Add(transition.Name)
}


func (this *GDPositionTweens) Progress(layer *GDGameLayer, name string, now int64) float64 {
        { // synchronized (this.LockObject)
            /* Otherwise - statement - ForEachStmt */
            return func() float64 { if this.Finished(layer, name) { return 1.0 }; return 0.0 }()
        }
    panic("unreachable")
}


func (this *GDPositionTweens) Playing(layer *GDGameLayer, name string) bool {
        { // synchronized (this.LockObject)
            /* Otherwise - statement - ForEachStmt */
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GDPositionTweens) Start(layer *GDGameLayer, name string, horizontal bool, target float64, easing string, now int64, duration int64, destroy bool) {
        this.Schedule(NewGDPositionTweens_Transition(layer, name, horizontal, target, easing, now, duration, destroy))
}


// throws Exception
func (this *GDPositionTweens) StartSize(layer *GDGameLayer, name string, width bool, target float64, easing string, now int64, duration int64, destroy bool) {
        var item *GDPositionTweens_Transition = NewGDPositionTweens_Transition(layer, name, width, target, easing, now, duration, destroy); _ = item
        item.Resizing = true
        item.InitialSize = func() any { if width { return layer.GdObject.Width }; return layer.GdObject.Height }()
        item.Distance = target - float64(item.InitialSize)
        this.Schedule(item)
}


// throws Exception
func (this *GDPositionTweens) StartOpacity(layer *GDGameLayer, name string, target float64, easing string, now int64, duration int64, destroy bool) {
        var transition *GDPositionTweens_Transition = NewGDPositionTweens_Transition(layer, name, true, layer.GetXP(), easing, now, duration, destroy); _ = transition
        transition.Alpha = true
        transition.InitialOpacity = layer.GdObject.Opacity
        transition.Distance = max(0, min(255.0, target)) - transition.InitialOpacity
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) StartScale(layer *GDGameLayer, name string, x float64, y float64, easing string, now int64, duration int64, destroy bool) {
        var transition *GDPositionTweens_Transition = NewGDPositionTweens_Transition(layer, name, true, layer.GetXP(), easing, now, duration, destroy); _ = transition
        transition.Scaling = true
        transition.InitialScaleX = layer.GdObject.ScaleX
        transition.InitialScaleY = layer.GdObject.ScaleY
        transition.Distance = x - float64(transition.InitialScaleX)
        transition.OtherDistance = y - float64(transition.InitialScaleY)
        layer.SetScalable()
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) StartAngle(layer *GDGameLayer, name string, target float64, easing string, now int64, duration int64, destroy bool) {
        var transition *GDPositionTweens_Transition = NewGDPositionTweens_Transition(layer, name, true, layer.GetXP(), easing, now, duration, destroy); _ = transition
        transition.Angular = true
        transition.InitialAngle = layer.GdObject.Angle()
        transition.Distance = target - float64(transition.InitialAngle)
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) StartPosition(layer *GDGameLayer, name string, x float64, y float64, easing string, now int64, duration int64, destroy bool) {
        var transition *GDPositionTweens_Transition = NewGDPositionTweens_Transition(layer, name, true, x, easing, now, duration, destroy); _ = transition
        transition.OtherDistance = y - float64(layer.GetYP())
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) Schedule(next *GDPositionTweens_Transition) {
        { // synchronized (this.LockObject)
            for index := int(this.Active.Size() - 1); index >= 0; index-- {
                var item *GDPositionTweens_Transition = this.Active.Get(index); _ = item
                if item.Layer == next.Layer && Java_Equals(item.Name, next.Name) {
                    this.Active.Remove(index)
                }
            }
            if this.Completed.ContainsKey(next.Layer.GdObject) {
                this.Completed.Get(next.Layer.GdObject).Remove(next.Name)
            }
            if next.Update(next.Start) {
                this.Complete(next)
            } else {
                this.Active.Add(next)
            }
        }
}


// throws Exception
func (this *GDPositionTweens) Update(now int64) {
        { // synchronized (this.LockObject)
            for index := int(this.CameraTransitions.Size() - 1); index >= 0; index-- {
                if this.CameraTransitions.Get(index).Update(now) {
                    this.CameraTransitions.Remove(index)
                }
            }
            for index := int(this.SceneTransitions.Size() - 1); index >= 0; index-- {
                if this.SceneTransitions.Get(index).Update(now) {
                    this.SceneTransitions.Remove(index)
                }
            }
            for index := int(this.Active.Size() - 1); index >= 0; index-- {
                var transition *GDPositionTweens_Transition = this.Active.Get(index); _ = transition
                if transition.Update(now) {
                    this.Active.Remove(index)
                    this.Complete(transition)
                }
            }
        }
}

type CameraTransition struct {
    State *GDInstructionState
    Name string
    Layer string
    Easing string
    FromX int
    FromY int
    ToX float64
    ToY float64
    Start int64
    Duration int64
}


func (this *CameraTransition) initFields() {
        
        
        
        
        
        
        
        
        
        
}
    

    func NewCameraTransition(state *GDInstructionState, name string, layer string, x float64, y float64, easing string, duration int64) *CameraTransition {
        this := &CameraTransition{}
        this.initFields()
            this.State = state
            this.Name = name
            this.Layer = layer
            this.Easing = easing
            this.FromX = state.CameraLeft(layer)
            this.FromY = state.CameraTop(layer)
            this.ToX = x
            this.ToY = y
            this.Start = state.SceneTime()
            this.Duration = duration
        return this
    }
    

    func (this *CameraTransition) Update(now int64) bool {
            var t float64 = float64(func() int { if this.Duration <= 0 { return 1 }; return max(0, min(1.0, float64((now - this.Start)) / float64(this.Duration))) }()); _ = t
            var progress float64 = func() float64 { if t >= 1.0 { return 1 }; return GDPositionTweens_Eased(t, this.Easing) }(); _ = progress
            this.State.CenterWorldView(this.Layer, int(int64(math.Floor(float64(float64(this.FromX) + (this.ToX - float64(this.FromX)) * progress) + 0.5))), int(int64(math.Floor(float64(float64(this.FromY) + (this.ToY - float64(this.FromY)) * progress) + 0.5))))
            return t >= 1.0
    }

type SceneTransition struct {
    Scene *GDSceneGlobals
    Variables *GDInstructionVariables
    Name string
    Path string
    Easing string
    Initial float64
    Target float64
    Start int64
    Duration int64
}


func (this *SceneTransition) initFields() {
        
        
        
        
        
        
        
        
        
}
    

    func NewSceneTransition(scene *GDSceneGlobals, variables *GDInstructionVariables, name string, path string, target float64, easing string, start int64, duration int64) *SceneTransition {
        this := &SceneTransition{}
        this.initFields()
            this.Scene = scene
            this.Variables = variables
            this.Name = name
            this.Path = path
            this.Target = target
            this.Easing = easing
            this.Start = start
            this.Duration = duration
            var value any = variables.Get(scene, path); _ = value
            this.Initial = func() float64 { if Java_IsNumber(value) { return Java_NumberDoubleValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }())) }; return 0.0 }()
        return this
    }
    

    // throws Exception
    func (this *SceneTransition) Update(now int64) bool {
            var t float64 = float64(func() int { if this.Duration <= 0 { return 1 }; return min(1, max(0.0, float64((now - this.Start)) / float64(this.Duration))) }()); _ = t
            var value float64 = func() float64 { if t >= 1.0 { return this.Target }; return this.Initial + (this.Target - this.Initial) * float64(GDPositionTweens_Eased(t, this.Easing)) }(); _ = value
            this.Variables.Set(this.Scene, this.Path, value)
            return t >= 1.0
    }

type GDPositionTweens_Transition struct {
    Layer *GDGameLayer
    Owner *GDObject
    Name string
    Horizontal bool
    Distance float64
    Angular bool
    Resizing bool
    Scaling bool
    InitialScaleX float32
    InitialScaleY float32
    InitialSize int
    Alpha bool
    InitialOpacity float32
    InitialAngle int
    Easing string
    Start int64
    Duration int64
    Destroy bool
    Advanced int
    OtherDistance float64
    OtherAdvanced int
}


func (this *GDPositionTweens_Transition) initFields() {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
}
    

    func NewGDPositionTweens_Transition(layer *GDGameLayer, name string, horizontal bool, target float64, easing string, start int64, duration int64, destroy bool) *GDPositionTweens_Transition {
        this := &GDPositionTweens_Transition{}
        this.initFields()
            this.Layer = layer
            this.Owner = layer.GdObject
            this.Name = name
            this.Horizontal = horizontal
            this.Distance = target - (func() any { if horizontal { return layer.GetXP() }; return layer.GetYP() }())
            this.Easing = easing
            this.Start = start
            this.Duration = duration
            this.Destroy = destroy
        return this
    }
    

    func (this *GDPositionTweens_Transition) Progress(now int64) float64 {
            return func() float64 { if this.Duration <= 0 { return 1.0 }; return float64(max(0, min(1.0, float64((now - this.Start)) / float64(this.Duration)))) }()
    }
    

    // throws Exception
    func (this *GDPositionTweens_Transition) Update(now int64) bool {
            if this.Layer.GdObject != this.Owner || this.Layer.IsDestroyed() {
                return true
            }
            var t float64 = this.Progress(now); _ = t
            this.Apply(GDPositionTweens_Eased(t, this.Easing))
            if t >= 1.0 && this.Destroy {
                this.Layer.SetDestroyed(true)
            }
            return t >= 1.0
    }
    

    // throws Exception
    func (this *GDPositionTweens_Transition) Apply(progress float64) {
            var amount int = int(int64(math.Floor(float64(this.Distance * progress) + 0.5))); _ = amount
            var delta int = amount - this.Advanced; _ = delta
            this.Advanced = amount
            var otherAmount int = int(int64(math.Floor(float64(this.OtherDistance * progress) + 0.5))); _ = otherAmount
            var otherDelta int = otherAmount - this.OtherAdvanced; _ = otherDelta
            this.OtherAdvanced = otherAmount
            if this.Scaling {
                this.Owner.ScaleX = float32((float64(this.InitialScaleX) + this.Distance * progress))
                this.Owner.ScaleY = float32((float64(this.InitialScaleY) + this.OtherDistance * progress))
                this.Layer.UpdateGDObject(0)
            } else if this.Resizing {
                var dimension int = max(0, this.InitialSize + amount); _ = dimension
                this.Layer.GdObject.UpdateSize(func() any { if this.Horizontal { return dimension }; return this.Layer.GdObject.Width }(), func() any { if this.Horizontal { return this.Layer.GdObject.Height }; return dimension }())
                this.Layer.UpdateSize()
            } else if this.Alpha {
                this.Layer.GdObject.Opacity = float32((float64(this.InitialOpacity) + this.Distance * progress))
                this.Layer.UpdateGDObject(0)
            } else if this.Angular {
                if delta != 0 {
                    this.Layer.GdObject.SetAngle(int16((this.InitialAngle + amount)), this.Layer)
                }
            } else if delta != 0 || otherDelta != 0 {
                this.Layer.SetPosition(this.Layer.GetXP() + (func() int { if this.Horizontal { return delta }; return otherDelta }()), this.Layer.GetYP() + (func() int { if this.Horizontal { return otherDelta }; return delta }()), this.Layer.GetZP())
                this.Layer.UpdateGDObject(0)
            }
    }

type VariableTransition struct {
    GDPositionTweens_Transition
    Variables *GDInstructionVariables
    Path string
    Initial float64
    Target float64
}


func (this *VariableTransition) initFields() {
        
        
        
        
}
    

    func NewVariableTransition(layer *GDGameLayer, name string, path string, variables *GDInstructionVariables, target float64, easing string, start int64, duration int64, destroy bool) *VariableTransition {
        this := &VariableTransition{}
            this.GDPositionTweens_Transition = *NewGDPositionTweens_Transition(layer, name, true, layer.GetXP(), easing, start, duration, destroy)
            this.initFields()
            this.Variables = variables
            this.Path = path
            this.Target = target
            var value any = variables.Get(this.Owner, path); _ = value
            this.Initial = func() float64 { if Java_IsNumber(value) { return Java_NumberDoubleValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }())) }; return 0.0 }()
        return this
    }
    

    // throws Exception
    func (this *VariableTransition) Apply(progress float64) {
            this.Variables.Set(this.Owner, this.Path, func() float64 { if progress == 1.0 { return this.Target }; return this.Initial + (this.Target - this.Initial) * progress }())
    }


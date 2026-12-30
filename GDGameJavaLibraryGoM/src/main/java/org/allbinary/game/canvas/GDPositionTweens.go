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
    Completed *JavaTypedMap[IGDObject, IHashSet]
}


func (this *GDPositionTweens) initFields() {
    this.LockObject = new(struct{})
    this.Active = NewArrayList()
    this.SceneTransitions = NewArrayList()
    this.CameraTransitions = NewArrayList()
    this.Completed = NewJavaTypedMap[IGDObject, IHashSet]()
}

func NewGDPositionTweens() *GDPositionTweens {
javaObject := new(GDPositionTweens)
 return JavaInit_NewGDPositionTweens(javaObject, javaObject) }
func JavaInit_NewGDPositionTweens(this *GDPositionTweens, javaSelf any) *GDPositionTweens {
    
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
                var prior *CameraTransition = func() *CameraTransition { value := any(this.CameraTransitions.Get(i)); if value == nil { var zero *CameraTransition; return zero }; return value.(*CameraTransition) }(); _ = prior
                if (prior.Name == name) || (prior.Layer == layer) {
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
func (this *GDPositionTweens) StartSceneVariable(scene IGDSceneGlobals, variables *GDInstructionVariables, name string, path string, target float64, easing string, start int64, duration int64) {
scene = JavaDesktopDynamic(scene)

        { // synchronized (this.LockObject)
            for index := int(this.SceneTransitions.Size() - 1); index >= 0; index-- {
                if (Java_CollectionValue[*SceneTransition](this.SceneTransitions.Get(index)).Name == name) {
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
func (this *GDPositionTweens) StartVariable(layer IGDGameLayer, name string, path string, variables *GDInstructionVariables, target float64, easing string, start int64, duration int64, destroy bool) {
layer = JavaDesktopDynamic(layer)

        this.Schedule(NewVariableTransition(layer, name, path, variables, target, easing, start, duration, destroy))
}


// throws Exception
func (this *GDPositionTweens) Stop(layer IGDGameLayer, name string, finish bool) {
layer = JavaDesktopDynamic(layer)

        { // synchronized (this.LockObject)
            for index := int(this.Active.Size() - 1); index >= 0; index-- {
                var item ITransition = func() ITransition { value := any(this.Active.Get(index)); if value == nil { var zero ITransition; return zero }; return value.(ITransition) }(); _ = item
                if item.Transition_().Layer == layer && (item.Transition_().Name == name) {
                    this.Active.Remove(index)
                    if finish && item.Update(item.Transition_().Start + item.Transition_().Duration) {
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


func (this *GDPositionTweens) Finished(layer IGDGameLayer, name string) bool {
layer = JavaDesktopDynamic(layer)

        { // synchronized (this.LockObject)
            return this.Completed.ContainsKey(layer.GDGameLayer_().GdObject) && this.Completed.Get(layer.GDGameLayer_().GdObject).Contains(name)
        }
    panic("unreachable")
}


// throws Exception
func (this *GDPositionTweens) Complete(transition ITransition) {
transition = JavaDesktopDynamic(transition)

        if transition.Transition_().Layer.GDGameLayer_().GdObject != transition.Transition_().Owner || transition.Transition_().Layer.IsDestroyed() {
            this.Completed.Hashtable.Remove(transition.Transition_().Owner)
            return
        }
        if !this.Completed.ContainsKey(transition.Transition_().Layer.GDGameLayer_().GdObject) {
            this.Completed.Put(transition.Transition_().Layer.GDGameLayer_().GdObject, NewHashSet())
        }
        this.Completed.Get(transition.Transition_().Layer.GDGameLayer_().GdObject).Add(transition.Transition_().Name)
}


func (this *GDPositionTweens) Progress(layer IGDGameLayer, name string, now int64) float64 {
layer = JavaDesktopDynamic(layer)

        { // synchronized (this.LockObject)
            for item := range Java_DesktopRange[ITransition](this.Active) { _ = item;
                if item.Transition_().Layer == layer && item.Transition_().Owner == layer.GDGameLayer_().GdObject && (item.Transition_().Name == name) {
                    return item.Progress(now)
                }
            }
            return func() float64 { if this.Finished(layer, name) { return 1.0 }; return 0.0 }()
        }
    panic("unreachable")
}


func (this *GDPositionTweens) Playing(layer IGDGameLayer, name string) bool {
layer = JavaDesktopDynamic(layer)

        { // synchronized (this.LockObject)
            for item := range Java_DesktopRange[ITransition](this.Active) { _ = item;
                if item.Transition_().Layer == layer && item.Transition_().Owner == layer.GDGameLayer_().GdObject && (item.Transition_().Name == name) {
                    return true
                }
            }
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GDPositionTweens) Start(layer IGDGameLayer, name string, horizontal bool, target float64, easing string, now int64, duration int64, destroy bool) {
layer = JavaDesktopDynamic(layer)

        this.Schedule(NewTransition(layer, name, horizontal, target, easing, now, duration, destroy))
}


// throws Exception
func (this *GDPositionTweens) StartSize(layer IGDGameLayer, name string, width bool, target float64, easing string, now int64, duration int64, destroy bool) {
layer = JavaDesktopDynamic(layer)

        var item ITransition = NewTransition(layer, name, width, target, easing, now, duration, destroy); _ = item
        item.Transition_().Resizing = true
        item.Transition_().InitialSize = func() int { if width { return layer.GDGameLayer_().GdObject.GDObject_().Width }; return layer.GDGameLayer_().GdObject.GDObject_().Height }()
        item.Transition_().Distance = target - float64(item.Transition_().InitialSize)
        this.Schedule(item)
}


// throws Exception
func (this *GDPositionTweens) StartOpacity(layer IGDGameLayer, name string, target float64, easing string, now int64, duration int64, destroy bool) {
layer = JavaDesktopDynamic(layer)

        var transition ITransition = NewTransition(layer, name, true, float64(layer.GetXP()), easing, now, duration, destroy); _ = transition
        transition.Transition_().Alpha = true
        transition.Transition_().InitialOpacity = layer.GDGameLayer_().GdObject.GDObject_().Opacity
        transition.Transition_().Distance = max(0.0, min(255.0, target)) - float64(transition.Transition_().InitialOpacity)
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) StartScale(layer IGDGameLayer, name string, x float64, y float64, easing string, now int64, duration int64, destroy bool) {
layer = JavaDesktopDynamic(layer)

        var transition ITransition = NewTransition(layer, name, true, float64(layer.GetXP()), easing, now, duration, destroy); _ = transition
        transition.Transition_().Scaling = true
        transition.Transition_().InitialScaleX = layer.GDGameLayer_().GdObject.GDObject_().ScaleX
        transition.Transition_().InitialScaleY = layer.GDGameLayer_().GdObject.GDObject_().ScaleY
        transition.Transition_().Distance = x - float64(transition.Transition_().InitialScaleX)
        transition.Transition_().OtherDistance = y - float64(transition.Transition_().InitialScaleY)
        layer.SetScalable()
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) StartAngle(layer IGDGameLayer, name string, target float64, easing string, now int64, duration int64, destroy bool) {
layer = JavaDesktopDynamic(layer)

        var transition ITransition = NewTransition(layer, name, true, float64(layer.GetXP()), easing, now, duration, destroy); _ = transition
        transition.Transition_().Angular = true
        transition.Transition_().InitialAngle = int(layer.GDGameLayer_().GdObject.Angle())
        transition.Transition_().Distance = target - float64(transition.Transition_().InitialAngle)
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) StartPosition(layer IGDGameLayer, name string, x float64, y float64, easing string, now int64, duration int64, destroy bool) {
layer = JavaDesktopDynamic(layer)

        var transition ITransition = NewTransition(layer, name, true, x, easing, now, duration, destroy); _ = transition
        transition.Transition_().OtherDistance = y - float64(layer.GetYP())
        this.Schedule(transition)
}


// throws Exception
func (this *GDPositionTweens) Schedule(next ITransition) {
next = JavaDesktopDynamic(next)

        { // synchronized (this.LockObject)
            for index := int(this.Active.Size() - 1); index >= 0; index-- {
                var item ITransition = func() ITransition { value := any(this.Active.Get(index)); if value == nil { var zero ITransition; return zero }; return value.(ITransition) }(); _ = item
                if item.Transition_().Layer == next.Transition_().Layer && (item.Transition_().Name == next.Transition_().Name) {
                    this.Active.Remove(index)
                }
            }
            if this.Completed.ContainsKey(next.Transition_().Layer.GDGameLayer_().GdObject) {
                this.Completed.Get(next.Transition_().Layer.GDGameLayer_().GdObject).Remove(next.Transition_().Name)
            }
            if next.Update(next.Transition_().Start) {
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
                if Java_CollectionValue[*CameraTransition](this.CameraTransitions.Get(index)).Update(now) {
                    this.CameraTransitions.Remove(index)
                }
            }
            for index := int(this.SceneTransitions.Size() - 1); index >= 0; index-- {
                if Java_CollectionValue[*SceneTransition](this.SceneTransitions.Get(index)).Update(now) {
                    this.SceneTransitions.Remove(index)
                }
            }
            for index := int(this.Active.Size() - 1); index >= 0; index-- {
                var transition ITransition = func() ITransition { value := any(this.Active.Get(index)); if value == nil { var zero ITransition; return zero }; return value.(ITransition) }(); _ = transition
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
javaObject := new(CameraTransition)
 return JavaInit_NewCameraTransition(javaObject, javaObject, state, name, layer, x, y, easing, duration) }
func JavaInit_NewCameraTransition(this *CameraTransition, javaSelf any, state *GDInstructionState, name string, layer string, x float64, y float64, easing string, duration int64) *CameraTransition {
        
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
            var t float64 = func() float64 { if this.Duration <= 0 { return 1.0 }; return max(0.0, min(1.0, float64((now - this.Start)) / float64(this.Duration))) }(); _ = t
            var progress float64 = func() float64 { if t >= 1.0 { return 1.0 }; return GDPositionTweens_Eased(t, this.Easing) }(); _ = progress
            this.State.CenterWorldView(this.Layer, int(int64(math.Floor(float64(float64(this.FromX) + (this.ToX - float64(this.FromX)) * progress) + 0.5))), int(int64(math.Floor(float64(float64(this.FromY) + (this.ToY - float64(this.FromY)) * progress) + 0.5))))
            return t >= 1.0
    }

type SceneTransition struct {
    Scene IGDSceneGlobals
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
    

    func NewSceneTransition(scene IGDSceneGlobals, variables *GDInstructionVariables, name string, path string, target float64, easing string, start int64, duration int64) *SceneTransition {
scene = JavaDesktopDynamic(scene)

javaObject := new(SceneTransition)
 return JavaInit_NewSceneTransition(javaObject, javaObject, scene, variables, name, path, target, easing, start, duration) }
func JavaInit_NewSceneTransition(this *SceneTransition, javaSelf any, scene IGDSceneGlobals, variables *GDInstructionVariables, name string, path string, target float64, easing string, start int64, duration int64) *SceneTransition {
scene = JavaDesktopDynamic(scene)

        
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
            var t float64 = func() float64 { if this.Duration <= 0 { return 1.0 }; return min(1.0, max(0.0, float64((now - this.Start)) / float64(this.Duration))) }(); _ = t
            var value float64 = func() float64 { if t >= 1.0 { return this.Target }; return this.Initial + (this.Target - this.Initial) * GDPositionTweens_Eased(t, this.Easing) }(); _ = value
            this.Variables.Set(this.Scene, this.Path, value)
            return t >= 1.0
    }

type Transition struct {
javaDesktopSelf any

    Layer IGDGameLayer
    Owner IGDObject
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

// The Java class Transition has subclasses so its variables are this interface
type ITransition interface {
    Transition_() *Transition
    Progress(now int64) float64
    Update(now int64) bool
    Apply(progress float64)
}

func (this *Transition) Transition_() *Transition {
    return this
}


func (this *Transition) initFields() {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
}
    

    func NewTransition(layer IGDGameLayer, name string, horizontal bool, target float64, easing string, start int64, duration int64, destroy bool) *Transition {
layer = JavaDesktopDynamic(layer)

javaObject := new(Transition)
 return JavaInit_NewTransition(javaObject, javaObject, layer, name, horizontal, target, easing, start, duration, destroy) }
func JavaInit_NewTransition(this *Transition, javaSelf any, layer IGDGameLayer, name string, horizontal bool, target float64, easing string, start int64, duration int64, destroy bool) *Transition {
this.javaDesktopSelf = javaSelf

layer = JavaDesktopDynamic(layer)

        
        this.initFields()
            this.Layer = layer
            this.Owner = layer.GDGameLayer_().GdObject
            this.Name = name
            this.Horizontal = horizontal
            this.Distance = target - float64((func() int { if horizontal { return layer.GetXP() }; return layer.GetYP() }()))
            this.Easing = easing
            this.Start = start
            this.Duration = duration
            this.Destroy = destroy
        return this
    }
    

    func (this *Transition) Progress(now int64) float64 {
            return func() float64 { if this.Duration <= 0 { return 1.0 }; return max(0.0, min(1.0, float64((now - this.Start)) / float64(this.Duration))) }()
    }
    

    // throws Exception
    func (this *Transition) Update(now int64) bool {
            if this.Layer.GDGameLayer_().GdObject != this.Owner || this.Layer.IsDestroyed() {
                return true
            }
            var t float64 = this.Progress(now); _ = t
            JavaDesktopDynamic[ITransition](this).Apply(GDPositionTweens_Eased(t, this.Easing))
            if t >= 1.0 && this.Destroy {
                this.Layer.SetDestroyed(true)
            }
            return t >= 1.0
    }
    

    // throws Exception
    func (this *Transition) Apply(progress float64) {
            var amount int = int(int64(math.Floor(float64(this.Distance * progress) + 0.5))); _ = amount
            var delta int = amount - this.Advanced; _ = delta
            this.Advanced = amount
            var otherAmount int = int(int64(math.Floor(float64(this.OtherDistance * progress) + 0.5))); _ = otherAmount
            var otherDelta int = otherAmount - this.OtherAdvanced; _ = otherDelta
            this.OtherAdvanced = otherAmount
            if this.Scaling {
                this.Owner.GDObject_().ScaleX = float32((float64(this.InitialScaleX) + this.Distance * progress))
                this.Owner.GDObject_().ScaleY = float32((float64(this.InitialScaleY) + this.OtherDistance * progress))
                this.Layer.UpdateGDObject(0)
            } else if this.Resizing {
                var dimension int = max(0, this.InitialSize + amount); _ = dimension
                this.Layer.GDGameLayer_().GdObject.UpdateSize(func() int { if this.Horizontal { return dimension }; return this.Layer.GDGameLayer_().GdObject.GDObject_().Width }(), func() int { if this.Horizontal { return this.Layer.GDGameLayer_().GdObject.GDObject_().Height }; return dimension }())
                this.Layer.UpdateSize()
            } else if this.Alpha {
                this.Layer.GDGameLayer_().GdObject.GDObject_().Opacity = float32((float64(this.InitialOpacity) + this.Distance * progress))
                this.Layer.UpdateGDObject(0)
            } else if this.Angular {
                if delta != 0 {
                    this.Layer.GDGameLayer_().GdObject.SetAngle(int16((this.InitialAngle + amount)), this.Layer)
                }
            } else if delta != 0 || otherDelta != 0 {
                this.Layer.SetPosition(this.Layer.GetXP() + (func() int { if this.Horizontal { return delta }; return otherDelta }()), this.Layer.GetYP() + (func() int { if this.Horizontal { return otherDelta }; return delta }()), this.Layer.GetZP())
                this.Layer.UpdateGDObject(0)
            }
    }

type VariableTransition struct {
    Transition
    Variables *GDInstructionVariables
    Path string
    Initial float64
    Target float64
}


func (this *VariableTransition) initFields() {
        
        
        
        
}
    

    func NewVariableTransition(layer IGDGameLayer, name string, path string, variables *GDInstructionVariables, target float64, easing string, start int64, duration int64, destroy bool) *VariableTransition {
layer = JavaDesktopDynamic(layer)

javaObject := new(VariableTransition)
 return JavaInit_NewVariableTransition(javaObject, javaObject, layer, name, path, variables, target, easing, start, duration, destroy) }
func JavaInit_NewVariableTransition(this *VariableTransition, javaSelf any, layer IGDGameLayer, name string, path string, variables *GDInstructionVariables, target float64, easing string, start int64, duration int64, destroy bool) *VariableTransition {
layer = JavaDesktopDynamic(layer)

        
            JavaInit_NewTransition(&this.Transition, javaSelf, layer, name, true, float64(layer.GetXP()), easing, start, duration, destroy)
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


func (this *Transition) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *Transition) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }

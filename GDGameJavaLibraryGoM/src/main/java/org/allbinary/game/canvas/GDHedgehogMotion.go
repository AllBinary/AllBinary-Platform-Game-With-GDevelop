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

// Fixed-step ground and air motion on a Tiled polygon profile. 
type GDHedgehogMotion struct {
    Bodies *JavaTypedMap[IGDGameLayer, *GDHedgehogMotion_Body]
}


func (this *GDHedgehogMotion) initFields() {
    this.Bodies = NewJavaTypedMap[IGDGameLayer, *GDHedgehogMotion_Body]()
}

func NewGDHedgehogMotion() *GDHedgehogMotion {
javaObject := new(GDHedgehogMotion)
 return JavaInit_NewGDHedgehogMotion(javaObject, javaObject) }
func JavaInit_NewGDHedgehogMotion(this *GDHedgehogMotion, javaSelf any) *GDHedgehogMotion {
    
    this.initFields()
    return this
}


func (this *GDHedgehogMotion) Body(layer IGDGameLayer) *GDHedgehogMotion_Body {
layer = JavaDesktopDynamic(layer)

        if !this.Bodies.ContainsKey(layer) {
            this.Bodies.Put(layer, NewGDHedgehogMotion_Body(layer))
        }
        return this.Bodies.Get(layer)
}


func (this *GDHedgehogMotion) Reset() {
        this.Bodies.Clear()
}


func (this *GDHedgehogMotion) Control(layer IGDGameLayer, control string) {
layer = JavaDesktopDynamic(layer)

        var body *GDHedgehogMotion_Body = this.Body(layer); _ = body
        if ("Left" == control) {
            body.Left = true
        } else if ("Right" == control) {
            body.Right = true
        } else if ("Jump" == control) {
            body.Jump = true
        }
}


func GDHedgehogMotion_Approach(value float64, target float64, change float64) float64 {
        return func() float64 { if value < target { return min(target, value + change) }; return max(target, value - change) }()
}


// throws Exception
func (this *GDHedgehogMotion) Step(layer IGDGameLayer, state *GDInstructionState, profile *GDHedgehogMotion_Profile, milliseconds int64, name string, controls bool, gravity float64, jump float64, maxSpeed float64, fallLimit float64, acceleration float64, airAcceleration float64, friction float64, braking float64, jumpReducer float64, originToFoot float64, sensor float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDHedgehogMotion_Body = this.Body(layer); _ = body
        var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
        var foot float64 = float64(anyType.GDObject_().Height); _ = foot
        if controls {
            body.Left = body.Left || (state.Held("Left"))
            body.Right = body.Right || (state.Held("Right"))
            body.Jump = body.Jump || (state.Held("Space"))
        }
        if int64(math.Floor(float64(body.X) + 0.5)) != int64(layer.GetXP()) || int64(math.Floor(float64(body.Y) + 0.5)) != int64(layer.GetYP()) {
            body.X = float64(layer.GetXP())
            body.Y = float64(layer.GetYP())
            body.Grounded = false
        }
        if !body.Placed {
            body.Y -= foot - originToFoot
            body.Placed = true
        }
        var direction int = (func() int { if body.Right { return 1 }; return 0 }()) - (func() int { if body.Left { return 1 }; return 0 }()); _ = direction
        if !body.Jump && body.PreviousJump && body.Vy < -jump * jumpReducer {
            body.Vy = -jump * jumpReducer
        }
        var steps int = max(1, int(math.Ceil(float64(float64(min(100, milliseconds)) / 8.0)))); _ = steps
        var dt float64 = float64(min(100, milliseconds)) * 0.001 / float64(steps); _ = dt
        for i := int(0); i < steps; i++ {
            var bottom float64 = body.Y + foot; _ = bottom
            var rate float64 = func() float64 { if body.Grounded { return (func() float64 { if direction == 0 { return friction }; return (func() float64 { if body.Vx * float64(direction) < 0.0 { return braking }; return acceleration }()) }()) }; return airAcceleration }(); _ = rate
            if direction != 0 || body.Grounded {
                body.Vx = GDHedgehogMotion_Approach(body.Vx, float64(direction) * maxSpeed, rate * dt)
            }
            if body.Grounded && body.Jump && !body.PreviousJump {
                body.Vy = -jump
                body.Grounded = false
            }
            var dx float64 = body.Vx * dt; _ = dx
            body.X += dx
            body.Vy = min(fallLimit, body.Vy + gravity * dt)
            var dy float64 = body.Vy * dt; _ = dy
            var snap float64 = func() float64 { if body.Grounded { return max(3.0, max(dx, -(dx)) + 1.0) }; return 1.0 }(); _ = snap
            var surface float64 = profile.Support(body.X + sensor, bottom, snap, max(snap, dy)); _ = surface
            if body.Vy >= 0.0 && Double_IsFinite(surface) {
                body.Y = surface - foot
                body.Vy = 0.0
                body.Grounded = true
            } else {
                body.Grounded = false
                body.Y += dy
            }
        }
        anyType.SetX(int(int64(math.Floor(float64(body.X) + 0.5))))
        anyType.SetY(int(int64(math.Floor(float64(body.Y) + 0.5))))
        layer.UpdatePosition()
        var prefix string = "__behavior." + name + "."; _ = prefix
        state.Variables.Set(anyType, prefix + "GroundSpeed", body.Vx)
        state.Variables.Set(anyType, prefix + "SpeedX", body.Vx)
        state.Variables.Set(anyType, prefix + "SpeedY", body.Vy)
        state.Variables.Set(anyType, prefix + "IsOnFloor", body.Grounded)
        state.Variables.Set(anyType, prefix + "IsJumping", !body.Grounded && body.Vy < 0.0)
        state.Variables.Set(anyType, prefix + "IsLeftKeyPressed", body.Left)
        state.Variables.Set(anyType, prefix + "IsRightKeyPressed", body.Right)
        body.PreviousJump = body.Jump
        body.Left = false
        body.Right = false
        body.Jump = false
}

type GDHedgehogMotion_Body struct {
    X float64
    Y float64
    Vx float64
    Vy float64
    Grounded bool
    Placed bool
    Left bool
    Right bool
    Jump bool
    PreviousJump bool
}


func (this *GDHedgehogMotion_Body) initFields() {
        
        
        
        
        
        
        
        
        
        
}
    

    func NewGDHedgehogMotion_Body(layer IGDGameLayer) *GDHedgehogMotion_Body {
layer = JavaDesktopDynamic(layer)

javaObject := new(GDHedgehogMotion_Body)
 return JavaInit_NewGDHedgehogMotion_Body(javaObject, javaObject, layer) }
func JavaInit_NewGDHedgehogMotion_Body(this *GDHedgehogMotion_Body, javaSelf any, layer IGDGameLayer) *GDHedgehogMotion_Body {
layer = JavaDesktopDynamic(layer)

        
        this.initFields()
            this.X = float64(layer.GetXP())
            this.Y = float64(layer.GetYP())
        return this
    }

type GDHedgehogMotion_Profile struct {
    Edges *ArrayList
}


func (this *GDHedgehogMotion_Profile) initFields() {
        this.Edges = NewArrayList()
}
    

    func NewGDHedgehogMotion_Profile(encoded string) *GDHedgehogMotion_Profile {
javaObject := new(GDHedgehogMotion_Profile)
 return JavaInit_NewGDHedgehogMotion_Profile(javaObject, javaObject, encoded) }
func JavaInit_NewGDHedgehogMotion_Profile(this *GDHedgehogMotion_Profile, javaSelf any, encoded string) *GDHedgehogMotion_Profile {
        
        this.initFields()
            var index int = 0; _ = index
            for index < len(encoded) {
                var edge []int = make([]int, 4); _ = edge
                for i := int(0); i < len(edge); i++ {
                    var end int = Java_StringIndexOf(encoded, string(','), index); _ = end
                    edge[i] = Java_ParseInt(encoded[index:end])
                    index = end + 1
                }
                this.Edges.Add(edge)
            }
        return this
    }
    

    func (this *GDHedgehogMotion_Profile) Support(x float64, bottom float64, above float64, below float64) float64 {
            var nearest float64 = float64(Double_POSITIVE_INFINITY); _ = nearest
            for i := int(0); i < this.Edges.Size(); i++ {
                var edge []int = Java_CollectionValue[[]int](this.Edges.Get(i)); _ = edge
                if x < float64(edge[0]) || x >= float64(edge[2]) {
                    continue
                }
                var y float64 = float64(edge[1]) + (x - float64(edge[0])) * float64((edge[3] - edge[1])) / float64((edge[2] - edge[0])); _ = y
                if bottom - above <= y && y <= bottom + below {
                    nearest = min(nearest, y)
                }
            }
            return nearest
    }


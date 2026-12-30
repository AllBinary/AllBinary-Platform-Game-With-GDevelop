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

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
type GDPlatformMotion struct {
    Bodies *JavaTypedMap[IGDGameLayer, *GDPlatformMotion_Body]
    Bounds *JavaTypedMap[IBasicArrayList, []int]
    Surfaces *ArrayList
    Ladders *ArrayList
}

var GDPlatformMotion_WHOLE_OBJECT []int 

func (this *GDPlatformMotion) initFields() {
    this.Bodies = NewJavaTypedMap[IGDGameLayer, *GDPlatformMotion_Body]()
    this.Bounds = NewJavaTypedMap[IBasicArrayList, []int]()
    this.Surfaces = NewArrayList()
    this.Ladders = NewArrayList()
}

func NewGDPlatformMotion() *GDPlatformMotion {
javaObject := new(GDPlatformMotion)
 return JavaInit_NewGDPlatformMotion(javaObject, javaObject) }
func JavaInit_NewGDPlatformMotion(this *GDPlatformMotion, javaSelf any) *GDPlatformMotion {
GDPlatformMotion_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDPlatformMotion) Body(layer IGDGameLayer) *GDPlatformMotion_Body {
layer = JavaDesktopDynamic(layer)

        if !this.Bodies.ContainsKey(layer) {
            this.Bodies.Put(layer, NewGDPlatformMotion_Body())
        }
        return this.Bodies.Get(layer)
}


func (this *GDPlatformMotion) Reset() {
        this.Surfaces.Clear()
        this.Ladders.Clear()
        this.Bodies.Clear()
        this.Bounds.Clear()
}


func (this *GDPlatformMotion) BeginFrame() {
        this.Surfaces.Clear()
        this.Ladders.Clear()
}


func (this *GDPlatformMotion) AddLadders_1(platforms IBasicArrayList) {
platforms = JavaDesktopDynamic(platforms)

        this.Ladders.Add(platforms)
}

// Java overloads of GDPlatformMotion.addLadders
func (this *GDPlatformMotion) AddLadders(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IBasicArrayList](args[0], pass) {
            this.AddLadders_1(Java_Arg[IBasicArrayList](args[0]))
            return
        }
        if len(args) == 2 && Java_IsArg[IBasicArrayList](args[0], pass) && Java_IsArg[[]int](args[1], pass) {
            this.AddLadders_2(Java_Arg[IBasicArrayList](args[0]), Java_Arg[[]int](args[1]))
            return
        }
    }
    panic("No Java overload of GDPlatformMotion.addLadders for the arguments")
}


func (this *GDPlatformMotion) AddLadders_2(platforms IBasicArrayList, rectangles []int) {
platforms = JavaDesktopDynamic(platforms)

        this.AddLadders(platforms)
        this.Bounds.Put(platforms, rectangles)
}


// throws Exception
func (this *GDPlatformMotion) AddJumpThroughTiles(platforms IBasicArrayList, rectangles []int) {
platforms = JavaDesktopDynamic(platforms)

        this.AddSurfaces(platforms, rectangles)
        for i := int(0); i < platforms.Size(); i++ {
            this.JumpThrough(func() IGDGameLayer { value := any(platforms.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(), true)
        }
}


func (this *GDPlatformMotion) OnLadder(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).Climbing
}


// throws Exception
func (this *GDPlatformMotion) NearLadder(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var mid int = layer.GetXP() + layer.GDGameLayer_().GdObject.GDObject_().Width / 2; _ = mid
        for list := range Java_DesktopRange[IBasicArrayList](this.Ladders) { _ = list;
            for i := int(0); i < list.Size(); i++ {
                var ladder IGDGameLayer = func() IGDGameLayer { value := any(list.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = ladder
                if ladder.IsDestroyed() {
                    continue
                }
                if this.Bounds.ContainsKey(list) {
                    var rectangles []int = Java_CollectionValue[[]int](this.Bounds.Get(list)); _ = rectangles
                    for r := int(0); r < len(rectangles); r += 4 {
                        var left int = ladder.GetXP() + rectangles[r]; _ = left
                        var top int = ladder.GetYP() + rectangles[r + 1]; _ = top
                        if mid >= left && mid < left + rectangles[r + 2] && layer.GetY2() > top && layer.GetYP() < top + rectangles[r + 3] {
                            return true
                        }
                    }
                    continue
                }
                if mid >= ladder.GetXP() && mid < ladder.GetX2() && layer.GetY2() > ladder.GetYP() && layer.GetYP() < ladder.GetY2() {
                    return true
                }
            }
        }
        return false
}


func (this *GDPlatformMotion) AddSurfaces_1(platforms IBasicArrayList) {
platforms = JavaDesktopDynamic(platforms)

        this.Surfaces.Add(platforms)
}

// Java overloads of GDPlatformMotion.addSurfaces
func (this *GDPlatformMotion) AddSurfaces(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IBasicArrayList](args[0], pass) {
            this.AddSurfaces_1(Java_Arg[IBasicArrayList](args[0]))
            return
        }
        if len(args) == 2 && Java_IsArg[IBasicArrayList](args[0], pass) && Java_IsArg[[]int](args[1], pass) {
            this.AddSurfaces_2(Java_Arg[IBasicArrayList](args[0]), Java_Arg[[]int](args[1]))
            return
        }
    }
    panic("No Java overload of GDPlatformMotion.addSurfaces for the arguments")
}


func (this *GDPlatformMotion) Contains(target IGDGameLayer, x int, y int) bool {
target = JavaDesktopDynamic(target)

        for list := range Java_DesktopRange[IBasicArrayList](this.Bounds.KeySet()) { _ = list;
            if !list.Contains(target) {
                continue
            }
            var rectangles []int = Java_CollectionValue[[]int](this.Bounds.Get(list)); _ = rectangles
            for r := int(0); r < len(rectangles); r += 4 {
                var left int = target.GetXP() + rectangles[r]; _ = left
                var top int = target.GetYP() + rectangles[r + 1]; _ = top
                if x >= left && x < left + rectangles[r + 2] && y >= top && y < top + rectangles[r + 3] {
                    return true
                }
            }
            return false
        }
        return x >= target.GetXP() && x < target.GetX2() && y >= target.GetYP() && y < target.GetY2()
}


func (this *GDPlatformMotion) AddSurfaces_2(platforms IBasicArrayList, rectangles []int) {
platforms = JavaDesktopDynamic(platforms)

        this.AddSurfaces(platforms)
        this.Bounds.Put(platforms, rectangles)
}


func (this *GDPlatformMotion) Falling(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).Vy > 0.0
}


func (this *GDPlatformMotion) Grounded(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).Grounded
}


func (this *GDPlatformMotion) MarkFootOrigin(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).FootOrigin = true
}


func (this *GDPlatformMotion) CanJump(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        return !body.Paused && (body.CanJump || body.RemainingMillis > 0)
}


func (this *GDPlatformMotion) AllowJump(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).CanJump = true
}


func (this *GDPlatformMotion) JumpSpeed_1(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).JumpSpeed
}

// Java overloads of GDPlatformMotion.jumpSpeed
func (this *GDPlatformMotion) JumpSpeed(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IGDGameLayer](args[0], pass) {
            return this.JumpSpeed_1(Java_Arg[IGDGameLayer](args[0]))
        }
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            this.JumpSpeed_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]))
            return nil
        }
    }
    panic("No Java overload of GDPlatformMotion.jumpSpeed for the arguments")
}


// throws Exception
func (this *GDPlatformMotion) ConfigureEvaluator(characters IBasicArrayList, gravity float64, maxFall float64, maxSpeed float64, sustain float64, height float64) {
characters = JavaDesktopDynamic(characters)

        for index := int(0); index < characters.Size(); index++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(characters.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            var body *GDPlatformMotion_Body = this.Body(layer); _ = body
            if body.Evaluator {
                continue
            }
            body.Evaluator = true
            body.Gravity = gravity
            body.MaxFall = maxFall
            body.MaxSpeed = maxSpeed
            this.SetJumpSustain(layer, sustain)
            this.JumpHeight(layer, height)
        }
}


func (this *GDPlatformMotion) Gravity_1(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).Gravity
}

// Java overloads of GDPlatformMotion.gravity
func (this *GDPlatformMotion) Gravity(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IGDGameLayer](args[0], pass) {
            return this.Gravity_1(Java_Arg[IGDGameLayer](args[0]))
        }
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            this.Gravity_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]))
            return nil
        }
    }
    panic("No Java overload of GDPlatformMotion.gravity for the arguments")
}


func (this *GDPlatformMotion) MaxFall_1(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).MaxFall
}

// Java overloads of GDPlatformMotion.maxFall
func (this *GDPlatformMotion) MaxFall(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IGDGameLayer](args[0], pass) {
            return this.MaxFall_1(Java_Arg[IGDGameLayer](args[0]))
        }
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            this.MaxFall_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]))
            return nil
        }
    }
    panic("No Java overload of GDPlatformMotion.maxFall for the arguments")
}


func (this *GDPlatformMotion) Sustain_1(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).SustainDuration
}

// Java overloads of GDPlatformMotion.sustain
func (this *GDPlatformMotion) Sustain(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[IGDGameLayer](args[0], pass) {
            return this.Sustain_1(Java_Arg[IGDGameLayer](args[0]))
        }
        if len(args) == 2 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) {
            this.Sustain_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]))
            return nil
        }
    }
    panic("No Java overload of GDPlatformMotion.sustain for the arguments")
}


func (this *GDPlatformMotion) Gravity_2(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        body.Gravity = max(0.0, value)
        body.CustomGravity = true
}


func (this *GDPlatformMotion) MaxFall_2(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        body.MaxFall = max(0.0, value)
        body.CustomMaxFall = true
}


func (this *GDPlatformMotion) Sustain_2(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        body.SustainDuration = max(0.0, value)
        body.CustomSustain = true
}


func (this *GDPlatformMotion) JumpHeight(layer IGDGameLayer, height float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        this.JumpSpeed(layer, GDPlatformerTrajectory_SpeedForHeight(height, body.SustainDuration, body.Gravity, body.MaxFall))
}


func (this *GDPlatformMotion) DrawJump(layer IGDGameLayer, painter *GDPrimitiveDrawing) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        var frequency int = 30; _ = frequency
        var samples int = 3 * frequency; _ = samples
        var x []int = make([]int, samples); _ = x
        var held []int = make([]int, samples); _ = held
        var released []int = make([]int, samples); _ = released
        var speed float64 = this.MaximumSpeed(layer); _ = speed
        for index := int(0); index < samples; index++ {
            var time float64 = float64(index) / float64(frequency); _ = time
            x[index] = int(int64(math.Floor(float64(speed * time) + 0.5)))
            held[index] = int(int64(math.Floor(float64(GDPlatformerTrajectory_JumpY(time, body.SustainDuration, body.JumpSpeed, body.Gravity, body.MaxFall)) + 0.5)))
            released[index] = int(int64(math.Floor(float64(GDPlatformerTrajectory_JumpY(time, 0.0, body.JumpSpeed, body.Gravity, body.MaxFall)) + 0.5)))
        }
        painter.DrawBand(x, held, released)
}


func (this *GDPlatformMotion) EvaluateJump(layer IGDGameLayer, property string, value float64, sustain float64) float64 {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        var speed float64 = body.JumpSpeed; _ = speed
        if (property == "JumpY") {
            return GDPlatformerTrajectory_JumpY(value, sustain, speed, body.Gravity, body.MaxFall)
        }
        if (property == "JumpPeakTime") || (property == "JumpPeakY") {
            var peak float64 = GDPlatformerTrajectory_PeakTime(sustain, speed, body.Gravity, body.MaxFall); _ = peak
            return func() float64 { if (property == "JumpPeakTime") { return peak }; return GDPlatformerTrajectory_JumpY(peak, sustain, speed, body.Gravity, body.MaxFall) }()
        }
        return GDPlatformerTrajectory_CrossingTime(value, (property == "JumpDownTime"), sustain, speed, body.Gravity, body.MaxFall)
}


func (this *GDPlatformMotion) JumpSpeed_2(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        body.JumpSpeed = max(0.0, value)
        body.CustomJumpSpeed = true
}


func (this *GDPlatformMotion) CoyoteTime(layer IGDGameLayer, seconds float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if body.InitialStep {
            body.CanJump = false
        }
        body.GraceMillis = max(0, int64(math.Floor(float64(seconds * 1000.0) + 0.5)))
}


func (this *GDPlatformMotion) CanCoyoteJump(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).RemainingMillis > 0
}


func (this *GDPlatformMotion) Jumping(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return !this.OnLadder(layer) && this.Body(layer).Vy < 0.0
}


func (this *GDPlatformMotion) HasBodies() bool {
        return !this.Bodies.IsEmpty()
}


func (this *GDPlatformMotion) UsesLayerBounds(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Bodies.ContainsKey(layer) && this.Body(layer).MaxSpeed > 0.0
}


func (this *GDPlatformMotion) HorizontalSpeed(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return this.Body(layer).Vx
}


func (this *GDPlatformMotion) Moving(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        return body.Vx != 0.0 || body.Vy != 0.0 || body.Move != 0
}


func (this *GDPlatformMotion) MovingEvenALittle(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        return body.Vx != 0.0 || body.Vy != 0.0
}


func (this *GDPlatformMotion) SetMaximumSpeed(layer IGDGameLayer, value float64) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).SpeedLimit = max(0.0, value)
}


func (this *GDPlatformMotion) MaximumSpeed(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        return func() float64 { if body.SpeedLimit >= 0.0 { return body.SpeedLimit }; return body.MaxSpeed }()
}


func (this *GDPlatformMotion) IgnoreControls(layer IGDGameLayer, ignore bool) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).IgnoreControls = ignore
}


func (this *GDPlatformMotion) JumpThrough(layer IGDGameLayer, jumpThrough bool) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).JumpThrough = jumpThrough
}


func (this *GDPlatformMotion) Active(layer IGDGameLayer, active bool) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).Paused = !active
}


func (this *GDPlatformMotion) ConfigureDive(layer IGDGameLayer, speed float64, gravity float64, limit float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        body.DiveSpeed = speed
        body.DiveGravity = gravity
        body.DiveLimit = limit
}


func (this *GDPlatformMotion) ConfigureDash(layer IGDGameLayer, initial float64, acceleration float64, maximum float64, gravity float64, minimumTime float64, maximumTime float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        body.DashInitial = initial
        body.DashAcceleration = acceleration
        body.DashMax = maximum
        body.DashGravity = gravity
        body.MinDuration = minimumTime
        body.MaxDuration = maximumTime
}


func (this *GDPlatformMotion) Dash(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).DashHeld = true
}


func (this *GDPlatformMotion) Dive(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if !body.Paused && !body.Grounded && !body.Diving && body.Vy != 0.0 {
            body.RequestDive = true
        }
}


func (this *GDPlatformMotion) SetJumpSustain(layer IGDGameLayer, seconds float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if !body.CustomSustain {
            body.SustainDuration = max(0.0, seconds)
        }
}


func (this *GDPlatformMotion) MapControls(layer IGDGameLayer, up string, left string, down string, right string, jump string) {
layer = JavaDesktopDynamic(layer)

        this.Body(layer).Controls = []string{up, left, down, right, jump}
}


func (this *GDPlatformMotion) RemappedControls(layer IGDGameLayer, state *GDInstructionState, defaults bool) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if len(body.Controls) == 0 {
            if defaults {
                this.DefaultControls(layer, state)
            }
            return
        }
        if body.IgnoreControls || body.Paused {
            return
        }
        if state.Held(body.Controls[0]) {
            this.Control(layer, "Up")
        }
        if state.Held(body.Controls[1]) {
            this.Control(layer, "Left")
        }
        if state.Held(body.Controls[2]) {
            this.Control(layer, "Down")
        }
        if state.Held(body.Controls[3]) {
            this.Control(layer, "Right")
        }
        body.JumpHeld = state.Held(body.Controls[4])
        if state.JustPressed(body.Controls[4]) {
            this.Control(layer, "Jump")
        }
}


func (this *GDPlatformMotion) DefaultControls(layer IGDGameLayer, state *GDInstructionState) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if body.IgnoreControls || body.Paused {
            return
        }
        if !this.Ladders.IsEmpty() {
            if state.Held("Up") {
                this.Control(layer, "Up")
            }
            if state.Held("Down") {
                this.Control(layer, "Down")
            }
        }
        if state.Held("Left") {
            this.Control(layer, "Left")
        }
        if state.Held("Right") {
            this.Control(layer, "Right")
        }
        body.JumpHeld = state.Held("Space") || state.Held("Up") || state.Held("LShift")
        if state.JustPressed("Space") || state.JustPressed("Up") || state.JustPressed("LShift") {
            this.Control(layer, "Jump")
        }
}


func (this *GDPlatformMotion) TouchControls(layer IGDGameLayer, state *GDInstructionState, mapper string, sticks IBasicArrayList, buttons IBasicArrayList) {
sticks = JavaDesktopDynamic(sticks)

buttons = JavaDesktopDynamic(buttons)

layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if body.Paused || !state.Enabled(layer, mapper) {
            body.TouchJumpHeld = false
            return
        }
        for i := int(0); i < sticks.Size(); i++ {
            var stick IGDGameLayer = func() IGDGameLayer { value := any(sticks.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = stick
            if state.Joystick(stick, false) <= 0.2 {
                continue
            }
            var direction float64 = state.Joystick(stick, true); _ = direction
            var angle float64 = max(direction, -(direction)); _ = angle
            if angle < 67.5 {
                this.Control(layer, "Right")
            }
            if angle > 112.5 {
                this.Control(layer, "Left")
            }
            if !this.Ladders.IsEmpty() && angle > 22.5 && angle < 157.5 {
                this.Control(layer, func() string { if direction < 0.0 { return "Up" }; return "Down" }())
            }
            break
        }
        var pressed bool = state.PressingAny(buttons); _ = pressed
        if pressed && !body.TouchJumpHeld {
            this.Control(layer, "Jump")
        }
        body.TouchJumpHeld = pressed
        body.JumpHeld = body.JumpHeld || (pressed)
}


func (this *GDPlatformMotion) Control(layer IGDGameLayer, command string) {
layer = JavaDesktopDynamic(layer)

        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if strings.EqualFold("Jump", command) {
            body.Jump = true
            body.JumpHeld = true
        }
        if strings.EqualFold("Ladder", command) {
            body.GrabLadder = true
        }
        if strings.EqualFold("Up", command) {
            body.Climb = -1
        }
        if strings.EqualFold("Down", command) {
            body.Climb = 1
        }
        if strings.EqualFold("Right", command) {
            body.Move++
        }
        if strings.EqualFold("Left", command) {
            body.Move--
        }
}


// throws Exception
func (this *GDPlatformMotion) Step(layer IGDGameLayer, elapsed int64, gravity float64, maxFall float64, jump float64, maxSpeed float64, acceleration float64, deceleration float64) {
layer = JavaDesktopDynamic(layer)

        if elapsed <= 0 || layer.IsDestroyed() {
            return
        }
        var body *GDPlatformMotion_Body = this.Body(layer); _ = body
        if !body.CustomJumpSpeed {
            body.JumpSpeed = jump
        }
        if !body.CustomGravity {
            body.Gravity = gravity
        }
        if !body.CustomMaxFall {
            body.MaxFall = maxFall
        }
        if body.Paused {
            return
        }
        body.MaxSpeed = maxSpeed
        var limit float64 = this.MaximumSpeed(layer); _ = limit
        var seconds float64 = float64(min(elapsed, 100)) / 1000.0; _ = seconds
        if body.RemainingMillis > 0 {
            body.RemainingMillis = max(0, body.RemainingMillis - elapsed)
        }
        var ladder bool = (!this.Ladders.IsEmpty() && (body.Climbing || body.GrabLadder || body.Climb != 0)) && this.NearLadder(layer); _ = ladder
        body.Climbing = ladder && (!body.Jump || body.Climb != 0)
        body.GrabLadder = false
        if body.Climbing {
            body.Jump = false
            body.CanJump = true
            body.SustainLeft = 0.0
        }
        var takingOff bool = (body.CanJump || body.RemainingMillis > 0) && body.Jump; _ = takingOff
        if takingOff {
            body.RemainingMillis = 0
            body.Vy = -body.JumpSpeed
            if body.Evaluator {
                body.FlightTime = 0.0
                body.FlightSpeed = body.JumpSpeed
                body.FlightSustain = body.SustainDuration
            }
            body.SustainLeft = body.SustainDuration
            body.CanJump = false
        }
        body.Jump = false
        if !body.Dashing && body.Move != 0 {
            body.Facing = func() int { if body.Move < 0 { return -1 }; return 1 }()
        }
        if body.DashHeld && body.DashReady && body.MaxDuration > 0.0 {
            body.DashReady = false
            body.Dashing = true
            body.DashTime = 0.0
            body.Vx = float64(body.Facing) * body.DashInitial
            body.Vy = 0.0
            body.RemainderY = 0.0
        }
        if body.Dashing && (body.RequestDive || body.DashTime >= body.MaxDuration || (!body.DashHeld && body.DashTime >= body.MinDuration)) {
            body.Dashing = false
        }
        if !body.DashHeld && body.Grounded && !body.Dashing {
            body.DashReady = true
        }
        body.DashHeld = false
        if body.Dashing {
            body.DashTime += seconds
            body.Vx = float64(body.Facing) * min(body.DashMax, max(body.Vx, -(body.Vx)) + body.DashAcceleration * seconds)
        } else if body.Move != 0 {
            body.Vx = max(-limit, min(limit, body.Vx + Java_Signum(float64(body.Move)) * acceleration * seconds))
        } else {
            body.Vx = Java_Signum(float64(body.Vx)) * max(0.0, max(body.Vx, -(body.Vx)) - deceleration * seconds)
        }
        body.Move = 0
        if body.RequestDive && body.DiveLimit > 0.0 {
            body.Diving = true
            body.RemainingMillis = 0
            body.CanJump = false
            body.Vy = body.DiveSpeed
            body.RemainderY = 0.0
        }
        body.RequestDive = false
        if !body.JumpHeld && body.Evaluator {
            body.FlightSustain = min(body.FlightTime, body.FlightSustain)
        }
        if !body.JumpHeld || body.Vy >= 0.0 || body.Dashing || body.Diving {
            body.SustainLeft = 0.0
        }
        body.JumpHeld = false
        var sustained float64 = min(seconds, body.SustainLeft); _ = sustained
        body.SustainLeft -= sustained
        body.RemainderX += body.Vx * seconds
        if body.Evaluator && body.FlightSpeed > 0.0 && !body.Diving && !body.Dashing && !body.Climbing {
            var before float64 = GDPlatformerTrajectory_JumpY(body.FlightTime, body.FlightSustain, body.FlightSpeed, body.Gravity, body.MaxFall); _ = before
            body.FlightTime += seconds
            var after float64 = GDPlatformerTrajectory_JumpY(body.FlightTime, body.FlightSustain, body.FlightSpeed, body.Gravity, body.MaxFall); _ = after
            body.Vy = (after - before) / seconds
            body.RemainderY += after - before
        } else {
            body.FlightSpeed = 0.0
            body.Vy = func() float64 { if body.Diving { return min(body.DiveLimit, body.Vy + body.DiveGravity * seconds) }; return min(body.MaxFall, body.Vy + (func() float64 { if body.Dashing { return body.DashGravity }; return body.Gravity }()) * (seconds - sustained)) }()
            if body.Climbing {
                body.Vy = float64(body.Climb) * limit
            }
            body.RemainderY += body.Vy * seconds
        }
        body.Climb = 0
        var dx int = int(body.RemainderX); _ = dx
        var dy int = int(body.RemainderY); _ = dy
        body.RemainderX -= float64(dx)
        body.RemainderY -= float64(dy)
        var x int = layer.GetXP() + dx; _ = x
        var y int = layer.GetYP() + dy; _ = y
        var height int = layer.GetY2() - layer.GetYP(); _ = height
        var wasGrounded bool = body.Grounded; _ = wasGrounded
        body.Grounded = false
        for platforms := range Java_DesktopRange[IBasicArrayList](this.Surfaces) { _ = platforms;
            var fixed []int = Java_CollectionValue[[]int](this.Bounds.GetOrDefault(platforms, (*GDPlatformMotion_WHOLE_OBJECT_Access()))); _ = fixed
            for i := int(0); i < platforms.Size(); i++ {
                var platform IGDGameLayer = func() IGDGameLayer { value := any(platforms.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = platform
                if platform == layer || platform.IsDestroyed() {
                    continue
                }
                var field bool = platform.GDGameLayer_().Field != (*GDMarchingField_EMPTY_Access()); _ = field
                var grid bool = platform.GDGameLayer_().Grid != (*GDMutableGrid_EMPTY_Access()); _ = grid
                var rectangles []int = func() []int { if field { return platform.GDGameLayer_().Field.Hitboxes() }; return func() []int { if grid { return platform.GDGameLayer_().Grid.Bounds }; return fixed }() }(); _ = rectangles
                var whole bool = len(rectangles) == 0; _ = whole
                if (field || grid) && whole {
                    continue
                }
                for r := int(0); r < max(4, len(rectangles)); r += 4 {
                    var left int = (func() int { if field { return 0 }; return platform.GetXP() }()) + (func() int { if whole { return 0 }; return rectangles[r] }()); _ = left
                    var right int = func() int { if whole { return platform.GetX2() }; return left + rectangles[r + 2] }(); _ = right
                    if x >= right || layer.GetX2() + dx <= left {
                        continue
                    }
                    var top int = (func() int { if field { return 0 }; return platform.GetYP() }()) + (func() int { if whole { return 0 }; return rectangles[r + 1] }()); _ = top
                    var bottom int = func() int { if whole { return platform.GetY2() }; return top + rectangles[r + 3] }(); _ = bottom
                    var footAtTop bool = body.InitialStep && body.FootOrigin && layer.GetYP() == top; _ = footAtTop
                    var startsOnFloor bool = (body.InitialStep || grid) && !this.Body(platform).JumpThrough && (footAtTop || layer.GetYP() + height / 2 <= top) && layer.GetY2() > top; _ = startsOnFloor
                    if body.Vy >= 0.0 && (layer.GetY2() <= top || startsOnFloor) && y + height >= top {
                        y = top - height
                        body.FlightSpeed = 0.0
                        body.Grounded = true
                        body.Diving = false
                        body.CanJump = true
                        body.Vy = 0.0
                        body.RemainderY = 0.0
                    } else if !this.Body(platform).JumpThrough && body.Vy < 0.0 && layer.GetYP() >= bottom && y <= bottom {
                        y = bottom
                        body.FlightSpeed = 0.0
                        body.Vy = 0.0
                        body.RemainderY = 0.0
                    }
                }
            }
        }
        if body.Grounded {
            body.RemainingMillis = 0
        } else if wasGrounded && !takingOff && body.GraceMillis >= 0 {
            body.CanJump = false
            body.RemainingMillis = body.GraceMillis
        }
        body.InitialStep = false
        layer.SetPosition(x, y, layer.GetZP())
        layer.UpdateGDObject(elapsed)
}

type GDPlatformMotion_Body struct {
    Controls []string
    Vx float64
    Vy float64
    RemainderX float64
    RemainderY float64
    Grounded bool
    FootOrigin bool
    GraceMillis int64
    RemainingMillis int64
    InitialStep bool
    Paused bool
    CanJump bool
    Jump bool
    JumpHeld bool
    TouchJumpHeld bool
    JumpSpeed float64
    CustomJumpSpeed bool
    Evaluator bool
    CustomSustain bool
    Gravity float64
    MaxFall float64
    CustomGravity bool
    CustomMaxFall bool
    FlightTime float64
    FlightSpeed float64
    FlightSustain float64
    SustainLeft float64
    SustainDuration float64
    Diving bool
    RequestDive bool
    DashHeld bool
    Dashing bool
    DashReady bool
    Facing int
    DashTime float64
    DashInitial float64
    DashAcceleration float64
    DashMax float64
    DashGravity float64
    MinDuration float64
    MaxDuration float64
    DiveSpeed float64
    DiveGravity float64
    DiveLimit float64
    Move int
    SpeedLimit float64
    MaxSpeed float64
    IgnoreControls bool
    JumpThrough bool
    Climbing bool
    GrabLadder bool
    Climb int
}


func (this *GDPlatformMotion_Body) initFields() {
        this.Controls = make([]string, 0)
        
        
        
        
        
        
        this.GraceMillis = int64(-1)
        
        this.InitialStep = true
        
        this.CanJump = true
        
        
        
        
        
        
        
        this.Gravity = 1000.0
        this.MaxFall = 700.0
        
        
        
        
        
        
        
        
        
        
        
        this.DashReady = true
        this.Facing = 1
        
        
        
        
        
        
        
        
        
        
        
        this.SpeedLimit = float64(-1)
        
        
        
        
        
        
}

func NewGDPlatformMotion_Body() *GDPlatformMotion_Body {
javaObject := new(GDPlatformMotion_Body)
 return JavaInit_NewGDPlatformMotion_Body(javaObject, javaObject) }
func JavaInit_NewGDPlatformMotion_Body(this *GDPlatformMotion_Body, javaSelf any) *GDPlatformMotion_Body {
GDPlatformMotion_EnsureInitialized()

    
    this.initFields()
    return this
}


var GDPlatformMotion_classInit JavaClassInit
func GDPlatformMotion_EnsureInitialized() {
GDPlatformMotion_classInit.Ensure(func() {
GDPlatformMotion_WHOLE_OBJECT = make([]int, 0)
})
}
func GDPlatformMotion_WHOLE_OBJECT_Access() *[]int { GDPlatformMotion_EnsureInitialized(); return &GDPlatformMotion_WHOLE_OBJECT }

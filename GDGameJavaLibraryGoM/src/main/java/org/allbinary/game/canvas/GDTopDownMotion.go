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

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
type GDTopDownMotion struct {
    Motions *JavaTypedMap[IGDGameLayer, *GDTopDownMotion_Motion]
    Bounds *JavaTypedMap[string, [][]int]
}


func (this *GDTopDownMotion) initFields() {
    this.Motions = NewJavaTypedMap[IGDGameLayer, *GDTopDownMotion_Motion]()
    this.Bounds = NewJavaTypedMap[string, [][]int]()
}

func NewGDTopDownMotion() *GDTopDownMotion {
javaObject := new(GDTopDownMotion)
 return JavaInit_NewGDTopDownMotion(javaObject, javaObject) }
func JavaInit_NewGDTopDownMotion(this *GDTopDownMotion, javaSelf any) *GDTopDownMotion {
    
    this.initFields()
    return this
}


func (this *GDTopDownMotion) Reset() {
        this.Motions.Clear()
        this.Bounds.Clear()
}


func (this *GDTopDownMotion) Grid(layer IGDGameLayer, cellSize int, offsetX int, offsetY int) {
layer = JavaDesktopDynamic(layer)

        var motion *GDTopDownMotion_Motion = this.Motion(layer); _ = motion
        motion.CellSize = cellSize
        motion.OffsetX = offsetX
        motion.OffsetY = offsetY
}


func (this *GDTopDownMotion) UsesGrid(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return this.Motions.ContainsKey(layer) && this.Motions.Get(layer).CellSize > 0
}


func (this *GDTopDownMotion) Velocity(layer IGDGameLayer, horizontal bool) float64 {
layer = JavaDesktopDynamic(layer)

        var motion *GDTopDownMotion_Motion = this.Motion(layer); _ = motion
        return func() float64 { if horizontal { return motion.Vx }; return motion.Vy }()
}


func (this *GDTopDownMotion) Angle(layer IGDGameLayer) float64 {
layer = JavaDesktopDynamic(layer)

        return this.Motion(layer).MovementAngle
}


func GDTopDownMotion_StoppingCell(position int, speed float64, deceleration float64, cellSize int, offset int) int {
        var distance float64 = func() float64 { if deceleration > 0.0 { return speed * max(speed, -(speed)) / (2.0 * deceleration) }; return 0.0 }(); _ = distance
        var index float64 = (float64(position - offset) + distance) / float64(cellSize); _ = index
        return offset + cellSize * int((func() float64 { if speed < 0.0 { return math.Floor(float64(index)) }; return math.Ceil(float64(index)) }()))
}


func GDTopDownMotion_ArrivalVelocity(distance int, limit float64, deceleration float64, dt float64) float64 {
        if dt <= 0.0 {
            return 0.0
        }
        var speed float64 = func() float64 { if deceleration > 0.0 { return min(limit, math.Sqrt(float64(2.0 * deceleration * float64(max(distance, -(distance)))))) }; return limit }(); _ = speed
        return math.Copysign(float64(min(speed, float64(max(distance, -(distance))) / dt)), float64(distance))
}


// throws Exception
func (this *GDTopDownMotion) AnimateDirection(layer IGDGameLayer, prefix string, directions int, offset float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDTopDownMotion_Motion = this.Motion(layer); _ = body
        if directions < 1 || !this.Moving(layer) {
            return
        }
        var degrees float64 = (float64(math.Atan2(float64(body.Vy), float64(body.Vx))) * 180 / math.Pi) - offset; _ = degrees
        var heading int = Java_FloorMod(int(int64(math.Floor(float64(degrees * float64(directions) / 360.0) + 0.5))), directions); _ = heading
        var animation string = layer.GDGameLayer_().GdObject.GetAnimation(prefix + JavaDesktopString(heading)); _ = animation
        if layer.GDGameLayer_().GdObject.SetAnimation(animation) {
            layer.ResetAnimation()
        }
}


func (this *GDTopDownMotion) Active(layer IGDGameLayer, state *GDInstructionState, behavior string) bool {
layer = JavaDesktopDynamic(layer)

        if state.Enabled(layer, behavior) {
            return true
        }
        var body *GDTopDownMotion_Motion = this.Motion(layer); _ = body
        body.Controls = 0
        body.Vx = 0.0
        body.Vy = 0.0
        body.RemainderX = 0.0
        body.RemainderY = 0.0
        body.BrakingX = false
        body.BrakingY = false
        body.Barriers.Clear()
        return false
}


func (this *GDTopDownMotion) UsePixelIsometry(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Motion(layer).PixelIsometric = true
}


func (this *GDTopDownMotion) NeedsBounds() bool {
        return this.Bounds.IsEmpty()
}


func (this *GDTopDownMotion) RegisterBounds(name string, animation int, originX float64, originY float64, polygons [][]float64) {
        var rectangles *ArrayList = NewArrayList(); _ = rectangles
        for points := range Java_DesktopRange[[]float64](polygons) { _ = points;
            if len(points) < 6 {
                continue
            }
            var left float64 = points[0]; _ = left
            var right float64 = left; _ = right
            var top float64 = points[1]; _ = top
            var bottom float64 = top; _ = bottom
            for i := int(2); i < len(points); i += 2 {
                left = min(left, points[i])
                right = max(right, points[i])
                top = min(top, points[i + 1])
                bottom = max(bottom, points[i + 1])
            }
            if right > left && bottom > top {
                rectangles.Add([]int{int(math.Floor(float64(left - originX))), int(math.Floor(float64(top - originY))), int(math.Ceil(float64(right - originX))), int(math.Ceil(float64(bottom - originY)))})
            }
        }
        this.Bounds.Put(name + "/" + JavaDesktopString(animation), Java_ToTypedArray(rectangles, make([][]int, 0)))
}


func (this *GDTopDownMotion) Motion(layer IGDGameLayer) *GDTopDownMotion_Motion {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer) {
            this.Motions.Put(layer, NewGDTopDownMotion_Motion())
        }
        return this.Motions.Get(layer)
}


func (this *GDTopDownMotion) MovingAround(layer IGDGameLayer, center float64, tolerance float64) bool {
layer = JavaDesktopDynamic(layer)

        if !this.Moving(layer) {
            return false
        }
        var body *GDTopDownMotion_Motion = this.Motion(layer); _ = body
        var delta float64 = (float64(math.Atan2(float64(body.Vy), float64(body.Vx))) * 180 / math.Pi) - center; _ = delta
        return max(math.Remainder(float64(delta), float64(360.0)), -(math.Remainder(float64(delta), float64(360.0)))) <= tolerance
}


func (this *GDTopDownMotion) Moving(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        var body *GDTopDownMotion_Motion = Java_CollectionValue[*GDTopDownMotion_Motion](this.Motions.Get(layer)); _ = body
        return body != nil && (body.Vx != 0.0 || body.Vy != 0.0)
}


func (this *GDTopDownMotion) RemappedControls(layer IGDGameLayer, state *GDInstructionState, behavior string, up string, left string, down string, right string) {
layer = JavaDesktopDynamic(layer)

        if !state.Enabled(layer, behavior) {
            return
        }
        if !(len(up) == 0) && state.Held(up) {
            this.Control(layer, "Up")
        }
        if !(len(left) == 0) && state.Held(left) {
            this.Control(layer, "Left")
        }
        if !(len(down) == 0) && state.Held(down) {
            this.Control(layer, "Down")
        }
        if !(len(right) == 0) && state.Held(right) {
            this.Control(layer, "Right")
        }
}


func (this *GDTopDownMotion) Control(layer IGDGameLayer, name string) {
layer = JavaDesktopDynamic(layer)

        var body *GDTopDownMotion_Motion = this.Motion(layer); _ = body
        if strings.EqualFold("Left", name) {
            body.Controls |= 1
        }
        if strings.EqualFold("Right", name) {
            body.Controls |= 2
        }
        if strings.EqualFold("Up", name) {
            body.Controls |= 4
        }
        if strings.EqualFold("Down", name) {
            body.Controls |= 8
        }
}


func (this *GDTopDownMotion) UseNavigationCollision(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Motion(layer).NavigationCollision = true
}


func (this *GDTopDownMotion) Separate(layer IGDGameLayer, obstacle IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

obstacle = JavaDesktopDynamic(obstacle)

        var body *GDTopDownMotion_Motion = this.Motion(layer); _ = body
        if !body.Barriers.Contains(obstacle) {
            body.Barriers.Add(obstacle)
        }
        this.PushOut(layer, obstacle, body)
}


func (this *GDTopDownMotion) PushOut(layer IGDGameLayer, obstacle IGDGameLayer, body *GDTopDownMotion_Motion) {
layer = JavaDesktopDynamic(layer)

obstacle = JavaDesktopDynamic(obstacle)

        var surfaces []int = obstacle.GDGameLayer_().TileSurfaces; _ = surfaces
        if !Java_SameArray(surfaces, (*GDGameLayer_NO_TILE_SURFACES_Access())) {
            for i := int(0); i < len(surfaces); i += 4 {
                this.SeparateRectangle(layer, body, obstacle.GetXP() + surfaces[i], obstacle.GetYP() + surfaces[i + 1], obstacle.GetXP() + surfaces[i + 2], obstacle.GetYP() + surfaces[i + 3])
            }
            return
        }
        var key string = obstacle.GDGameLayer_().GdObject.GDObject_().Name + "/" + JavaDesktopString(obstacle.GDGameLayer_().GdObject.GDObject_().Animation); _ = key
        if this.Bounds.ContainsKey(key) {
            for rectangle := range Java_DesktopRange[[]int](this.Bounds.Get(key)) { _ = rectangle;
                this.SeparateRectangle(layer, body, obstacle.GetXP() + rectangle[0], obstacle.GetYP() + rectangle[1], obstacle.GetXP() + rectangle[2], obstacle.GetYP() + rectangle[3])
            }
        } else {
            this.SeparateRectangle(layer, body, obstacle.GetXP(), obstacle.GetYP(), obstacle.GetXP() + obstacle.GDGameLayer_().GdObject.GDObject_().Width, obstacle.GetYP() + obstacle.GDGameLayer_().GdObject.GDObject_().Height)
        }
}


func (this *GDTopDownMotion) SeparateRectangle(layer IGDGameLayer, body *GDTopDownMotion_Motion, minX int, minY int, maxX int, maxY int) {
layer = JavaDesktopDynamic(layer)

        var x int = layer.GetXP(); _ = x
        var y int = layer.GetYP(); _ = y
        var key string = layer.GDGameLayer_().GdObject.GDObject_().Name + "/" + JavaDesktopString(layer.GDGameLayer_().GdObject.GDObject_().Animation); _ = key
        var shapes [][]int = Java_CollectionValue[[][]int](this.Bounds.Get(key)); _ = shapes
        if shapes != nil {
            for shape := range Java_DesktopRange[[]int](shapes) { _ = shape;
                this.ResolveOverlap(layer, body, layer.GetXP() + shape[2] - minX, maxX - layer.GetXP() - shape[0], layer.GetYP() + shape[3] - minY, maxY - layer.GetYP() - shape[1])
            }
        } else {
            this.ResolveOverlap(layer, body, x + layer.GDGameLayer_().GdObject.GDObject_().Width - minX, maxX - x, y + layer.GDGameLayer_().GdObject.GDObject_().Height - minY, maxY - y)
        }
}


func (this *GDTopDownMotion) ResolveOverlap(layer IGDGameLayer, body *GDTopDownMotion_Motion, left int, right int, top int, bottom int) {
layer = JavaDesktopDynamic(layer)

        var x int = layer.GetXP(); _ = x
        var y int = layer.GetYP(); _ = y
        if left <= 0 || right <= 0 || top <= 0 || bottom <= 0 {
            return
        }
        if min(left, right) < min(top, bottom) {
            layer.SetPosition(x + (func() int { if left < right { return -left }; return right }()), y, layer.GetZP())
            body.Vx = 0.0
            body.RemainderX = 0.0
        } else {
            layer.SetPosition(x, y + (func() int { if top < bottom { return -top }; return bottom }()), layer.GetZP())
            body.Vy = 0.0
            body.RemainderY = 0.0
        }
        layer.UpdateGDObject(0)
}


func (this *GDTopDownMotion) IgnoreDefaultControls(layer IGDGameLayer, ignore bool) {
layer = JavaDesktopDynamic(layer)

        this.Motion(layer).DefaultControls = func() int { if ignore { return 0 }; return 1 }()
}


func (this *GDTopDownMotion) Setting(layer IGDGameLayer, speed bool, initial float64) float64 {
layer = JavaDesktopDynamic(layer)

        var motion *GDTopDownMotion_Motion = this.Motion(layer); _ = motion
        var setting float64 = func() float64 { if speed { return motion.SpeedSetting }; return motion.DecelerationSetting }(); _ = setting
        return func() float64 { if setting < 0.0 { return initial }; return setting }()
}


func (this *GDTopDownMotion) Configure(layer IGDGameLayer, speed bool, value float64) {
layer = JavaDesktopDynamic(layer)

        if speed {
            this.Motion(layer).SpeedSetting = max(0.0, value)
        } else {
            this.Motion(layer).DecelerationSetting = max(0.0, value)
        }
}


// throws Exception
func (this *GDTopDownMotion) Step(layer IGDGameLayer, state *GDInstructionState, elapsed int64, initialControls bool, diagonals bool, defaultSpeed float64, acceleration float64, defaultDeceleration float64, rotate bool, turnRate float64, offset float64, movementOffset float64) {
layer = JavaDesktopDynamic(layer)

        var body *GDTopDownMotion_Motion = this.Motion(layer); _ = body
        var speed float64 = func() float64 { if body.SpeedSetting < 0.0 { return defaultSpeed }; return body.SpeedSetting }(); _ = speed
        var defaults bool = func() bool { if body.DefaultControls < 0 { return initialControls }; return body.DefaultControls == 1 }(); _ = defaults
        var deceleration float64 = func() float64 { if body.DecelerationSetting < 0.0 { return defaultDeceleration }; return body.DecelerationSetting }(); _ = deceleration
        var dt float64 = float64(max(0, elapsed)) * 0.001; _ = dt
        var keys int = body.Controls; _ = keys
        body.Controls = 0
        var x int = (func() int { if (keys & 2) != 0 || defaults && state.Held("Right") { return 1 }; return 0 }()) - (func() int { if (keys & 1) != 0 || defaults && state.Held("Left") { return 1 }; return 0 }()); _ = x
        var y int = func() int { if !diagonals && x != 0 { return 0 }; return (func() int { if (keys & 8) != 0 || defaults && state.Held("Down") { return 1 }; return 0 }()) - (func() int { if (keys & 4) != 0 || defaults && state.Held("Up") { return 1 }; return 0 }()) }(); _ = y
        var grid bool = body.CellSize > 0 && movementOffset == 0.0; _ = grid
        var brakeX bool = grid && x == 0 && max(body.Vx, -(body.Vx)) > 0.00001; _ = brakeX
        var brakeY bool = grid && y == 0 && max(body.Vy, -(body.Vy)) > 0.00001; _ = brakeY
        if brakeX && !body.BrakingX {
            body.TargetX = GDTopDownMotion_StoppingCell(layer.GetXP(), body.Vx, deceleration, body.CellSize, body.OffsetX)
        }
        if brakeY && !body.BrakingY {
            body.TargetY = GDTopDownMotion_StoppingCell(layer.GetYP(), body.Vy, deceleration, body.CellSize, body.OffsetY)
        }
        body.BrakingX = brakeX
        body.BrakingY = brakeY
        var active bool = x != 0 || y != 0; _ = active
        var heading float64 = math.Atan2(float64(y), float64(x)) + (float64(movementOffset) * math.Pi / 180); _ = heading
        var goalX float64 = func() float64 { if active { return speed * math.Cos(float64(heading)) }; return 0.0 }(); _ = goalX
        var goalY float64 = func() float64 { if active { return speed * math.Sin(float64(heading)) }; return 0.0 }(); _ = goalY
        var difference float64 = math.Hypot(float64(goalX - body.Vx), float64(goalY - body.Vy)); _ = difference
        var limit float64 = dt * (func() float64 { if active { return acceleration }; return deceleration }()); _ = limit
        if difference <= limit {
            body.Vx = goalX
            body.Vy = goalY
        } else {
            body.Vx += (goalX - body.Vx) * limit / difference
            body.Vy += (goalY - body.Vy) * limit / difference
        }
        if brakeX {
            body.Vx = GDTopDownMotion_ArrivalVelocity(body.TargetX - layer.GetXP(), speed, deceleration, dt)
            if !diagonals {
                body.Vy = 0.0
            }
        }
        if brakeY {
            body.Vy = GDTopDownMotion_ArrivalVelocity(body.TargetY - layer.GetYP(), speed, deceleration, dt)
            if !diagonals {
                body.Vx = 0.0
            }
        }
        if !this.Moving(layer) {
            body.Barriers.Clear()
            return
        }
        body.MovementAngle = (float64(math.Atan2(float64(body.Vy), float64(body.Vx))) * 180 / math.Pi)
        if body.PixelIsometric {
            var projected float64 = math.Sqrt(float64(0.5)) * dt; _ = projected
            body.RemainderX += (body.Vx - body.Vy) * projected
            body.RemainderY += (body.Vx + body.Vy) * projected * 0.5
        } else {
            body.RemainderX += body.Vx * dt
            body.RemainderY += body.Vy * dt
        }
        var dx int = int(body.RemainderX); _ = dx
        var dy int = int(body.RemainderY); _ = dy
        body.RemainderX -= float64(dx)
        body.RemainderY -= float64(dy)
        if rotate {
            var diff float64 = math.Remainder(float64((float64(math.Atan2(float64(body.Vy), float64(body.Vx))) * 180 / math.Pi) + offset - float64(layer.GDGameLayer_().GdObject.Angle())), float64(360)); _ = diff
            body.RemainderAngle += max(-turnRate * dt, min(diff, turnRate * dt))
            var change int = int(body.RemainderAngle); _ = change
            body.RemainderAngle -= float64(change)
            if change != 0 {
                layer.GDGameLayer_().GdObject.SetAngle(int16((int(layer.GDGameLayer_().GdObject.Angle()) + change)), layer)
            }
        }
        if brakeX && layer.GetXP() + dx == body.TargetX {
            body.Vx = 0.0
            body.RemainderX = 0.0
        }
        if brakeY && layer.GetYP() + dy == body.TargetY {
            body.Vy = 0.0
            body.RemainderY = 0.0
        }
        var nextX int = layer.GetXP() + dx; _ = nextX
        var nextY int = layer.GetYP() + dy; _ = nextY
        if body.NavigationCollision && !state.Navigation.Traversable(nextX, nextY) {
            if state.Navigation.Traversable(nextX, layer.GetYP()) {
                nextY = layer.GetYP()
            } else if state.Navigation.Traversable(layer.GetXP(), nextY) {
                nextX = layer.GetXP()
            } else {
                nextX = layer.GetXP()
                nextY = layer.GetYP()
            }
        }
        body.NavigationCollision = false
        layer.SetPosition(nextX, nextY, layer.GetZP())
        layer.UpdateGDObject(elapsed)
        for barrier := range Java_DesktopRange[IGDGameLayer](body.Barriers) { _ = barrier;
            if !barrier.IsDestroyed() {
                this.PushOut(layer, barrier, body)
            }
        }
        body.Barriers.Clear()
}

type GDTopDownMotion_Motion struct {
    Vx float64
    Vy float64
    RemainderX float64
    RemainderY float64
    RemainderAngle float64
    MovementAngle float64
    SpeedSetting float64
    DecelerationSetting float64
    DefaultControls int
    Controls int
    CellSize int
    OffsetX int
    OffsetY int
    BrakingX bool
    BrakingY bool
    PixelIsometric bool
    NavigationCollision bool
    TargetX int
    TargetY int
    Barriers *ArrayList
}


func (this *GDTopDownMotion_Motion) initFields() {
        
        
        
        
        
        
        this.SpeedSetting = float64(-1)
        this.DecelerationSetting = float64(-1)
        this.DefaultControls = -1
        
        
        
        
        
        
        
        
        
        
        this.Barriers = NewArrayList()
}

func NewGDTopDownMotion_Motion() *GDTopDownMotion_Motion {
javaObject := new(GDTopDownMotion_Motion)
 return JavaInit_NewGDTopDownMotion_Motion(javaObject, javaObject) }
func JavaInit_NewGDTopDownMotion_Motion(this *GDTopDownMotion_Motion, javaSelf any) *GDTopDownMotion_Motion {
    
    this.initFields()
    return this
}


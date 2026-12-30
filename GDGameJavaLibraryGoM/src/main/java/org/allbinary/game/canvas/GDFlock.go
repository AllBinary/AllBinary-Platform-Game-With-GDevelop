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

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
type GDFlock struct {
    Flock *JavaTypedMap[IGDGameLayer, *Bird]
    Stepped *JavaTypedMap[IBasicArrayList, int64]
    Birds []*Bird
}


func (this *GDFlock) initFields() {
    this.Flock = NewJavaTypedMap[IGDGameLayer, *Bird]()
    this.Stepped = NewJavaTypedMap[IBasicArrayList, int64]()
    this.Birds = make([]*Bird, 0)
}

func NewGDFlock() *GDFlock {
javaObject := new(GDFlock)
 return JavaInit_NewGDFlock(javaObject, javaObject) }
func JavaInit_NewGDFlock(this *GDFlock, javaSelf any) *GDFlock {
    
    this.initFields()
    return this
}


func (this *GDFlock) Bird(layer IGDGameLayer) *Bird {
layer = JavaDesktopDynamic(layer)

        if !this.Flock.ContainsKey(layer) {
            var bird *Bird = NewBird(); _ = bird
            bird.X = float64(layer.GetXP())
            bird.Y = float64(layer.GetYP())
            this.Flock.Put(layer, bird)
        }
        return this.Flock.Get(layer)
}


func (this *GDFlock) Set(layer IGDGameLayer, key string, value float64) {
layer = JavaDesktopDynamic(layer)

        var bird *Bird = this.Bird(layer); _ = bird
        bird.Changed |= GDFlock_SettingMask(key)
        GDFlock_Apply(bird, key, value)
}


func GDFlock_SettingMask(key string) int {
        switch key {
            case "MaxSpeed":
                return 1
            case "MaxAcceleration":
                return 2
            case "AlignmentWeight":
                return 4
            case "SeparationWeight":
                return 8
            case "CohesionWeight":
                return 16
            case "AlignmentRadius":
                return 32
            case "SeparationRadius":
                return 64
            case "CohesionRadius":
                return 128
            default:
                return 0
        }
    panic("unreachable")
}


func (this *GDFlock) NeedsConfiguration(layer IGDGameLayer) bool {
layer = JavaDesktopDynamic(layer)

        return !this.Bird(layer).Configured
}


func (this *GDFlock) Initial(layer IGDGameLayer, key string, value float64) {
layer = JavaDesktopDynamic(layer)

        var bird *Bird = this.Bird(layer); _ = bird
        if (bird.Changed & GDFlock_SettingMask(key)) == 0 {
            GDFlock_Apply(bird, key, value)
        }
}


func GDFlock_Apply(bird *Bird, key string, value float64) {
        switch key {
            case "MaxSpeed":
                bird.Speed = max(0.0, value)
                break
            case "MaxAcceleration":
                bird.Acceleration = max(0.0, value)
                break
            case "AlignmentWeight":
                bird.Alignment = value
                break
            case "SeparationWeight":
                bird.Separation = value
                break
            case "CohesionWeight":
                bird.Cohesion = value
                break
            case "AlignmentRadius":
                bird.AlignmentRadius = max(0.0, value)
                break
            case "SeparationRadius":
                bird.SeparationRadius = max(0.0, value)
                break
            case "CohesionRadius":
                bird.CohesionRadius = max(0.0, value)
                break
        }
}


func (this *GDFlock) Seek_1(layer IGDGameLayer, target IGDGameLayer, weight float64) {
layer = JavaDesktopDynamic(layer)

target = JavaDesktopDynamic(target)

        this.Seek(layer, float64(target.GDGameLayer_().GdObject.CenterX()), float64(target.GDGameLayer_().GdObject.CenterY()), weight)
}

// Java overloads of GDFlock.seek
func (this *GDFlock) Seek(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[IGDGameLayer](args[1], pass) && Java_IsArg[float64](args[2], pass) {
            this.Seek_1(Java_Arg[IGDGameLayer](args[0]), Java_Arg[IGDGameLayer](args[1]), Java_Arg[float64](args[2]))
            return
        }
        if len(args) == 4 && Java_IsArg[IGDGameLayer](args[0], pass) && Java_IsArg[float64](args[1], pass) && Java_IsArg[float64](args[2], pass) && Java_IsArg[float64](args[3], pass) {
            this.Seek_2(Java_Arg[IGDGameLayer](args[0]), Java_Arg[float64](args[1]), Java_Arg[float64](args[2]), Java_Arg[float64](args[3]))
            return
        }
    }
    panic("No Java overload of GDFlock.seek for the arguments")
}


func (this *GDFlock) Seek_2(layer IGDGameLayer, x float64, y float64, weight float64) {
layer = JavaDesktopDynamic(layer)

        this.Bird(layer).Point(x - float64(layer.GDGameLayer_().GdObject.CenterX()), y - float64(layer.GDGameLayer_().GdObject.CenterY()), weight)
}


func (this *GDFlock) Avoid(layer IGDGameLayer, x float64, y float64, radius float64, weight float64) {
layer = JavaDesktopDynamic(layer)

        var bird *Bird = this.Bird(layer); _ = bird
        var speed float64 = math.Hypot(float64(bird.Vx), float64(bird.Vy)); _ = speed
        if speed == 0.0 || radius <= 0.0 {
            return
        }
        var dx float64 = x - float64(layer.GDGameLayer_().GdObject.CenterX()); _ = dx
        var dy float64 = y - float64(layer.GDGameLayer_().GdObject.CenterY()); _ = dy
        var distance float64 = (bird.Vy * dx - bird.Vx * dy) / speed; _ = distance
        if distance > 0.0 && distance < radius {
            bird.Point(-dy, dx, weight)
        } else if distance < 0.0 && distance > -radius {
            bird.Point(dy, -dx, weight)
        }
}


// throws Exception
func (this *GDFlock) Step(layers IBasicArrayList, frame int64, elapsed int64, rotate bool) {
layers = JavaDesktopDynamic(layers)

        if this.Stepped.ContainsKey(layers) && this.Stepped.Get(layers) == frame {
            return
        }
        this.Stepped.Put(layers, frame)
        var size int = layers.Size(); _ = size
        if len(this.Birds) < size {
            this.Birds = make([]*Bird, size)
        }
        for i := int(0); i < size; i++ {
            var layer IGDGameLayer = func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = layer
            var bird *Bird = this.Bird(layer); _ = bird
            if int64(layer.GetXP()) != int64(math.Floor(float64(bird.X) + 0.5)) {
                bird.X = float64(layer.GetXP())
            }
            if int64(layer.GetYP()) != int64(math.Floor(float64(bird.Y) + 0.5)) {
                bird.Y = float64(layer.GetYP())
            }
            bird.Rotate = rotate
            bird.Configured = true
            this.Birds[i] = bird
        }
        for i := int(0); i < size; i++ {
            this.Birds[i].Steer(this.Birds, size)
        }
        var seconds float64 = float64(max(0, elapsed)) * 0.001; _ = seconds
        for i := int(0); i < size; i++ {
            this.Birds[i].Move(func() IGDGameLayer { value := any(layers.Get(i)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(), seconds)
        }
}


func (this *GDFlock) Remove(layer IGDGameLayer) {
layer = JavaDesktopDynamic(layer)

        this.Flock.Remove(layer)
}


func (this *GDFlock) Clear() {
        this.Flock.Clear()
        this.Stepped.Clear()
        this.Birds = make([]*Bird, 0)
}

type Bird struct {
    X float64
    Y float64
    Vx float64
    Vy float64
    Ax float64
    Ay float64
    RequestX float64
    RequestY float64
    Speed float64
    Acceleration float64
    Cohesion float64
    Separation float64
    Alignment float64
    CohesionRadius float64
    SeparationRadius float64
    AlignmentRadius float64
    Rotate bool
    Configured bool
    Changed int
}


func (this *Bird) initFields() {
        
        
        
        
        
        
        
        
        this.Speed = 360.0
        this.Acceleration = 360.0
        this.Cohesion = 1.0
        this.Separation = 10.0
        this.Alignment = 1.0
        this.CohesionRadius = 64.0
        this.SeparationRadius = 32.0
        this.AlignmentRadius = 48.0
        this.Rotate = true
        
        
}

func NewBird() *Bird {
javaObject := new(Bird)
 return JavaInit_NewBird(javaObject, javaObject) }
func JavaInit_NewBird(this *Bird, javaSelf any) *Bird {
    
    this.initFields()
    return this
}
    

    func (this *Bird) Point(dx float64, dy float64, weight float64) {
            var length float64 = math.Hypot(float64(dx), float64(dy)); _ = length
            if length > 0.0 {
                this.RequestX += weight * dx / length
                this.RequestY += weight * dy / length
            }
    }
    

    func (this *Bird) Steer(neighbors []*Bird, size int) {
            var separateX float64 = 0.0; _ = separateX
            var separateY float64 = 0.0; _ = separateY
            var alignX float64 = 0.0; _ = alignX
            var alignY float64 = 0.0; _ = alignY
            var gatherX float64 = 0.0; _ = gatherX
            var gatherY float64 = 0.0; _ = gatherY
            var close_ float64 = this.SeparationRadius * this.SeparationRadius; _ = close_
            var parallel float64 = this.AlignmentRadius * this.AlignmentRadius; _ = parallel
            var gather float64 = this.CohesionRadius * this.CohesionRadius; _ = gather
            for i := int(0); i < size; i++ {
                var other *Bird = neighbors[i]; _ = other
                if Java_SameObject(other, this) {
                    continue
                }
                var dx float64 = other.X - this.X; _ = dx
                var dy float64 = other.Y - this.Y; _ = dy
                var distance float64 = dx * dx + dy * dy; _ = distance
                if distance < close_ && distance > 0.0 {
                    separateX -= dx / distance
                    separateY -= dy / distance
                }
                if distance < parallel {
                    alignX += other.Vx
                    alignY += other.Vy
                }
                if distance < gather {
                    gatherX += dx
                    gatherY += dy
                }
            }
            this.Point(separateX, separateY, this.Separation)
            this.Point(alignX, alignY, this.Alignment)
            this.Point(gatherX, gatherY, this.Cohesion)
            var desired float64 = math.Hypot(float64(this.RequestX), float64(this.RequestY)); _ = desired
            var factor float64 = func() float64 { if desired > 0.0 { return this.Speed / desired }; return 0.0 }(); _ = factor
            this.Ax = this.RequestX * factor - this.Vx
            this.Ay = this.RequestY * factor - this.Vy
            var length float64 = math.Hypot(float64(this.Ax), float64(this.Ay)); _ = length
            if length > this.Acceleration {
                this.Ax *= this.Acceleration / length
                this.Ay *= this.Acceleration / length
            }
            this.RequestX = 0.0
            this.RequestY = 0.0
    }
    

    // throws Exception
    func (this *Bird) Move(layer IGDGameLayer, seconds float64) {
layer = JavaDesktopDynamic(layer)

            var oldX float64 = this.Vx; _ = oldX
            var oldY float64 = this.Vy; _ = oldY
            this.Vx += this.Ax * seconds
            this.Vy += this.Ay * seconds
            var length float64 = math.Hypot(float64(this.Vx), float64(this.Vy)); _ = length
            if length > this.Speed {
                this.Vx *= this.Speed / length
                this.Vy *= this.Speed / length
            }
            this.X += (oldX + this.Vx) * seconds * 0.5
            this.Y += (oldY + this.Vy) * seconds * 0.5
            var anyType IGDObject = layer.GDGameLayer_().GdObject; _ = anyType
            anyType.SetX(int(int64(math.Floor(float64(this.X) + 0.5))))
            anyType.SetY(int(int64(math.Floor(float64(this.Y) + 0.5))))
            if this.Rotate && length > 0.0 {
                var heading int16 = int16(Java_FloorMod(int(int64(math.Floor(float64((float64(math.Atan2(float64(this.Vy), float64(this.Vx))) * 180 / math.Pi)) + 0.5))), 360)); _ = heading
                if len(layer.GDGameLayer_().WorldImage) > 0 {
                    anyType.SetAngle(heading)
                } else {
                    anyType.SetAngle(heading, layer)
                }
            }
            layer.UpdatePosition()
    }


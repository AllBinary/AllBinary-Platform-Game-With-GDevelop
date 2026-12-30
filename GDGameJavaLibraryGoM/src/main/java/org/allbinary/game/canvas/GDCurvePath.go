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

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
type GDCurvePath struct {
    Paths *JavaTypedMap[string, *GDCurvePath_Track]
    Motions *JavaTypedMap[IGDGameLayer, *GDCurvePath_Motion]
}


func (this *GDCurvePath) initFields() {
    this.Paths = NewJavaTypedMap[string, *GDCurvePath_Track]()
    this.Motions = NewJavaTypedMap[IGDGameLayer, *GDCurvePath_Motion]()
}

func NewGDCurvePath() *GDCurvePath {
javaObject := new(GDCurvePath)
 return JavaInit_NewGDCurvePath(javaObject, javaObject) }
func JavaInit_NewGDCurvePath(this *GDCurvePath, javaSelf any) *GDCurvePath {
    
    this.initFields()
    return this
}


func (this *GDCurvePath) Create(name string, svg string) {
        var track *GDCurvePath_Track = NewGDCurvePath_Track(); _ = track
        track.Parse(svg)
        this.Paths.Put(name, track)
}


func (this *GDCurvePath) Endpoint(name string, horizontal bool) float64 {
        if !this.Paths.ContainsKey(name) {
            return 0.0
        }
        var track *GDCurvePath_Track = Java_CollectionValue[*GDCurvePath_Track](this.Paths.Get(name)); _ = track
        return func() float64 { if horizontal { return track.X }; return track.Y }()
}


func (this *GDCurvePath) Scale(name string, x float64, y float64) {
        var result *GDCurvePath_Track = NewGDCurvePath_Track(); _ = result
        for point := range Java_DesktopRange[[]float64](this.Paths.Get(name).Points) { _ = point;
            result.Add(x * point[0], y * point[1])
        }
        this.Paths.Put(name, result)
}


func (this *GDCurvePath) Assign(owner IGDGameLayer, name string, repeat bool) {
owner = JavaDesktopDynamic(owner)

        this.Motions.Put(owner, NewGDCurvePath_Motion(this.Paths.Get(name), owner, repeat))
}


func (this *GDCurvePath) Position(owner IGDGameLayer, offset float64) {
owner = JavaDesktopDynamic(owner)

        if this.Motions.ContainsKey(owner) {
            this.Motions.Get(owner).Offset = offset
        }
}


func (this *GDCurvePath) Accelerate(owner IGDGameLayer, target float64, amount float64) {
owner = JavaDesktopDynamic(owner)

        if !this.Motions.ContainsKey(owner) {
            return
        }
        var motion *GDCurvePath_Motion = Java_CollectionValue[*GDCurvePath_Motion](this.Motions.Get(owner)); _ = motion
        motion.Target = target
        motion.Acceleration = max(amount, -(amount))
}


func (this *GDCurvePath) Speed(owner IGDGameLayer) float64 {
owner = JavaDesktopDynamic(owner)

        return func() float64 { if this.Motions.ContainsKey(owner) { return this.Motions.Get(owner).Speed }; return 0.0 }()
}


func (this *GDCurvePath) Angle(owner IGDGameLayer) float64 {
owner = JavaDesktopDynamic(owner)

        return func() float64 { if this.Motions.ContainsKey(owner) { return this.Motions.Get(owner).Angle }; return 0.0 }()
}


// throws Exception
func (this *GDCurvePath) Step(layer IGDGameLayer, delta int64) {
layer = JavaDesktopDynamic(layer)

        if !this.Motions.ContainsKey(layer) {
            return
        }
        var motion *GDCurvePath_Motion = Java_CollectionValue[*GDCurvePath_Motion](this.Motions.Get(layer)); _ = motion
        var change float64 = motion.Acceleration * float64(delta) / 1000.0; _ = change
        motion.Speed += max(-change, min(change, motion.Target - motion.Speed))
        var track *GDCurvePath_Track = motion.Track; _ = track
        motion.Offset += motion.Speed * float64(delta) / 1000.0
        if motion.Repeat {
            motion.Offset -= math.Floor(float64(motion.Offset / track.Length)) * track.Length
        } else {
            motion.Offset = max(0.0, min(track.Length, motion.Offset))
        }
        var high int = track.Points.Size() - 1; _ = high
        var low int = 0; _ = low
        for high - low > 1 {
            var middle int = (high + low) / 2; _ = middle
            if Java_CollectionValue[[]float64](track.Points.Get(middle))[2] < motion.Offset {
                low = middle
            } else {
                high = middle
            }
        }
        var a []float64 = Java_CollectionValue[[]float64](track.Points.Get(low)); _ = a
        var b []float64 = Java_CollectionValue[[]float64](track.Points.Get(high)); _ = b
        var t float64 = (motion.Offset - a[2]) / max(0.000001, b[2] - a[2]); _ = t
        motion.Angle = (float64(math.Atan2(float64(b[1] - a[1]), float64(b[0] - a[0]))) * 180 / math.Pi) + float64((func() int { if motion.Speed < 0.0 { return 180 }; return 0 }()))
        if motion.Angle < 0.0 {
            motion.Angle += 360.0
        }
        layer.GDGameLayer_().GdObject.SetX(int(int64(math.Floor(float64(motion.X + a[0] + (b[0] - a[0]) * t) + 0.5))))
        layer.GDGameLayer_().GdObject.SetY(int(int64(math.Floor(float64(motion.Y + a[1] + (b[1] - a[1]) * t) + 0.5))))
        layer.UpdatePosition()
}

type GDCurvePath_Track struct {
    Points *ArrayList
    Length float64
    X float64
    Y float64
    Cx float64
    Cy float64
}


func (this *GDCurvePath_Track) initFields() {
        this.Points = NewArrayList()
        
        
        
        
        
}

func NewGDCurvePath_Track() *GDCurvePath_Track {
javaObject := new(GDCurvePath_Track)
 return JavaInit_NewGDCurvePath_Track(javaObject, javaObject) }
func JavaInit_NewGDCurvePath_Track(this *GDCurvePath_Track, javaSelf any) *GDCurvePath_Track {
    
    this.initFields()
    return this
}
    

    func (this *GDCurvePath_Track) Add(x float64, y float64) {
            if !this.Points.IsEmpty() {
                this.Length += math.Hypot(float64(x - this.X), float64(y - this.Y))
            }
            this.X = x
            this.Y = y
            this.Points.Add([]float64{x, y, this.Length})
    }
    

    func (this *GDCurvePath_Track) Cubic(a float64, b float64, c float64, d float64, e float64, f float64) {
            var startX float64 = this.X; _ = startX
            var startY float64 = this.Y; _ = startY
            for i := int(1); i <= 48; i++ {
                var t float64 = float64(i) / 48.0; _ = t
                var u float64 = 1.0 - t; _ = u
                this.Add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f)
            }
            this.Cx = c
            this.Cy = d
    }
    

    func (this *GDCurvePath_Track) Parse(svg string) {
            var index int = 0; _ = index
            var mode rune = 'M'; _ = mode
            var values []float64 = make([]float64, 6); _ = values
            var count int = 0; _ = count
            for index < len(svg) {
                var first rune = rune(svg[index]); _ = first
                if unicode.IsSpace(first) || first == ',' {
                    index++
                    continue
                }
                if unicode.IsLetter(first) {
                    mode = first
                    index++
                    if mode == 'z' || mode == 'Z' {
                        this.Add(Java_CollectionValue[[]float64](this.Points.Get(0))[0], Java_CollectionValue[[]float64](this.Points.Get(0))[1])
                    }
                    continue
                }
                var start int = index; _ = start
                if first == '-' || first == '+' {
                    index++
                }
                for index < len(svg) && unicode.IsDigit(rune(svg[index])) {
                    index++
                }
                if index < len(svg) && rune(svg[index]) == '.' {
                    index++
                    for index < len(svg) && unicode.IsDigit(rune(svg[index])) {
                        index++
                    }
                }
                var base float64 = func() float64 { if Character_IsLowerCase(mode) { return (func() float64 { if count % 2 == 0 { return this.X }; return this.Y }()) }; return 0.0 }(); _ = base
                values[Java_PostIncrement(&count)] = base + float64(Java_ParseDouble(svg[start:index]))
                switch unicode.ToUpper(mode) {
                    case 'M', 'L':
                        if count == 2 {
                            this.Add(values[0], values[1])
                            count = 0
                        }
                        break
                    case 'C':
                        if count == 6 {
                            this.Cubic(values[0], values[1], values[2], values[3], values[4], values[5])
                            count = 0
                        }
                        break
                    case 'S':
                        if count == 4 {
                            this.Cubic(2.0 * this.X - this.Cx, 2.0 * this.Y - this.Cy, values[0], values[1], values[2], values[3])
                            count = 0
                        }
                        break
                    default:
                        panic(errors.New(JavaDesktopString("Unsupported SVG command " + string(rune(mode)))))
                }
            }
            if count != 0 || this.Length == 0.0 {
                panic(errors.New(JavaDesktopString("Incomplete SVG path")))
            }
    }

type GDCurvePath_Motion struct {
    Track *GDCurvePath_Track
    X float64
    Y float64
    Repeat bool
    Speed float64
    Target float64
    Acceleration float64
    Offset float64
    Angle float64
}


func (this *GDCurvePath_Motion) initFields() {
        
        
        
        
        
        
        
        
        
}
    

    func NewGDCurvePath_Motion(track *GDCurvePath_Track, layer IGDGameLayer, repeat bool) *GDCurvePath_Motion {
layer = JavaDesktopDynamic(layer)

javaObject := new(GDCurvePath_Motion)
 return JavaInit_NewGDCurvePath_Motion(javaObject, javaObject, track, layer, repeat) }
func JavaInit_NewGDCurvePath_Motion(this *GDCurvePath_Motion, javaSelf any, track *GDCurvePath_Track, layer IGDGameLayer, repeat bool) *GDCurvePath_Motion {
layer = JavaDesktopDynamic(layer)

        
        this.initFields()
            this.Track = track
            this.X = float64(layer.GetXP()) - Java_CollectionValue[[]float64](track.Points.Get(0))[0]
            this.Y = float64(layer.GetYP()) - Java_CollectionValue[[]float64](track.Points.Get(0))[1]
            this.Repeat = repeat
        return this
    }


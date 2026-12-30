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

// Scene-local 2D simplex noise for procedural terrain expressions. 
type GDNoise2D struct {
    Permutation []int
    SeedField int
}

var GDNoise2D_SKEW float64 = (math.Sqrt(float64(3)) - 1.0) / 2.0
var GDNoise2D_UNSKEW float64 = (3.0 - math.Sqrt(float64(3))) / 6.0
var GDNoise2D_X []int = []int{1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0}
var GDNoise2D_Y []int = []int{1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1}

func (this *GDNoise2D) initFields() {
    this.Permutation = make([]int, 256)
    
}


func NewGDNoise2D() *GDNoise2D {
    this := &GDNoise2D{}
    this.initFields()
        this.SetSeed(0)
    return this
}


func (this *GDNoise2D) Seed() int {
        return this.SeedField
}


func (this *GDNoise2D) SetSeed(seed int) {
        this.SeedField = seed
        var random *Random = NewRandom(seed); _ = random
        for i := int(0); i < len(this.Permutation); i++ {
            var j int = random.NextInt(i + 1); _ = j
            this.Permutation[i] = this.Permutation[j]
            this.Permutation[j] = i
        }
}


func (this *GDNoise2D) Contribution(i int, j int, x float64, y float64) float64 {
        var weight float64 = 0.5 - x * x - y * y; _ = weight
        if weight <= 0.0 {
            return 0.0
        }
        var gradient int = this.Permutation[(i + this.Permutation[j & 255]) & 255] % len(GDNoise2D_X); _ = gradient
        var square float64 = weight * weight; _ = square
        return square * square * (x * float64(GDNoise2D_X[gradient]) + y * float64(GDNoise2D_Y[gradient]))
}


func (this *GDNoise2D) Value(x float64, y float64) float64 {
        var skew float64 = (x + y) * float64(GDNoise2D_SKEW); _ = skew
        var i int = int(math.Floor(float64(x + skew))); _ = i
        var j int = int(math.Floor(float64(y + skew))); _ = j
        var unskew float64 = (i + j) * GDNoise2D_UNSKEW; _ = unskew
        var a float64 = x - float64(i) + unskew; _ = a
        var b float64 = y - float64(j) + unskew; _ = b
        var stepX int = func() int { if a > b { return 1 }; return 0 }(); _ = stepX
        var stepY int = 1 - stepX; _ = stepY
        var far float64 = 2 * GDNoise2D_UNSKEW - 1; _ = far
        var total float64 = this.Contribution(i, j, a, b) + this.Contribution(i + stepX, j + stepY, a - float64(stepX) + float64(GDNoise2D_UNSKEW), b - float64(stepY) + float64(GDNoise2D_UNSKEW)) + this.Contribution(i + 1, j + 1, a + far, b + far); _ = total
        return float64(max(-1.0, float64(min(1.0, 70.0 * total))))
}


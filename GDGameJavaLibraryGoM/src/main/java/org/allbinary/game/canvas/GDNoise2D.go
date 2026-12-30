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

var GDNoise2D_SKEW float64 
var GDNoise2D_UNSKEW float64 
var GDNoise2D_X []int 
var GDNoise2D_Y []int 

func (this *GDNoise2D) initFields() {
    this.Permutation = make([]int, 256)
    
}


func NewGDNoise2D() *GDNoise2D {
javaObject := new(GDNoise2D)
 return JavaInit_NewGDNoise2D(javaObject, javaObject) }
func JavaInit_NewGDNoise2D(this *GDNoise2D, javaSelf any) *GDNoise2D {
GDNoise2D_EnsureInitialized()

    
    this.initFields()
        this.SetSeed(0)
    return this
}


func (this *GDNoise2D) Seed() int {
        return this.SeedField
}


func (this *GDNoise2D) SetSeed(seed int) {
        this.SeedField = seed
        var random *Random = NewRandom(int64(seed)); _ = random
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
        var gradient int = this.Permutation[(i + this.Permutation[j & 255]) & 255] % len((*GDNoise2D_X_Access())); _ = gradient
        var square float64 = weight * weight; _ = square
        return square * square * (x * float64((*GDNoise2D_X_Access())[gradient]) + y * float64((*GDNoise2D_Y_Access())[gradient]))
}


func (this *GDNoise2D) Value(x float64, y float64) float64 {
        var skew float64 = (x + y) * (*GDNoise2D_SKEW_Access()); _ = skew
        var i int = int(math.Floor(float64(x + skew))); _ = i
        var j int = int(math.Floor(float64(y + skew))); _ = j
        var unskew float64 = float64((i + j)) * (*GDNoise2D_UNSKEW_Access()); _ = unskew
        var a float64 = x - float64(i) + unskew; _ = a
        var b float64 = y - float64(j) + unskew; _ = b
        var stepX int = func() int { if a > b { return 1 }; return 0 }(); _ = stepX
        var stepY int = 1 - stepX; _ = stepY
        var far float64 = 2.0 * (*GDNoise2D_UNSKEW_Access()) - 1.0; _ = far
        var total float64 = this.Contribution(i, j, a, b) + this.Contribution(i + stepX, j + stepY, a - float64(stepX) + (*GDNoise2D_UNSKEW_Access()), b - float64(stepY) + (*GDNoise2D_UNSKEW_Access())) + this.Contribution(i + 1, j + 1, a + far, b + far); _ = total
        return max(-1.0, min(1.0, 70.0 * total))
}


var GDNoise2D_classInit JavaClassInit
func GDNoise2D_EnsureInitialized() {
GDNoise2D_classInit.Ensure(func() {
GDNoise2D_SKEW = (math.Sqrt(float64(3)) - 1.0) / 2.0
GDNoise2D_UNSKEW = (3.0 - math.Sqrt(float64(3))) / 6.0
GDNoise2D_X = []int{1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0}
GDNoise2D_Y = []int{1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1}
})
}
func GDNoise2D_SKEW_Access() *float64 { GDNoise2D_EnsureInitialized(); return &GDNoise2D_SKEW }
func GDNoise2D_UNSKEW_Access() *float64 { GDNoise2D_EnsureInitialized(); return &GDNoise2D_UNSKEW }
func GDNoise2D_X_Access() *[]int { GDNoise2D_EnsureInitialized(); return &GDNoise2D_X }
func GDNoise2D_Y_Access() *[]int { GDNoise2D_EnsureInitialized(); return &GDNoise2D_Y }

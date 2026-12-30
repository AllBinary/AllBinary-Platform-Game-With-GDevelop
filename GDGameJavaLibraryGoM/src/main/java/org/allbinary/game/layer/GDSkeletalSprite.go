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

// A single optional animation binding per live layer. 
type GDSkeletalSprite struct {
    FractionalMillis float64
    HorizontalAnchor float32
    VerticalAnchor float32
}

var GDSkeletalSprite_EMPTY *GDSkeletalSprite = NewGDSkeletalSprite()
var GDSkeletalSprite_FACTORIES *HashMap = NewHashMap()

func (this *GDSkeletalSprite) initFields() {
    
    
    
}

func NewGDSkeletalSprite() *GDSkeletalSprite {
    this := &GDSkeletalSprite{}
    this.initFields()
    return this
}


func (this *GDSkeletalSprite) OffsetX(width int) int {
        return int(math.Floor(float64(float32(width) * this.HorizontalAnchor) + 0.5))
}


func (this *GDSkeletalSprite) OffsetY(height int) int {
        return int(math.Floor(float64(float32(height) * this.VerticalAnchor) + 0.5))
}


func (this *GDSkeletalSprite) ScaledMillis(elapsed int64, speed float32) int64 {
        if elapsed <= 0 || speed == 0.0 {
            return 0
        }
        var scaled float64 = this.FractionalMillis + float64(elapsed * int64(max(float64(speed), -(float64(speed))))); _ = scaled
        var whole int64 = int64(scaled); _ = whole
        this.FractionalMillis = scaled - float64(whole)
        return whole
}


func GDSkeletalSprite_Register(key string, factory *Factory) {
        GDSkeletalSprite_FACTORIES.Put(key, factory)
}


// throws Exception
func GDSkeletalSprite_Update(layer *GDGameLayer, key string, millis int64) {
        if layer.Skeleton == GDSkeletalSprite_EMPTY {
            var factory *Factory = GDSkeletalSprite_FACTORIES.Get(key); _ = factory
            if factory == nil {
                panic(errors.New(fmt.Sprint("Missing skeletal sprite factory " + key)))
            }
            var width int = int(layer.GdObject.Width); _ = width
            var height int = int(layer.GdObject.Height); _ = height
            if width <= 0 || height <= 0 {
                return
            }
            layer.Skeleton = Factory_Create(width, height)
        }
        var clip string = layer.GdObject.GetAnimationFromIndex(layer.GdObject.Animation); _ = clip
        layer.Skeleton.SetMixDuration(layer.GdObject.AnimationMixingDuration)
        var pixels []int = layer.Skeleton.Advance(clip, func() any { if layer.AnimationPaused { return 0 }; return layer.Skeleton.ScaledMillis(millis, layer.GdObject.TimeScale) }()); _ = pixels
        if len(pixels) != 0 {
            if len(layer.WorldImage) == 0 {
                var first IImage = Image_CreateRGBImage(pixels, layer.GdObject.Width, layer.GdObject.Height, true); _ = first
                layer.WorldImage = []*GDWorldImage{NewGDWorldImage(first)}
            }
            layer.WorldImage[0].SetFrame(pixels)
        }
}


func (this *GDSkeletalSprite) SetMixDuration(seconds float32) {
}


// throws Exception
func (this *GDSkeletalSprite) Advance(clip string, millis int64) []int {
        return make([]int, 0)
}

type Factory struct {
}


func NewFactory() *Factory {
    this := &Factory{}
    return this
}
    

    // throws Exception
    func (this *Factory) Create(width int, height int) *GDSkeletalSprite {
            return GDSkeletalSprite_EMPTY
    }

type GDSkeletalSprite_Texture struct {
    Width int
    Height int
    Pixels []int
}


func (this *GDSkeletalSprite_Texture) initFields() {
        
        
        
}
    

    func NewGDSkeletalSprite_Texture(asset string) *GDSkeletalSprite_Texture {
        this := &GDSkeletalSprite_Texture{}
        this.initFields()
            var source IImage = GDWorldImage_Load(asset); _ = source
            this.Width = source.GetWidth()
            this.Height = source.GetHeight()
            this.Pixels = make([]int, this.Width * this.Height)
            source.GetRGB(this.Pixels, 0, this.Width, 0, 0, this.Width, this.Height)
        return this
    }


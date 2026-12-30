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

var GDSkeletalSprite_EMPTY *GDSkeletalSprite 
var GDSkeletalSprite_FACTORIES *JavaTypedMap[string, *Factory] 

func (this *GDSkeletalSprite) initFields() {
    
    
    
}

func NewGDSkeletalSprite() *GDSkeletalSprite {
javaObject := new(GDSkeletalSprite)
 return JavaInit_NewGDSkeletalSprite(javaObject, javaObject) }
func JavaInit_NewGDSkeletalSprite(this *GDSkeletalSprite, javaSelf any) *GDSkeletalSprite {
GDSkeletalSprite_EnsureInitialized()

    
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
        var scaled float64 = this.FractionalMillis + float64(elapsed) * max(float64(speed), -(float64(speed))); _ = scaled
        var whole int64 = int64(scaled); _ = whole
        this.FractionalMillis = scaled - float64(whole)
        return whole
}


func GDSkeletalSprite_Register(key string, factory *Factory) {
GDSkeletalSprite_EnsureInitialized()

        (*GDSkeletalSprite_FACTORIES_Access()).Put(key, factory)
}


// throws Exception
func GDSkeletalSprite_Update(layer IGDGameLayer, key string, millis int64) {
layer = JavaDesktopDynamic(layer)

GDSkeletalSprite_EnsureInitialized()

        if layer.GDGameLayer_().Skeleton == (*GDSkeletalSprite_EMPTY_Access()) {
            var factory *Factory = Java_CollectionValue[*Factory]((*GDSkeletalSprite_FACTORIES_Access()).Get(key)); _ = factory
            if factory == nil {
                panic(errors.New(JavaDesktopString("Missing skeletal sprite factory " + key)))
            }
            var width int = layer.GDGameLayer_().GdObject.GDObject_().Width; _ = width
            var height int = layer.GDGameLayer_().GdObject.GDObject_().Height; _ = height
            if width <= 0 || height <= 0 {
                return
            }
            layer.GDGameLayer_().Skeleton = factory.Create(width, height)
        }
        var clip string = layer.GDGameLayer_().GdObject.GetAnimationFromIndex(layer.GDGameLayer_().GdObject.GDObject_().Animation); _ = clip
        layer.GDGameLayer_().Skeleton.SetMixDuration(layer.GDGameLayer_().GdObject.GDObject_().AnimationMixingDuration)
        var pixels []int = layer.GDGameLayer_().Skeleton.Advance(clip, func() int64 { if layer.GDGameLayer_().AnimationPaused { return 0 }; return layer.GDGameLayer_().Skeleton.ScaledMillis(millis, layer.GDGameLayer_().GdObject.GDObject_().TimeScale) }()); _ = pixels
        if len(pixels) != 0 {
            if len(layer.GDGameLayer_().WorldImage) == 0 {
                var first IImage = Image_CreateRGBImage(pixels, layer.GDGameLayer_().GdObject.GDObject_().Width, layer.GDGameLayer_().GdObject.GDObject_().Height, true); _ = first
                layer.GDGameLayer_().WorldImage = []*GDWorldImage{NewGDWorldImage(first)}
            }
            layer.GDGameLayer_().WorldImage[0].SetFrame(pixels)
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
javaObject := new(Factory)
 return JavaInit_NewFactory(javaObject, javaObject) }
func JavaInit_NewFactory(this *Factory, javaSelf any) *Factory {
    
    return this
}
    

    // throws Exception
    func (this *Factory) Create(width int, height int) *GDSkeletalSprite {
            return (*GDSkeletalSprite_EMPTY_Access())
    }

type Texture struct {
    Width int
    Height int
    Pixels []int
}


func (this *Texture) initFields() {
        
        
        
}
    

    func NewTexture(asset string) *Texture {
javaObject := new(Texture)
 return JavaInit_NewTexture(javaObject, javaObject, asset) }
func JavaInit_NewTexture(this *Texture, javaSelf any, asset string) *Texture {
        
        this.initFields()
            var source IImage = GDWorldImage_Load(asset); _ = source
            this.Width = source.GetWidth()
            this.Height = source.GetHeight()
            this.Pixels = make([]int, this.Width * this.Height)
            source.GetRGB(this.Pixels, 0, this.Width, 0, 0, this.Width, this.Height)
        return this
    }


var GDSkeletalSprite_classInit JavaClassInit
func GDSkeletalSprite_EnsureInitialized() {
GDSkeletalSprite_classInit.Ensure(func() {
GDSkeletalSprite_EMPTY = NewGDSkeletalSprite()
GDSkeletalSprite_FACTORIES = NewJavaTypedMap[string, *Factory]()
})
}
func GDSkeletalSprite_EMPTY_Access() **GDSkeletalSprite { GDSkeletalSprite_EnsureInitialized(); return &GDSkeletalSprite_EMPTY }
func GDSkeletalSprite_FACTORIES_Access() **JavaTypedMap[string, *Factory] { GDSkeletalSprite_EnsureInitialized(); return &GDSkeletalSprite_FACTORIES }

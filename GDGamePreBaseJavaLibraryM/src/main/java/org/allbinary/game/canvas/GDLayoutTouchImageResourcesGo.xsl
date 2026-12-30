<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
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

//Layout name=Phase1
type GD0SpecialAnimationTouchImageResources struct {
    SpecialAnimation
    ImageCopyUtil *ImageCopyUtil
    ImageScaleUtil *ImageScaleUtil
    ImageCache IImageCache
    GdResources *GDResources
    AnimationInterfaceFactoryInterfaceFactory *GD0SpecialAnimationResources
}

var GD0SpecialAnimationTouchImageResources_Instance any 

func (this *GD0SpecialAnimationTouchImageResources) initFields() {
    this.ImageCopyUtil = ImageCopyUtil_GetInstance()
    this.ImageScaleUtil = ImageScaleUtil_GetInstance()
    this.ImageCache = ImageCacheFactory_GetInstance()
    this.GdResources = GDResources_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources_GetInstance()
}


// throws Exception
func GD0SpecialAnimationTouchImageResources_GetInstanceOrCreate() *GD0SpecialAnimationTouchImageResources {
GD0SpecialAnimationTouchImageResources_EnsureInitialized()

        if (*GD0SpecialAnimationTouchImageResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationTouchImageResources_Instance_Access()) = NewGD0SpecialAnimationTouchImageResources()
        }
        return func() *GD0SpecialAnimationTouchImageResources { value := any((*GD0SpecialAnimationTouchImageResources_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationTouchImageResources; return zero }; return value.(*GD0SpecialAnimationTouchImageResources) }()
}


func GD0SpecialAnimationTouchImageResources_GetInstance() *GD0SpecialAnimationTouchImageResources {
GD0SpecialAnimationTouchImageResources_EnsureInitialized()

        return func() *GD0SpecialAnimationTouchImageResources { value := any((*GD0SpecialAnimationTouchImageResources_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationTouchImageResources; return zero }; return value.(*GD0SpecialAnimationTouchImageResources) }()
}


func NewGD0SpecialAnimationTouchImageResources() *GD0SpecialAnimationTouchImageResources {
javaObject := new(GD0SpecialAnimationTouchImageResources)
 return JavaInit_NewGD0SpecialAnimationTouchImageResources(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationTouchImageResources(this *GD0SpecialAnimationTouchImageResources, javaSelf any) *GD0SpecialAnimationTouchImageResources {
GD0SpecialAnimationTouchImageResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
        var pointFactory *PointFactory = PointFactory_GetInstance(); _ = pointFactory
        var hashTable *ABHashtable[any, any] = this.ImageCache.GetHashtableP(); _ = hashTable
        var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
        var size int; _ = size
    return this
}


func (this *GD0SpecialAnimationTouchImageResources) ValidateSprites(name string, resourceArray []string, imageArray []IImage) {
        var commonSeps *CommonSeps = CommonSeps_GetInstance(); _ = commonSeps
        var size int = len(imageArray); _ = size
        var image IImage; _ = image
        for index := int(0); index &lt; size; index++ {
            image = imageArray[index]
            if image.GetWidth() &gt; image.GetHeight() &amp;&amp; image.GetWidth() % image.GetHeight() != 0 {
                this.LogUtil.Put(JavaDesktopString(NewStringMaker().Appendint(index).Append(name).Appendint(image.GetWidth()).Append(commonSeps.COLON).Appendint(image.GetHeight())), this, this.CommonStrings.PROCESS, errors.New(fmt.Sprint()))
            }
        }
}


var GD0SpecialAnimationTouchImageResources_classInit JavaClassInit
func GD0SpecialAnimationTouchImageResources_EnsureInitialized() {
GD0SpecialAnimationTouchImageResources_classInit.Ensure(func() {
GD0SpecialAnimationTouchImageResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationTouchImageResources_Instance_Access() *any { GD0SpecialAnimationTouchImageResources_EnsureInitialized(); return &amp;GD0SpecialAnimationTouchImageResources_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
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

//Layout name=Title
type GD1SpecialAnimationTouchImageResources struct {
    SpecialAnimation
    ImageCopyUtil *ImageCopyUtil
    ImageScaleUtil *ImageScaleUtil
    ImageCache IImageCache
    GdResources *GDResources
    AnimationInterfaceFactoryInterfaceFactory *GD1SpecialAnimationResources
}

var GD1SpecialAnimationTouchImageResources_Instance any 

func (this *GD1SpecialAnimationTouchImageResources) initFields() {
    this.ImageCopyUtil = ImageCopyUtil_GetInstance()
    this.ImageScaleUtil = ImageScaleUtil_GetInstance()
    this.ImageCache = ImageCacheFactory_GetInstance()
    this.GdResources = GDResources_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources_GetInstance()
}


// throws Exception
func GD1SpecialAnimationTouchImageResources_GetInstanceOrCreate() *GD1SpecialAnimationTouchImageResources {
GD1SpecialAnimationTouchImageResources_EnsureInitialized()

        if (*GD1SpecialAnimationTouchImageResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationTouchImageResources_Instance_Access()) = NewGD1SpecialAnimationTouchImageResources()
        }
        return func() *GD1SpecialAnimationTouchImageResources { value := any((*GD1SpecialAnimationTouchImageResources_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationTouchImageResources; return zero }; return value.(*GD1SpecialAnimationTouchImageResources) }()
}


func GD1SpecialAnimationTouchImageResources_GetInstance() *GD1SpecialAnimationTouchImageResources {
GD1SpecialAnimationTouchImageResources_EnsureInitialized()

        return func() *GD1SpecialAnimationTouchImageResources { value := any((*GD1SpecialAnimationTouchImageResources_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationTouchImageResources; return zero }; return value.(*GD1SpecialAnimationTouchImageResources) }()
}


func NewGD1SpecialAnimationTouchImageResources() *GD1SpecialAnimationTouchImageResources {
javaObject := new(GD1SpecialAnimationTouchImageResources)
 return JavaInit_NewGD1SpecialAnimationTouchImageResources(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationTouchImageResources(this *GD1SpecialAnimationTouchImageResources, javaSelf any) *GD1SpecialAnimationTouchImageResources {
GD1SpecialAnimationTouchImageResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
        var pointFactory *PointFactory = PointFactory_GetInstance(); _ = pointFactory
        var hashTable *ABHashtable[any, any] = this.ImageCache.GetHashtableP(); _ = hashTable
        var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
        var size int; _ = size
    return this
}


func (this *GD1SpecialAnimationTouchImageResources) ValidateSprites(name string, resourceArray []string, imageArray []IImage) {
        var commonSeps *CommonSeps = CommonSeps_GetInstance(); _ = commonSeps
        var size int = len(imageArray); _ = size
        var image IImage; _ = image
        for index := int(0); index &lt; size; index++ {
            image = imageArray[index]
            if image.GetWidth() &gt; image.GetHeight() &amp;&amp; image.GetWidth() % image.GetHeight() != 0 {
                this.LogUtil.Put(JavaDesktopString(NewStringMaker().Appendint(index).Append(name).Appendint(image.GetWidth()).Append(commonSeps.COLON).Appendint(image.GetHeight())), this, this.CommonStrings.PROCESS, errors.New(fmt.Sprint()))
            }
        }
}


var GD1SpecialAnimationTouchImageResources_classInit JavaClassInit
func GD1SpecialAnimationTouchImageResources_EnsureInitialized() {
GD1SpecialAnimationTouchImageResources_classInit.Ensure(func() {
GD1SpecialAnimationTouchImageResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationTouchImageResources_Instance_Access() *any { GD1SpecialAnimationTouchImageResources_EnsureInitialized(); return &amp;GD1SpecialAnimationTouchImageResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

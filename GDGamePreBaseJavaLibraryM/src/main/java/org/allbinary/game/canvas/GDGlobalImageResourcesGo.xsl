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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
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

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
type GDGlobalSpecialAnimationImageResources struct {
    SpecialAnimation
    ImageCopyUtil *ImageCopyUtil
    ImageScaleUtil *ImageScaleUtil
    ImageCache IImageCache
    GdResources *GDResources
    AnimationInterfaceFactoryInterfaceFactory *GDGlobalSpecialAnimationResources
    PlatformAssetManager *PlatformAssetManager
}

var GDGlobalSpecialAnimationImageResources_Instance any 

func (this *GDGlobalSpecialAnimationImageResources) initFields() {
    this.ImageCopyUtil = ImageCopyUtil_GetInstance()
    this.ImageScaleUtil = ImageScaleUtil_GetInstance()
    this.ImageCache = ImageCacheFactory_GetInstance()
    this.GdResources = GDResources_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = GDGlobalSpecialAnimationResources_GetInstance()
    this.PlatformAssetManager = PlatformAssetManager_GetInstance()
}


// throws Exception
func GDGlobalSpecialAnimationImageResources_GetInstanceOrCreate() *GDGlobalSpecialAnimationImageResources {
GDGlobalSpecialAnimationImageResources_EnsureInitialized()

        if (*GDGlobalSpecialAnimationImageResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GDGlobalSpecialAnimationImageResources_Instance_Access()) = NewGDGlobalSpecialAnimationImageResources()
        }
        return func() *GDGlobalSpecialAnimationImageResources { value := any((*GDGlobalSpecialAnimationImageResources_Instance_Access())); if value == nil { var zero *GDGlobalSpecialAnimationImageResources; return zero }; return value.(*GDGlobalSpecialAnimationImageResources) }()
}


func GDGlobalSpecialAnimationImageResources_GetInstance() *GDGlobalSpecialAnimationImageResources {
GDGlobalSpecialAnimationImageResources_EnsureInitialized()

        return func() *GDGlobalSpecialAnimationImageResources { value := any((*GDGlobalSpecialAnimationImageResources_Instance_Access())); if value == nil { var zero *GDGlobalSpecialAnimationImageResources; return zero }; return value.(*GDGlobalSpecialAnimationImageResources) }()
}


func NewGDGlobalSpecialAnimationImageResources() *GDGlobalSpecialAnimationImageResources {
javaObject := new(GDGlobalSpecialAnimationImageResources)
 return JavaInit_NewGDGlobalSpecialAnimationImageResources(javaObject, javaObject) }
func JavaInit_NewGDGlobalSpecialAnimationImageResources(this *GDGlobalSpecialAnimationImageResources, javaSelf any) *GDGlobalSpecialAnimationImageResources {
GDGlobalSpecialAnimationImageResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
        var pointFactory *PointFactory = PointFactory_GetInstance(); _ = pointFactory
        var hashTable *ABHashtable[any, any] = this.ImageCache.GetHashtableP(); _ = hashTable
        var scale float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scale
        var size int; _ = size
    return this
}


func (this *GDGlobalSpecialAnimationImageResources) ValidateSprites(name string, resourceArray []string, imageArray []IImage) {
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


var GDGlobalSpecialAnimationImageResources_classInit JavaClassInit
func GDGlobalSpecialAnimationImageResources_EnsureInitialized() {
GDGlobalSpecialAnimationImageResources_classInit.Ensure(func() {
GDGlobalSpecialAnimationImageResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GDGlobalSpecialAnimationImageResources_Instance_Access() *any { GDGlobalSpecialAnimationImageResources_EnsureInitialized(); return &amp;GDGlobalSpecialAnimationImageResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

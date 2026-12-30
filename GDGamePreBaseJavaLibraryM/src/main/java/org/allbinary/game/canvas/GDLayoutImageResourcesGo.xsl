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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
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
type GD0SpecialAnimationImageResources struct {
    SpecialAnimation
    ImageCopyUtil *ImageCopyUtil
    ImageScaleUtil *ImageScaleUtil
    ImageCache IImageCache
    GdResources *GDResources
    PlatformAssetManager *PlatformAssetManager
    AnimationInterfaceFactoryInterfaceFactory *GD0SpecialAnimationResources
    EnemyImageArrayList IBasicArrayList
    Invader1Rectangle *Rectangle
    Invader1ImageArray []IImage
    Invader1ResourceArray []string
    Invader2Rectangle *Rectangle
    Invader2ImageArray []IImage
    Invader2ResourceArray []string
    Invader3Rectangle *Rectangle
    Invader3ImageArray []IImage
    Invader3ResourceArray []string
    ShipRectangle *Rectangle
    ShipImageArray []IImage
    ShipResourceArray []string
    BackgroundRectangle *Rectangle
    BackgroundImageArray []IImage
    BackgroundResourceArray []string
    BulletRectangle *Rectangle
    BulletImageArray []IImage
    BulletResourceArray []string
    LeftRectangle *Rectangle
    LeftImageArray []IImage
    LeftResourceArray []string
    RightRectangle *Rectangle
    RightImageArray []IImage
    RightResourceArray []string
    FireRectangle *Rectangle
    FireImageArray []IImage
    FireResourceArray []string
    ScoreTEXTRectangle *Rectangle
    ScoreNUMRectangle *Rectangle
    UFORectangle *Rectangle
    UFOImageArray []IImage
    UFOResourceArray []string
    BombRectangle *Rectangle
    BombImageArray []IImage
    BombResourceArray []string
    CountRectangle *Rectangle
    BombTextNUMRectangle *Rectangle
    BaseRectangle *Rectangle
    BaseImageArray []IImage
    BaseResourceArray []string
}

var GD0SpecialAnimationImageResources_Instance any 

func (this *GD0SpecialAnimationImageResources) initFields() {
    this.ImageCopyUtil = ImageCopyUtil_GetInstance()
    this.ImageScaleUtil = ImageScaleUtil_GetInstance()
    this.ImageCache = ImageCacheFactory_GetInstance()
    this.GdResources = GDResources_GetInstance()
    this.PlatformAssetManager = PlatformAssetManager_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources_GetInstance()
    this.EnemyImageArrayList = NewBasicArrayListD()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


// throws Exception
func GD0SpecialAnimationImageResources_GetInstanceOrCreate() *GD0SpecialAnimationImageResources {
GD0SpecialAnimationImageResources_EnsureInitialized()

        if (*GD0SpecialAnimationImageResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationImageResources_Instance_Access()) = NewGD0SpecialAnimationImageResources()
        }
        return func() *GD0SpecialAnimationImageResources { value := any((*GD0SpecialAnimationImageResources_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationImageResources; return zero }; return value.(*GD0SpecialAnimationImageResources) }()
}


func GD0SpecialAnimationImageResources_GetInstance() *GD0SpecialAnimationImageResources {
GD0SpecialAnimationImageResources_EnsureInitialized()

        return func() *GD0SpecialAnimationImageResources { value := any((*GD0SpecialAnimationImageResources_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationImageResources; return zero }; return value.(*GD0SpecialAnimationImageResources) }()
}


func (this *GD0SpecialAnimationImageResources) GetEnemyWidth(createIndex int) int {
        return int(((func() []IImage { value := any(this.EnemyImageArrayList.Get(createIndex)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }())[0].GetWidth()))
}


func (this *GD0SpecialAnimationImageResources) GetEnemyHeight(createIndex int) int {
        return int(((func() []IImage { value := any(this.EnemyImageArrayList.Get(createIndex)); if value == nil { var zero []IImage; return zero }; return value.([]IImage) }())[0].GetHeight()))
}


func (this *GD0SpecialAnimationImageResources) Invader1Width(index int) int {
        return this.Invader1ImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) Invader1Height(index int) int {
        return this.Invader1ImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) Invader2Width(index int) int {
        return this.Invader2ImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) Invader2Height(index int) int {
        return this.Invader2ImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) Invader3Width(index int) int {
        return this.Invader3ImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) Invader3Height(index int) int {
        return this.Invader3ImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) ShipWidth(index int) int {
        return this.ShipImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) ShipHeight(index int) int {
        return this.ShipImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) BackgroundWidth(index int) int {
        return this.BackgroundImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) BackgroundHeight(index int) int {
        return this.BackgroundImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) BulletWidth(index int) int {
        return this.BulletImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) BulletHeight(index int) int {
        return this.BulletImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) LeftWidth(index int) int {
        return this.LeftImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) LeftHeight(index int) int {
        return this.LeftImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) RightWidth(index int) int {
        return this.RightImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) RightHeight(index int) int {
        return this.RightImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) FireWidth(index int) int {
        return this.FireImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) FireHeight(index int) int {
        return this.FireImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) UFOWidth(index int) int {
        return this.UFOImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) UFOHeight(index int) int {
        return this.UFOImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) BombWidth(index int) int {
        return this.BombImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) BombHeight(index int) int {
        return this.BombImageArray[index].GetHeight()
}


func (this *GD0SpecialAnimationImageResources) BaseWidth(index int) int {
        return this.BaseImageArray[index].GetWidth()
}


func (this *GD0SpecialAnimationImageResources) BaseHeight(index int) int {
        return this.BaseImageArray[index].GetHeight()
}


func NewGD0SpecialAnimationImageResources() *GD0SpecialAnimationImageResources {
javaObject := new(GD0SpecialAnimationImageResources)
 return JavaInit_NewGD0SpecialAnimationImageResources(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationImageResources(this *GD0SpecialAnimationImageResources, javaSelf any) *GD0SpecialAnimationImageResources {
GD0SpecialAnimationImageResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
        var pointFactory *PointFactory = PointFactory_GetInstance(); _ = pointFactory
        var hashTable *ABHashtable[any, any] = this.ImageCache.GetHashtableP(); _ = hashTable
        var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
        var size int; _ = size
        this.Invader1ResourceArray = []string{this.GdResources.A18_25_SPACE_SHIPS_05}
        var Invader1Image0 IImage = this.ImageCache.GetWithKey(this.Invader1ResourceArray[0]); _ = Invader1Image0
        this.Invader1ImageArray = []IImage{Invader1Image0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, this.Invader1ImageArray)
        this.Invader1Rectangle = NewRectangle(pointFactory.ZERO_ZERO, this.Invader1ImageArray[0].GetWidth(), this.Invader1ImageArray[0].GetHeight())
        this.Invader2ResourceArray = []string{this.GdResources.A18_25_SPACE_SHIPS_29}
        var Invader2Image0 IImage = this.ImageCache.GetWithKey(this.Invader2ResourceArray[0]); _ = Invader2Image0
        this.Invader2ImageArray = []IImage{Invader2Image0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, this.Invader2ImageArray)
        this.Invader2Rectangle = NewRectangle(pointFactory.ZERO_ZERO, this.Invader2ImageArray[0].GetWidth(), this.Invader2ImageArray[0].GetHeight())
        this.Invader3ResourceArray = []string{this.GdResources.A18_25_SPACE_SHIPS_44}
        var Invader3Image0 IImage = this.ImageCache.GetWithKey(this.Invader3ResourceArray[0]); _ = Invader3Image0
        this.Invader3ImageArray = []IImage{Invader3Image0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, this.Invader3ImageArray)
        this.Invader3Rectangle = NewRectangle(pointFactory.ZERO_ZERO, this.Invader3ImageArray[0].GetWidth(), this.Invader3ImageArray[0].GetHeight())
        this.ShipResourceArray = []string{this.GdResources.PLAYER_18_25_SPACE_SHIPS_46}
        var ShipImage0 IImage = this.ImageCache.GetWithKey(this.ShipResourceArray[0]); _ = ShipImage0
        this.ShipImageArray = []IImage{ShipImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, this.ShipImageArray)
        this.ShipRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.ShipImageArray[0].GetWidth(), this.ShipImageArray[0].GetHeight())
        this.BackgroundResourceArray = []string{this.GdResources.BG_2}
        var BackgroundImage0 IImage = this.ImageCache.GetWithKey(this.BackgroundResourceArray[0]); _ = BackgroundImage0
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.BackgroundImageArray = []IImage{BackgroundImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray)
        this.BackgroundRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.BackgroundImageArray[0].GetWidth(), this.BackgroundImageArray[0].GetHeight())
        this.BulletResourceArray = []string{this.GdResources.LASER}
        var BulletImage0 IImage = this.ImageCache.GetWithKey(this.BulletResourceArray[0]); _ = BulletImage0
        this.BulletImageArray = []IImage{BulletImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, this.BulletImageArray)
        this.BulletRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.BulletImageArray[0].GetWidth(), this.BulletImageArray[0].GetHeight())
        this.LeftResourceArray = []string{this.GdResources.LEFT}
        var LeftImage0 IImage = this.ImageCache.GetWithKey(this.LeftResourceArray[0]); _ = LeftImage0
        this.LeftImageArray = []IImage{LeftImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, this.LeftImageArray)
        this.LeftRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.LeftImageArray[0].GetWidth(), this.LeftImageArray[0].GetHeight())
        this.RightResourceArray = []string{this.GdResources.RIGHT}
        var RightImage0 IImage = this.ImageCache.GetWithKey(this.RightResourceArray[0]); _ = RightImage0
        this.RightImageArray = []IImage{RightImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, this.RightImageArray)
        this.RightRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.RightImageArray[0].GetWidth(), this.RightImageArray[0].GetHeight())
        this.FireResourceArray = []string{this.GdResources.FIRE}
        var FireImage0 IImage = this.ImageCache.GetWithKey(this.FireResourceArray[0]); _ = FireImage0
        this.FireImageArray = []IImage{FireImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, this.FireImageArray)
        this.FireRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.FireImageArray[0].GetWidth(), this.FireImageArray[0].GetHeight())
        this.ScoreTEXTRectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
        this.ScoreNUMRectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
        this.UFOResourceArray = []string{this.GdResources.SPACESTATION_002}
        var UFOImage0 IImage = this.ImageCache.GetWithKey(this.UFOResourceArray[0]); _ = UFOImage0
        this.UFOImageArray = []IImage{UFOImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.UFO_IMAGE_ARRAY_NAME, this.UFOImageArray)
        this.UFORectangle = NewRectangle(pointFactory.ZERO_ZERO, this.UFOImageArray[0].GetWidth(), this.UFOImageArray[0].GetHeight())
        this.BombResourceArray = []string{this.GdResources.BOMB}
        var BombImage0 IImage = this.ImageCache.GetWithKey(this.BombResourceArray[0]); _ = BombImage0
        this.BombImageArray = []IImage{BombImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, this.BombImageArray)
        this.BombRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.BombImageArray[0].GetWidth(), this.BombImageArray[0].GetHeight())
        this.CountRectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
        this.BombTextNUMRectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
        this.BaseResourceArray = []string{this.GdResources.BASE}
        var BaseImage0 IImage = this.ImageCache.GetWithKey(this.BaseResourceArray[0]); _ = BaseImage0
        this.BaseImageArray = []IImage{BaseImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, this.BaseImageArray)
        this.BaseRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.BaseImageArray[0].GetWidth(), this.BaseImageArray[0].GetHeight())
        this.EnemyImageArrayList.Add(this.Invader1ImageArray)
        this.EnemyImageArrayList.Add(this.Invader2ImageArray)
        this.EnemyImageArrayList.Add(this.Invader3ImageArray)
    return this
}


func (this *GD0SpecialAnimationImageResources) ValidateSprites(name string, resourceArray []string, imageArray []IImage) {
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


var GD0SpecialAnimationImageResources_classInit JavaClassInit
func GD0SpecialAnimationImageResources_EnsureInitialized() {
GD0SpecialAnimationImageResources_classInit.Ensure(func() {
GD0SpecialAnimationImageResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationImageResources_Instance_Access() *any { GD0SpecialAnimationImageResources_EnsureInitialized(); return &amp;GD0SpecialAnimationImageResources_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,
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
type GD1SpecialAnimationImageResources struct {
    SpecialAnimation
    ImageCopyUtil *ImageCopyUtil
    ImageScaleUtil *ImageScaleUtil
    ImageCache IImageCache
    GdResources *GDResources
    PlatformAssetManager *PlatformAssetManager
    AnimationInterfaceFactoryInterfaceFactory *GD1SpecialAnimationResources
    BackgroundRectangle *Rectangle
    BackgroundImageArray []IImage
    BackgroundResourceArray []string
    TitleRectangle *Rectangle
    Instruction1Rectangle *Rectangle
    Instruction2Rectangle *Rectangle
    Instruction1bRectangle *Rectangle
}

var GD1SpecialAnimationImageResources_Instance any 

func (this *GD1SpecialAnimationImageResources) initFields() {
    this.ImageCopyUtil = ImageCopyUtil_GetInstance()
    this.ImageScaleUtil = ImageScaleUtil_GetInstance()
    this.ImageCache = ImageCacheFactory_GetInstance()
    this.GdResources = GDResources_GetInstance()
    this.PlatformAssetManager = PlatformAssetManager_GetInstance()
    this.AnimationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources_GetInstance()
    
    
    
    
    
    
    
}


// throws Exception
func GD1SpecialAnimationImageResources_GetInstanceOrCreate() *GD1SpecialAnimationImageResources {
GD1SpecialAnimationImageResources_EnsureInitialized()

        if (*GD1SpecialAnimationImageResources_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationImageResources_Instance_Access()) = NewGD1SpecialAnimationImageResources()
        }
        return func() *GD1SpecialAnimationImageResources { value := any((*GD1SpecialAnimationImageResources_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationImageResources; return zero }; return value.(*GD1SpecialAnimationImageResources) }()
}


func GD1SpecialAnimationImageResources_GetInstance() *GD1SpecialAnimationImageResources {
GD1SpecialAnimationImageResources_EnsureInitialized()

        return func() *GD1SpecialAnimationImageResources { value := any((*GD1SpecialAnimationImageResources_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationImageResources; return zero }; return value.(*GD1SpecialAnimationImageResources) }()
}


func (this *GD1SpecialAnimationImageResources) BackgroundWidth(index int) int {
        return this.BackgroundImageArray[index].GetWidth()
}


func (this *GD1SpecialAnimationImageResources) BackgroundHeight(index int) int {
        return this.BackgroundImageArray[index].GetHeight()
}


func NewGD1SpecialAnimationImageResources() *GD1SpecialAnimationImageResources {
javaObject := new(GD1SpecialAnimationImageResources)
 return JavaInit_NewGD1SpecialAnimationImageResources(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationImageResources(this *GD1SpecialAnimationImageResources, javaSelf any) *GD1SpecialAnimationImageResources {
GD1SpecialAnimationImageResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
        var pointFactory *PointFactory = PointFactory_GetInstance(); _ = pointFactory
        var hashTable *ABHashtable[any, any] = this.ImageCache.GetHashtableP(); _ = hashTable
        var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
        var size int; _ = size
        this.BackgroundResourceArray = []string{this.GdResources.BG_2}
        var BackgroundImage0 IImage = this.ImageCache.GetWithKey(this.BackgroundResourceArray[0]); _ = BackgroundImage0
        this.BackgroundImageArray = []IImage{BackgroundImage0}
        hashTable.Put(this.AnimationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray)
        this.BackgroundRectangle = NewRectangle(pointFactory.ZERO_ZERO, this.BackgroundImageArray[0].GetWidth(), this.BackgroundImageArray[0].GetHeight())
        this.TitleRectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
        this.Instruction1Rectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
        this.Instruction2Rectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
        this.Instruction1bRectangle = NewRectangle(pointFactory.ZERO_ZERO, 0, 0)
    return this
}


func (this *GD1SpecialAnimationImageResources) ValidateSprites(name string, resourceArray []string, imageArray []IImage) {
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


var GD1SpecialAnimationImageResources_classInit JavaClassInit
func GD1SpecialAnimationImageResources_EnsureInitialized() {
GD1SpecialAnimationImageResources_classInit.Ensure(func() {
GD1SpecialAnimationImageResources_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationImageResources_Instance_Access() *any { GD1SpecialAnimationImageResources_EnsureInitialized(); return &amp;GD1SpecialAnimationImageResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

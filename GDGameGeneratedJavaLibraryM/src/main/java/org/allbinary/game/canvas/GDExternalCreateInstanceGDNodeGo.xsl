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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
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

//CreateInstance name=Phase1
type GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
}

var GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_Instance any 

func (this *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
}


func GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_GetInstance() *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_EnsureInitialized()

        if (*GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_Instance_Access()) = NewGD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance()
        }
        return func() *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance { value := any((*GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_Instance_Access())); if value == nil { var zero *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance; return zero }; return value.(*GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance) }()
}


func NewGD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance() *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
javaObject := new(GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance)
 return JavaInit_NewGD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance(this *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance, javaSelf any) *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
            var baseLayerScale float32 = scale; _ = baseLayerScale
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            if true {
                var width int = imageResources.BaseRectangle.GetWidth(); _ = width
                var height int = imageResources.BaseRectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var BaseX int = int(tempX); _ = BaseX
                var BaseY int = int(tempY); _ = BaseY
                if Java_SameArray(this.Globals.BaseGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.BaseGDGameLayerList.EnsureCapacity(1)
                }
                var Base *Base = func() *Base { value := any(this.GdObjectsFactory.BaseGDObjectFactory.Get(width, height, this.Globals.BASE_OBJECT_NAME)); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                Base.Set(StringUtil_GetInstance().EMPTY_STRING, BaseX, BaseY, 201)
                Base.CustomScale = customScale
                var index int = this.Globals.BaseGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var BaseGDGameLayer IGDGameLayer = resources.BaseGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.BASE_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Base, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = BaseGDGameLayer
                BaseGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.BaseGDGameLayerList.Add(BaseGDGameLayer)
                this.Globals.BaseGDInstanceGDGameLayerList.Add(BaseGDGameLayer)
                BaseGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(BaseGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_classInit JavaClassInit
func GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_EnsureInitialized() {
GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_classInit.Ensure(func() {
GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_Instance_Access() *any { GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_EnsureInitialized(); return &amp;GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

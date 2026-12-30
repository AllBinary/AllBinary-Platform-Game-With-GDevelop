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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify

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

type GDCustomGameLayer struct {
    GDGameLayer
    BasicGeographicMapUtil *BasicGeographicMapUtil
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GroupCommonFactory *GroupCommonFactory
    Scale float32
}

// Implements TopViewCharacterInterface


func (this *GDCustomGameLayer) initFields() {
    this.BasicGeographicMapUtil = BasicGeographicMapUtil_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GroupCommonFactory = GroupCommonFactory_GetInstance()
    
}


func NewGDCustomGameLayer(layoutIndex int, primitiveDrawing IAnimation, gameLayerList IBasicArrayList, gameLayerDestroyedList IBasicArrayList, behaviorList IBasicArrayList, remoteInfo *RemoteInfo, groupInterface []*Group, gdName string, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface, layerInfo *Rectangle, rectangleArrayOfArrays [][]*Rectangle, gdObject IGDObject, animationBehavior IGDAnimationBehaviorBase, resetAnimationBehavior bool) *GDCustomGameLayer {
primitiveDrawing = JavaDesktopDynamic(primitiveDrawing)

gameLayerList = JavaDesktopDynamic(gameLayerList)

gameLayerDestroyedList = JavaDesktopDynamic(gameLayerDestroyedList)

behaviorList = JavaDesktopDynamic(behaviorList)

gdObject = JavaDesktopDynamic(gdObject)

animationBehavior = JavaDesktopDynamic(animationBehavior)

javaObject := new(GDCustomGameLayer)
 return JavaInit_NewGDCustomGameLayer(javaObject, javaObject, layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior) }
func JavaInit_NewGDCustomGameLayer(this *GDCustomGameLayer, javaSelf any, layoutIndex int, primitiveDrawing IAnimation, gameLayerList IBasicArrayList, gameLayerDestroyedList IBasicArrayList, behaviorList IBasicArrayList, remoteInfo *RemoteInfo, groupInterface []*Group, gdName string, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface, layerInfo *Rectangle, rectangleArrayOfArrays [][]*Rectangle, gdObject IGDObject, animationBehavior IGDAnimationBehaviorBase, resetAnimationBehavior bool) *GDCustomGameLayer {
primitiveDrawing = JavaDesktopDynamic(primitiveDrawing)

gameLayerList = JavaDesktopDynamic(gameLayerList)

gameLayerDestroyedList = JavaDesktopDynamic(gameLayerDestroyedList)

behaviorList = JavaDesktopDynamic(behaviorList)

gdObject = JavaDesktopDynamic(gdObject)

animationBehavior = JavaDesktopDynamic(animationBehavior)

    
        JavaInit_NewGDGameLayer(&amp;this.GDGameLayer, javaSelf, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, NewVelocityProperties(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition_GetInstanceD(), gdObject, animationBehavior, resetAnimationBehavior)
        this.initFields()
        var features *Features = Features_GetInstance(); _ = features
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        var isThreed bool = false; _ = isThreed
        if features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D) {
            isThreed = true
        }
        if layoutIndex == 0 {
            this.HandleLayout0()
            this.Scale = GDConfig_GetInstance().GetScaleThreed(GD0LayoutUtil_GetInstance().Scale)
        }
        if layoutIndex == 1 {
            this.HandleLayout1()
            this.Scale = GDConfig_GetInstance().GetScaleThreed(GD1LayoutUtil_GetInstance().Scale)
        }
    return this
}


func (this *GDCustomGameLayer) OnMeasure() {
        var textInterface TextInterface = (func() TextInterface { value := any(this.InitIndexedAnimationInterfaceArrayP[0]); if value == nil { var zero TextInterface; return zero }; return value.(TextInterface) }()); _ = textInterface
        this.GdObject.GDObject_().Width = int((float32(textInterface.GetWidth()) / this.Scale))
        this.GdObject.GDObject_().Height = textInterface.GetFontHeight()
        this.SetWidth(this.GdObject.GDObject_().Width)
        this.SetHeight(this.GdObject.GDObject_().Height)
}


func (this *GDCustomGameLayer) Upp() {
}


func (this *GDCustomGameLayer) Leftp() {
}


func (this *GDCustomGameLayer) Rightp() {
}


// throws Exception
func (this *GDCustomGameLayer) Reset() {
}


func (this *GDCustomGameLayer) TerrainMove(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, dx int, dy int) {
}


// throws Exception
func (this *GDCustomGameLayer) TerrainEvent(dx int, dy int, geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, geographicMapCellPosition IGeographicMapCellPosition) {
geographicMapCellPosition = JavaDesktopDynamic(geographicMapCellPosition)

}


func (this *GDCustomGameLayer) SetValue(value int) {
        (func() *GDSliderAnimationBehavior { value := any(this.GetDimensionalBehavior().GetAnimationBehavior()); if value == nil { var zero *GDSliderAnimationBehavior; return zero }; return value.(*GDSliderAnimationBehavior) }()).SetValue(value)
}


func (this *GDCustomGameLayer) Value() int {
        return (func() *GDSliderAnimationBehavior { value := any(this.GetDimensionalBehavior().GetAnimationBehavior()); if value == nil { var zero *GDSliderAnimationBehavior; return zero }; return value.(*GDSliderAnimationBehavior) }()).Value()
}


func (this *GDCustomGameLayer) HandleLayout0() {
}


func (this *GDCustomGameLayer) HandleLayout1() {
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

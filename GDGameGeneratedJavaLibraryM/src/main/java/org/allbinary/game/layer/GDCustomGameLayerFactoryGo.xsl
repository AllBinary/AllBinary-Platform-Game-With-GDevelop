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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDCustomGameLayerFactory struct {
javaDesktopSelf any

    GDGameLayerFactory
    PrimitiveDrawingAnimationFactory AnimationInterfaceFactoryInterface
    Width int
    Height int
}


func (this *GDCustomGameLayerFactory) initFields() {
    
    
    
}


func NewGDCustomGameLayerFactory(primitiveDrawingAnimationFactory AnimationInterfaceFactoryInterface, gameLayerList IBasicArrayList, gameLayerDestroyedList IBasicArrayList, groupInterface []*Group, behaviorList IBasicArrayList, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface, layerInfo *Rectangle, rectangleArrayOfArrays [][]*Rectangle, animationBehaviorFactory IGDAnimationBehaviorBaseFactory) *GDCustomGameLayerFactory {
primitiveDrawingAnimationFactory = JavaDesktopDynamic(primitiveDrawingAnimationFactory)

gameLayerList = JavaDesktopDynamic(gameLayerList)

gameLayerDestroyedList = JavaDesktopDynamic(gameLayerDestroyedList)

behaviorList = JavaDesktopDynamic(behaviorList)

animationBehaviorFactory = JavaDesktopDynamic(animationBehaviorFactory)

javaObject := new(GDCustomGameLayerFactory)
 return JavaInit_NewGDCustomGameLayerFactory(javaObject, javaObject, primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory) }
func JavaInit_NewGDCustomGameLayerFactory(this *GDCustomGameLayerFactory, javaSelf any, primitiveDrawingAnimationFactory AnimationInterfaceFactoryInterface, gameLayerList IBasicArrayList, gameLayerDestroyedList IBasicArrayList, groupInterface []*Group, behaviorList IBasicArrayList, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray []BasicAnimationInterfaceFactoryInterface, layerInfo *Rectangle, rectangleArrayOfArrays [][]*Rectangle, animationBehaviorFactory IGDAnimationBehaviorBaseFactory) *GDCustomGameLayerFactory {
primitiveDrawingAnimationFactory = JavaDesktopDynamic(primitiveDrawingAnimationFactory)

gameLayerList = JavaDesktopDynamic(gameLayerList)

gameLayerDestroyedList = JavaDesktopDynamic(gameLayerDestroyedList)

behaviorList = JavaDesktopDynamic(behaviorList)

this.javaDesktopSelf = javaSelf

animationBehaviorFactory = JavaDesktopDynamic(animationBehaviorFactory)

    
        JavaInit_NewGDGameLayerFactory(&amp;this.GDGameLayerFactory, javaSelf, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true)
        this.initFields()
        this.PrimitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory
        this.Width = layerInfo.GetWidth()
        this.Height = layerInfo.GetHeight()
    return this
}


// throws Exception
func (this *GDCustomGameLayerFactory) Create(layoutIndex int, name string, gdObject IGDObject, scaleX float32, scaleY float32, collidableBehavior *GDConditionWithGroupActions) IGDGameLayer {
gdObject = JavaDesktopDynamic(gdObject)

        if !strings.HasPrefix(name, gdObject.GDObject_().Name) {
            var stringUtil *StringUtil = StringUtil_GetInstance(); _ = stringUtil
            this.LogUtil.Put(JavaDesktopString(NewStringMaker().Append(name).Append(" 0GDObject name: ").Append(gdObject.GDObject_().Name).Append(" animationInterfaceFactoryInterfaceArray size: ").Appendint(len(this.AnimationInterfaceFactoryInterfaceArray)).Append(" animationInterfaceFactoryInterfaceArray[0]: ").Append(stringUtil.ToString(this.AnimationInterfaceFactoryInterfaceArray[0]))), this, "create", errors.New(fmt.Sprint()))
        }
        var gdObjectWidth int = gdObject.WidthValue(nil); _ = gdObjectWidth
        var gdObjectHeight int = gdObject.HeightValue(nil); _ = gdObjectHeight
        if gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (this.Width != gdObjectWidth || this.Height != gdObjectHeight) {
            this.LayerInfo.SetWidth(gdObjectWidth)
            this.LayerInfo.SetHeight(gdObjectHeight)
        } else {
            this.LayerInfo.SetWidth(this.Width)
            this.LayerInfo.SetHeight(this.Height)
        }
        var rectangle *Rectangle = this.Init(gdObject, scaleX, scaleY); _ = rectangle
        var gameLayer *GDCustomGameLayer = NewGDCustomGameLayer(layoutIndex, this.PrimitiveDrawingAnimationFactory.GetInstance(0), this.GameLayerList, this.GameLayerDestroyedList, this.BehaviorList, RemoteInfo_REMOTE_INFO, this.GroupInterface, name, this.AnimationInterfaceFactoryInterfaceArray, this.ProceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.RectangleArrayOfArrays, gdObject, this.AnimationBehaviorFactory.Create(), this.ResetAnimationBehavior); _ = gameLayer
        if gameLayer.HasCollisionMask() {
            gameLayer.SetCollidableInferface(NewGDCustomMaskCollidableBehavior(collidableBehavior, true))
        } else {
            gameLayer.SetCollidableInferface(NewGDCustomCollidableBehavior(collidableBehavior, true))
        }
        return gameLayer
}


func (this *GDCustomGameLayerFactory) Init(gdObject IGDObject, scaleX float32, scaleY float32) *Rectangle {
gdObject = JavaDesktopDynamic(gdObject)

        gdObject.UpdateScale(scaleX, scaleY)
        var rectangle *Rectangle = NewRectangle(PointFactory_GetInstance().ZERO_ZERO, int((float32(this.LayerInfo.GetWidth()) * scaleX)), int((float32(this.LayerInfo.GetHeight()) * scaleY))); _ = rectangle
        return rectangle
}


func (this *GDCustomGameLayerFactory) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDCustomGameLayerFactory) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

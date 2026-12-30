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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDCustomMaskCollidableBehavior struct {
    CollidableBaseBehavior
    StringUtil *StringUtil
    RectangleCollisionUtil *RectangleCollisionUtil
    ConditionWIthGroupActions *GDConditionWithGroupActions
    COLLISION_MASK_COLOR *BasicColor
    BasicColorUtil IBasicColorSetUtil
}


func (this *GDCustomMaskCollidableBehavior) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    
    this.COLLISION_MASK_COLOR = BasicColorFactory_GetInstance().YELLOW
    this.BasicColorUtil = BasicColorSetUtil_GetInstance()
}


func NewGDCustomMaskCollidableBehavior(collidableBehavior *GDConditionWithGroupActions, collidable bool) *GDCustomMaskCollidableBehavior {
javaObject := new(GDCustomMaskCollidableBehavior)
 return JavaInit_NewGDCustomMaskCollidableBehavior(javaObject, javaObject, collidableBehavior, collidable) }
func JavaInit_NewGDCustomMaskCollidableBehavior(this *GDCustomMaskCollidableBehavior, javaSelf any, collidableBehavior *GDConditionWithGroupActions, collidable bool) *GDCustomMaskCollidableBehavior {
    
        JavaInit_NewCollidableBaseBehavior(&amp;this.CollidableBaseBehavior, javaSelf, collidable)
        this.initFields()
        this.ConditionWIthGroupActions = collidableBehavior
    return this
}


func (this *GDCustomMaskCollidableBehavior) Update() {
        panic(errors.New(JavaDesktopString(this.CommonStrings.NOT_IMPLEMENTED)))
}


func (this *GDCustomMaskCollidableBehavior) IsCollision(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        if ownerLayer == collisionLayer {
            return false
        }
        var gameGlobals *GDGameGlobals = GDGameGlobals_GetInstance(); _ = gameGlobals
        var customGameLayer *GDCustomGameLayer = (func() *GDCustomGameLayer { value := any(collisionLayer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }()); _ = customGameLayer
        var collisionMaskCustomGameLayer2 *GDCustomGameLayer = func() *GDCustomGameLayer { value := any(ownerLayer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }(); _ = collisionMaskCustomGameLayer2
        var frame int = collisionMaskCustomGameLayer2.GetIndexedAnimationInterface().GetFrame(); _ = frame
        var ownerMaskRectangle *Rectangle = collisionMaskCustomGameLayer2.RectangleArrayOfArrays[collisionMaskCustomGameLayer2.GdObject.GDObject_().Animation][frame]; _ = ownerMaskRectangle
        var ownerMaskPoint IGPoint = ownerMaskRectangle.GetPoint(); _ = ownerMaskPoint
        var ownerViewPosition IViewPositionBase = ownerLayer.GetViewPosition(); _ = ownerViewPosition
        var ownerViewX int = ownerViewPosition.GetX(); _ = ownerViewX
        var ownerViewY int = ownerViewPosition.GetY(); _ = ownerViewY
        var viewPosition IViewPositionBase = customGameLayer.GetViewPosition(); _ = viewPosition
        var viewX int = viewPosition.GetX(); _ = viewX
        var viewY int = viewPosition.GetY(); _ = viewY
        if customGameLayer.HasCollisionMask() {
            var frame2 int = customGameLayer.GetIndexedAnimationInterface().GetFrame(); _ = frame2
            var maskRectangle *Rectangle = customGameLayer.RectangleArrayOfArrays[customGameLayer.GdObject.GDObject_().Animation][frame2]; _ = maskRectangle
            var maskPoint IGPoint = maskRectangle.GetPoint(); _ = maskPoint
            return this.RectangleCollisionUtil.IsCollision(ownerViewX + ownerMaskPoint.GetX(), ownerViewY + ownerMaskPoint.GetY(), ownerViewX + ownerMaskPoint.GetX() + ownerMaskRectangle.GetWidth(), ownerViewY + ownerMaskPoint.GetY() + ownerMaskRectangle.GetHeight(), viewX + maskPoint.GetX(), viewY + maskPoint.GetY(), viewX + maskPoint.GetX() + maskRectangle.GetWidth(), viewY + maskPoint.GetY() + maskRectangle.GetHeight())
        } else {
            return this.RectangleCollisionUtil.IsCollision(ownerViewX + ownerMaskPoint.GetX(), ownerViewY + ownerMaskPoint.GetY(), ownerViewX + ownerMaskPoint.GetX() + ownerMaskRectangle.GetWidth(), ownerViewY + ownerMaskPoint.GetY() + ownerMaskRectangle.GetHeight(), viewX, viewY, viewX + customGameLayer.GetWidth(), viewY + customGameLayer.GetHeight())
        }
    panic("unreachable")
}


func (this *GDCustomMaskCollidableBehavior) IsCollision2(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        if ownerLayer == collisionLayer {
            return false
        }
        var customGameLayer *GDCustomGameLayer = (func() *GDCustomGameLayer { value := any(collisionLayer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }()); _ = customGameLayer
        if (func() *GDCustomCollidableBehavior { value := any(customGameLayer.GetCollidableInferface()); if value == nil { var zero *GDCustomCollidableBehavior; return zero }; return value.(*GDCustomCollidableBehavior) }()).ConditionWIthGroupActions.GroupWithActionsList.Size() &gt; 0 {
            if ownerLayer.GetGroupInterface()[0] != collisionLayer.GetGroupInterface()[0] {
                var collisionMackCustomGameLayer *GDCustomGameLayer = func() *GDCustomGameLayer { value := any(ownerLayer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }(); _ = collisionMackCustomGameLayer
                var frame int = collisionMackCustomGameLayer.GetIndexedAnimationInterface().GetFrame(); _ = frame
                var ownerMaskRectangle *Rectangle = collisionMackCustomGameLayer.RectangleArrayOfArrays[collisionMackCustomGameLayer.GdObject.GDObject_().Animation][frame]; _ = ownerMaskRectangle
                var ownerMaskPoint IGPoint = ownerMaskRectangle.GetPoint(); _ = ownerMaskPoint
                var ownerViewPosition IViewPositionBase = ownerLayer.GetViewPosition(); _ = ownerViewPosition
                var ownerViewX int = ownerViewPosition.GetX(); _ = ownerViewX
                var ownerViewY int = ownerViewPosition.GetY(); _ = ownerViewY
                var viewPosition IViewPositionBase = customGameLayer.GetViewPosition(); _ = viewPosition
                var viewX int = viewPosition.GetX(); _ = viewX
                var viewY int = viewPosition.GetY(); _ = viewY
                if customGameLayer.HasCollisionMask() {
                    var frame2 int = customGameLayer.GetIndexedAnimationInterface().GetFrame(); _ = frame2
                    var maskRectangle *Rectangle = customGameLayer.RectangleArrayOfArrays[customGameLayer.GdObject.GDObject_().Animation][frame2]; _ = maskRectangle
                    var maskPoint IGPoint = maskRectangle.GetPoint(); _ = maskPoint
                    return this.RectangleCollisionUtil.IsCollision(ownerViewX + ownerMaskPoint.GetX(), ownerViewY + ownerMaskPoint.GetY(), ownerViewX + ownerMaskPoint.GetX() + ownerMaskRectangle.GetWidth(), ownerViewY + ownerMaskPoint.GetY() + ownerMaskRectangle.GetHeight(), viewX + maskPoint.GetX(), viewY + maskPoint.GetY(), viewX + maskPoint.GetX() + maskRectangle.GetWidth(), viewY + maskPoint.GetY() + maskRectangle.GetHeight())
                } else {
                    return this.RectangleCollisionUtil.IsCollision(ownerViewX + ownerMaskPoint.GetX(), ownerViewY + ownerMaskPoint.GetY(), ownerViewX + ownerMaskPoint.GetX() + ownerMaskRectangle.GetWidth(), ownerViewY + ownerMaskPoint.GetY() + ownerMaskRectangle.GetHeight(), viewX, viewY, viewX + customGameLayer.GetWidth(), viewY + customGameLayer.GetHeight())
                }
            }
        } else {
        }
        return false
}


// throws Exception
func (this *GDCustomMaskCollidableBehavior) Collide(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        if (func() ICollidableDestroyableDamageableLayer { value := any(collisionLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }()).IsDestroyed() {
            return
        }
        if (func() ICollidableDestroyableDamageableLayer { value := any(ownerLayer); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }()).IsDestroyed() {
            return
        }
        if this.ConditionWIthGroupActions.GroupWithActionsList.Size() &gt; 0 {
            var groupInterfaceArray []*Group = collisionLayer.GetGroupInterface(); _ = groupInterfaceArray
            var size int = len(groupInterfaceArray); _ = size
            var indexOfGroup int; _ = indexOfGroup
            var node IGDNode; _ = node
            for index := int(0); index &lt; size; index++ {
                indexOfGroup = this.ConditionWIthGroupActions.GroupWithActionsList.IndexOf(groupInterfaceArray[index])
                if indexOfGroup &gt;= 0 {
                    node = (func() IGDNode { value := any(this.ConditionWIthGroupActions.ActionForGroupsList.Get(indexOfGroup)); if value == nil { var zero IGDNode; return zero }; return value.(IGDNode) }())
                    if true {
                        panic(errors.New(fmt.Sprint()))
                    }
                    var tempGameLayerUtil *TempGameLayerUtil = TempGameLayerUtil_GetInstance(); _ = tempGameLayerUtil
                    tempGameLayerUtil.Clear()
                    tempGameLayerUtil.GameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.GameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.Clear2()
                }
            }
        } else {
        }
}


func (this *GDCustomMaskCollidableBehavior) IsCollisionInterface(ownerLayer ICollidableCompositeLayer, collidableInterfaceCompositeInterface CollidableInterfaceCompositeInterface) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collidableInterfaceCompositeInterface = JavaDesktopDynamic(collidableInterfaceCompositeInterface)

        ForcedLogUtil_Log("No Longer Used", this)
        return false
}


// throws Exception
func (this *GDCustomMaskCollidableBehavior) CollideInterface(ownerLayer ICollidableCompositeLayer, collidableInterfaceCompositeInterface CollidableInterfaceCompositeInterface) {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collidableInterfaceCompositeInterface = JavaDesktopDynamic(collidableInterfaceCompositeInterface)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>
        ForcedLogUtil_Log("No Longer Used", this)
}


func (this *GDCustomMaskCollidableBehavior) Paint(ownerLayer ICollidableCompositeLayer, graphics IGraphics) {
ownerLayer = JavaDesktopDynamic(ownerLayer)

graphics = JavaDesktopDynamic(graphics)

        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION + ownerLayer.GetName(), this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var customGameLayer *GDCustomGameLayer = func() *GDCustomGameLayer { value := any(ownerLayer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }(); _ = customGameLayer
            var frame int = customGameLayer.GetIndexedAnimationInterface().GetFrame(); _ = frame
            var ownerMaskRectangle *Rectangle = customGameLayer.RectangleArrayOfArrays[customGameLayer.GdObject.GDObject_().Animation][frame]; _ = ownerMaskRectangle
            var ownerMaskPoint IGPoint = ownerMaskRectangle.GetPoint(); _ = ownerMaskPoint
            var viewPosition IViewPositionBase = ownerLayer.GetViewPosition(); _ = viewPosition
            var viewX int = viewPosition.GetX(); _ = viewX
            var viewY int = viewPosition.GetY(); _ = viewY
            this.BasicColorUtil.SetBasicColorP(graphics, this.COLLISION_MASK_COLOR)
            graphics.DrawRect(viewX + ownerMaskPoint.GetX(), viewY + ownerMaskPoint.GetY(), ownerMaskRectangle.GetWidth(), ownerMaskRectangle.GetHeight())
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDCustomMaskCollidableBehavior) ToString(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer, stringBuilder *StringMaker) string {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        var size int = len(ownerLayer.GetGroupInterface()); _ = size
        for index := int(0); index &lt; size; index++ {
            stringBuilder.Append(this.StringUtil.ToString(ownerLayer.GetGroupInterface()[index]))
        }
        stringBuilder.Append(" != ")
        size = len(collisionLayer.GetGroupInterface())
        for index := int(0); index &lt; size; index++ {
            stringBuilder.Append(this.StringUtil.ToString(collisionLayer.GetGroupInterface()[index]))
        }
        return JavaDesktopString(stringBuilder)
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

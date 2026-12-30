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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDCustomCollidableBehavior struct {
    CollidableBaseBehavior
    StringUtil *StringUtil
    ConditionWIthGroupActions *GDConditionWithGroupActions
}


func (this *GDCustomCollidableBehavior) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    
}


func NewGDCustomCollidableBehavior(collidableBehavior *GDConditionWithGroupActions, collidable bool) *GDCustomCollidableBehavior {
javaObject := new(GDCustomCollidableBehavior)
 return JavaInit_NewGDCustomCollidableBehavior(javaObject, javaObject, collidableBehavior, collidable) }
func JavaInit_NewGDCustomCollidableBehavior(this *GDCustomCollidableBehavior, javaSelf any, collidableBehavior *GDConditionWithGroupActions, collidable bool) *GDCustomCollidableBehavior {
    
        JavaInit_NewCollidableBaseBehavior(&amp;this.CollidableBaseBehavior, javaSelf, collidable)
        this.initFields()
        this.ConditionWIthGroupActions = collidableBehavior
    return this
}


func (this *GDCustomCollidableBehavior) IsCollision(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        var collisionMaskCustomGameLayer *GDCustomGameLayer = (func() *GDCustomGameLayer { value := any(collisionLayer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }()); _ = collisionMaskCustomGameLayer
        return this.CollidableBaseBehavior.IsCollision(ownerLayer, collisionLayer)
}


func (this *GDCustomCollidableBehavior) IsCollision2(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collisionLayer = JavaDesktopDynamic(collisionLayer)

        if (func() *GDCustomCollidableBehavior { value := any(collisionLayer.GetCollidableInferface()); if value == nil { var zero *GDCustomCollidableBehavior; return zero }; return value.(*GDCustomCollidableBehavior) }()).ConditionWIthGroupActions.GroupWithActionsList.Size() &gt; 0 {
            if ownerLayer.GetGroupInterface()[0] != collisionLayer.GetGroupInterface()[0] {
                return this.CollidableBaseBehavior.IsCollision(ownerLayer, collisionLayer)
            }
        } else {
        }
        return false
}


// throws Exception
func (this *GDCustomCollidableBehavior) Collide(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer) {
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


func (this *GDCustomCollidableBehavior) IsCollisionInterface(ownerLayer ICollidableCompositeLayer, collidableInterfaceCompositeInterface CollidableInterfaceCompositeInterface) bool {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collidableInterfaceCompositeInterface = JavaDesktopDynamic(collidableInterfaceCompositeInterface)

        ForcedLogUtil_Log("No Longer Used", this)
        return false
}


// throws Exception
func (this *GDCustomCollidableBehavior) CollideInterface(ownerLayer ICollidableCompositeLayer, collidableInterfaceCompositeInterface CollidableInterfaceCompositeInterface) {
ownerLayer = JavaDesktopDynamic(ownerLayer)

collidableInterfaceCompositeInterface = JavaDesktopDynamic(collidableInterfaceCompositeInterface)

        ForcedLogUtil_Log("No Longer Used", this)
}


func (this *GDCustomCollidableBehavior) ToString(ownerLayer ICollidableCompositeLayer, collisionLayer ICollidableCompositeLayer, stringBuilder *StringMaker) string {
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

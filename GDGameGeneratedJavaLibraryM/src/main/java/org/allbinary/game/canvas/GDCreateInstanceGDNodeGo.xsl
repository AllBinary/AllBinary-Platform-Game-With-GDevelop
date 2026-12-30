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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game0CreateInstance struct {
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

var GD0Game0CreateInstance_Instance any 

func (this *GD0Game0CreateInstance) initFields() {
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


func GD0Game0CreateInstance_GetInstance() *GD0Game0CreateInstance {
GD0Game0CreateInstance_EnsureInitialized()

        if (*GD0Game0CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game0CreateInstance_Instance_Access()) = NewGD0Game0CreateInstance()
        }
        return func() *GD0Game0CreateInstance { value := any((*GD0Game0CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game0CreateInstance; return zero }; return value.(*GD0Game0CreateInstance) }()
}


func NewGD0Game0CreateInstance() *GD0Game0CreateInstance {
javaObject := new(GD0Game0CreateInstance)
 return JavaInit_NewGD0Game0CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game0CreateInstance(this *GD0Game0CreateInstance, javaSelf any) *GD0Game0CreateInstance {
GD0Game0CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game0CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = imageResources.ShipRectangle.GetWidth(); _ = width
                var height int = imageResources.ShipRectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var ShipX int = int(tempX); _ = ShipX
                var ShipY int = int(tempY); _ = ShipY
                if Java_SameArray(this.Globals.ShipGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.ShipGDGameLayerList.EnsureCapacity(1)
                }
                var Ship *Ship = func() *Ship { value := any(this.GdObjectsFactory.ShipGDObjectFactory.Get(width, height, this.Globals.SHIP_OBJECT_NAME)); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                Ship.Set(StringUtil_GetInstance().EMPTY_STRING, ShipX, ShipY, 201)
                Ship.CustomScale = customScale
                var index int = this.Globals.ShipGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var ShipGDGameLayer IGDGameLayer = resources.ShipGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.SHIP_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Ship, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = ShipGDGameLayer
                ShipGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.ShipGDGameLayerList.Add(ShipGDGameLayer)
                this.Globals.ShipGDInstanceGDGameLayerList.Add(ShipGDGameLayer)
                ShipGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(ShipGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game0CreateInstance_classInit JavaClassInit
func GD0Game0CreateInstance_EnsureInitialized() {
GD0Game0CreateInstance_classInit.Ensure(func() {
GD0Game0CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game0CreateInstance_Instance_Access() *any { GD0Game0CreateInstance_EnsureInitialized(); return &amp;GD0Game0CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game1CreateInstance struct {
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

var GD0Game1CreateInstance_Instance any 

func (this *GD0Game1CreateInstance) initFields() {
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


func GD0Game1CreateInstance_GetInstance() *GD0Game1CreateInstance {
GD0Game1CreateInstance_EnsureInitialized()

        if (*GD0Game1CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game1CreateInstance_Instance_Access()) = NewGD0Game1CreateInstance()
        }
        return func() *GD0Game1CreateInstance { value := any((*GD0Game1CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game1CreateInstance; return zero }; return value.(*GD0Game1CreateInstance) }()
}


func NewGD0Game1CreateInstance() *GD0Game1CreateInstance {
javaObject := new(GD0Game1CreateInstance)
 return JavaInit_NewGD0Game1CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game1CreateInstance(this *GD0Game1CreateInstance, javaSelf any) *GD0Game1CreateInstance {
GD0Game1CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game1CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = 128; _ = width
                var height int = 128; _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var LeftX int = int(tempX); _ = LeftX
                var LeftY int = int(tempY); _ = LeftY
                if Java_SameArray(this.Globals.LeftGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.LeftGDGameLayerList.EnsureCapacity(1)
                }
                var Left *Left = func() *Left { value := any(this.GdObjectsFactory.LeftGDObjectFactory.Get(width, height, this.Globals.LEFT_OBJECT_NAME)); if value == nil { var zero *Left; return zero }; return value.(*Left) }(); _ = Left
                Left.Set(StringUtil_GetInstance().EMPTY_STRING, LeftX, LeftY, 604)
                Left.CustomScale = customScale
                var index int = this.Globals.LeftGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var LeftGDGameLayer IGDGameLayer = resources.LeftGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.LEFT_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Left, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = LeftGDGameLayer
                LeftGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.LeftGDGameLayerList.Add(LeftGDGameLayer)
                this.Globals.LeftGDInstanceGDGameLayerList.Add(LeftGDGameLayer)
                LeftGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(LeftGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game1CreateInstance_classInit JavaClassInit
func GD0Game1CreateInstance_EnsureInitialized() {
GD0Game1CreateInstance_classInit.Ensure(func() {
GD0Game1CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game1CreateInstance_Instance_Access() *any { GD0Game1CreateInstance_EnsureInitialized(); return &amp;GD0Game1CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game2CreateInstance struct {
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

var GD0Game2CreateInstance_Instance any 

func (this *GD0Game2CreateInstance) initFields() {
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


func GD0Game2CreateInstance_GetInstance() *GD0Game2CreateInstance {
GD0Game2CreateInstance_EnsureInitialized()

        if (*GD0Game2CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game2CreateInstance_Instance_Access()) = NewGD0Game2CreateInstance()
        }
        return func() *GD0Game2CreateInstance { value := any((*GD0Game2CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game2CreateInstance; return zero }; return value.(*GD0Game2CreateInstance) }()
}


func NewGD0Game2CreateInstance() *GD0Game2CreateInstance {
javaObject := new(GD0Game2CreateInstance)
 return JavaInit_NewGD0Game2CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game2CreateInstance(this *GD0Game2CreateInstance, javaSelf any) *GD0Game2CreateInstance {
GD0Game2CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game2CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = 128; _ = width
                var height int = 128; _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var RightX int = int(tempX); _ = RightX
                var RightY int = int(tempY); _ = RightY
                if Java_SameArray(this.Globals.RightGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.RightGDGameLayerList.EnsureCapacity(1)
                }
                var Right *Right = func() *Right { value := any(this.GdObjectsFactory.RightGDObjectFactory.Get(width, height, this.Globals.RIGHT_OBJECT_NAME)); if value == nil { var zero *Right; return zero }; return value.(*Right) }(); _ = Right
                Right.Set(StringUtil_GetInstance().EMPTY_STRING, RightX, RightY, 604)
                Right.CustomScale = customScale
                var index int = this.Globals.RightGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var RightGDGameLayer IGDGameLayer = resources.RightGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.RIGHT_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Right, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = RightGDGameLayer
                RightGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.RightGDGameLayerList.Add(RightGDGameLayer)
                this.Globals.RightGDInstanceGDGameLayerList.Add(RightGDGameLayer)
                RightGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(RightGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game2CreateInstance_classInit JavaClassInit
func GD0Game2CreateInstance_EnsureInitialized() {
GD0Game2CreateInstance_classInit.Ensure(func() {
GD0Game2CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game2CreateInstance_Instance_Access() *any { GD0Game2CreateInstance_EnsureInitialized(); return &amp;GD0Game2CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game3CreateInstance struct {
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

var GD0Game3CreateInstance_Instance any 

func (this *GD0Game3CreateInstance) initFields() {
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


func GD0Game3CreateInstance_GetInstance() *GD0Game3CreateInstance {
GD0Game3CreateInstance_EnsureInitialized()

        if (*GD0Game3CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game3CreateInstance_Instance_Access()) = NewGD0Game3CreateInstance()
        }
        return func() *GD0Game3CreateInstance { value := any((*GD0Game3CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game3CreateInstance; return zero }; return value.(*GD0Game3CreateInstance) }()
}


func NewGD0Game3CreateInstance() *GD0Game3CreateInstance {
javaObject := new(GD0Game3CreateInstance)
 return JavaInit_NewGD0Game3CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game3CreateInstance(this *GD0Game3CreateInstance, javaSelf any) *GD0Game3CreateInstance {
GD0Game3CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game3CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = 128; _ = width
                var height int = 128; _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var FireX int = int(tempX); _ = FireX
                var FireY int = int(tempY); _ = FireY
                if Java_SameArray(this.Globals.FireGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.FireGDGameLayerList.EnsureCapacity(1)
                }
                var Fire *Fire = func() *Fire { value := any(this.GdObjectsFactory.FireGDObjectFactory.Get(width, height, this.Globals.FIRE_OBJECT_NAME)); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }(); _ = Fire
                Fire.Set(StringUtil_GetInstance().EMPTY_STRING, FireX, FireY, 604)
                Fire.CustomScale = customScale
                var index int = this.Globals.FireGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var FireGDGameLayer IGDGameLayer = resources.FireGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.FIRE_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Fire, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = FireGDGameLayer
                FireGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.FireGDGameLayerList.Add(FireGDGameLayer)
                this.Globals.FireGDInstanceGDGameLayerList.Add(FireGDGameLayer)
                FireGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(FireGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game3CreateInstance_classInit JavaClassInit
func GD0Game3CreateInstance_EnsureInitialized() {
GD0Game3CreateInstance_classInit.Ensure(func() {
GD0Game3CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game3CreateInstance_Instance_Access() *any { GD0Game3CreateInstance_EnsureInitialized(); return &amp;GD0Game3CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game4CreateInstance struct {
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

var GD0Game4CreateInstance_Instance any 

func (this *GD0Game4CreateInstance) initFields() {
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


func GD0Game4CreateInstance_GetInstance() *GD0Game4CreateInstance {
GD0Game4CreateInstance_EnsureInitialized()

        if (*GD0Game4CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game4CreateInstance_Instance_Access()) = NewGD0Game4CreateInstance()
        }
        return func() *GD0Game4CreateInstance { value := any((*GD0Game4CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game4CreateInstance; return zero }; return value.(*GD0Game4CreateInstance) }()
}


func NewGD0Game4CreateInstance() *GD0Game4CreateInstance {
javaObject := new(GD0Game4CreateInstance)
 return JavaInit_NewGD0Game4CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game4CreateInstance(this *GD0Game4CreateInstance, javaSelf any) *GD0Game4CreateInstance {
GD0Game4CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game4CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = imageResources.CountRectangle.GetWidth(); _ = width
                var height int = imageResources.CountRectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var CountX int = int(tempX); _ = CountX
                var CountY int = int(tempY); _ = CountY
                if Java_SameArray(this.Globals.CountGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.CountGDGameLayerList.EnsureCapacity(1)
                }
                var Count *Count = func() *Count { value := any(this.GdObjectsFactory.CountGDObjectFactory.Get(width, height, this.Globals.COUNT_OBJECT_NAME)); if value == nil { var zero *Count; return zero }; return value.(*Count) }(); _ = Count
                Count.Set(StringUtil_GetInstance().EMPTY_STRING, CountX, CountY, 202)
                Count.CustomScale = customScale
                var index int = this.Globals.CountGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var CountGDGameLayer IGDGameLayer = resources.CountGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.COUNT_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Count, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = CountGDGameLayer
                CountGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.CountGDGameLayerList.Add(CountGDGameLayer)
                this.Globals.CountGDInstanceGDGameLayerList.Add(CountGDGameLayer)
                CountGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(CountGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game4CreateInstance_classInit JavaClassInit
func GD0Game4CreateInstance_EnsureInitialized() {
GD0Game4CreateInstance_classInit.Ensure(func() {
GD0Game4CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game4CreateInstance_Instance_Access() *any { GD0Game4CreateInstance_EnsureInitialized(); return &amp;GD0Game4CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game5CreateInstance struct {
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

var GD0Game5CreateInstance_Instance any 

func (this *GD0Game5CreateInstance) initFields() {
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


func GD0Game5CreateInstance_GetInstance() *GD0Game5CreateInstance {
GD0Game5CreateInstance_EnsureInitialized()

        if (*GD0Game5CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game5CreateInstance_Instance_Access()) = NewGD0Game5CreateInstance()
        }
        return func() *GD0Game5CreateInstance { value := any((*GD0Game5CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game5CreateInstance; return zero }; return value.(*GD0Game5CreateInstance) }()
}


func NewGD0Game5CreateInstance() *GD0Game5CreateInstance {
javaObject := new(GD0Game5CreateInstance)
 return JavaInit_NewGD0Game5CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game5CreateInstance(this *GD0Game5CreateInstance, javaSelf any) *GD0Game5CreateInstance {
GD0Game5CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game5CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = 89; _ = width
                var height int = 20; _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var ScoreNUMX int = int(tempX); _ = ScoreNUMX
                var ScoreNUMY int = int(tempY); _ = ScoreNUMY
                if Java_SameArray(this.Globals.ScoreNUMGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.ScoreNUMGDGameLayerList.EnsureCapacity(1)
                }
                var ScoreNUM *ScoreNUM = func() *ScoreNUM { value := any(this.GdObjectsFactory.ScoreNUMGDObjectFactory.Get(width, height, this.Globals.SCORENUM_OBJECT_NAME)); if value == nil { var zero *ScoreNUM; return zero }; return value.(*ScoreNUM) }(); _ = ScoreNUM
                ScoreNUM.Set(StringUtil_GetInstance().EMPTY_STRING, ScoreNUMX, ScoreNUMY, 202)
                ScoreNUM.CustomScale = customScale
                var index int = this.Globals.ScoreNUMGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var ScoreNUMGDGameLayer IGDGameLayer = resources.ScoreNUMGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.SCORENUM_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), ScoreNUM, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = ScoreNUMGDGameLayer
                ScoreNUMGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.ScoreNUMGDGameLayerList.Add(ScoreNUMGDGameLayer)
                this.Globals.ScoreNUMGDInstanceGDGameLayerList.Add(ScoreNUMGDGameLayer)
                ScoreNUMGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(ScoreNUMGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game5CreateInstance_classInit JavaClassInit
func GD0Game5CreateInstance_EnsureInitialized() {
GD0Game5CreateInstance_classInit.Ensure(func() {
GD0Game5CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game5CreateInstance_Instance_Access() *any { GD0Game5CreateInstance_EnsureInitialized(); return &amp;GD0Game5CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game6CreateInstance struct {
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

var GD0Game6CreateInstance_Instance any 

func (this *GD0Game6CreateInstance) initFields() {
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


func GD0Game6CreateInstance_GetInstance() *GD0Game6CreateInstance {
GD0Game6CreateInstance_EnsureInitialized()

        if (*GD0Game6CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game6CreateInstance_Instance_Access()) = NewGD0Game6CreateInstance()
        }
        return func() *GD0Game6CreateInstance { value := any((*GD0Game6CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game6CreateInstance; return zero }; return value.(*GD0Game6CreateInstance) }()
}


func NewGD0Game6CreateInstance() *GD0Game6CreateInstance {
javaObject := new(GD0Game6CreateInstance)
 return JavaInit_NewGD0Game6CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game6CreateInstance(this *GD0Game6CreateInstance, javaSelf any) *GD0Game6CreateInstance {
GD0Game6CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game6CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = imageResources.ScoreTEXTRectangle.GetWidth(); _ = width
                var height int = imageResources.ScoreTEXTRectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var ScoreTEXTX int = int(tempX); _ = ScoreTEXTX
                var ScoreTEXTY int = int(tempY); _ = ScoreTEXTY
                if Java_SameArray(this.Globals.ScoreTEXTGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.ScoreTEXTGDGameLayerList.EnsureCapacity(1)
                }
                var ScoreTEXT *ScoreTEXT = func() *ScoreTEXT { value := any(this.GdObjectsFactory.ScoreTEXTGDObjectFactory.Get(width, height, this.Globals.SCORETEXT_OBJECT_NAME)); if value == nil { var zero *ScoreTEXT; return zero }; return value.(*ScoreTEXT) }(); _ = ScoreTEXT
                ScoreTEXT.Set(StringUtil_GetInstance().EMPTY_STRING, ScoreTEXTX, ScoreTEXTY, 202)
                ScoreTEXT.CustomScale = customScale
                var index int = this.Globals.ScoreTEXTGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var ScoreTEXTGDGameLayer IGDGameLayer = resources.ScoreTEXTGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.SCORETEXT_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), ScoreTEXT, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = ScoreTEXTGDGameLayer
                ScoreTEXTGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.ScoreTEXTGDGameLayerList.Add(ScoreTEXTGDGameLayer)
                this.Globals.ScoreTEXTGDInstanceGDGameLayerList.Add(ScoreTEXTGDGameLayer)
                ScoreTEXTGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(ScoreTEXTGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game6CreateInstance_classInit JavaClassInit
func GD0Game6CreateInstance_EnsureInitialized() {
GD0Game6CreateInstance_classInit.Ensure(func() {
GD0Game6CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game6CreateInstance_Instance_Access() *any { GD0Game6CreateInstance_EnsureInitialized(); return &amp;GD0Game6CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game7CreateInstance struct {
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

var GD0Game7CreateInstance_Instance any 

func (this *GD0Game7CreateInstance) initFields() {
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


func GD0Game7CreateInstance_GetInstance() *GD0Game7CreateInstance {
GD0Game7CreateInstance_EnsureInitialized()

        if (*GD0Game7CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game7CreateInstance_Instance_Access()) = NewGD0Game7CreateInstance()
        }
        return func() *GD0Game7CreateInstance { value := any((*GD0Game7CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game7CreateInstance; return zero }; return value.(*GD0Game7CreateInstance) }()
}


func NewGD0Game7CreateInstance() *GD0Game7CreateInstance {
javaObject := new(GD0Game7CreateInstance)
 return JavaInit_NewGD0Game7CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game7CreateInstance(this *GD0Game7CreateInstance, javaSelf any) *GD0Game7CreateInstance {
GD0Game7CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game7CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = imageResources.BombTextNUMRectangle.GetWidth(); _ = width
                var height int = imageResources.BombTextNUMRectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var BombTextNUMX int = int(tempX); _ = BombTextNUMX
                var BombTextNUMY int = int(tempY); _ = BombTextNUMY
                if Java_SameArray(this.Globals.BombTextNUMGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.BombTextNUMGDGameLayerList.EnsureCapacity(1)
                }
                var BombTextNUM *BombTextNUM = func() *BombTextNUM { value := any(this.GdObjectsFactory.BombTextNUMGDObjectFactory.Get(width, height, this.Globals.BOMBTEXTNUM_OBJECT_NAME)); if value == nil { var zero *BombTextNUM; return zero }; return value.(*BombTextNUM) }(); _ = BombTextNUM
                BombTextNUM.Set(StringUtil_GetInstance().EMPTY_STRING, BombTextNUMX, BombTextNUMY, 202)
                BombTextNUM.CustomScale = customScale
                var index int = this.Globals.BombTextNUMGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var BombTextNUMGDGameLayer IGDGameLayer = resources.BombTextNUMGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.BOMBTEXTNUM_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), BombTextNUM, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = BombTextNUMGDGameLayer
                BombTextNUMGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.BombTextNUMGDGameLayerList.Add(BombTextNUMGDGameLayer)
                this.Globals.BombTextNUMGDInstanceGDGameLayerList.Add(BombTextNUMGDGameLayer)
                BombTextNUMGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(BombTextNUMGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game7CreateInstance_classInit JavaClassInit
func GD0Game7CreateInstance_EnsureInitialized() {
GD0Game7CreateInstance_classInit.Ensure(func() {
GD0Game7CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game7CreateInstance_Instance_Access() *any { GD0Game7CreateInstance_EnsureInitialized(); return &amp;GD0Game7CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>/*
 *layoutIndex=0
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
type GD0Game8CreateInstance struct {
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

var GD0Game8CreateInstance_Instance any 

func (this *GD0Game8CreateInstance) initFields() {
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


func GD0Game8CreateInstance_GetInstance() *GD0Game8CreateInstance {
GD0Game8CreateInstance_EnsureInitialized()

        if (*GD0Game8CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game8CreateInstance_Instance_Access()) = NewGD0Game8CreateInstance()
        }
        return func() *GD0Game8CreateInstance { value := any((*GD0Game8CreateInstance_Instance_Access())); if value == nil { var zero *GD0Game8CreateInstance; return zero }; return value.(*GD0Game8CreateInstance) }()
}


func NewGD0Game8CreateInstance() *GD0Game8CreateInstance {
javaObject := new(GD0Game8CreateInstance)
 return JavaInit_NewGD0Game8CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD0Game8CreateInstance(this *GD0Game8CreateInstance, javaSelf any) *GD0Game8CreateInstance {
GD0Game8CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game8CreateInstance) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
                var width int = 1000; _ = width
                var height int = 600; _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = float32(-35) * baseLayerScale; _ = tempX
                var tempY float32 = float32(-32) * baseLayerScale; _ = tempY
                var BackgroundX int = int(tempX); _ = BackgroundX
                var BackgroundY int = int(tempY); _ = BackgroundY
                if Java_SameArray(this.Globals.BackgroundGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.BackgroundGDGameLayerList.EnsureCapacity(1)
                }
                var Background *GD0GDObjectsFactory_Background = func() *GD0GDObjectsFactory_Background { value := any(this.GdObjectsFactory.BackgroundGDObjectFactory.Get(width, height, this.Globals.BACKGROUND_OBJECT_NAME)); if value == nil { var zero *GD0GDObjectsFactory_Background; return zero }; return value.(*GD0GDObjectsFactory_Background) }(); _ = Background
                Background.Set(StringUtil_GetInstance().EMPTY_STRING, BackgroundX, BackgroundY, 0)
                Background.CustomScale = customScale
                var index int = this.Globals.BackgroundGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var BackgroundGDGameLayer IGDGameLayer = resources.BackgroundGDGameLayerFactory.Create(0, JavaDesktopString(stringBuilder.Append(this.Globals.BACKGROUND_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Background, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = BackgroundGDGameLayer
                BackgroundGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.BackgroundGDGameLayerList.Add(BackgroundGDGameLayer)
                this.Globals.BackgroundGDInstanceGDGameLayerList.Add(BackgroundGDGameLayer)
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(BackgroundGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD0Game8CreateInstance_classInit JavaClassInit
func GD0Game8CreateInstance_EnsureInitialized() {
GD0Game8CreateInstance_classInit.Ensure(func() {
GD0Game8CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game8CreateInstance_Instance_Access() *any { GD0Game8CreateInstance_EnsureInitialized(); return &amp;GD0Game8CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>/*
 *layoutIndex=1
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

//CreateInstance name=Title
type GD1Game0CreateInstance struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
}

var GD1Game0CreateInstance_Instance any 

func (this *GD1Game0CreateInstance) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
}


func GD1Game0CreateInstance_GetInstance() *GD1Game0CreateInstance {
GD1Game0CreateInstance_EnsureInitialized()

        if (*GD1Game0CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1Game0CreateInstance_Instance_Access()) = NewGD1Game0CreateInstance()
        }
        return func() *GD1Game0CreateInstance { value := any((*GD1Game0CreateInstance_Instance_Access())); if value == nil { var zero *GD1Game0CreateInstance; return zero }; return value.(*GD1Game0CreateInstance) }()
}


func NewGD1Game0CreateInstance() *GD1Game0CreateInstance {
javaObject := new(GD1Game0CreateInstance)
 return JavaInit_NewGD1Game0CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD1Game0CreateInstance(this *GD1Game0CreateInstance, javaSelf any) *GD1Game0CreateInstance {
GD1Game0CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD1Game0CreateInstance) Init(imageResources *GD1SpecialAnimationImageResources, resources *GD1SpecialAnimationGDResources) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            var baseLayerScale float32 = scale; _ = baseLayerScale
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            if true {
                var width int = 339; _ = width
                var height int = 40; _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var TitleX int = int(tempX); _ = TitleX
                var TitleY int = int(tempY); _ = TitleY
                if Java_SameArray(this.Globals.TitleGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.TitleGDGameLayerList.EnsureCapacity(1)
                }
                var Title *Title = func() *Title { value := any(this.GdObjectsFactory.TitleGDObjectFactory.Get(width, height, this.Globals.TITLE_OBJECT_NAME)); if value == nil { var zero *Title; return zero }; return value.(*Title) }(); _ = Title
                Title.Set(StringUtil_GetInstance().EMPTY_STRING, TitleX, TitleY, 201)
                Title.CustomScale = customScale
                var index int = this.Globals.TitleGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var TitleGDGameLayer IGDGameLayer = resources.TitleGDGameLayerFactory.Create(1, JavaDesktopString(stringBuilder.Append(this.Globals.TITLE_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Title, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = TitleGDGameLayer
                TitleGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.TitleGDGameLayerList.Add(TitleGDGameLayer)
                this.Globals.TitleGDInstanceGDGameLayerList.Add(TitleGDGameLayer)
                TitleGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(TitleGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD1Game0CreateInstance_classInit JavaClassInit
func GD1Game0CreateInstance_EnsureInitialized() {
GD1Game0CreateInstance_classInit.Ensure(func() {
GD1Game0CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1Game0CreateInstance_Instance_Access() *any { GD1Game0CreateInstance_EnsureInitialized(); return &amp;GD1Game0CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>/*
 *layoutIndex=1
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

//CreateInstance name=Title
type GD1Game1CreateInstance struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
}

var GD1Game1CreateInstance_Instance any 

func (this *GD1Game1CreateInstance) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
}


func GD1Game1CreateInstance_GetInstance() *GD1Game1CreateInstance {
GD1Game1CreateInstance_EnsureInitialized()

        if (*GD1Game1CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1Game1CreateInstance_Instance_Access()) = NewGD1Game1CreateInstance()
        }
        return func() *GD1Game1CreateInstance { value := any((*GD1Game1CreateInstance_Instance_Access())); if value == nil { var zero *GD1Game1CreateInstance; return zero }; return value.(*GD1Game1CreateInstance) }()
}


func NewGD1Game1CreateInstance() *GD1Game1CreateInstance {
javaObject := new(GD1Game1CreateInstance)
 return JavaInit_NewGD1Game1CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD1Game1CreateInstance(this *GD1Game1CreateInstance, javaSelf any) *GD1Game1CreateInstance {
GD1Game1CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD1Game1CreateInstance) Init(imageResources *GD1SpecialAnimationImageResources, resources *GD1SpecialAnimationGDResources) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            var baseLayerScale float32 = scale; _ = baseLayerScale
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            if true {
                var width int = imageResources.Instruction2Rectangle.GetWidth(); _ = width
                var height int = imageResources.Instruction2Rectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var Instruction2X int = int(tempX); _ = Instruction2X
                var Instruction2Y int = int(tempY); _ = Instruction2Y
                if Java_SameArray(this.Globals.Instruction2GDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.Instruction2GDGameLayerList.EnsureCapacity(1)
                }
                var Instruction2 *Instruction2 = func() *Instruction2 { value := any(this.GdObjectsFactory.Instruction2GDObjectFactory.Get(width, height, this.Globals.INSTRUCTION2_OBJECT_NAME)); if value == nil { var zero *Instruction2; return zero }; return value.(*Instruction2) }(); _ = Instruction2
                Instruction2.Set(StringUtil_GetInstance().EMPTY_STRING, Instruction2X, Instruction2Y, 202)
                Instruction2.CustomScale = customScale
                var index int = this.Globals.Instruction2GDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var Instruction2GDGameLayer IGDGameLayer = resources.Instruction2GDGameLayerFactory.Create(1, JavaDesktopString(stringBuilder.Append(this.Globals.INSTRUCTION2_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Instruction2, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = Instruction2GDGameLayer
                Instruction2GDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.Instruction2GDGameLayerList.Add(Instruction2GDGameLayer)
                this.Globals.Instruction2GDInstanceGDGameLayerList.Add(Instruction2GDGameLayer)
                Instruction2GDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(Instruction2GDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD1Game1CreateInstance_classInit JavaClassInit
func GD1Game1CreateInstance_EnsureInitialized() {
GD1Game1CreateInstance_classInit.Ensure(func() {
GD1Game1CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1Game1CreateInstance_Instance_Access() *any { GD1Game1CreateInstance_EnsureInitialized(); return &amp;GD1Game1CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>/*
 *layoutIndex=1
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

//CreateInstance name=Title
type GD1Game2CreateInstance struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
}

var GD1Game2CreateInstance_Instance any 

func (this *GD1Game2CreateInstance) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
}


func GD1Game2CreateInstance_GetInstance() *GD1Game2CreateInstance {
GD1Game2CreateInstance_EnsureInitialized()

        if (*GD1Game2CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1Game2CreateInstance_Instance_Access()) = NewGD1Game2CreateInstance()
        }
        return func() *GD1Game2CreateInstance { value := any((*GD1Game2CreateInstance_Instance_Access())); if value == nil { var zero *GD1Game2CreateInstance; return zero }; return value.(*GD1Game2CreateInstance) }()
}


func NewGD1Game2CreateInstance() *GD1Game2CreateInstance {
javaObject := new(GD1Game2CreateInstance)
 return JavaInit_NewGD1Game2CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD1Game2CreateInstance(this *GD1Game2CreateInstance, javaSelf any) *GD1Game2CreateInstance {
GD1Game2CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD1Game2CreateInstance) Init(imageResources *GD1SpecialAnimationImageResources, resources *GD1SpecialAnimationGDResources) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            var baseLayerScale float32 = scale; _ = baseLayerScale
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            if true {
                var width int = 1077; _ = width
                var height int = 557; _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = float32(-15) * baseLayerScale; _ = tempX
                var tempY float32 = float32(-14) * baseLayerScale; _ = tempY
                var BackgroundX int = int(tempX); _ = BackgroundX
                var BackgroundY int = int(tempY); _ = BackgroundY
                if Java_SameArray(this.Globals.BackgroundGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.BackgroundGDGameLayerList.EnsureCapacity(1)
                }
                var Background *GD1GDObjectsFactory_Background = func() *GD1GDObjectsFactory_Background { value := any(this.GdObjectsFactory.BackgroundGDObjectFactory.Get(width, height, this.Globals.BACKGROUND_OBJECT_NAME)); if value == nil { var zero *GD1GDObjectsFactory_Background; return zero }; return value.(*GD1GDObjectsFactory_Background) }(); _ = Background
                Background.Set(StringUtil_GetInstance().EMPTY_STRING, BackgroundX, BackgroundY, 197)
                Background.CustomScale = customScale
                var index int = this.Globals.BackgroundGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var BackgroundGDGameLayer IGDGameLayer = resources.BackgroundGDGameLayerFactory.Create(1, JavaDesktopString(stringBuilder.Append(this.Globals.BACKGROUND_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Background, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = BackgroundGDGameLayer
                BackgroundGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.BackgroundGDGameLayerList.Add(BackgroundGDGameLayer)
                this.Globals.BackgroundGDInstanceGDGameLayerList.Add(BackgroundGDGameLayer)
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(BackgroundGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD1Game2CreateInstance_classInit JavaClassInit
func GD1Game2CreateInstance_EnsureInitialized() {
GD1Game2CreateInstance_classInit.Ensure(func() {
GD1Game2CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1Game2CreateInstance_Instance_Access() *any { GD1Game2CreateInstance_EnsureInitialized(); return &amp;GD1Game2CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>/*
 *layoutIndex=1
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

//CreateInstance name=Title
type GD1Game3CreateInstance struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
}

var GD1Game3CreateInstance_Instance any 

func (this *GD1Game3CreateInstance) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
}


func GD1Game3CreateInstance_GetInstance() *GD1Game3CreateInstance {
GD1Game3CreateInstance_EnsureInitialized()

        if (*GD1Game3CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1Game3CreateInstance_Instance_Access()) = NewGD1Game3CreateInstance()
        }
        return func() *GD1Game3CreateInstance { value := any((*GD1Game3CreateInstance_Instance_Access())); if value == nil { var zero *GD1Game3CreateInstance; return zero }; return value.(*GD1Game3CreateInstance) }()
}


func NewGD1Game3CreateInstance() *GD1Game3CreateInstance {
javaObject := new(GD1Game3CreateInstance)
 return JavaInit_NewGD1Game3CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD1Game3CreateInstance(this *GD1Game3CreateInstance, javaSelf any) *GD1Game3CreateInstance {
GD1Game3CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD1Game3CreateInstance) Init(imageResources *GD1SpecialAnimationImageResources, resources *GD1SpecialAnimationGDResources) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            var baseLayerScale float32 = scale; _ = baseLayerScale
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            if true {
                var width int = imageResources.Instruction1Rectangle.GetWidth(); _ = width
                var height int = imageResources.Instruction1Rectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var Instruction1X int = int(tempX); _ = Instruction1X
                var Instruction1Y int = int(tempY); _ = Instruction1Y
                if Java_SameArray(this.Globals.Instruction1GDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.Instruction1GDGameLayerList.EnsureCapacity(1)
                }
                var Instruction1 *Instruction1 = func() *Instruction1 { value := any(this.GdObjectsFactory.Instruction1GDObjectFactory.Get(width, height, this.Globals.INSTRUCTION1_OBJECT_NAME)); if value == nil { var zero *Instruction1; return zero }; return value.(*Instruction1) }(); _ = Instruction1
                Instruction1.Set(StringUtil_GetInstance().EMPTY_STRING, Instruction1X, Instruction1Y, 204)
                Instruction1.CustomScale = customScale
                var index int = this.Globals.Instruction1GDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var Instruction1GDGameLayer IGDGameLayer = resources.Instruction1GDGameLayerFactory.Create(1, JavaDesktopString(stringBuilder.Append(this.Globals.INSTRUCTION1_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Instruction1, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = Instruction1GDGameLayer
                Instruction1GDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.Instruction1GDGameLayerList.Add(Instruction1GDGameLayer)
                this.Globals.Instruction1GDInstanceGDGameLayerList.Add(Instruction1GDGameLayer)
                Instruction1GDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(Instruction1GDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD1Game3CreateInstance_classInit JavaClassInit
func GD1Game3CreateInstance_EnsureInitialized() {
GD1Game3CreateInstance_classInit.Ensure(func() {
GD1Game3CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1Game3CreateInstance_Instance_Access() *any { GD1Game3CreateInstance_EnsureInitialized(); return &amp;GD1Game3CreateInstance_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>/*
 *layoutIndex=1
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

//CreateInstance name=Title
type GD1Game4CreateInstance struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
}

var GD1Game4CreateInstance_Instance any 

func (this *GD1Game4CreateInstance) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
}


func GD1Game4CreateInstance_GetInstance() *GD1Game4CreateInstance {
GD1Game4CreateInstance_EnsureInitialized()

        if (*GD1Game4CreateInstance_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1Game4CreateInstance_Instance_Access()) = NewGD1Game4CreateInstance()
        }
        return func() *GD1Game4CreateInstance { value := any((*GD1Game4CreateInstance_Instance_Access())); if value == nil { var zero *GD1Game4CreateInstance; return zero }; return value.(*GD1Game4CreateInstance) }()
}


func NewGD1Game4CreateInstance() *GD1Game4CreateInstance {
javaObject := new(GD1Game4CreateInstance)
 return JavaInit_NewGD1Game4CreateInstance(javaObject, javaObject) }
func JavaInit_NewGD1Game4CreateInstance(this *GD1Game4CreateInstance, javaSelf any) *GD1Game4CreateInstance {
GD1Game4CreateInstance_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD1Game4CreateInstance) Init(imageResources *GD1SpecialAnimationImageResources, resources *GD1SpecialAnimationGDResources) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            var baseLayerScale float32 = scale; _ = baseLayerScale
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            if true {
                var width int = imageResources.Instruction1bRectangle.GetWidth(); _ = width
                var height int = imageResources.Instruction1bRectangle.GetHeight(); _ = height
                var customScale float32 = 1.0; _ = customScale
                var tempX float32 = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale; _ = tempX
                var tempY float32 = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale; _ = tempY
                var Instruction1bX int = int(tempX); _ = Instruction1bX
                var Instruction1bY int = int(tempY); _ = Instruction1bY
                if Java_SameArray(this.Globals.Instruction1bGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                    this.Globals.Instruction1bGDGameLayerList.EnsureCapacity(1)
                }
                var Instruction1b *Instruction1b = func() *Instruction1b { value := any(this.GdObjectsFactory.Instruction1bGDObjectFactory.Get(width, height, this.Globals.INSTRUCTION1B_OBJECT_NAME)); if value == nil { var zero *Instruction1b; return zero }; return value.(*Instruction1b) }(); _ = Instruction1b
                Instruction1b.Set(StringUtil_GetInstance().EMPTY_STRING, Instruction1bX, Instruction1bY, 205)
                Instruction1b.CustomScale = customScale
                var index int = this.Globals.Instruction1bGDGameLayerList.Size(); _ = index
                var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
                var Instruction1bGDGameLayer IGDGameLayer = resources.Instruction1bGDGameLayerFactory.Create(1, JavaDesktopString(stringBuilder.Append(this.Globals.INSTRUCTION1B_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(index)), Instruction1b, scale, scale, (*GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS_Access())); _ = Instruction1bGDGameLayer
                Instruction1bGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
                this.Globals.Instruction1bGDGameLayerList.Add(Instruction1bGDGameLayer)
                this.Globals.Instruction1bGDInstanceGDGameLayerList.Add(Instruction1bGDGameLayer)
                Instruction1bGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                allBinaryGameLayerManager.Insert(Instruction1bGDGameLayer)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GD1Game4CreateInstance_classInit JavaClassInit
func GD1Game4CreateInstance_EnsureInitialized() {
GD1Game4CreateInstance_classInit.Ensure(func() {
GD1Game4CreateInstance_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1Game4CreateInstance_Instance_Access() *any { GD1Game4CreateInstance_EnsureInitialized(); return &amp;GD1Game4CreateInstance_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

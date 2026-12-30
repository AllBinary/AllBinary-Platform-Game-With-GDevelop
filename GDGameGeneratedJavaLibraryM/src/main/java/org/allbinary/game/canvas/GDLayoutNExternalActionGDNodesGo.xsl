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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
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

//LayoutExternalAction name=Phase1
type GD0ExternalAction0GDNodes struct {
    StringUtil *StringUtil
    EMPTY_STRING string
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    PointFactory *PointFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
}

var GD0ExternalAction0GDNodes_Instance any 

func (this *GD0ExternalAction0GDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.Resources = GD0SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = GD0LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = 1.0
}

func NewGD0ExternalAction0GDNodes() *GD0ExternalAction0GDNodes {
javaObject := new(GD0ExternalAction0GDNodes)
 return JavaInit_NewGD0ExternalAction0GDNodes(javaObject, javaObject) }
func JavaInit_NewGD0ExternalAction0GDNodes(this *GD0ExternalAction0GDNodes, javaSelf any) *GD0ExternalAction0GDNodes {
GD0ExternalAction0GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}


func GD0ExternalAction0GDNodes_GetInstance() *GD0ExternalAction0GDNodes {
GD0ExternalAction0GDNodes_EnsureInitialized()

        if (*GD0ExternalAction0GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0ExternalAction0GDNodes_Instance_Access()) = NewGD0ExternalAction0GDNodes()
        }
        return func() *GD0ExternalAction0GDNodes { value := any((*GD0ExternalAction0GDNodes_Instance_Access())); if value == nil { var zero *GD0ExternalAction0GDNodes; return zero }; return value.(*GD0ExternalAction0GDNodes) }()
}


var GD0ExternalAction0GDNodes_classInit JavaClassInit
func GD0ExternalAction0GDNodes_EnsureInitialized() {
GD0ExternalAction0GDNodes_classInit.Ensure(func() {
GD0ExternalAction0GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0ExternalAction0GDNodes_Instance_Access() *any { GD0ExternalAction0GDNodes_EnsureInitialized(); return &amp;GD0ExternalAction0GDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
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

//LayoutExternalAction name=Phase1
type GD0ExternalAction1GDNodes struct {
    StringUtil *StringUtil
    EMPTY_STRING string
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    PointFactory *PointFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
}

var GD0ExternalAction1GDNodes_Instance any 

func (this *GD0ExternalAction1GDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.Resources = GD0SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = GD0LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = 1.0
}

func NewGD0ExternalAction1GDNodes() *GD0ExternalAction1GDNodes {
javaObject := new(GD0ExternalAction1GDNodes)
 return JavaInit_NewGD0ExternalAction1GDNodes(javaObject, javaObject) }
func JavaInit_NewGD0ExternalAction1GDNodes(this *GD0ExternalAction1GDNodes, javaSelf any) *GD0ExternalAction1GDNodes {
GD0ExternalAction1GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}


func GD0ExternalAction1GDNodes_GetInstance() *GD0ExternalAction1GDNodes {
GD0ExternalAction1GDNodes_EnsureInitialized()

        if (*GD0ExternalAction1GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0ExternalAction1GDNodes_Instance_Access()) = NewGD0ExternalAction1GDNodes()
        }
        return func() *GD0ExternalAction1GDNodes { value := any((*GD0ExternalAction1GDNodes_Instance_Access())); if value == nil { var zero *GD0ExternalAction1GDNodes; return zero }; return value.(*GD0ExternalAction1GDNodes) }()
}


var GD0ExternalAction1GDNodes_classInit JavaClassInit
func GD0ExternalAction1GDNodes_EnsureInitialized() {
GD0ExternalAction1GDNodes_classInit.Ensure(func() {
GD0ExternalAction1GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0ExternalAction1GDNodes_Instance_Access() *any { GD0ExternalAction1GDNodes_EnsureInitialized(); return &amp;GD0ExternalAction1GDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,,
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

//LayoutExternalAction name=Title
type GD1ExternalAction0GDNodes struct {
    StringUtil *StringUtil
    EMPTY_STRING string
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    PointFactory *PointFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
}

var GD1ExternalAction0GDNodes_Instance any 

func (this *GD1ExternalAction0GDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.Resources = GD1SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = GD1LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
}

func NewGD1ExternalAction0GDNodes() *GD1ExternalAction0GDNodes {
javaObject := new(GD1ExternalAction0GDNodes)
 return JavaInit_NewGD1ExternalAction0GDNodes(javaObject, javaObject) }
func JavaInit_NewGD1ExternalAction0GDNodes(this *GD1ExternalAction0GDNodes, javaSelf any) *GD1ExternalAction0GDNodes {
GD1ExternalAction0GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}


func GD1ExternalAction0GDNodes_GetInstance() *GD1ExternalAction0GDNodes {
GD1ExternalAction0GDNodes_EnsureInitialized()

        if (*GD1ExternalAction0GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1ExternalAction0GDNodes_Instance_Access()) = NewGD1ExternalAction0GDNodes()
        }
        return func() *GD1ExternalAction0GDNodes { value := any((*GD1ExternalAction0GDNodes_Instance_Access())); if value == nil { var zero *GD1ExternalAction0GDNodes; return zero }; return value.(*GD1ExternalAction0GDNodes) }()
}


var GD1ExternalAction0GDNodes_classInit JavaClassInit
func GD1ExternalAction0GDNodes_EnsureInitialized() {
GD1ExternalAction0GDNodes_classInit.Ensure(func() {
GD1ExternalAction0GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1ExternalAction0GDNodes_Instance_Access() *any { GD1ExternalAction0GDNodes_EnsureInitialized(); return &amp;GD1ExternalAction0GDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *objectsGroupsAsString=,,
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

//LayoutExternalAction name=Title
type GD1ExternalAction1GDNodes struct {
    StringUtil *StringUtil
    EMPTY_STRING string
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    PointFactory *PointFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
}

var GD1ExternalAction1GDNodes_Instance any 

func (this *GD1ExternalAction1GDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.Resources = GD1SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = GD1LayoutUtil_GetInstance().Scale
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
}

func NewGD1ExternalAction1GDNodes() *GD1ExternalAction1GDNodes {
javaObject := new(GD1ExternalAction1GDNodes)
 return JavaInit_NewGD1ExternalAction1GDNodes(javaObject, javaObject) }
func JavaInit_NewGD1ExternalAction1GDNodes(this *GD1ExternalAction1GDNodes, javaSelf any) *GD1ExternalAction1GDNodes {
GD1ExternalAction1GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}


func GD1ExternalAction1GDNodes_GetInstance() *GD1ExternalAction1GDNodes {
GD1ExternalAction1GDNodes_EnsureInitialized()

        if (*GD1ExternalAction1GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1ExternalAction1GDNodes_Instance_Access()) = NewGD1ExternalAction1GDNodes()
        }
        return func() *GD1ExternalAction1GDNodes { value := any((*GD1ExternalAction1GDNodes_Instance_Access())); if value == nil { var zero *GD1ExternalAction1GDNodes; return zero }; return value.(*GD1ExternalAction1GDNodes) }()
}


var GD1ExternalAction1GDNodes_classInit JavaClassInit
func GD1ExternalAction1GDNodes_EnsureInitialized() {
GD1ExternalAction1GDNodes_classInit.Ensure(func() {
GD1ExternalAction1GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1ExternalAction1GDNodes_Instance_Access() *any { GD1ExternalAction1GDNodes_EnsureInitialized(); return &amp;GD1ExternalAction1GDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

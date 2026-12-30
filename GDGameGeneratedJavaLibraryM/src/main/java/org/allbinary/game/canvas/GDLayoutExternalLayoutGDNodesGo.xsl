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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutExternalEvent name=Phase1
type GD0SpecialAnimationExternalLayoutGDNodes struct {
    SpecialAnimation
    Globals *GD0SpecialAnimationGlobals
    LayoutNameList IBasicArrayList
    LayoutGDNodeList IBasicArrayList
}

var GD0SpecialAnimationExternalLayoutGDNodes_Instance any 

func (this *GD0SpecialAnimationExternalLayoutGDNodes) initFields() {
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.LayoutNameList = NewBasicArrayListD()
    this.LayoutGDNodeList = NewBasicArrayListD()
}


func GD0SpecialAnimationExternalLayoutGDNodes_GetInstance() *GD0SpecialAnimationExternalLayoutGDNodes {
GD0SpecialAnimationExternalLayoutGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationExternalLayoutGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationExternalLayoutGDNodes_Instance_Access()) = NewGD0SpecialAnimationExternalLayoutGDNodes()
        }
        return func() *GD0SpecialAnimationExternalLayoutGDNodes { value := any((*GD0SpecialAnimationExternalLayoutGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationExternalLayoutGDNodes; return zero }; return value.(*GD0SpecialAnimationExternalLayoutGDNodes) }()
}


func (this *GD0SpecialAnimationExternalLayoutGDNodes) CreateSpecialAnimationImageResources() *GD0SpecialAnimationImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD0SpecialAnimationImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GD0SpecialAnimationImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD0SpecialAnimationImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD0SpecialAnimationExternalLayoutGDNodes) CreateSpecialAnimationGDResources() *GD0SpecialAnimationGDResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD0SpecialAnimationGDResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD0SpecialAnimationGDResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func NewGD0SpecialAnimationExternalLayoutGDNodes() *GD0SpecialAnimationExternalLayoutGDNodes {
javaObject := new(GD0SpecialAnimationExternalLayoutGDNodes)
 return JavaInit_NewGD0SpecialAnimationExternalLayoutGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationExternalLayoutGDNodes(this *GD0SpecialAnimationExternalLayoutGDNodes, javaSelf any) *GD0SpecialAnimationExternalLayoutGDNodes {
GD0SpecialAnimationExternalLayoutGDNodes_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
            var imageResources *GD0SpecialAnimationImageResources = this.CreateSpecialAnimationImageResources(); _ = imageResources
            var resources *GD0SpecialAnimationGDResources = this.CreateSpecialAnimationGDResources(); _ = resources
            GD0Game0ExternalLinkLayoutGDNode_GetInstance().Init(imageResources, resources)
            this.LayoutNameList.Add("LandscapeBases")
            this.LayoutGDNodeList.Add(this.Globals.LandscapeBasesGDNode)
            GD0Game1ExternalLinkLayoutGDNode_GetInstance().Init(imageResources, resources)
            this.LayoutNameList.Add("PortraitBases")
            this.LayoutGDNodeList.Add(this.Globals.PortraitBasesGDNode)
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0SpecialAnimationExternalLayoutGDNodes_classInit JavaClassInit
func GD0SpecialAnimationExternalLayoutGDNodes_EnsureInitialized() {
GD0SpecialAnimationExternalLayoutGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationExternalLayoutGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationExternalLayoutGDNodes_Instance_Access() *any { GD0SpecialAnimationExternalLayoutGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationExternalLayoutGDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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

//LayoutExternalEvent name=Title
type GD1SpecialAnimationExternalLayoutGDNodes struct {
    SpecialAnimation
    Globals *GD1SpecialAnimationGlobals
    LayoutNameList IBasicArrayList
    LayoutGDNodeList IBasicArrayList
}

var GD1SpecialAnimationExternalLayoutGDNodes_Instance any 

func (this *GD1SpecialAnimationExternalLayoutGDNodes) initFields() {
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.LayoutNameList = NewBasicArrayListD()
    this.LayoutGDNodeList = NewBasicArrayListD()
}


func GD1SpecialAnimationExternalLayoutGDNodes_GetInstance() *GD1SpecialAnimationExternalLayoutGDNodes {
GD1SpecialAnimationExternalLayoutGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationExternalLayoutGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationExternalLayoutGDNodes_Instance_Access()) = NewGD1SpecialAnimationExternalLayoutGDNodes()
        }
        return func() *GD1SpecialAnimationExternalLayoutGDNodes { value := any((*GD1SpecialAnimationExternalLayoutGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationExternalLayoutGDNodes; return zero }; return value.(*GD1SpecialAnimationExternalLayoutGDNodes) }()
}


func (this *GD1SpecialAnimationExternalLayoutGDNodes) CreateSpecialAnimationImageResources() *GD1SpecialAnimationImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD1SpecialAnimationImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GD1SpecialAnimationImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD1SpecialAnimationImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD1SpecialAnimationExternalLayoutGDNodes) CreateSpecialAnimationGDResources() *GD1SpecialAnimationGDResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD1SpecialAnimationGDResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD1SpecialAnimationGDResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func NewGD1SpecialAnimationExternalLayoutGDNodes() *GD1SpecialAnimationExternalLayoutGDNodes {
javaObject := new(GD1SpecialAnimationExternalLayoutGDNodes)
 return JavaInit_NewGD1SpecialAnimationExternalLayoutGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationExternalLayoutGDNodes(this *GD1SpecialAnimationExternalLayoutGDNodes, javaSelf any) *GD1SpecialAnimationExternalLayoutGDNodes {
GD1SpecialAnimationExternalLayoutGDNodes_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
            var imageResources *GD1SpecialAnimationImageResources = this.CreateSpecialAnimationImageResources(); _ = imageResources
            var resources *GD1SpecialAnimationGDResources = this.CreateSpecialAnimationGDResources(); _ = resources
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD1SpecialAnimationExternalLayoutGDNodes_classInit JavaClassInit
func GD1SpecialAnimationExternalLayoutGDNodes_EnsureInitialized() {
GD1SpecialAnimationExternalLayoutGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationExternalLayoutGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationExternalLayoutGDNodes_Instance_Access() *any { GD1SpecialAnimationExternalLayoutGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationExternalLayoutGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

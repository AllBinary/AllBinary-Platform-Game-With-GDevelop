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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutUtil</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GD0LayoutUtil struct {
    Scale float32
}

var GD0LayoutUtil_Instance *GD0LayoutUtil 

func (this *GD0LayoutUtil) initFields() {
    this.Scale = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
}


func GD0LayoutUtil_GetInstance() *GD0LayoutUtil {
GD0LayoutUtil_EnsureInitialized()

        return (*GD0LayoutUtil_Instance_Access())
}


func NewGD0LayoutUtil() *GD0LayoutUtil {
javaObject := new(GD0LayoutUtil)
 return JavaInit_NewGD0LayoutUtil(javaObject, javaObject) }
func JavaInit_NewGD0LayoutUtil(this *GD0LayoutUtil, javaSelf any) *GD0LayoutUtil {
GD0LayoutUtil_EnsureInitialized()

    
    this.initFields()
    return this
}


var GD0LayoutUtil_classInit JavaClassInit
func GD0LayoutUtil_EnsureInitialized() {
GD0LayoutUtil_classInit.Ensure(func() {
GD0LayoutUtil_Instance = NewGD0LayoutUtil()
})
}
func GD0LayoutUtil_Instance_Access() **GD0LayoutUtil { GD0LayoutUtil_EnsureInitialized(); return &amp;GD0LayoutUtil_Instance }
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

type GD1LayoutUtil struct {
    Scale float32
}

var GD1LayoutUtil_Instance *GD1LayoutUtil 

func (this *GD1LayoutUtil) initFields() {
    this.Scale = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
}


func GD1LayoutUtil_GetInstance() *GD1LayoutUtil {
GD1LayoutUtil_EnsureInitialized()

        return (*GD1LayoutUtil_Instance_Access())
}


func NewGD1LayoutUtil() *GD1LayoutUtil {
javaObject := new(GD1LayoutUtil)
 return JavaInit_NewGD1LayoutUtil(javaObject, javaObject) }
func JavaInit_NewGD1LayoutUtil(this *GD1LayoutUtil, javaSelf any) *GD1LayoutUtil {
GD1LayoutUtil_EnsureInitialized()

    
    this.initFields()
    return this
}


var GD1LayoutUtil_classInit JavaClassInit
func GD1LayoutUtil_EnsureInitialized() {
GD1LayoutUtil_classInit.Ensure(func() {
GD1LayoutUtil_Instance = NewGD1LayoutUtil()
})
}
func GD1LayoutUtil_Instance_Access() **GD1LayoutUtil { GD1LayoutUtil_EnsureInitialized(); return &amp;GD1LayoutUtil_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

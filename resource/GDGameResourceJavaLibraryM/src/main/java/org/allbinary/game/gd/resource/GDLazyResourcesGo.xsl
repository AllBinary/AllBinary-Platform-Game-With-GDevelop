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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDLazyResources struct {
    GdResources *GDResources
    ImageResourceWidthArray []int
    ImageResourceHeightArray []int
    RequiredResourcesBeforeLoadingArray []string
}

var GDLazyResources_Instance *GDLazyResources 

func (this *GDLazyResources) initFields() {
    this.GdResources = GDResources_GetInstance()
    this.ImageResourceWidthArray = []int{32, 5, 512, 512, 512, 2048, 64, 2048, 48, 8, 16, 48, 48, 48}
    this.ImageResourceHeightArray = []int{32, 8, 512, 512, 512, 1365, 64, 1583, 48, 8, 16, 48, 48, 48}
    this.RequiredResourcesBeforeLoadingArray = []string{}
}

func NewGDLazyResources() *GDLazyResources {
javaObject := new(GDLazyResources)
 return JavaInit_NewGDLazyResources(javaObject, javaObject) }
func JavaInit_NewGDLazyResources(this *GDLazyResources, javaSelf any) *GDLazyResources {
GDLazyResources_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDLazyResources_GetInstance() *GDLazyResources {
GDLazyResources_EnsureInitialized()

        return (*GDLazyResources_Instance_Access())
}


var GDLazyResources_classInit JavaClassInit
func GDLazyResources_EnsureInitialized() {
GDLazyResources_classInit.Ensure(func() {
GDLazyResources_Instance = NewGDLazyResources()
})
}
func GDLazyResources_Instance_Access() **GDLazyResources { GDLazyResources_EnsureInitialized(); return &amp;GDLazyResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

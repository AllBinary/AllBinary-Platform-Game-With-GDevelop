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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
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

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
type GDGlobalSpecialAnimationResources struct {
    SpecialAnimation
}

var GDGlobalSpecialAnimationResources_Instance *GDGlobalSpecialAnimationResources 


func GDGlobalSpecialAnimationResources_GetInstance() *GDGlobalSpecialAnimationResources {
GDGlobalSpecialAnimationResources_EnsureInitialized()

        return (*GDGlobalSpecialAnimationResources_Instance_Access())
}


func NewGDGlobalSpecialAnimationResources() *GDGlobalSpecialAnimationResources {
javaObject := new(GDGlobalSpecialAnimationResources)
 return JavaInit_NewGDGlobalSpecialAnimationResources(javaObject, javaObject) }
func JavaInit_NewGDGlobalSpecialAnimationResources(this *GDGlobalSpecialAnimationResources, javaSelf any) *GDGlobalSpecialAnimationResources {
GDGlobalSpecialAnimationResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
    return this
}


var GDGlobalSpecialAnimationResources_classInit JavaClassInit
func GDGlobalSpecialAnimationResources_EnsureInitialized() {
GDGlobalSpecialAnimationResources_classInit.Ensure(func() {
GDGlobalSpecialAnimationResources_Instance = NewGDGlobalSpecialAnimationResources()
})
}
func GDGlobalSpecialAnimationResources_Instance_Access() **GDGlobalSpecialAnimationResources { GDGlobalSpecialAnimationResources_EnsureInitialized(); return &amp;GDGlobalSpecialAnimationResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

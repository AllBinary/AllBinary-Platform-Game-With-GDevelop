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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDGameSoftwareInfo struct {
}

var GDGameSoftwareInfo_USES_RIGHT_MOUSE_BUTTON bool = false
var GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION any 
var GDGameSoftwareInfo_SINGLETON *SoftwareInformation 

func NewGDGameSoftwareInfo() *GDGameSoftwareInfo {
javaObject := new(GDGameSoftwareInfo)
 return JavaInit_NewGDGameSoftwareInfo(javaObject, javaObject) }
func JavaInit_NewGDGameSoftwareInfo(this *GDGameSoftwareInfo, javaSelf any) *GDGameSoftwareInfo {
GDGameSoftwareInfo_EnsureInitialized()

    
    return this
}


func GDGameSoftwareInfo_SetTempClientInformation(clientInformation IClientInformation) {
clientInformation = JavaDesktopDynamic(clientInformation)

GDGameSoftwareInfo_EnsureInitialized()

        (*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access()) = clientInformation
}


func GDGameSoftwareInfo_GetInstance() *SoftwareInformation {
GDGameSoftwareInfo_EnsureInitialized()

        return (*GDGameSoftwareInfo_SINGLETON_Access())
}


var GDGameSoftwareInfo_classInit JavaClassInit
func GDGameSoftwareInfo_EnsureInitialized() {
GDGameSoftwareInfo_classInit.Ensure(func() {
GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION = NullUtil_GetInstance().NULL_OBJECT
GDGameSoftwareInfo_SINGLETON = NewSoftwareInformation("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders")
})
}
func GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access() *any { GDGameSoftwareInfo_EnsureInitialized(); return &amp;GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION }
func GDGameSoftwareInfo_SINGLETON_Access() **SoftwareInformation { GDGameSoftwareInfo_EnsureInitialized(); return &amp;GDGameSoftwareInfo_SINGLETON }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

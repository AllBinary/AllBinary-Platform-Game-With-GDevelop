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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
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
type GDGlobalsSpecialAnimation struct {
    GDSpecialAnimation
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
}

var GDGlobalsSpecialAnimation_Instance *GDGlobalsSpecialAnimation 

func (this *GDGlobalsSpecialAnimation) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
}


func GDGlobalsSpecialAnimation_GetInstance() *GDGlobalsSpecialAnimation {
GDGlobalsSpecialAnimation_EnsureInitialized()

        return (*GDGlobalsSpecialAnimation_Instance_Access())
}


func NewGDGlobalsSpecialAnimation() *GDGlobalsSpecialAnimation {
javaObject := new(GDGlobalsSpecialAnimation)
 return JavaInit_NewGDGlobalsSpecialAnimation(javaObject, javaObject) }
func JavaInit_NewGDGlobalsSpecialAnimation(this *GDGlobalsSpecialAnimation, javaSelf any) *GDGlobalsSpecialAnimation {
GDGlobalsSpecialAnimation_EnsureInitialized()

    
    JavaInit_NewGDSpecialAnimation(&amp;this.GDSpecialAnimation, javaSelf)
    this.initFields()
        this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


func (this *GDGlobalsSpecialAnimation) Process_Java(timeDelta int64) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.PROCESS, e)
                }
            }()
            var size int; _ = size
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGlobalsSpecialAnimation) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var basicColorUtil IBasicColorSetUtil = BasicColorSetUtil_GetInstance(); _ = basicColorUtil
        basicColorUtil.SetBasicColorP3(graphics, BasicColorFactory_GetInstance().RED, BasicColorFactory_GetInstance().RED.IntValue())
}


var GDGlobalsSpecialAnimation_classInit JavaClassInit
func GDGlobalsSpecialAnimation_EnsureInitialized() {
GDGlobalsSpecialAnimation_classInit.Ensure(func() {
GDGlobalsSpecialAnimation_Instance = NewGDGlobalsSpecialAnimation()
})
}
func GDGlobalsSpecialAnimation_Instance_Access() **GDGlobalsSpecialAnimation { GDGlobalsSpecialAnimation_EnsureInitialized(); return &amp;GDGlobalsSpecialAnimation_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

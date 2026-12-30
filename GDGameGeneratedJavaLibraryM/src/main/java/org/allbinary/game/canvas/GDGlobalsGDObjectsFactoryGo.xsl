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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDGlobalsGDObjectsFactory struct {
    LogUtil *LogUtil
    StringUtil *StringUtil
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
}

var GDGlobalsGDObjectsFactory_Instance *GDGlobalsGDObjectsFactory 

func (this *GDGlobalsGDObjectsFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
}


func GDGlobalsGDObjectsFactory_GetInstanceOrCreate() *GDGlobalsGDObjectsFactory {
GDGlobalsGDObjectsFactory_EnsureInitialized()

        return (*GDGlobalsGDObjectsFactory_Instance_Access())
}


func GDGlobalsGDObjectsFactory_GetInstance() *GDGlobalsGDObjectsFactory {
GDGlobalsGDObjectsFactory_EnsureInitialized()

        return (*GDGlobalsGDObjectsFactory_Instance_Access())
}


func NewGDGlobalsGDObjectsFactory() *GDGlobalsGDObjectsFactory {
javaObject := new(GDGlobalsGDObjectsFactory)
 return JavaInit_NewGDGlobalsGDObjectsFactory(javaObject, javaObject) }
func JavaInit_NewGDGlobalsGDObjectsFactory(this *GDGlobalsGDObjectsFactory, javaSelf any) *GDGlobalsGDObjectsFactory {
GDGlobalsGDObjectsFactory_EnsureInitialized()

    
    this.initFields()
    return this
}

//ObjectsGroups - GDObject
type GDGlobalsGDObjectsFactory_Enemy struct {
    Outer *GDGlobalsGDObjectsFactory
    GDObject
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *GDGlobalsGDObjectsFactory_Enemy) initFields() {
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func NewGDGlobalsGDObjectsFactory_Enemy(outer *GDGlobalsGDObjectsFactory, width int, height int, name string, type_ string) *GDGlobalsGDObjectsFactory_Enemy {
javaObject := new(GDGlobalsGDObjectsFactory_Enemy)
 return JavaInit_NewGDGlobalsGDObjectsFactory_Enemy(javaObject, javaObject, outer, width, height, name, type_) }
func JavaInit_NewGDGlobalsGDObjectsFactory_Enemy(this *GDGlobalsGDObjectsFactory_Enemy, javaSelf any, outer *GDGlobalsGDObjectsFactory, width int, height int, name string, type_ string) *GDGlobalsGDObjectsFactory_Enemy {
GDGlobalsGDObjectsFactory_EnsureInitialized()

        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, type_)
            this.initFields()
        return this
    }
    

    func (this *GDGlobalsGDObjectsFactory_Enemy) Reset() {
            this.InitialVariables.Reset()
    }


var GDGlobalsGDObjectsFactory_classInit JavaClassInit
func GDGlobalsGDObjectsFactory_EnsureInitialized() {
GDGlobalsGDObjectsFactory_classInit.Ensure(func() {
GDGlobalsGDObjectsFactory_Instance = NewGDGlobalsGDObjectsFactory()
})
}
func GDGlobalsGDObjectsFactory_Instance_Access() **GDGlobalsGDObjectsFactory { GDGlobalsGDObjectsFactory_EnsureInitialized(); return &amp;GDGlobalsGDObjectsFactory_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

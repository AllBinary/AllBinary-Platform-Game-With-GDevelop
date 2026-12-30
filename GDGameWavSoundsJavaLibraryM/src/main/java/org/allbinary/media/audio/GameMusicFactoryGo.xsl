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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameMusicFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *game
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

//Layout name=Phase1
type GD0GameMusicFactory struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    SoundList IBasicArrayList
}

var GD0GameMusicFactory_Instance *GD0GameMusicFactory 

func (this *GD0GameMusicFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.SoundList = NewBasicArrayListD()
}


func GD0GameMusicFactory_GetInstance() *GD0GameMusicFactory {
GD0GameMusicFactory_EnsureInitialized()

        return (*GD0GameMusicFactory_Instance_Access())
}


func NewGD0GameMusicFactory() *GD0GameMusicFactory {
javaObject := new(GD0GameMusicFactory)
 return JavaInit_NewGD0GameMusicFactory(javaObject, javaObject) }
func JavaInit_NewGD0GameMusicFactory(this *GD0GameMusicFactory, javaSelf any) *GD0GameMusicFactory {
GD0GameMusicFactory_EnsureInitialized()

    
    this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0GameMusicFactory_classInit JavaClassInit
func GD0GameMusicFactory_EnsureInitialized() {
GD0GameMusicFactory_classInit.Ensure(func() {
GD0GameMusicFactory_Instance = NewGD0GameMusicFactory()
})
}
func GD0GameMusicFactory_Instance_Access() **GD0GameMusicFactory { GD0GameMusicFactory_EnsureInitialized(); return &amp;GD0GameMusicFactory_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *game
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

//Layout name=Title
type GD1GameMusicFactory struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    SoundList IBasicArrayList
}

var GD1GameMusicFactory_Instance *GD1GameMusicFactory 

func (this *GD1GameMusicFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.SoundList = NewBasicArrayListD()
}


func GD1GameMusicFactory_GetInstance() *GD1GameMusicFactory {
GD1GameMusicFactory_EnsureInitialized()

        return (*GD1GameMusicFactory_Instance_Access())
}


func NewGD1GameMusicFactory() *GD1GameMusicFactory {
javaObject := new(GD1GameMusicFactory)
 return JavaInit_NewGD1GameMusicFactory(javaObject, javaObject) }
func JavaInit_NewGD1GameMusicFactory(this *GD1GameMusicFactory, javaSelf any) *GD1GameMusicFactory {
GD1GameMusicFactory_EnsureInitialized()

    
    this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.CONSTRUCTOR, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD1GameMusicFactory_classInit JavaClassInit
func GD1GameMusicFactory_EnsureInitialized() {
GD1GameMusicFactory_classInit.Ensure(func() {
GD1GameMusicFactory_Instance = NewGD1GameMusicFactory()
})
}
func GD1GameMusicFactory_Instance_Access() **GD1GameMusicFactory { GD1GameMusicFactory_EnsureInitialized(); return &amp;GD1GameMusicFactory_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

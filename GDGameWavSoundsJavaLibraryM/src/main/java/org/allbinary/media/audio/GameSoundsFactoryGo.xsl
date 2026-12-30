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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
type GD0GameSoundsFactory struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    SoundList IBasicArrayList
}

var GD0GameSoundsFactory_Instance *GD0GameSoundsFactory 

func (this *GD0GameSoundsFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.SoundList = NewBasicArrayListD()
}


func GD0GameSoundsFactory_GetInstance() *GD0GameSoundsFactory {
GD0GameSoundsFactory_EnsureInitialized()

        return (*GD0GameSoundsFactory_Instance_Access())
}


func NewGD0GameSoundsFactory() *GD0GameSoundsFactory {
javaObject := new(GD0GameSoundsFactory)
 return JavaInit_NewGD0GameSoundsFactory(javaObject, javaObject) }
func JavaInit_NewGD0GameSoundsFactory(this *GD0GameSoundsFactory, javaSelf any) *GD0GameSoundsFactory {
GD0GameSoundsFactory_EnsureInitialized()

    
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
            this.SoundList.Add(GDLowrandomSound_GetInstance())
            this.SoundList.Add(GDLaserretro004Sound_GetInstance())
            this.SoundList.Add(GDBombLaserretro003Sound_GetInstance())
            this.SoundList.Add(GDTwotone2Sound_GetInstance())
            this.SoundList.Add(GDRetroExplosionShort07Sound_GetInstance())
            this.SoundList.Add(GDRetroExplosionShort08Sound_GetInstance())
            this.SoundList.Add(GDRetroExplosionShort10Sound_GetInstance())
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0GameSoundsFactory_classInit JavaClassInit
func GD0GameSoundsFactory_EnsureInitialized() {
GD0GameSoundsFactory_classInit.Ensure(func() {
GD0GameSoundsFactory_Instance = NewGD0GameSoundsFactory()
})
}
func GD0GameSoundsFactory_Instance_Access() **GD0GameSoundsFactory { GD0GameSoundsFactory_EnsureInitialized(); return &amp;GD0GameSoundsFactory_Instance }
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
type GD1GameSoundsFactory struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    SoundList IBasicArrayList
}

var GD1GameSoundsFactory_Instance *GD1GameSoundsFactory 

func (this *GD1GameSoundsFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.SoundList = NewBasicArrayListD()
}


func GD1GameSoundsFactory_GetInstance() *GD1GameSoundsFactory {
GD1GameSoundsFactory_EnsureInitialized()

        return (*GD1GameSoundsFactory_Instance_Access())
}


func NewGD1GameSoundsFactory() *GD1GameSoundsFactory {
javaObject := new(GD1GameSoundsFactory)
 return JavaInit_NewGD1GameSoundsFactory(javaObject, javaObject) }
func JavaInit_NewGD1GameSoundsFactory(this *GD1GameSoundsFactory, javaSelf any) *GD1GameSoundsFactory {
GD1GameSoundsFactory_EnsureInitialized()

    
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


var GD1GameSoundsFactory_classInit JavaClassInit
func GD1GameSoundsFactory_EnsureInitialized() {
GD1GameSoundsFactory_classInit.Ensure(func() {
GD1GameSoundsFactory_Instance = NewGD1GameSoundsFactory()
})
}
func GD1GameSoundsFactory_Instance_Access() **GD1GameSoundsFactory { GD1GameSoundsFactory_EnsureInitialized(); return &amp;GD1GameSoundsFactory_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

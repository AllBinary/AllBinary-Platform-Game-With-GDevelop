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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDGameSounds struct {
    BaseSoundsFactory
    SoundInterfaceArray []ISound
}


func (this *GDGameSounds) initFields() {
    this.SoundInterfaceArray = make([]ISound, 0)
}

func NewGDGameSounds() *GDGameSounds {
javaObject := new(GDGameSounds)
 return JavaInit_NewGDGameSounds(javaObject, javaObject) }
func JavaInit_NewGDGameSounds(this *GDGameSounds, javaSelf any) *GDGameSounds {
    
    JavaInit_NewBaseSoundsFactory(&amp;this.BaseSoundsFactory, javaSelf)
    this.initFields()
    return this
}


func (this *GDGameSounds) Init() {
        var index int = 0; _ = index
        var list IBasicArrayList = NewBasicArrayListD(); _ = list
        list.Add(SelectSound_GetInstance())
        list.Add(ErrorSound_GetInstance())
        var gd0GameMusicFactory *GD0GameMusicFactory = GD0GameMusicFactory_GetInstance(); _ = gd0GameMusicFactory
        list.AddAllList(gd0GameMusicFactory.SoundList)
        var gd0GameSoundsFactory *GD0GameSoundsFactory = GD0GameSoundsFactory_GetInstance(); _ = gd0GameSoundsFactory
        list.AddAllList(gd0GameSoundsFactory.SoundList)
        var gd1GameMusicFactory *GD1GameMusicFactory = GD1GameMusicFactory_GetInstance(); _ = gd1GameMusicFactory
        list.AddAllList(gd1GameMusicFactory.SoundList)
        var gd1GameSoundsFactory *GD1GameSoundsFactory = GD1GameSoundsFactory_GetInstance(); _ = gd1GameSoundsFactory
        list.AddAllList(gd1GameSoundsFactory.SoundList)
        var size int = list.Size(); _ = size
        this.SoundInterfaceArray = make([]ISound, size)
        for index2 := int(0); index2 &lt; size; index2++ {
            this.SoundInterfaceArray[index2] = func() ISound { value := any(list.Get(index2)); if value == nil { var zero ISound; return zero }; return value.(ISound) }()
        }
}


// throws Exception
func (this *GDGameSounds) GetSoundInterfaceArray() []ISound {
        return this.SoundInterfaceArray
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

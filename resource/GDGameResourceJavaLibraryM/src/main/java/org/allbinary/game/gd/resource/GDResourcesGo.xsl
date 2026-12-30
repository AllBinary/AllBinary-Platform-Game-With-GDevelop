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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDResources struct {
    CurrentLayoutRequiredTotal int
    BLANK string
    BASE string
    LEFT string
    RIGHT string
    FIRE string
    BG_2 string
    SPACESTATION_002 string
    BALACTIC_BACKGROUND_H_01_VH string
    PLAYER_18_25_SPACE_SHIPS_46 string
    LASER string
    BOMB string
    A18_25_SPACE_SHIPS_05 string
    A18_25_SPACE_SHIPS_29 string
    A18_25_SPACE_SHIPS_44 string
    ResourceStringArray []string
}

var GDResources_Instance *GDResources 

func (this *GDResources) initFields() {
    
    this.BLANK = "blank.png"
    this.BASE = "base.png"
    this.LEFT = "left.png"
    this.RIGHT = "right.png"
    this.FIRE = "fire.png"
    this.BG_2 = "bg_2.png"
    this.SPACESTATION_002 = "spacestation_002.png"
    this.BALACTIC_BACKGROUND_H_01_VH = "balactic_background_h_01_vh.png"
    this.PLAYER_18_25_SPACE_SHIPS_46 = "player_18_25_space_ships_46.png"
    this.LASER = "laser.png"
    this.BOMB = "bomb.png"
    this.A18_25_SPACE_SHIPS_05 = "a18_25_space_ships_05.png"
    this.A18_25_SPACE_SHIPS_29 = "a18_25_space_ships_29.png"
    this.A18_25_SPACE_SHIPS_44 = "a18_25_space_ships_44.png"
    this.ResourceStringArray = []string{this.BLANK, this.BASE, this.LEFT, this.RIGHT, this.FIRE, this.BG_2, this.SPACESTATION_002, this.BALACTIC_BACKGROUND_H_01_VH, this.PLAYER_18_25_SPACE_SHIPS_46, this.LASER, this.BOMB, this.A18_25_SPACE_SHIPS_05, this.A18_25_SPACE_SHIPS_29, this.A18_25_SPACE_SHIPS_44}
}

func NewGDResources() *GDResources {
javaObject := new(GDResources)
 return JavaInit_NewGDResources(javaObject, javaObject) }
func JavaInit_NewGDResources(this *GDResources, javaSelf any) *GDResources {
GDResources_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDResources_GetInstance() *GDResources {
GDResources_EnsureInitialized()

        return (*GDResources_Instance_Access())
}


var GDResources_classInit JavaClassInit
func GDResources_EnsureInitialized() {
GDResources_classInit.Ensure(func() {
GDResources_Instance = NewGDResources()
})
}
func GDResources_Instance_Access() **GDResources { GDResources_EnsureInitialized(); return &amp;GDResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

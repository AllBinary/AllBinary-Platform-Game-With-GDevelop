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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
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
type GD0SpecialAnimationResources struct {
    SpecialAnimation
    INVADER1_IMAGE_ARRAY_NAME string
    INVADER1_ANIMATION_NAME string
    INVADER1_PROCEDURAL_ANIMATION_NAME string
    INVADER1_RECTANGLE_NAME string
    INVADER2_IMAGE_ARRAY_NAME string
    INVADER2_ANIMATION_NAME string
    INVADER2_PROCEDURAL_ANIMATION_NAME string
    INVADER2_RECTANGLE_NAME string
    INVADER3_IMAGE_ARRAY_NAME string
    INVADER3_ANIMATION_NAME string
    INVADER3_PROCEDURAL_ANIMATION_NAME string
    INVADER3_RECTANGLE_NAME string
    SHIP_IMAGE_ARRAY_NAME string
    SHIP_ANIMATION_NAME string
    SHIP_PROCEDURAL_ANIMATION_NAME string
    SHIP_RECTANGLE_NAME string
    BACKGROUND_IMAGE_ARRAY_NAME string
    BACKGROUND_ANIMATION_NAME string
    BACKGROUND_PROCEDURAL_ANIMATION_NAME string
    BACKGROUND_RECTANGLE_NAME string
    BULLET_IMAGE_ARRAY_NAME string
    BULLET_ANIMATION_NAME string
    BULLET_PROCEDURAL_ANIMATION_NAME string
    BULLET_RECTANGLE_NAME string
    LEFT_IMAGE_ARRAY_NAME string
    LEFT_ANIMATION_NAME string
    LEFT_PROCEDURAL_ANIMATION_NAME string
    LEFT_RECTANGLE_NAME string
    RIGHT_IMAGE_ARRAY_NAME string
    RIGHT_ANIMATION_NAME string
    RIGHT_PROCEDURAL_ANIMATION_NAME string
    RIGHT_RECTANGLE_NAME string
    FIRE_IMAGE_ARRAY_NAME string
    FIRE_ANIMATION_NAME string
    FIRE_PROCEDURAL_ANIMATION_NAME string
    FIRE_RECTANGLE_NAME string
    SCORETEXT_IMAGE_ARRAY_NAME string
    SCORETEXT_ANIMATION_NAME string
    SCORETEXT_PROCEDURAL_ANIMATION_NAME string
    SCORETEXT_RECTANGLE_NAME string
    SCORENUM_IMAGE_ARRAY_NAME string
    SCORENUM_ANIMATION_NAME string
    SCORENUM_PROCEDURAL_ANIMATION_NAME string
    SCORENUM_RECTANGLE_NAME string
    UFO_IMAGE_ARRAY_NAME string
    UFO_ANIMATION_NAME string
    UFO_PROCEDURAL_ANIMATION_NAME string
    UFO_RECTANGLE_NAME string
    BOMB_IMAGE_ARRAY_NAME string
    BOMB_ANIMATION_NAME string
    BOMB_PROCEDURAL_ANIMATION_NAME string
    BOMB_RECTANGLE_NAME string
    COUNT_IMAGE_ARRAY_NAME string
    COUNT_ANIMATION_NAME string
    COUNT_PROCEDURAL_ANIMATION_NAME string
    COUNT_RECTANGLE_NAME string
    BOMBTEXTNUM_IMAGE_ARRAY_NAME string
    BOMBTEXTNUM_ANIMATION_NAME string
    BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME string
    BOMBTEXTNUM_RECTANGLE_NAME string
    BASE_IMAGE_ARRAY_NAME string
    BASE_ANIMATION_NAME string
    BASE_PROCEDURAL_ANIMATION_NAME string
    BASE_RECTANGLE_NAME string
}

var GD0SpecialAnimationResources_Instance *GD0SpecialAnimationResources 

func (this *GD0SpecialAnimationResources) initFields() {
    this.INVADER1_IMAGE_ARRAY_NAME = "Invader1_image_array"
    this.INVADER1_ANIMATION_NAME = "Invader1_animation"
    this.INVADER1_PROCEDURAL_ANIMATION_NAME = "Invader1_procedural_animation"
    this.INVADER1_RECTANGLE_NAME = "Invader1_rectangle"
    this.INVADER2_IMAGE_ARRAY_NAME = "Invader2_image_array"
    this.INVADER2_ANIMATION_NAME = "Invader2_animation"
    this.INVADER2_PROCEDURAL_ANIMATION_NAME = "Invader2_procedural_animation"
    this.INVADER2_RECTANGLE_NAME = "Invader2_rectangle"
    this.INVADER3_IMAGE_ARRAY_NAME = "Invader3_image_array"
    this.INVADER3_ANIMATION_NAME = "Invader3_animation"
    this.INVADER3_PROCEDURAL_ANIMATION_NAME = "Invader3_procedural_animation"
    this.INVADER3_RECTANGLE_NAME = "Invader3_rectangle"
    this.SHIP_IMAGE_ARRAY_NAME = "Ship_image_array"
    this.SHIP_ANIMATION_NAME = "Ship_animation"
    this.SHIP_PROCEDURAL_ANIMATION_NAME = "Ship_procedural_animation"
    this.SHIP_RECTANGLE_NAME = "Ship_rectangle"
    this.BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array"
    this.BACKGROUND_ANIMATION_NAME = "Background_animation"
    this.BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation"
    this.BACKGROUND_RECTANGLE_NAME = "Background_rectangle"
    this.BULLET_IMAGE_ARRAY_NAME = "Bullet_image_array"
    this.BULLET_ANIMATION_NAME = "Bullet_animation"
    this.BULLET_PROCEDURAL_ANIMATION_NAME = "Bullet_procedural_animation"
    this.BULLET_RECTANGLE_NAME = "Bullet_rectangle"
    this.LEFT_IMAGE_ARRAY_NAME = "Left_image_array"
    this.LEFT_ANIMATION_NAME = "Left_animation"
    this.LEFT_PROCEDURAL_ANIMATION_NAME = "Left_procedural_animation"
    this.LEFT_RECTANGLE_NAME = "Left_rectangle"
    this.RIGHT_IMAGE_ARRAY_NAME = "Right_image_array"
    this.RIGHT_ANIMATION_NAME = "Right_animation"
    this.RIGHT_PROCEDURAL_ANIMATION_NAME = "Right_procedural_animation"
    this.RIGHT_RECTANGLE_NAME = "Right_rectangle"
    this.FIRE_IMAGE_ARRAY_NAME = "Fire_image_array"
    this.FIRE_ANIMATION_NAME = "Fire_animation"
    this.FIRE_PROCEDURAL_ANIMATION_NAME = "Fire_procedural_animation"
    this.FIRE_RECTANGLE_NAME = "Fire_rectangle"
    this.SCORETEXT_IMAGE_ARRAY_NAME = "ScoreTEXT_image_array"
    this.SCORETEXT_ANIMATION_NAME = "ScoreTEXT_animation"
    this.SCORETEXT_PROCEDURAL_ANIMATION_NAME = "ScoreTEXT_procedural_animation"
    this.SCORETEXT_RECTANGLE_NAME = "ScoreTEXT_rectangle"
    this.SCORENUM_IMAGE_ARRAY_NAME = "ScoreNUM_image_array"
    this.SCORENUM_ANIMATION_NAME = "ScoreNUM_animation"
    this.SCORENUM_PROCEDURAL_ANIMATION_NAME = "ScoreNUM_procedural_animation"
    this.SCORENUM_RECTANGLE_NAME = "ScoreNUM_rectangle"
    this.UFO_IMAGE_ARRAY_NAME = "UFO_image_array"
    this.UFO_ANIMATION_NAME = "UFO_animation"
    this.UFO_PROCEDURAL_ANIMATION_NAME = "UFO_procedural_animation"
    this.UFO_RECTANGLE_NAME = "UFO_rectangle"
    this.BOMB_IMAGE_ARRAY_NAME = "Bomb_image_array"
    this.BOMB_ANIMATION_NAME = "Bomb_animation"
    this.BOMB_PROCEDURAL_ANIMATION_NAME = "Bomb_procedural_animation"
    this.BOMB_RECTANGLE_NAME = "Bomb_rectangle"
    this.COUNT_IMAGE_ARRAY_NAME = "Count_image_array"
    this.COUNT_ANIMATION_NAME = "Count_animation"
    this.COUNT_PROCEDURAL_ANIMATION_NAME = "Count_procedural_animation"
    this.COUNT_RECTANGLE_NAME = "Count_rectangle"
    this.BOMBTEXTNUM_IMAGE_ARRAY_NAME = "BombTextNUM_image_array"
    this.BOMBTEXTNUM_ANIMATION_NAME = "BombTextNUM_animation"
    this.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = "BombTextNUM_procedural_animation"
    this.BOMBTEXTNUM_RECTANGLE_NAME = "BombTextNUM_rectangle"
    this.BASE_IMAGE_ARRAY_NAME = "Base_image_array"
    this.BASE_ANIMATION_NAME = "Base_animation"
    this.BASE_PROCEDURAL_ANIMATION_NAME = "Base_procedural_animation"
    this.BASE_RECTANGLE_NAME = "Base_rectangle"
}


func GD0SpecialAnimationResources_GetInstance() *GD0SpecialAnimationResources {
GD0SpecialAnimationResources_EnsureInitialized()

        return (*GD0SpecialAnimationResources_Instance_Access())
}


func NewGD0SpecialAnimationResources() *GD0SpecialAnimationResources {
javaObject := new(GD0SpecialAnimationResources)
 return JavaInit_NewGD0SpecialAnimationResources(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationResources(this *GD0SpecialAnimationResources, javaSelf any) *GD0SpecialAnimationResources {
GD0SpecialAnimationResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
    return this
}


var GD0SpecialAnimationResources_classInit JavaClassInit
func GD0SpecialAnimationResources_EnsureInitialized() {
GD0SpecialAnimationResources_classInit.Ensure(func() {
GD0SpecialAnimationResources_Instance = NewGD0SpecialAnimationResources()
})
}
func GD0SpecialAnimationResources_Instance_Access() **GD0SpecialAnimationResources { GD0SpecialAnimationResources_EnsureInitialized(); return &amp;GD0SpecialAnimationResources_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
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
type GD1SpecialAnimationResources struct {
    SpecialAnimation
    BACKGROUND_IMAGE_ARRAY_NAME string
    BACKGROUND_ANIMATION_NAME string
    BACKGROUND_PROCEDURAL_ANIMATION_NAME string
    BACKGROUND_RECTANGLE_NAME string
    TITLE_IMAGE_ARRAY_NAME string
    TITLE_ANIMATION_NAME string
    TITLE_PROCEDURAL_ANIMATION_NAME string
    TITLE_RECTANGLE_NAME string
    INSTRUCTION1_IMAGE_ARRAY_NAME string
    INSTRUCTION1_ANIMATION_NAME string
    INSTRUCTION1_PROCEDURAL_ANIMATION_NAME string
    INSTRUCTION1_RECTANGLE_NAME string
    INSTRUCTION2_IMAGE_ARRAY_NAME string
    INSTRUCTION2_ANIMATION_NAME string
    INSTRUCTION2_PROCEDURAL_ANIMATION_NAME string
    INSTRUCTION2_RECTANGLE_NAME string
    INSTRUCTION1B_IMAGE_ARRAY_NAME string
    INSTRUCTION1B_ANIMATION_NAME string
    INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME string
    INSTRUCTION1B_RECTANGLE_NAME string
}

var GD1SpecialAnimationResources_Instance *GD1SpecialAnimationResources 

func (this *GD1SpecialAnimationResources) initFields() {
    this.BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array"
    this.BACKGROUND_ANIMATION_NAME = "Background_animation"
    this.BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation"
    this.BACKGROUND_RECTANGLE_NAME = "Background_rectangle"
    this.TITLE_IMAGE_ARRAY_NAME = "Title_image_array"
    this.TITLE_ANIMATION_NAME = "Title_animation"
    this.TITLE_PROCEDURAL_ANIMATION_NAME = "Title_procedural_animation"
    this.TITLE_RECTANGLE_NAME = "Title_rectangle"
    this.INSTRUCTION1_IMAGE_ARRAY_NAME = "Instruction1_image_array"
    this.INSTRUCTION1_ANIMATION_NAME = "Instruction1_animation"
    this.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = "Instruction1_procedural_animation"
    this.INSTRUCTION1_RECTANGLE_NAME = "Instruction1_rectangle"
    this.INSTRUCTION2_IMAGE_ARRAY_NAME = "Instruction2_image_array"
    this.INSTRUCTION2_ANIMATION_NAME = "Instruction2_animation"
    this.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = "Instruction2_procedural_animation"
    this.INSTRUCTION2_RECTANGLE_NAME = "Instruction2_rectangle"
    this.INSTRUCTION1B_IMAGE_ARRAY_NAME = "Instruction1b_image_array"
    this.INSTRUCTION1B_ANIMATION_NAME = "Instruction1b_animation"
    this.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = "Instruction1b_procedural_animation"
    this.INSTRUCTION1B_RECTANGLE_NAME = "Instruction1b_rectangle"
}


func GD1SpecialAnimationResources_GetInstance() *GD1SpecialAnimationResources {
GD1SpecialAnimationResources_EnsureInitialized()

        return (*GD1SpecialAnimationResources_Instance_Access())
}


func NewGD1SpecialAnimationResources() *GD1SpecialAnimationResources {
javaObject := new(GD1SpecialAnimationResources)
 return JavaInit_NewGD1SpecialAnimationResources(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationResources(this *GD1SpecialAnimationResources, javaSelf any) *GD1SpecialAnimationResources {
GD1SpecialAnimationResources_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
    return this
}


var GD1SpecialAnimationResources_classInit JavaClassInit
func GD1SpecialAnimationResources_EnsureInitialized() {
GD1SpecialAnimationResources_classInit.Ensure(func() {
GD1SpecialAnimationResources_Instance = NewGD1SpecialAnimationResources()
})
}
func GD1SpecialAnimationResources_Instance_Access() **GD1SpecialAnimationResources { GD1SpecialAnimationResources_EnsureInitialized(); return &amp;GD1SpecialAnimationResources_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

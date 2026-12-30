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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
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

//LayoutGDObjects name=Phase1
type GD0GDObjectsFactory struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    PointFactory *PointFactory
    BasicColorUtil *BasicColorUtil
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    Invader1GDObjectFactory IGDObjectFactory
    Invader2GDObjectFactory IGDObjectFactory
    Invader3GDObjectFactory IGDObjectFactory
    ShipGDObjectFactory IGDObjectFactory
    BackgroundGDObjectFactory IGDObjectFactory
    BulletGDObjectFactory IGDObjectFactory
    LeftGDObjectFactory IGDObjectFactory
    RightGDObjectFactory IGDObjectFactory
    FireGDObjectFactory IGDObjectFactory
    ScoreTEXTGDObjectFactory IGDObjectFactory
    ScoreNUMGDObjectFactory IGDObjectFactory
    UFOGDObjectFactory IGDObjectFactory
    BombGDObjectFactory IGDObjectFactory
    CountGDObjectFactory IGDObjectFactory
    BombTextNUMGDObjectFactory IGDObjectFactory
    BaseGDObjectFactory IGDObjectFactory
    EnemyGDObjectFactoryList IBasicArrayList
}

var GD0GDObjectsFactory_Instance any 

func (this *GD0GDObjectsFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.Invader1GDObjectFactory = NewInvader1GDObjectClassGDObjectFactory(this)
    this.Invader2GDObjectFactory = NewInvader2GDObjectClassGDObjectFactory(this)
    this.Invader3GDObjectFactory = NewInvader3GDObjectClassGDObjectFactory(this)
    this.ShipGDObjectFactory = NewShipGDObjectClassGDObjectFactory(this)
    this.BackgroundGDObjectFactory = NewGD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(this)
    this.BulletGDObjectFactory = NewBulletGDObjectClassGDObjectFactory(this)
    this.LeftGDObjectFactory = NewLeftGDObjectClassGDObjectFactory(this)
    this.RightGDObjectFactory = NewRightGDObjectClassGDObjectFactory(this)
    this.FireGDObjectFactory = NewFireGDObjectClassGDObjectFactory(this)
    this.ScoreTEXTGDObjectFactory = NewScoreTEXTGDObjectClassGDObjectFactory(this)
    this.ScoreNUMGDObjectFactory = NewScoreNUMGDObjectClassGDObjectFactory(this)
    this.UFOGDObjectFactory = NewUFOGDObjectClassGDObjectFactory(this)
    this.BombGDObjectFactory = NewBombGDObjectClassGDObjectFactory(this)
    this.CountGDObjectFactory = NewCountGDObjectClassGDObjectFactory(this)
    this.BombTextNUMGDObjectFactory = NewBombTextNUMGDObjectClassGDObjectFactory(this)
    this.BaseGDObjectFactory = NewBaseGDObjectClassGDObjectFactory(this)
    this.EnemyGDObjectFactoryList = NewBasicArrayListD()
}


func GD0GDObjectsFactory_GetInstanceOrCreate() *GD0GDObjectsFactory {
GD0GDObjectsFactory_EnsureInitialized()

        if (*GD0GDObjectsFactory_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0GDObjectsFactory_Instance_Access()) = NewGD0GDObjectsFactory()
        }
        return func() *GD0GDObjectsFactory { value := any((*GD0GDObjectsFactory_Instance_Access())); if value == nil { var zero *GD0GDObjectsFactory; return zero }; return value.(*GD0GDObjectsFactory) }()
}


func GD0GDObjectsFactory_GetInstance() *GD0GDObjectsFactory {
GD0GDObjectsFactory_EnsureInitialized()

        return func() *GD0GDObjectsFactory { value := any((*GD0GDObjectsFactory_Instance_Access())); if value == nil { var zero *GD0GDObjectsFactory; return zero }; return value.(*GD0GDObjectsFactory) }()
}


func NewGD0GDObjectsFactory() *GD0GDObjectsFactory {
javaObject := new(GD0GDObjectsFactory)
 return JavaInit_NewGD0GDObjectsFactory(javaObject, javaObject) }
func JavaInit_NewGD0GDObjectsFactory(this *GD0GDObjectsFactory, javaSelf any) *GD0GDObjectsFactory {
GD0GDObjectsFactory_EnsureInitialized()

    
    this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        this.EnemyGDObjectFactoryList.Add(this.Invader1GDObjectFactory)
        this.EnemyGDObjectFactoryList.Add(this.Invader2GDObjectFactory)
        this.EnemyGDObjectFactoryList.Add(this.Invader3GDObjectFactory)
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


func (this *GD0GDObjectsFactory) GetEnemyIndex(name string) int {
        if name == this.Globals.INVADER1_OBJECT_NAME {
            return 0
        } else if name == this.Globals.INVADER2_OBJECT_NAME {
            return 1
        } else if name == this.Globals.INVADER3_OBJECT_NAME {
            return 2
        }
        panic(errors.New(JavaDesktopString("Missing index for Name: " + name)))
}


func (this *GD0GDObjectsFactory) GetEnemyName(name string) string {
        if name == this.Globals.INVADER1_OBJECT_NAME {
            return this.Globals.INVADER1_OBJECT_NAME
        } else if name == this.Globals.INVADER2_OBJECT_NAME {
            return this.Globals.INVADER2_OBJECT_NAME
        } else if name == this.Globals.INVADER3_OBJECT_NAME {
            return this.Globals.INVADER3_OBJECT_NAME
        } else if (name == this.Globals.INVADER1_OBJECT_NAME) {
            return this.Globals.INVADER1_OBJECT_NAME
        } else if (name == this.Globals.INVADER2_OBJECT_NAME) {
            return this.Globals.INVADER2_OBJECT_NAME
        } else if (name == this.Globals.INVADER3_OBJECT_NAME) {
            return this.Globals.INVADER3_OBJECT_NAME
        }
        panic(errors.New(JavaDesktopString("Missing Name: " + name)))
}

//ObjectsGroups - GDObject
type GD0GDObjectsFactory_Enemy struct {
javaDesktopSelf any

    Outer *GD0GDObjectsFactory
    GDObject
    StringUtil *StringUtil
    TsUtil *TsUtil
}

// The Java class GD0GDObjectsFactory_Enemy has subclasses so its variables are this interface
type IGD0GDObjectsFactory_Enemy interface {
    IGDObject
    GD0GDObjectsFactory_Enemy_() *GD0GDObjectsFactory_Enemy
    Reset()
}

func (this *GD0GDObjectsFactory_Enemy) GD0GDObjectsFactory_Enemy_() *GD0GDObjectsFactory_Enemy {
    return this
}


func (this *GD0GDObjectsFactory_Enemy) initFields() {
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func NewGD0GDObjectsFactory_Enemy(outer *GD0GDObjectsFactory, width int, height int, name string, type_ string) *GD0GDObjectsFactory_Enemy {
javaObject := new(GD0GDObjectsFactory_Enemy)
 return JavaInit_NewGD0GDObjectsFactory_Enemy(javaObject, javaObject, outer, width, height, name, type_) }
func JavaInit_NewGD0GDObjectsFactory_Enemy(this *GD0GDObjectsFactory_Enemy, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string, type_ string) *GD0GDObjectsFactory_Enemy {
this.javaDesktopSelf = javaSelf

GD0GDObjectsFactory_EnsureInitialized()

        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, type_)
            this.initFields()
        return this
    }
    

    func (this *GD0GDObjectsFactory_Enemy) Reset() {
            this.InitialVariables.Reset()
    }

//Generic GDObject
type Invader1 struct {
    Outer *GD0GDObjectsFactory
    GD0GDObjectsFactory_Enemy
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Invader1) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{this.Globals.INVADER}
}
    

    func NewInvader1(outer *GD0GDObjectsFactory, width int, height int, name string) *Invader1 {
javaObject := new(Invader1)
 return JavaInit_NewInvader1(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewInvader1(this *Invader1, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Invader1 {
        
        this.Outer = outer
            JavaInit_NewGD0GDObjectsFactory_Enemy(&amp;this.GD0GDObjectsFactory_Enemy, javaSelf, outer, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Invader1) GetAnimationFromIndex(index int) string {
            return this.ANIMATION_NAMES[index]
    }
    

    func (this *Invader1) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Invader1) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type Invader1GDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewInvader1GDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *Invader1GDObjectClassGDObjectFactory {
javaObject := new(Invader1GDObjectClassGDObjectFactory)
 return JavaInit_NewInvader1GDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewInvader1GDObjectClassGDObjectFactory(this *Invader1GDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *Invader1GDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    return this
}
    

    func (this *Invader1GDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewInvader1(this.Outer, width, height, name)
    }

//Generic GDObject
type Invader2 struct {
    Outer *GD0GDObjectsFactory
    GD0GDObjectsFactory_Enemy
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Invader2) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func NewInvader2(outer *GD0GDObjectsFactory, width int, height int, name string) *Invader2 {
javaObject := new(Invader2)
 return JavaInit_NewInvader2(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewInvader2(this *Invader2, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Invader2 {
        
        this.Outer = outer
            JavaInit_NewGD0GDObjectsFactory_Enemy(&amp;this.GD0GDObjectsFactory_Enemy, javaSelf, outer, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Invader2) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *Invader2) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Invader2) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type Invader2GDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewInvader2GDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *Invader2GDObjectClassGDObjectFactory {
javaObject := new(Invader2GDObjectClassGDObjectFactory)
 return JavaInit_NewInvader2GDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewInvader2GDObjectClassGDObjectFactory(this *Invader2GDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *Invader2GDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *Invader2GDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewInvader2(this.Outer, width, height, name)
    }

//Generic GDObject
type Invader3 struct {
    Outer *GD0GDObjectsFactory
    GD0GDObjectsFactory_Enemy
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Invader3) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func NewInvader3(outer *GD0GDObjectsFactory, width int, height int, name string) *Invader3 {
javaObject := new(Invader3)
 return JavaInit_NewInvader3(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewInvader3(this *Invader3, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Invader3 {
        
        this.Outer = outer
            JavaInit_NewGD0GDObjectsFactory_Enemy(&amp;this.GD0GDObjectsFactory_Enemy, javaSelf, outer, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Invader3) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *Invader3) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Invader3) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type Invader3GDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewInvader3GDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *Invader3GDObjectClassGDObjectFactory {
javaObject := new(Invader3GDObjectClassGDObjectFactory)
 return JavaInit_NewInvader3GDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewInvader3GDObjectClassGDObjectFactory(this *Invader3GDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *Invader3GDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *Invader3GDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewInvader3(this.Outer, width, height, name)
    }

//Generic GDObject
type Ship struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Ship) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{this.Globals.SHIP}
}
    

    func (this *Ship) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewShip(outer *GD0GDObjectsFactory, width int, height int, name string) *Ship {
javaObject := new(Ship)
 return JavaInit_NewShip(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewShip(this *Ship, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Ship {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Ship) GetAnimationFromIndex(index int) string {
            return this.ANIMATION_NAMES[index]
    }
    

    func (this *Ship) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Ship) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type ShipGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewShipGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *ShipGDObjectClassGDObjectFactory {
javaObject := new(ShipGDObjectClassGDObjectFactory)
 return JavaInit_NewShipGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewShipGDObjectClassGDObjectFactory(this *ShipGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *ShipGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *ShipGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewShip(this.Outer, width, height, name)
    }

//Generic GDObject
type GD0GDObjectsFactory_Background struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *GD0GDObjectsFactory_Background) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *GD0GDObjectsFactory_Background) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewGD0GDObjectsFactory_Background(outer *GD0GDObjectsFactory, width int, height int, name string) *GD0GDObjectsFactory_Background {
javaObject := new(GD0GDObjectsFactory_Background)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text> return JavaInit_NewGD0GDObjectsFactory_Background(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewGD0GDObjectsFactory_Background(this *GD0GDObjectsFactory_Background, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *GD0GDObjectsFactory_Background {
GD0GDObjectsFactory_EnsureInitialized()

        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *GD0GDObjectsFactory_Background) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *GD0GDObjectsFactory_Background) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *GD0GDObjectsFactory_Background) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewGD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory {
javaObject := new(GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)
 return JavaInit_NewGD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewGD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(this *GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory {
GD0GDObjectsFactory_EnsureInitialized()

    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewGD0GDObjectsFactory_Background(this.Outer, width, height, name)
    }

//Generic GDObject
type GD0GDObjectsFactory_Bullet struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *GD0GDObjectsFactory_Bullet) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *GD0GDObjectsFactory_Bullet) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewGD0GDObjectsFactory_Bullet(outer *GD0GDObjectsFactory, width int, height int, name string) *GD0GDObjectsFactory_Bullet {
javaObject := new(GD0GDObjectsFactory_Bullet)
 return JavaInit_NewGD0GDObjectsFactory_Bullet(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewGD0GDObjectsFactory_Bullet(this *GD0GDObjectsFactory_Bullet, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *GD0GDObjectsFactory_Bullet {
GD0GDObjectsFactory_EnsureInitialized()

        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *GD0GDObjectsFactory_Bullet) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *GD0GDObjectsFactory_Bullet) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *GD0GDObjectsFactory_Bullet) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type BulletGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewBulletGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *BulletGDObjectClassGDObjectFactory {
javaObject := new(BulletGDObjectClassGDObjectFactory)
 return JavaInit_NewBulletGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewBulletGDObjectClassGDObjectFactory(this *BulletGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *BulletGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *BulletGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewGD0GDObjectsFactory_Bullet(this.Outer, width, height, name)
    }

//Generic GDObject
type Left struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Left) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *Left) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewLeft(outer *GD0GDObjectsFactory, width int, height int, name string) *Left {
javaObject := new(Left)
 return JavaInit_NewLeft(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewLeft(this *Left, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Left {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Left) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *Left) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Left) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type LeftGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewLeftGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *LeftGDObjectClassGDObjectFactory {
javaObject := new(LeftGDObjectClassGDObjectFactory)
 return JavaInit_NewLeftGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewLeftGDObjectClassGDObjectFactory(this *LeftGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *LeftGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *LeftGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewLeft(this.Outer, width, height, name)
    }

//Generic GDObject
type Right struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Right) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *Right) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewRight(outer *GD0GDObjectsFactory, width int, height int, name string) *Right {
javaObject := new(Right)
 return JavaInit_NewRight(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewRight(this *Right, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Right {
        
        this.Outer = outer
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Right) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *Right) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Right) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type RightGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewRightGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *RightGDObjectClassGDObjectFactory {
javaObject := new(RightGDObjectClassGDObjectFactory)
 return JavaInit_NewRightGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewRightGDObjectClassGDObjectFactory(this *RightGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *RightGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *RightGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewRight(this.Outer, width, height, name)
    }

//Generic GDObject
type Fire struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Fire) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *Fire) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewFire(outer *GD0GDObjectsFactory, width int, height int, name string) *Fire {
javaObject := new(Fire)
 return JavaInit_NewFire(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewFire(this *Fire, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Fire {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Fire) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *Fire) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Fire) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type FireGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewFireGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *FireGDObjectClassGDObjectFactory {
javaObject := new(FireGDObjectClassGDObjectFactory)
 return JavaInit_NewFireGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewFireGDObjectClassGDObjectFactory(this *FireGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *FireGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *FireGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewFire(this.Outer, width, height, name)
    }

//Generic GDObject
type ScoreTEXT struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *ScoreTEXT) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *ScoreTEXT) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewScoreTEXT(outer *GD0GDObjectsFactory, width int, height int, name string) *ScoreTEXT {
javaObject := new(ScoreTEXT)
 return JavaInit_NewScoreTEXT(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewScoreTEXT(this *ScoreTEXT, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *ScoreTEXT {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type ScoreTEXTGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewScoreTEXTGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *ScoreTEXTGDObjectClassGDObjectFactory {
javaObject := new(ScoreTEXTGDObjectClassGDObjectFactory)
 return JavaInit_NewScoreTEXTGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewScoreTEXTGDObjectClassGDObjectFactory(this *ScoreTEXTGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *ScoreTEXTGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *ScoreTEXTGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewScoreTEXT(this.Outer, width, height, name)
    }

//Generic GDObject
type ScoreNUM struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *ScoreNUM) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *ScoreNUM) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewScoreNUM(outer *GD0GDObjectsFactory, width int, height int, name string) *ScoreNUM {
javaObject := new(ScoreNUM)
 return JavaInit_NewScoreNUM(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewScoreNUM(this *ScoreNUM, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *ScoreNUM {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type ScoreNUMGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewScoreNUMGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *ScoreNUMGDObjectClassGDObjectFactory {
javaObject := new(ScoreNUMGDObjectClassGDObjectFactory)
 return JavaInit_NewScoreNUMGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewScoreNUMGDObjectClassGDObjectFactory(this *ScoreNUMGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *ScoreNUMGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *ScoreNUMGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewScoreNUM(this.Outer, width, height, name)
    }

//Generic GDObject
type UFO struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *UFO) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *UFO) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewUFO(outer *GD0GDObjectsFactory, width int, height int, name string) *UFO {
javaObject := new(UFO)
 return JavaInit_NewUFO(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewUFO(this *UFO, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *UFO {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *UFO) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *UFO) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *UFO) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type UFOGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewUFOGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *UFOGDObjectClassGDObjectFactory {
javaObject := new(UFOGDObjectClassGDObjectFactory)
 return JavaInit_NewUFOGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewUFOGDObjectClassGDObjectFactory(this *UFOGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *UFOGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *UFOGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewUFO(this.Outer, width, height, name)
    }

//Generic GDObject
type Bomb struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Bomb) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *Bomb) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewBomb(outer *GD0GDObjectsFactory, width int, height int, name string) *Bomb {
javaObject := new(Bomb)
 return JavaInit_NewBomb(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewBomb(this *Bomb, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Bomb {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Bomb) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *Bomb) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Bomb) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type BombGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewBombGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *BombGDObjectClassGDObjectFactory {
javaObject := new(BombGDObjectClassGDObjectFactory)
 return JavaInit_NewBombGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewBombGDObjectClassGDObjectFactory(this *BombGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *BombGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *BombGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewBomb(this.Outer, width, height, name)
    }

//Generic GDObject
type Count struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *Count) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *Count) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewCount(outer *GD0GDObjectsFactory, width int, height int, name string) *Count {
javaObject := new(Count)
 return JavaInit_NewCount(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewCount(this *Count, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Count {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type CountGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewCountGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *CountGDObjectClassGDObjectFactory {
javaObject := new(CountGDObjectClassGDObjectFactory)
 return JavaInit_NewCountGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewCountGDObjectClassGDObjectFactory(this *CountGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *CountGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *CountGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewCount(this.Outer, width, height, name)
    }

//Generic GDObject
type BombTextNUM struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *BombTextNUM) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *BombTextNUM) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewBombTextNUM(outer *GD0GDObjectsFactory, width int, height int, name string) *BombTextNUM {
javaObject := new(BombTextNUM)
 return JavaInit_NewBombTextNUM(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewBombTextNUM(this *BombTextNUM, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *BombTextNUM {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type BombTextNUMGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewBombTextNUMGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *BombTextNUMGDObjectClassGDObjectFactory {
javaObject := new(BombTextNUMGDObjectClassGDObjectFactory)
 return JavaInit_NewBombTextNUMGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewBombTextNUMGDObjectClassGDObjectFactory(this *BombTextNUMGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *BombTextNUMGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *BombTextNUMGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewBombTextNUM(this.Outer, width, height, name)
    }

//Generic GDObject
type Base struct {
    Outer *GD0GDObjectsFactory
    GDObject
    Globals *GD0SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *Base) initFields() {
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *Base) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewBase(outer *GD0GDObjectsFactory, width int, height int, name string) *Base {
javaObject := new(Base)
 return JavaInit_NewBase(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewBase(this *Base, javaSelf any, outer *GD0GDObjectsFactory, width int, height int, name string) *Base {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD0SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *Base) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *Base) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *Base) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type BaseGDObjectClassGDObjectFactory struct {
    Outer *GD0GDObjectsFactory
    GDObjectFactory
}


func NewBaseGDObjectClassGDObjectFactory(outer *GD0GDObjectsFactory) *BaseGDObjectClassGDObjectFactory {
javaObject := new(BaseGDObjectClassGDObjectFactory)
 return JavaInit_NewBaseGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewBaseGDObjectClassGDObjectFactory(this *BaseGDObjectClassGDObjectFactory, javaSelf any, outer *GD0GDObjectsFactory) *BaseGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *BaseGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewBase(this.Outer, width, height, name)
    }


var GD0GDObjectsFactory_classInit JavaClassInit
func GD0GDObjectsFactory_EnsureInitialized() {
GD0GDObjectsFactory_classInit.Ensure(func() {
GD0GDObjectsFactory_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0GDObjectsFactory_Instance_Access() *any { GD0GDObjectsFactory_EnsureInitialized(); return &amp;GD0GDObjectsFactory_Instance }

func (this *GD0GDObjectsFactory_Enemy) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GD0GDObjectsFactory_Enemy) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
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

//LayoutGDObjects name=Title
type GD1GDObjectsFactory struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    PointFactory *PointFactory
    BasicColorUtil *BasicColorUtil
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    BackgroundGDObjectFactory IGDObjectFactory
    TitleGDObjectFactory IGDObjectFactory
    Instruction1GDObjectFactory IGDObjectFactory
    Instruction2GDObjectFactory IGDObjectFactory
    Instruction1bGDObjectFactory IGDObjectFactory
}

var GD1GDObjectsFactory_Instance any 

func (this *GD1GDObjectsFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.BackgroundGDObjectFactory = NewGD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(this)
    this.TitleGDObjectFactory = NewTitleGDObjectClassGDObjectFactory(this)
    this.Instruction1GDObjectFactory = NewInstruction1GDObjectClassGDObjectFactory(this)
    this.Instruction2GDObjectFactory = NewInstruction2GDObjectClassGDObjectFactory(this)
    this.Instruction1bGDObjectFactory = NewInstruction1bGDObjectClassGDObjectFactory(this)
}


func GD1GDObjectsFactory_GetInstanceOrCreate() *GD1GDObjectsFactory {
GD1GDObjectsFactory_EnsureInitialized()

        if (*GD1GDObjectsFactory_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1GDObjectsFactory_Instance_Access()) = NewGD1GDObjectsFactory()
        }
        return func() *GD1GDObjectsFactory { value := any((*GD1GDObjectsFactory_Instance_Access())); if value == nil { var zero *GD1GDObjectsFactory; return zero }; return value.(*GD1GDObjectsFactory) }()
}


func GD1GDObjectsFactory_GetInstance() *GD1GDObjectsFactory {
GD1GDObjectsFactory_EnsureInitialized()

        return func() *GD1GDObjectsFactory { value := any((*GD1GDObjectsFactory_Instance_Access())); if value == nil { var zero *GD1GDObjectsFactory; return zero }; return value.(*GD1GDObjectsFactory) }()
}


func NewGD1GDObjectsFactory() *GD1GDObjectsFactory {
javaObject := new(GD1GDObjectsFactory)
 return JavaInit_NewGD1GDObjectsFactory(javaObject, javaObject) }
func JavaInit_NewGD1GDObjectsFactory(this *GD1GDObjectsFactory, javaSelf any) *GD1GDObjectsFactory {
GD1GDObjectsFactory_EnsureInitialized()

    
    this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}

//ObjectsGroups - GDObject
type GD1GDObjectsFactory_Enemy struct {
    Outer *GD1GDObjectsFactory
    GDObject
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *GD1GDObjectsFactory_Enemy) initFields() {
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func NewGD1GDObjectsFactory_Enemy(outer *GD1GDObjectsFactory, width int, height int, name string, type_ string) *GD1GDObjectsFactory_Enemy {
javaObject := new(GD1GDObjectsFactory_Enemy)
 return JavaInit_NewGD1GDObjectsFactory_Enemy(javaObject, javaObject, outer, width, height, name, type_) }
func JavaInit_NewGD1GDObjectsFactory_Enemy(this *GD1GDObjectsFactory_Enemy, javaSelf any, outer *GD1GDObjectsFactory, width int, height int, name string, type_ string) *GD1GDObjectsFactory_Enemy {
GD1GDObjectsFactory_EnsureInitialized()

        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, type_)
            this.initFields()
        return this
    }
    

    func (this *GD1GDObjectsFactory_Enemy) Reset() {
            this.InitialVariables.Reset()
    }

//Generic GDObject
type GD1GDObjectsFactory_Background struct {
    Outer *GD1GDObjectsFactory
    GDObject
    Globals *GD1SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
    ANIMATION_NAMES []string
}


func (this *GD1GDObjectsFactory_Background) initFields() {
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.ANIMATION_NAMES = []string{}
}
    

    func (this *GD1GDObjectsFactory_Background) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewGD1GDObjectsFactory_Background(outer *GD1GDObjectsFactory, width int, height int, name string) *GD1GDObjectsFactory_Background {
javaObject := new(GD1GDObjectsFactory_Background)
 return JavaInit_NewGD1GDObjectsFactory_Background(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewGD1GDObjectsFactory_Background(this *GD1GDObjectsFactory_Background, javaSelf any, outer *GD1GDObjectsFactory, width int, height int, name string) *GD1GDObjectsFactory_Background {
GD1GDObjectsFactory_EnsureInitialized()

        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, GD1SpecialAnimationGlobals_GetInstance().SPRITE)
            this.initFields()
        return this
    }
    

    func (this *GD1GDObjectsFactory_Background) GetAnimationFromIndex(index int) string {
            return this.StringUtil.EMPTY_STRING
    }
    

    func (this *GD1GDObjectsFactory_Background) GetAnimation(animationName string) string {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    return this.ANIMATION_NAMES[index]
                }
            }
            for index := int(0); index &lt; size; index++ {
                if this.TsUtil.CompareTo(this.ANIMATION_NAMES[index], animationName) == 0 {
                    return this.ANIMATION_NAMES[index]
                }
            }
            panic(errors.New(JavaDesktopString(animationName)))
    }
    

    func (this *GD1GDObjectsFactory_Background) SetAnimation(animationName string) bool {
            var size int = len(this.ANIMATION_NAMES); _ = size
            for index := int(0); index &lt; size; index++ {
                if this.ANIMATION_NAMES[index] == animationName {
                    if this.Animation != index {
                        this.Animation = index
                        return true
                    } else if len(this.ANIMATION_NAMES) == 1 {
                        return true
                    } else {
                        return false
                    }
                }
            }
            return false
    }

type GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory struct {
    Outer *GD1GDObjectsFactory
    GDObjectFactory
}


func NewGD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(outer *GD1GDObjectsFactory) *GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory {
javaObject := new(GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)
 return JavaInit_NewGD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewGD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory(this *GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory, javaSelf any, outer *GD1GDObjectsFactory) *GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory {
GD1GDObjectsFactory_EnsureInitialized()

    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewGD1GDObjectsFactory_Background(this.Outer, width, height, name)
    }

//Generic GDObject
type Title struct {
    Outer *GD1GDObjectsFactory
    GDObject
    Globals *GD1SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *Title) initFields() {
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *Title) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewTitle(outer *GD1GDObjectsFactory, width int, height int, name string) *Title {
javaObject := new(Title)
 return JavaInit_NewTitle(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewTitle(this *Title, javaSelf any, outer *GD1GDObjectsFactory, width int, height int, name string) *Title {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type TitleGDObjectClassGDObjectFactory struct {
    Outer *GD1GDObjectsFactory
    GDObjectFactory
}


func NewTitleGDObjectClassGDObjectFactory(outer *GD1GDObjectsFactory) *TitleGDObjectClassGDObjectFactory {
javaObject := new(TitleGDObjectClassGDObjectFactory)
 return JavaInit_NewTitleGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewTitleGDObjectClassGDObjectFactory(this *TitleGDObjectClassGDObjectFactory, javaSelf any, outer *GD1GDObjectsFactory) *TitleGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *TitleGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewTitle(this.Outer, width, height, name)
    }

//Generic GDObject
type Instruction1 struct {
    Outer *GD1GDObjectsFactory
    GDObject
    Globals *GD1SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *Instruction1) initFields() {
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *Instruction1) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewInstruction1(outer *GD1GDObjectsFactory, width int, height int, name string) *Instruction1 {
javaObject := new(Instruction1)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text> return JavaInit_NewInstruction1(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewInstruction1(this *Instruction1, javaSelf any, outer *GD1GDObjectsFactory, width int, height int, name string) *Instruction1 {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type Instruction1GDObjectClassGDObjectFactory struct {
    Outer *GD1GDObjectsFactory
    GDObjectFactory
}


func NewInstruction1GDObjectClassGDObjectFactory(outer *GD1GDObjectsFactory) *Instruction1GDObjectClassGDObjectFactory {
javaObject := new(Instruction1GDObjectClassGDObjectFactory)
 return JavaInit_NewInstruction1GDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewInstruction1GDObjectClassGDObjectFactory(this *Instruction1GDObjectClassGDObjectFactory, javaSelf any, outer *GD1GDObjectsFactory) *Instruction1GDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *Instruction1GDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewInstruction1(this.Outer, width, height, name)
    }

//Generic GDObject
type Instruction2 struct {
    Outer *GD1GDObjectsFactory
    GDObject
    Globals *GD1SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *Instruction2) initFields() {
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *Instruction2) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewInstruction2(outer *GD1GDObjectsFactory, width int, height int, name string) *Instruction2 {
javaObject := new(Instruction2)
 return JavaInit_NewInstruction2(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewInstruction2(this *Instruction2, javaSelf any, outer *GD1GDObjectsFactory, width int, height int, name string) *Instruction2 {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type Instruction2GDObjectClassGDObjectFactory struct {
    Outer *GD1GDObjectsFactory
    GDObjectFactory
}


func NewInstruction2GDObjectClassGDObjectFactory(outer *GD1GDObjectsFactory) *Instruction2GDObjectClassGDObjectFactory {
javaObject := new(Instruction2GDObjectClassGDObjectFactory)
 return JavaInit_NewInstruction2GDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewInstruction2GDObjectClassGDObjectFactory(this *Instruction2GDObjectClassGDObjectFactory, javaSelf any, outer *GD1GDObjectsFactory) *Instruction2GDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *Instruction2GDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewInstruction2(this.Outer, width, height, name)
    }

//Generic GDObject
type Instruction1b struct {
    Outer *GD1GDObjectsFactory
    GDObject
    Globals *GD1SpecialAnimationGlobals
    StringUtil *StringUtil
    TsUtil *TsUtil
}


func (this *Instruction1b) initFields() {
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
}
    

    func (this *Instruction1b) Reset() {
            this.InitialVariables.Reset()
    }
    

    func NewInstruction1b(outer *GD1GDObjectsFactory, width int, height int, name string) *Instruction1b {
javaObject := new(Instruction1b)
 return JavaInit_NewInstruction1b(javaObject, javaObject, outer, width, height, name) }
func JavaInit_NewInstruction1b(this *Instruction1b, javaSelf any, outer *GD1GDObjectsFactory, width int, height int, name string) *Instruction1b {
        
        this.Outer = outer
            JavaInit_NewGDObject(&amp;this.GDObject, javaSelf, width, height, name, StringUtil_GetInstance().EMPTY_STRING)
            this.initFields()
        return this
    }

type Instruction1bGDObjectClassGDObjectFactory struct {
    Outer *GD1GDObjectsFactory
    GDObjectFactory
}


func NewInstruction1bGDObjectClassGDObjectFactory(outer *GD1GDObjectsFactory) *Instruction1bGDObjectClassGDObjectFactory {
javaObject := new(Instruction1bGDObjectClassGDObjectFactory)
 return JavaInit_NewInstruction1bGDObjectClassGDObjectFactory(javaObject, javaObject, outer) }
func JavaInit_NewInstruction1bGDObjectClassGDObjectFactory(this *Instruction1bGDObjectClassGDObjectFactory, javaSelf any, outer *GD1GDObjectsFactory) *Instruction1bGDObjectClassGDObjectFactory {
    
    this.Outer = outer
    JavaInit_NewGDObjectFactory(&amp;this.GDObjectFactory, javaSelf)
    return this
}
    

    func (this *Instruction1bGDObjectClassGDObjectFactory) Get(width int, height int, name string) IGDObject {
            return NewInstruction1b(this.Outer, width, height, name)
    }


var GD1GDObjectsFactory_classInit JavaClassInit
func GD1GDObjectsFactory_EnsureInitialized() {
GD1GDObjectsFactory_classInit.Ensure(func() {
GD1GDObjectsFactory_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1GDObjectsFactory_Instance_Access() *any { GD1GDObjectsFactory_EnsureInitialized(); return &amp;GD1GDObjectsFactory_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

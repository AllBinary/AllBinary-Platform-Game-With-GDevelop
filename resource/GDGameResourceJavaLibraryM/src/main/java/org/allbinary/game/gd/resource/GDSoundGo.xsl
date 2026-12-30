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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDBombLaserretro003Sound struct {
    CompositeSound
}

var GDBombLaserretro003Sound_SoundInterface ISound 


func NewGDBombLaserretro003Sound() *GDBombLaserretro003Sound {
javaObject := new(GDBombLaserretro003Sound)
 return JavaInit_NewGDBombLaserretro003Sound(javaObject, javaObject) }
func JavaInit_NewGDBombLaserretro003Sound(this *GDBombLaserretro003Sound, javaSelf any) *GDBombLaserretro003Sound {
GDBombLaserretro003Sound_EnsureInitialized()

    
        JavaInit_NewCompositeSound(&amp;this.CompositeSound, javaSelf, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDBombLaserretro003Sound_GetInstance() ISound {
GDBombLaserretro003Sound_EnsureInitialized()

        return (*GDBombLaserretro003Sound_SoundInterface_Access())
}


func (this *GDBombLaserretro003Sound) GetDuration() int {
        return 0
}


var GDBombLaserretro003Sound_classInit JavaClassInit
func GDBombLaserretro003Sound_EnsureInitialized() {
GDBombLaserretro003Sound_classInit.Ensure(func() {
GDBombLaserretro003Sound_SoundInterface = NewGDBombLaserretro003Sound()
})
}
func GDBombLaserretro003Sound_SoundInterface_Access() *ISound { GDBombLaserretro003Sound_EnsureInitialized(); return &amp;GDBombLaserretro003Sound_SoundInterface }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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

type GDLaserretro004Sound struct {
    CompositeSound
}

var GDLaserretro004Sound_SoundInterface ISound 


func NewGDLaserretro004Sound() *GDLaserretro004Sound {
javaObject := new(GDLaserretro004Sound)
 return JavaInit_NewGDLaserretro004Sound(javaObject, javaObject) }
func JavaInit_NewGDLaserretro004Sound(this *GDLaserretro004Sound, javaSelf any) *GDLaserretro004Sound {
GDLaserretro004Sound_EnsureInitialized()

    
        JavaInit_NewCompositeSound(&amp;this.CompositeSound, javaSelf, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDLaserretro004Sound_GetInstance() ISound {
GDLaserretro004Sound_EnsureInitialized()

        return (*GDLaserretro004Sound_SoundInterface_Access())
}


func (this *GDLaserretro004Sound) GetDuration() int {
        return 0
}


var GDLaserretro004Sound_classInit JavaClassInit
func GDLaserretro004Sound_EnsureInitialized() {
GDLaserretro004Sound_classInit.Ensure(func() {
GDLaserretro004Sound_SoundInterface = NewGDLaserretro004Sound()
})
}
func GDLaserretro004Sound_SoundInterface_Access() *ISound { GDLaserretro004Sound_EnsureInitialized(); return &amp;GDLaserretro004Sound_SoundInterface }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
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

type GDLowrandomSound struct {
    CompositeSound
}

var GDLowrandomSound_SoundInterface ISound 


func NewGDLowrandomSound() *GDLowrandomSound {
javaObject := new(GDLowrandomSound)
 return JavaInit_NewGDLowrandomSound(javaObject, javaObject) }
func JavaInit_NewGDLowrandomSound(this *GDLowrandomSound, javaSelf any) *GDLowrandomSound {
GDLowrandomSound_EnsureInitialized()

    
        JavaInit_NewCompositeSound(&amp;this.CompositeSound, javaSelf, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDLowrandomSound_GetInstance() ISound {
GDLowrandomSound_EnsureInitialized()

        return (*GDLowrandomSound_SoundInterface_Access())
}


func (this *GDLowrandomSound) GetDuration() int {
        return 0
}


var GDLowrandomSound_classInit JavaClassInit
func GDLowrandomSound_EnsureInitialized() {
GDLowrandomSound_classInit.Ensure(func() {
GDLowrandomSound_SoundInterface = NewGDLowrandomSound()
})
}
func GDLowrandomSound_SoundInterface_Access() *ISound { GDLowrandomSound_EnsureInitialized(); return &amp;GDLowrandomSound_SoundInterface }
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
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

type GDRetroExplosionShort07Sound struct {
    CompositeSound
}

var GDRetroExplosionShort07Sound_SoundInterface ISound 


func NewGDRetroExplosionShort07Sound() *GDRetroExplosionShort07Sound {
javaObject := new(GDRetroExplosionShort07Sound)
 return JavaInit_NewGDRetroExplosionShort07Sound(javaObject, javaObject) }
func JavaInit_NewGDRetroExplosionShort07Sound(this *GDRetroExplosionShort07Sound, javaSelf any) *GDRetroExplosionShort07Sound {
GDRetroExplosionShort07Sound_EnsureInitialized()

    
        JavaInit_NewCompositeSound(&amp;this.CompositeSound, javaSelf, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDRetroExplosionShort07Sound_GetInstance() ISound {
GDRetroExplosionShort07Sound_EnsureInitialized()

        return (*GDRetroExplosionShort07Sound_SoundInterface_Access())
}


func (this *GDRetroExplosionShort07Sound) GetDuration() int {
        return 0
}


var GDRetroExplosionShort07Sound_classInit JavaClassInit
func GDRetroExplosionShort07Sound_EnsureInitialized() {
GDRetroExplosionShort07Sound_classInit.Ensure(func() {
GDRetroExplosionShort07Sound_SoundInterface = NewGDRetroExplosionShort07Sound()
})
}
func GDRetroExplosionShort07Sound_SoundInterface_Access() *ISound { GDRetroExplosionShort07Sound_EnsureInitialized(); return &amp;GDRetroExplosionShort07Sound_SoundInterface }
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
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

type GDRetroExplosionShort08Sound struct {
    CompositeSound
}

var GDRetroExplosionShort08Sound_SoundInterface ISound 


func NewGDRetroExplosionShort08Sound() *GDRetroExplosionShort08Sound {
javaObject := new(GDRetroExplosionShort08Sound)
 return JavaInit_NewGDRetroExplosionShort08Sound(javaObject, javaObject) }
func JavaInit_NewGDRetroExplosionShort08Sound(this *GDRetroExplosionShort08Sound, javaSelf any) *GDRetroExplosionShort08Sound {
GDRetroExplosionShort08Sound_EnsureInitialized()

    
        JavaInit_NewCompositeSound(&amp;this.CompositeSound, javaSelf, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDRetroExplosionShort08Sound_GetInstance() ISound {
GDRetroExplosionShort08Sound_EnsureInitialized()

        return (*GDRetroExplosionShort08Sound_SoundInterface_Access())
}


func (this *GDRetroExplosionShort08Sound) GetDuration() int {
        return 0
}


var GDRetroExplosionShort08Sound_classInit JavaClassInit
func GDRetroExplosionShort08Sound_EnsureInitialized() {
GDRetroExplosionShort08Sound_classInit.Ensure(func() {
GDRetroExplosionShort08Sound_SoundInterface = NewGDRetroExplosionShort08Sound()
})
}
func GDRetroExplosionShort08Sound_SoundInterface_Access() *ISound { GDRetroExplosionShort08Sound_EnsureInitialized(); return &amp;GDRetroExplosionShort08Sound_SoundInterface }
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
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

type GDRetroExplosionShort10Sound struct {
    CompositeSound
}

var GDRetroExplosionShort10Sound_SoundInterface ISound 


func NewGDRetroExplosionShort10Sound() *GDRetroExplosionShort10Sound {
javaObject := new(GDRetroExplosionShort10Sound)
 return JavaInit_NewGDRetroExplosionShort10Sound(javaObject, javaObject) }
func JavaInit_NewGDRetroExplosionShort10Sound(this *GDRetroExplosionShort10Sound, javaSelf any) *GDRetroExplosionShort10Sound {
GDRetroExplosionShort10Sound_EnsureInitialized()

    
        JavaInit_NewCompositeSound(&amp;this.CompositeSound, javaSelf, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDRetroExplosionShort10Sound_GetInstance() ISound {
GDRetroExplosionShort10Sound_EnsureInitialized()

        return (*GDRetroExplosionShort10Sound_SoundInterface_Access())
}


func (this *GDRetroExplosionShort10Sound) GetDuration() int {
        return 0
}


var GDRetroExplosionShort10Sound_classInit JavaClassInit
func GDRetroExplosionShort10Sound_EnsureInitialized() {
GDRetroExplosionShort10Sound_classInit.Ensure(func() {
GDRetroExplosionShort10Sound_SoundInterface = NewGDRetroExplosionShort10Sound()
})
}
func GDRetroExplosionShort10Sound_SoundInterface_Access() *ISound { GDRetroExplosionShort10Sound_EnsureInitialized(); return &amp;GDRetroExplosionShort10Sound_SoundInterface }
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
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

type GDTwotone2Sound struct {
    CompositeSound
}

var GDTwotone2Sound_SoundInterface ISound 


func NewGDTwotone2Sound() *GDTwotone2Sound {
javaObject := new(GDTwotone2Sound)
 return JavaInit_NewGDTwotone2Sound(javaObject, javaObject) }
func JavaInit_NewGDTwotone2Sound(this *GDTwotone2Sound, javaSelf any) *GDTwotone2Sound {
GDTwotone2Sound_EnsureInitialized()

    
        JavaInit_NewCompositeSound(&amp;this.CompositeSound, javaSelf, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDTwotone2Sound_GetInstance() ISound {
GDTwotone2Sound_EnsureInitialized()

        return (*GDTwotone2Sound_SoundInterface_Access())
}


func (this *GDTwotone2Sound) GetDuration() int {
        return 0
}


var GDTwotone2Sound_classInit JavaClassInit
func GDTwotone2Sound_EnsureInitialized() {
GDTwotone2Sound_classInit.Ensure(func() {
GDTwotone2Sound_SoundInterface = NewGDTwotone2Sound()
})
}
func GDTwotone2Sound_SoundInterface_Access() *ISound { GDTwotone2Sound_EnsureInitialized(); return &amp;GDTwotone2Sound_SoundInterface }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

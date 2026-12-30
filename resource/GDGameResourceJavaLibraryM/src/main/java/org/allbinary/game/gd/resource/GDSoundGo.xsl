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

var GDBombLaserretro003Sound_SoundInterface ISound = NewGDBombLaserretro003Sound()


func NewGDBombLaserretro003Sound() *GDBombLaserretro003Sound {
    this := &amp;GDBombLaserretro003Sound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDBombLaserretro003Sound_GetInstance() ISound {
        return GDBombLaserretro003Sound_SoundInterface
}


func (this *GDBombLaserretro003Sound) GetDuration() int {
        return 0
}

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

var GDLaserretro004Sound_SoundInterface ISound = NewGDLaserretro004Sound()


func NewGDLaserretro004Sound() *GDLaserretro004Sound {
    this := &amp;GDLaserretro004Sound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDLaserretro004Sound_GetInstance() ISound {
        return GDLaserretro004Sound_SoundInterface
}


func (this *GDLaserretro004Sound) GetDuration() int {
        return 0
}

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

var GDLowrandomSound_SoundInterface ISound = NewGDLowrandomSound()


func NewGDLowrandomSound() *GDLowrandomSound {
    this := &amp;GDLowrandomSound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDLowrandomSound_GetInstance() ISound {
        return GDLowrandomSound_SoundInterface
}


func (this *GDLowrandomSound) GetDuration() int {
        return 0
}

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

var GDRetroExplosionShort07Sound_SoundInterface ISound = NewGDRetroExplosionShort07Sound()


func NewGDRetroExplosionShort07Sound() *GDRetroExplosionShort07Sound {
    this := &amp;GDRetroExplosionShort07Sound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDRetroExplosionShort07Sound_GetInstance() ISound {
        return GDRetroExplosionShort07Sound_SoundInterface
}


func (this *GDRetroExplosionShort07Sound) GetDuration() int {
        return 0
}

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

var GDRetroExplosionShort08Sound_SoundInterface ISound = NewGDRetroExplosionShort08Sound()


func NewGDRetroExplosionShort08Sound() *GDRetroExplosionShort08Sound {
    this := &amp;GDRetroExplosionShort08Sound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDRetroExplosionShort08Sound_GetInstance() ISound {
        return GDRetroExplosionShort08Sound_SoundInterface
}


func (this *GDRetroExplosionShort08Sound) GetDuration() int {
        return 0
}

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

var GDRetroExplosionShort10Sound_SoundInterface ISound = NewGDRetroExplosionShort10Sound()


func NewGDRetroExplosionShort10Sound() *GDRetroExplosionShort10Sound {
    this := &amp;GDRetroExplosionShort10Sound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDRetroExplosionShort10Sound_GetInstance() ISound {
        return GDRetroExplosionShort10Sound_SoundInterface
}


func (this *GDRetroExplosionShort10Sound) GetDuration() int {
        return 0
}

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

var GDTwotone2Sound_SoundInterface ISound = NewGDTwotone2Sound()


func NewGDTwotone2Sound() *GDTwotone2Sound {
    this := &amp;GDTwotone2Sound{}
        this.CompositeSound = *NewCompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    return this
}


func GDTwotone2Sound_GetInstance() ISound {
        return GDTwotone2Sound_SoundInterface
}


func (this *GDTwotone2Sound) GetDuration() int {
        return 0
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

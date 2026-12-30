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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameCommandFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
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

type GDGameCommandFactory struct {
    PHASE1_GD_LAYOUT ICommand
    TITLE_GD_LAYOUT ICommand
}

var GDGameCommandFactory_Instance *GDGameCommandFactory 

func (this *GDGameCommandFactory) initFields() {
    this.PHASE1_GD_LAYOUT = NewCommand("Phase1", StringUtil_GetInstance().EMPTY_STRING, Command_SCREEN, 1)
    this.TITLE_GD_LAYOUT = NewCommand("Title", StringUtil_GetInstance().EMPTY_STRING, Command_SCREEN, 1)
}

func NewGDGameCommandFactory() *GDGameCommandFactory {
javaObject := new(GDGameCommandFactory)
 return JavaInit_NewGDGameCommandFactory(javaObject, javaObject) }
func JavaInit_NewGDGameCommandFactory(this *GDGameCommandFactory, javaSelf any) *GDGameCommandFactory {
GDGameCommandFactory_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDGameCommandFactory_GetInstance() *GDGameCommandFactory {
GDGameCommandFactory_EnsureInitialized()

        return (*GDGameCommandFactory_Instance_Access())
}


var GDGameCommandFactory_classInit JavaClassInit
func GDGameCommandFactory_EnsureInitialized() {
GDGameCommandFactory_classInit.Ensure(func() {
GDGameCommandFactory_Instance = NewGDGameCommandFactory()
})
}
func GDGameCommandFactory_Instance_Access() **GDGameCommandFactory { GDGameCommandFactory_EnsureInitialized(); return &amp;GDGameCommandFactory_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>

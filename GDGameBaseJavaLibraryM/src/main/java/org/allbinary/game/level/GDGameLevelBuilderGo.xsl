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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDGamePhase1LevelBuilder struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    CommonSeps *CommonSeps
    COLORS []*BasicColor
    GdResources *GDResources
    LayerManager IAllBinaryGameLayerManager
    GeneratedWidth int
    GeneratedHeight int
}

// Implements LayerInterfaceVisitor


func (this *GDGamePhase1LevelBuilder) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.CommonSeps = CommonSeps_GetInstance()
    this.COLORS = []*BasicColor{BasicColorFactory_GetInstance().RED, BasicColorFactory_GetInstance().GREEN}
    this.GdResources = GDResources_GetInstance()
    
    
    
}


func NewGDGamePhase1LevelBuilder(layerManager IAllBinaryGameLayerManager) *GDGamePhase1LevelBuilder {
layerManager = JavaDesktopDynamic(layerManager)

javaObject := new(GDGamePhase1LevelBuilder)
 return JavaInit_NewGDGamePhase1LevelBuilder(javaObject, javaObject, layerManager) }
func JavaInit_NewGDGamePhase1LevelBuilder(this *GDGamePhase1LevelBuilder, javaSelf any, layerManager IAllBinaryGameLayerManager) *GDGamePhase1LevelBuilder {
layerManager = JavaDesktopDynamic(layerManager)

    
    this.initFields()
        this.LayerManager = layerManager
    return this
}


// throws Exception
func (this *GDGamePhase1LevelBuilder) Init() {
        var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
        var layerInterfaceFactory *LayerInterfaceFactory = LayerInterfaceFactory_GetInstance(); _ = layerInterfaceFactory
        layerInterfaceFactory.Init()
        TempMovementBehaviorFactory_GetInstance().MovementBehavior = TempNoMapMovementBehavior_GetInstance()
        var artificialIntelligenceInterfaceFactoryInterfaceFactory *ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory_GetInstance(); _ = artificialIntelligenceInterfaceFactoryInterfaceFactory
        artificialIntelligenceInterfaceFactoryInterfaceFactory.Clear()
}


// throws Exception
func (this *GDGamePhase1LevelBuilder) Build() {
        this.Init()
}


// throws Exception
func (this *GDGamePhase1LevelBuilder) Visit(layerInterface IAllBinaryLayer) {
layerInterface = JavaDesktopDynamic(layerInterface)

        layerInterface.SetVisible(true)
        this.LayerManager.Append(layerInterface)
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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

type GDGameTitleLevelBuilder struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    CommonSeps *CommonSeps
    COLORS []*BasicColor
    GdResources *GDResources
    LayerManager IAllBinaryGameLayerManager
    GeneratedWidth int
    GeneratedHeight int
}

// Implements LayerInterfaceVisitor


func (this *GDGameTitleLevelBuilder) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.CommonSeps = CommonSeps_GetInstance()
    this.COLORS = []*BasicColor{BasicColorFactory_GetInstance().RED, BasicColorFactory_GetInstance().GREEN}
    this.GdResources = GDResources_GetInstance()
    
    
    
}


func NewGDGameTitleLevelBuilder(layerManager IAllBinaryGameLayerManager) *GDGameTitleLevelBuilder {
layerManager = JavaDesktopDynamic(layerManager)

javaObject := new(GDGameTitleLevelBuilder)
 return JavaInit_NewGDGameTitleLevelBuilder(javaObject, javaObject, layerManager) }
func JavaInit_NewGDGameTitleLevelBuilder(this *GDGameTitleLevelBuilder, javaSelf any, layerManager IAllBinaryGameLayerManager) *GDGameTitleLevelBuilder {
layerManager = JavaDesktopDynamic(layerManager)

    
    this.initFields()
        this.LayerManager = layerManager
    return this
}


// throws Exception
func (this *GDGameTitleLevelBuilder) Init() {
        var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
        var layerInterfaceFactory *LayerInterfaceFactory = LayerInterfaceFactory_GetInstance(); _ = layerInterfaceFactory
        layerInterfaceFactory.Init()
        TempMovementBehaviorFactory_GetInstance().MovementBehavior = TempNoMapMovementBehavior_GetInstance()
        var artificialIntelligenceInterfaceFactoryInterfaceFactory *ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory_GetInstance(); _ = artificialIntelligenceInterfaceFactoryInterfaceFactory
        artificialIntelligenceInterfaceFactoryInterfaceFactory.Clear()
}


// throws Exception
func (this *GDGameTitleLevelBuilder) Build() {
        this.Init()
}


// throws Exception
func (this *GDGameTitleLevelBuilder) Visit(layerInterface IAllBinaryLayer) {
layerInterface = JavaDesktopDynamic(layerInterface)

        layerInterface.SetVisible(true)
        this.LayerManager.Append(layerInterface)
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

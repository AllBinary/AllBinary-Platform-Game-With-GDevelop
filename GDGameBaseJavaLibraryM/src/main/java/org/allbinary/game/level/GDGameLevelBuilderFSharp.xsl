<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">FSharp desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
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
 *)

[&lt;AllowNullLiteral&gt;]
type GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder =
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable commonSeps : CommonSeps
    [&lt;DefaultValue(false)&gt;] val mutable COLORS : BasicColor[]
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable layerManager : AllBinaryGameLayerManager
    [&lt;DefaultValue(false)&gt;] val mutable generatedWidth : int
    [&lt;DefaultValue(false)&gt;] val mutable generatedHeight : int
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.jclinitDone then
            GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.jclinitDone &lt;- true
            GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        this.commonSeps &lt;- CommonSeps.getInstance()
        this.COLORS &lt;- ([| BasicColorFactory.getInstance().RED; BasicColorFactory.getInstance().GREEN |] : BasicColor[])
        this.gdResources &lt;- GDResources.getInstance()
        ()
    
    new (layerManager: AllBinaryGameLayerManager) as this =
        {  }
        then
            this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder()
            this.jctor1(layerManager)
    member this.jctor1(layerManager: AllBinaryGameLayerManager) : unit =
        this.layerManager &lt;- layerManager
        ()
    
    abstract init : unit -&gt; unit
    default this.init() : unit =
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text>
        let mutable scaleTouchButtons : float32 = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0f</xsl:text></xsl:if>
<xsl:text>
        let mutable layerInterfaceFactory : LayerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory.init()
        TempMovementBehaviorFactory.getInstance().movementBehavior &lt;- TempNoMapMovementBehavior.getInstance()
        let mutable artificialIntelligenceInterfaceFactoryInterfaceFactory : ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear()
        ()
    
    abstract build : unit -&gt; unit
    default this.build() : unit =
        this.init()
        ()
    
    abstract visit : layerInterface: AllBinaryLayer -&gt; unit
    default this.visit(layerInterface: AllBinaryLayer) : unit =
        layerInterface.setVisible(true)
        ignore (this.layerManager.append(layerInterface))
        ()
    interface LayerInterfaceVisitor with
        member this.visit(jp0: AllBinaryLayer) : unit = this.visit(jp0)


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>

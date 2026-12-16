<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Julia desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.midlet
# java-import org.allbinary.game.GDGameMIDlet
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.graphics.displayable.command.MyCommandsFactory
# java-import org.allbinary.util.ABHashtable
# java-interfaces GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable Runnable

mutable struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable &lt;: JObject
    logUtil::Any
    commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable::Any
    demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable::Any
    hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable::Any
    startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable::Any
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = AllBinary.getInstance(CommonStrings)
    
    
    
    nothing
end


function initGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable, demoGameMidlet::jOverloadType(:DemoGameMidlet), hashtable::jOverloadType(:ABHashtable))
        initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable(this)
        this.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = (demoGameMidlet)
        this.hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = hashtable
        this.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = AllBinary.newDemoGameMidletEvent(this, AllBinary.getInstance(DemoGameMidletStateFactory).START_GAME)
        nothing
end

function newGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable(demoGameMidlet::jOverloadType(:DemoGameMidlet), hashtable::jOverloadType(:ABHashtable))
    initializeJavaClass(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
    this = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable()
    initGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable(this, demoGameMidlet, hashtable)
    this
end


function run(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
        try
            AllBinary.putF(this.logUtil, this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.START_RUNNABLE, this, this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN)
            AllBinary.commandAction(this.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable, AllBinary.getInstance(MyCommandsFactory).SET_DISPLAYABLE, AllBinary.getInstance(ProgressCanvasFactory))
            AllBinary.stopGameCanvasRunnableInterface(this.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
            AllBinary.setGameCanvasRunnableInterface(this.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable, AllBinary.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface(this.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable))
            AllBinary.setLoadStateHashtable(AllBinary.getGameCanvasRunnableInterface(this.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable), this.hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
            AllBinary.startGameCanvasRunnableInterface(this.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
            AllBinary.fireEvent(AllBinary.getInstance(DemoGameMidletEventHandler), this.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
            AllBinary.putF(this.logUtil, this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.END_RUNNABLE, this, this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.EXCEPTION, this, this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN, e)
        end
        nothing
end

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">AngelScript desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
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
// package org.allbinary.game.midlet

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable : JObjectBase, Runnable
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable;
    GDGameMIDlet@ demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable;
    ABHashtable@ hashtable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable;
    DemoGameMidletEvent@ startGameMidletEvent_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable;

    // Java field initializers run after the super constructor
    void jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = CommonStrings::getInstance();
    
    
    
    }
    

    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable@ jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable(DemoGameMidlet@ demoGameMidlet, ABHashtable@ hashtable)
    {
        this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable();
        @this.demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = cast&lt;GDGameMIDlet&gt;(demoGameMidlet);
        @this.hashtable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = hashtable;
        @this.startGameMidletEvent_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = DemoGameMidletEvent().jinit_DemoGameMidletEvent(this, DemoGameMidletStateFactory::getInstance().START_GAME);
        return this;
    }
    

    void run()
    {
        try {
            this.logUtil.putF(this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.START_RUNNABLE, this, this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN);
            this.demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.commandAction(MyCommandsFactory::getInstance().SET_DISPLAYABLE, ProgressCanvasFactory::getInstance());
            this.demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.stopGameCanvasRunnableInterface();
            this.demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.setGameCanvasRunnableInterface(this.demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface());
            this.demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.getGameCanvasRunnableInterface().setLoadStateHashtable(this.hashtable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable);
            this.demoGameMidlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.startGameCanvasRunnableInterface();
            DemoGameMidletEventHandler::getInstance().fireEvent(this.startGameMidletEvent_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable);
            this.logUtil.putF(this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.END_RUNNABLE, this, this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast&lt;Exception&gt;(jex0) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex0);
            this.logUtil.put(this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.EXCEPTION, this, this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN, e);
            }
            else { jthrow(jex0); }
        }
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>

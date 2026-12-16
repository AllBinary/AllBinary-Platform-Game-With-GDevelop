<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">D desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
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
module org_allbinary_game_midlet_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable;

import jall;
static import org_allbinary_game_GDGameMIDlet;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_midlet_DemoGameMidletEvent;
static import org_allbinary_game_midlet_DemoGameMidletStateFactory;
static import org_allbinary_game_midlet_DemoGameMidlet;
static import org_allbinary_game_midlet_DemoGameMidletEventHandler;

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable : JObjectBase, Runnable
{
    alias GDGameMIDlet = org_allbinary_game_GDGameMIDlet.GDGameMIDlet;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias DemoGameMidletEvent = org_allbinary_game_midlet_DemoGameMidletEvent.DemoGameMidletEvent;
    alias DemoGameMidletStateFactory = org_allbinary_game_midlet_DemoGameMidletStateFactory.DemoGameMidletStateFactory;
    alias DemoGameMidlet = org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet;
    alias DemoGameMidletEventHandler = org_allbinary_game_midlet_DemoGameMidletEventHandler.DemoGameMidletEventHandler;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private GDGameMIDlet demoGameMidlet;
    private ABHashtable hashtable;
    private DemoGameMidletEvent startGameMidletEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(DemoGameMidlet demoGameMidlet, ABHashtable hashtable)
    {
        this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable();
        this.demoGameMidlet = jcast!(GDGameMIDlet)(demoGameMidlet);
        this.hashtable = hashtable;
        this.startGameMidletEvent = new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().START_GAME);
    }
    

    void run()
    {
        try {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance());
            this.demoGameMidlet.stopGameCanvasRunnableInterface();
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface());
            this.demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(this.hashtable);
            this.demoGameMidlet.startGameCanvasRunnableInterface();
            DemoGameMidletEventHandler.getInstance().fireEvent(this.startGameMidletEvent);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>

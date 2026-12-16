<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Scala desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.midlet

import _root_.org.allbinary.game.GDGameMIDlet
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import _root_.org.allbinary.graphics.displayable.command.MyCommandsFactory
import _root_.org.allbinary.util.ABHashtable

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable(param_demoGameMidlet : DemoGameMidlet, param_hashtable : ABHashtable[Object, Object]) extends Runnable {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val commonStrings : CommonStrings = CommonStrings.getInstance()

    private var demoGameMidlet : GDGameMIDlet = scala.compiletime.uninitialized

    private var hashtable : ABHashtable[Object, Object] = scala.compiletime.uninitialized

    private var startGameMidletEvent : DemoGameMidletEvent = scala.compiletime.uninitialized

    //Constructor
    {
        val demoGameMidlet : DemoGameMidlet = param_demoGameMidlet
        val hashtable : ABHashtable[Object, Object] = param_hashtable
        this.demoGameMidlet = demoGameMidlet.asInstanceOf[GDGameMIDlet]
        this.hashtable = hashtable
        this.startGameMidletEvent = new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().START_GAME)
    }

    override def run() : Unit = {
        try {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN)
            this.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            //ProgressCanvasFactory.getInstance().waitUntilDisplayed();
            this.demoGameMidlet.stopGameCanvasRunnableInterface()
            // mediaInit();
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface())
            this.demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(this.hashtable)
            // this.getGameCanvasRunnableInterface());
            this.demoGameMidlet.startGameCanvasRunnableInterface()
            DemoGameMidletEventHandler.getInstance().fireEvent(this.startGameMidletEvent)
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN)
        } catch {
            case e : Exception =&gt; {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)
            }
        }
    }

}

object GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable {
}


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>

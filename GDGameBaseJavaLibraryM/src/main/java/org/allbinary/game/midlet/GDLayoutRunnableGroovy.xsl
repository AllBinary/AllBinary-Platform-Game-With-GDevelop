<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.midlet;

import org.allbinary.game.GDGameMIDlet;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.util.ABHashtable;

@groovy.transform.CompileStatic
public class GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnable implements Runnable {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final GDGameMIDlet demoGameMidlet;

    private final ABHashtable&lt;Object, Object&gt; hashtable;

    private final DemoGameMidletEvent startGameMidletEvent;

    public GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnable(DemoGameMidlet demoGameMidlet, ABHashtable&lt;Object, Object&gt; hashtable) {
        this.@demoGameMidlet = ((GDGameMIDlet) demoGameMidlet);
        this.@hashtable = hashtable;
        this.@startGameMidletEvent = new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().@START_GAME);
    }

    @Override
    public void run() {
        try {
            this.logUtil.putF(this.commonStrings.@START_RUNNABLE, this, this.commonStrings.@RUN);
            this.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().@SET_DISPLAYABLE, ProgressCanvasFactory.getInstance());
            //ProgressCanvasFactory.getInstance().waitUntilDisplayed();
            this.demoGameMidlet.stopGameCanvasRunnableInterface();
            // mediaInit();
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createGDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnableInterface());
            this.demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(this.hashtable);
            // this.getGameCanvasRunnableInterface());
            this.demoGameMidlet.startGameCanvasRunnableInterface();
            DemoGameMidletEventHandler.getInstance().fireEvent(this.startGameMidletEvent);
            this.logUtil.putF(this.commonStrings.@END_RUNNABLE, this, this.commonStrings.@RUN);
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@RUN, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.midlet;

import org.allbinary.game.GDGameMIDlet;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.util.ABHashtable;

@groovy.transform.CompileStatic
public class GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnable implements Runnable {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final GDGameMIDlet demoGameMidlet;

    private final ABHashtable&lt;Object, Object&gt; hashtable;

    private final DemoGameMidletEvent startGameMidletEvent;

    public GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnable(DemoGameMidlet demoGameMidlet, ABHashtable&lt;Object, Object&gt; hashtable) {
        this.@demoGameMidlet = ((GDGameMIDlet) demoGameMidlet);
        this.@hashtable = hashtable;
        this.@startGameMidletEvent = new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().@START_GAME);
    }

    @Override
    public void run() {
        try {
            this.logUtil.putF(this.commonStrings.@START_RUNNABLE, this, this.commonStrings.@RUN);
            this.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().@SET_DISPLAYABLE, ProgressCanvasFactory.getInstance());
            //ProgressCanvasFactory.getInstance().waitUntilDisplayed();
            this.demoGameMidlet.stopGameCanvasRunnableInterface();
            // mediaInit();
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createGDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnableInterface());
            this.demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(this.hashtable);
            // this.getGameCanvasRunnableInterface());
            this.demoGameMidlet.startGameCanvasRunnableInterface();
            DemoGameMidletEventHandler.getInstance().fireEvent(this.startGameMidletEvent);
            this.logUtil.putF(this.commonStrings.@END_RUNNABLE, this, this.commonStrings.@RUN);
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@RUN, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>

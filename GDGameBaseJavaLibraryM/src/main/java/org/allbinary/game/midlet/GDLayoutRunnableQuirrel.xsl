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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
// package org.allbinary.game.midlet

::GDGamePhase1CanvasRunnable &lt;- class(::JObject) {
    static jclassname = "GDGamePhase1CanvasRunnable";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " Runnable ";
    logUtil = null;
    commonStrings = null;
    demoGameMidlet = null;
    hashtable = null;
    startGameMidletEvent = null;

    function initFields_GDGamePhase1CanvasRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_GDGamePhase1CanvasRunnable_2(demoGameMidlet, hashtable) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGamePhase1CanvasRunnable();
        this.demoGameMidlet = demoGameMidlet;
        this.hashtable = hashtable;
        this.startGameMidletEvent = ::DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, ::DemoGameMidletStateFactory.getInstance_0().START_GAME);
        return this;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.demoGameMidlet.commandAction_2(::MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, ::ProgressCanvasFactory.getInstance_0());
            this.demoGameMidlet.stopGameCanvasRunnableInterface_0();
            this.demoGameMidlet.setGameCanvasRunnableInterface_1(this.demoGameMidlet.createGDGamePhase1CanvasRunnableInterface_0());
            this.demoGameMidlet.getGameCanvasRunnableInterface_0().setLoadStateHashtable_1(this.hashtable);
            this.demoGameMidlet.startGameCanvasRunnableInterface_0();
            ::DemoGameMidletEventHandler.getInstance_0().fireEvent_1(this.startGameMidletEvent);
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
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
// package org.allbinary.game.midlet

::GDGameTitleCanvasRunnable &lt;- class(::JObject) {
    static jclassname = "GDGameTitleCanvasRunnable";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " Runnable ";
    logUtil = null;
    commonStrings = null;
    demoGameMidlet = null;
    hashtable = null;
    startGameMidletEvent = null;

    function initFields_GDGameTitleCanvasRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_GDGameTitleCanvasRunnable_2(demoGameMidlet, hashtable) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameTitleCanvasRunnable();
        this.demoGameMidlet = demoGameMidlet;
        this.hashtable = hashtable;
        this.startGameMidletEvent = ::DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, ::DemoGameMidletStateFactory.getInstance_0().START_GAME);
        return this;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.demoGameMidlet.commandAction_2(::MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, ::ProgressCanvasFactory.getInstance_0());
            this.demoGameMidlet.stopGameCanvasRunnableInterface_0();
            this.demoGameMidlet.setGameCanvasRunnableInterface_1(this.demoGameMidlet.createGDGameTitleCanvasRunnableInterface_0());
            this.demoGameMidlet.getGameCanvasRunnableInterface_0().setLoadStateHashtable_1(this.hashtable);
            this.demoGameMidlet.startGameCanvasRunnableInterface_0();
            ::DemoGameMidletEventHandler.getInstance_0().fireEvent_1(this.startGameMidletEvent);
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>

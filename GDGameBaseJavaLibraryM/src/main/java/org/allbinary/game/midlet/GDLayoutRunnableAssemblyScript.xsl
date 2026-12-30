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
// import org.allbinary.game.GDGameMIDlet
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.util.ABHashtable

@global export class GDGamePhase1CanvasRunnable extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.midlet.GDGamePhase1CanvasRunnable";
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    demoGameMidlet: GDGameMIDlet | null = null;
    hashtable: ABHashtable | null = null;
    startGameMidletEvent: DemoGameMidletEvent | null = null;

    jfields_GDGamePhase1CanvasRunnable(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    
    
    
    }
    

    jinit_GDGamePhase1CanvasRunnable_2(demoGameMidlet: DemoGameMidlet | null, hashtable: ABHashtable | null): GDGamePhase1CanvasRunnable {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGamePhase1CanvasRunnable();
        this.demoGameMidlet = changetype&lt;GDGameMIDlet | null&gt;(demoGameMidlet);
        this.hashtable = hashtable;
        { const jt = new DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, jnp(DemoGameMidletStateFactory.getInstance()).START_GAME); if (JThrowable.pending !== null) return this; this.startGameMidletEvent = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    run(): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START_RUNNABLE, this, jnn(this.commonStrings).RUN); if (JThrowable.pending !== null) break;
            { const jarg1 = jnn(MyCommandsFactory.getInstance()).SET_DISPLAYABLE; const jarg2 = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break; jnn(this.demoGameMidlet).commandAction(jarg1, jarg2); } if (JThrowable.pending !== null) break;
            jnn(this.demoGameMidlet).stopGameCanvasRunnableInterface(); if (JThrowable.pending !== null) break;
            { const jarg1 = jnn(this.demoGameMidlet).createGDGamePhase1CanvasRunnableInterface_0(); if (JThrowable.pending !== null) break; jnn(this.demoGameMidlet).setGameCanvasRunnableInterface(jarg1); } if (JThrowable.pending !== null) break;
            jnn(jnn(this.demoGameMidlet).getGameCanvasRunnableInterface()).setLoadStateHashtable(this.hashtable); if (JThrowable.pending !== null) break;
            jnn(this.demoGameMidlet).startGameCanvasRunnableInterface(); if (JThrowable.pending !== null) break;
            jnn(DemoGameMidletEventHandler.getInstance()).fireEvent(this.startGameMidletEvent); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END_RUNNABLE, this, jnn(this.commonStrings).RUN); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.RUN, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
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
// import org.allbinary.game.GDGameMIDlet
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.util.ABHashtable

@global export class GDGameTitleCanvasRunnable extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.midlet.GDGameTitleCanvasRunnable";
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    demoGameMidlet: GDGameMIDlet | null = null;
    hashtable: ABHashtable | null = null;
    startGameMidletEvent: DemoGameMidletEvent | null = null;

    jfields_GDGameTitleCanvasRunnable(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    
    
    
    }
    

    jinit_GDGameTitleCanvasRunnable_2(demoGameMidlet: DemoGameMidlet | null, hashtable: ABHashtable | null): GDGameTitleCanvasRunnable {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGameTitleCanvasRunnable();
        this.demoGameMidlet = changetype&lt;GDGameMIDlet | null&gt;(demoGameMidlet);
        this.hashtable = hashtable;
        { const jt = new DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, jnp(DemoGameMidletStateFactory.getInstance()).START_GAME); if (JThrowable.pending !== null) return this; this.startGameMidletEvent = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    run(): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START_RUNNABLE, this, jnn(this.commonStrings).RUN); if (JThrowable.pending !== null) break;
            { const jarg1 = jnn(MyCommandsFactory.getInstance()).SET_DISPLAYABLE; const jarg2 = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break; jnn(this.demoGameMidlet).commandAction(jarg1, jarg2); } if (JThrowable.pending !== null) break;
            jnn(this.demoGameMidlet).stopGameCanvasRunnableInterface(); if (JThrowable.pending !== null) break;
            { const jarg1 = jnn(this.demoGameMidlet).createGDGameTitleCanvasRunnableInterface_0(); if (JThrowable.pending !== null) break; jnn(this.demoGameMidlet).setGameCanvasRunnableInterface(jarg1); } if (JThrowable.pending !== null) break;
            jnn(jnn(this.demoGameMidlet).getGameCanvasRunnableInterface()).setLoadStateHashtable(this.hashtable); if (JThrowable.pending !== null) break;
            jnn(this.demoGameMidlet).startGameCanvasRunnableInterface(); if (JThrowable.pending !== null) break;
            jnn(DemoGameMidletEventHandler.getInstance()).fireEvent(this.startGameMidletEvent); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END_RUNNABLE, this, jnn(this.commonStrings).RUN); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.RUN, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

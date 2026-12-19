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
type GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable =
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable demoGameMidlet : GDGameMIDlet
    [&lt;DefaultValue(false)&gt;] val mutable hashtable : ABHashtable
    [&lt;DefaultValue(false)&gt;] val mutable startGameMidletEvent : DemoGameMidletEvent
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.jclinitDone then
            GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.jclinitDone &lt;- true
            GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        ()
    
    new (demoGameMidlet: DemoGameMidlet, hashtable: ABHashtable) as this =
        {  }
        then
            this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable()
            this.jctor1(demoGameMidlet, hashtable)
    member this.jctor1(demoGameMidlet: DemoGameMidlet, hashtable: ABHashtable) : unit =
        this.demoGameMidlet &lt;- (box (demoGameMidlet) :?&gt; GDGameMIDlet)
        this.hashtable &lt;- hashtable
        this.startGameMidletEvent &lt;- (new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().START_GAME))
        ()
    
    abstract run : unit -&gt; unit
    default this.run() : unit =
        try
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN)
            this.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            this.demoGameMidlet.stopGameCanvasRunnableInterface()
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface())
            this.demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(this.hashtable)
            this.demoGameMidlet.startGameCanvasRunnableInterface()
            DemoGameMidletEventHandler.getInstance().fireEvent(this.startGameMidletEvent)
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)
            | _ -&gt; reraise ()
    interface Runnable with
        member this.run() : unit = this.run()


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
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

[&lt;JavaTypeName("org.allbinary.game.GDGameMIDlet")&gt;]
[&lt;AllowNullLiteral&gt;]
type GDGameMIDlet =
    inherit SpecialDemoGameMidlet
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameMIDlet.jclinitDone then
            GDGameMIDlet.jclinitDone &lt;- true
            GDGameMIDlet.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameMIDlet() : unit =
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        ()
    
    new (clientInformationFactory: ClientInformationFactory) as this =
        { inherit SpecialDemoGameMidlet(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, (new LicensedDemoSetupFactory()), (new LicenseCheckRunnableFactory())) }
        then JR.javaConstructor(this, typeof&lt;GDGameMIDlet&gt;, fun () -&gt;
            this.jfields_GDGameMIDlet()
            this.jctor1(clientInformationFactory)
            ())
    member this.jctor1(clientInformationFactory: ClientInformationFactory) : unit =
        ()
        let mutable SIZE : int = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text>
        let mutable groupNames : string[] = (Array.zeroCreate&lt;string&gt; (SIZE))
        let mutable GROUP_ : string = "Group "
        let mutable stringBuilder : StringMaker = (new StringMaker())
        let mutable index : int = 0
        while index &lt; SIZE do
            ignore (stringBuilder.delete(0, stringBuilder.length()))
            groupNames.[index] &lt;- stringBuilder.append(GROUP_).appendint(index).ToString()
            index &lt;- index + 1
        GroupFactory.getInstance().init(int16 (SIZE), groupNames)
        GroupLayerManagerListener.getInstance().init(SIZE)
        let mutable openGLESImageExclusionUtil : OpenGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
</xsl:text>
<xsl:for-each select="properties/custom[custom_scale]"><xsl:text>        ignore (openGLESImageExclusionUtil.list.add("</xsl:text><xsl:value-of select="name"/><xsl:text>"))
</xsl:text></xsl:for-each>
<xsl:text>        ()
        ()
    
    override this.getHelpPaintable() : HelpPaintable =
        GDGameInputMappingHelpPaintable.getInstance()
    
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text></xsl:text>
<xsl:if test="position() = 1"><xsl:text>    override this.createDemoGameCanvasRunnableInterface() : GameCanvasRunnableInterface =
        this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
    
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>    override this.createGameCanvasRunnable(allBinaryGameLayerManager: AllBinaryGameLayerManager) : GameCanvasRunnableInterface =
        this.createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager)
    
</xsl:text></xsl:if>
<xsl:text>    abstract createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface : unit -&gt; GameCanvasRunnableInterface
    default this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface() : GameCanvasRunnableInterface =
        (new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, this.createGameLayerManager()))
    
    abstract createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface : allBinaryGameLayerManager: AllBinaryGameLayerManager -&gt; GameCanvasRunnableInterface
    default this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager: AllBinaryGameLayerManager) : GameCanvasRunnableInterface =
        (new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, allBinaryGameLayerManager))
    
    abstract setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface : unit -&gt; unit
    default this.setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface() : unit =
        this.logUtil.putF(this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas")
        ProgressCanvasFactory.getInstance().start()
        let mutable hashtable : ABHashtable = this.getStartStateHashtable()
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE)
        PrimaryThreadPool.getInstance().runTask((new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable(this, hashtable)))
        ()
    
</xsl:text>
</xsl:for-each>
<xsl:text>    override this.createHighScoresCanvas() : HighScoresCanvas =
        let mutable layerManager : AllBinaryGameLayerManager = this.createGameLayerManager()
        (new HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), (new HighScoresPaintable()), NoHighScoresFactory.getInstance(), (new HighScoresCanvasNoInputProcessorFactory())))
    
    override this.getHighestLevel() : int =
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel")
        LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6)
    
    override this.createGameLayerManager() : AllBinaryGameLayerManager =
        let mutable gameInfo : GameInfo = (new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), </xsl:text><xsl:choose><xsl:when test="//variables[name = 'level']">GDGameGlobals.getInstance().level</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>))
        let mutable basicColorFactory : BasicColorFactory = BasicColorFactory.getInstance()
        let mutable backgroundBasicColor : BasicColor = basicColorFactory.BLACK
        let mutable foregroundBasicColor : BasicColor = basicColorFactory.WHITE
        (new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo))
    
    override this.mediaShutdown() : unit =
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance())
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance())
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
        ()
    
    override this.setDisplay(newDisplay: Displayable) : unit =
        this.gameGlobalsFactory.newDisplaybleTime &lt;- JSystem.currentTimeMillis()
        base.setDisplay(newDisplay)
        ()
    
    override this.startGameCanvasRunnableInterface() : unit =
        this.gameGlobalsFactory.newCanvas &lt;- true
        base.startGameCanvasRunnableInterface()
        ()
    
    override this.commandAction(command: Command, displayable2: Displayable) : unit =
        try
            let mutable gdGameCommandFactory : GDGameCommandFactory = GDGameCommandFactory.getInstance()
            let mutable displayable : Displayable = this.getCurrentDisplayable()
            if (box (displayable) :? RunnableCanvas) then
                let mutable runnableCanvas : RunnableCanvas = (box (displayable) :?&gt; RunnableCanvas)
                runnableCanvas.end2()
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>            </xsl:text>
<xsl:if test="position() &gt; 1"><xsl:text>el</xsl:text></xsl:if>
<xsl:text>if JR.equals(command, gdGameCommandFactory.</xsl:text><xsl:value-of select="$commandName"/><xsl:text>_GD_LAYOUT) then
                if this.gameStartTimeHelper.isTimeTNT() then
                    this.setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
                else
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION)
</xsl:text>
</xsl:for-each>
<xsl:text>            else
                base.commandAction(command, displayable2)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e)
                if not (JR.same(command, GameCommandsFactory.getInstance().EXIT_COMMAND)) then
                    this.exitProgress(false)
            | _ -&gt; reraise ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>

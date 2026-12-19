<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game
class_name GDGameMIDlet
extends SpecialDemoGameMidlet

const jinterfaces_GDGameMIDlet = " "
const jclassname_GDGameMIDlet = "org.allbinary.game.GDGameMIDlet"
var gameTickTimeDelayHelper_pGDGameMIDlet = null
var gameGlobalsFactory_pGDGameMIDlet = null

func jfields_GDGameMIDlet():
    self.gameTickTimeDelayHelper_pGDGameMIDlet = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameGlobalsFactory_pGDGameMIDlet = GameGlobalsFactory.getInstance_0()
    return self

func jinit_GDGameMIDlet_1(clientInformationFactory):
    super.jinit_SpecialDemoGameMidlet_4(clientInformationFactory, LicenseLoadingTypeFactory.getIntance_0().OTHER, LicensedDemoSetupFactory.new().jinit_LicensedDemoSetupFactory_0(), LicenseCheckRunnableFactory.new().jinit_LicenseCheckRunnableFactory_0())
    self.jfields_GDGameMIDlet()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var SIZE = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text>
    var groupNames = J.jnewarray(SIZE, null)
    var GROUP_ = "Group "
    var stringBuilder = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index &lt; SIZE):
            stringBuilder.delete_2(0, stringBuilder.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            groupNames[index] = J.d_toString_0(stringBuilder.append_1(GROUP_).appendint_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GroupFactory.getInstance_0().init_2(J.jshort(SIZE), groupNames)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GroupLayerManagerListener.getInstance_0().init_1(SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getHelpPaintable_0():
    return GDGameInputMappingHelpPaintable.getInstance_0()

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
<xsl:if test="position() = 1"><xsl:text>func createDemoGameCanvasRunnableInterface_0():
    return createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface_0()

</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>func createGameCanvasRunnable_1(allBinaryGameLayerManager):
    return createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface_1(allBinaryGameLayerManager)

</xsl:text></xsl:if>
<xsl:text>func createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface_0():
    return GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas.new().jinit_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas_3(self.abeClientInformation, self, createGameLayerManager_0())

func createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface_1(allBinaryGameLayerManager):
    return GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas.new().jinit_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas_3(self.abeClientInformation, self, allBinaryGameLayerManager)

func setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas")
    if JThrowable.any_pending and JThrowable.pending != null: return
    ProgressCanvasFactory.getInstance_0().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var hashtable = getStartStateHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setStartStateHashtable_1(StdUtil.getInstance_0().NULL_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    PrimaryThreadPool.getInstance_0().runTask_1(GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable.new().jinit_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable_2(self, hashtable))
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text>
</xsl:for-each>
<xsl:text>func createHighScoresCanvas_0():
    var layerManager = createGameLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return HighScoresCanvas.new().jinit_HighScoresCanvas_6(self, layerManager, layerManager.getGameInfo_0(), HighScoresPaintable.new().jinit_HighScoresPaintable_0(), NoHighScoresFactory.getInstance_0(), HighScoresCanvasNoInputProcessorFactory.new().jinit_HighScoresCanvasNoInputProcessorFactory_0())

func getHighestLevel_0():
    PreLogUtil.put_3("******************Demo Level Limited To: 6", self, "getMaxLevel")
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return LicenseLevelUtil.getInstance_0().getMaxLevel_2(GDGameLayerManager.jget_MAX_LEVEL(), 6)

func createGameLayerManager_0():
    var gameInfo = GameInfo.new().jinit_GameInfo_5(GameTypeFactory.getInstance_0().SINGLE_PLAYER, GameMode.jget_SERVER(), PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, getHighestLevel_0(), 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var backgroundBasicColor = basicColorFactory.BLACK
    var foregroundBasicColor = basicColorFactory.WHITE
    return GDGameLayerManager.new().jinit_GDGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo)

func mediaShutdown_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
    if JThrowable.any_pending and JThrowable.pending != null: return
    AllBinaryMediaManagerShutdown.shutdown_1(EarlySoundsFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    AllBinaryMediaManagerShutdown.shutdown_1(GDGameSoundsFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(self.commonStrings.END, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDisplay_1(newDisplay):
    self.gameGlobalsFactory_pGDGameMIDlet.newDisplaybleTime = System.currentTimeMillis_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setDisplay_1(newDisplay)
    if JThrowable.any_pending and JThrowable.pending != null: return

func startGameCanvasRunnableInterface_0():
    self.gameGlobalsFactory_pGDGameMIDlet.newCanvas = true
    super.startGameCanvasRunnableInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func commandAction_2(command, displayable2):
    while true:
        var gdGameCommandFactory = GDGameCommandFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var displayable = getCurrentDisplayable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jinstanceof(displayable, "RunnableCanvas"):
            var runnableCanvas = displayable
            runnableCanvas.end2_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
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
<xsl:text>        </xsl:text>
<xsl:if test="position() != 1"><xsl:text>el</xsl:text></xsl:if>
<xsl:text>if command.equals_1(gdGameCommandFactory.</xsl:text><xsl:value-of select="$commandName"/><xsl:text>_GD_LAYOUT):
            if self.gameStartTimeHelper.isTimeTNT_0():
                setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil.putF_3("Starting Game Too Often", self, MidletStrings.getInstance_0().COMMAND_ACTION)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text>
</xsl:for-each>
<xsl:text>        else:
            super.commandAction_2(command, displayable2)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, MidletStrings.getInstance_0().COMMAND_ACTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(command, GameCommandsFactory.getInstance_0().EXIT_COMMAND):
            exitProgress_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text>
</xsl:template>
</xsl:stylesheet>

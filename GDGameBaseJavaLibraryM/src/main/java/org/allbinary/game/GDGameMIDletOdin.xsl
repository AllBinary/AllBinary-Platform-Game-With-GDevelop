<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>

<xsl:output method="text"/>
<xsl:template match="/game">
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
package allbinary
// jpackage org.allbinary.game
// jimport javax.microedition.lcdui.Command
// jimport javax.microedition.lcdui.Displayable
</xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text>// jimport org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas
// jimport org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnable
</xsl:text></xsl:for-each><xsl:text>// jimport org.allbinary.canvas.RunnableCanvas
// jimport org.allbinary.game.canvas.GDGameInputMappingHelpPaintable
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo
// jimport org.allbinary.game.commands.GameCommandsFactory
// jimport org.allbinary.game.layer.GDGameLayerManager
// jimport org.allbinary.media.audio.GDGameSoundsFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.communication.log.PreLogUtil
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.GameInfo
// jimport org.allbinary.game.GameMode
// jimport org.allbinary.game.GameTypeFactory
// jimport org.allbinary.game.midlet.LicenseCheckRunnableFactory
// jimport org.allbinary.game.midlet.LicensedDemoSetupFactory
// jimport org.allbinary.game.PlayerTypesFactory
// jimport org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory
// jimport org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.midlet.LicenseLevelUtil
// jimport org.allbinary.game.midlet.LicenseLoadingTypeFactory
// jimport org.allbinary.game.midlet.SpecialDemoGameMidlet
// jimport org.allbinary.game.paint.help.HelpPaintable
// jimport org.allbinary.game.score.BasicHighScoresFactory
// jimport org.allbinary.game.score.NoHighScoresFactory
// jimport org.allbinary.game.score.HighScoresPaintable
// jimport org.allbinary.game.score.displayable.HighScoresCanvas
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.image.opengles.OpenGLESImageExclusionUtil
// jimport org.allbinary.logic.StdUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.system.security.licensing.ClientInformationFactory
// jimport org.allbinary.media.audio.AllBinaryMediaManagerShutdown
// jimport org.allbinary.media.audio.EarlySoundsFactory
// jimport org.allbinary.midlet.MidletStrings
// jimport org.allbinary.thread.PrimaryThreadPool
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.ABHashtable

// jclass GDGameMIDlet extends SpecialDemoGameMidlet
// jfield GDGameMIDlet gameTickTimeDelayHelper gameGlobalsFactory
GDGameMIDlet__sinit: i64 = 0;
GDGameMIDlet__clinit :: proc() -&gt; i64 {
    if GDGameMIDlet__sinit != 0 { return 0; }
    GDGameMIDlet__sinit = 1;
    SpecialDemoGameMidlet__clinit();
    return 0;
}
GDGameMIDlet__initFields :: proc(this: i64) -&gt; i64 {
    GDGameMIDlet__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameMIDlet__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGameMIDlet__init_1 :: proc(this: i64, p_clientInformationFactory: i64) -&gt; i64 {
    l_clientInformationFactory: i64 = p_clientInformationFactory;
        SpecialDemoGameMidlet__init_4(this, l_clientInformationFactory, jgetf_OTHER(LicenseLoadingTypeFactory__s_getIntance_0()), LicensedDemoSetupFactory__new_0(), LicenseCheckRunnableFactory__new_0());
        if jexc != 0 { return 0; }
        GDGameMIDlet__initFields(this);
        l_SIZE: i64 = 26;
        l_groupNames: i64 = jr_newArray(l_SIZE);
        if jexc != 0 { return 0; }
        l_GROUP_: i64 = jr_str("Group ");
        l_stringBuilder: i64 = StringMaker__new_0();
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67410 := true;
            for {
                if !jfirst_N67410 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67410 = false;
                if !jt(jb(l_index &lt; l_SIZE)) { break; }
            jm_delete_2(l_stringBuilder, 0, jm_length_0(l_stringBuilder));
            if jexc != 0 { break; }
            jr_aset(l_groupNames, l_index, jm_toString_0(jm_appendint_1(jm_append_1(l_stringBuilder, l_GROUP_), l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_init_2(GroupFactory__s_getInstance_0(), jr_i16(l_SIZE), l_groupNames);
        if jexc != 0 { return 0; }
        jm_init_1(GroupLayerManagerListener__s_getInstance_0(), l_SIZE);
        if jexc != 0 { return 0; }
        l_openGLESImageExclusionUtil: i64 = OpenGLESImageExclusionUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMIDlet__new_1 :: proc(p_clientInformationFactory: i64) -&gt; i64 {
    GDGameMIDlet__clinit();
    this := jnew(jcid_GDGameMIDlet, jsize_GDGameMIDlet);
    GDGameMIDlet__init_1(this, p_clientInformationFactory);
    if jexc != 0 { return 0; }
    return this;
}
GDGameMIDlet__m_getHelpPaintable_0 :: proc(this: i64) -&gt; i64 {
        { return GDGameInputMappingHelpPaintable__s_getInstance_0(); }
    return 0;
}
</xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text></xsl:text><xsl:choose><xsl:when test="position()=1"><xsl:text>GDGameMIDlet__m_createDemoGameCanvasRunnableInterface_0 :: proc(this: i64) -&gt; i64 {
        { return jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0(this); }
    return 0;
}
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text><xsl:choose><xsl:when test="position()=2 or last()=1"><xsl:text>GDGameMIDlet__m_createGameCanvasRunnable_1 :: proc(this: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
        { return jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1(this, l_allBinaryGameLayerManager); }
    return 0;
}
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>GDGameMIDlet__m_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 :: proc(this: i64) -&gt; i64 {
        { return GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas__new_3(GDGameMIDlet__uget_abeClientInformation(this), this, jm_createGameLayerManager_0(this)); }
    return 0;
}
GDGameMIDlet__m_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1 :: proc(this: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
        { return GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas__new_3(GDGameMIDlet__uget_abeClientInformation(this), this, l_allBinaryGameLayerManager); }
    return 0;
}
GDGameMIDlet__m_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 :: proc(this: i64) -&gt; i64 {
        jm_putF_3(GDGameMIDlet__uget_logUtil(this), jgetf_START(GDGameMIDlet__uget_commonStrings(this)), this, jr_str("setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas"));
        if jexc != 0 { return 0; }
        jm_start_0(ProgressCanvasFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_hashtable: i64 = jm_getStartStateHashtable_0(this);
        if jexc != 0 { return 0; }
        jm_setStartStateHashtable_1(this, jgetf_NULL_TABLE(StdUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_runTask_1(PrimaryThreadPool__s_getInstance_0(), GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnable__new_2(this, l_hashtable));
        if jexc != 0 { return 0; }
    return 0;
}
</xsl:text></xsl:for-each><xsl:text>GDGameMIDlet__m_createHighScoresCanvas_0 :: proc(this: i64) -&gt; i64 {
        l_layerManager: i64 = jm_createGameLayerManager_0(this);
        if jexc != 0 { return 0; }
        { return HighScoresCanvas__new_6(this, l_layerManager, jm_getGameInfo_0(l_layerManager), HighScoresPaintable__new_0(), NoHighScoresFactory__s_getInstance_0(), HighScoresCanvasNoInputProcessorFactory__new_0()); }
    return 0;
}
GDGameMIDlet__m_getHighestLevel_0 :: proc(this: i64) -&gt; i64 {
        PreLogUtil__s_put_3(jr_str("******************Demo Level Limited To: 6"), this, jr_str("getMaxLevel"));
        if jexc != 0 { return 0; }
        { return jm_getMaxLevel_2(LicenseLevelUtil__s_getInstance_0(), GDGameLayerManager__sget_MAX_LEVEL(), 6); }
    return 0;
}
GDGameMIDlet__m_createGameLayerManager_0 :: proc(this: i64) -&gt; i64 {
        l_gameInfo: i64 = GameInfo__new_5(jgetf_SINGLE_PLAYER(GameTypeFactory__s_getInstance_0()), GameMode__sget_SERVER(), jgetf_PLAYER_TYPE_ONE(PlayerTypesFactory__s_getInstance_0()), jm_getHighestLevel_0(this), 1);
        if jexc != 0 { return 0; }
        l_basicColorFactory: i64 = BasicColorFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_backgroundBasicColor: i64 = jgetf_BLACK(l_basicColorFactory);
        l_foregroundBasicColor: i64 = jgetf_WHITE(l_basicColorFactory);
        { return GDGameLayerManager__new_3(l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo); }
    return 0;
}
GDGameMIDlet__m_mediaShutdown_0 :: proc(this: i64) -&gt; i64 {
        jm_putF_3(GDGameMIDlet__uget_logUtil(this), jgetf_START(GDGameMIDlet__uget_commonStrings(this)), this, jr_str("mediaShutdown - postStopGameCanvasRunnableInterface"));
        if jexc != 0 { return 0; }
        AllBinaryMediaManagerShutdown__s_shutdown_1(EarlySoundsFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        AllBinaryMediaManagerShutdown__s_shutdown_1(GDGameSoundsFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_putF_3(GDGameMIDlet__uget_logUtil(this), jgetf_END(GDGameMIDlet__uget_commonStrings(this)), this, jr_str("mediaShutdown - postStopGameCanvasRunnableInterface"));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMIDlet__m_setDisplay_1 :: proc(this: i64, p_newDisplay: i64) -&gt; i64 {
    l_newDisplay: i64 = p_newDisplay;
        jsetf_newDisplaybleTime(GDGameMIDlet__uget_gameGlobalsFactory(this), System__s_currentTimeMillis_0());
        if jexc != 0 { return 0; }
        SpecialDemoGameMidlet__m_setDisplay_1(this, l_newDisplay);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMIDlet__m_startGameCanvasRunnableInterface_0 :: proc(this: i64) -&gt; i64 {
        jsetf_newCanvas(GDGameMIDlet__uget_gameGlobalsFactory(this), 1);
        SpecialDemoGameMidlet__m_startGameCanvasRunnableInterface_0(this);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMIDlet__m_commandAction_2 :: proc(this: i64, p_command: i64, p_displayable2: i64) -&gt; i64 {
    l_command: i64 = p_command;
    l_displayable2: i64 = p_displayable2;
        for {
            l_gdGameCommandFactory: i64 = GDGameCommandFactory__s_getInstance_0();
            if jexc != 0 { break; }
            l_displayable: i64 = jm_getCurrentDisplayable_0(this);
            if jexc != 0 { break; }
            if jt(jb(jisa(jclass(l_displayable), jcid_RunnableCanvas))) {
                l_runnableCanvas: i64 = l_displayable;
                jm_end2_0(l_runnableCanvas);
                if jexc != 0 { break; }
            }
            </xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text></xsl:text><xsl:choose><xsl:when test="position()!=1"><xsl:text>} else </xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>if jt(jm_equals_1(l_command, jgetf_</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT(l_gdGameCommandFactory))) {
                if jt(jm_isTimeTNT_0(GDGameMIDlet__uget_gameStartTimeHelper(this))) {
                    jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0(this);
                    if jexc != 0 { break; }
                } else {
                    jm_putF_3(GDGameMIDlet__uget_logUtil(this), jr_str("Starting Game Too Often"), this, jgetf_COMMAND_ACTION(MidletStrings__s_getInstance_0()));
                    if jexc != 0 { break; }
                }
            </xsl:text></xsl:for-each><xsl:text>} else {
                SpecialDemoGameMidlet__m_commandAction_2(this, l_command, l_displayable2);
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameMIDlet__uget_commonStrings(this)), this, jgetf_COMMAND_ACTION(MidletStrings__s_getInstance_0()), l_e);
            if jexc != 0 { return 0; }
            if jt(jb(l_command != jgetf_EXIT_COMMAND(GameCommandsFactory__s_getInstance_0()))) {
                jm_exitProgress_1(this, 0);
                if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

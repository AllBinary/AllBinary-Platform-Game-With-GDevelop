<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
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
// jpackage org.allbinary.game.midlet
// jimport org.allbinary.game.GDGameMIDlet
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.graphics.displayable.command.MyCommandsFactory
// jimport org.allbinary.util.ABHashtable

// jclass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable extends Object implements Runnable
// jfield GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable logUtil commonStrings demoGameMidlet hashtable startGameMidletEvent
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__sinit: i64 = 0;
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__clinit :: proc() -&gt; i64 {
    if GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__sinit != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__sinit = 1;
    Object__clinit();
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__initFields :: proc(this: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__init_2 :: proc(this: i64, p_demoGameMidlet: i64, p_hashtable: i64) -&gt; i64 {
    l_demoGameMidlet: i64 = p_demoGameMidlet;
    l_hashtable: i64 = p_hashtable;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__initFields(this);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uset_demoGameMidlet(this, l_demoGameMidlet);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uset_hashtable(this, l_hashtable);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uset_startGameMidletEvent(this, DemoGameMidletEvent__new_2(this, jgetf_START_GAME(DemoGameMidletStateFactory__s_getInstance_0())));
        if jexc != 0 { return 0; }
    return 0;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__new_2 :: proc(p_demoGameMidlet: i64, p_hashtable: i64) -&gt; i64 {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__clinit();
    this := jnew(jcid_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable, jsize_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable);
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__init_2(this, p_demoGameMidlet, p_hashtable);
    if jexc != 0 { return 0; }
    return this;
}
GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__m_run_0 :: proc(this: i64) -&gt; i64 {
        for {
            jm_putF_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_logUtil(this), jgetf_START_RUNNABLE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_commonStrings(this)), this, jgetf_RUN(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jm_commandAction_2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_demoGameMidlet(this), jgetf_SET_DISPLAYABLE(MyCommandsFactory__s_getInstance_0()), ProgressCanvasFactory__s_getInstance_0());
            if jexc != 0 { break; }
            jm_stopGameCanvasRunnableInterface_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_demoGameMidlet(this));
            if jexc != 0 { break; }
            jm_setGameCanvasRunnableInterface_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_demoGameMidlet(this), jm_createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_demoGameMidlet(this)));
            if jexc != 0 { break; }
            jm_setLoadStateHashtable_1(jm_getGameCanvasRunnableInterface_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_demoGameMidlet(this)), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_hashtable(this));
            if jexc != 0 { break; }
            jm_startGameCanvasRunnableInterface_0(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_demoGameMidlet(this));
            if jexc != 0 { break; }
            jm_fireEvent_1(DemoGameMidletEventHandler__s_getInstance_0(), GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_startGameMidletEvent(this));
            if jexc != 0 { break; }
            jm_putF_3(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_logUtil(this), jgetf_END_RUNNABLE(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_commonStrings(this)), this, jgetf_RUN(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_logUtil(this), jgetf_EXCEPTION(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_commonStrings(this)), this, jgetf_RUN(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>

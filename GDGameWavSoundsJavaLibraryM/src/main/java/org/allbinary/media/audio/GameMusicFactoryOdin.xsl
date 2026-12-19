<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts[position()-1 = <GD_CURRENT_INDEX>]"><xsl:variable name="index" select="count(preceding-sibling::layouts)"/><xsl:variable name="used" select=".//events/actions[type/value='PlayMusic' or type/value='PlayMusicCanal']/parameters[2]"/><xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.media.audio
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>// jimport org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound
</xsl:text></xsl:if></xsl:for-each><xsl:text>
// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory extends Object
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory logUtil commonStrings soundList
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sinit = 1;
    Object__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sv_instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__new_0();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uset_soundList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__initFields(this);
        for {
            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_logUtil(this), jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_commonStrings(this)));
            if jexc != 0 { break; }
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>            if !jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_soundList(this), GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound__s_getInstance_0())) {
            jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_soundList(this), GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound__s_getInstance_0());
            if jexc != 0 { break; }
            }
</xsl:text></xsl:if></xsl:for-each><xsl:text>            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameMusicFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>

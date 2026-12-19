<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.media.audio
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDGameSounds extends BaseSoundsFactory
// jfield GDGameSounds soundInterfaceArray
GDGameSounds__sinit: i64 = 0;
GDGameSounds__clinit :: proc() -&gt; i64 {
    if GDGameSounds__sinit != 0 { return 0; }
    GDGameSounds__sinit = 1;
    BaseSoundsFactory__clinit();
    return 0;
}
GDGameSounds__initFields :: proc(this: i64) -&gt; i64 {
    GDGameSounds__uset_soundInterfaceArray(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameSounds__init_0 :: proc(this: i64) -&gt; i64 {
    BaseSoundsFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameSounds__initFields(this);
}
GDGameSounds__new_0 :: proc() -&gt; i64 {
    GDGameSounds__clinit();
    this := jnew(jcid_GDGameSounds, jsize_GDGameSounds);
    GDGameSounds__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameSounds__m_init_0 :: proc(this: i64) -&gt; i64 {
        l_index: i64 = 0;
        l_list: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        jm_add_1(l_list, SelectSound__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_add_1(l_list, ErrorSound__s_getInstance_0());
        if jexc != 0 { return 0; }
</xsl:text><xsl:for-each select="layouts"><xsl:text>        l_gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory: i64 = GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_addAllList_1(l_list, jgetf_soundList(l_gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory));
        if jexc != 0 { return 0; }
        l_gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory: i64 = GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_addAllList_1(l_list, jgetf_soundList(l_gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory));
        if jexc != 0 { return 0; }
</xsl:text></xsl:for-each><xsl:text>        l_size: i64 = jm_size_0(l_list);
        if jexc != 0 { return 0; }
        GDGameSounds__uset_soundInterfaceArray(this, jr_newArray(l_size));
        if jexc != 0 { return 0; }
        if true {
            l_index2: i64 = 0;
            jfirst_N66318 := true;
            for {
                if !jfirst_N66318 {
                    l_index2 = ji(l_index2 + 1);
                }
                jfirst_N66318 = false;
                if !jt(jb(l_index2 &lt; l_size)) { break; }
            jr_aset(GDGameSounds__uget_soundInterfaceArray(this), l_index2, jm_get_1(l_list, l_index2));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameSounds__m_getSoundInterfaceArray_0 :: proc(this: i64) -&gt; i64 {
        { return GDGameSounds__uget_soundInterfaceArray(this); }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>

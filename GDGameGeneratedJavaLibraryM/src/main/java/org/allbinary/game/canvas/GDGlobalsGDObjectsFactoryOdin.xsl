<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil

// jclass GDGlobalsGDObjectsFactory extends Object
// jfield GDGlobalsGDObjectsFactory logUtil stringUtil gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes
GDGlobalsGDObjectsFactory__sinit: i64 = 0;
GDGlobalsGDObjectsFactory__sv_instance: i64 = 0;
GDGlobalsGDObjectsFactory__sget_instance :: proc() -&gt; i64 { GDGlobalsGDObjectsFactory__clinit(); return GDGlobalsGDObjectsFactory__sv_instance; }
GDGlobalsGDObjectsFactory__sset_instance :: proc(v: i64) -&gt; i64 { GDGlobalsGDObjectsFactory__clinit(); GDGlobalsGDObjectsFactory__sv_instance = v; return v; }
GDGlobalsGDObjectsFactory__clinit :: proc() -&gt; i64 {
    if GDGlobalsGDObjectsFactory__sinit != 0 { return 0; }
    GDGlobalsGDObjectsFactory__sinit = 1;
    Object__clinit();
    GDGlobalsGDObjectsFactory__sv_instance = GDGlobalsGDObjectsFactory__new_0();
    return 0;
}
GDGlobalsGDObjectsFactory__initFields :: proc(this: i64) -&gt; i64 {
    GDGlobalsGDObjectsFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDObjectsFactory__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDObjectsFactory__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDObjectsFactory__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDObjectsFactory__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsGDObjectsFactory__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGlobalsGDObjectsFactory__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GDGlobalsGDObjectsFactory__clinit();
        { return GDGlobalsGDObjectsFactory__sget_instance(); }
    return 0;
}
GDGlobalsGDObjectsFactory__s_getInstance_0 :: proc() -&gt; i64 {
    GDGlobalsGDObjectsFactory__clinit();
        { return GDGlobalsGDObjectsFactory__sget_instance(); }
    return 0;
}
GDGlobalsGDObjectsFactory__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGlobalsGDObjectsFactory__initFields(this);
    return 0;
}
GDGlobalsGDObjectsFactory__new_0 :: proc() -&gt; i64 {
    GDGlobalsGDObjectsFactory__clinit();
    this := jnew(jcid_GDGlobalsGDObjectsFactory, jsize_GDGlobalsGDObjectsFactory);
    GDGlobalsGDObjectsFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Enemy extends GDObject
// jfield Enemy jouter stringUtil tsUtil
// jouter Enemy GDGlobalsGDObjectsFactory
Enemy__sinit: i64 = 0;
Enemy__clinit :: proc() -&gt; i64 {
    if Enemy__sinit != 0 { return 0; }
    Enemy__sinit = 1;
    GDObject__clinit();
    return 0;
}
Enemy__initFields :: proc(this: i64) -&gt; i64 {
    Enemy__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    Enemy__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
Enemy__init_5 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64, p_type: i64) -&gt; i64 {
    Enemy__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
    l_type: i64 = p_type;
            GDObject__init_4(this, l_width, l_height, l_name, l_type);
            if jexc != 0 { return 0; }
            Enemy__initFields(this);
    return 0;
}
Enemy__new_5 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64, p_type: i64) -&gt; i64 {
    Enemy__clinit();
    this := jnew(jcid_Enemy, jsize_Enemy);
    Enemy__init_5(this, p_jouter, p_width, p_height, p_name, p_type);
    if jexc != 0 { return 0; }
    return this;
}
Enemy__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(Enemy__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>

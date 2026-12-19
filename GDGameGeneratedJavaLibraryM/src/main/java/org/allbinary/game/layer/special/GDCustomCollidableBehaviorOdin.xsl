<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.special
// jimport org.allbinary.game.canvas.GDGameGlobals
</xsl:text><xsl:for-each select="layouts"><xsl:text>// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>SpecialAnimationGlobals
</xsl:text></xsl:for-each><xsl:text>// jimport org.allbinary.game.collision.CollidableBaseBehavior
// jimport org.allbinary.game.collision.CollidableInterfaceCompositeInterface
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.identification.GroupInterface
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layer.GDCustomGameLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.logic.communication.log.ForcedLogUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellType
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// jimport org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

// jclass GDCustomCollidableBehavior extends CollidableBaseBehavior
// jfield GDCustomCollidableBehavior stringUtil conditionWIthGroupActions
GDCustomCollidableBehavior__sinit: i64 = 0;
GDCustomCollidableBehavior__clinit :: proc() -&gt; i64 {
    if GDCustomCollidableBehavior__sinit != 0 { return 0; }
    GDCustomCollidableBehavior__sinit = 1;
    CollidableBaseBehavior__clinit();
    return 0;
}
GDCustomCollidableBehavior__initFields :: proc(this: i64) -&gt; i64 {
    GDCustomCollidableBehavior__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDCustomCollidableBehavior__init_2 :: proc(this: i64, p_collidableBehavior: i64, p_collidable: i64) -&gt; i64 {
    l_collidableBehavior: i64 = p_collidableBehavior;
    l_collidable: i64 = p_collidable;
        CollidableBaseBehavior__init_1(this, l_collidable);
        if jexc != 0 { return 0; }
        GDCustomCollidableBehavior__initFields(this);
        GDCustomCollidableBehavior__uset_conditionWIthGroupActions(this, l_collidableBehavior);
    return 0;
}
GDCustomCollidableBehavior__new_2 :: proc(p_collidableBehavior: i64, p_collidable: i64) -&gt; i64 {
    GDCustomCollidableBehavior__clinit();
    this := jnew(jcid_GDCustomCollidableBehavior, jsize_GDCustomCollidableBehavior);
    GDCustomCollidableBehavior__init_2(this, p_collidableBehavior, p_collidable);
    if jexc != 0 { return 0; }
    return this;
}
GDCustomCollidableBehavior__m_isCollision_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        l_collisionMaskCustomGameLayer: i64 = (l_collisionLayer);
        { return CollidableBaseBehavior__m_isCollision_2(this, l_ownerLayer, l_collisionLayer); }
    return 0;
}
GDCustomCollidableBehavior__m_isCollision2_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        if jt(jb(jm_size_0(jgetf_groupWithActionsList(jgetf_conditionWIthGroupActions((jm_getCollidableInferface_0(l_collisionLayer))))) &gt; 0)) {
            if jt(jb(jr_aget(jm_getGroupInterface_0(l_ownerLayer), 0) != jr_aget(jm_getGroupInterface_0(l_collisionLayer), 0))) {
                { return CollidableBaseBehavior__m_isCollision_2(this, l_ownerLayer, l_collisionLayer); }
            }
        } else {
        }
        { return 0; }
    return 0;
}
GDCustomCollidableBehavior__m_collide_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        if jt(jm_isDestroyed_0((l_collisionLayer))) {
            { return 0; }
        }
        if jt(jm_isDestroyed_0((l_ownerLayer))) {
            { return 0; }
        }
        if jt(jb(jm_size_0(jgetf_groupWithActionsList(GDCustomCollidableBehavior__uget_conditionWIthGroupActions(this))) &gt; 0)) {
            l_groupInterfaceArray: i64 = jm_getGroupInterface_0(l_collisionLayer);
            if jexc != 0 { return 0; }
            l_size: i64 = jr_alen(l_groupInterfaceArray);
            l_indexOfGroup: i64 = 0;
            l_node: i64 = 0;
            if true {
                l_index: i64 = 0;
                jfirst_N67283 := true;
                for {
                    if !jfirst_N67283 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N67283 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                l_indexOfGroup = jm_indexOf_1(jgetf_groupWithActionsList(GDCustomCollidableBehavior__uget_conditionWIthGroupActions(this)), jr_aget(l_groupInterfaceArray, l_index));
                if jexc != 0 { break; }
                if jt(jb(l_indexOfGroup &gt;= 0)) {
                    l_node = (jm_get_1(jgetf_actionForGroupsList(GDCustomCollidableBehavior__uget_conditionWIthGroupActions(this)), l_indexOfGroup));
                    if jexc != 0 { break; }
                    if jt(1) {
                        jthrow(RuntimeException__new_0());
                    if jexc != 0 { break; }
                    }
                    l_tempGameLayerUtil: i64 = TempGameLayerUtil__s_getInstance_0();
                    if jexc != 0 { break; }
                    jm_clear_0(l_tempGameLayerUtil);
                    if jexc != 0 { break; }
                    jr_aset(jgetf_gameLayerArray(l_tempGameLayerUtil), 0, l_ownerLayer);
                    if jexc != 0 { break; }
                    jr_aset(jgetf_gameLayerArray(l_tempGameLayerUtil), 1, l_collisionLayer);
                    if jexc != 0 { break; }
                    jm_clear2_0(l_tempGameLayerUtil);
                    if jexc != 0 { break; }
                }
                }
            }
            if jexc != 0 { return 0; }
        } else {
        }
    return 0;
}
GDCustomCollidableBehavior__m_isCollisionInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDCustomCollidableBehavior__m_collideInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        if jexc != 0 { return 0; }
    return 0;
}
GDCustomCollidableBehavior__m_toString_3 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64, p_stringBuilder: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
    l_stringBuilder: i64 = p_stringBuilder;
        l_size: i64 = jr_alen(jm_getGroupInterface_0(l_ownerLayer));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68137 := true;
            for {
                if !jfirst_N68137 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68137 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            jm_append_1(l_stringBuilder, jm_toString_1(GDCustomCollidableBehavior__uget_stringUtil(this), jr_aget(jm_getGroupInterface_0(l_ownerLayer), l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuilder, jr_str(" != "));
        if jexc != 0 { return 0; }
        l_size = jr_alen(jm_getGroupInterface_0(l_collisionLayer));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68352 := true;
            for {
                if !jfirst_N68352 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68352 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            jm_append_1(l_stringBuilder, jm_toString_1(GDCustomCollidableBehavior__uget_stringUtil(this), jr_aget(jm_getGroupInterface_0(l_collisionLayer), l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        { return jm_toString_0(l_stringBuilder); }
    return 0;
}

</xsl:text>
</xsl:template></xsl:stylesheet>

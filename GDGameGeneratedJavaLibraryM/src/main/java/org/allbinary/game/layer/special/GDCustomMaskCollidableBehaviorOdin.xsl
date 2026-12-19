<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.special
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.collision.CollidableBaseBehavior
// jimport org.allbinary.game.collision.CollidableInterfaceCompositeInterface
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.identification.GroupInterface
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layer.GDCustomGameLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.color.BasicColorSetUtil
// jimport org.allbinary.logic.communication.log.ForcedLogUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.math.RectangleCollisionUtil
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellType
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// jimport org.allbinary.view.ViewPositionBase
// jimport org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

// jclass GDCustomMaskCollidableBehavior extends CollidableBaseBehavior
// jfield GDCustomMaskCollidableBehavior stringUtil rectangleCollisionUtil conditionWIthGroupActions COLLISION_MASK_COLOR basicColorUtil
GDCustomMaskCollidableBehavior__sinit: i64 = 0;
GDCustomMaskCollidableBehavior__clinit :: proc() -&gt; i64 {
    if GDCustomMaskCollidableBehavior__sinit != 0 { return 0; }
    GDCustomMaskCollidableBehavior__sinit = 1;
    CollidableBaseBehavior__clinit();
    return 0;
}
GDCustomMaskCollidableBehavior__initFields :: proc(this: i64) -&gt; i64 {
    GDCustomMaskCollidableBehavior__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDCustomMaskCollidableBehavior__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDCustomMaskCollidableBehavior__uset_COLLISION_MASK_COLOR(this, jgetf_YELLOW(BasicColorFactory__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDCustomMaskCollidableBehavior__uset_basicColorUtil(this, BasicColorSetUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDCustomMaskCollidableBehavior__init_2 :: proc(this: i64, p_collidableBehavior: i64, p_collidable: i64) -&gt; i64 {
    l_collidableBehavior: i64 = p_collidableBehavior;
    l_collidable: i64 = p_collidable;
        CollidableBaseBehavior__init_1(this, l_collidable);
        if jexc != 0 { return 0; }
        GDCustomMaskCollidableBehavior__initFields(this);
        GDCustomMaskCollidableBehavior__uset_conditionWIthGroupActions(this, l_collidableBehavior);
    return 0;
}
GDCustomMaskCollidableBehavior__new_2 :: proc(p_collidableBehavior: i64, p_collidable: i64) -&gt; i64 {
    GDCustomMaskCollidableBehavior__clinit();
    this := jnew(jcid_GDCustomMaskCollidableBehavior, jsize_GDCustomMaskCollidableBehavior);
    GDCustomMaskCollidableBehavior__init_2(this, p_collidableBehavior, p_collidable);
    if jexc != 0 { return 0; }
    return this;
}
GDCustomMaskCollidableBehavior__m_update_0 :: proc(this: i64) -&gt; i64 {
        jthrow(RuntimeException__new_1(jgetf_NOT_IMPLEMENTED(GDCustomMaskCollidableBehavior__uget_commonStrings(this))));
        if jexc != 0 { return 0; }
    return 0;
}
GDCustomMaskCollidableBehavior__m_isCollision_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        if jt(jb(l_ownerLayer == l_collisionLayer)) {
            { return 0; }
        }
        l_gameGlobals: i64 = GDGameGlobals__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_customGameLayer: i64 = (l_collisionLayer);
        l_collisionMaskCustomGameLayer2: i64 = l_ownerLayer;
        l_frame: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_collisionMaskCustomGameLayer2));
        if jexc != 0 { return 0; }
        l_ownerMaskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_collisionMaskCustomGameLayer2), jgetf_animation(jgetf_gdObject(l_collisionMaskCustomGameLayer2))), l_frame);
        if jexc != 0 { return 0; }
        l_ownerMaskPoint: i64 = jm_getPoint_0(l_ownerMaskRectangle);
        if jexc != 0 { return 0; }
        l_ownerViewPosition: i64 = jm_getViewPosition_0(l_ownerLayer);
        if jexc != 0 { return 0; }
        l_ownerViewX: i64 = jm_getX_0(l_ownerViewPosition);
        if jexc != 0 { return 0; }
        l_ownerViewY: i64 = jm_getY_0(l_ownerViewPosition);
        if jexc != 0 { return 0; }
        l_viewPosition: i64 = jm_getViewPosition_0(l_customGameLayer);
        if jexc != 0 { return 0; }
        l_viewX: i64 = jm_getX_0(l_viewPosition);
        if jexc != 0 { return 0; }
        l_viewY: i64 = jm_getY_0(l_viewPosition);
        if jexc != 0 { return 0; }
        if jt(jm_hasCollisionMask_0(l_customGameLayer)) {
            l_frame2: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_customGameLayer));
            if jexc != 0 { return 0; }
            l_maskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame2);
            if jexc != 0 { return 0; }
            l_maskPoint: i64 = jm_getPoint_0(l_maskRectangle);
            if jexc != 0 { return 0; }
            { return jm_isCollision_8(GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil(this), ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jladd(ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), jm_getWidth_0(l_ownerMaskRectangle)), jladd(ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jm_getHeight_0(l_ownerMaskRectangle)), ji(l_viewX + jm_getX_0(l_maskPoint)), ji(l_viewY + jm_getY_0(l_maskPoint)), jladd(ji(l_viewX + jm_getX_0(l_maskPoint)), jm_getWidth_0(l_maskRectangle)), jladd(ji(l_viewY + jm_getY_0(l_maskPoint)), jm_getHeight_0(l_maskRectangle))); }
        } else {
            { return jm_isCollision_8(GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil(this), ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jladd(ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), jm_getWidth_0(l_ownerMaskRectangle)), jladd(ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jm_getHeight_0(l_ownerMaskRectangle)), l_viewX, l_viewY, ji(l_viewX + jm_getWidth_0(l_customGameLayer)), ji(l_viewY + jm_getHeight_0(l_customGameLayer))); }
        }
    return 0;
}
GDCustomMaskCollidableBehavior__m_isCollision2_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        if jt(jb(l_ownerLayer == l_collisionLayer)) {
            { return 0; }
        }
        l_customGameLayer: i64 = (l_collisionLayer);
        if jt(jb(jm_size_0(jgetf_groupWithActionsList(jgetf_conditionWIthGroupActions((jm_getCollidableInferface_0(l_customGameLayer))))) &gt; 0)) {
            if jt(jb(jr_aget(jm_getGroupInterface_0(l_ownerLayer), 0) != jr_aget(jm_getGroupInterface_0(l_collisionLayer), 0))) {
                l_collisionMackCustomGameLayer: i64 = l_ownerLayer;
                l_frame: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_collisionMackCustomGameLayer));
                if jexc != 0 { return 0; }
                l_ownerMaskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_collisionMackCustomGameLayer), jgetf_animation(jgetf_gdObject(l_collisionMackCustomGameLayer))), l_frame);
                if jexc != 0 { return 0; }
                l_ownerMaskPoint: i64 = jm_getPoint_0(l_ownerMaskRectangle);
                if jexc != 0 { return 0; }
                l_ownerViewPosition: i64 = jm_getViewPosition_0(l_ownerLayer);
                if jexc != 0 { return 0; }
                l_ownerViewX: i64 = jm_getX_0(l_ownerViewPosition);
                if jexc != 0 { return 0; }
                l_ownerViewY: i64 = jm_getY_0(l_ownerViewPosition);
                if jexc != 0 { return 0; }
                l_viewPosition: i64 = jm_getViewPosition_0(l_customGameLayer);
                if jexc != 0 { return 0; }
                l_viewX: i64 = jm_getX_0(l_viewPosition);
                if jexc != 0 { return 0; }
                l_viewY: i64 = jm_getY_0(l_viewPosition);
                if jexc != 0 { return 0; }
                if jt(jm_hasCollisionMask_0(l_customGameLayer)) {
                    l_frame2: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_customGameLayer));
                    if jexc != 0 { return 0; }
                    l_maskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame2);
                    if jexc != 0 { return 0; }
                    l_maskPoint: i64 = jm_getPoint_0(l_maskRectangle);
                    if jexc != 0 { return 0; }
                    { return jm_isCollision_8(GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil(this), ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jladd(ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), jm_getWidth_0(l_ownerMaskRectangle)), jladd(ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jm_getHeight_0(l_ownerMaskRectangle)), ji(l_viewX + jm_getX_0(l_maskPoint)), ji(l_viewY + jm_getY_0(l_maskPoint)), jladd(ji(l_viewX + jm_getX_0(l_maskPoint)), jm_getWidth_0(l_maskRectangle)), jladd(ji(l_viewY + jm_getY_0(l_maskPoint)), jm_getHeight_0(l_maskRectangle))); }
                } else {
                    { return jm_isCollision_8(GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil(this), ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jladd(ji(l_ownerViewX + jm_getX_0(l_ownerMaskPoint)), jm_getWidth_0(l_ownerMaskRectangle)), jladd(ji(l_ownerViewY + jm_getY_0(l_ownerMaskPoint)), jm_getHeight_0(l_ownerMaskRectangle)), l_viewX, l_viewY, ji(l_viewX + jm_getWidth_0(l_customGameLayer)), ji(l_viewY + jm_getHeight_0(l_customGameLayer))); }
                }
            }
        } else {
        }
        { return 0; }
    return 0;
}
GDCustomMaskCollidableBehavior__m_collide_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        if jt(jm_isDestroyed_0((l_collisionLayer))) {
            { return 0; }
        }
        if jt(jm_isDestroyed_0((l_ownerLayer))) {
            { return 0; }
        }
        if jt(jb(jm_size_0(jgetf_groupWithActionsList(GDCustomMaskCollidableBehavior__uget_conditionWIthGroupActions(this))) &gt; 0)) {
            l_groupInterfaceArray: i64 = jm_getGroupInterface_0(l_collisionLayer);
            if jexc != 0 { return 0; }
            l_size: i64 = jr_alen(l_groupInterfaceArray);
            l_indexOfGroup: i64 = 0;
            l_node: i64 = 0;
            if true {
                l_index: i64 = 0;
                jfirst_N70442 := true;
                for {
                    if !jfirst_N70442 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N70442 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                l_indexOfGroup = jm_indexOf_1(jgetf_groupWithActionsList(GDCustomMaskCollidableBehavior__uget_conditionWIthGroupActions(this)), jr_aget(l_groupInterfaceArray, l_index));
                if jexc != 0 { break; }
                if jt(jb(l_indexOfGroup &gt;= 0)) {
                    l_node = (jm_get_1(jgetf_actionForGroupsList(GDCustomMaskCollidableBehavior__uget_conditionWIthGroupActions(this)), l_indexOfGroup));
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
GDCustomMaskCollidableBehavior__m_isCollisionInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDCustomMaskCollidableBehavior__m_collideInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        if jexc != 0 { return 0; }
    return 0;
}
GDCustomMaskCollidableBehavior__m_paint_2 :: proc(this: i64, p_ownerLayer: i64, p_graphics: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_graphics: i64 = p_graphics;
        for {
            l_customGameLayer: i64 = l_ownerLayer;
            l_frame: i64 = jm_getFrame_0(jm_getIndexedAnimationInterface_0(l_customGameLayer));
            if jexc != 0 { break; }
            l_ownerMaskRectangle: i64 = jr_aget(jr_aget(jgetf_rectangleArrayOfArrays(l_customGameLayer), jgetf_animation(jgetf_gdObject(l_customGameLayer))), l_frame);
            if jexc != 0 { break; }
            l_ownerMaskPoint: i64 = jm_getPoint_0(l_ownerMaskRectangle);
            if jexc != 0 { break; }
            l_viewPosition: i64 = jm_getViewPosition_0(l_ownerLayer);
            if jexc != 0 { break; }
            l_viewX: i64 = jm_getX_0(l_viewPosition);
            if jexc != 0 { break; }
            l_viewY: i64 = jm_getY_0(l_viewPosition);
            if jexc != 0 { break; }
            jm_setBasicColorP_2(GDCustomMaskCollidableBehavior__uget_basicColorUtil(this), l_graphics, GDCustomMaskCollidableBehavior__uget_COLLISION_MASK_COLOR(this));
            if jexc != 0 { break; }
            jm_drawRect_4(l_graphics, ji(l_viewX + jm_getX_0(l_ownerMaskPoint)), ji(l_viewY + jm_getY_0(l_ownerMaskPoint)), jm_getWidth_0(l_ownerMaskRectangle), jm_getHeight_0(l_ownerMaskRectangle));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDCustomMaskCollidableBehavior__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION(GDCustomMaskCollidableBehavior__uget_commonStrings(this))), jm_getName_0(l_ownerLayer)), this, jgetf_CONSTRUCTOR(GDCustomMaskCollidableBehavior__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDCustomMaskCollidableBehavior__m_toString_3 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64, p_stringBuilder: i64) -&gt; i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
    l_stringBuilder: i64 = p_stringBuilder;
        l_size: i64 = jr_alen(jm_getGroupInterface_0(l_ownerLayer));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N72178 := true;
            for {
                if !jfirst_N72178 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N72178 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            jm_append_1(l_stringBuilder, jm_toString_1(GDCustomMaskCollidableBehavior__uget_stringUtil(this), jr_aget(jm_getGroupInterface_0(l_ownerLayer), l_index)));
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
            jfirst_N72393 := true;
            for {
                if !jfirst_N72393 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N72393 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            jm_append_1(l_stringBuilder, jm_toString_1(GDCustomMaskCollidableBehavior__uget_stringUtil(this), jr_aget(jm_getGroupInterface_0(l_collisionLayer), l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        { return jm_toString_0(l_stringBuilder); }
    return 0;
}

</xsl:text>
</xsl:template></xsl:stylesheet>

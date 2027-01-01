/*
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
// jpackage org.allbinary.game.layer.special
// jimport org.allbinary.game.collision.CollidableBaseBehavior
// jimport org.allbinary.game.collision.CollidableInterfaceCompositeInterface
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.identification.GroupInterface
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.logic.communication.log.ForcedLogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil

// jclass GDWithAllBinaryCollidableBehavior extends CollidableBaseBehavior
// jfield GDWithAllBinaryCollidableBehavior conditionWIthGroupActions IS_COLLISION
// jref GDWithAllBinaryCollidableBehavior conditionWIthGroupActions IS_COLLISION
GDWithAllBinaryCollidableBehavior__sinit: i64 = 0;
GDWithAllBinaryCollidableBehavior__clinit :: proc() -> i64 {
    if GDWithAllBinaryCollidableBehavior__sinit != 0 { return jr_classInitAgain(GDWithAllBinaryCollidableBehavior__sinit, "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior"); }
    GDWithAllBinaryCollidableBehavior__sinit = 1;
    CollidableBaseBehavior__clinit();
    if jexc != 0 { GDWithAllBinaryCollidableBehavior__sinit = 2; }
    return 0;
}
GDWithAllBinaryCollidableBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDWithAllBinaryCollidableBehavior__uset_IS_COLLISION(this, jr_str("isCollision"));
    jr_tpop(jfm);
    return 0;
}
GDWithAllBinaryCollidableBehavior__init_2 :: proc(this: i64, p_collidableBehavior: i64, p_collidable: i64) -> i64 {
    l_collidableBehavior: i64 = p_collidableBehavior;
    l_collidable: i64 = p_collidable;
    jfm := jr_enter();
        CollidableBaseBehavior__init_1(this, l_collidable);
        if jexc != 0 { return 0; }
        GDWithAllBinaryCollidableBehavior__initFields(this);
        jr_tpop(jfm);
        GDWithAllBinaryCollidableBehavior__uset_conditionWIthGroupActions(this, l_collidableBehavior);
        jr_tpop(jfm);
    return 0;
}
GDWithAllBinaryCollidableBehavior__new_2 :: proc(p_collidableBehavior: i64, p_collidable: i64) -> i64 {
    if GDWithAllBinaryCollidableBehavior__sinit != 1 { GDWithAllBinaryCollidableBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDWithAllBinaryCollidableBehavior, jsize_GDWithAllBinaryCollidableBehavior);
    GDWithAllBinaryCollidableBehavior__init_2(this, p_collidableBehavior, p_collidable);
    if jexc != 0 { return 0; }
    return this;
}
GDWithAllBinaryCollidableBehavior__m_isCollision_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
    jfm := jr_enter();
    jbody: {
        l_gdWithAllBinaryCollidableBehavior: i64 = jr_own((jm_getCollidableInferface_0(l_collisionLayer))); defer jr_ldrop(&l_gdWithAllBinaryCollidableBehavior);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_size_0((jx(jgetf_groupWithActionsList(jgetf_conditionWIthGroupActions(l_gdWithAllBinaryCollidableBehavior))) or_break jbody))) or_break jbody) > 0)), jfm) {
            if jr_tv(jt(jb((jx(jr_aget(jm_getGroupInterface_0(l_ownerLayer), 0)) or_break jbody) != (jx(jr_aget(jm_getGroupInterface_0(l_collisionLayer), 0)) or_break jbody))), jfm) {
                if jr_tv(jt(jb(l_ownerLayer != l_collisionLayer)), jfm) {
                    { return jr_tv(CollidableBaseBehavior__m_isCollision_2(this, l_ownerLayer, l_collisionLayer), jfm); }
                }
            }
        } else {
        }
        { return 0; }
    }
    return 0;
}
GDWithAllBinaryCollidableBehavior__m_collide_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isDestroyed_0((l_collisionLayer))) or_break jbody)), jfm) {
            { return 0; }
        }
        if jr_tv(jt((jx(jm_isDestroyed_0((l_ownerLayer))) or_break jbody)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jm_size_0((jx(jgetf_groupWithActionsList(GDWithAllBinaryCollidableBehavior__uget_conditionWIthGroupActions(this))) or_break jbody))) or_break jbody) > 0)), jfm) {
            l_groupInterfaceArray: i64 = jr_own(jm_getGroupInterface_0(l_collisionLayer)); defer jr_ldrop(&l_groupInterfaceArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_size: i64 = jr_alen(l_groupInterfaceArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_indexOfGroup: i64 = 0;
            l_node: i64 = 0; defer jr_ldrop(&l_node);
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                l_indexOfGroup = jm_indexOf_1(jgetf_groupWithActionsList(GDWithAllBinaryCollidableBehavior__uget_conditionWIthGroupActions(this)), (jx(jr_aget(l_groupInterfaceArray, l_index)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_indexOfGroup >= 0)), jfm) {
                    jr_lset(&l_node, (jm_get_1((jx(jgetf_actionForGroupsList(GDWithAllBinaryCollidableBehavior__uget_conditionWIthGroupActions(this))) or_break jbody), l_indexOfGroup)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_tempGameLayerUtil: i64 = jr_own(TempGameLayerUtil__s_getInstance_0()); defer jr_ldrop(&l_tempGameLayerUtil);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_clear_0(l_tempGameLayerUtil);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset((jx(jgetf_gameLayerArray(l_tempGameLayerUtil)) or_break jbody), 0, l_ownerLayer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset((jx(jgetf_gameLayerArray(l_tempGameLayerUtil)) or_break jbody), 1, l_collisionLayer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_clear2_0(l_tempGameLayerUtil);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
        } else {
        }
    }
    return 0;
}
GDWithAllBinaryCollidableBehavior__m_isCollisionInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
    jfm := jr_enter();
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDWithAllBinaryCollidableBehavior__m_collideInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
    jfm := jr_enter();
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDWithAllBinaryCollidableBehavior__m_toString_3 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64, p_stringBuilder: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
    l_stringBuilder: i64 = p_stringBuilder;
    jfm := jr_enter();
    jbody: {
        l_stringUtil: i64 = jr_own(StringUtil__s_getInstance_0()); defer jr_ldrop(&l_stringUtil);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(jm_getGroupInterface_0(l_ownerLayer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_append_1(l_stringBuilder, (jx(jm_toString_1(l_stringUtil, (jx(jr_aget(jm_getGroupInterface_0(l_ownerLayer), l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_append_1(l_stringBuilder, jr_str(" != "));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size = jr_alen(jm_getGroupInterface_0(l_collisionLayer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_append_1(l_stringBuilder, (jx(jm_toString_1(l_stringUtil, (jx(jr_aget(jm_getGroupInterface_0(l_collisionLayer), l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(jm_toString_0(l_stringBuilder), jfm); }
    }
    return 0;
}


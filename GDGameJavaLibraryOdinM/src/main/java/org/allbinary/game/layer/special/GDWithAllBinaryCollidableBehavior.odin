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
GDWithAllBinaryCollidableBehavior__sinit: i64 = 0;
GDWithAllBinaryCollidableBehavior__clinit :: proc() -> i64 {
    if GDWithAllBinaryCollidableBehavior__sinit != 0 { return 0; }
    GDWithAllBinaryCollidableBehavior__sinit = 1;
    CollidableBaseBehavior__clinit();
    return 0;
}
GDWithAllBinaryCollidableBehavior__initFields :: proc(this: i64) -> i64 {
    GDWithAllBinaryCollidableBehavior__uset_IS_COLLISION(this, jr_str("isCollision"));
    if jexc != 0 { return 0; }
    return 0;
}
GDWithAllBinaryCollidableBehavior__init_2 :: proc(this: i64, p_collidableBehavior: i64, p_collidable: i64) -> i64 {
    l_collidableBehavior: i64 = p_collidableBehavior;
    l_collidable: i64 = p_collidable;
        CollidableBaseBehavior__init_1(this, l_collidable);
        if jexc != 0 { return 0; }
        GDWithAllBinaryCollidableBehavior__initFields(this);
        GDWithAllBinaryCollidableBehavior__uset_conditionWIthGroupActions(this, l_collidableBehavior);
    return 0;
}
GDWithAllBinaryCollidableBehavior__new_2 :: proc(p_collidableBehavior: i64, p_collidable: i64) -> i64 {
    GDWithAllBinaryCollidableBehavior__clinit();
    this := jnew(jcid_GDWithAllBinaryCollidableBehavior, jsize_GDWithAllBinaryCollidableBehavior);
    GDWithAllBinaryCollidableBehavior__init_2(this, p_collidableBehavior, p_collidable);
    if jexc != 0 { return 0; }
    return this;
}
GDWithAllBinaryCollidableBehavior__m_isCollision_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        l_gdWithAllBinaryCollidableBehavior: i64 = (jm_getCollidableInferface_0(l_collisionLayer));
        if jexc != 0 { return 0; }
        if jt(jb(jm_size_0(jgetf_groupWithActionsList(jgetf_conditionWIthGroupActions(l_gdWithAllBinaryCollidableBehavior))) > 0)) {
            if jt(jb(jr_aget(jm_getGroupInterface_0(l_ownerLayer), 0) != jr_aget(jm_getGroupInterface_0(l_collisionLayer), 0))) {
                if jt(jb(l_ownerLayer != l_collisionLayer)) {
                    { return CollidableBaseBehavior__m_isCollision_2(this, l_ownerLayer, l_collisionLayer); }
                }
            }
        } else {
        }
        { return 0; }
    return 0;
}
GDWithAllBinaryCollidableBehavior__m_collide_2 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
        if jt(jm_isDestroyed_0((l_collisionLayer))) {
            { return 0; }
        }
        if jt(jm_isDestroyed_0((l_ownerLayer))) {
            { return 0; }
        }
        if jt(jb(jm_size_0(jgetf_groupWithActionsList(GDWithAllBinaryCollidableBehavior__uget_conditionWIthGroupActions(this))) > 0)) {
            l_groupInterfaceArray: i64 = jm_getGroupInterface_0(l_collisionLayer);
            if jexc != 0 { return 0; }
            l_size: i64 = jr_alen(l_groupInterfaceArray);
            l_indexOfGroup: i64 = 0;
            l_node: i64 = 0;
            if true {
                l_index: i64 = 0;
                jfirst_N66740 := true;
                for {
                    if !jfirst_N66740 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N66740 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_indexOfGroup = jm_indexOf_1(jgetf_groupWithActionsList(GDWithAllBinaryCollidableBehavior__uget_conditionWIthGroupActions(this)), jr_aget(l_groupInterfaceArray, l_index));
                if jexc != 0 { break; }
                if jt(jb(l_indexOfGroup >= 0)) {
                    l_node = (jm_get_1(jgetf_actionForGroupsList(GDWithAllBinaryCollidableBehavior__uget_conditionWIthGroupActions(this)), l_indexOfGroup));
                    if jexc != 0 { break; }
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
GDWithAllBinaryCollidableBehavior__m_isCollisionInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDWithAllBinaryCollidableBehavior__m_collideInterface_2 :: proc(this: i64, p_ownerLayer: i64, p_collidableInterfaceCompositeInterface: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collidableInterfaceCompositeInterface: i64 = p_collidableInterfaceCompositeInterface;
        ForcedLogUtil__s_log_2(jr_str("No Longer Used"), this);
        if jexc != 0 { return 0; }
    return 0;
}
GDWithAllBinaryCollidableBehavior__m_toString_3 :: proc(this: i64, p_ownerLayer: i64, p_collisionLayer: i64, p_stringBuilder: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
    l_collisionLayer: i64 = p_collisionLayer;
    l_stringBuilder: i64 = p_stringBuilder;
        l_stringUtil: i64 = StringUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(jm_getGroupInterface_0(l_ownerLayer));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67620 := true;
            for {
                if !jfirst_N67620 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67620 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_append_1(l_stringBuilder, jm_toString_1(l_stringUtil, jr_aget(jm_getGroupInterface_0(l_ownerLayer), l_index)));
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
            jfirst_N67832 := true;
            for {
                if !jfirst_N67832 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67832 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_append_1(l_stringBuilder, jm_toString_1(l_stringUtil, jr_aget(jm_getGroupInterface_0(l_collisionLayer), l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        { return jm_toString_0(l_stringBuilder); }
    return 0;
}


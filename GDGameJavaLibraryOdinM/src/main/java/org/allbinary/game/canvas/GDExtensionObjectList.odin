// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.GDWorldImage
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.util.BasicArrayList

// jclass GDExtensionObjectList extends Object
// jfield GDExtensionObjectList layout name objects layers width height scale instances sequence
// jref GDExtensionObjectList name objects layers instances
GDExtensionObjectList__sinit: i64 = 0;
GDExtensionObjectList__clinit :: proc() -> i64 {
    if GDExtensionObjectList__sinit != 0 { return jr_classInitAgain(GDExtensionObjectList__sinit, "org.allbinary.game.canvas.GDExtensionObjectList"); }
    GDExtensionObjectList__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDExtensionObjectList__sinit = 2; }
    return 0;
}
GDExtensionObjectList__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDExtensionObjectList__init_8 :: proc(this: i64, p_layout: i64, p_name: i64, p_objects: i64, p_layers: i64, p_instances: i64, p_width: i64, p_height: i64, p_scale: i64) -> i64 {
    l_layout: i64 = p_layout;
    l_name: i64 = p_name;
    l_objects: i64 = p_objects;
    l_layers: i64 = p_layers;
    l_instances: i64 = p_instances;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_scale: i64 = p_scale;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDExtensionObjectList__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDExtensionObjectList__uset_layout(this, l_layout);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_name(this, l_name);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_objects(this, l_objects);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_layers(this, l_layers);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_instances(this, l_instances);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_width(this, l_width);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_height(this, l_height);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_scale(this, l_scale);
        jr_tpop(jfm);
        GDExtensionObjectList__uset_sequence(this, (jx(jm_size_0(l_instances)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDExtensionObjectList__new_8 :: proc(p_layout: i64, p_name: i64, p_objects: i64, p_layers: i64, p_instances: i64, p_width: i64, p_height: i64, p_scale: i64) -> i64 {
    if GDExtensionObjectList__sinit != 1 { GDExtensionObjectList__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDExtensionObjectList, jsize_GDExtensionObjectList);
    GDExtensionObjectList__init_8(this, p_layout, p_name, p_objects, p_layers, p_instances, p_width, p_height, p_scale);
    if jexc != 0 { return 0; }
    return this;
}
GDExtensionObjectList__m_createGrid_10 :: proc(this: i64, p_state: i64, p_rows: i64, p_columns: i64, p_x: i64, p_y: i64, p_rowSpacing: i64, p_columnSpacing: i64, p_batch: i64, p_layer: i64, p_depth: i64) -> i64 {
    l_state: i64 = p_state;
    l_rows: i64 = p_rows;
    l_columns: i64 = p_columns;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_rowSpacing: i64 = p_rowSpacing;
    l_columnSpacing: i64 = p_columnSpacing;
    l_batch: i64 = p_batch;
    l_layer: i64 = p_layer;
    l_depth: i64 = p_depth;
    jfm := jr_enter();
    jbody: {
        l_stepX: i64 = jd(jf(jl2d(GDExtensionObjectList__uget_width(this))) + jf(l_columnSpacing));
        jr_tpop(jfm);
        l_stepY: i64 = jd(jf(jl2d(GDExtensionObjectList__uget_height(this))) + jf(l_rowSpacing));
        jr_tpop(jfm);
        l_creation: i64 = 0;
        if true {
            l_row: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_row < l_rows)), jfm) { break; }
            if true {
                l_column: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_column = ji(l_column + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_column < l_columns)), jfm) { break; }
                l_item: i64 = jr_own(jm_create_4(this, l_state, jr_d2i((jd(jf(l_x) + jf(jd(jf(jl2d(l_column)) * jf(l_stepX)))))), jr_d2i((jd(jf(l_y) + jf(jd(jf(jl2d(l_row)) * jf(l_stepY)))))), l_layer)); defer jr_ldrop(&l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_item)) or_break jbody), jr_str("RowID"), Integer__s_valueOf_1(ji(l_row + 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_item)) or_break jbody), jr_str("ColumnID"), Integer__s_valueOf_1(ji(l_column + 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_item)) or_break jbody), jr_str("CreationID"), Integer__s_valueOf_1(jr_preinc(&l_creation)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_item)) or_break jbody), jr_str("BatchID"), l_batch);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_depth != 0)), jfm) {
                    jsetf_zOrder(jgetf_gdObject(l_item), ji((jx(jgetf_placementDepthBase(jgetf_gdObject(l_item))) or_break jbody) + l_depth));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_moveDXYZ_3(l_item, 0, 0, ji((jx(jgetf_zOrder(jgetf_gdObject(l_item))) or_break jbody) - (jx(jm_getZP_0(l_item)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateDepth_1(l_state, l_item);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            }
        }
    }
    return 0;
}
GDExtensionObjectList__m_fill_6 :: proc(this: i64, p_state: i64, p_target: i64, p_rowSpacing: i64, p_columnSpacing: i64, p_layer: i64, p_depth: i64) -> i64 {
    l_state: i64 = p_state;
    l_target: i64 = p_target;
    l_rowSpacing: i64 = p_rowSpacing;
    l_columnSpacing: i64 = p_columnSpacing;
    l_layer: i64 = p_layer;
    l_depth: i64 = p_depth;
    jfm := jr_enter();
    jbody: {
        l_stepX: i64 = jd(jf(jl2d(GDExtensionObjectList__uget_width(this))) + jf(l_columnSpacing));
        jr_tpop(jfm);
        l_stepY: i64 = jd(jf(jl2d(GDExtensionObjectList__uget_height(this))) + jf(l_rowSpacing));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jf(l_stepX) <= jf(jd(0.0)))) || jt(jb(jf(l_stepY) <= jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        l_columns: i64 = jr_d2i(Math__s_floor_1(jd(jf(jl2d(jgetf_width(l_target))) / jf(l_stepX))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_rows: i64 = jr_d2i(Math__s_floor_1(jd(jf(jl2d(jgetf_height(l_target))) / jf(l_stepY))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_row: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_row < l_rows)), jfm) { break; }
            if true {
                l_column: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_column = ji(l_column + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_column < l_columns)), jfm) { break; }
                l_item: i64 = jr_own(jm_create_4(this, l_state, ji((jx(jm_X_0(l_target)) or_break jbody) + jr_d2i((jd(jf(jl2d(l_column)) * jf(l_stepX))))), ji((jx(jm_Y_0(l_target)) or_break jbody) + jr_d2i((jd(jf(jl2d(l_row)) * jf(l_stepY))))), l_layer)); defer jr_ldrop(&l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_zOrder(jgetf_gdObject(l_item), ji((jx(jgetf_placementDepthBase(jgetf_gdObject(l_item))) or_break jbody) + l_depth));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_moveDXYZ_3(l_item, 0, 0, ji((jx(jgetf_zOrder(jgetf_gdObject(l_item))) or_break jbody) - (jx(jm_getZP_0(l_item)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateDepth_1(l_state, l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
    }
    return 0;
}
GDExtensionObjectList__m_create_4 :: proc(this: i64, p_state: i64, p_x: i64, p_y: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jm_createSized_7(this, l_state, l_x, l_y, l_layer, GDExtensionObjectList__uget_width(this), GDExtensionObjectList__uget_height(this), (jx(GDObject__sget_NO_SHARED_FRAME()) or_break jbody)), jfm); }
    }
    return 0;
}
GDExtensionObjectList__m_createSized_7 :: proc(this: i64, p_state: i64, p_x: i64, p_y: i64, p_layer: i64, p_width: i64, p_height: i64, p_frame: i64) -> i64 {
    l_state: i64 = p_state;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_layer: i64 = p_layer;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        l_anyType: i64 = jr_own(jm_get_3(GDExtensionObjectList__uget_objects(this), l_width, l_height, GDExtensionObjectList__uget_name(this))); defer jr_ldrop(&l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_sharedFrame(l_anyType, l_frame);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_b_4(l_anyType, jr_str(""), l_x, l_y, (jx(jm_creationDepth_1(l_state, l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_gdLayerName(l_anyType, l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_placementDepthBase(l_anyType, (jx(jm_layerDepthOffset_1(l_state, l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_instance: i64 = jr_own(jm_create_6(GDExtensionObjectList__uget_layers(this), GDExtensionObjectList__uget_layout(this), jr_concat(jr_concat(GDExtensionObjectList__uget_name(this), jr_str("_extension_")), jr_strOfLong(ji(GDExtensionObjectList__uset_sequence(this, ji(GDExtensionObjectList__uget_sequence(this) + 1)) - 1))), l_anyType, GDExtensionObjectList__uget_scale(this), GDExtensionObjectList__uget_scale(this), (jx(GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()) or_break jbody))); defer jr_ldrop(&l_instance);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAllBinaryGameLayerManager_1(l_instance, (jx(jgetf_layerManager(l_state)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(l_instance, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDExtensionObjectList__uget_instances(this), l_instance);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_insert_1((jx(jgetf_layerManager(l_state)) or_break jbody), l_instance);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_instance, jfm); }
    }
    return 0;
}


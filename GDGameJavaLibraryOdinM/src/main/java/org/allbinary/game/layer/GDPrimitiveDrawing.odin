/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// jpackage org.allbinary.game.layer
// jimport java.util.ArrayList
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.vector.ARectangleFilledAnimation
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.util.CircularIndexUtil

// jclass GDPrimitiveDrawing extends Animation
// jfield GDPrimitiveDrawing logUtil animationListArray circularIndexUtil colorAnimationInUseList colorAnimationCacheList aRetangleFilledAnimationInUseList aRetangleFilledAnimationCacheList animationList composite fill outline clearBetweenFrames strokes strokeIndex nextStroke absolute filled fillOpacity outlineSize outlineOpacity
// jref GDPrimitiveDrawing logUtil animationListArray circularIndexUtil colorAnimationInUseList colorAnimationCacheList aRetangleFilledAnimationInUseList aRetangleFilledAnimationCacheList animationList composite strokes
// jprivate GDPrimitiveDrawing paintStrokes_5
GDPrimitiveDrawing__sinit: i64 = 0;
GDPrimitiveDrawing__clinit :: proc() -> i64 {
    if GDPrimitiveDrawing__sinit != 0 { return jr_classInitAgain(GDPrimitiveDrawing__sinit, "org.allbinary.game.layer.GDPrimitiveDrawing"); }
    GDPrimitiveDrawing__sinit = 1;
    Animation__clinit();
    if jexc != 0 { GDPrimitiveDrawing__sinit = 2; }
    return 0;
}
GDPrimitiveDrawing__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    GDPrimitiveDrawing__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_animationListArray(this, jr_arrayOfR([]i64{(jx(BasicArrayListD__new_0()) or_break jbody), (jx(BasicArrayListD__new_0()) or_break jbody), (jx(BasicArrayListD__new_0()) or_break jbody), (jx(BasicArrayListD__new_0()) or_break jbody), (jx(BasicArrayListD__new_0()) or_break jbody), (jx(BasicArrayListD__new_0()) or_break jbody), (jx(BasicArrayListD__new_0()) or_break jbody), (jx(BasicArrayListD__new_0()) or_break jbody), BasicArrayListD__new_0()}));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_circularIndexUtil(this, CircularIndexUtil__s_createInstance_1((jx(jr_alen(GDPrimitiveDrawing__uget_animationListArray(this))) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_colorAnimationInUseList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_colorAnimationCacheList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_aRetangleFilledAnimationInUseList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_aRetangleFilledAnimationCacheList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_animationList(this, jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), ji(jr_alen(GDPrimitiveDrawing__uget_animationListArray(this)) - 1)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_composite(this, jr_newArray(0));
    jr_tpop(jfm);
    GDPrimitiveDrawing__uset_fill(this, 0xffffff);
    jr_tpop(jfm);
    GDPrimitiveDrawing__uset_clearBetweenFrames(this, 1);
    jr_tpop(jfm);
    GDPrimitiveDrawing__uset_strokes(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_filled(this, 1);
    jr_tpop(jfm);
    GDPrimitiveDrawing__uset_fillOpacity(this, 255);
    jr_tpop(jfm);
    GDPrimitiveDrawing__uset_outlineSize(this, 1);
    jr_tpop(jfm);
    GDPrimitiveDrawing__uset_outlineOpacity(this, 255);
    jr_tpop(jfm);
    }
    return 0;
}
GDPrimitiveDrawing__init_0 :: proc(this: i64) -> i64 {
    Animation__init_0(this);
    if jexc != 0 { return 0; }
    return GDPrimitiveDrawing__initFields(this);
}
GDPrimitiveDrawing__new_0 :: proc() -> i64 {
    if GDPrimitiveDrawing__sinit != 1 { GDPrimitiveDrawing__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPrimitiveDrawing, jsize_GDPrimitiveDrawing);
    GDPrimitiveDrawing__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawing__s_over_2 :: proc(p_foreground: i64, p_background: i64) -> i64 {
    if GDPrimitiveDrawing__sinit != 1 { GDPrimitiveDrawing__clinit(); if jexc != 0 { return 0; } }
    l_foreground: i64 = p_foreground;
    l_background: i64 = p_background;
    jfm := jr_enter();
        l_front: i64 = jiushr(l_foreground, 24);
        jr_tpop(jfm);
        l_back: i64 = jidiv(ji((jiushr(l_background, 24)) * (ji(255 - l_front))), 255);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_back == 0)), jfm) {
            { return jr_tv(l_foreground, jfm); }
        }
        l_alpha: i64 = ji(l_front + l_back);
        jr_tpop(jfm);
        l_result: i64 = jishl(l_alpha, 24);
        jr_tpop(jfm);
        if true {
            l_shift: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_shift = ji(l_shift + 8); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_shift <= 16)), jfm) { break; }
            l_channel: i64 = jidiv((ji(ji(((jishr(l_foreground, l_shift) & 255)) * l_front) + ji(((jishr(l_background, l_shift) & 255)) * l_back))), l_alpha);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_result = (l_result | jishl(l_channel, l_shift));
            jr_tpop(jfm);
            }
        }
        { return jr_tv(l_result, jfm); }
    return 0;
}
GDPrimitiveDrawing__m_paintStrokes_5 :: proc(this: i64, p_graphics: i64, p_list: i64, p_start: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_list: i64 = p_list;
    l_start: i64 = p_start;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_end: i64 = l_start;
        l_left: i64 = Integer__sget_MAX_VALUE();
        jr_tpop(jfm);
        l_top: i64 = Integer__sget_MAX_VALUE();
        jr_tpop(jfm);
        l_right: i64 = Integer__sget_MIN_VALUE();
        jr_tpop(jfm);
        l_bottom: i64 = Integer__sget_MIN_VALUE();
        jr_tpop(jfm);
        for jr_tv(jt(jb(jt(jb(l_end < (jx(jm_size_0(l_list)) or_break jbody))) && jt(jb(jisa(jclass((jx(jm_get_1(l_list, l_end)) or_break jbody)), jcid_Stroke))))), jfm) {
            l_stroke: i64 = jr_own(jm_get_1(l_list, l_end)); defer jr_ldrop(&l_stroke);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jgetf_rectangle(l_stroke)) or_break jbody)) || jt(jb((jx(jgetf_outlineAlpha(l_stroke)) or_break jbody) < 255)))) || jt((jb(jt(jb((jx(jgetf_opacity(l_stroke)) or_break jbody) == 255)) && jt(GDPrimitiveDrawing__uget_clearBetweenFrames(this))))))) || jt(jb((jx(jgetf_thickness(l_stroke)) or_break jbody) > 0)))) || jt(jb((jx(jgetf_fill(l_stroke)) or_break jbody) < 0)))), jfm) {
                { break; }
            }
            l_radius: i64 = (jgetf_size(l_stroke) if jt(jgetf_circle(l_stroke)) else jidiv((ji(jgetf_size(l_stroke) + 1)), 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bx: i64 = (jgetf_x1(l_stroke) if jt(jgetf_circle(l_stroke)) else jgetf_x2(l_stroke));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_by: i64 = (jgetf_y1(l_stroke) if jt(jgetf_circle(l_stroke)) else jgetf_y2(l_stroke));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_left = jr_lmin(l_left, ji(ji(l_x + jr_lmin(jgetf_x1(l_stroke), l_bx)) - l_radius));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right = jr_lmax(l_right, ji(ji(ji(l_x + jr_lmax(jgetf_x1(l_stroke), l_bx)) + l_radius) + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top = jr_lmin(l_top, ji(ji(l_y + jr_lmin(jgetf_y1(l_stroke), l_by)) - l_radius));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom = jr_lmax(l_bottom, ji(ji(ji(l_y + jr_lmax(jgetf_y1(l_stroke), l_by)) + l_radius) + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_end = ji(l_end + 1);
        }
        if jr_tv(jt(jb(l_end <= ji(l_start + 1))), jfm) {
            { return jr_tv(l_start, jfm); }
        }
        l_left = jr_lmax(l_left, jm_getClipX_0(l_graphics));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top = jr_lmax(l_top, jm_getClipY_0(l_graphics));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_right = jr_lmin(l_right, ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + jm_getClipWidth_0(l_graphics)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bottom = jr_lmin(l_bottom, ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + jm_getClipHeight_0(l_graphics)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = ji(l_right - l_left);
        jr_tpop(jfm);
        l_height: i64 = ji(l_bottom - l_top);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(l_height <= 0)))), jfm) {
            { return jr_tv(l_end, jfm); }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDPrimitiveDrawing__uget_composite(this))) or_break jbody) < ji(l_width * l_height))), jfm) {
            GDPrimitiveDrawing__uset_composite(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
            jr_tpop(jfm);
        }
        Arrays__s_fill_4(GDPrimitiveDrawing__uget_composite(this), 0, ji(l_width * l_height), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = l_start; jr_tpop(jfm);
            jfirst_9 := true;
            for {
                if !jfirst_9 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_9 = false;
                if !jr_tv(jt(jb(l_i < l_end)), jfm) { break; }
            l_stroke: i64 = jr_own(jm_get_1(l_list, l_i)); defer jr_ldrop(&l_stroke);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_raster_7(l_stroke, GDPrimitiveDrawing__uget_composite(this), l_left, l_top, l_width, l_height, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_drawRGB_8(l_graphics, GDPrimitiveDrawing__uget_composite(this), 0, l_width, l_left, l_top, l_width, l_height, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(l_end, jfm); }
    }
    return 0;
}
GDPrimitiveDrawing__m_drawBand_3 :: proc(this: i64, p_x: i64, p_upper: i64, p_lower: i64) -> i64 {
    l_x: i64 = p_x;
    l_upper: i64 = p_upper;
    l_lower: i64 = p_lower;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(jr_alen(l_x)) or_break jbody) < 2)) || jt(jb(jr_alen(l_x) != (jx(jr_alen(l_upper)) or_break jbody))))) || jt(jb(jr_alen(l_x) != (jx(jr_alen(l_lower)) or_break jbody))))), jfm) {
            { return 0; }
        }
        jm_add_1((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody), (jx(Band__new_4(l_x, l_upper, l_lower, this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPrimitiveDrawing__m_clearShapes_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_clear_0((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDPrimitiveDrawing__uset_strokeIndex(this, GDPrimitiveDrawing__uget_nextStroke(this));
        jr_tpop(jfm);
    }
    return 0;
}
GDPrimitiveDrawing__m_rectangle_4 :: proc(this: i64, p_x: i64, p_y: i64, p_x2: i64, p_y2: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    jfm := jr_enter();
    jbody: {
        jm_draw_6(this, 0, l_x, l_y, l_x2, l_y2, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_rectangle((jx(jm_get_1(GDPrimitiveDrawing__uget_strokes(this), ji(GDPrimitiveDrawing__uget_strokeIndex(this) - 2))) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPrimitiveDrawing__m_color_2 :: proc(this: i64, p_changeFill: i64, p_value: i64) -> i64 {
    l_changeFill: i64 = p_changeFill;
    l_value: i64 = p_value;
    jfm := jr_enter();
        if jr_tv(jt(l_changeFill), jfm) {
            GDPrimitiveDrawing__uset_fill(this, l_value);
            jr_tpop(jfm);
        } else {
            GDPrimitiveDrawing__uset_outline(this, l_value);
            jr_tpop(jfm);
        }
    return 0;
}
GDPrimitiveDrawing__m_draw_6 :: proc(this: i64, p_circle: i64, p_x: i64, p_y: i64, p_endX: i64, p_endY: i64, p_size: i64) -> i64 {
    l_circle: i64 = p_circle;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_endX: i64 = p_endX;
    l_endY: i64 = p_endY;
    l_size: i64 = p_size;
    jfm := jr_enter();
    jbody: {
        for jr_tv(jt(jb((jx(jm_size_0(GDPrimitiveDrawing__uget_strokes(this))) or_break jbody) <= GDPrimitiveDrawing__uget_strokeIndex(this))), jfm) {
            jm_add_1(GDPrimitiveDrawing__uget_strokes(this), (jx(Stroke__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_stroke: i64 = jr_own(jm_get_1(GDPrimitiveDrawing__uget_strokes(this), GDPrimitiveDrawing__uget_strokeIndex(this))); defer jr_ldrop(&l_stroke);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDPrimitiveDrawing__uset_strokeIndex(this, ji(GDPrimitiveDrawing__uget_strokeIndex(this) + 2));
        jr_tpop(jfm);
        jsetf_circle(l_stroke, l_circle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_rectangle(l_stroke, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_outlineAlpha(l_stroke, GDPrimitiveDrawing__uget_outlineOpacity(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_x1(l_stroke, l_x);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_y1(l_stroke, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_x2(l_stroke, l_endX);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_y2(l_stroke, l_endY);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_size(l_stroke, jr_lmax(1, l_size));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_fill(l_stroke, (GDPrimitiveDrawing__uget_fill(this) if jt(GDPrimitiveDrawing__uget_filled(this)) else (-1)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_opacity(l_stroke, GDPrimitiveDrawing__uget_fillOpacity(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_outline(l_stroke, GDPrimitiveDrawing__uget_outline(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_thickness(l_stroke, GDPrimitiveDrawing__uget_outlineSize(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody), l_stroke);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPrimitiveDrawing__m_nextFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot(GDPrimitiveDrawing__uget_clearBetweenFrames(this))), jfm) {
            GDPrimitiveDrawing__uset_animationList(this, (jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody));
            jr_tpop(jfm);
            { return 0; }
        }
        GDPrimitiveDrawing__uset_nextStroke(this, (GDPrimitiveDrawing__uget_nextStroke(this) ~ 1));
        jr_tpop(jfm);
        GDPrimitiveDrawing__uset_strokeIndex(this, GDPrimitiveDrawing__uget_nextStroke(this));
        jr_tpop(jfm);
        GDPrimitiveDrawing__uset_animationList(this, (jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody));
        jr_tpop(jfm);
        jm_next_0(GDPrimitiveDrawing__uget_circularIndexUtil(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addAllList_1(GDPrimitiveDrawing__uget_colorAnimationCacheList(this), GDPrimitiveDrawing__uget_colorAnimationInUseList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPrimitiveDrawing__uget_colorAnimationInUseList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addAllList_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this), GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPrimitiveDrawing__m_addFillColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_size_0(GDPrimitiveDrawing__uget_colorAnimationCacheList(this))) or_break jbody) == 0)), jfm) {
            l_colorAnimation: i64 = jr_own(Animation__new_0()); defer jr_ldrop(&l_colorAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setBasicColorP_1(l_colorAnimation, l_basicColor);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody), l_colorAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_colorAnimationInUseList(this), l_colorAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_colorAnimation: i64 = jr_own(jm_removeAt_1(GDPrimitiveDrawing__uget_colorAnimationCacheList(this), ji((jx(jm_size_0(GDPrimitiveDrawing__uget_colorAnimationCacheList(this))) or_break jbody) - 1))); defer jr_ldrop(&l_colorAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setBasicColorP_1(l_colorAnimation, l_basicColor);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody), l_colorAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_colorAnimationInUseList(this), l_colorAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPrimitiveDrawing__m_addFillRectangle_4 :: proc(this: i64, p_x: i64, p_y: i64, p_x2: i64, p_y2: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_size_0(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this))) or_break jbody) == 0)), jfm) {
            l_rectangleFilledAnimation: i64 = jr_own(ARectangleFilledAnimation__new_0()); defer jr_ldrop(&l_rectangleFilledAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_x(l_rectangleFilledAnimation, l_x);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_y(l_rectangleFilledAnimation, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setWidth_1(l_rectangleFilledAnimation, ji(l_x2 - l_x));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setHeight_1(l_rectangleFilledAnimation, ji(l_y2 - l_y));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody), l_rectangleFilledAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this), l_rectangleFilledAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_rectangleFilledAnimation: i64 = jr_own(jm_removeAt_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this), ji((jx(jm_size_0(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this))) or_break jbody) - 1))); defer jr_ldrop(&l_rectangleFilledAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_x(l_rectangleFilledAnimation, l_x);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_y(l_rectangleFilledAnimation, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setWidth_1(l_rectangleFilledAnimation, ji(l_x2 - l_x));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setHeight_1(l_rectangleFilledAnimation, ji(l_y2 - l_y));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1((jx(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this)))) or_break jbody), l_rectangleFilledAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this), l_rectangleFilledAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPrimitiveDrawing__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_animationList: i64 = jr_own(GDPrimitiveDrawing__uget_animationList(this)); defer jr_ldrop(&l_animationList);
        jr_tpop(jfm);
        l_size: i64 = jm_size_0(l_animationList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_15 := true;
            for {
                if !jfirst_15 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_15 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(l_animationList, l_index)) or_break jbody)), jcid_Stroke))), jfm) {
                l_end: i64 = jm_paintStrokes_5(this, l_graphics, l_animationList, l_index, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_end > l_index)), jfm) {
                    l_index = ji(l_end - 1);
                    jr_tpop(jfm);
                    { continue; }
                }
            }
            jm_paintXY_3(((jx(jm_get_1(l_animationList, l_index)) or_break jbody)), l_graphics, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDPrimitiveDrawing__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    jfm := jr_enter();
        l_animationList: i64 = jr_own(GDPrimitiveDrawing__uget_animationList(this)); defer jr_ldrop(&l_animationList);
        jr_tpop(jfm);
        l_size: i64 = jm_size_0(l_animationList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_animation: i64 = 0; defer jr_ldrop(&l_animation);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_16 := true;
            for {
                if !jfirst_16 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_16 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_animation, jm_get_1(l_animationList, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_paintThreedXYZ_4(l_animation, l_graphics, l_x, l_y, l_z);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    return 0;
}

// jclass Stroke extends Animation
// jfield Stroke x1 y1 x2 y2 size fill outline thickness opacity circle rectangle outlineAlpha pixels
// jref Stroke pixels
// jouter Stroke GDPrimitiveDrawing
// jprivate Stroke paintWithOutline_5
// jprivate Stroke paintFill_5
// jprivate Stroke raster_7
Stroke__sinit: i64 = 0;
Stroke__clinit :: proc() -> i64 {
    if Stroke__sinit != 0 { return jr_classInitAgain(Stroke__sinit, "org.allbinary.game.layer.GDPrimitiveDrawing$Stroke"); }
    Stroke__sinit = 1;
    Animation__clinit();
    if jexc != 0 { Stroke__sinit = 2; }
    return 0;
}
Stroke__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Stroke__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
Stroke__init_0 :: proc(this: i64) -> i64 {
    Animation__init_0(this);
    if jexc != 0 { return 0; }
    return Stroke__initFields(this);
}
Stroke__new_0 :: proc() -> i64 {
    if Stroke__sinit != 1 { Stroke__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Stroke, jsize_Stroke);
    Stroke__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Stroke__m_paintWithOutline_5 :: proc(this: i64, p_graphics: i64, p_ax: i64, p_ay: i64, p_bx: i64, p_by: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_ax: i64 = p_ax;
    l_ay: i64 = p_ay;
    l_bx: i64 = p_bx;
    l_by: i64 = p_by;
    jfm := jr_enter();
    jbody: {
            l_sizeRadius: i64 = (jd(0.0) if jt(Stroke__uget_rectangle(this)) else ((jl2d(Stroke__uget_size(this)) if jt(Stroke__uget_circle(this)) else jd(jf(jl2d(Stroke__uget_size(this))) * jf(jd(0.5))))));
            jr_tpop(jfm);
            l_extent: i64 = ji(jr_d2i(Math__s_ceil_1(l_sizeRadius)) + Stroke__uget_thickness(this));
            jr_tpop(jfm);
            l_minX: i64 = jr_lmin(l_ax, l_bx);
            jr_tpop(jfm);
            l_minY: i64 = jr_lmin(l_ay, l_by);
            jr_tpop(jfm);
            l_maxX: i64 = jr_lmax(l_ax, l_bx);
            jr_tpop(jfm);
            l_maxY: i64 = jr_lmax(l_ay, l_by);
            jr_tpop(jfm);
            l_left: i64 = jr_lmax(jm_getClipX_0(l_graphics), ji(l_minX - l_extent));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = jr_lmax(jm_getClipY_0(l_graphics), ji(l_minY - l_extent));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right: i64 = jr_lmin(ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + jm_getClipWidth_0(l_graphics)), ji(ji(l_maxX + l_extent) + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom: i64 = jr_lmin(ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + jm_getClipHeight_0(l_graphics)), ji(ji(l_maxY + l_extent) + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_width: i64 = ji(l_right - l_left);
            jr_tpop(jfm);
            l_height: i64 = ji(l_bottom - l_top);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(l_height <= 0)))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jb((jx(jr_alen(Stroke__uget_pixels(this))) or_break jbody) < ji(l_width * l_height))), jfm) {
                Stroke__uset_pixels(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
                jr_tpop(jfm);
            }
            l_inside: i64 = (0 if jt(jb(Stroke__uget_fill(this) < 0)) else ((jishl(Stroke__uget_opacity(this), 24)) | ((Stroke__uget_fill(this) & 0xffffff))));
            jr_tpop(jfm);
            l_outside: i64 = (0 if jt(jb(Stroke__uget_outline(this) < 0)) else ((jishl(Stroke__uget_outlineAlpha(this), 24)) | ((Stroke__uget_outline(this) & 0xffffff))));
            jr_tpop(jfm);
            l_dx: i64 = jl2d(ji(l_bx - l_ax));
            jr_tpop(jfm);
            l_dy: i64 = jl2d(ji(l_by - l_ay));
            jr_tpop(jfm);
            l_length: i64 = jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))));
            jr_tpop(jfm);
            l_edge: i64 = jd(jf(l_sizeRadius) + jf(jl2d(Stroke__uget_thickness(this))));
            jr_tpop(jfm);
            l_index: i64 = 0;
            if true {
                l_row: i64 = l_top; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_row < l_bottom)), jfm) { break; }
                if true {
                    l_col: i64 = l_left; jr_tpop(jfm);
                    jfirst_2 := true;
                    for {
                        if !jfirst_2 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_2 = false;
                        if !jr_tv(jt(jb(l_col < l_right)), jfm) { break; }
                    if jr_tv(jt(Stroke__uget_rectangle(this)), jfm) {
                        l_distance: i64 = jr_lmax(jr_lmax(ji(l_minX - l_col), ji(ji(l_col - l_maxX) + 1)), jr_lmax(ji(l_minY - l_row), ji(ji(l_row - l_maxY) + 1)));
                        jr_tpop(jfm);
                        jr_aset(Stroke__uget_pixels(this), jr_postinc(&l_index), (l_inside if jt(jb(l_distance <= 0)) else (l_outside if jt(jb(l_distance <= Stroke__uget_thickness(this))) else 0)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        l_s: i64 = (jd(0.0) if jt(jb(jf(l_length) == jf(jd(0.0)))) else jr_dmin(jd(1.0), jr_dmax(jd(0.0), jd(jf((jd(jf(jd(jf(jl2d((ji(l_col - l_ax)))) * jf(l_dx))) + jf(jd(jf(jl2d((ji(l_row - l_ay)))) * jf(l_dy)))))) / jf(l_length)))));
                        jr_tpop(jfm);
                        l_x: i64 = jd(jf(jl2d(ji(l_col - l_ax))) - jf(jd(jf(l_s) * jf(l_dx))));
                        jr_tpop(jfm);
                        l_y: i64 = jd(jf(jl2d(ji(l_row - l_ay))) - jf(jd(jf(l_s) * jf(l_dy))));
                        jr_tpop(jfm);
                        l_square: i64 = jd(jf(jd(jf(l_x) * jf(l_x))) + jf(jd(jf(l_y) * jf(l_y))));
                        jr_tpop(jfm);
                        jr_aset(Stroke__uget_pixels(this), jr_postinc(&l_index), (l_inside if jt(jb(jf(l_square) <= jf(jd(jf(l_sizeRadius) * jf(l_sizeRadius))))) else (l_outside if jt(jb(jf(l_square) <= jf(jd(jf(l_edge) * jf(l_edge))))) else 0)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
                }
            }
            jm_drawRGB_8(l_graphics, Stroke__uget_pixels(this), 0, l_width, l_left, l_top, l_width, l_height, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Stroke__m_paintFill_5 :: proc(this: i64, p_graphics: i64, p_ax: i64, p_ay: i64, p_bx: i64, p_by: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_ax: i64 = p_ax;
    l_ay: i64 = p_ay;
    l_bx: i64 = p_bx;
    l_by: i64 = p_by;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(jt(jb(Stroke__uget_opacity(this) == 0)) || jt(jb(Stroke__uget_fill(this) < 0)))), jfm) {
                { return 0; }
            }
            l_radius: i64 = (Stroke__uget_size(this) if jt(Stroke__uget_circle(this)) else jidiv((ji(Stroke__uget_size(this) + 1)), 2));
            jr_tpop(jfm);
            l_left: i64 = jr_lmax(jm_getClipX_0(l_graphics), ji(jr_lmin(l_ax, l_bx) - l_radius));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = jr_lmax(jm_getClipY_0(l_graphics), ji(jr_lmin(l_ay, l_by) - l_radius));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right: i64 = jr_lmin(ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + jm_getClipWidth_0(l_graphics)), ji(ji(jr_lmax(l_ax, l_bx) + l_radius) + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom: i64 = jr_lmin(ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + jm_getClipHeight_0(l_graphics)), ji(ji(jr_lmax(l_ay, l_by) + l_radius) + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_width: i64 = ji(l_right - l_left);
            jr_tpop(jfm);
            l_height: i64 = ji(l_bottom - l_top);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(l_height <= 0)))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jb((jx(jr_alen(Stroke__uget_pixels(this))) or_break jbody) < ji(l_width * l_height))), jfm) {
                Stroke__uset_pixels(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
                jr_tpop(jfm);
            }
            Arrays__s_fill_4(Stroke__uget_pixels(this), 0, ji(l_width * l_height), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_raster_7(this, Stroke__uget_pixels(this), l_left, l_top, l_width, l_height, ji(l_ax - Stroke__uget_x1(this)), ji(l_ay - Stroke__uget_y1(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_drawRGB_8(l_graphics, Stroke__uget_pixels(this), 0, l_width, l_left, l_top, l_width, l_height, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Stroke__m_raster_7 :: proc(this: i64, p_buffer: i64, p_minX: i64, p_minY: i64, p_width: i64, p_height: i64, p_originX: i64, p_originY: i64) -> i64 {
    l_buffer: i64 = jr_own(p_buffer); defer jr_ldrop(&l_buffer);
    l_minX: i64 = p_minX;
    l_minY: i64 = p_minY;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(jt(jb(Stroke__uget_opacity(this) == 0)) || jt(jb(Stroke__uget_fill(this) < 0)))), jfm) {
                { return 0; }
            }
            l_ax: i64 = ji(l_originX + Stroke__uget_x1(this));
            jr_tpop(jfm);
            l_ay: i64 = ji(l_originY + Stroke__uget_y1(this));
            jr_tpop(jfm);
            l_bx: i64 = (l_ax if jt(Stroke__uget_circle(this)) else ji(l_originX + Stroke__uget_x2(this)));
            jr_tpop(jfm);
            l_by: i64 = (l_ay if jt(Stroke__uget_circle(this)) else ji(l_originY + Stroke__uget_y2(this)));
            jr_tpop(jfm);
            l_radius: i64 = (Stroke__uget_size(this) if jt(Stroke__uget_circle(this)) else jidiv((ji(Stroke__uget_size(this) + 1)), 2));
            jr_tpop(jfm);
            l_left: i64 = jr_lmax(l_minX, ji(jr_lmin(l_ax, l_bx) - l_radius));
            jr_tpop(jfm);
            l_top: i64 = jr_lmax(l_minY, ji(jr_lmin(l_ay, l_by) - l_radius));
            jr_tpop(jfm);
            l_right: i64 = jr_lmin(ji(l_minX + l_width), ji(ji(jr_lmax(l_ax, l_bx) + l_radius) + 1));
            jr_tpop(jfm);
            l_bottom: i64 = jr_lmin(ji(l_minY + l_height), ji(ji(jr_lmax(l_ay, l_by) + l_radius) + 1));
            jr_tpop(jfm);
            l_color: i64 = ((jishl(Stroke__uget_opacity(this), 24)) | ((Stroke__uget_fill(this) & 0xffffff)));
            jr_tpop(jfm);
            l_dx: i64 = jl2d(ji(l_bx - l_ax));
            jr_tpop(jfm);
            l_dy: i64 = jl2d(ji(l_by - l_ay));
            jr_tpop(jfm);
            l_length: i64 = jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))));
            jr_tpop(jfm);
            l_extent: i64 = (jl2d(Stroke__uget_size(this)) if jt(Stroke__uget_circle(this)) else jd(jf(jl2d(Stroke__uget_size(this))) * jf(jd(0.5))));
            jr_tpop(jfm);
            if true {
                l_row: i64 = l_top; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_row < l_bottom)), jfm) { break; }
                l_index: i64 = ji(ji(ji((ji(l_row - l_minY)) * l_width) + l_left) - l_minX);
                jr_tpop(jfm);
                if true {
                    l_col: i64 = l_left; jr_tpop(jfm);
                    jfirst_4 := true;
                    for {
                        if !jfirst_4 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_4 = false;
                        if !jr_tv(jt(jb(l_col < l_right)), jfm) { break; }
                    l_t: i64 = (jd(0.0) if jt(jb(jf(l_length) == jf(jd(0.0)))) else jr_dmax(jd(0.0), jr_dmin(jd(1.0), jd(jf((jd(jf(jd(jf(jl2d((ji(l_col - l_ax)))) * jf(l_dx))) + jf(jd(jf(jl2d((ji(l_row - l_ay)))) * jf(l_dy)))))) / jf(l_length)))));
                    jr_tpop(jfm);
                    l_x: i64 = jd(jf(jl2d(ji(l_col - l_ax))) - jf(jd(jf(l_t) * jf(l_dx))));
                    jr_tpop(jfm);
                    l_y: i64 = jd(jf(jl2d(ji(l_row - l_ay))) - jf(jd(jf(l_t) * jf(l_dy))));
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(jf(jd(jf(jd(jf(l_x) * jf(l_x))) + jf(jd(jf(l_y) * jf(l_y))))) <= jf(jd(jf(l_extent) * jf(l_extent))))), jfm) {
                        jr_aset(l_buffer, l_index, (jx(GDPrimitiveDrawing__s_over_2(l_color, (jx(jr_aget(l_buffer, l_index)) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    l_index = ji(l_index + 1);
                    }
                }
                }
            }
    }
    return 0;
}
Stroke__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
            l_ax: i64 = ji(l_x + Stroke__uget_x1(this));
            jr_tpop(jfm);
            l_ay: i64 = ji(l_y + Stroke__uget_y1(this));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(Stroke__uget_rectangle(this)) || jt(jb(Stroke__uget_outlineAlpha(this) < 255)))), jfm) {
                jm_paintWithOutline_5(this, l_graphics, l_ax, l_ay, (l_ax if jt(Stroke__uget_circle(this)) else ji(l_x + Stroke__uget_x2(this))), (l_ay if jt(Stroke__uget_circle(this)) else ji(l_y + Stroke__uget_y2(this))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            if jr_tv(jt(jb(Stroke__uget_opacity(this) < 255)), jfm) {
                jm_paintFill_5(this, l_graphics, l_ax, l_ay, (l_ax if jt(Stroke__uget_circle(this)) else ji(l_x + Stroke__uget_x2(this))), (l_ay if jt(Stroke__uget_circle(this)) else ji(l_y + Stroke__uget_y2(this))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(Stroke__uget_circle(this)), jfm) {
                if jr_tv(jt(jb(jt(jb(Stroke__uget_fill(this) >= 0)) && jt(jb(Stroke__uget_opacity(this) == 255)))), jfm) {
                    jm_setColor_1(l_graphics, (ji(0xff000000) | Stroke__uget_fill(this)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_fillArc_6(l_graphics, ji(l_ax - Stroke__uget_size(this)), ji(l_ay - Stroke__uget_size(this)), ji(2 * Stroke__uget_size(this)), ji(2 * Stroke__uget_size(this)), 0, 360);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb(Stroke__uget_outline(this) >= 0)), jfm) {
                    jm_setColor_1(l_graphics, (ji(0xff000000) | Stroke__uget_outline(this)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_i: i64 = 0; jr_tpop(jfm);
                        jfirst_5 := true;
                        for {
                            if !jfirst_5 {
                                l_i = ji(l_i + 1); jr_tpop(jfm);
                            }
                            jfirst_5 = false;
                            if !jr_tv(jt(jb(l_i < Stroke__uget_thickness(this))), jfm) { break; }
                        l_radius: i64 = ji(Stroke__uget_size(this) + l_i);
                        jr_tpop(jfm);
                        jm_drawArc_6(l_graphics, ji(l_ax - l_radius), ji(l_ay - l_radius), ji(2 * l_radius), ji(2 * l_radius), 0, 360);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                }
                { return 0; }
            }
            l_bx: i64 = ji(l_x + Stroke__uget_x2(this));
            jr_tpop(jfm);
            l_by: i64 = ji(l_y + Stroke__uget_y2(this));
            jr_tpop(jfm);
            l_horizontal: i64 = jb(jr_iabs(ji(l_bx - l_ax)) >= jr_iabs(ji(l_by - l_ay)));
            jr_tpop(jfm);
            l_first: i64 = ji(0 - (jidiv(Stroke__uget_size(this), 2)));
            jr_tpop(jfm);
            if true {
                l_index: i64 = ji(0 - Stroke__uget_thickness(this)); jr_tpop(jfm);
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(l_index < ji(Stroke__uget_size(this) + Stroke__uget_thickness(this)))), jfm) { break; }
                if jr_tv(jt(jb(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index < Stroke__uget_size(this))))) && jt(jb(Stroke__uget_opacity(this) < 255)))), jfm) {
                    { continue; }
                }
                l_color: i64 = (Stroke__uget_outline(this) if jt(jb(jt(jb(l_index < 0)) || jt(jb(l_index >= Stroke__uget_size(this))))) else Stroke__uget_fill(this));
                jr_tpop(jfm);
                if jr_tv(jt(jb(l_color < 0)), jfm) {
                    { continue; }
                }
                jm_setColor_1(l_graphics, (ji(0xff000000) | l_color));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dx: i64 = (0 if jt(l_horizontal) else ji(l_first + l_index));
                jr_tpop(jfm);
                l_dy: i64 = (ji(l_first + l_index) if jt(l_horizontal) else 0);
                jr_tpop(jfm);
                jm_drawLine_4(l_graphics, ji(l_ax + l_dx), ji(l_ay + l_dy), ji(l_bx + l_dx), ji(l_by + l_dy));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
    return 0;
}

// jclass Band extends Animation
// jfield Band x upper lower fill outline thickness
// jref Band x upper lower
// jouter Band GDPrimitiveDrawing
Band__sinit: i64 = 0;
Band__clinit :: proc() -> i64 {
    if Band__sinit != 0 { return jr_classInitAgain(Band__sinit, "org.allbinary.game.layer.GDPrimitiveDrawing$Band"); }
    Band__sinit = 1;
    Animation__clinit();
    if jexc != 0 { Band__sinit = 2; }
    return 0;
}
Band__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Band__init_4 :: proc(this: i64, p_x: i64, p_upper: i64, p_lower: i64, p_painter: i64) -> i64 {
    l_x: i64 = p_x;
    l_upper: i64 = p_upper;
    l_lower: i64 = p_lower;
    l_painter: i64 = p_painter;
    Animation__init_0(this);
    if jexc != 0 { return 0; }
    Band__initFields(this);
    jfm := jr_enter();
    jbody: {
            Band__uset_x(this, l_x);
            jr_tpop(jfm);
            Band__uset_upper(this, l_upper);
            jr_tpop(jfm);
            Band__uset_lower(this, l_lower);
            jr_tpop(jfm);
            Band__uset_fill(this, ((jx(jgetf_fill(l_painter)) or_break jbody) if jt(jb(jt((jx(jgetf_filled(l_painter)) or_break jbody)) && jt(jb((jx(jgetf_fillOpacity(l_painter)) or_break jbody) > 0)))) else (-1)));
            jr_tpop(jfm);
            Band__uset_outline(this, ((jx(jgetf_outline(l_painter)) or_break jbody) if jt(jb((jx(jgetf_outlineOpacity(l_painter)) or_break jbody) > 0)) else (-1)));
            jr_tpop(jfm);
            Band__uset_thickness(this, (jx(jgetf_outlineSize(l_painter)) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Band__new_4 :: proc(p_x: i64, p_upper: i64, p_lower: i64, p_painter: i64) -> i64 {
    if Band__sinit != 1 { Band__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Band, jsize_Band);
    Band__init_4(this, p_x, p_upper, p_lower, p_painter);
    if jexc != 0 { return 0; }
    return this;
}
Band__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_left: i64, p_top: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(Band__uget_fill(this) >= 0)), jfm) {
                jm_setColor_1(l_graphics, (ji(0xff000000) | Band__uget_fill(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_min: i64 = ji(jm_getClipX_0(l_graphics) - l_left);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_max: i64 = ji(l_min + jm_getClipWidth_0(l_graphics));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_i: i64 = 1; jr_tpop(jfm);
                    jfirst_10 := true;
                    for {
                        if !jfirst_10 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_10 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(Band__uget_x(this))) or_break jbody))), jfm) { break; }
                    l_start: i64 = jr_aget(Band__uget_x(this), ji(l_i - 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_width: i64 = ji(jr_aget(Band__uget_x(this), l_i) - l_start);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_end: i64 = jr_lmin(l_max, jr_aget(Band__uget_x(this), l_i));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_column: i64 = jr_lmax(l_min, l_start); jr_tpop(jfm);
                        jfirst_11 := true;
                        for {
                            if !jfirst_11 {
                                l_column = ji(l_column + 1); jr_tpop(jfm);
                            }
                            jfirst_11 = false;
                            if !jr_tv(jt(jb(l_column < l_end)), jfm) { break; }
                        l_fraction: i64 = jd(jf(jl2d((ji(l_column - l_start)))) / jf(jl2d(l_width)));
                        jr_tpop(jfm);
                        l_a: i64 = ji(jr_aget(Band__uget_upper(this), ji(l_i - 1)) + ji(Math__s_round_1(jd(jf(l_fraction) * jf(jl2d((ji(jr_aget(Band__uget_upper(this), l_i) - jr_aget(Band__uget_upper(this), ji(l_i - 1))))))))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_b: i64 = ji(jr_aget(Band__uget_lower(this), ji(l_i - 1)) + ji(Math__s_round_1(jd(jf(l_fraction) * jf(jl2d((ji(jr_aget(Band__uget_lower(this), l_i) - jr_aget(Band__uget_lower(this), ji(l_i - 1))))))))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_drawLine_4(l_graphics, ji(l_left + l_column), ji(l_top + l_a), ji(l_left + l_column), ji(l_top + l_b));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    }
                }
            }
            if jr_tv(jt(jb(Band__uget_outline(this) < 0)), jfm) {
                { return 0; }
            }
            jm_setColor_1(l_graphics, (ji(0xff000000) | Band__uget_outline(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_offset: i64 = 0; jr_tpop(jfm);
                jfirst_12 := true;
                for {
                    if !jfirst_12 {
                        l_offset = ji(l_offset + 1); jr_tpop(jfm);
                    }
                    jfirst_12 = false;
                    if !jr_tv(jt(jb(l_offset < Band__uget_thickness(this))), jfm) { break; }
                if true {
                    l_i: i64 = 1; jr_tpop(jfm);
                    jfirst_13 := true;
                    for {
                        if !jfirst_13 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_13 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(Band__uget_x(this))) or_break jbody))), jfm) { break; }
                    jm_drawLine_4(l_graphics, ji(l_left + jr_aget(Band__uget_x(this), ji(l_i - 1))), ji(ji(l_top + jr_aget(Band__uget_upper(this), ji(l_i - 1))) - l_offset), ji(l_left + jr_aget(Band__uget_x(this), l_i)), ji(ji(l_top + (jx(jr_aget(Band__uget_upper(this), l_i)) or_break jbody)) - l_offset));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_drawLine_4(l_graphics, ji(l_left + jr_aget(Band__uget_x(this), ji(l_i - 1))), ji(ji(l_top + jr_aget(Band__uget_lower(this), ji(l_i - 1))) + l_offset), ji(l_left + jr_aget(Band__uget_x(this), l_i)), ji(ji(l_top + (jx(jr_aget(Band__uget_lower(this), l_i)) or_break jbody)) + l_offset));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                l_last: i64 = ji(jr_alen(Band__uget_x(this)) - 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_drawLine_4(l_graphics, ji(ji(l_left + jr_aget(Band__uget_x(this), l_last)) + l_offset), ji(l_top + jr_aget(Band__uget_upper(this), l_last)), ji(ji(l_left + jr_aget(Band__uget_x(this), l_last)) + l_offset), ji(l_top + (jx(jr_aget(Band__uget_lower(this), l_last)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
    }
    return 0;
}


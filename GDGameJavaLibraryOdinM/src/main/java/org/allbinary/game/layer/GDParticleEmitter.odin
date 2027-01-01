// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.Arrays
// jimport java.util.Random
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image

// jclass GDParticleEmitter extends Object
// jfield GDParticleEmitter particles random count remaining credit flow autoDestroy radius angle arc force forceRange lifetime lifeRange gravityX gravityY start end additive line width height initialSize sizeChange texture textureWidth textureHeight pixels disk minSpin spinRange
// jref GDParticleEmitter particles random start end texture pixels
// jprivate GDParticleEmitter emit_0
// jprivate GDParticleEmitter channel_2
// jprivate GDParticleEmitter blend_5
GDParticleEmitter__sinit: i64 = 0;
GDParticleEmitter__clinit :: proc() -> i64 {
    if GDParticleEmitter__sinit != 0 { return jr_classInitAgain(GDParticleEmitter__sinit, "org.allbinary.game.layer.GDParticleEmitter"); }
    GDParticleEmitter__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDParticleEmitter__sinit = 2; }
    return 0;
}
GDParticleEmitter__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDParticleEmitter__uset_random(this, Random__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDParticleEmitter__uset_texture(this, jr_arrayOf([]i64{(-1)}));
    jr_tpop(jfm);
    GDParticleEmitter__uset_textureWidth(this, 1);
    jr_tpop(jfm);
    GDParticleEmitter__uset_textureHeight(this, 1);
    jr_tpop(jfm);
    GDParticleEmitter__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDParticleEmitter__init_22 :: proc(this: i64, p_capacity: i64, p_tank: i64, p_flow: i64, p_autoDestroy: i64, p_radius: i64, p_fromAngle: i64, p_toAngle: i64, p_minForce: i64, p_maxForce: i64, p_minLife: i64, p_maxLife: i64, p_gravityX: i64, p_gravityY: i64, p_start: i64, p_end: i64, p_additive: i64, p_line: i64, p_width: i64, p_height: i64, p_initialSize: i64, p_finalSize: i64, p_resource: i64) -> i64 {
    l_capacity: i64 = p_capacity;
    l_tank: i64 = p_tank;
    l_flow: i64 = p_flow;
    l_autoDestroy: i64 = p_autoDestroy;
    l_radius: i64 = p_radius;
    l_fromAngle: i64 = p_fromAngle;
    l_toAngle: i64 = p_toAngle;
    l_minForce: i64 = p_minForce;
    l_maxForce: i64 = p_maxForce;
    l_minLife: i64 = p_minLife;
    l_maxLife: i64 = p_maxLife;
    l_gravityX: i64 = p_gravityX;
    l_gravityY: i64 = p_gravityY;
    l_start: i64 = p_start;
    l_end: i64 = p_end;
    l_additive: i64 = p_additive;
    l_line: i64 = p_line;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_initialSize: i64 = p_initialSize;
    l_finalSize: i64 = p_finalSize;
    l_resource: i64 = p_resource;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDParticleEmitter__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDParticleEmitter__uset_particles(this, (jx(jr_newArrayR(jr_lmax(1, l_capacity))) or_break jbody));
        jr_tpop(jfm);
        GDParticleEmitter__uset_flow(this, l_flow);
        jr_tpop(jfm);
        GDParticleEmitter__uset_autoDestroy(this, l_autoDestroy);
        jr_tpop(jfm);
        GDParticleEmitter__uset_radius(this, l_radius);
        jr_tpop(jfm);
        GDParticleEmitter__uset_angle(this, l_fromAngle);
        jr_tpop(jfm);
        GDParticleEmitter__uset_arc(this, jd(jf(l_toAngle) - jf(l_fromAngle)));
        jr_tpop(jfm);
        GDParticleEmitter__uset_force(this, l_minForce);
        jr_tpop(jfm);
        GDParticleEmitter__uset_forceRange(this, jd(jf(l_maxForce) - jf(l_minForce)));
        jr_tpop(jfm);
        GDParticleEmitter__uset_lifetime(this, l_minLife);
        jr_tpop(jfm);
        GDParticleEmitter__uset_lifeRange(this, jd(jf(l_maxLife) - jf(l_minLife)));
        jr_tpop(jfm);
        GDParticleEmitter__uset_gravityX(this, l_gravityX);
        jr_tpop(jfm);
        GDParticleEmitter__uset_gravityY(this, l_gravityY);
        jr_tpop(jfm);
        GDParticleEmitter__uset_start(this, l_start);
        jr_tpop(jfm);
        GDParticleEmitter__uset_end(this, l_end);
        jr_tpop(jfm);
        GDParticleEmitter__uset_additive(this, l_additive);
        jr_tpop(jfm);
        GDParticleEmitter__uset_line(this, l_line);
        jr_tpop(jfm);
        GDParticleEmitter__uset_width(this, l_width);
        jr_tpop(jfm);
        GDParticleEmitter__uset_height(this, l_height);
        jr_tpop(jfm);
        GDParticleEmitter__uset_initialSize(this, jd(jf(l_initialSize) * jf(jd(0.01))));
        jr_tpop(jfm);
        GDParticleEmitter__uset_sizeChange(this, jd(jf((jd(jf(l_finalSize) - jf(l_initialSize)))) * jf(jd(0.01))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jnot(l_line)) && jt(jnot((jx(jm_isEmpty_0(l_resource)) or_break jbody))))), jfm) {
            l_image: i64 = jr_own(GDWorldImage__s_load_1(l_resource)); defer jr_ldrop(&l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDParticleEmitter__uset_textureWidth(this, (jx(jm_getWidth_0(l_image)) or_break jbody));
            jr_tpop(jfm);
            GDParticleEmitter__uset_textureHeight(this, (jx(jm_getHeight_0(l_image)) or_break jbody));
            jr_tpop(jfm);
            GDParticleEmitter__uset_texture(this, (jx(jr_newArray(ji(GDParticleEmitter__uget_textureWidth(this) * GDParticleEmitter__uget_textureHeight(this)))) or_break jbody));
            jr_tpop(jfm);
            jm_getRGB_7(l_image, GDParticleEmitter__uget_texture(this), 0, GDParticleEmitter__uget_textureWidth(this), 0, 0, GDParticleEmitter__uget_textureWidth(this), GDParticleEmitter__uget_textureHeight(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDParticleEmitter__uset_remaining(this, l_tank);
        jr_tpop(jfm);
    }
    return 0;
}
GDParticleEmitter__new_22 :: proc(p_capacity: i64, p_tank: i64, p_flow: i64, p_autoDestroy: i64, p_radius: i64, p_fromAngle: i64, p_toAngle: i64, p_minForce: i64, p_maxForce: i64, p_minLife: i64, p_maxLife: i64, p_gravityX: i64, p_gravityY: i64, p_start: i64, p_end: i64, p_additive: i64, p_line: i64, p_width: i64, p_height: i64, p_initialSize: i64, p_finalSize: i64, p_resource: i64) -> i64 {
    if GDParticleEmitter__sinit != 1 { GDParticleEmitter__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDParticleEmitter, jsize_GDParticleEmitter);
    GDParticleEmitter__init_22(this, p_capacity, p_tank, p_flow, p_autoDestroy, p_radius, p_fromAngle, p_toAngle, p_minForce, p_maxForce, p_minLife, p_maxLife, p_gravityX, p_gravityY, p_start, p_end, p_additive, p_line, p_width, p_height, p_initialSize, p_finalSize, p_resource);
    if jexc != 0 { return 0; }
    return this;
}
GDParticleEmitter__m_configureRendering_3 :: proc(this: i64, p_disk: i64, p_minSpin: i64, p_maxSpin: i64) -> i64 {
    l_disk: i64 = p_disk;
    l_minSpin: i64 = p_minSpin;
    l_maxSpin: i64 = p_maxSpin;
    jfm := jr_enter();
        GDParticleEmitter__uset_disk(this, l_disk);
        jr_tpop(jfm);
        GDParticleEmitter__uset_minSpin(this, Math__s_toRadians_1(l_minSpin));
        jr_tpop(jfm);
        GDParticleEmitter__uset_spinRange(this, Math__s_toRadians_1(jd(jf(l_maxSpin) - jf(l_minSpin))));
        jr_tpop(jfm);
    return 0;
}
GDParticleEmitter__m_size_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDParticleEmitter__uget_count(this), jfm); }
    return 0;
}
GDParticleEmitter__m_emit_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_aget(GDParticleEmitter__uget_particles(this), GDParticleEmitter__uget_count(this))) or_break jbody) == 0)), jfm) {
            jr_aset(GDParticleEmitter__uget_particles(this), GDParticleEmitter__uget_count(this), (jx(Particle__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_particle: i64 = jr_own(jr_aget(GDParticleEmitter__uget_particles(this), ji(GDParticleEmitter__uset_count(this, ji(GDParticleEmitter__uget_count(this) + 1)) - 1))); defer jr_ldrop(&l_particle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_direction: i64 = Math__s_toRadians_1(jd(jf(GDParticleEmitter__uget_angle(this)) + jf(jd(jf(GDParticleEmitter__uget_arc(this)) * jf(jm_nextDouble_0(GDParticleEmitter__uget_random(this)))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_speed: i64 = jd(jf(GDParticleEmitter__uget_force(this)) + jf(jd(jf(GDParticleEmitter__uget_forceRange(this)) * jf(jm_nextDouble_0(GDParticleEmitter__uget_random(this))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_distance: i64 = jd(jf(GDParticleEmitter__uget_radius(this)) * jf(Math__s_sqrt_1(jm_nextDouble_0(GDParticleEmitter__uget_random(this)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bearing: i64 = jd(jf(jd(jf(jm_nextDouble_0(GDParticleEmitter__uget_random(this))) * jf(jd(2.0)))) * jf(Math__sget_PI()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_x(l_particle, jd(jf(l_distance) * jf(Math__s_cos_1(l_bearing))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_y(l_particle, jd(jf(l_distance) * jf(Math__s_sin_1(l_bearing))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vx(l_particle, jd(jf(l_speed) * jf(Math__s_cos_1(l_direction))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vy(l_particle, jd(jf(l_speed) * jf(Math__s_sin_1(l_direction))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_age(l_particle, jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_spin(l_particle, jd(jf(GDParticleEmitter__uget_minSpin(this)) + jf(jd(jf(GDParticleEmitter__uget_spinRange(this)) * jf((jx(jm_nextDouble_0(GDParticleEmitter__uget_random(this))) or_break jbody))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_bearing(l_particle, l_direction);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_life(l_particle, jr_dmax(jd(0.001), jd(jf(GDParticleEmitter__uget_lifetime(this)) + jf(jd(jf(GDParticleEmitter__uget_lifeRange(this)) * jf((jx(jm_nextDouble_0(GDParticleEmitter__uget_random(this))) or_break jbody)))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDParticleEmitter__uget_remaining(this) > 0)), jfm) {
            GDParticleEmitter__uset_remaining(this, ji(GDParticleEmitter__uget_remaining(this) - 1));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDParticleEmitter__m_step_1 :: proc(this: i64, p_elapsed: i64) -> i64 {
    l_elapsed: i64 = p_elapsed;
    jfm := jr_enter();
    jbody: {
        l_seconds: i64 = jd(jf(jl2d(l_elapsed)) * jf(jd(0.001)));
        jr_tpop(jfm);
        if true {
            l_i: i64 = ji(GDParticleEmitter__uget_count(this) - 1); jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
            l_particle: i64 = jr_own(jr_aget(GDParticleEmitter__uget_particles(this), l_i)); defer jr_ldrop(&l_particle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_age(l_particle, jd(jf(jgetf_age(l_particle)) + jf(l_seconds)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf(jgetf_age(l_particle)) >= jf((jx(jgetf_life(l_particle)) or_break jbody)))), jfm) {
                jr_aset(GDParticleEmitter__uget_particles(this), l_i, (jx(jr_aget(GDParticleEmitter__uget_particles(this), GDParticleEmitter__uset_count(this, ji(GDParticleEmitter__uget_count(this) - 1)))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(GDParticleEmitter__uget_particles(this), GDParticleEmitter__uget_count(this), l_particle);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { continue; }
            }
            jsetf_x(l_particle, jd(jf(jgetf_x(l_particle)) + jf(jd(jf((jd(jf((jx(jgetf_vx(l_particle)) or_break jbody)) + jf(jd(jf(jd(jf(GDParticleEmitter__uget_gravityX(this)) * jf(l_seconds))) * jf(jd(0.5))))))) * jf(l_seconds)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_y(l_particle, jd(jf(jgetf_y(l_particle)) + jf(jd(jf((jd(jf((jx(jgetf_vy(l_particle)) or_break jbody)) + jf(jd(jf(jd(jf(GDParticleEmitter__uget_gravityY(this)) * jf(l_seconds))) * jf(jd(0.5))))))) * jf(l_seconds)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vx(l_particle, jd(jf(jgetf_vx(l_particle)) + jf(jd(jf(GDParticleEmitter__uget_gravityX(this)) * jf(l_seconds)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_particle, jd(jf(jgetf_vy(l_particle)) + jf(jd(jf(GDParticleEmitter__uget_gravityY(this)) * jf(l_seconds)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        GDParticleEmitter__uset_credit(this, jd(jf(GDParticleEmitter__uget_credit(this)) + jf(((jx(jl2d(jr_alen(GDParticleEmitter__uget_particles(this)))) or_break jbody) if jt(jb(jf(GDParticleEmitter__uget_flow(this)) < jf(jd(0.0)))) else jd(jf(GDParticleEmitter__uget_flow(this)) * jf(l_seconds))))));
        jr_tpop(jfm);
        l_requested: i64 = jr_d2i(GDParticleEmitter__uget_credit(this));
        jr_tpop(jfm);
        GDParticleEmitter__uset_credit(this, jd(jf(GDParticleEmitter__uget_credit(this)) - jf(jl2d(l_requested))));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(jt(jb(jt(jb(l_i < l_requested)) && jt(jb(GDParticleEmitter__uget_remaining(this) != 0)))) && jt(jb(GDParticleEmitter__uget_count(this) < (jx(jr_alen(GDParticleEmitter__uget_particles(this))) or_break jbody))))), jfm) { break; }
            jm_emit_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_tv(jb(jt(jb(jt(GDParticleEmitter__uget_autoDestroy(this)) && jt(jb(GDParticleEmitter__uget_remaining(this) == 0)))) && jt(jb(GDParticleEmitter__uget_count(this) == 0))), jfm); }
    }
    return 0;
}
GDParticleEmitter__m_channel_2 :: proc(this: i64, p_index: i64, p_t: i64) -> i64 {
    l_index: i64 = p_index;
    l_t: i64 = p_t;
    jfm := jr_enter();
        { return jr_tv(jr_lmax(0, jr_lmin(255, jr_d2i((jd(jf(jl2d(jr_aget(GDParticleEmitter__uget_start(this), l_index))) + jf(jd(jf(jl2d((ji(jr_aget(GDParticleEmitter__uget_end(this), l_index) - jr_aget(GDParticleEmitter__uget_start(this), l_index))))) * jf(l_t)))))))), jfm); }
    return 0;
}
GDParticleEmitter__m_blend_5 :: proc(this: i64, p_index: i64, p_alpha: i64, p_red: i64, p_green: i64, p_blue: i64) -> i64 {
    l_index: i64 = p_index;
    l_alpha: i64 = p_alpha;
    l_red: i64 = p_red;
    l_green: i64 = p_green;
    l_blue: i64 = p_blue;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_alpha == 0)), jfm) {
            { return 0; }
        }
        l_previous: i64 = jr_aget(GDParticleEmitter__uget_pixels(this), l_index);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_weight: i64 = (255 if jt(GDParticleEmitter__uget_additive(this)) else ji(255 - l_alpha));
        jr_tpop(jfm);
        l_a: i64 = jr_lmin(255, ji(l_alpha + jidiv(ji((jiushr(l_previous, 24)) * l_weight), 255)));
        jr_tpop(jfm);
        l_r: i64 = jr_lmin(255, jidiv((ji(ji(l_red * l_alpha) + ji((((jiushr(l_previous, 16)) & 255)) * l_weight))), 255));
        jr_tpop(jfm);
        l_g: i64 = jr_lmin(255, jidiv((ji(ji(l_green * l_alpha) + ji((((jiushr(l_previous, 8)) & 255)) * l_weight))), 255));
        jr_tpop(jfm);
        l_b: i64 = jr_lmin(255, jidiv((ji(ji(l_blue * l_alpha) + ji(((l_previous & 255)) * l_weight))), 255));
        jr_tpop(jfm);
        jr_aset(GDParticleEmitter__uget_pixels(this), l_index, ((((jishl(l_a, 24)) | (jishl(l_r, 16))) | (jishl(l_g, 8))) | l_b));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDParticleEmitter__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDParticleEmitter__uget_count(this) == 0)), jfm) {
            { return 0; }
        }
        l_left: i64 = Integer__sget_MAX_VALUE();
        jr_tpop(jfm);
        l_top: i64 = Integer__sget_MAX_VALUE();
        jr_tpop(jfm);
        l_right: i64 = Integer__sget_MIN_VALUE();
        jr_tpop(jfm);
        l_bottom: i64 = Integer__sget_MIN_VALUE();
        jr_tpop(jfm);
        l_pad: i64 = ji(2 + jr_d2i(Math__s_ceil_1(jd(jf((jd(jf(GDParticleEmitter__uget_width(this)) + jf(GDParticleEmitter__uget_height(this))))) * jf(jr_dmax(GDParticleEmitter__uget_initialSize(this), jd(jf(GDParticleEmitter__uget_initialSize(this)) + jf(GDParticleEmitter__uget_sizeChange(this)))))))));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i < GDParticleEmitter__uget_count(this))), jfm) { break; }
            l_p: i64 = jr_own(jr_aget(GDParticleEmitter__uget_particles(this), l_i)); defer jr_ldrop(&l_p);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_left = jr_lmin(l_left, ji(jr_d2i(jgetf_x(l_p)) - l_pad));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right = jr_lmax(l_right, ji(jr_d2i(jgetf_x(l_p)) + l_pad));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top = jr_lmin(l_top, ji(jr_d2i(jgetf_y(l_p)) - l_pad));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom = jr_lmax(l_bottom, ji(jr_d2i(jgetf_y(l_p)) + l_pad));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_left = jr_lmax(l_left, ji(jm_getClipX_0(l_graphics) - l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top = jr_lmax(l_top, ji(jm_getClipY_0(l_graphics) - l_y));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_right = jr_lmin(l_right, ji(ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + jm_getClipWidth_0(l_graphics)) - l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bottom = jr_lmin(l_bottom, ji(ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + jm_getClipHeight_0(l_graphics)) - l_y));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_stride: i64 = ji(l_right - l_left);
        jr_tpop(jfm);
        l_rows: i64 = ji(l_bottom - l_top);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_stride <= 0)) || jt(jb(l_rows <= 0)))), jfm) {
            { return 0; }
        }
        l_length: i64 = ji(l_stride * l_rows);
        jr_tpop(jfm);
        if jr_tv(jt(jb((jx(jr_alen(GDParticleEmitter__uget_pixels(this))) or_break jbody) < l_length)), jfm) {
            GDParticleEmitter__uset_pixels(this, (jx(jr_newArray(ji(l_length + jidiv(l_length, 4)))) or_break jbody));
            jr_tpop(jfm);
        }
        Arrays__s_fill_4(GDParticleEmitter__uget_pixels(this), 0, l_length, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i < GDParticleEmitter__uget_count(this))), jfm) { break; }
            l_p: i64 = jr_own(jr_aget(GDParticleEmitter__uget_particles(this), l_i)); defer jr_ldrop(&l_p);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_t: i64 = jd(jf(jgetf_age(l_p)) / jf(jgetf_life(l_p)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_alpha: i64 = jm_channel_2(this, 3, l_t);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_red: i64 = jm_channel_2(this, 0, l_t);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_green: i64 = jm_channel_2(this, 1, l_t);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_blue: i64 = jm_channel_2(this, 2, l_t);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_scale: i64 = jd(jf(GDParticleEmitter__uget_initialSize(this)) + jf(jd(jf(l_t) * jf(GDParticleEmitter__uget_sizeChange(this)))));
            jr_tpop(jfm);
            l_w: i64 = jr_lmax(1, ji(Math__s_round_1(jd(jf(GDParticleEmitter__uget_width(this)) * jf(l_scale)))));
            jr_tpop(jfm);
            l_h: i64 = jr_lmax(1, ji(Math__s_round_1(jd(jf(GDParticleEmitter__uget_height(this)) * jf(l_scale)))));
            jr_tpop(jfm);
            l_cx: i64 = ji(ji(Math__s_round_1(jgetf_x(l_p))) - l_left);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_cy: i64 = ji(ji(Math__s_round_1(jgetf_y(l_p))) - l_top);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(GDParticleEmitter__uget_disk(this)), jfm) {
                if true {
                    l_dy: i64 = jr_lmax(ji(0 - l_w), ji(0 - l_cy)); jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_dy = ji(l_dy + 1); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_dy <= jr_lmin(l_w, ji(ji(l_rows - 1) - l_cy)))), jfm) { break; }
                    l_extent: i64 = jr_d2i(Math__s_sqrt_1(jd(jf(jd(jf(jl2d(l_w)) * jf(jl2d(l_w)))) - jf(jd(jf(jl2d(l_dy)) * jf(jl2d(l_dy)))))));
                    jr_tpop(jfm);
                    if true {
                        l_dx: i64 = jr_lmax(ji(0 - l_extent), ji(0 - l_cx)); jr_tpop(jfm);
                        jfirst_6 := true;
                        for {
                            if !jfirst_6 {
                                l_dx = ji(l_dx + 1); jr_tpop(jfm);
                            }
                            jfirst_6 = false;
                            if !jr_tv(jt(jb(l_dx <= jr_lmin(l_extent, ji(ji(l_stride - 1) - l_cx)))), jfm) { break; }
                        jm_blend_5(this, ji(ji(ji((ji(l_cy + l_dy)) * l_stride) + l_cx) + l_dx), l_alpha, l_red, l_green, l_blue);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    }
                }
            } else if jr_tv(jt(GDParticleEmitter__uget_line(this)), jfm) {
                l_direction: i64 = (Math__s_atan2_2(jgetf_vy(l_p), jgetf_vx(l_p)) if jt(jb(jt(jb(jf(jgetf_spin(l_p)) == jf(jd(0.0)))) && jt((jb(jt(jb(jf(jgetf_vx(l_p)) != jf(jd(0.0)))) || jt(jb(jf(jgetf_vy(l_p)) != jf(jd(0.0))))))))) else jd(jf(jgetf_bearing(l_p)) + jf(jd(jf(jgetf_age(l_p)) * jf(jgetf_spin(l_p))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_cos: i64 = Math__s_cos_1(l_direction);
                jr_tpop(jfm);
                l_sin: i64 = Math__s_sin_1(l_direction);
                jr_tpop(jfm);
                if true {
                    l_j: i64 = jidiv(ji(0 - l_w), 2); jr_tpop(jfm);
                    jfirst_7 := true;
                    for {
                        if !jfirst_7 {
                            l_j = ji(l_j + 1); jr_tpop(jfm);
                        }
                        jfirst_7 = false;
                        if !jr_tv(jt(jb(l_j < ji(l_w - jidiv(l_w, 2)))), jfm) { break; }
                    if true {
                        l_k: i64 = jidiv(ji(0 - l_h), 2); jr_tpop(jfm);
                        jfirst_8 := true;
                        for {
                            if !jfirst_8 {
                                l_k = ji(l_k + 1); jr_tpop(jfm);
                            }
                            jfirst_8 = false;
                            if !jr_tv(jt(jb(l_k < ji(l_h - jidiv(l_h, 2)))), jfm) { break; }
                        l_px: i64 = ji(l_cx + ji(Math__s_round_1(jd(jf(jd(jf(l_cos) * jf(jl2d(l_j)))) - jf(jd(jf(l_sin) * jf(jl2d(l_k))))))));
                        jr_tpop(jfm);
                        l_py: i64 = ji(l_cy + ji(Math__s_round_1(jd(jf(jd(jf(l_sin) * jf(jl2d(l_j)))) + jf(jd(jf(l_cos) * jf(jl2d(l_k))))))));
                        jr_tpop(jfm);
                        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_px >= 0)) && jt(jb(l_py >= 0)))) && jt(jb(l_px < l_stride)))) && jt(jb(l_py < l_rows)))), jfm) {
                            jm_blend_5(this, ji(ji(l_py * l_stride) + l_px), l_alpha, l_red, l_green, l_blue);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    }
                }
            } else if jr_tv(jt(jb(jf((jx(jgetf_spin(l_p)) or_break jbody)) != jf(jd(0.0)))), jfm) {
                l_cos: i64 = Math__s_cos_1(jd(jf(jgetf_age(l_p)) * jf(jgetf_spin(l_p))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_sin: i64 = Math__s_sin_1(jd(jf(jgetf_age(l_p)) * jf(jgetf_spin(l_p))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_radius: i64 = jr_d2i(Math__s_ceil_1(jd(jf(Math__s_hypot_2(jl2d(l_w), jl2d(l_h))) / jf(jd(2.0)))));
                jr_tpop(jfm);
                if true {
                    l_py: i64 = jr_lmax(0, ji(l_cy - l_radius)); jr_tpop(jfm);
                    jfirst_9 := true;
                    for {
                        if !jfirst_9 {
                            l_py = ji(l_py + 1); jr_tpop(jfm);
                        }
                        jfirst_9 = false;
                        if !jr_tv(jt(jb(l_py < jr_lmin(l_rows, ji(l_cy + l_radius)))), jfm) { break; }
                    if true {
                        l_px: i64 = jr_lmax(0, ji(l_cx - l_radius)); jr_tpop(jfm);
                        jfirst_10 := true;
                        for {
                            if !jfirst_10 {
                                l_px = ji(l_px + 1); jr_tpop(jfm);
                            }
                            jfirst_10 = false;
                            if !jr_tv(jt(jb(l_px < jr_lmin(l_stride, ji(l_cx + l_radius)))), jfm) { break; }
                        l_dx: i64 = jd(jf(jl2d(ji(l_px - l_cx))) + jf(jd(0.5)));
                        jr_tpop(jfm);
                        l_dy: i64 = jd(jf(jl2d(ji(l_py - l_cy))) + jf(jd(0.5)));
                        jr_tpop(jfm);
                        l_sx: i64 = jr_d2i(Math__s_floor_1(jd(jf((jd(jf(jd(0.5)) + jf(jd(jf((jd(jf(jd(jf(l_dx) * jf(l_cos))) + jf(jd(jf(l_dy) * jf(l_sin)))))) / jf(jl2d(l_w))))))) * jf(jl2d(GDParticleEmitter__uget_textureWidth(this))))));
                        jr_tpop(jfm);
                        l_sy: i64 = jr_d2i(Math__s_floor_1(jd(jf((jd(jf(jd(0.5)) + jf(jd(jf((jd(jf(jd(jf(l_dy) * jf(l_cos))) - jf(jd(jf(l_dx) * jf(l_sin)))))) / jf(jl2d(l_h))))))) * jf(jl2d(GDParticleEmitter__uget_textureHeight(this))))));
                        jr_tpop(jfm);
                        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_sx < 0)) || jt(jb(l_sy < 0)))) || jt(jb(l_sx >= GDParticleEmitter__uget_textureWidth(this))))) || jt(jb(l_sy >= GDParticleEmitter__uget_textureHeight(this))))), jfm) {
                            { continue; }
                        }
                        l_sample: i64 = jr_aget(GDParticleEmitter__uget_texture(this), ji(ji(l_sy * GDParticleEmitter__uget_textureWidth(this)) + l_sx));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_blend_5(this, ji(ji(l_py * l_stride) + l_px), jidiv(ji(l_alpha * (jiushr(l_sample, 24))), 255), jidiv(ji(l_red * (((jiushr(l_sample, 16)) & 255))), 255), jidiv(ji(l_green * (((jiushr(l_sample, 8)) & 255))), 255), jidiv(ji(l_blue * ((l_sample & 255))), 255));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    }
                }
            } else {
                l_ox: i64 = ji(l_cx - jidiv(l_w, 2));
                jr_tpop(jfm);
                l_oy: i64 = ji(l_cy - jidiv(l_h, 2));
                jr_tpop(jfm);
                if true {
                    l_py: i64 = jr_lmax(0, l_oy); jr_tpop(jfm);
                    jfirst_11 := true;
                    for {
                        if !jfirst_11 {
                            l_py = ji(l_py + 1); jr_tpop(jfm);
                        }
                        jfirst_11 = false;
                        if !jr_tv(jt(jb(l_py < jr_lmin(l_rows, ji(l_oy + l_h)))), jfm) { break; }
                    l_sy: i64 = jidiv(ji((ji(l_py - l_oy)) * GDParticleEmitter__uget_textureHeight(this)), l_h);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_px: i64 = jr_lmax(0, l_ox); jr_tpop(jfm);
                        jfirst_12 := true;
                        for {
                            if !jfirst_12 {
                                l_px = ji(l_px + 1); jr_tpop(jfm);
                            }
                            jfirst_12 = false;
                            if !jr_tv(jt(jb(l_px < jr_lmin(l_stride, ji(l_ox + l_w)))), jfm) { break; }
                        l_sample: i64 = jr_aget(GDParticleEmitter__uget_texture(this), ji(ji(l_sy * GDParticleEmitter__uget_textureWidth(this)) + jidiv(ji((ji(l_px - l_ox)) * GDParticleEmitter__uget_textureWidth(this)), l_w)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_blend_5(this, ji(ji(l_py * l_stride) + l_px), jidiv(ji(l_alpha * (jiushr(l_sample, 24))), 255), jidiv(ji(l_red * (((jiushr(l_sample, 16)) & 255))), 255), jidiv(ji(l_green * (((jiushr(l_sample, 8)) & 255))), 255), jidiv(ji(l_blue * ((l_sample & 255))), 255));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    }
                }
            }
            }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_13 := true;
            for {
                if !jfirst_13 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_13 = false;
                if !jr_tv(jt(jb(l_i < l_length)), jfm) { break; }
            l_pixel: i64 = jr_aget(GDParticleEmitter__uget_pixels(this), l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_alpha: i64 = jiushr(l_pixel, 24);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(l_alpha > 0)) && jt(jb(l_alpha < 255)))), jfm) {
                jr_aset(GDParticleEmitter__uget_pixels(this), l_i, ((((jishl(l_alpha, 24)) | (jishl((jidiv(ji((((jiushr(l_pixel, 16)) & 255)) * 255), l_alpha)), 16))) | (jishl((jidiv(ji((((jiushr(l_pixel, 8)) & 255)) * 255), l_alpha)), 8))) | ((jx(jidiv(ji(((l_pixel & 255)) * 255), l_alpha)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        jm_drawRGB_8(l_graphics, GDParticleEmitter__uget_pixels(this), 0, l_stride, ji(l_x + l_left), ji(l_y + l_top), l_stride, l_rows, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Particle extends Object
// jfield Particle x y vx vy age life spin bearing
// jouter Particle GDParticleEmitter
Particle__sinit: i64 = 0;
Particle__clinit :: proc() -> i64 {
    if Particle__sinit != 0 { return jr_classInitAgain(Particle__sinit, "org.allbinary.game.layer.GDParticleEmitter$Particle"); }
    Particle__sinit = 1;
    Object__clinit();
    if jexc != 0 { Particle__sinit = 2; }
    return 0;
}
Particle__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Particle__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Particle__initFields(this);
}
Particle__new_0 :: proc() -> i64 {
    if Particle__sinit != 1 { Particle__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Particle, jsize_Particle);
    Particle__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}


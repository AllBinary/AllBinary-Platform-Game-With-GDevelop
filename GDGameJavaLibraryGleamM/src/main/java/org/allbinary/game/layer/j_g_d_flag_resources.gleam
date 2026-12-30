// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDFlagResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDFlagResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GDFlagResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GDFlagResources", "instance", jr.new("GDFlagResources", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GDFlagResources", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("FlagGameResources", this, [])
    c1_jfields(this)
        let l__r_o_o_t = jr.JStr("/gd_flag")
        let l__s_m_a_l_l = jr.JStr("_64_by_64.png")
        let l__m_e_d_i_u_m = l__s_m_a_l_l
        let l__s_i_z_e___f_o_u_r = l__s_m_a_l_l
        let l__s_i_z_e___f_i_v_e = l__s_m_a_l_l
        let l__s_i_z_e___s_i_x = l__s_m_a_l_l
        let l__s_i_z_e = jr.array_of("L", [l__s_m_a_l_l, l__m_e_d_i_u_m, l__s_i_z_e___f_o_u_r, l__s_i_z_e___f_i_v_e, l__s_i_z_e___s_i_x])
        jr.call_super("FlagGameResources", this, "init_2", [l__r_o_o_t, l__s_i_z_e])
        jr.set_inherited(this, "GDFlagResources", "NAME", jr.JStr("Player Waypoint"))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDFlagResources",
        "org.allbinary.game.layer.GDFlagResources",
        "FlagGameResources",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}


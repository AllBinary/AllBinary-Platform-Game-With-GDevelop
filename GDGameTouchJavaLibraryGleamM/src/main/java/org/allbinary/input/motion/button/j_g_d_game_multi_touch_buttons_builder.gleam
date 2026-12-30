// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameMultiTouchButtonsBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__getlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGameMultiTouchButtonsBuilder", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GDGameMultiTouchButtonsBuilder", "commonStrings"), "CONSTRUCTOR")])
            let l_list = jr.new("BasicArrayListD", [])
            let l_touch_button_location_helper = jr.new("TouchButtonLocationHelper", [])
            let l_basic_touch_button_cell_position_factory = jr.new("BasicTouchButtonCellPositionFactory", [])
            let l_featured_animation_interface_factory_interface_factory = jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", [])
            let l_common_buttons = jr.call_static("CommonButtons", "getInstance_0", [])
            let l_basic_touch_input_factory = jr.call_static("BasicTouchInputFactory", "getInstance_0", [])
            let l__u_p = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "UP"), jr.call_static("TouchButtonUpResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "SECOND_FROM_BOTTOM_LEFT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__d_o_w_n = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "DOWN"), jr.call_static("TouchButtonDownResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "BOTTOM_LEFT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__l_e_f_t = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "LEFT"), jr.call_static("TouchButtonTurnLeftResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "BOTTOM_SECOND_FROM_RIGHT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__r_i_g_h_t = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "RIGHT"), jr.call_static("TouchButtonTurnRightResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "BOTTOM_RIGHT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__l_e_f_t___s_t_r_a_f_e = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "SPECIAL_BUTTON_FOUR"), jr.call_static("TouchButtonStrafeLeftResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__r_i_g_h_t___s_t_r_a_f_e = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "SPECIAL_BUTTON_THREE"), jr.call_static("TouchButtonStrafeRightResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "SECOND_FROM_BOTTOM_RIGHT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            jr.call(l_list, "add_1", [l__u_p])
            jr.call(l_list, "add_1", [l__d_o_w_n])
            jr.call(l_list, "add_1", [l__l_e_f_t])
            jr.call(l_list, "add_1", [l__r_i_g_h_t])
            jr.call(l_list, "add_1", [l__l_e_f_t___s_t_r_a_f_e])
            jr.call(l_list, "add_1", [l__r_i_g_h_t___s_t_r_a_f_e])
            case jr.truth(jr.ne(jr.get_field(l_basic_touch_button_cell_position_factory, "THIRD_FROM_BOTTOM_RIGHT"), jr.get_field(jr.call_static("CellPositionFactory", "getInstance_0", []), "NONE"))) {
                True -> {
                let l__w_e_a_p_o_n = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "SPECIAL_BUTTON_TWO"), jr.call_static("TouchButtonGenericActionResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "THIRD_FROM_BOTTOM_RIGHT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
                jr.call(l_list, "add_1", [l__w_e_a_p_o_n])
                Nil
            }
                False -> Nil
            }
            let l__z_o_o_m___i_n = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "SPECIAL_BUTTON_ONE"), jr.call_static("TouchButtonGenericActionResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "TOP_RIGHT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__z_o_o_m___o_u_t = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "SPECIAL_BUTTON_FIVE"), jr.call_static("TouchButtonGenericActionResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "TOP_LEFT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__s_p_e_c_i_a_l3 = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "SPECIAL_BUTTON_SIX"), jr.call_static("TouchButtonGenericActionResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "TOP_LEFT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            let l__s_p_e_c_i_a_l4 = jr.call_static("TouchButton", "createButton_6", [jr.get_field(l_basic_touch_input_factory, "SPECIAL_BUTTON_SEVEN_TESTING_ONLY"), jr.call_static("TouchButtonGenericActionResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "TOP_SECOND_FROM_LEFT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
            jr.call(l_list, "add_1", [l__z_o_o_m___i_n])
            jr.call(l_list, "add_1", [l__z_o_o_m___o_u_t])
            jr.call(l_list, "add_1", [l__s_p_e_c_i_a_l3])
            jr.call(l_list, "add_1", [l__s_p_e_c_i_a_l4])
            jr.ret(l_list)
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameMultiTouchButtonsBuilder", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GDGameMultiTouchButtonsBuilder", "commonStrings"), "GET_LIST"), l_e])
            jr.ret(jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseTouchInput", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameMultiTouchButtonsBuilder",
        "org.allbinary.input.motion.button.GDGameMultiTouchButtonsBuilder",
        "BaseTouchInput",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("getList_0", [], False, c1_m2__getlist), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}


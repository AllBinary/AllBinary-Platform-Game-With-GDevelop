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
// jpackage org.allbinary.input.motion.button

// jclass TouchButtonAllStopResource extends Object
TouchButtonAllStopResource__sinit: i64 = 0;
TouchButtonAllStopResource__sv_RESOURCE: i64 = 0;
TouchButtonAllStopResource__sget_RESOURCE :: proc() -> i64 { return jr_str("/touch_button_all_stop_64_by_64.png"); }
TouchButtonAllStopResource__sset_RESOURCE :: proc(v: i64) -> i64 { if TouchButtonAllStopResource__sinit != 1 { TouchButtonAllStopResource__clinit(); if jexc != 0 { return 0; } } jr_sset(&TouchButtonAllStopResource__sv_RESOURCE, v); return v; }
TouchButtonAllStopResource__clinit :: proc() -> i64 {
    if TouchButtonAllStopResource__sinit != 0 { return jr_classInitAgain(TouchButtonAllStopResource__sinit, "org.allbinary.input.motion.button.TouchButtonAllStopResource"); }
    TouchButtonAllStopResource__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&TouchButtonAllStopResource__sv_RESOURCE, jr_str("/touch_button_all_stop_64_by_64.png"));
    jr_tpop(jfm);
    if jexc != 0 { TouchButtonAllStopResource__sinit = 2; }
    return 0;
}
TouchButtonAllStopResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
TouchButtonAllStopResource__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return TouchButtonAllStopResource__initFields(this);
}
TouchButtonAllStopResource__new_0 :: proc() -> i64 {
    if TouchButtonAllStopResource__sinit != 1 { TouchButtonAllStopResource__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_TouchButtonAllStopResource, jsize_TouchButtonAllStopResource);
    TouchButtonAllStopResource__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}


// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.init
// jimport java.nio.file.Files
// jimport java.nio.file.Path
// jimport java.nio.file.Paths
// jimport org.allbinary.game.layout.GDScreenshot
// jimport org.eclipse.swt.SWT
// jimport org.eclipse.swt.graphics.ImageData
// jimport org.eclipse.swt.graphics.ImageLoader
// jimport org.eclipse.swt.widgets.Display
// jimport org.microemu.device.DeviceFactory
// jimport org.microemu.device.swt.SwtDeviceDisplay
// jimport org.microemu.device.swt.SwtMutableImage

// jclass GDSwtScreenshot extends GDScreenshot
GDSwtScreenshot__sinit: i64 = 0;
GDSwtScreenshot__clinit :: proc() -> i64 {
    if GDSwtScreenshot__sinit != 0 { return jr_classInitAgain(GDSwtScreenshot__sinit, "org.allbinary.game.init.GDSwtScreenshot"); }
    GDSwtScreenshot__sinit = 1;
    GDScreenshot__clinit();
    if jexc != 0 { GDSwtScreenshot__sinit = 2; }
    return 0;
}
GDSwtScreenshot__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtScreenshot__init_0 :: proc(this: i64) -> i64 {
    GDScreenshot__init_0(this);
    if jexc != 0 { return 0; }
    return GDSwtScreenshot__initFields(this);
}
GDSwtScreenshot__new_0 :: proc() -> i64 {
    if GDSwtScreenshot__sinit != 1 { GDSwtScreenshot__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSwtScreenshot, jsize_GDSwtScreenshot);
    GDSwtScreenshot__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtScreenshot__m_save_1 :: proc(this: i64, p_filename: i64) -> i64 {
    l_filename: i64 = p_filename;
    jfm := jr_enter();
    jbody: {
        l_target: i64 = jr_own(jm_normalize_0((jx(jm_toAbsolutePath_0((jx(Paths__s_get_1(l_filename)) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_display: i64 = jr_own(Display__s_getDefault_0()); defer jr_ldrop(&l_display);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_loader: i64 = jr_own(ImageLoader__new_0()); defer jr_ldrop(&l_loader);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_syncExec_1(l_display, (jx(GDSwtScreenshot_1__new_2(this, l_loader)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        Files__s_createDirectories_1((jx(jm_getParent_0(l_target)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_save_b_2(l_loader, (jx(jm_toString_0(l_target)) or_break jbody), SWT__sget_IMAGE_PNG());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass GDSwtScreenshot_1 extends Runnable
// jfield GDSwtScreenshot_1 jouter c_loader
// jref GDSwtScreenshot_1 jouter c_loader
// jouter GDSwtScreenshot_1 GDSwtScreenshot
GDSwtScreenshot_1__clinit :: proc() -> i64 { return 0; }
GDSwtScreenshot_1__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtScreenshot_1__new_2 :: proc(p_jouter: i64, p_c_loader: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtScreenshot_1, jsize_GDSwtScreenshot_1);
    GDSwtScreenshot_1__uset_jouter(this, p_jouter);
    GDSwtScreenshot_1__uset_c_loader(this, p_c_loader);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtScreenshot_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtScreenshot_1__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
                l_device: i64 = jr_own(jm_getDeviceDisplay_0((jx(DeviceFactory__s_getDevice_0()) or_break jbody))); defer jr_ldrop(&l_device);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_frame: i64 = jr_own(jm_getDisplayImage_0(l_device)); defer jr_ldrop(&l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_frame == 0)) || jt((jx(jm_isDisposed_0((jx(jgetf_image(l_frame)) or_break jbody))) or_break jbody)))), jfm) {
                    jthrow(IllegalStateException__new_1(jr_str("No game frame available")));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jsetf_data(GDSwtScreenshot_1__uget_c_loader(this), jr_arrayOfR([]i64{(jx(jm_getImageData_0((jx(jgetf_image(l_frame)) or_break jbody))) or_break jbody)}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    }
    return 0;
}


// Generated Code Do Not Modify
// package org.allbinary.game.init

::GDSwtScreenshot <- class(::GDScreenshot) {
    static jclassname = "GDSwtScreenshot";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";

    function initFields_GDSwtScreenshot() {
    }

    function jinit_GDSwtScreenshot_0() {
        ::GDScreenshot.jinit_GDScreenshot_0.call(this);
        this.initFields_GDSwtScreenshot();
        return this;
    }
    

    function save_1(filename) {
        local target = ::Paths.get_1(filename).toAbsolutePath_0().normalize_0();
        local display = ::EclipseDisplay.getDefault_0();
        local loader = ::ImageLoader().jinit_ImageLoader_0();
        display.syncExec_1(::GDSwtScreenshot_GDSwtScreenshot_Anon_save_1().jinit_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1_1(loader));
        ::Files.createDirectories_1(target.getParent_0());
        loader.save_2(::jcall(target, "toString_0"), ::SWT.staticGet_IMAGE_PNG());
    }
}

::GDSwtScreenshot_GDSwtScreenshot_Anon_save_1 <- class(::JObject) {
    static jclassname = "GDSwtScreenshot_GDSwtScreenshot_Anon_save_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " Runnable ";
    loader = null;

    function initFields_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1() {
            ;
    }
        

        function jinit_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1_1(loader) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1();
            this.loader = loader;
            return this;
        }
        

        function run_0() {
            local device = ::DeviceFactory.getDevice_0().getDeviceDisplay_0();
            local frame = device.getDisplayImage_0();
            if (((frame == null) || frame.image.isDisposed_0())) {
                throw ::IllegalStateException().jinit_IllegalStateException_1("No game frame available");
            }
            { let jso1 = this.loader; jso1.data = [frame.image.getImageData_0()] };
        }
}



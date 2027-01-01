// Generated Code Do Not Modify
// package org.allbinary.game.init

class GDSwtScreenshot : GDScreenshot
{

    GDSwtScreenshot@ jinit_GDSwtScreenshot()
    {
        this.jinit_GDScreenshot();
        return this;
    }
    

    void save(string filename)
    {
        Path@ target = Paths::get(jbox(filename)).toAbsolutePath().normalize();
        SwtDisplay@ display = SwtDisplay::getDefault();
        SwtImageLoader@ loader = SwtImageLoader().jinit_SwtImageLoader();
        display.syncExec(GDSwtScreenshot_j1().jinit_GDSwtScreenshot_j1(this, loader));
        Files::createDirectories(target.getParent());
        loader.save(target.toString(), SwtSWT::IMAGE_PNG);
    }
}

class GDSwtScreenshot_j1 : JObjectBase, Runnable
{
    GDSwtScreenshot@ jouter;
    SwtImageLoader@ loader;

    GDSwtScreenshot_j1@ jinit_GDSwtScreenshot_j1(GDSwtScreenshot@ jouter, SwtImageLoader@ loader)
    {
        @this.jouter = jouter;
        @this.loader = loader;
        return this;
    }


            void run()
            {
                MicroemuSwtDeviceDisplay@ device = cast<MicroemuSwtDeviceDisplay>(MicroemuDeviceFactory::getDevice().getDeviceDisplay());
                MicroemuSwtMutableImage@ frame = device.getDisplayImage();
                if (frame is null || frame.image.isDisposed()) {
                    jthrow(IllegalStateException().jinit_IllegalStateException("No game frame available"));
                }
                @this.loader.data = array<SwtImageData@> = {frame.image.getImageData()};
            }
}


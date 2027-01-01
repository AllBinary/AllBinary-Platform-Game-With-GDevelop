// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDSwtScreenshot.h"
#include "org/eclipse/swt/SWT.h"
#include "org/eclipse/swt/graphics/ImageData.h"
#include "org/eclipse/swt/graphics/ImageLoader.h"
#include "org/eclipse/swt/widgets/EclipseDisplay.h"
#include "org/microemu/device/DeviceFactory.h"
#include "org/microemu/device/swt/SwtDeviceDisplay.h"
#include "org/microemu/device/swt/SwtMutableImage.h"
#if __has_include("org/allbinary/game/init/Device.h")
#include "org/allbinary/game/init/Device.h"
#endif
#if __has_include("org/allbinary/game/layout/Device.h")
#include "org/allbinary/game/layout/Device.h"
#endif
#if __has_include("org/eclipse/swt/Device.h")
#include "org/eclipse/swt/Device.h"
#endif
#if __has_include("org/eclipse/swt/graphics/Device.h")
#include "org/eclipse/swt/graphics/Device.h"
#endif
#if __has_include("org/eclipse/swt/graphics/Device.h")
#include "org/eclipse/swt/graphics/Device.h"
#endif
#if __has_include("org/eclipse/swt/widgets/Device.h")
#include "org/eclipse/swt/widgets/Device.h"
#endif
#if __has_include("org/microemu/device/Device.h")
#include "org/microemu/device/Device.h"
#endif
#if __has_include("org/microemu/device/swt/Device.h")
#include "org/microemu/device/swt/Device.h"
#endif
#if __has_include("org/microemu/device/swt/Device.h")
#include "org/microemu/device/swt/Device.h"
#endif

// Java anonymous class new Runnable() { ... }
typedef struct GDSwtScreenshot_Anon1 GDSwtScreenshot_Anon1;
static void* GDSwtScreenshot_Anon1_alloc(void* outer_this, ImageLoader* loader);
static void* GDSwtScreenshot_Anon1_initFields(void* java_self);


JAVA_REFS_OF(GDSwtScreenshot, &GDScreenshot_refs, -1);



static void GDSwtScreenshot_staticInitBody(void) {
    GDScreenshot_staticInit();
}

void GDSwtScreenshot_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtScreenshot", GDSwtScreenshot_staticInitBody);
}

void GDSwtScreenshot_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtScreenshot", "GDScreenshot");
    java_register_class_name("GDSwtScreenshot", "org.allbinary.game.init.GDSwtScreenshot");
    java_register_method("GDSwtScreenshot", "<new>", (void*) GDSwtScreenshot_new);
    java_register_method("GDSwtScreenshot", "save", (void*) GDSwtScreenshot_save);
    java_register_method("GDSwtScreenshot", "save(String|)", (void*) GDSwtScreenshot_save);
    java_register_method("GDSwtScreenshot", "save@2", (void*) GDSwtScreenshot_save);
    registered = true;
}

void GDSwtScreenshot_init(GDSwtScreenshot* this) {
    GDSwtScreenshot_register();
    GDSwtScreenshot_staticInit();
    GDScreenshot_init(&this->base);
}

GDSwtScreenshot* GDSwtScreenshot_new(void) {
    GDSwtScreenshot* this = JAVA_NEW(GDSwtScreenshot);
    GDSwtScreenshot_init(this);
    return this;
}


// throws Exception
void GDSwtScreenshot_save(GDSwtScreenshot* this, const char* filename) {
        J_VAR(Path*, target, J_X(Path_normalize(J_X(Path_toAbsolutePath(J_X(Paths_get(filename)))))));
        J_VAR(EclipseDisplay*, display, J_X(EclipseDisplay_getDefault()));
        J_VAR(ImageLoader*, loader, J_X(ImageLoader_new()));
        J_S(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_syncExec)) java_virtual_method(c23_receiver, "syncExec", "syncExec(Runnable|)", (void*) &EclipseDisplay_syncExec))(c23_receiver, J_X(GDSwtScreenshot_Anon1_initFields(GDSwtScreenshot_Anon1_alloc(this, loader)))); }));
        J_S(Files_createDirectories(J_X(Path_getParent(target))));
        J_S(ImageLoader_save(loader, J_X(java_to_string(target)), J_LS(SWT_staticInit(), SWT_IMAGE_PNG)));
}

struct GDSwtScreenshot_Anon1 {
    void* outer_this;
    ImageLoader* loader;
};
static JAVA_REFS_OF(GDSwtScreenshot_Anon1, nullptr, JAVA_FIELD_OFFSET(GDSwtScreenshot_Anon1, outer_this), JAVA_FIELD_OFFSET(GDSwtScreenshot_Anon1, loader));

static void GDSwtScreenshot_Anon1_run(void* java_self);

static void GDSwtScreenshot_Anon1_run(void* java_self) {
    GDSwtScreenshot_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtScreenshot* this = java_anon->outer_this;
    (void) this;
    ImageLoader* loader = java_anon->loader;
    (void) loader;
                J_VAR(SwtDeviceDisplay*, device, J_X(((SwtDeviceDisplay*) J_X(Device_getDeviceDisplay(J_X(DeviceFactory_getDevice()))))));
                J_VAR(SwtMutableImage*, frame, J_X(({ void* c23_receiver = (void*) (device); ((typeof(&SwtDeviceDisplay_getDisplayImage)) java_virtual_method(c23_receiver, "getDisplayImage", "getDisplayImage()", (void*) &SwtDeviceDisplay_getDisplayImage))(c23_receiver); })));
                if (J_X(frame == nullptr || J_X(({ void* c23_receiver = (void*) (J_F(frame->image)); ((typeof(&EclipseImage_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseImage_isDisposed))(c23_receiver); })))) {
                    java_throw(J_X(java_exception_new("IllegalStateException", "No game frame available")));
                }
                J_S(J_SET(loader->data, J_X(((ImageData**) JAVA_ARRAY_FROM(ImageData*, 1, (ImageData*[]){ J_X(({ void* c23_receiver = (void*) (J_F(frame->image)); ((typeof(&EclipseImage_getImageData)) java_virtual_method(c23_receiver, "getImageData", "getImageData()", (void*) &EclipseImage_getImageData))(c23_receiver); })) })))));
}

static void GDSwtScreenshot_Anon1_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtScreenshot_Anon1", nullptr);
    java_register_class_name("GDSwtScreenshot_Anon1", "org.allbinary.game.init.GDSwtScreenshot$1");
    java_register_interfaces("GDSwtScreenshot_Anon1", "1");
    java_register_method("GDSwtScreenshot_Anon1", "run", (void*) GDSwtScreenshot_Anon1_run);
    registered = true;
}

static void* GDSwtScreenshot_Anon1_alloc(void* outer_this, ImageLoader* loader) {
    GDSwtScreenshot_Anon1_register();
    GDSwtScreenshot_Anon1* java_anon = JAVA_NEW(GDSwtScreenshot_Anon1);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->loader, loader);
    return java_anon;
}

static void* GDSwtScreenshot_Anon1_initFields(void* java_self) {
    GDSwtScreenshot_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtScreenshot* this = java_anon->outer_this;
    (void) this;
    ImageLoader* loader = java_anon->loader;
    (void) loader;
    return java_anon;
}


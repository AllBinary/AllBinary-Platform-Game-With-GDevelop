// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDSwtWindow.h"
#include "org/allbinary/game/canvas/GDProjectEditor.h"
#include "org/eclipse/swt/SWT.h"
#include "org/eclipse/swt/widgets/EclipseDisplay.h"
#include "org/eclipse/swt/widgets/EclipseEvent.h"
#include "org/eclipse/swt/widgets/Listener.h"
#include "org/eclipse/swt/widgets/Shell.h"
#if __has_include("org/allbinary/game/canvas/GDProjectEditor.h")
#include "org/allbinary/game/canvas/GDProjectEditor.h"
#endif
#if __has_include("org/eclipse/swt/widgets/Shell.h")
#include "org/eclipse/swt/widgets/Shell.h"
#endif
#if __has_include("org/eclipse/swt/widgets/Shell.h")
#include "org/eclipse/swt/widgets/Shell.h"
#endif
#if __has_include("org/eclipse/swt/widgets/Shell.h")
#include "org/eclipse/swt/widgets/Shell.h"
#endif

// Java anonymous class new Runnable() { ... }
typedef struct GDSwtWindow_Anon1 GDSwtWindow_Anon1;
static void* GDSwtWindow_Anon1_alloc(void* outer_this, EclipseDisplay* display);
static void* GDSwtWindow_Anon1_initFields(void* java_self);

// Java anonymous class new Listener() { ... }
typedef struct GDSwtWindow_Anon2 GDSwtWindow_Anon2;
static void* GDSwtWindow_Anon2_alloc(void* outer_this);
static void* GDSwtWindow_Anon2_initFields(void* java_self);

// Java anonymous class new Runnable() { ... }
typedef struct GDSwtWindow_Anon3 GDSwtWindow_Anon3;
static void* GDSwtWindow_Anon3_alloc(void* outer_this, EclipseDisplay* display);
static void* GDSwtWindow_Anon3_initFields(void* java_self);


JAVA_REFS_OF(GDSwtWindow, &GDWindow_refs, JAVA_FIELD_OFFSET(GDSwtWindow, isWatching), -1);



static void GDSwtWindow_watch(GDSwtWindow* this, EclipseDisplay* display);


static void GDSwtWindow_closeShells(EclipseDisplay* display);

static void GDSwtWindow_staticInitBody(void) {
    GDWindow_staticInit();
}

void GDSwtWindow_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtWindow", GDSwtWindow_staticInitBody);
}

void GDSwtWindow_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtWindow", "GDWindow");
    java_register_class_name("GDSwtWindow", "org.allbinary.game.init.GDSwtWindow");
    java_register_method("GDSwtWindow", "<new>", (void*) GDSwtWindow_new);
    java_register_method("GDSwtWindow", "watchClose", (void*) GDSwtWindow_watchClose);
    java_register_method("GDSwtWindow", "watchClose()", (void*) GDSwtWindow_watchClose);
    java_register_method("GDSwtWindow", "watchClose@1", (void*) GDSwtWindow_watchClose);
    java_register_method("GDSwtWindow", "watch", (void*) GDSwtWindow_watch);
    java_register_method("GDSwtWindow", "watch(EclipseDisplay|)", (void*) GDSwtWindow_watch);
    java_register_method("GDSwtWindow", "watch@2", (void*) GDSwtWindow_watch);
    java_register_method("GDSwtWindow", "close", (void*) GDSwtWindow_close);
    java_register_method("GDSwtWindow", "close()", (void*) GDSwtWindow_close);
    java_register_method("GDSwtWindow", "close@1", (void*) GDSwtWindow_close);
    registered = true;
}

static void GDSwtWindow_initFields(GDSwtWindow* this) {
    
}

void GDSwtWindow_init(GDSwtWindow* this) {
    GDSwtWindow_register();
    GDSwtWindow_staticInit();
    GDWindow_init(&this->base);
    GDSwtWindow_initFields(this);
}

GDSwtWindow* GDSwtWindow_new(void) {
    GDSwtWindow* this = JAVA_NEW(GDSwtWindow);
    GDSwtWindow_init(this);
    return this;
}


void GDSwtWindow_watchClose(GDSwtWindow* this) {
        J_VAR(EclipseDisplay*, display, J_X(EclipseDisplay_getDefault()));
        if (J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); }))) {
            return;
        }
        J_S(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_asyncExec)) java_virtual_method(c23_receiver, "asyncExec", "asyncExec(Runnable|)", (void*) &EclipseDisplay_asyncExec))(c23_receiver, J_X(GDSwtWindow_Anon1_initFields(GDSwtWindow_Anon1_alloc(this, display)))); }));
}


static void GDSwtWindow_watch(GDSwtWindow* this, EclipseDisplay* display) {
        if (J_X(J_F(this->isWatching) || J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); })))) {
            return;
        }
        J_S(J_SET(this->isWatching, true));
        J_S(({ auto jo1 = J_X(J_LS(SWT_staticInit(), SWT_Close)); ({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_addFilter)) java_virtual_method(c23_receiver, "addFilter", "addFilter(int|Listener|)", (void*) &EclipseDisplay_addFilter))(c23_receiver, jo1, J_X(GDSwtWindow_Anon2_initFields(GDSwtWindow_Anon2_alloc(this)))); }); }));
}


void GDSwtWindow_close(GDSwtWindow* this) {
        J_VAR(EclipseDisplay*, display, J_X(EclipseDisplay_getDefault()));
        if (J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); }))) {
            return;
        }
        J_S(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_asyncExec)) java_virtual_method(c23_receiver, "asyncExec", "asyncExec(Runnable|)", (void*) &EclipseDisplay_asyncExec))(c23_receiver, J_X(GDSwtWindow_Anon3_initFields(GDSwtWindow_Anon3_alloc(this, display)))); }));
}


static void GDSwtWindow_closeShells(EclipseDisplay* display) {
    GDSwtWindow_staticInit();
        if (J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); }))) {
            return;
        }
        J_VAR(Shell**, shells, J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_getShells)) java_virtual_method(c23_receiver, "getShells", "getShells()", (void*) &EclipseDisplay_getShells))(c23_receiver); })));
        for (int32_t index = 0; J_X(index < J_X(java_array_length(shells))); index++) {
            if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(shells, index)))); ((typeof(&Widget_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &Widget_isDisposed))(c23_receiver); }))) && J_X(J_X(Control_getParent(J_F((*JAVA_AT(shells, index))))) == nullptr))) {
                J_S(({ void* c23_receiver = (void*) (J_F((*JAVA_AT(shells, index)))); ((typeof(&Shell_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Shell_dispose))(c23_receiver); }));
            }
        }
}

struct GDSwtWindow_Anon1 {
    void* outer_this;
    EclipseDisplay* display;
};
static JAVA_REFS_OF(GDSwtWindow_Anon1, nullptr, JAVA_FIELD_OFFSET(GDSwtWindow_Anon1, outer_this), JAVA_FIELD_OFFSET(GDSwtWindow_Anon1, display));

struct GDSwtWindow_Anon2 {
    void* outer_this;
};
static JAVA_REFS_OF(GDSwtWindow_Anon2, nullptr, JAVA_FIELD_OFFSET(GDSwtWindow_Anon2, outer_this));

struct GDSwtWindow_Anon3 {
    void* outer_this;
    EclipseDisplay* display;
};
static JAVA_REFS_OF(GDSwtWindow_Anon3, nullptr, JAVA_FIELD_OFFSET(GDSwtWindow_Anon3, outer_this), JAVA_FIELD_OFFSET(GDSwtWindow_Anon3, display));

static void GDSwtWindow_Anon1_run(void* java_self);
static void GDSwtWindow_Anon2_handleEvent(void* java_self, EclipseEvent* event);
static void GDSwtWindow_Anon3_run(void* java_self);

static void GDSwtWindow_Anon1_run(void* java_self) {
    GDSwtWindow_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtWindow* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
                J_S(GDSwtWindow_watch(this, display));
}

static void GDSwtWindow_Anon1_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtWindow_Anon1", nullptr);
    java_register_class_name("GDSwtWindow_Anon1", "org.allbinary.game.init.GDSwtWindow$1");
    java_register_interfaces("GDSwtWindow_Anon1", "1");
    java_register_method("GDSwtWindow_Anon1", "run", (void*) GDSwtWindow_Anon1_run);
    registered = true;
}

static void* GDSwtWindow_Anon1_alloc(void* outer_this, EclipseDisplay* display) {
    GDSwtWindow_Anon1_register();
    GDSwtWindow_Anon1* java_anon = JAVA_NEW(GDSwtWindow_Anon1);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->display, display);
    return java_anon;
}

static void* GDSwtWindow_Anon1_initFields(void* java_self) {
    GDSwtWindow_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtWindow* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
    return java_anon;
}


static void GDSwtWindow_Anon2_handleEvent(void* java_self, EclipseEvent* event) {
    GDSwtWindow_Anon2* java_anon = java_self;
    (void) java_anon;
    GDSwtWindow* this = java_anon->outer_this;
    (void) this;
                if (J_X(!(J_X(java_instanceof(J_F(event->widget), "Shell"))))) {
                    return;
                }
                J_VAR(Shell*, shell, J_X(((Shell*) J_F(event->widget))));
                if (J_X(J_X(J_X(Control_getParent(shell)) != nullptr) || J_X(({ void* c23_receiver = (void*) (J_X(GDProjectEditor_getInstance())); ((typeof(&GDProjectEditor_mayClose)) java_virtual_method(c23_receiver, "mayClose", "mayClose()", (void*) &GDProjectEditor_mayClose))(c23_receiver); })))) {
                    return;
                }
                J_S(J_SET(event->doit, false));
                J_S(J_SET(event->type, J_LS(SWT_staticInit(), SWT_None)));
                if (J_X(({ void* c23_receiver = (void*) (shell); ((typeof(&Decorations_getMinimized)) java_virtual_method(c23_receiver, "getMinimized", "getMinimized()", (void*) &Decorations_getMinimized))(c23_receiver); }))) {
                    J_S(({ void* c23_receiver = (void*) (shell); ((typeof(&Decorations_setMinimized)) java_virtual_method(c23_receiver, "setMinimized", "setMinimized(boolean|)", (void*) &Decorations_setMinimized))(c23_receiver, false); }));
                }
                J_S(({ void* c23_receiver = (void*) (shell); ((typeof(&Shell_setActive)) java_virtual_method(c23_receiver, "setActive", "setActive()", (void*) &Shell_setActive))(c23_receiver); }));
}

static void GDSwtWindow_Anon2_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtWindow_Anon2", nullptr);
    java_register_class_name("GDSwtWindow_Anon2", "org.allbinary.game.init.GDSwtWindow$2");
    java_register_interfaces("GDSwtWindow_Anon2", "1");
    java_register_method("GDSwtWindow_Anon2", "handleEvent", (void*) GDSwtWindow_Anon2_handleEvent);
    registered = true;
}

static void* GDSwtWindow_Anon2_alloc(void* outer_this) {
    GDSwtWindow_Anon2_register();
    GDSwtWindow_Anon2* java_anon = JAVA_NEW(GDSwtWindow_Anon2);
    J_PUT(java_anon->outer_this, outer_this);
    return java_anon;
}

static void* GDSwtWindow_Anon2_initFields(void* java_self) {
    GDSwtWindow_Anon2* java_anon = java_self;
    (void) java_anon;
    GDSwtWindow* this = java_anon->outer_this;
    (void) this;
    return java_anon;
}


static void GDSwtWindow_Anon3_run(void* java_self) {
    GDSwtWindow_Anon3* java_anon = java_self;
    (void) java_anon;
    GDSwtWindow* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
                J_S(GDSwtWindow_closeShells(display));
}

static void GDSwtWindow_Anon3_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtWindow_Anon3", nullptr);
    java_register_class_name("GDSwtWindow_Anon3", "org.allbinary.game.init.GDSwtWindow$3");
    java_register_interfaces("GDSwtWindow_Anon3", "1");
    java_register_method("GDSwtWindow_Anon3", "run", (void*) GDSwtWindow_Anon3_run);
    registered = true;
}

static void* GDSwtWindow_Anon3_alloc(void* outer_this, EclipseDisplay* display) {
    GDSwtWindow_Anon3_register();
    GDSwtWindow_Anon3* java_anon = JAVA_NEW(GDSwtWindow_Anon3);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->display, display);
    return java_anon;
}

static void* GDSwtWindow_Anon3_initFields(void* java_self) {
    GDSwtWindow_Anon3* java_anon = java_self;
    (void) java_anon;
    GDSwtWindow* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
    return java_anon;
}


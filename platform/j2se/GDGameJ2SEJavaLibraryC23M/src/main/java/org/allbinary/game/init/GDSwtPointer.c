// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDSwtPointer.h"
#include "org/eclipse/swt/SWT.h"
#include "org/eclipse/swt/graphics/Cursor.h"
#include "org/eclipse/swt/graphics/ImageData.h"
#include "org/eclipse/swt/graphics/PaletteData.h"
#include "org/eclipse/swt/widgets/EclipseDisplay.h"
#include "org/eclipse/swt/widgets/EclipseEvent.h"
#include "org/eclipse/swt/widgets/Listener.h"
#include "org/eclipse/swt/widgets/Shell.h"

// Java anonymous class new Runnable() { ... }
typedef struct GDSwtPointer_Anon1 GDSwtPointer_Anon1;
static void* GDSwtPointer_Anon1_alloc(void* outer_this, EclipseDisplay* display);
static void* GDSwtPointer_Anon1_initFields(void* java_self);

// Java anonymous class new Listener() { ... }
typedef struct GDSwtPointer_Anon2 GDSwtPointer_Anon2;
static void* GDSwtPointer_Anon2_alloc(void* outer_this);
static void* GDSwtPointer_Anon2_initFields(void* java_self);

// Java anonymous class new Runnable() { ... }
typedef struct GDSwtPointer_Anon3 GDSwtPointer_Anon3;
static void* GDSwtPointer_Anon3_alloc(void* outer_this, EclipseDisplay* display, bool show);
static void* GDSwtPointer_Anon3_initFields(void* java_self);

// Java anonymous class new Listener() { ... }
typedef struct GDSwtPointer_Anon4 GDSwtPointer_Anon4;
static void* GDSwtPointer_Anon4_alloc(void* outer_this, Cursor* hidden);
static void* GDSwtPointer_Anon4_initFields(void* java_self);


JAVA_REFS_OF(GDSwtPointer, &GDPointer_refs, JAVA_FIELD_OFFSET(GDSwtPointer, tracking), -1);



static void GDSwtPointer_track(GDSwtPointer* this, EclipseDisplay* display);


static void GDSwtPointer_updateShells(GDSwtPointer* this, EclipseDisplay* display, bool show);

static Cursor* GDSwtPointer_hiddenCursor(GDSwtPointer* this, EclipseDisplay* display, Shell* shell);

static void GDSwtPointer_staticInitBody(void) {
    GDPointer_staticInit();
}

void GDSwtPointer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtPointer", GDSwtPointer_staticInitBody);
}

void GDSwtPointer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtPointer", "GDPointer");
    java_register_class_name("GDSwtPointer", "org.allbinary.game.init.GDSwtPointer");
    java_register_method("GDSwtPointer", "<new>", (void*) GDSwtPointer_new);
    java_register_method("GDSwtPointer", "watchButtons", (void*) GDSwtPointer_watchButtons);
    java_register_method("GDSwtPointer", "watchButtons()", (void*) GDSwtPointer_watchButtons);
    java_register_method("GDSwtPointer", "watchButtons@1", (void*) GDSwtPointer_watchButtons);
    java_register_method("GDSwtPointer", "track", (void*) GDSwtPointer_track);
    java_register_method("GDSwtPointer", "track(EclipseDisplay|)", (void*) GDSwtPointer_track);
    java_register_method("GDSwtPointer", "track@2", (void*) GDSwtPointer_track);
    java_register_method("GDSwtPointer", "updateCursor", (void*) GDSwtPointer_updateCursor);
    java_register_method("GDSwtPointer", "updateCursor(boolean|)", (void*) GDSwtPointer_updateCursor);
    java_register_method("GDSwtPointer", "updateCursor@2", (void*) GDSwtPointer_updateCursor);
    java_register_method("GDSwtPointer", "updateShells", (void*) GDSwtPointer_updateShells);
    java_register_method("GDSwtPointer", "updateShells(EclipseDisplay|boolean|)", (void*) GDSwtPointer_updateShells);
    java_register_method("GDSwtPointer", "updateShells@3", (void*) GDSwtPointer_updateShells);
    java_register_method("GDSwtPointer", "hiddenCursor", (void*) GDSwtPointer_hiddenCursor);
    java_register_method("GDSwtPointer", "hiddenCursor(EclipseDisplay|Shell|)", (void*) GDSwtPointer_hiddenCursor);
    java_register_method("GDSwtPointer", "hiddenCursor@3", (void*) GDSwtPointer_hiddenCursor);
    registered = true;
}

static void GDSwtPointer_initFields(GDSwtPointer* this) {
    
}

void GDSwtPointer_init(GDSwtPointer* this) {
    GDSwtPointer_register();
    GDSwtPointer_staticInit();
    GDPointer_init(&this->base);
    GDSwtPointer_initFields(this);
}

GDSwtPointer* GDSwtPointer_new(void) {
    GDSwtPointer* this = JAVA_NEW(GDSwtPointer);
    GDSwtPointer_init(this);
    return this;
}


void GDSwtPointer_watchButtons(GDSwtPointer* this) {
        J_VAR(EclipseDisplay*, display, J_X(EclipseDisplay_getDefault()));
        if (J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); }))) {
            return;
        }
        J_S(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_asyncExec)) java_virtual_method(c23_receiver, "asyncExec", "asyncExec(Runnable|)", (void*) &EclipseDisplay_asyncExec))(c23_receiver, J_X(GDSwtPointer_Anon1_initFields(GDSwtPointer_Anon1_alloc(this, display)))); }));
}


static void GDSwtPointer_track(GDSwtPointer* this, EclipseDisplay* display) {
        if (J_X(J_F(this->tracking) || J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); })))) {
            return;
        }
        J_S(J_SET(this->tracking, true));
        J_S(({ auto jo1 = J_X(J_LS(SWT_staticInit(), SWT_MouseDown)); ({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_addFilter)) java_virtual_method(c23_receiver, "addFilter", "addFilter(int|Listener|)", (void*) &EclipseDisplay_addFilter))(c23_receiver, jo1, J_X(GDSwtPointer_Anon2_initFields(GDSwtPointer_Anon2_alloc(this)))); }); }));
}


void GDSwtPointer_updateCursor(GDSwtPointer* this, bool show) {
        J_VAR(EclipseDisplay*, display, J_X(EclipseDisplay_getDefault()));
        if (J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); }))) {
            return;
        }
        J_S(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_asyncExec)) java_virtual_method(c23_receiver, "asyncExec", "asyncExec(Runnable|)", (void*) &EclipseDisplay_asyncExec))(c23_receiver, J_X(GDSwtPointer_Anon3_initFields(GDSwtPointer_Anon3_alloc(this, display, show)))); }));
}


static void GDSwtPointer_updateShells(GDSwtPointer* this, EclipseDisplay* display, bool show) {
        J_VAR(const char*, key, J_X(Class_getName("GDSwtPointer")));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_getShells)) java_virtual_method(c23_receiver, "getShells", "getShells()", (void*) &EclipseDisplay_getShells))(c23_receiver); }))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(Shell*, shell, java_iterator_7 == nullptr ? J_F(((Shell**) java_iterable_7)[java_index_7]) : (Shell*) java_iterator_next(java_iterator_7));
            if (J_X(J_X(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &Widget_isDisposed))(c23_receiver); })) || J_X(J_X(Control_getParent(shell)) != nullptr))) {
                continue;
            }
            if (show) {
                if (J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_getData2)) java_virtual_method(c23_receiver, "getData@2", "getData(String|)", (void*) &Widget_getData2))(c23_receiver, key); })), "Cursor"))) {
                    J_S(Control_setCursor(shell, J_X(((Cursor*) J_X(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_getData2)) java_virtual_method(c23_receiver, "getData@2", "getData(String|)", (void*) &Widget_getData2))(c23_receiver, J_X(java_concat(key, ".original"))); }))))));
                }
            } else {
                if (J_X(!(J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_getData2)) java_virtual_method(c23_receiver, "getData@2", "getData(String|)", (void*) &Widget_getData2))(c23_receiver, key); })), "Cursor"))))) {
                    J_S(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_setData3)) java_virtual_method(c23_receiver, "setData@3", "setData(String|Any|)", (void*) &Widget_setData3))(c23_receiver, key, J_X(GDSwtPointer_hiddenCursor(this, display, shell))); }));
                }
                if (J_X(({ auto jo1 = J_X(J_X(Control_getCursor(shell))); (bool) (jo1 != J_X(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_getData2)) java_virtual_method(c23_receiver, "getData@2", "getData(String|)", (void*) &Widget_getData2))(c23_receiver, key); }))); }))) {
                    J_S(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_setData3)) java_virtual_method(c23_receiver, "setData@3", "setData(String|Any|)", (void*) &Widget_setData3))(c23_receiver, J_X(java_concat(key, ".original")), J_X(Control_getCursor(shell))); }));
                    J_S(Control_setCursor(shell, J_X(((Cursor*) J_X(({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_getData2)) java_virtual_method(c23_receiver, "getData@2", "getData(String|)", (void*) &Widget_getData2))(c23_receiver, key); }))))));
                }
            }
            }
        }
}


static Cursor* GDSwtPointer_hiddenCursor(GDSwtPointer* this, EclipseDisplay* display, Shell* shell) {
        J_VAR(ImageData*, image, J_X(({ ImageData_staticInit(); ImageData_new(16, 16, 24, J_X(PaletteData_new3(0xff0000, 0xff00, 0xff))); })));
        J_S(J_SET(image->alphaData, J_X(JAVA_ARRAY_NEW(int8_t, 256))));
        J_VAR(Cursor*, hidden, J_X(Cursor_new4(display, image, 0, 0)));
        J_S(({ auto jo1 = J_X(J_LS(SWT_staticInit(), SWT_Dispose)); ({ void* c23_receiver = (void*) (shell); ((typeof(&Widget_addListener)) java_virtual_method(c23_receiver, "addListener", "addListener(int|Listener|)", (void*) &Widget_addListener))(c23_receiver, jo1, J_X(GDSwtPointer_Anon4_initFields(GDSwtPointer_Anon4_alloc(this, hidden)))); }); }));
        return J_X(hidden);
}

struct GDSwtPointer_Anon1 {
    void* outer_this;
    EclipseDisplay* display;
};
static JAVA_REFS_OF(GDSwtPointer_Anon1, nullptr, JAVA_FIELD_OFFSET(GDSwtPointer_Anon1, outer_this), JAVA_FIELD_OFFSET(GDSwtPointer_Anon1, display));

struct GDSwtPointer_Anon2 {
    void* outer_this;
};
static JAVA_REFS_OF(GDSwtPointer_Anon2, nullptr, JAVA_FIELD_OFFSET(GDSwtPointer_Anon2, outer_this));

struct GDSwtPointer_Anon3 {
    void* outer_this;
    EclipseDisplay* display;
    bool show;
};
static JAVA_REFS_OF(GDSwtPointer_Anon3, nullptr, JAVA_FIELD_OFFSET(GDSwtPointer_Anon3, outer_this), JAVA_FIELD_OFFSET(GDSwtPointer_Anon3, display), JAVA_FIELD_OFFSET(GDSwtPointer_Anon3, show));

struct GDSwtPointer_Anon4 {
    void* outer_this;
    Cursor* hidden;
};
static JAVA_REFS_OF(GDSwtPointer_Anon4, nullptr, JAVA_FIELD_OFFSET(GDSwtPointer_Anon4, outer_this), JAVA_FIELD_OFFSET(GDSwtPointer_Anon4, hidden));

static void GDSwtPointer_Anon1_run(void* java_self);
static void GDSwtPointer_Anon2_handleEvent(void* java_self, EclipseEvent* event);
static void GDSwtPointer_Anon3_run(void* java_self);
static void GDSwtPointer_Anon4_handleEvent(void* java_self, EclipseEvent* event);

static void GDSwtPointer_Anon1_run(void* java_self) {
    GDSwtPointer_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
                J_S(GDSwtPointer_track(this, display));
}

static void GDSwtPointer_Anon1_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtPointer_Anon1", nullptr);
    java_register_class_name("GDSwtPointer_Anon1", "org.allbinary.game.init.GDSwtPointer$1");
    java_register_interfaces("GDSwtPointer_Anon1", "1");
    java_register_method("GDSwtPointer_Anon1", "run", (void*) GDSwtPointer_Anon1_run);
    registered = true;
}

static void* GDSwtPointer_Anon1_alloc(void* outer_this, EclipseDisplay* display) {
    GDSwtPointer_Anon1_register();
    GDSwtPointer_Anon1* java_anon = JAVA_NEW(GDSwtPointer_Anon1);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->display, display);
    return java_anon;
}

static void* GDSwtPointer_Anon1_initFields(void* java_self) {
    GDSwtPointer_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
    return java_anon;
}


static void GDSwtPointer_Anon2_handleEvent(void* java_self, EclipseEvent* event) {
    GDSwtPointer_Anon2* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
                J_S(((typeof(&GDPointer_recordButton)) java_virtual_method(this, "recordButton", "recordButton(int|)", (void*) &GDPointer_recordButton))((void*) this, J_F(event->button)));
}

static void GDSwtPointer_Anon2_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtPointer_Anon2", nullptr);
    java_register_class_name("GDSwtPointer_Anon2", "org.allbinary.game.init.GDSwtPointer$2");
    java_register_interfaces("GDSwtPointer_Anon2", "1");
    java_register_method("GDSwtPointer_Anon2", "handleEvent", (void*) GDSwtPointer_Anon2_handleEvent);
    registered = true;
}

static void* GDSwtPointer_Anon2_alloc(void* outer_this) {
    GDSwtPointer_Anon2_register();
    GDSwtPointer_Anon2* java_anon = JAVA_NEW(GDSwtPointer_Anon2);
    J_PUT(java_anon->outer_this, outer_this);
    return java_anon;
}

static void* GDSwtPointer_Anon2_initFields(void* java_self) {
    GDSwtPointer_Anon2* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
    return java_anon;
}


static void GDSwtPointer_Anon3_run(void* java_self) {
    GDSwtPointer_Anon3* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
    bool show = java_anon->show;
    (void) show;
                J_S(GDSwtPointer_updateShells(this, display, show));
}

static void GDSwtPointer_Anon3_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtPointer_Anon3", nullptr);
    java_register_class_name("GDSwtPointer_Anon3", "org.allbinary.game.init.GDSwtPointer$3");
    java_register_interfaces("GDSwtPointer_Anon3", "1");
    java_register_method("GDSwtPointer_Anon3", "run", (void*) GDSwtPointer_Anon3_run);
    registered = true;
}

static void* GDSwtPointer_Anon3_alloc(void* outer_this, EclipseDisplay* display, bool show) {
    GDSwtPointer_Anon3_register();
    GDSwtPointer_Anon3* java_anon = JAVA_NEW(GDSwtPointer_Anon3);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->display, display);
    J_PUT(java_anon->show, show);
    return java_anon;
}

static void* GDSwtPointer_Anon3_initFields(void* java_self) {
    GDSwtPointer_Anon3* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
    bool show = java_anon->show;
    (void) show;
    return java_anon;
}


static void GDSwtPointer_Anon4_handleEvent(void* java_self, EclipseEvent* event) {
    GDSwtPointer_Anon4* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
    Cursor* hidden = java_anon->hidden;
    (void) hidden;
                J_S(({ void* c23_receiver = (void*) (hidden); ((typeof(&Resource_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Resource_dispose))(c23_receiver); }));
}

static void GDSwtPointer_Anon4_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtPointer_Anon4", nullptr);
    java_register_class_name("GDSwtPointer_Anon4", "org.allbinary.game.init.GDSwtPointer$4");
    java_register_interfaces("GDSwtPointer_Anon4", "1");
    java_register_method("GDSwtPointer_Anon4", "handleEvent", (void*) GDSwtPointer_Anon4_handleEvent);
    registered = true;
}

static void* GDSwtPointer_Anon4_alloc(void* outer_this, Cursor* hidden) {
    GDSwtPointer_Anon4_register();
    GDSwtPointer_Anon4* java_anon = JAVA_NEW(GDSwtPointer_Anon4);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->hidden, hidden);
    return java_anon;
}

static void* GDSwtPointer_Anon4_initFields(void* java_self) {
    GDSwtPointer_Anon4* java_anon = java_self;
    (void) java_anon;
    GDSwtPointer* this = java_anon->outer_this;
    (void) this;
    Cursor* hidden = java_anon->hidden;
    (void) hidden;
    return java_anon;
}


// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDSwtClipboard.h"
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#include "org/eclipse/swt/SWT.h"
#include "org/eclipse/swt/dnd/Clipboard.h"
#include "org/eclipse/swt/dnd/TextTransfer.h"
#include "org/eclipse/swt/dnd/Transfer.h"
#include "org/eclipse/swt/widgets/EclipseDisplay.h"
#include "org/eclipse/swt/widgets/EclipseEvent.h"
#include "org/eclipse/swt/widgets/Listener.h"
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#endif

// Java anonymous class new Runnable() { ... }
typedef struct GDSwtClipboard_Anon1 GDSwtClipboard_Anon1;
static void* GDSwtClipboard_Anon1_alloc(void* outer_this, EclipseDisplay* display);
static void* GDSwtClipboard_Anon1_initFields(void* java_self);

// Java anonymous class new Listener() { ... }
typedef struct GDSwtClipboard_Anon2 GDSwtClipboard_Anon2;
static void* GDSwtClipboard_Anon2_alloc(void* outer_this, EclipseDisplay* display);
static void* GDSwtClipboard_Anon2_initFields(void* java_self);


JAVA_REFS_OF(GDSwtClipboard, &GDClipboard_refs, JAVA_FIELD_OFFSET(GDSwtClipboard, isWatching), -1);



static void GDSwtClipboard_watch(GDSwtClipboard* this, EclipseDisplay* display);

static bool GDSwtClipboard_isTaken(EclipseDisplay* display, EclipseEvent* event);

static int32_t GDSwtClipboard_key(int32_t code);

static void GDSwtClipboard_copy(EclipseDisplay* display, const char* text);

static bool GDSwtClipboard_paste(EclipseDisplay* display);

static void GDSwtClipboard_staticInitBody(void) {
    GDClipboard_staticInit();
}

void GDSwtClipboard_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDSwtClipboard", GDSwtClipboard_staticInitBody);
}

void GDSwtClipboard_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtClipboard", "GDClipboard");
    java_register_class_name("GDSwtClipboard", "org.allbinary.game.init.GDSwtClipboard");
    java_register_method("GDSwtClipboard", "<new>", (void*) GDSwtClipboard_new);
    java_register_method("GDSwtClipboard", "watchPaste", (void*) GDSwtClipboard_watchPaste);
    java_register_method("GDSwtClipboard", "watchPaste()", (void*) GDSwtClipboard_watchPaste);
    java_register_method("GDSwtClipboard", "watchPaste@1", (void*) GDSwtClipboard_watchPaste);
    java_register_method("GDSwtClipboard", "watch", (void*) GDSwtClipboard_watch);
    java_register_method("GDSwtClipboard", "watch(EclipseDisplay|)", (void*) GDSwtClipboard_watch);
    java_register_method("GDSwtClipboard", "watch@2", (void*) GDSwtClipboard_watch);
    registered = true;
}

static void GDSwtClipboard_initFields(GDSwtClipboard* this) {
    
}

void GDSwtClipboard_init(GDSwtClipboard* this) {
    GDSwtClipboard_register();
    GDSwtClipboard_staticInit();
    GDClipboard_init(&this->base);
    GDSwtClipboard_initFields(this);
}

GDSwtClipboard* GDSwtClipboard_new(void) {
    GDSwtClipboard* this = JAVA_NEW(GDSwtClipboard);
    GDSwtClipboard_init(this);
    return this;
}


void GDSwtClipboard_watchPaste(GDSwtClipboard* this) {
        J_VAR(EclipseDisplay*, display, J_X(EclipseDisplay_getDefault()));
        if (J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); }))) {
            return;
        }
        J_S(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_asyncExec)) java_virtual_method(c23_receiver, "asyncExec", "asyncExec(Runnable|)", (void*) &EclipseDisplay_asyncExec))(c23_receiver, J_X(GDSwtClipboard_Anon1_initFields(GDSwtClipboard_Anon1_alloc(this, display)))); }));
}


static void GDSwtClipboard_watch(GDSwtClipboard* this, EclipseDisplay* display) {
        if (J_X(J_F(this->isWatching) || J_X(({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDevice_isDisposed)) java_virtual_method(c23_receiver, "isDisposed", "isDisposed()", (void*) &EclipseDevice_isDisposed))(c23_receiver); })))) {
            return;
        }
        J_S(J_SET(this->isWatching, true));
        J_S(({ auto jo1 = J_X(J_LS(SWT_staticInit(), SWT_KeyDown)); ({ void* c23_receiver = (void*) (display); ((typeof(&EclipseDisplay_addFilter)) java_virtual_method(c23_receiver, "addFilter", "addFilter(int|Listener|)", (void*) &EclipseDisplay_addFilter))(c23_receiver, jo1, J_X(GDSwtClipboard_Anon2_initFields(GDSwtClipboard_Anon2_alloc(this, display)))); }); }));
}


static bool GDSwtClipboard_isTaken(EclipseDisplay* display, EclipseEvent* event) {
    GDSwtClipboard_staticInit();
        int32_t keys = J_X(J_X(J_F(event->stateMask) & J_LS(SWT_staticInit(), SWT_MODIFIER_MASK)));
        bool isControl = J_X(J_X(J_X(keys == J_LS(SWT_staticInit(), SWT_MOD1)) || J_X(keys == (J_X(J_LS(SWT_staticInit(), SWT_MOD1) | J_LS(SWT_staticInit(), SWT_SHIFT))))));
        if (J_X(J_X(J_X(keys == J_LS(SWT_staticInit(), SWT_MOD1)) && J_X(J_F(event->keyCode) == u'v')) || J_X(J_X(keys == J_LS(SWT_staticInit(), SWT_SHIFT)) && J_X(J_F(event->keyCode) == J_LS(SWT_staticInit(), SWT_INSERT))))) {
            return J_X(J_X(GDSwtClipboard_paste(display)));
        }
        if (J_X(J_X(keys == J_LS(SWT_staticInit(), SWT_MOD1)) && (J_X(J_X(J_F(event->keyCode) == u'c') || J_X(J_F(event->keyCode) == u'x'))))) {
            J_VAR(const char*, text, J_X(({ void* c23_receiver = (void*) (J_X(GDTextInputFocus_getInstance())); ((typeof(&GDTextInputFocus_copy)) java_virtual_method(c23_receiver, "copy", "copy(boolean|)", (void*) &GDTextInputFocus_copy))(c23_receiver, J_X(((bool) ((bool) (J_F(event->keyCode) == u'x'))))); })));
            if (J_X(J_X(((int32_t) strlen(text))) > 0)) {
                J_S(GDSwtClipboard_copy(display, text));
                return true;
            }
        }
        uint16_t typed = J_X(J_X((J_X(((uint16_t) (J_X(J_X(isControl && J_X(J_F(event->keyCode) > 31)) && J_X(J_F(event->keyCode) < 127)) ? J_X(((uint16_t) J_F(event->keyCode))) : J_F(event->character)))))));
        return J_X(J_X(({ auto jo1 = J_X(J_X(GDTextInputFocus_getInstance())); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDTextInputFocus_key)) java_virtual_method(c23_receiver, "key", "key(int|char|boolean|boolean|)", (void*) &GDTextInputFocus_key))(c23_receiver, J_X(GDSwtClipboard_key(J_F(event->keyCode))), (((uint16_t) (typed < 32 || typed == 127 ? ((uint16_t) 0) : typed))), J_X(((bool) ((bool) ((J_X(keys & J_LS(SWT_staticInit(), SWT_SHIFT))) != 0)))), isControl); }); })));
}


static int32_t GDSwtClipboard_key(int32_t code) {
    GDSwtClipboard_staticInit();
        if (J_X(code == J_LS(SWT_staticInit(), SWT_BS))) {
            return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_BACKSPACE));
        }
        if (J_X(code == J_LS(SWT_staticInit(), SWT_DEL))) {
            return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_DELETE));
        }
        if (J_X(code == J_LS(SWT_staticInit(), SWT_ARROW_LEFT))) {
            return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_LEFT));
        }
        if (J_X(code == J_LS(SWT_staticInit(), SWT_ARROW_RIGHT))) {
            return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_RIGHT));
        }
        if (J_X(code == J_LS(SWT_staticInit(), SWT_HOME))) {
            return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_HOME));
        }
        if (J_X(code == J_LS(SWT_staticInit(), SWT_END))) {
            return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_END));
        }
        if (J_X(J_X(code == J_LS(SWT_staticInit(), SWT_CR)) || J_X(code == J_LS(SWT_staticInit(), SWT_KEYPAD_CR)))) {
            return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_ENTER));
        }
        return J_X(J_X((J_X(code == J_LS(SWT_staticInit(), SWT_ESC)) ? J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_ESCAPE) : J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_KEY_NONE))));
}


static void GDSwtClipboard_copy(EclipseDisplay* display, const char* text) {
    GDSwtClipboard_staticInit();
        J_VAR(Clipboard*, clipboard, J_X(Clipboard_new(display)));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (clipboard); ((typeof(&Clipboard_setContents3)) java_virtual_method(c23_receiver, "setContents@3", "setContents(Any[]|Transfer[]|)", (void*) &Clipboard_setContents3))(c23_receiver, J_X(((void**) JAVA_ARRAY_FROM(void*, 1, (void*[]){ JAVA_BOX(text) }))), J_X(((Transfer**) JAVA_ARRAY_FROM(Transfer*, 1, (Transfer*[]){ J_X(TextTransfer_getInstance()) })))); }));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (clipboard); ((typeof(&Clipboard_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Clipboard_dispose))(c23_receiver); }));
        }
        java_try_rethrow(&jtry1);
        }
}


static bool GDSwtClipboard_paste(EclipseDisplay* display) {
    GDSwtClipboard_staticInit();
        J_VAR(Clipboard*, clipboard, J_X(Clipboard_new(display)));
        {
        JAVA_TRY_BEGIN(jtry2);
        volatile int32_t jexit2 = 0;
        J_VAR0(bool volatile, jresult2);
        if (setjmp(jtry2.jumpBuffer) == 0) {
            J_VAR(void*, text, J_X(({ void* c23_receiver = (void*) (clipboard); ((typeof(&Clipboard_getContents2)) java_virtual_method(c23_receiver, "getContents@2", "getContents(Transfer|)", (void*) &Clipboard_getContents2))(c23_receiver, J_X(TextTransfer_getInstance())); })));
            { J_S(J_SETV(jresult2, J_X(({ auto jo1 = J_X(J_X(GDTextInputFocus_getInstance())); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDTextInputFocus_paste)) java_virtual_method(c23_receiver, "paste", "paste(String|)", (void*) &GDTextInputFocus_paste))(c23_receiver, J_X((text == nullptr ? "" : J_X(java_to_string(text))))); }); })))); jexit2 = 1; goto jfinally2; }
        }
        jfinally2:
        java_try_leave(&jtry2);
        {
            J_S(({ void* c23_receiver = (void*) (clipboard); ((typeof(&Clipboard_dispose)) java_virtual_method(c23_receiver, "dispose", "dispose()", (void*) &Clipboard_dispose))(c23_receiver); }));
        }
        java_try_rethrow(&jtry2);
        if (jexit2 == 1) { return J_X(jresult2); }
        }
}

struct GDSwtClipboard_Anon1 {
    void* outer_this;
    EclipseDisplay* display;
};
static JAVA_REFS_OF(GDSwtClipboard_Anon1, nullptr, JAVA_FIELD_OFFSET(GDSwtClipboard_Anon1, outer_this), JAVA_FIELD_OFFSET(GDSwtClipboard_Anon1, display));

struct GDSwtClipboard_Anon2 {
    void* outer_this;
    EclipseDisplay* display;
};
static JAVA_REFS_OF(GDSwtClipboard_Anon2, nullptr, JAVA_FIELD_OFFSET(GDSwtClipboard_Anon2, outer_this), JAVA_FIELD_OFFSET(GDSwtClipboard_Anon2, display));

static void GDSwtClipboard_Anon1_run(void* java_self);
static void GDSwtClipboard_Anon2_handleEvent(void* java_self, EclipseEvent* event);

static void GDSwtClipboard_Anon1_run(void* java_self) {
    GDSwtClipboard_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtClipboard* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
                J_S(GDSwtClipboard_watch(this, display));
}

static void GDSwtClipboard_Anon1_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtClipboard_Anon1", nullptr);
    java_register_class_name("GDSwtClipboard_Anon1", "org.allbinary.game.init.GDSwtClipboard$1");
    java_register_interfaces("GDSwtClipboard_Anon1", "1");
    java_register_method("GDSwtClipboard_Anon1", "run", (void*) GDSwtClipboard_Anon1_run);
    registered = true;
}

static void* GDSwtClipboard_Anon1_alloc(void* outer_this, EclipseDisplay* display) {
    GDSwtClipboard_Anon1_register();
    GDSwtClipboard_Anon1* java_anon = JAVA_NEW(GDSwtClipboard_Anon1);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->display, display);
    return java_anon;
}

static void* GDSwtClipboard_Anon1_initFields(void* java_self) {
    GDSwtClipboard_Anon1* java_anon = java_self;
    (void) java_anon;
    GDSwtClipboard* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
    return java_anon;
}


static void GDSwtClipboard_Anon2_handleEvent(void* java_self, EclipseEvent* event) {
    GDSwtClipboard_Anon2* java_anon = java_self;
    (void) java_anon;
    GDSwtClipboard* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
                if (J_X(GDSwtClipboard_isTaken(display, event))) {
                    J_S(J_SET(event->type, J_LS(SWT_staticInit(), SWT_None)));
                    J_S(J_SET(event->doit, false));
                }
}

static void GDSwtClipboard_Anon2_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSwtClipboard_Anon2", nullptr);
    java_register_class_name("GDSwtClipboard_Anon2", "org.allbinary.game.init.GDSwtClipboard$2");
    java_register_interfaces("GDSwtClipboard_Anon2", "1");
    java_register_method("GDSwtClipboard_Anon2", "handleEvent", (void*) GDSwtClipboard_Anon2_handleEvent);
    registered = true;
}

static void* GDSwtClipboard_Anon2_alloc(void* outer_this, EclipseDisplay* display) {
    GDSwtClipboard_Anon2_register();
    GDSwtClipboard_Anon2* java_anon = JAVA_NEW(GDSwtClipboard_Anon2);
    J_PUT(java_anon->outer_this, outer_this);
    J_PUT(java_anon->display, display);
    return java_anon;
}

static void* GDSwtClipboard_Anon2_initFields(void* java_self) {
    GDSwtClipboard_Anon2* java_anon = java_self;
    (void) java_anon;
    GDSwtClipboard* this = java_anon->outer_this;
    (void) this;
    EclipseDisplay* display = java_anon->display;
    (void) display;
    return java_anon;
}


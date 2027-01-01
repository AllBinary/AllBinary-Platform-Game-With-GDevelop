// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDNativePreview.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#if __has_include("org/allbinary/game/canvas/GDPreview.h")
#include "org/allbinary/game/canvas/GDPreview.h"
#endif
#if __has_include("org/allbinary/game/canvas/Process.h")
#include "org/allbinary/game/canvas/Process.h"
#endif


// A process waits when nobody reads what it prints. 
typedef struct GDNativePreview_Output GDNativePreview_Output;
struct GDNativePreview_Output {
    Runnable Runnable_interface;
    InputStream* input;
};
extern const JavaRefs GDNativePreview_Output_refs;


GDNativePreview_Output* GDNativePreview_Output_new(InputStream* input);
    
void GDNativePreview_Output_init(GDNativePreview_Output* this, InputStream* input);
    
void GDNativePreview_Output_run(GDNativePreview_Output* this);
#define GDNativePreview_Output_new1 GDNativePreview_Output_new
#define GDNativePreview_Output_init1 GDNativePreview_Output_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDNativePreview_Output_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDNativePreview_Output_register(void);

    
    
static const char* GDNativePreview_LOAD = "load?project=";
static const char* GDNativePreview_EDITED = "&game=";
static const char* GDNativePreview_STOP = "stop";
static const char* GDNativePreview_PROTOCOL = "\"protocol\":3";
static const char* GDNativePreview_ENCODING = "UTF-8";
static const char* GDNativePreview_STATUS = "status";
static const char* GDNativePreview_SHOW = "show";
static const char* GDNativePreview_OPEN = "open";
static constexpr int32_t GDNativePreview_HELD_MILLIS = 500;
static constexpr int32_t GDNativePreview_TRIES = 100;
static constexpr int32_t GDNativePreview_TRY_MILLIS = 200;
static constexpr int32_t GDNativePreview_CONNECT_MILLIS = 1000;
static constexpr int32_t GDNativePreview_READ_MILLIS = 5000;
JAVA_REFS_OF(GDNativePreview, &GDPreview_refs, JAVA_FIELD_OFFSET(GDNativePreview, logUtil), JAVA_FIELD_OFFSET(GDNativePreview, lockObject), JAVA_FIELD_OFFSET(GDNativePreview, home), JAVA_FIELD_OFFSET(GDNativePreview, address), JAVA_FIELD_OFFSET(GDNativePreview, project), JAVA_FIELD_OFFSET(GDNativePreview, edited), JAVA_FIELD_OFFSET(GDNativePreview, shownEdited), JAVA_FIELD_OFFSET(GDNativePreview, isShown), JAVA_FIELD_OFFSET(GDNativePreview, lastShow), JAVA_FIELD_OFFSET(GDNativePreview, isRunning), JAVA_FIELD_OFFSET(GDNativePreview, process), JAVA_FIELD_OFFSET(GDNativePreview, lastProject), -1);




static File* GDNativePreview_library(File* home);




static bool GDNativePreview_isHeld(GDNativePreview* this);

static void GDNativePreview_start(GDNativePreview* this);


static File* GDNativePreview_write(GDNativePreview* this, const char* text);

static bool GDNativePreview_connect(GDNativePreview* this);

static bool GDNativePreview_isAnswering(GDNativePreview* this);

static const char* GDNativePreview_request(GDNativePreview* this, const char* command);

static void GDNativePreview_open(GDNativePreview* this);

static void GDNativePreview_staticInitBody(void) {
    GDPreview_staticInit();
}

void GDNativePreview_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDNativePreview", GDNativePreview_staticInitBody);
}

void GDNativePreview_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNativePreview", "GDPreview");
    java_register_class_name("GDNativePreview", "org.allbinary.game.canvas.GDNativePreview");
    java_register_interfaces("GDNativePreview", " Runnable ");
    java_register_method("GDNativePreview", "load", (void*) GDNativePreview_load);
    java_register_method("GDNativePreview", "load(String|)", (void*) GDNativePreview_load);
    java_register_method("GDNativePreview", "load@2", (void*) GDNativePreview_load);
    java_register_method("GDNativePreview", "show", (void*) GDNativePreview_show1);
    java_register_method("GDNativePreview", "show()", (void*) GDNativePreview_show1);
    java_register_method("GDNativePreview", "show@1", (void*) GDNativePreview_show1);
    java_register_method("GDNativePreview", "show(String|String|)", (void*) GDNativePreview_show3);
    java_register_method("GDNativePreview", "show@3", (void*) GDNativePreview_show3);
    java_register_method("GDNativePreview", "isHeld", (void*) GDNativePreview_isHeld);
    java_register_method("GDNativePreview", "isHeld()", (void*) GDNativePreview_isHeld);
    java_register_method("GDNativePreview", "isHeld@1", (void*) GDNativePreview_isHeld);
    java_register_method("GDNativePreview", "start", (void*) GDNativePreview_start);
    java_register_method("GDNativePreview", "start()", (void*) GDNativePreview_start);
    java_register_method("GDNativePreview", "start@1", (void*) GDNativePreview_start);
    java_register_method("GDNativePreview", "run", (void*) GDNativePreview_run);
    java_register_method("GDNativePreview", "run()", (void*) GDNativePreview_run);
    java_register_method("GDNativePreview", "run@1", (void*) GDNativePreview_run);
    java_register_method("GDNativePreview", "write", (void*) GDNativePreview_write);
    java_register_method("GDNativePreview", "write(String|)", (void*) GDNativePreview_write);
    java_register_method("GDNativePreview", "write@2", (void*) GDNativePreview_write);
    java_register_method("GDNativePreview", "connect", (void*) GDNativePreview_connect);
    java_register_method("GDNativePreview", "connect()", (void*) GDNativePreview_connect);
    java_register_method("GDNativePreview", "connect@1", (void*) GDNativePreview_connect);
    java_register_method("GDNativePreview", "isAnswering", (void*) GDNativePreview_isAnswering);
    java_register_method("GDNativePreview", "isAnswering()", (void*) GDNativePreview_isAnswering);
    java_register_method("GDNativePreview", "isAnswering@1", (void*) GDNativePreview_isAnswering);
    java_register_method("GDNativePreview", "request", (void*) GDNativePreview_request);
    java_register_method("GDNativePreview", "request(String|)", (void*) GDNativePreview_request);
    java_register_method("GDNativePreview", "request@2", (void*) GDNativePreview_request);
    java_register_method("GDNativePreview", "open", (void*) GDNativePreview_open);
    java_register_method("GDNativePreview", "open()", (void*) GDNativePreview_open);
    java_register_method("GDNativePreview", "open@1", (void*) GDNativePreview_open);
    registered = true;
}

static void GDNativePreview_initFields(GDNativePreview* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->lockObject, J_X(java_object_new())));
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->lastProject, ""));
}


void GDNativePreview_installConfigured(void) {
    GDNativePreview_staticInit();
        J_VAR(const char*, home, J_X(System_getProperty("allbinary.gd.preview", "")));
        if (J_X(J_X(J_X(((int32_t) strlen(home))) == 0) || J_X(!J_X(File_isFile(J_X(GDNativePreview_library(J_X(File_new(home))))))))) {
            return;
        }
        J_S(GDPreview_install(J_X(({ auto jo1 = J_X(J_X(File_new(home))); GDNativePreview_new(jo1, J_X(Integer_intValue(J_X(Integer_getInteger("allbinary.gd.preview.port", 8097))))); }))));
        J_S(({ void* c23_receiver = (void*) (J_X(GDPreview_getInstance())); ((typeof(&GDPreview_load)) java_virtual_method(c23_receiver, "load", "load(String|)", (void*) &GDPreview_load))(c23_receiver, ""); }));
}


void GDNativePreview_init(GDNativePreview* this, File* home, int32_t port) {
    GDNativePreview_register();
    GDNativePreview_staticInit();
    GDPreview_init(&this->base);
    GDNativePreview_initFields(this);
        J_S(J_SET(this->home, J_X(File_getAbsoluteFile(home))));
        J_S(J_SET(this->address, J_X(java_concat(J_X(java_concat("http://127.0.0.1:", java_string_of(port))), "/"))));
}

GDNativePreview* GDNativePreview_new(File* home, int32_t port) {
    GDNativePreview* this = JAVA_NEW(GDNativePreview);
    GDNativePreview_init(this, home, port);
    return this;
}


static File* GDNativePreview_library(File* home) {
    GDNativePreview_staticInit();
        return J_X(J_X(File_new(J_X(File_new(home, "lib")), "preview.jar")));
}


void GDNativePreview_load(GDNativePreview* this, const char* path) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            J_S(J_SET(this->project, path));
            J_S(J_SET(this->edited, nullptr));
            J_S(J_SET(this->shownEdited, nullptr));
            J_S(GDNativePreview_start(this));
        }
}


void GDNativePreview_show1(GDNativePreview* this) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            if (J_X(GDNativePreview_isHeld(this))) {
                return;
            }
            J_S(J_SET(this->isShown, true));
            J_S(GDNativePreview_start(this));
        }
}


// Java overloaded method: C needs a different name
void GDNativePreview_show3(GDNativePreview* this, const char* path, const char* text) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            if (J_X(GDNativePreview_isHeld(this))) {
                return;
            }
            bool isSame = J_X(J_X(((bool) (text == nullptr ? J_X(J_F(this->shownEdited) == nullptr) : J_X(java_string_equals(text, J_F(this->shownEdited)))))));
            if (!isSame) {
                J_S(J_SET(this->project, path));
                J_S(J_SET(this->edited, text));
                J_S(J_SET(this->shownEdited, text));
            }
            J_S(J_SET(this->isShown, true));
            J_S(GDNativePreview_start(this));
        }
}


static bool GDNativePreview_isHeld(GDNativePreview* this) {
        int64_t time = J_X(J_X(java_current_time_millis()));
        bool isHeld = J_X(J_X(J_X(time - J_F(this->lastShow)) < ((int64_t) J_F(GDNativePreview_HELD_MILLIS))));
        J_S(J_SET(this->lastShow, time));
        return isHeld;
}


static void GDNativePreview_start(GDNativePreview* this) {
        if (J_X(!J_F(this->isRunning))) {
            J_S(J_SET(this->isRunning, true));
            J_VAR(Thread*, thread, J_X(Thread_new2(this, "GDPreview")));
            J_S(Thread_setDaemon(thread, true));
            J_S(({ void* c23_receiver = (void*) (thread); ((typeof(&Thread_start)) java_virtual_method(c23_receiver, "start", "start()", (void*) &Thread_start))(c23_receiver); }));
        }
}


void GDNativePreview_run(GDNativePreview* this) {
        while (true) {
            J_VAR0(const char*, nextProject);
            J_VAR0(const char*, nextEdited);
            bool isNextShown = false;
            { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
                J_S(J_SETV(nextProject, J_F(this->project)));
                J_S(J_SETV(nextEdited, J_F(this->edited)));
                J_S(isNextShown = J_F(this->isShown));
                J_S(J_SET(this->project, nullptr));
                J_S(J_SET(this->edited, nullptr));
                J_S(J_SET(this->isShown, false));
                if (nextProject == nullptr && !isNextShown) {
                    J_S(J_SET(this->isRunning, false));
                    return;
                }
            }
            { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
                bool isNew = J_X(J_X(GDNativePreview_connect(this)));
                J_VAR(const char*, path, J_X((nextProject == nullptr && isNew ? J_F(this->lastProject) : nextProject)));
                if (J_X(path != nullptr && J_X(J_X(((int32_t) strlen(path))) > 0))) {
                    J_S(J_SET(this->lastProject, path));
                    J_VAR(File*, file, J_X(File_new(path)));
                    J_VAR(const char*, command, J_X(java_concat(J_F(GDNativePreview_LOAD), J_X(URLEncoder_encode(J_X(File_getParent(J_X(File_getAbsoluteFile(file)))), J_F(GDNativePreview_ENCODING))))));
                    if (nextEdited != nullptr) {
                        J_S(J_SETV(command, J_X(java_concat(J_X(java_concat(command, J_F(GDNativePreview_EDITED))), J_X(URLEncoder_encode(J_X(File_getPath(J_X(GDNativePreview_write(this, nextEdited)))), J_F(GDNativePreview_ENCODING)))))));
                    }
                    J_S(GDNativePreview_request(this, command));
                }
                if (J_X(isNextShown && J_X(!J_X(java_string_equals(J_X(GDNativePreview_request(this, J_F(GDNativePreview_SHOW))), J_F(GDNativePreview_OPEN)))))) {
                    J_S(GDNativePreview_open(this));
                }
            } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
                J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, "The preview server did not answer", this, "run", e); }));
            } else { java_throw_exception(jtry1.exception); } }
        }
}


// throws IOException
static File* GDNativePreview_write(GDNativePreview* this, const char* text) {
        J_VAR(File*, folder, J_X(File_new(J_X(File_new(J_F(this->home), "work")), "edited")));
        J_S(File_mkdirs(folder));
        J_VAR(File*, file, J_X(File_new(folder, "game.json")));
        J_VAR(FileOutputStream*, output, J_X(FileOutputStream_new(file)));
        {
        JAVA_TRY_BEGIN(jtry2);
        if (setjmp(jtry2.jumpBuffer) == 0) {
            J_S(FileOutputStream_write(output, J_X(java_string_getBytes(text, J_F(GDNativePreview_ENCODING)))));
        }
        java_try_leave(&jtry2);
        {
            J_S(FileOutputStream_close(output));
        }
        java_try_rethrow(&jtry2);
        }
        return J_X(file);
}


// throws Exception
static bool GDNativePreview_connect(GDNativePreview* this) {
        if (J_X(GDNativePreview_isAnswering(this))) {
            if (J_X(J_X(java_string_indexOf(J_X(GDNativePreview_request(this, J_F(GDNativePreview_STATUS))), J_F(GDNativePreview_PROTOCOL))) >= 0)) {
                return false;
            }
            J_S(GDNativePreview_request(this, J_F(GDNativePreview_STOP)));
            for (int32_t index = 0; J_X(J_X(index < J_F(GDNativePreview_TRIES)) && J_X(GDNativePreview_isAnswering(this))); index++) {
                J_S(java_sleep(J_F(GDNativePreview_TRY_MILLIS)));
            }
        }
        J_VAR(const char*, java, J_X(System_getProperty("allbinary.gd.preview.java", J_X(File_getPath(J_X(File_new(J_X(File_new(J_X(System_getProperty("java.home")), "bin")), "java")))))));
        J_VAR(ProcessBuilder*, builder, J_X(ProcessBuilder_new(J_X(({ auto jo1 = J_X(J_X(java_concat("-Djava.io.tmpdir=", J_X(File_getPath(J_X(File_new(J_F(this->home), "work"))))))); auto jo2 = J_X(J_X(File_getPath(J_X(GDNativePreview_library(J_F(this->home)))))); auto jo3 = J_X(J_X(java_concat(java_string_of(J_X(URL_getPort(J_X(URL_new(J_F(this->address)))))), ""))); ((const char**) JAVA_ARRAY_FROM(const char*, 8, (const char*[]){ java, "-Xmx2500m", "-Dallbinary.preview.parent=true", jo1, "-jar", jo2, jo3, J_X(File_getPath(J_F(this->home))) })); })))));
        J_S(ProcessBuilder_directory(builder, J_X(File_new(J_X(File_new(J_F(this->home), "templates")), "GDToolJavaLibraryM"))));
        J_S(ProcessBuilder_redirectErrorStream(builder, true));
        J_S(J_SET(this->process, J_X(ProcessBuilder_start(builder))));
        J_VAR(Thread*, output, J_X(({ Thread_staticInit(); Thread_new2(J_X(({ GDNativePreview_Output_staticInit(); GDNativePreview_Output_new(J_X(Process_getInputStream(J_F(this->process)))); })), "GDPreviewOutput"); })));
        J_S(Thread_setDaemon(output, true));
        J_S(({ void* c23_receiver = (void*) (output); ((typeof(&Thread_start)) java_virtual_method(c23_receiver, "start", "start()", (void*) &Thread_start))(c23_receiver); }));
        for (int32_t index = 0; J_X(index < J_F(GDNativePreview_TRIES)); index++) {
            J_S(java_sleep(J_F(GDNativePreview_TRY_MILLIS)));
            if (J_X(GDNativePreview_isAnswering(this))) {
                return true;
            }
        }
        J_S(Process_destroy(J_F(this->process)));
        java_throw(J_X(java_exception_new("IOException", J_F(this->address))));
}


static bool GDNativePreview_isAnswering(GDNativePreview* this) {
        { JAVA_TRY_BEGIN(jtry3); if (setjmp(jtry3.jumpBuffer) == 0) {
            J_S(GDNativePreview_request(this, J_F(GDNativePreview_STATUS)));
            return true;
        } else if (java_catches(&jtry3, "IOException")) { JAVA_CATCH_BEGIN(notStarted, jtry3);
            return false;
        } else { java_throw_exception(jtry3.exception); } }
}


// throws IOException
static const char* GDNativePreview_request(GDNativePreview* this, const char* command) {
        J_VAR(HttpURLConnection*, connection, J_X(((HttpURLConnection*) J_X(URL_openConnection(J_X(URL_new(J_X(java_concat(J_X(java_concat(J_F(this->address), "preview/")), command)))))))));
        J_S(URLConnection_setConnectTimeout(connection, J_F(GDNativePreview_CONNECT_MILLIS)));
        J_S(URLConnection_setReadTimeout(connection, J_F(GDNativePreview_READ_MILLIS)));
        {
        JAVA_TRY_BEGIN(jtry4);
        volatile int32_t jexit4 = 0;
        J_VAR0(const char*, jresult4);
        if (setjmp(jtry4.jumpBuffer) == 0) {
            if (J_X(J_X(HttpURLConnection_getResponseCode(connection)) != J_X((HttpURLConnection_staticInit(), HttpURLConnection_HTTP_OK)))) {
                java_throw(J_X(java_exception_new("IOException", J_X(java_concat(J_X(java_concat(command, " ")), java_string_of(J_X(HttpURLConnection_getResponseCode(connection))))))));
            }
            J_VAR(StringBuilder*, answer, J_X(StringBuilder_new()));
            J_VAR(InputStream*, input, J_X(URLConnection_getInputStream(connection)));
            {
            JAVA_TRY_BEGIN(jtry5);
            if (setjmp(jtry5.jumpBuffer) == 0) {
                int32_t next = J_X(J_X(InputStream_read(input)));
                while (next != -1) {
                    J_S(StringBuilder_append(answer, ((uint16_t) next)));
                    J_S(next = J_X(InputStream_read(input)));
                }
            }
            java_try_leave(&jtry5);
            {
                J_S(InputStream_close(input));
            }
            java_try_rethrow(&jtry5);
            }
            { J_S(J_SETV(jresult4, J_X(java_to_string(answer)))); jexit4 = 1; goto jfinally4; }
        }
        jfinally4:
        java_try_leave(&jtry4);
        {
            J_S(HttpURLConnection_disconnect(connection));
        }
        java_try_rethrow(&jtry4);
        if (jexit4 == 1) { return J_X(jresult4); }
        }
}


// throws IOException
static void GDNativePreview_open(GDNativePreview* this) {
        if (J_X(java_string_equals("true", J_X(System_getProperty("allbinary.test.blockExternalLaunch"))))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat("Blocked ", J_F(this->address))), this, "open"); }));
            return;
        }
        J_VAR(const char*, system, J_X(java_string_toLowerCase(J_X(System_getProperty("os.name", "")))));
        J_VAR0(const char**, command);
        if (J_X(java_string_startsWith(system, "windows"))) {
            J_S(J_SETV(command, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 3, (const char*[]){ "rundll32", "url.dll,FileProtocolHandler", J_F(this->address) })))));
        } else if (J_X(java_string_startsWith(system, "mac"))) {
            J_S(J_SETV(command, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 2, (const char*[]){ "open", J_F(this->address) })))));
        } else {
            J_S(J_SETV(command, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 2, (const char*[]){ "xdg-open", J_F(this->address) })))));
        }
        J_S(ProcessBuilder_start(J_X(ProcessBuilder_new(command))));
}


JAVA_REFS_OF(GDNativePreview_Output, nullptr, JAVA_FIELD_OFFSET(GDNativePreview_Output, input), -1);

    
    

static void GDNativePreview_Output_staticInitBody(void) {
}

void GDNativePreview_Output_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDNativePreview$Output", GDNativePreview_Output_staticInitBody);
}

void GDNativePreview_Output_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNativePreview_Output", nullptr);
    java_register_class_name("GDNativePreview_Output", "org.allbinary.game.canvas.GDNativePreview$Output");
    java_register_interfaces("GDNativePreview_Output", " Runnable ");
    java_register_method("GDNativePreview_Output", "run", (void*) GDNativePreview_Output_run);
    java_register_method("GDNativePreview_Output", "run()", (void*) GDNativePreview_Output_run);
    java_register_method("GDNativePreview_Output", "run@1", (void*) GDNativePreview_Output_run);
    registered = true;
}

static void GDNativePreview_Output_initFields(GDNativePreview_Output* this) {
        
}
    

    void GDNativePreview_Output_init(GDNativePreview_Output* this, InputStream* input) {
    GDNativePreview_Output_register();
    GDNativePreview_Output_staticInit();
        GDNativePreview_Output_initFields(this);
            J_S(J_SET(this->input, input));
    }

    GDNativePreview_Output* GDNativePreview_Output_new(InputStream* input) {
        GDNativePreview_Output* this = JAVA_NEW(GDNativePreview_Output);
        GDNativePreview_Output_init(this, input);
        return this;
    }
    

    void GDNativePreview_Output_run(GDNativePreview_Output* this) {
            J_VAR(int8_t*, bytes, J_X(JAVA_ARRAY_NEW(int8_t, 4096)));
            { JAVA_TRY_BEGIN(jtry6); if (setjmp(jtry6.jumpBuffer) == 0) {
                while (J_X(J_X(InputStream_read(J_F(this->input), bytes)) >= 0)) {
                }
            } else if (java_catches(&jtry6, "IOException")) { JAVA_CATCH_BEGIN(closed, jtry6);
            } else { java_throw_exception(jtry6.exception); } }
    }


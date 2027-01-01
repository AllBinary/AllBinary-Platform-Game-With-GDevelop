
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/ProcessBuilder.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Thread.h"
        
            #include "java/lang/Runnable.h"
        
#include <java/io/File.h>
#include <java/io/FileOutputStream.h>
#include <java/io/IOException.h>
#include <java/io/InputStream.h>
#include <java/net/HttpURLConnection.h>
#include <java/net/URL.h>
#include <java/net/URLEncoder.h>
class LogUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDPreview.h"
//class Output;
#if !__has_include("org/allbinary/game/canvas/StringBuilder.h") && __has_include("StringBuilder.h")
#include "StringBuilder.h"
#else
class StringBuilder;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDNativePreview: public GDPreview, public virtual Runnable {
private: class Output;

    private: static inline const /*final*/std::string LOAD = "load?project=";

    private: static inline const /*final*/std::string EDITED = "&game=";

    private: static inline const /*final*/std::string STOP = "stop";

    private: static inline const /*final*/std::string PROTOCOL = "\"protocol\":3";

    private: static inline const /*final*/std::string ENCODING = "UTF-8";

    private: static inline const /*final*/std::string STATUS = "status";

    private: static inline const /*final*/std::string SHOW = "show";

    private: static inline const /*final*/std::string OPEN = "open";

    private: static inline const /*final*/int32_t HELD_MILLIS = 500;

    private: static inline const /*final*/int32_t TRIES = 100;

    private: static inline const /*final*/int32_t TRY_MILLIS = 200;

    private: static inline const /*final*/int32_t CONNECT_MILLIS = 1000;

    private: static inline const /*final*/int32_t READ_MILLIS = 5000;

    public: static void installConfigured();

    private: static File* library(File* home);
// A process waits when nobody reads what it prints. 
//inner= member=true isStatic=static
private: class Output
            : public virtual Object
            , public virtual Runnable {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Output(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<InputStream*> input = {};

public: Output(InputStream* input);
public: void javaConstruct(InputStream* input);

    public: void run();

};

            
    public: using JavaTwoStep = void;
    public: explicit GDNativePreview(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<Object*> lockObject = {};

    private: /*final*/JavaFin<File*> home = {};

    private: /*final*/std::string address = {};

    private: std::string project = {};

    private: std::string edited = {};

    private: std::string shownEdited = {};

    private: bool isShown = {};

    private: int64_t lastShow = {};

    private: bool isRunning = {};

    private: JavaVar<Process*> process = {};

    private: std::string lastProject = {};

public: GDNativePreview(File* home, int32_t port);
public: void javaConstruct(File* home, int32_t port);

    public: void load(std::string path);

    public: void show();

    public: void show(std::string path, std::string text);

    private: bool isHeld();

    private: void start();

    public: void run();

                //@Throws(IOException.constructor)
            
    private: File* write(std::string text);

                //@Throws(Exception.constructor)
            
    private: bool connect();

    private: bool isAnswering();

                //@Throws(IOException.constructor)
            
    private: std::string request(std::string command);

                //@Throws(IOException.constructor)
            
    private: void open();

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H_COMPLETE
        #if __has_include(<java/io/File.h>)
#include <java/io/File.h>
#endif
#if __has_include(<java/io/FileOutputStream.h>)
#include <java/io/FileOutputStream.h>
#endif
#if __has_include(<java/io/IOException.h>)
#include <java/io/IOException.h>
#endif
#if __has_include(<java/io/InputStream.h>)
#include <java/io/InputStream.h>
#endif
#if __has_include(<java/net/HttpURLConnection.h>)
#include <java/net/HttpURLConnection.h>
#endif
#if __has_include(<java/net/URL.h>)
#include <java/net/URL.h>
#endif
#if __has_include(<java/net/URLEncoder.h>)
#include <java/net/URLEncoder.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDPreview.h")
#include "org/allbinary/game/canvas/GDPreview.h"
#endif
#if __has_include("org/allbinary/game/canvas/StringBuilder.h")
#include "org/allbinary/game/canvas/StringBuilder.h"
#endif

        #endif
    

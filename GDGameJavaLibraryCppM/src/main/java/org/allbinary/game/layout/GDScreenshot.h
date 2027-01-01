
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
#include <java/io/File.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layout/UnsupportedOperationException.h") && __has_include("UnsupportedOperationException.h")
#include "UnsupportedOperationException.h"
#else
class UnsupportedOperationException;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Capture the game's published frame through the current rendering backend. 
class GDScreenshot
            : public virtual Object
             {

    private: static JavaVar<GDScreenshot*>& backend_owner();
    private: static JavaVar<GDScreenshot*> backend;

    public: static void install(GDScreenshot* service);

    public: static GDScreenshot* getInstance();


            
    public: GDScreenshot();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDScreenshot(JavaBlank javaBlank);
        
    public: virtual std::string desktopPath();

                //@Throws(Exception.constructor)
            
    public: virtual void save(std::string filename);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H_COMPLETE
        #if __has_include(<java/io/File.h>)
#include <java/io/File.h>
#endif
#if __has_include("org/allbinary/game/layout/UnsupportedOperationException.h")
#include "org/allbinary/game/layout/UnsupportedOperationException.h"
#endif

        #endif
    

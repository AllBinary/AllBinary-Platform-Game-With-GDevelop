
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class FileSystem;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Host capability for the synchronous, single-directory GDevelop action. 
class GDDirectories
            : public virtual Object
             {

    public: static inline const /*final*/std::string OK = "ok";

    public: static inline const /*final*/std::string ERROR = "error";

    private: static JavaVar<GDDirectories*>& service_owner();
    private: static JavaVar<GDDirectories*> service;

    public: static void install(GDDirectories* service);

    public: static GDDirectories* getInstance();


            
    public: GDDirectories();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDDirectories(JavaBlank javaBlank);
        
    public: virtual std::string desktopPath();

    public: virtual std::string documentsPath();

    public: virtual bool makeDirectory(std::string path);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H_COMPLETE
        #if __has_include(<org/allbinary/logic/io/file/FileSystem.h>)
#include <org/allbinary/logic/io/file/FileSystem.h>
#endif

        #endif
    

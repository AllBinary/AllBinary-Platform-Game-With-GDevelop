
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/SecurityException.h"
        
            #include "java/lang/System.h"
        
#include <java/io/File.h>
#include <java/io/IOException.h>
class AbFileSystem;
class FileSystem;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDDirectories.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Native host opt-in. Only single folder names under existing, trusted roots are writable. 
class GDNativeDirectories: public GDDirectories {

    public: static void installConfigured();

                //@Throws(IOException.constructor)
            
    private: static File* existing(File* directory);

    private: static bool validLeaf(std::string name);

    public: using JavaTwoStep = void;
    public: explicit GDNativeDirectories(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<File*> desktop = {};

    private: /*final*/JavaFin<File*> documents = {};

public: GDNativeDirectories(File* root);
public: void javaConstruct(File* root);

    public: std::string desktopPath();

    public: std::string documentsPath();

    public: bool makeDirectory(std::string path);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H_COMPLETE
        #if __has_include(<java/io/File.h>)
#include <java/io/File.h>
#endif
#if __has_include(<java/io/IOException.h>)
#include <java/io/IOException.h>
#endif
#if __has_include(<org/allbinary/logic/io/file/AbFileSystem.h>)
#include <org/allbinary/logic/io/file/AbFileSystem.h>
#endif
#if __has_include(<org/allbinary/logic/io/file/FileSystem.h>)
#include <org/allbinary/logic/io/file/FileSystem.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#endif

        #endif
    

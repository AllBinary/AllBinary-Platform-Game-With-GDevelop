
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2026 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H
        #define ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDScreenshot;
class LogUtil;
class AbPathData;
class StringMaker;
class StringUtil;
class SystemProperties;
class CommonSeps;
class CommonStrings;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/logic/io/file/AbFileSystem.h") && __has_include("AbFileSystem.h")
#include "AbFileSystem.h"
#else
class AbFileSystem;
#endif
#if !__has_include("org/allbinary/logic/io/file/FilePathData.h") && __has_include("FilePathData.h")
#include "FilePathData.h"
#else
class FilePathData;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class FileSystem
            : public virtual Object
             {

    public: static bool PathExists(std::string path);

    public: static std::string LoadStringFromFileSync(std::string path);

    public: static std::string DirectoryName(std::string currentDirPath);

    public: static JavaArray<std::string> ReadDirectory(std::string currentDirPath, JavaArray<std::string> fileList);
    public: //array parameters by reference: temporaries

    private: static std::string FixPath(std::string path);

    public: static std::string DesktopPath();

    public: static std::string UserHomePath();

    public: static char PathDelimiter();

    public: static std::string ExtensionName(std::string fullPath);

    public: static void main(JavaArray<std::string> args);
    public: //array parameters by reference: temporaries


            
    public: FileSystem();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit FileSystem(JavaBlank javaBlank);
        
};

            


        #endif //ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H_COMPLETE)
        #define ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H_COMPLETE
        #if __has_include(<org/allbinary/game/layout/GDScreenshot.h>)
#include <org/allbinary/game/layout/GDScreenshot.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/io/path/AbPathData.h>)
#include <org/allbinary/logic/io/path/AbPathData.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/logic/system/os/SystemProperties.h>)
#include <org/allbinary/logic/system/os/SystemProperties.h>
#endif
#if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include("org/allbinary/logic/io/file/AbFileSystem.h")
#include "org/allbinary/logic/io/file/AbFileSystem.h"
#endif
#if __has_include("org/allbinary/logic/io/file/FilePathData.h")
#include "org/allbinary/logic/io/file/FilePathData.h"
#endif

        #endif
    

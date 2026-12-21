
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h>
class GDProjectBehavior;
class GDProjectBehaviorsSharedData;
class StringUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDPlatformExtension: public GDBehaviorMetadata {

    private: static GDPlatformExtension* instance_owner();
    private: static GDPlatformExtension* instance;

    public: static GDPlatformExtension* getInstance();

    public: const std::string NAMESPACE_SEP = "::";

private: GDPlatformExtension();


};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h>)
#include <org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h>
#endif
#if __has_include(<org/allbinary/gdevelop/project/GDProjectBehavior.h>)
#include <org/allbinary/gdevelop/project/GDProjectBehavior.h>
#endif
#if __has_include(<org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h>)
#include <org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif

        #endif
    

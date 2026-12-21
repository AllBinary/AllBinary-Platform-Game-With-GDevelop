
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDPlatformExtension;
class GDBehaviorMetadata;
class GDParameterFactory;
class GDProjectBehavior;
class GDProjectBehaviorsSharedData;
class StringUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDIdeBaseObjectExtension
            : public virtual Object
             {

    private: static inline const std::string OBJECT = "Any";

    private: GDParameterFactory* parameterFactory;

    private: StringUtil* stringUtil;

    public: GDPlatformExtension* platformExtension;

    public: GDBehaviorMetadata* behaviorMetadata;

public: GDIdeBaseObjectExtension();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/extensions/GDPlatformExtension.h>)
#include <org/allbinary/gdevelop/extensions/GDPlatformExtension.h>
#endif
#if __has_include(<org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h>)
#include <org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h>
#endif
#if __has_include(<org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h>)
#include <org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h>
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
    

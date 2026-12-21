
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/GDPlatformExtension.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h>

      
#include <org/allbinary/gdevelop/project/GDProjectBehavior.h>

      
#include <org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
auto GDPlatformExtension::instance_owner() -> GDPlatformExtension* { static std::unique_ptr<GDPlatformExtension> value(new GDPlatformExtension()); return value.get(); }
GDPlatformExtension* GDPlatformExtension::instance = nullptr;

    auto GDPlatformExtension::getInstance() -> GDPlatformExtension* { return instance_owner(); }


GDPlatformExtension::GDPlatformExtension() : GDBehaviorMetadata(StringUtil::getInstance()->EMPTY_STRING, StringUtil::getInstance()->EMPTY_STRING, StringUtil::getInstance()->EMPTY_STRING, StringUtil::getInstance()->EMPTY_STRING, StringUtil::getInstance()->EMPTY_STRING, StringUtil::getInstance()->EMPTY_STRING, StringUtil::getInstance()->EMPTY_STRING, StringUtil::getInstance()->EMPTY_STRING, GDProjectBehavior::NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData::NULL_GDBEHAVIORSHAREDDATA){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_CPP

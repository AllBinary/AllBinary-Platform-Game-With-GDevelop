
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_CPP
        #define ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
auto GDProjectBehaviorsSharedData::NULL_GDBEHAVIORSHAREDDATA_owner() -> GDProjectBehaviorsSharedData* { static std::unique_ptr<GDProjectBehaviorsSharedData> value(new GDProjectBehaviorsSharedData(StringUtil::getInstance()->NULL_STRING)); return value.get(); }
GDProjectBehaviorsSharedData* GDProjectBehaviorsSharedData::NULL_GDBEHAVIORSHAREDDATA = GDProjectBehaviorsSharedData::NULL_GDBEHAVIORSHAREDDATA_owner();

GDProjectBehaviorsSharedData::GDProjectBehaviorsSharedData(std::string type){
this->type= type;
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_CPP

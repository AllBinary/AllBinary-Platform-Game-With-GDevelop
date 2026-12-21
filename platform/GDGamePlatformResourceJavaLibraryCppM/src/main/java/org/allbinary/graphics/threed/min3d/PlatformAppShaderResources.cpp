
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GRAPHICS_THREED_MIN3D_PLATFORMAPPSHADERRESOURCES_CPP
        #define ORG_ALLBINARY_GRAPHICS_THREED_MIN3D_PLATFORMAPPSHADERRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/graphics/threed/min3d/PlatformAppShaderResources.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

PlatformAppShaderResources::PlatformAppShaderResources() {
        }
        auto PlatformAppShaderResources::instance_owner() -> PlatformAppShaderResources* { static std::unique_ptr<PlatformAppShaderResources> value(new PlatformAppShaderResources()); return value.get(); }
PlatformAppShaderResources* PlatformAppShaderResources::instance = nullptr;

    auto PlatformAppShaderResources::getInstance() -> PlatformAppShaderResources* { return instance_owner(); }


    auto PlatformAppShaderResources::add() -> void{
}




        #endif //ORG_ALLBINARY_GRAPHICS_THREED_MIN3D_PLATFORMAPPSHADERRESOURCES_CPP

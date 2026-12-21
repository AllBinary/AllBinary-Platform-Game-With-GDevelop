
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDObjectFactory.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.h>

      
#include <org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.h>

      
#include <org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObject.h")
#include "org/allbinary/gdevelop/json/GDObject.h"
#elif __has_include("GDObject.h")
#include "GDObject.h"
#endif


GDObjectFactory::GDObjectFactory() {
        }
        auto GDObjectFactory::instance_owner() -> GDObjectFactory* { static std::unique_ptr<GDObjectFactory> value(new GDObjectFactory()); return value.get(); }
GDObjectFactory* GDObjectFactory::instance = nullptr;

    auto GDObjectFactory::getInstance() -> GDObjectFactory* { return instance_owner(); }


    auto GDObjectFactory::create(JSONObject* jsonObject) -> GDObject*{

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    std::string type = jsonObject->getString(gdProjectStrings->TYPE);;
    

                        if(type.compare(this->SPRITE) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDSpriteObject(this->SPRITE, jsonObject);

                                    }
                                
                             else 
                        if(type.compare(this->PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDParticleSystemParticleEmitterObject(this->PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);

                                    }
                                
                             else 
                        if(type.compare(this->TILE_MAP) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDTileMapObject(this->TILE_MAP, jsonObject);

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDObject(type, jsonObject);

                        }
                            
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_CPP

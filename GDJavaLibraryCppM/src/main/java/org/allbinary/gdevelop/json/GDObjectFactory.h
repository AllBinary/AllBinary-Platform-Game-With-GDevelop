
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDParticleSystemParticleEmitterObject;
class GDSpriteObject;
class GDTileMapObject;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/GDProjectStrings.h") && __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#else
class GDProjectStrings;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDObject.h") && __has_include("GDObject.h")
#include "GDObject.h"
#else
class GDObject;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDObjectFactory
            : public virtual Object
             {

    private: static GDObjectFactory* instance_owner();
    private: static GDObjectFactory* instance;

    public: static GDObjectFactory* getInstance();


            
    public: GDObjectFactory();
        
    private: const std::string SPRITE = "Sprite";

    private: const std::string TILE_MAP = "TileMap::TileMap";

    private: const std::string PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter";

    public: GDObject* create(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECTFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.h>)
#include <org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.h>
#endif
#if __has_include(<org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.h>)
#include <org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.h>
#endif
#if __has_include(<org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.h>)
#include <org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObject.h")
#include "org/allbinary/gdevelop/json/GDObject.h"
#endif

        #endif
    

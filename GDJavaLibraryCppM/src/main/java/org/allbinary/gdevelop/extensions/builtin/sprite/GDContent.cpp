
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDContent::GDContent(JSONObject* jsonObject) : directionList(new BasicArrayListD()){

    GDProjectStrings* projectStrings = GDProjectStrings::getInstance();;
    
this->tilemapJsonFile= jsonObject->getString(projectStrings->TILEMAP_JSON_FILE);
    
this->tilesetJsonFile= jsonObject->getString(projectStrings->TILESET_JSON_FILE);
    
this->tilemapAtlasImage= jsonObject->getString(projectStrings->TILEMAP_ATLAS_IMAGE);
    
this->displayMode= jsonObject->getString(projectStrings->DISPLAY_MODE);
    
this->layerIndex= jsonObject->getInt(projectStrings->LAYER_INDEX);
    

    int32_t levelIndex = 0;;
    

                        if(jsonObject->has(projectStrings->LEVEL_INDEX))
                        
                                    {
                                    jsonObject->getInt(projectStrings->LEVEL_INDEX);
    

                                    }
                                
this->levelIndex= levelIndex;
    
this->animationSpeedScale= JavaBoxes::toObject(jsonObject->getNumber(projectStrings->ANIMATION_SPEED_SCALE));
    
this->animationFps= JavaBoxes::toObject(jsonObject->getNumber(projectStrings->ANIMATION_FPS));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_CPP

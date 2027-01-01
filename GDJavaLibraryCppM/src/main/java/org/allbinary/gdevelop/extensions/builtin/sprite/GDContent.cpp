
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
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Double.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDContent::GDContent(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDContent::GDContent(JSONObject* jsonObject) : GDContent(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(jsonObject));
        }
        
auto GDContent::javaConstruct(JSONObject* jsonObject) -> void
            {
        (JavaTemps(), this->javaFields());

    JavaFin<GDProjectStrings*> projectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    
(JavaTemps(), this->tilemapJsonFile= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(projectStrings->TILEMAP_JSON_FILE))));
    
(JavaTemps(), this->tilesetJsonFile= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(projectStrings->TILESET_JSON_FILE))));
    
(JavaTemps(), this->tilemapAtlasImage= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(projectStrings->TILEMAP_ATLAS_IMAGE))));
    
(JavaTemps(), this->displayMode= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(projectStrings->DISPLAY_MODE))));
    
(JavaTemps(), this->layerIndex= javaFresh(javaHere(jsonObject)->getInt(JavaTemps().keep(projectStrings->LAYER_INDEX))));
    

    int32_t levelIndex = 0;;
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(projectStrings->LEVEL_INDEX))))
                        
                                    {
                                    (JavaTemps(), levelIndex= javaHere(jsonObject)->getInt(JavaTemps().keep(projectStrings->LEVEL_INDEX)));
    

                                    }
                                
this->levelIndex= levelIndex;
    
(JavaTemps(), this->animationSpeedScale= javaFresh(JavaBoxes::toObject(JavaTemps().keep(Double.valueOf(JavaTemps().keep(javaHere(jsonObject)->getDouble(JavaTemps().keep(projectStrings->ANIMATION_SPEED_SCALE))))))));
    
(JavaTemps(), this->animationFps= javaFresh(JavaBoxes::toObject(JavaTemps().keep(Double.valueOf(JavaTemps().keep(javaHere(jsonObject)->getDouble(JavaTemps().keep(projectStrings->ANIMATION_FPS))))))));
    
}


    auto GDContent::javaFields() -> void{
(JavaTemps(), this->directionList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_CPP

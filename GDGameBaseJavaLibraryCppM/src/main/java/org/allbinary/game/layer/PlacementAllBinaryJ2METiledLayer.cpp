
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Integer.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/game/TiledLayer.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/AllBinaryJ2METiledLayer.h")
#include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"
#elif __has_include("AllBinaryJ2METiledLayer.h")
#include "AllBinaryJ2METiledLayer.h"
#endif


PlacementAllBinaryJ2METiledLayer::PlacementAllBinaryJ2METiledLayer(JavaBlank javaBlank) : AllBinaryJ2METiledLayer(javaBlank) {
            (void) javaBlank;
        }

        
PlacementAllBinaryJ2METiledLayer::PlacementAllBinaryJ2METiledLayer(int32_t dataId, TiledLayer* tiledLayer, JavaArray<JavaArray<int32_t>> i_Map2DArray, int32_t debugColor) : PlacementAllBinaryJ2METiledLayer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(dataId, tiledLayer, i_Map2DArray, debugColor));
        }
        
auto PlacementAllBinaryJ2METiledLayer::javaConstruct(int32_t dataId, TiledLayer* tiledLayer, JavaArray<JavaArray<int32_t>> i_Map2DArray, int32_t debugColor) -> void
            {
        (JavaTemps(), JavaSuper<AllBinaryJ2METiledLayer>{this, dataId, tiledLayer, i_Map2DArray, debugColor});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
}


    auto PlacementAllBinaryJ2METiledLayer::setPosition(int32_t x, int32_t y, int32_t z) -> void{
(JavaTemps(), AllBinaryJ2METiledLayer::setPosition(x, y, z));
    
}


    auto PlacementAllBinaryJ2METiledLayer::paint(Graphics* graphics) -> void{
(JavaTemps(), AllBinaryJ2METiledLayer::paint(graphics));
    
}


    auto PlacementAllBinaryJ2METiledLayer::paintPlacementDebug(Graphics* graphics) -> void{
}


    auto PlacementAllBinaryJ2METiledLayer::javaFields() -> void{
(JavaTemps(), this->colorArray= {JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->RED))->intValue()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->GREEN))->intValue()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->YELLOW))->intValue()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->BLUE))->intValue())});
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_CPP

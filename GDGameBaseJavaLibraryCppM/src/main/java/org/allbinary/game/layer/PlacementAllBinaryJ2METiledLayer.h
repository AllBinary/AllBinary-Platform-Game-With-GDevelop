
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_H
        #define ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Integer.h"
        
class Graphics;
class TiledLayer;
class BasicColorFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class PlacementAllBinaryJ2METiledLayer: public AllBinaryJ2METiledLayer {

    public: using JavaTwoStep = void;
    public: explicit PlacementAllBinaryJ2METiledLayer(JavaBlank javaBlank);
        
public: PlacementAllBinaryJ2METiledLayer(int32_t dataId, TiledLayer* tiledLayer, JavaArray<JavaArray<int32_t>> i_Map2DArray, int32_t debugColor);
public: void javaConstruct(int32_t dataId, TiledLayer* tiledLayer, JavaArray<JavaArray<int32_t>> i_Map2DArray, int32_t debugColor);
    public: //array parameters by reference: temporaries

    public: virtual void setPosition(int32_t x, int32_t y, int32_t z);

    public: virtual void paint(Graphics* graphics);

    private: /*final*/JavaFin<JavaArray<int32_t>> colorArray = {};

    public: virtual void paintPlacementDebug(Graphics* graphics);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/game/TiledLayer.h>)
#include <javax/microedition/lcdui/game/TiledLayer.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include("org/allbinary/game/layer/AllBinaryJ2METiledLayer.h")
#include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"
#endif

        #endif
    

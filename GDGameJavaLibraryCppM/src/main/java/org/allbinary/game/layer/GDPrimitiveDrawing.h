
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class Graphics;
#include <org/allbinary/animation/Animation.h>
class ARectangleFilledAnimation;
class BasicColor;

class LogUtil;
class BasicArrayList;
class BasicArrayListD;
class CircularIndexUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDPrimitiveDrawing: public Animation {


            
    public: GDPrimitiveDrawing();
        
    /*protected*/ public: LogUtil* logUtil;

    public: std::vector<BasicArrayList*> animationListArray;

    private: CircularIndexUtil* circularIndexUtil;

    public: BasicArrayList* colorAnimationInUseList;

    public: BasicArrayList* colorAnimationCacheList;

    public: BasicArrayList* aRetangleFilledAnimationInUseList;

    public: BasicArrayList* aRetangleFilledAnimationCacheList;

    public: BasicArrayList* animationList;

    public: void nextFrame();

    public: void addFillColor(BasicColor* basicColor);

    public: void addFillRectangle(int32_t x, int32_t y, int32_t x2, int32_t y2);

    public: void paintXY(Graphics* graphics, int32_t x, int32_t y);

    public: void paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/vector/ARectangleFilledAnimation.h>)
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif

#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/util/CircularIndexUtil.h>)
#include <org/allbinary/util/CircularIndexUtil.h>
#endif

        #endif
    

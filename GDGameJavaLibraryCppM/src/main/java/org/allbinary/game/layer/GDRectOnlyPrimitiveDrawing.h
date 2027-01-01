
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class Graphics;
#include <org/allbinary/animation/Animation.h>
class ARectangleFilledAnimation;
class BasicColor;
class LogUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDRectOnlyPrimitiveDrawing: public Animation {


            
    public: GDRectOnlyPrimitiveDrawing();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDRectOnlyPrimitiveDrawing(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<ARectangleFilledAnimation*> rectangleFilledAnimation = {};

    public: int32_t x = {};

    public: int32_t y = {};

    public: virtual void nextFrame();

    public: virtual void addFillColor(BasicColor* basicColor);

    public: virtual void addFillRectangle(int32_t x, int32_t y, int32_t x2, int32_t y2);

    public: virtual void paintXY(Graphics* graphics, int32_t x, int32_t y);

    public: virtual void paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H_COMPLETE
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

        #endif
    

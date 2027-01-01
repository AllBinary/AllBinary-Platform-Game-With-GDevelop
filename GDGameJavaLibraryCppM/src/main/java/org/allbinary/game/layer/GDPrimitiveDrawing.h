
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
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>
#include <java/util/Arrays.h>
class Graphics;
#include <org/allbinary/animation/Animation.h>
class ARectangleFilledAnimation;
class BasicColor;

class LogUtil;
class BasicArrayList;
class BasicArrayListD;
class CircularIndexUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Stroke;
//class Band;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDPrimitiveDrawing: public Animation {
private: class Stroke;
private: class Band;

//inner= member=true isStatic=static
private: class Stroke: public Animation {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Stroke();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Stroke(JavaBlank javaBlank);
        
    public: int32_t x1 = {};

    public: int32_t y1 = {};

    public: int32_t x2 = {};

    public: int32_t y2 = {};

    public: int32_t size = {};

    public: int32_t fill = {};

    public: int32_t outline = {};

    public: int32_t thickness = {};

    public: int32_t opacity = {};

    public: bool circle = {};

    public: bool rectangle_ = {};

    public: int32_t outlineAlpha = {};

    public: void paintWithOutline(Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by);

    public: JavaArray<int32_t> pixels = {};

    public: void paintFill(Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by);

    public: void raster(JavaArray<int32_t> buffer, int32_t minX, int32_t minY, int32_t width, int32_t height, int32_t originX, int32_t originY);
    public: //array parameters by reference: temporaries

    public: void paintXY(Graphics* graphics, int32_t x, int32_t y);

    public: void javaFields();


};

            
    private: static int32_t over(int32_t foreground, int32_t background);
// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
//inner= member=true isStatic=static
private: class Band: public Animation {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Band(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<JavaArray<int32_t>> x = {};

    public: /*final*/JavaFin<JavaArray<int32_t>> upper = {};

    public: /*final*/JavaFin<JavaArray<int32_t>> lower = {};

    public: /*final*/int32_t fill = {};

    public: /*final*/int32_t outline = {};

    public: /*final*/int32_t thickness = {};

public: Band(JavaArray<int32_t> x, JavaArray<int32_t> upper, JavaArray<int32_t> lower, GDPrimitiveDrawing* painter);
public: void javaConstruct(JavaArray<int32_t> x, JavaArray<int32_t> upper, JavaArray<int32_t> lower, GDPrimitiveDrawing* painter);
    public: //array parameters by reference: temporaries

    public: void paintXY(Graphics* graphics, int32_t left, int32_t top);


};

            

            
    public: GDPrimitiveDrawing();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPrimitiveDrawing(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    public: /*final*/JavaFin<JavaArray<BasicArrayList*>> animationListArray = {};

    private: /*final*/JavaFin<CircularIndexUtil*> circularIndexUtil = {};

    public: /*final*/JavaFin<BasicArrayList*> colorAnimationInUseList = {};

    public: /*final*/JavaFin<BasicArrayList*> colorAnimationCacheList = {};

    public: /*final*/JavaFin<BasicArrayList*> aRetangleFilledAnimationInUseList = {};

    public: /*final*/JavaFin<BasicArrayList*> aRetangleFilledAnimationCacheList = {};

    public: JavaVar<BasicArrayList*> animationList = {};

    private: JavaArray<int32_t> composite = {};

    private: int32_t paintStrokes(Graphics* graphics, BasicArrayList* list, int32_t start, int32_t x, int32_t y);

    private: int32_t fill = {};

    private: int32_t outline = {};

    public: bool clearBetweenFrames = {};

    private: /*final*/JavaFin<ArrayList<Stroke*>*> strokes = {};

    private: int32_t strokeIndex = {};

    private: int32_t nextStroke = {};

    public: bool absolute = {};

    public: bool filled = {};

    public: int32_t fillOpacity = {};

    public: int32_t outlineSize = {};

    public: int32_t outlineOpacity = {};

    public: virtual void drawBand(JavaArray<int32_t> x, JavaArray<int32_t> upper, JavaArray<int32_t> lower);
    public: //array parameters by reference: temporaries

    public: virtual void clearShapes();

    public: virtual void rectangle(int32_t x, int32_t y, int32_t x2, int32_t y2);

    public: virtual void color(bool changeFill, int32_t value);

    public: virtual void draw(bool circle, int32_t x, int32_t y, int32_t endX, int32_t endY, int32_t size);

    public: virtual void nextFrame();

    public: virtual void addFillColor(BasicColor* basicColor);

    public: virtual void addFillRectangle(int32_t x, int32_t y, int32_t x2, int32_t y2);

    public: virtual void paintXY(Graphics* graphics, int32_t x, int32_t y);

    public: virtual void paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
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
    

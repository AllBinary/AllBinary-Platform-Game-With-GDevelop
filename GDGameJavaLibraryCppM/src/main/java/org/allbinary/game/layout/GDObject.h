
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
class Graphics;

class Features;
class GDGameLayer;
class GDBehavior;
class GDBehaviorUtil;
class GPoint;
class GraphicsStrings;
class BasicColor;
class BasicColorFactory;
class OpenGLFeatureFactory;
class CommonSeps;
class LogUtil;
class StringMaker;
class StringUtil;
class NoDecimalTrigTable;
class PositionStrings;
class CommonLabels;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layout/GDInitialVariables.h") && __has_include("GDInitialVariables.h")
#include "GDInitialVariables.h"
#else
class GDInitialVariables;
#endif
#if !__has_include("org/allbinary/game/layout/BaseOffsetBehavior.h") && __has_include("BaseOffsetBehavior.h")
#include "BaseOffsetBehavior.h"
#else
class BaseOffsetBehavior;
#endif
#if !__has_include("org/allbinary/game/layout/OffsetBehavior.h") && __has_include("OffsetBehavior.h")
#include "OffsetBehavior.h"
#else
class OffsetBehavior;
#endif
#if !__has_include("org/allbinary/game/layout/GDConfig.h") && __has_include("GDConfig.h")
#include "GDConfig.h"
#else
class GDConfig;
#endif
#if !__has_include("org/allbinary/game/layout/GDObjectStrings.h") && __has_include("GDObjectStrings.h")
#include "GDObjectStrings.h"
#else
class GDObjectStrings;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDObject
            : public virtual Object
             {

    /*protected*/ public: LogUtil* logUtil;

    private: NoDecimalTrigTable* noDecimalTrigTable;

    public: GDInitialVariables* initialVariables;

    public: std::string name = {};

    public: std::string type = {};

    public: std::vector<GDBehavior*> behaviorArray;

    public: std::vector<bool> isBehaviorEnabledArray;

    public: std::vector<bool> hasBehaviorArray;

    private: BaseOffsetBehavior* offsetBehavior = {};

    public: int32_t xP= 0;

    public: int32_t yP= 0;

    public: int32_t zOrder= 0;

    public: float rotationP= 0.0;

    public: float rotationZP= 0.0;

    public: int16_t angleP= 0;

    public: int32_t movement_angle= 0;

    public: float scaleX = 1.0;

    public: float scaleY = 1.0;

    public: float initScaleX = 1.0;

    public: float initScaleY = 1.0;

    public: float customScale = 1.0;

    public: int32_t animation= 0;

    public: float timeScale = 1.0;

    public: float opacity = 255;

    public: BasicColor* basicColor;

    public: int32_t widthAtInitialScale= 0;

    public: int32_t heightAtInitialScale= 0;

    public: int32_t width= 0;

    public: int32_t height= 0;

    private: int32_t halfWidth= 0;

    private: int32_t halfHeight= 0;

    public: bool updateSinceSetAngle= false;

    public: int32_t forceAngle = 0;

public: GDObject(int32_t width, int32_t height, std::string name, std::string type);

    public: void set(std::string unknown, int32_t x, int32_t y, int32_t zOrder);

    public: void updateScale(float scaleX, float scaleY);

    public: void updateSize(int32_t width, int32_t height);

    public: int32_t ForceAngle();

    public: std::string getAnimationFromIndex(int32_t index);

    public: std::string getAnimation(std::string animationName);

    public: bool setAnimation(std::string animationName);

    public: int32_t Width(Graphics* graphicsCanBeNull);

    public: int32_t Height(Graphics* graphicsCanBeNull);

    public: void setX(double x);

    public: void setX(int32_t x);

    public: void setY(double y);

    public: void setY(int32_t y);

    public: int32_t X();

    public: int32_t Y();

    public: int32_t X2();

    public: int32_t Y2();

    private: const float offsetX;

    private: const float offsetY = 1.00;

    public: int32_t PointX(GPoint* point);

    public: int32_t PointY(GPoint* point);

    public: void setAngle(int16_t angle);

    public: void setAngle(int16_t angle, GDGameLayer* gameLayer);

    public: int16_t Angle(GDGameLayer* gameLayer);

    public: int16_t Angle();

    public: int32_t Variable(int32_t value);

    public: float Variable(float value);

    public: int32_t VariableChildCount(std::vector<int32_t> array);

    public: int32_t VariableChildCount(std::vector<std::string> array);

    public: std::string ObjectName();

    public: void reset();

    public: GDBehavior* getBehavior(int32_t index);

    public: std::string toShortString();

    public: std::string toString();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif

#if __has_include(<org/allbinary/game/configuration/feature/Features.h>)
#include <org/allbinary/game/configuration/feature/Features.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/behavior/GDBehavior.h>)
#include <org/allbinary/game/layer/behavior/GDBehavior.h>
#endif
#if __has_include(<org/allbinary/game/layer/behavior/GDBehaviorUtil.h>)
#include <org/allbinary/game/layer/behavior/GDBehaviorUtil.h>
#endif
#if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif
#if __has_include(<org/allbinary/graphics/GraphicsStrings.h>)
#include <org/allbinary/graphics/GraphicsStrings.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>)
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/math/NoDecimalTrigTable.h>)
#include <org/allbinary/math/NoDecimalTrigTable.h>
#endif
#if __has_include(<org/allbinary/math/PositionStrings.h>)
#include <org/allbinary/math/PositionStrings.h>
#endif
#if __has_include(<org/allbinary/string/CommonLabels.h>)
#include <org/allbinary/string/CommonLabels.h>
#endif
#if __has_include("org/allbinary/game/layout/GDInitialVariables.h")
#include "org/allbinary/game/layout/GDInitialVariables.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseOffsetBehavior.h")
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/OffsetBehavior.h")
#include "org/allbinary/game/layout/OffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObjectStrings.h")
#include "org/allbinary/game/layout/GDObjectStrings.h"
#endif

        #endif
    

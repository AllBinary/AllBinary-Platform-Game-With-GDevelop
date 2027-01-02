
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
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
class Graphics;

class Features;
class GDGameLayer;
class GDWorldImage;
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
#if !__has_include("org/allbinary/game/layout/GDVideoTimeline.h") && __has_include("GDVideoTimeline.h")
#include "GDVideoTimeline.h"
#else
class GDVideoTimeline;
#endif
#if !__has_include("org/allbinary/game/layout/GDTurret.h") && __has_include("GDTurret.h")
#include "GDTurret.h"
#else
class GDTurret;
#endif
#if !__has_include("org/allbinary/game/layout/OffsetBehavior.h") && __has_include("OffsetBehavior.h")
#include "OffsetBehavior.h"
#else
class OffsetBehavior;
#endif
#if !__has_include("org/allbinary/game/layout/GDObjectStrings.h") && __has_include("GDObjectStrings.h")
#include "GDObjectStrings.h"
#else
class GDObjectStrings;
#endif
#if !__has_include("org/allbinary/game/layout/GDConfig.h") && __has_include("GDConfig.h")
#include "GDConfig.h"
#else
class GDConfig;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDObject
            : public virtual Object
             {

    public: static /*final*/JavaFin<JavaArray<GDWorldImage*>> NO_SHARED_FRAME;

    private: static /*final*/JavaFin<JavaArray<GDTurret*>> NO_TURRETS;

    private: static /*final*/JavaFin<JavaArray<JavaArray<double>>> NO_PARTS;

    private: static /*final*/JavaFin<JavaArray<JavaArray<JavaArray<double>>>> NO_ANIMATION_PARTS;

    public: using JavaTwoStep = void;
    public: explicit GDObject(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<NoDecimalTrigTable*> noDecimalTrigTable = {};

    public: JavaVar<GDInitialVariables*> initialVariables = {};

    public: /*final*/std::string name = {};

    public: /*final*/std::string type = {};

    public: /*final*/JavaFin<JavaArray<GDBehavior*>> behaviorArray = {};

    public: /*final*/JavaFin<JavaArray<bool>> isBehaviorEnabledArray = {};

    public: /*final*/JavaFin<JavaArray<bool>> hasBehaviorArray = {};

    private: /*final*/JavaFin<BaseOffsetBehavior*> offsetBehavior = {};

    public: int32_t xP = {};

    public: int32_t yP = {};

    public: int32_t zOrder = {};

    public: int32_t placementDepthBase = {};

    public: std::string gdLayerName = {};

    public: JavaArray<GDWorldImage*> sharedFrame = {};

    public: float rotationP = {};

    public: float rotationZP = {};

    public: int16_t angleP = {};

    public: int32_t movement_angle = {};

    public: float scaleX = {};

    public: float scaleY = {};

    public: float initScaleX = {};

    public: float initScaleY = {};

    public: float customScale = {};

    public: double maskAnchorX = {};

    public: double maskAnchorY = {};

    public: int32_t animation = {};

    public: JavaVar<GDVideoTimeline*> video = {};

    private: JavaArray<GDTurret*> turrets = {};

    public: virtual void configureTurret(std::string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate);

    public: virtual GDTurret* turret(std::string name);

    public: virtual void configureClip(int32_t frames, int32_t strip, double rate, bool loop, double volume);

    public: float timeScale = {};

    public: float animationMixingDuration = {};

    public: float opacity = {};

    public: JavaVar<BasicColor*> basicColor = {};

    public: int32_t widthAtInitialScale = {};

    public: int32_t heightAtInitialScale = {};

    public: int32_t width = {};

    public: int32_t height = {};

    private: int32_t halfWidth = {};

    private: int32_t halfHeight = {};

    public: bool updateSinceSetAngle = {};

    public: int32_t forceAngle = {};

public: GDObject(int32_t width, int32_t height, std::string name, std::string type);
public: void javaConstruct(int32_t width, int32_t height, std::string name, std::string type);

    public: virtual void set(std::string unknown, double x, double y, int32_t zOrder);

    public: virtual void set(std::string unknown, int32_t x, int32_t y, int32_t zOrder);

    public: virtual void updateScale(float scaleX, float scaleY);

    public: virtual void updateSize(int32_t width, int32_t height);

    public: virtual bool hasEffect(std::string name);

    public: virtual bool usesMultipleDirections();

    public: virtual int32_t Direction();

    public: virtual int32_t Animation();

    public: virtual int32_t directionOrAngle();

    public: virtual int32_t ForceAngle();

    public: virtual int32_t animationFrameCount();

    public: virtual bool setAnimationByIndex(int32_t index);

    public: virtual std::string getAnimationFromIndex(int32_t index);

    public: virtual std::string getAnimation(std::string animationName);

    public: virtual bool setAnimation(std::string animationName);

    public: virtual int32_t Width(Graphics* graphicsCanBeNull);

    public: virtual int32_t Height(Graphics* graphicsCanBeNull);

    private: double remainderX = {};

    public: virtual void addX(double change);

    public: virtual void setX(double x);

    public: virtual void setX(int32_t x);

    private: double remainderY = {};

    public: virtual void addY(double change);

    public: virtual void setY(double y);

    public: virtual void setY(int32_t y);

    public: virtual int32_t X();

    public: virtual int32_t Y();

    public: virtual int32_t AngleToObject(GDObject* other);

    public: virtual int32_t AngleToPosition(int32_t x, int32_t y);

    public: virtual int32_t BoundingBoxLeft();

    public: virtual int32_t BoundingBoxBottom();

    public: virtual int32_t BoundingBoxTop();

    public: virtual double XFromAngleAndDistance(double degrees, double distance);

    public: virtual double YFromAngleAndDistance(double degrees, double distance);

    public: virtual int32_t BoundingBoxCenterX();

    public: virtual int32_t BoundingBoxCenterY();

    public: virtual int32_t BoundingBoxRight();

    public: virtual float ScaleX();

    public: virtual float ScaleY();

    public: JavaArray<JavaArray<double>> centeredParts = {};

    public: JavaArray<JavaArray<JavaArray<double>>> animationParts = {};

    public: bool orbitSurface = {};

    public: double boxOriginX = {};

    public: double boxOriginY = {};

    public: virtual JavaArray<JavaArray<double>> collisionParts();

    public: virtual bool intersectsCenteredParts(GDObject* box);

    private: bool centerAtOrigin = {};

    public: virtual void rotateAboutOrigin(double originX, double originY);

    public: virtual int32_t CenterX();

    public: virtual int32_t CenterY();

    public: virtual int32_t X2();

    public: virtual int32_t Y2();

    private: /*final*/float offsetX = {};

    private: const /*final*/float offsetY = 1.00f;

    public: virtual int32_t PointX(GPoint* point);

    public: virtual int32_t PointY(GPoint* point);

    public: virtual void setAngle(int16_t angle);

    public: virtual void setAngle(int16_t angle, GDGameLayer* gameLayer);

    public: virtual int16_t Angle(GDGameLayer* gameLayer);

    public: virtual int16_t Angle();

    public: virtual int32_t Variable(int32_t value);

    public: virtual float Variable(float value);

    public: virtual int32_t VariableChildCount(JavaArray<int32_t> array);
    public: //array parameters by reference: temporaries

    public: virtual int32_t VariableChildCount(JavaArray<std::string> array);
    public: //array parameters by reference: temporaries

    public: virtual std::string ObjectName();

    public: virtual void reset();

    public: virtual GDBehavior* getBehavior(int32_t index);

    public: virtual std::string toShortString();

    public: virtual std::string toString();

    private: void javaFields();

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
#if __has_include(<org/allbinary/game/layer/GDWorldImage.h>)
#include <org/allbinary/game/layer/GDWorldImage.h>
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
#if __has_include("org/allbinary/game/layout/GDVideoTimeline.h")
#include "org/allbinary/game/layout/GDVideoTimeline.h"
#endif
#if __has_include("org/allbinary/game/layout/GDTurret.h")
#include "org/allbinary/game/layout/GDTurret.h"
#endif
#if __has_include("org/allbinary/game/layout/OffsetBehavior.h")
#include "org/allbinary/game/layout/OffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObjectStrings.h")
#include "org/allbinary/game/layout/GDObjectStrings.h"
#endif
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#endif

        #endif
    

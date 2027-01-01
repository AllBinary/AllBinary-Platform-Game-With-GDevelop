
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2026 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Float.h"
        
#include <java/util/Date.h>
class GDSceneGlobals;
class BasicColor;
class BasicColorFactory;
class GameGlobalsFactory;
class GDStructure;
class MyRandomFactory;
class GameTickDisplayInfoSingleton;
class SmallIntegerSingletonFactory;
class StringMaker;
class CommonSeps;
class GameTickTimeDelayHelper;
class TimeDelayHelper;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDUtil
            : public virtual Object
             {

    private: static JavaVar<GDUtil*>& instance_owner();
    private: static /*final*/JavaFin<GDUtil*> instance;

    public: static GDUtil* getInstance();


            
    public: GDUtil();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDUtil(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<CommonSeps*> commonSeps = {};

    private: /*final*/JavaFin<SmallIntegerSingletonFactory*> smallIntegerSingletonFactory = {};

    private: /*final*/JavaFin<MyRandomFactory*> randomFactory = {};

    private: /*final*/JavaFin<GameGlobalsFactory*> gameGlobalsFactory = {};

    private: /*final*/JavaFin<GameTickDisplayInfoSingleton*> gameTickDisplayInfoSingleton = {};

    public: /*final*/JavaFin<GameTickTimeDelayHelper*> globalsGameTickTimeDelayHelper = {};

    public: virtual double TimeDelta();

    private: bool adaptResolution = {};

    private: std::string resizeMode = {};

    public: virtual void setAdaptResolution(bool enabled, int32_t projectWidth, int32_t projectHeight);

    public: virtual void setResizeMode(std::string mode);

    public: virtual bool mouseInsideCanvas();

    private: int32_t resolutionWidth = {};

    private: int32_t resolutionHeight = {};

    public: virtual void setResolution(int32_t width, int32_t height);

    public: virtual void resetResolution();

    public: virtual int32_t ScreenWidth();

    private: std::string currentSceneName = {};

    public: virtual void setCurrentSceneName(std::string name);

    public: virtual std::string CurrentSceneName();

    public: virtual int32_t SceneWindowWidth();

    public: virtual float getWindowHeightScale(int32_t designHeight);

    public: virtual int32_t SceneWindowHeight();

    public: virtual BasicColor* createTint(int32_t argb);

    public: virtual int32_t RandomInRange(int32_t a, int32_t b);

    public: virtual int32_t CameraBorderLeft();

    public: virtual int32_t CameraBorderLeft(std::string layer);

    public: virtual int32_t CameraBorderTop(std::string layer);

    public: virtual int32_t CameraBorderBottom(std::string layer);

    public: virtual double CameraZoom(std::string layer, int32_t camera);

    public: virtual int32_t CameraBorderLeft(std::string layer, int32_t camera);

    public: virtual int32_t CameraBorderTop(std::string layer, int32_t camera);

    public: virtual int32_t CameraBorderRight(std::string layer, int32_t camera);

    public: virtual int32_t CameraBorderBottom(std::string layer, int32_t camera);

    public: virtual int32_t CameraBorderTop();

    public: virtual int32_t CameraBorderRight();

    public: virtual int32_t CameraBorderRight(std::string layer);

    public: virtual int32_t CameraBorderBottom();

    public: virtual int32_t CursorX();

    public: virtual int32_t CursorY();

    public: virtual int32_t CursorX(std::string layer, int32_t camera);

    public: virtual int32_t CursorY(std::string layer, int32_t camera);

    public: virtual int32_t Random(int32_t range);

    public: virtual double DistanceBetweenPositions(double x, double y, double otherX, double otherY);

    public: virtual int32_t lerp(int32_t start, int32_t end, double fraction);

    public: virtual double RandomWithStep(double min, double max, double step);

    public: virtual int32_t RandomWithStep(int32_t min, int32_t max, int32_t step);

    public: virtual float RandomFloat(double range);

    public: virtual float Random(double range);

    public: virtual float RandomFloatInRange(double min, double max);

    public: virtual float RandomFloatInRange(float min, float max);

    public: virtual int32_t Variable(int32_t value);

    public: virtual float Variable(float value);

    public: virtual double Variable(double value);

    public: virtual std::string Variable(std::string value);

    public: virtual std::string VariableString(std::string string);

    public: virtual std::string VariableString(Object* anyType);

    public: virtual int32_t VariableString(int32_t value);

    public: virtual int32_t VariableChildCount(JavaArray<std::string> array);
    public: //array parameters by reference: temporaries

    public: virtual int32_t VariableChildCount(JavaArray<int32_t> array);
    public: //array parameters by reference: temporaries

    public: virtual std::string GlobalVariable(std::string value);

    public: virtual float GlobalVariable(float value);

    public: virtual int64_t GlobalVariable(int64_t value);

    public: virtual int32_t GlobalVariable(int32_t value);

    public: virtual std::string GlobalVariableString(int32_t value);

    public: virtual std::string GlobalVariableString(int64_t value);

    public: virtual std::string GlobalVariableString(std::string value);

    public: virtual int32_t GlobalVariableChildCount(JavaArray<std::string> array);
    public: //array parameters by reference: temporaries

    public: virtual int32_t GlobalVariableChildCount(JavaArray<int32_t> array);
    public: //array parameters by reference: temporaries

    public: virtual int32_t GlobalVariableChildCount(JavaArray<int64_t> array);
    public: //array parameters by reference: temporaries

    public: virtual std::string GlobalVarToJSON(std::string value);

    public: virtual std::string GlobalVarToJSON(int32_t value);

    public: virtual std::string GlobalVarToJSON(int64_t value);

    public: virtual int32_t ToJSONType(GDStructure* value);

    public: virtual std::string ToJSON(GDStructure* value);

    public: virtual std::string ToJSON(std::string value);

    public: virtual std::string ToJSON(int32_t value);

    public: virtual std::string ToJSON(int64_t value);

    public: virtual int32_t SceneInstancesCount(int32_t size);

    public: virtual int32_t MouseX();

    public: virtual int32_t MouseY();

    public: virtual int32_t MouseX(std::string layer, int32_t camera);

    public: virtual int32_t MouseY(std::string layer, int32_t camera);

    public: virtual int32_t CameraCenterX();

    public: virtual int32_t CameraCenterY();

    public: virtual int32_t CameraCenterX(std::string layer);

    public: virtual int32_t CameraCenterY(std::string layer);

    public: virtual int32_t CameraCenterX(std::string layer, int32_t camera);

    public: virtual int32_t CameraCenterY(std::string layer, int32_t camera);

    public: virtual int32_t CameraX();

    public: virtual int32_t CameraX(std::string layer, int32_t camera);

    public: virtual int32_t CameraY(std::string layer, int32_t camera);

    public: virtual int32_t CameraWidth();

    public: virtual int32_t CameraHeight();

    public: virtual int32_t CameraWidth(std::string layer, int32_t camera);

    public: virtual int32_t CameraHeight(std::string layer, int32_t camera);

    public: virtual int64_t TimerElapsedTime(TimeDelayHelper* timeDelayHelper);

    public: virtual int32_t GetArgumentAsNumber(int32_t value);

    public: virtual int32_t trunc(double value);

    public: virtual int32_t floor(int32_t value);

    public: virtual float floor(int64_t value);

    public: virtual float floor(float value);

    public: virtual int32_t floor(double value);

    public: virtual float mod(double value, double mod);

    public: virtual int32_t mod(int32_t value, int32_t mod);

    public: virtual double XFromAngleAndDistance(double degrees, double distance);

    public: virtual double YFromAngleAndDistance(double degrees, double distance);

    public: virtual double AngleDifference(double first, double second);

    public: virtual double AngleBetweenPositions(double x1, double y1, double x2, double y2);

    public: virtual int32_t clamp(int32_t value, int32_t minimum, int32_t maximum);

    public: virtual int32_t round(int32_t value);

    public: virtual int64_t round(int64_t value);

    public: virtual int64_t round(double value);

    public: virtual float round(float value);

    public: virtual int32_t abs(int32_t value);

    public: virtual double abs(double value);

    public: virtual float abs(float value);

    public: virtual double log2(int32_t value);

    public: virtual double sqrt(double value);

    public: virtual double sin(double angle);

    public: virtual double cos(double angle);

    public: virtual double min(double first, double second);

    public: virtual double max(double first, double second);

    public: virtual int32_t min(int32_t min, int32_t max);

    public: virtual int32_t max(int32_t min, int32_t max);

    public: virtual int32_t ceil(double value);

    public: virtual double ToRad(double angdeg);

    public: virtual int64_t Time(std::string field);

    public: virtual int64_t TimeFromStart();

    public: virtual std::string NewLine();

    public: virtual int32_t LastTouchId();

    public: virtual int32_t LastEndedTouchId();

    public: virtual int32_t StartedTouchCount();

    public: virtual int32_t StartedTouchId(int32_t index);

    public: virtual int32_t TouchX(int32_t touchId);

    public: virtual int32_t TouchY(int32_t touchId);

    public: virtual int32_t TouchX(int32_t touchId, std::string name, int32_t unknown);

    public: virtual int32_t TouchY(int32_t touchId, std::string name, int32_t unknown);

    public: virtual float ToNumber(std::string string);

    public: virtual int32_t StrLength(std::string string);

    public: virtual int32_t StrFind(std::string string, std::string key);

    public: virtual std::string StrReplaceAll(std::string string, std::string find, std::string replace);

    public: virtual std::string SubStr(std::string string, int32_t startIndex, int32_t endIndex);

    public: virtual std::string ToString(std::string value);

    public: virtual std::string ToString(int32_t value);

    public: virtual std::string ToString(int64_t value);

    public: virtual std::string LargeNumberToString(int64_t value);

    public: virtual std::string LargeNumberToString(float value);

    private: /*final*/JavaFin<StringMaker*> fStringMaker = {};

    public: virtual std::string ToString(float value);

    public: virtual int32_t ToNotString(int32_t value);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H_COMPLETE
        #if __has_include(<java/util/Date.h>)
#include <java/util/Date.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDSceneGlobals.h>)
#include <org/allbinary/game/canvas/GDSceneGlobals.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/canvas/GameGlobalsFactory.h>)
#include <org/allbinary/canvas/GameGlobalsFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/persistance/GDStructure.h>)
#include <org/allbinary/game/configuration/persistance/GDStructure.h>
#endif
#if __has_include(<org/allbinary/game/rand/MyRandomFactory.h>)
#include <org/allbinary/game/rand/MyRandomFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>)
#include <org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>
#endif
#if __has_include(<org/allbinary/logic/math/SmallIntegerSingletonFactory.h>)
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
#if __has_include(<org/allbinary/time/GameTickTimeDelayHelper.h>)
#include <org/allbinary/time/GameTickTimeDelayHelper.h>
#endif
#if __has_include(<org/allbinary/time/TimeDelayHelper.h>)
#include <org/allbinary/time/TimeDelayHelper.h>
#endif

        #endif
    

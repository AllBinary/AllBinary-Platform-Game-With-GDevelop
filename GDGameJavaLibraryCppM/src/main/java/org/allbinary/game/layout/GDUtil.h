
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

    private: static GDUtil* instance_owner();
    private: static GDUtil* instance;

    public: static GDUtil* getInstance();


            
    public: GDUtil();
        
    private: CommonSeps* commonSeps;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: MyRandomFactory* randomFactory;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    public: GameTickTimeDelayHelper* globalsGameTickTimeDelayHelper;

    public: double TimeDelta();

    public: int32_t SceneWindowWidth();

    public: int32_t SceneWindowHeight();

    public: int32_t Random(int32_t range);

    public: float Random(double range);

    public: float RandomFloatInRange(double min, double max);

    public: float RandomFloatInRange(float min, float max);

    public: int32_t Variable(int32_t value);

    public: float Variable(float value);

    public: double Variable(double value);

    public: std::string Variable(std::string value);

    public: std::string VariableString(std::string string);

    public: std::string VariableString(Object* anyType);

    public: int32_t VariableString(int32_t value);

    public: int32_t VariableChildCount(std::vector<std::string> array);

    public: int32_t VariableChildCount(std::vector<int32_t> array);

    public: std::string GlobalVariable(std::string value);

    public: float GlobalVariable(float value);

    public: int64_t GlobalVariable(int64_t value);

    public: int32_t GlobalVariable(int32_t value);

    public: std::string GlobalVariableString(std::string value);

    public: int32_t GlobalVariableChildCount(std::vector<std::string> array);

    public: int32_t GlobalVariableChildCount(std::vector<int32_t> array);

    public: int32_t GlobalVariableChildCount(std::vector<int64_t> array);

    public: std::string GlobalVarToJSON(std::string value);

    public: std::string GlobalVarToJSON(int32_t value);

    public: std::string GlobalVarToJSON(int64_t value);

    public: int32_t ToJSONType(GDStructure* value);

    public: std::string ToJSON(GDStructure* value);

    public: std::string ToJSON(std::string value);

    public: std::string ToJSON(int32_t value);

    public: std::string ToJSON(int64_t value);

    public: int32_t SceneInstancesCount(int32_t size);

    public: int32_t MouseX();

    public: int32_t MouseY();

    public: int32_t MouseX(std::string string, int32_t value);

    public: int32_t MouseY(std::string string, int32_t value);

    public: int32_t CameraX(std::string string, int32_t value);

    public: int32_t CameraY(std::string string, int32_t value);

    public: int32_t CameraWidth(std::string string, int32_t value);

    public: int64_t TimerElapsedTime(TimeDelayHelper* timeDelayHelper);

    public: int32_t floor(int32_t value);

    public: float floor(int64_t value);

    public: float floor(float value);

    public: int32_t mod(int32_t value, int32_t mod);

    public: int32_t round(int32_t value);

    public: int64_t round(int64_t value);

    public: float round(float value);

    public: int32_t abs(int32_t value);

    public: float abs(float value);

    public: double log2(int32_t value);

    public: double sin(double angle);

    public: double cos(double angle);

    public: int32_t min(int32_t min, int32_t max);

    public: int32_t max(int32_t min, int32_t max);

    public: int32_t ceil(double value);

    public: double ToRad(double angdeg);

    public: int64_t TimeFromStart();

    public: std::string NewLine();

    public: int32_t LastTouchId();

    public: int32_t LastEndedTouchId();

    public: int32_t TouchX(int32_t touchId, std::string name, int32_t unknown);

    public: int32_t TouchY(int32_t touchId, std::string name, int32_t unknown);

    public: float ToNumber(std::string string);

    public: int32_t StrLength(std::string string);

    public: int32_t StrFind(std::string string, std::string key);

    public: std::string StrReplaceAll(std::string string, std::string find, std::string replace);

    public: std::string SubStr(std::string string, int32_t startIndex, int32_t endIndex);

    public: std::string ToString(std::string value);

    public: std::string ToString(int32_t value);

    public: std::string ToString(int64_t value);

    public: std::string LargeNumberToString(int64_t value);

    public: std::string LargeNumberToString(float value);

    private: StringMaker* fStringMaker;

    public: std::string ToString(float value);

    public: int32_t ToNotString(int32_t value);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H_COMPLETE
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
    

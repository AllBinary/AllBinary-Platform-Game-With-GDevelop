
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDUtil.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h>
#include <org/allbinary/game/view/TileLayerPositionIntoViewPosition.h>
#include <org/allbinary/view/StaticViewPosition.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/view/ViewPosition.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/graphics/CustomGPoint.h>
#include <org/allbinary/layer/relationship/RelativeLayerRelationship.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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
        
#include <org/allbinary/canvas/GameGlobalsFactory.h>

      
#include <org/allbinary/game/configuration/persistance/GDStructure.h>

      
#include <org/allbinary/game/rand/MyRandomFactory.h>

      
#include <org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>

      
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/time/GameTickTimeDelayHelper.h>

      
#include <org/allbinary/time/TimeDelayHelper.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDUtil::GDUtil() : commonSeps(CommonSeps::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), randomFactory(MyRandomFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), globalsGameTickTimeDelayHelper(new GameTickTimeDelayHelper(System.currentTimeMillis())), fStringMaker(new StringMaker()) {
        }
        auto GDUtil::instance_owner() -> GDUtil* { static std::unique_ptr<GDUtil> value(new GDUtil()); return value.get(); }
GDUtil* GDUtil::instance = nullptr;

    auto GDUtil::getInstance() -> GDUtil* { return instance_owner(); }


    auto GDUtil::TimeDelta() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->globalsGameTickTimeDelayHelper->timeDelta *.001;
}


    auto GDUtil::SceneWindowWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameTickDisplayInfoSingleton->getLastWidth();;
}


    auto GDUtil::SceneWindowHeight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameTickDisplayInfoSingleton->getLastHeight();;
}


    auto GDUtil::Random(int32_t range) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->randomFactory->getAbsoluteNextInt(range +1);;
}


    auto GDUtil::Random(double range) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return (static_cast<float>(this->randomFactory->getAbsoluteNextInt(static_cast<int32_t>((range *1000))))) /1000;
}


    auto GDUtil::RandomFloatInRange(double min, double max) -> float{

    double next = (max -min);;
    

    float nextF = static_cast<float>(next) *1000;;
    

    int32_t nextI = Math::round(nextF);;
    

    int32_t random = this->randomFactory->getAbsoluteNextInt(nextI);;
    

    float randomF = static_cast<float>(random);;
    

    float result = static_cast<float>(min) +(randomF /1000);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}


    auto GDUtil::RandomFloatInRange(float min, float max) -> float{

    float nextF = static_cast<float>((max -min)) *1000;;
    

    int32_t nextI = Math::round(nextF);;
    

    int32_t random = this->randomFactory->getAbsoluteNextInt(nextI);;
    

    float randomF = static_cast<float>(random);;
    

    float result = static_cast<float>(min) +(randomF /1000);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}


    auto GDUtil::Variable(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::Variable(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::Variable(double value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::Variable(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::VariableString(std::string string) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return string;
}


    auto GDUtil::VariableString(Object* anyType) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(anyType);;
}


    auto GDUtil::VariableString(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::VariableChildCount(std::vector<std::string> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(array.size());
}


    auto GDUtil::VariableChildCount(std::vector<int32_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(array.size());
}


    auto GDUtil::GlobalVariable(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVariable(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVariable(int64_t value) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVariable(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVariableString(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVariableChildCount(std::vector<std::string> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(array.size());
}


    auto GDUtil::GlobalVariableChildCount(std::vector<int32_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(array.size());
}


    auto GDUtil::GlobalVariableChildCount(std::vector<int64_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(array.size());
}


    auto GDUtil::GlobalVarToJSON(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVarToJSON(int32_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;
}


    auto GDUtil::GlobalVarToJSON(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;
}


    auto GDUtil::ToJSONType(GDStructure* value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value->getJSONType();;
}


    auto GDUtil::ToJSON(GDStructure* value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value->toJSONAsString();;
}


    auto GDUtil::ToJSON(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::ToJSON(int32_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;
}


    auto GDUtil::ToJSON(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;
}


    auto GDUtil::SceneInstancesCount(int32_t size) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return size;
}


    auto GDUtil::MouseX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(this->gameGlobalsFactory->point));;
}


    auto GDUtil::MouseY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(this->gameGlobalsFactory->point));;
}


    auto GDUtil::MouseX(std::string string, int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(this->gameGlobalsFactory->point));;
}


    auto GDUtil::MouseY(std::string string, int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(this->gameGlobalsFactory->point));;
}


    auto GDUtil::CameraX(std::string string, int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::CameraY(std::string string, int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::CameraWidth(std::string string, int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameTickDisplayInfoSingleton->getLastWidth();;
}


    auto GDUtil::TimerElapsedTime(TimeDelayHelper* timeDelayHelper) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return timeDelayHelper->getElapsed(this->globalsGameTickTimeDelayHelper->lastStartTime) /1000;
}


    auto GDUtil::floor(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::floor(int64_t value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<float>(value);
}


    auto GDUtil::floor(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<float>(Math::floor(value));
}


    auto GDUtil::mod(int32_t value, int32_t mod) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value % mod;
}


    auto GDUtil::round(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::round(int64_t value) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::round(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<float>(Math::round(value));
}


    auto GDUtil::abs(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Math::abs(value);;
}


    auto GDUtil::abs(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Math::abs(value);;
}


    auto GDUtil::log2(int32_t value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Math::log(value);;
}


    auto GDUtil::sin(double angle) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Math::sin(angle);;
}


    auto GDUtil::cos(double angle) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Math::cos(angle);;
}


    auto GDUtil::min(int32_t min, int32_t max) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Math::min(min, max);;
}


    auto GDUtil::max(int32_t min, int32_t max) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Math::max(min, max);;
}


    auto GDUtil::ceil(double value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>(Math::ceil(value));
}


    auto GDUtil::ToRad(double angdeg) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return angdeg;
}


    auto GDUtil::TimeFromStart() -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->globalsGameTickTimeDelayHelper->getTimeFromStart() /100;
}


    auto GDUtil::NewLine() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->commonSeps->NEW_LINE;
}


    auto GDUtil::LastTouchId() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::LastEndedTouchId() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::TouchX(int32_t touchId, std::string name, int32_t unknown) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::TouchY(int32_t touchId, std::string name, int32_t unknown) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::ToNumber(std::string string) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Float.parseFloat(string);;
}


    auto GDUtil::StrLength(std::string string) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::length(string);;
}


    auto GDUtil::StrFind(std::string string, std::string key) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::indexOf(string, key);;
}


    auto GDUtil::StrReplaceAll(std::string string, std::string find, std::string replace) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::replace(string, find, replace);;
}


    auto GDUtil::SubStr(std::string string, int32_t startIndex, int32_t endIndex) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::substring(string, startIndex, endIndex);;
}


    auto GDUtil::ToString(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::ToString(int32_t value) -> std::string{

                        if(this->abs(value) > 499)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->smallIntegerSingletonFactory->getString(value);;

                        }
                            
}


    auto GDUtil::ToString(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;
}


    auto GDUtil::LargeNumberToString(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;
}


    auto GDUtil::LargeNumberToString(float value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::to_string(value);;
}


    auto GDUtil::ToString(float value) -> std::string{
this->fStringMaker->delete_(int32_t(0), this->fStringMaker->length());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(this->fStringMaker->appendfloat(value));;
}


    auto GDUtil::ToNotString(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_CPP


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

      
#include <org/allbinary/game/canvas/GDSceneGlobals.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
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
        

GDUtil::GDUtil() : GDUtil(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDUtil::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDUtil::GDUtil(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDUtil::instance_owner() -> JavaVar<GDUtil*>& { static JavaOnce<JavaVar<GDUtil*>> value; return value.get([](JavaVar<GDUtil*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDUtil>().get())); }); }
/*final*/JavaFin<GDUtil*> GDUtil::instance = std::move(GDUtil::instance_owner());

    auto GDUtil::getInstance() -> GDUtil* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDUtil::TimeDelta() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->globalsGameTickTimeDelayHelper)->timeDelta *.001);
}


    auto GDUtil::setAdaptResolution(bool enabled, int32_t projectWidth, int32_t projectHeight) -> void{

                        if(enabled && this->resolutionWidth == 0)
                        
                                    {
                                    (JavaTemps(), this->setResolution(projectWidth, projectHeight));
    

                                    }
                                
this->adaptResolution= enabled;
    
}


    auto GDUtil::setResizeMode(std::string mode) -> void{
this->resizeMode= mode;
    
}


    auto GDUtil::mouseInsideCanvas() -> bool{

    int32_t x = (JavaTemps(), this->MouseX());;
    

    int32_t y = (JavaTemps(), this->MouseY());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(x >= 0 && y >= 0 && x < this->ScreenWidth() && y < javaHere(this->gameTickDisplayInfoSingleton)->getLastHeight());
}


    auto GDUtil::setResolution(int32_t width, int32_t height) -> void{

                        if(width > 0 && height > 0)
                        
                                    {
                                    this->resolutionWidth= width;
    
this->resolutionHeight= height;
    

                                    }
                                
}


    auto GDUtil::resetResolution() -> void{
this->adaptResolution= false;
    
this->resizeMode= "";
    
this->resolutionWidth= 0;
    
this->resolutionHeight= 0;
    
}


    auto GDUtil::ScreenWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->gameTickDisplayInfoSingleton)->getLastWidth());;
}


    auto GDUtil::setCurrentSceneName(std::string name) -> void{
this->currentSceneName= name;
    
}


    auto GDUtil::CurrentSceneName() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->currentSceneName;
}


    auto GDUtil::SceneWindowWidth() -> int32_t{

    int32_t physical = (JavaTemps(), javaHere(this->gameTickDisplayInfoSingleton)->getLastWidth());;
    

    int32_t other = (JavaTemps(), javaHere(this->gameTickDisplayInfoSingleton)->getLastHeight());;
    

                        if((JavaTemps(), this->adaptResolution && this->resolutionHeight > 0 && physical > 0 && other > 0 && (JavaObjects::equals("adaptWidth", javaRaw(this->resizeMode)) || (JavaObjects::equals("scaleOuter", javaRaw(this->resizeMode)) && javaNumberCast<int64_t>(physical) *this->resolutionHeight > javaNumberCast<int64_t>(other) *this->resolutionWidth))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaNumberCast<int64_t>(javaRaw(this->resolutionHeight)) *physical /javaDivisor(other)))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->resolutionWidth > 0
                        ?
                                javaRaw(this->resolutionWidth)
                                :

                            physical);;
}


    auto GDUtil::getWindowHeightScale(int32_t designHeight) -> float{

    int32_t height = (JavaTemps(), javaHere(this->gameTickDisplayInfoSingleton)->getLastHeight());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(height > 0
                        ?
                                (static_cast<float>(height)) /javaDivisor(designHeight)
                                :

                            1.0f);;
}


    auto GDUtil::SceneWindowHeight() -> int32_t{

    int32_t physical = (JavaTemps(), javaHere(this->gameTickDisplayInfoSingleton)->getLastHeight());;
    

    int32_t other = (JavaTemps(), javaHere(this->gameTickDisplayInfoSingleton)->getLastWidth());;
    

                        if((JavaTemps(), this->adaptResolution && this->resolutionWidth > 0 && physical > 0 && other > 0 && (JavaObjects::equals("adaptHeight", javaRaw(this->resizeMode)) || (JavaObjects::equals("scaleOuter", javaRaw(this->resizeMode)) && javaNumberCast<int64_t>(physical) *this->resolutionWidth > javaNumberCast<int64_t>(other) *this->resolutionHeight))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaNumberCast<int64_t>(javaRaw(this->resolutionWidth)) *physical /javaDivisor(other)))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->resolutionHeight > 0
                        ?
                                javaRaw(this->resolutionHeight)
                                :

                            physical);;
}


    auto GDUtil::createTint(int32_t argb) -> BasicColor*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->createInstanceA(argb&(-16777216 /*0xff000000*/), argb&0xffffff));;
}


    auto GDUtil::RandomInRange(int32_t a, int32_t b) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::min(a, b))); return javaOrdered1 +this->Random(JavaTemps().keep(Math::abs(b -a))); }());
}


    auto GDUtil::CameraBorderLeft() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraX("", int32_t(0)))); return javaOrdered1 -this->SceneWindowWidth() /2; }());
}


    auto GDUtil::CameraBorderLeft(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraBorderLeft(layer, int32_t(0)));;
}


    auto GDUtil::CameraBorderTop(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraBorderTop(layer, int32_t(0)));;
}


    auto GDUtil::CameraBorderBottom(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraBorderBottom(layer, int32_t(0)));;
}


    auto GDUtil::CameraZoom(std::string layer, int32_t camera) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDSceneGlobals::hasCurrent()
                        ?
                                javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->cameraZoom(layer)
                                :

                            1.0);;
}


    auto GDUtil::CameraBorderLeft(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraX(layer, camera))); return javaOrdered1 -this->SceneWindowWidth() /2; }());
}


    auto GDUtil::CameraBorderTop(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraY(layer, camera))); return javaOrdered1 -this->SceneWindowHeight() /2; }());
}


    auto GDUtil::CameraBorderRight(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraBorderLeft(layer, camera))); return javaOrdered1 +this->SceneWindowWidth(); }());
}


    auto GDUtil::CameraBorderBottom(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraBorderTop(layer, camera))); return javaOrdered1 +this->SceneWindowHeight(); }());
}


    auto GDUtil::CameraBorderTop() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraY("", int32_t(0)))); return javaOrdered1 -this->SceneWindowHeight() /2; }());
}


    auto GDUtil::CameraBorderRight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraBorderLeft())); return javaOrdered1 +this->SceneWindowWidth(); }());
}


    auto GDUtil::CameraBorderRight(std::string layer) -> int32_t{

    int32_t width = (JavaTemps(), this->SceneWindowWidth());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraX(layer, int32_t(0)) -width /2 +width);
}


    auto GDUtil::CameraBorderBottom() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraBorderTop())); return javaOrdered1 +this->SceneWindowHeight(); }());
}


    auto GDUtil::CursorX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->MouseX())); return javaOrdered1 +this->CameraBorderLeft(); }());
}


    auto GDUtil::CursorY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->MouseY())); return javaOrdered1 +this->CameraBorderTop(); }());
}


    auto GDUtil::CursorX(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->MouseX())); return javaOrdered1 +this->CameraBorderLeft(layer, camera); }());
}


    auto GDUtil::CursorY(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->MouseY())); return javaOrdered1 +this->CameraBorderTop(layer, camera); }());
}


    auto GDUtil::Random(int32_t range) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->randomFactory)->getAbsoluteNextInt(range +1));;
}


    auto GDUtil::DistanceBetweenPositions(double x, double y, double otherX, double otherY) -> double{

    double dx = otherX -x;;
    

    double dy = otherY -y;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::sqrt(dx *dx +dy *dy));;
}


    auto GDUtil::lerp(int32_t start, int32_t end, double fraction) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(start +(static_cast<double>(end) -start) *fraction))));
}


    auto GDUtil::RandomWithStep(double min, double max, double step) -> double{

                        if(max <= min || step <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return min;

                                    }
                                

    double intervals = (JavaTemps(), (max -min) /javaDivisor(step));;
    

    double choices = (JavaTemps(), Math::floor(JavaTemps().keep(intervals +Math::ulp(intervals))) +1);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(max, JavaTemps().keep(min +Math::floor(JavaTemps().keep(Math::random() *choices)) *step)));;
}


    auto GDUtil::RandomWithStep(int32_t min, int32_t max, int32_t step) -> int32_t{

                        if(max <= min)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return min;

                                    }
                                

    int64_t stride = (JavaTemps(), Math::max(1, step));;
    

    int64_t choices = (JavaTemps(), (javaNumberCast<int64_t>(max) -min) /javaDivisor(stride) +1);;
    

                        if(choices <= Integer.MAX_VALUE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((min +this->Random(javaNumberCast<int32_t>(choices) -1) *stride))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((min +javaNumberCast<int64_t>(JavaTemps().keep((Math::random() *choices))) *stride))));
}


    auto GDUtil::RandomFloat(double range) -> float{

                        if(range <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->Random(range));;
}


    auto GDUtil::Random(double range) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((static_cast<float>(JavaTemps().keep(javaHere(this->randomFactory)->getAbsoluteNextInt(javaNumberCast<int32_t>((range *1000)))))) /1000);
}


    auto GDUtil::RandomFloatInRange(double min, double max) -> float{

    double next = (max -min);;
    

    float nextF = static_cast<float>(next) *1000;;
    

    int32_t nextI = (JavaTemps(), Math::round(nextF));;
    

    int32_t random = (JavaTemps(), javaHere(this->randomFactory)->getAbsoluteNextInt(nextI));;
    

    float randomF = static_cast<float>(random);;
    

    float result = static_cast<float>(min) +(randomF /1000);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}


    auto GDUtil::RandomFloatInRange(float min, float max) -> float{

    float nextF = static_cast<float>((max -min)) *1000;;
    

    int32_t nextI = (JavaTemps(), Math::round(nextF));;
    

    int32_t random = (JavaTemps(), javaHere(this->randomFactory)->getAbsoluteNextInt(nextI));;
    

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
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(anyType));;
}


    auto GDUtil::VariableString(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::VariableChildCount(JavaArray<std::string> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(array.javaLength());
}


    auto GDUtil::VariableChildCount(JavaArray<int32_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(array.javaLength());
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


    auto GDUtil::GlobalVariableString(int32_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::GlobalVariableString(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::GlobalVariableString(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVariableChildCount(JavaArray<std::string> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(array.javaLength());
}


    auto GDUtil::GlobalVariableChildCount(JavaArray<int32_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(array.javaLength());
}


    auto GDUtil::GlobalVariableChildCount(JavaArray<int64_t> array) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(array.javaLength());
}


    auto GDUtil::GlobalVarToJSON(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::GlobalVarToJSON(int32_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::GlobalVarToJSON(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::ToJSONType(GDStructure* value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(value)->getJSONType());;
}


    auto GDUtil::ToJSON(GDStructure* value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(value)->toJSONAsString());;
}


    auto GDUtil::ToJSON(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::ToJSON(int32_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::ToJSON(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::SceneInstancesCount(int32_t size) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return size;
}


    auto GDUtil::MouseX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->gameGlobalsFactory)->point))->getX());;
}


    auto GDUtil::MouseY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->gameGlobalsFactory)->point))->getY());;
}


    auto GDUtil::MouseX(std::string layer, int32_t camera) -> int32_t{

    double zoom = (JavaTemps(), GDSceneGlobals::hasCurrent()
                        ?
                                javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->cameraZoom(layer)
                                :

                            1.0);;
    

    int32_t offset = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->MouseX())); return javaOrdered1 -this->SceneWindowWidth() /2; }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraX(layer, camera))); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(offset /javaDivisor(zoom))))); }());
}


    auto GDUtil::MouseY(std::string layer, int32_t camera) -> int32_t{

    double zoom = (JavaTemps(), GDSceneGlobals::hasCurrent()
                        ?
                                javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->cameraZoom(layer)
                                :

                            1.0);;
    

    int32_t offset = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->MouseY())); return javaOrdered1 -this->SceneWindowHeight() /2; }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->CameraY(layer, camera))); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(offset /javaDivisor(zoom))))); }());
}


    auto GDUtil::CameraCenterX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraX("", int32_t(0)));;
}


    auto GDUtil::CameraCenterY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraY("", int32_t(0)));;
}


    auto GDUtil::CameraCenterX(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraX(layer, int32_t(0)));;
}


    auto GDUtil::CameraCenterY(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraY(layer, int32_t(0)));;
}


    auto GDUtil::CameraCenterX(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraX(layer, camera));;
}


    auto GDUtil::CameraCenterY(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraY(layer, camera));;
}


    auto GDUtil::CameraX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraX("", int32_t(0)));;
}


    auto GDUtil::CameraX(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((GDSceneGlobals::hasCurrent()
                        ?
                                javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->cameraLeft(layer)
                                :

                            0))); return javaOrdered1 +this->SceneWindowWidth() /2; }());
}


    auto GDUtil::CameraY(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((GDSceneGlobals::hasCurrent()
                        ?
                                javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->cameraTop(layer)
                                :

                            0))); return javaOrdered1 +this->SceneWindowHeight() /2; }());
}


    auto GDUtil::CameraWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraWidth("", int32_t(0)));;
}


    auto GDUtil::CameraHeight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->CameraHeight("", int32_t(0)));;
}


    auto GDUtil::CameraWidth(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->SceneWindowWidth());;
}


    auto GDUtil::CameraHeight(std::string layer, int32_t camera) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->SceneWindowHeight());;
}


    auto GDUtil::TimerElapsedTime(TimeDelayHelper* timeDelayHelper) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(timeDelayHelper)->getElapsed(JavaTemps().keep(javaHere(this->globalsGameTickTimeDelayHelper)->lastStartTime)) /1000);
}


    auto GDUtil::GetArgumentAsNumber(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::trunc(double value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaNumberCast<int32_t>(javaRaw(value));
}


    auto GDUtil::floor(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::floor(int64_t value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<float>(javaRaw(value));
}


    auto GDUtil::floor(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::floor(static_cast<double>(javaRaw(value))))));
}


    auto GDUtil::floor(double value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(javaRaw(value)))));
}


    auto GDUtil::mod(double value, double mod) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(static_cast<float>(JavaTemps().keep((javaRemainder(javaRaw(value), mod)))));
}


    auto GDUtil::mod(int32_t value, int32_t mod) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaRemainder(javaRaw(value), mod));
}


    auto GDUtil::XFromAngleAndDistance(double degrees, double distance) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(distance *Math::cos(JavaTemps().keep(Math::toRadians(degrees))));
}


    auto GDUtil::YFromAngleAndDistance(double degrees, double distance) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(distance *Math::sin(JavaTemps().keep(Math::toRadians(degrees))));
}


    auto GDUtil::AngleDifference(double first, double second) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::IEEEremainder(first -second, 360.0));;
}


    auto GDUtil::AngleBetweenPositions(double x1, double y1, double x2, double y2) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(y2 -y1, x2 -x1))));;
}


    auto GDUtil::clamp(int32_t value, int32_t minimum, int32_t maximum) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(maximum, JavaTemps().keep(Math::max(minimum, javaRaw(value)))));;
}


    auto GDUtil::round(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::round(int64_t value) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::round(double value) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::round(javaRaw(value)));;
}


    auto GDUtil::round(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::round(javaRaw(value)))));
}


    auto GDUtil::abs(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(javaRaw(value)));;
}


    auto GDUtil::abs(double value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(javaRaw(value)));;
}


    auto GDUtil::abs(float value) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(javaRaw(value)));;
}


    auto GDUtil::log2(int32_t value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::log(static_cast<double>(javaRaw(value))));;
}


    auto GDUtil::sqrt(double value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::sqrt(javaRaw(value)));;
}


    auto GDUtil::sin(double angle) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::sin(angle));;
}


    auto GDUtil::cos(double angle) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::cos(angle));;
}


    auto GDUtil::min(double first, double second) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(first, second));;
}


    auto GDUtil::max(double first, double second) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(first, second));;
}


    auto GDUtil::min(int32_t min, int32_t max) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(min, max));;
}


    auto GDUtil::max(int32_t min, int32_t max) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(min, max));;
}


    auto GDUtil::ceil(double value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(javaRaw(value)))));
}


    auto GDUtil::ToRad(double angdeg) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return angdeg;
}


    auto GDUtil::Time(std::string field) -> int64_t{

    JavaFin<Date*> now = (JavaTemps(), javaFresh(JavaNew<Date>().get()));;
    



        switch ((JavaTemps(), JavaString::switchIndex(field, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"timestamp", "hour", "min", "sec", "mday", "mon", "year", "wday", "yday"}; return labels; }))) {
            case 0 /* timestamp */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getTime());;
}
case 1 /* hour */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getHours());;
}
case 2 /* min */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getMinutes());;
}
case 3 /* sec */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getSeconds());;
}
case 4 /* mday */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getDate());;
}
case 5 /* mon */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getMonth());;
}
case 6 /* year */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getYear());;
}
case 7 /* wday */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(now->getDay());;
}
case 8 /* yday */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((now->getTime() -javaHere(JavaTemps().keep((JavaNew<Date>(JavaTemps().keep(now->getYear()),javaOrdered( int32_t(0)), int32_t(0)).get())))->getTime()) /javaNumberCast<int64_t>(86400000));
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}

        }       
        
    
}


    auto GDUtil::TimeFromStart() -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->globalsGameTickTimeDelayHelper)->getTimeFromStart() /100);
}


    auto GDUtil::NewLine() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->commonSeps)->NEW_LINE);
}


    auto GDUtil::LastTouchId() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::LastEndedTouchId() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDUtil::StartedTouchCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->startedTouches());;
}


    auto GDUtil::StartedTouchId(int32_t index) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->startedId(index));;
}


    auto GDUtil::TouchX(int32_t touchId) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->touchCoordinate(touchId, true));;
}


    auto GDUtil::TouchY(int32_t touchId) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->touchCoordinate(touchId, false));;
}


    auto GDUtil::TouchX(int32_t touchId, std::string name, int32_t unknown) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->TouchX(touchId))); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->cameraLeft(name); }());
}


    auto GDUtil::TouchY(int32_t touchId, std::string name, int32_t unknown) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->TouchY(touchId))); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->cameraTop(name); }());
}


    auto GDUtil::ToNumber(std::string string) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Float.parseFloat(string));;
}


    auto GDUtil::StrLength(std::string string) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::length(string));;
}


    auto GDUtil::StrFind(std::string string, std::string key) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::indexOf(string, key));;
}


    auto GDUtil::StrReplaceAll(std::string string, std::string find, std::string replace) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::replace(string, find, replace));;
}


    auto GDUtil::SubStr(std::string string, int32_t startIndex, int32_t endIndex) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(string, startIndex, endIndex));;
}


    auto GDUtil::ToString(std::string value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::ToString(int32_t value) -> std::string{

                        if((JavaTemps(), this->abs(javaRaw(value)) > 499))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->smallIntegerSingletonFactory)->getString(javaRaw(value)));;

                        }
                            
}


    auto GDUtil::ToString(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::LargeNumberToString(int64_t value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaRaw(value)));;
}


    auto GDUtil::LargeNumberToString(float value) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(javaNumberCast<int64_t>(javaRaw(value))));;
}


    auto GDUtil::ToString(float value) -> std::string{
(JavaTemps(), javaHere(this->fStringMaker)->delete_(int32_t(0), JavaTemps().keep(javaHere(this->fStringMaker)->length())));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->fStringMaker)->appendfloat(javaRaw(value)))));;
}


    auto GDUtil::ToNotString(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto GDUtil::javaFields() -> void{
(JavaTemps(), this->commonSeps= javaFresh(CommonSeps::getInstance()));
    
(JavaTemps(), this->smallIntegerSingletonFactory= javaFresh(SmallIntegerSingletonFactory::getInstance()));
    
(JavaTemps(), this->randomFactory= javaFresh(MyRandomFactory::getInstance()));
    
(JavaTemps(), this->gameGlobalsFactory= javaFresh(GameGlobalsFactory::getInstance()));
    
(JavaTemps(), this->gameTickDisplayInfoSingleton= javaFresh(GameTickDisplayInfoSingleton::getInstance()));
    
(JavaTemps(), this->globalsGameTickTimeDelayHelper= javaFresh(JavaNew<GameTickTimeDelayHelper>(JavaTemps().keep(System.currentTimeMillis())).get()));
    
this->resizeMode= "";
    
this->currentSceneName= "";
    
(JavaTemps(), this->fStringMaker= javaFresh(JavaNew<StringMaker>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_CPP


        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDForm.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>

      
#include <org/allbinary/game/input/event/GameKeyEvent.h>

      
#include <org/allbinary/game/input/event/RawKeyEventListener.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>

      
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h")
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#elif __has_include("GDGameLayerItemStateListener.h")
#include "GDGameLayerItemStateListener.h"
#endif


GDForm::GDForm(){
}


    auto GDForm::onEventRaw(int32_t keyCode, int32_t deviceId, bool repeated) -> void{
}


    auto GDForm::submit() -> void{
}


    auto GDForm::open() -> void{
}


    auto GDForm::close() -> void{
}


    auto GDForm::onMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDForm::onPressGameKeyEvent(GameKeyEvent* gameKeyEvent) -> void{
}


    auto GDForm::onDownGameKeyEvent(GameKeyEvent* gameKeyEvent) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDForm::onDownKeyEvent(GameKeyEvent* keyInteger) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDForm::onDownKey(int32_t keyInteger) -> void{
}


    auto GDForm::onUpGameKeyEvent(GameKeyEvent* gameKeyEvent) -> void{
}


    auto GDForm::onEvent(AllBinaryEventObject* eventObject) -> void{
}


    auto GDForm::append(GDGameLayer* gameLayerAsItem) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDForm::delete_(int32_t itemNum) -> void{
}


    auto GDForm::deleteAll() -> void{
}


    auto GDForm::get(int32_t itemNum) -> GDGameLayer*{



                            throw RuntimeException();
                    
}


    auto GDForm::getHeight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDForm::getWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDForm::insert(int32_t itemNum, GDGameLayer* gameLayerAsItem) -> void{
}


    auto GDForm::set(int32_t itemNum, GDGameLayer* gameLayerAsItem) -> void{
}


    auto GDForm::setItemStateListener(GDGameLayerItemStateListener* iListener) -> void{
}


    auto GDForm::size() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDForm::fireItemStateListener(GDGameLayer* gameLayerAsItem) -> void{
}


    auto GDForm::fireItemStateListener() -> void{
}


    auto GDForm::hideNotify() -> void{
}


    auto GDForm::keyPressed(int32_t keyCode) -> void{
}


    auto GDForm::keyReleased(int32_t keyCode) -> void{
}


    auto GDForm::keyRepeated(int32_t keyCode) -> void{
}


    auto GDForm::keyPressedByDevice(int32_t keyCode, int32_t deviceId) -> void{
}


    auto GDForm::keyReleasedByDevice(int32_t keyCode, int32_t deviceId) -> void{
}


    auto GDForm::showNotify() -> void{
}


    auto GDForm::traverse(int32_t keyCode, int32_t top, int32_t bottom) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDForm::getTopVisibleIndex(int32_t top) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDForm::getBottomVisibleIndex(int32_t bottom) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDForm::getHeightToItem(int32_t itemIndex) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDForm::reset() -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_CPP

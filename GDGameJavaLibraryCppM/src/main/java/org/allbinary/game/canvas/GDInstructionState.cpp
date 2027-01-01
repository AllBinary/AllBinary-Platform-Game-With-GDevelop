
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDInstructionState.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/reflect/Field.h"
            #include "java/lang/NoSuchFieldException.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/reflect/Method.h"
            #include "java/lang/NoSuchMethodException.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/NoSuchMethodException.h"
        
            #include "java/lang/ClassNotFoundException.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
            #include "java/lang/Thread.h"
        
            #include "java/lang/Runnable.h"
        
#include <java/io/ByteArrayOutputStream.h>

      
#include <java/io/InputStream.h>

      
#include <java/io/OutputStream.h>

      
#include <java/net/HttpURLConnection.h>

      
#include <java/net/URL.h>

      
#include <java/util/ArrayList.h>

      
#include <java/util/ArrayDeque.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/Iterator.h>

      
#include <java/util/HashSet.h>

      
#include <java/util/Random.h>

      
#include <java/util/WeakHashMap.h>

      
#include <java/util/concurrent/ConcurrentLinkedQueue.h>

      
#include <javax/microedition/lcdui/Canvas.h>

      
#include <org/allbinary/game/configuration/persistance/JSONPersistance.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDStrokeSurface.h>

      
#include <org/allbinary/game/layer/GDLightMap.h>

      
#include <org/allbinary/game/layer/GDRichText.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/game/layer/GDViewControl.h>

      
#include <org/allbinary/game/layout/GDUtil.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
#include <org/allbinary/game/layer/GDButtonEffect.h>

      
#include <org/allbinary/game/layer/GDBitmapText.h>

      
#include <org/allbinary/game/layout/GDNode.h>

      
#include <org/allbinary/game/layout/GDPointer.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/math/RectangleCollisionUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
#include <org/json/me/JSONObject.h>

      
#include <org/json/me/JSONTokener.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDDialogueTree.h")
#include "org/allbinary/game/canvas/GDDialogueTree.h"
#elif __has_include("GDDialogueTree.h")
#include "GDDialogueTree.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#elif __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDQuestUI.h")
#include "org/allbinary/game/canvas/GDQuestUI.h"
#elif __has_include("GDQuestUI.h")
#include "GDQuestUI.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDVoiceRecognition.h")
#include "org/allbinary/game/canvas/GDVoiceRecognition.h"
#elif __has_include("GDVoiceRecognition.h")
#include "GDVoiceRecognition.h"
#endif
//#include "org/allbinary/game/canvas/Fade.h"
//#include "org/allbinary/game/canvas/Response.h"
#if __has_include("org/allbinary/game/canvas/GDCurvePath.h")
#include "org/allbinary/game/canvas/GDCurvePath.h"
#elif __has_include("GDCurvePath.h")
#include "GDCurvePath.h"
#endif
//#include "org/allbinary/game/canvas/Swipe.h"
#if __has_include("org/allbinary/game/canvas/GDShadowClones.h")
#include "org/allbinary/game/canvas/GDShadowClones.h"
#elif __has_include("GDShadowClones.h")
#include "GDShadowClones.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPanelControls.h")
#include "org/allbinary/game/canvas/GDPanelControls.h"
#elif __has_include("GDPanelControls.h")
#include "GDPanelControls.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDEventForces.h")
#include "org/allbinary/game/canvas/GDEventForces.h"
#elif __has_include("GDEventForces.h")
#include "GDEventForces.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#elif __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#elif __has_include("GDTextInputFocus.h")
#include "GDTextInputFocus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#elif __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#endif
//#include "org/allbinary/game/canvas/Orbit.h"
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#elif __has_include("GDGlobals.h")
#include "GDGlobals.h"
#endif
//#include "org/allbinary/game/canvas/Drag.h"
//#include "org/allbinary/game/canvas/DragOrigin.h"
#if __has_include("org/allbinary/game/canvas/GDObjectSpawner.h")
#include "org/allbinary/game/canvas/GDObjectSpawner.h"
#elif __has_include("GDObjectSpawner.h")
#include "GDObjectSpawner.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#elif __has_include("GDLinkedGrid.h")
#include "GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDNoise2D.h")
#include "org/allbinary/game/canvas/GDNoise2D.h"
#elif __has_include("GDNoise2D.h")
#include "GDNoise2D.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#elif __has_include("GDFieldPath.h")
#include "GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRelativePointer.h")
#include "org/allbinary/game/canvas/GDRelativePointer.h"
#elif __has_include("GDRelativePointer.h")
#include "GDRelativePointer.h"
#endif
//#include "org/allbinary/game/canvas/OrientationSource.h"
#if __has_include("org/allbinary/game/canvas/GDSceneSave.h")
#include "org/allbinary/game/canvas/GDSceneSave.h"
#elif __has_include("GDSceneSave.h")
#include "GDSceneSave.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlock.h")
#include "org/allbinary/game/canvas/GDFlock.h"
#elif __has_include("GDFlock.h")
#include "GDFlock.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDeviceVibration.h")
#include "org/allbinary/game/canvas/GDDeviceVibration.h"
#elif __has_include("GDDeviceVibration.h")
#include "GDDeviceVibration.h"
#endif
//#include "org/allbinary/game/canvas/ObjectTimer.h"
#if __has_include("org/allbinary/game/canvas/GDPositionTweens.h")
#include "org/allbinary/game/canvas/GDPositionTweens.h"
#elif __has_include("GDPositionTweens.h")
#include "GDPositionTweens.h"
#endif
//#include "org/allbinary/game/canvas/DeferredCall.h"
#if __has_include("org/allbinary/game/canvas/GDTopDownMotion.h")
#include "org/allbinary/game/canvas/GDTopDownMotion.h"
#elif __has_include("GDTopDownMotion.h")
#include "GDTopDownMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRoomCamera.h")
#include "org/allbinary/game/canvas/GDRoomCamera.h"
#elif __has_include("GDRoomCamera.h")
#include "GDRoomCamera.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRtsSelection.h")
#include "org/allbinary/game/canvas/GDRtsSelection.h"
#elif __has_include("GDRtsSelection.h")
#include "GDRtsSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPathMotion.h")
#include "org/allbinary/game/canvas/GDPathMotion.h"
#elif __has_include("GDPathMotion.h")
#include "GDPathMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlash.h")
#include "org/allbinary/game/canvas/GDFlash.h"
#elif __has_include("GDFlash.h")
#include "GDFlash.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPlatformMotion.h")
#include "org/allbinary/game/canvas/GDPlatformMotion.h"
#elif __has_include("GDPlatformMotion.h")
#include "GDPlatformMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDHedgehogMotion.h")
#include "org/allbinary/game/canvas/GDHedgehogMotion.h"
#elif __has_include("GDHedgehogMotion.h")
#include "GDHedgehogMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#elif __has_include("GDPhysicsWorld.h")
#include "GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDJointConnector.h")
#include "org/allbinary/game/canvas/GDJointConnector.h"
#elif __has_include("GDJointConnector.h")
#include "GDJointConnector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
//#include "org/allbinary/game/canvas/LinkedPress.h"
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#elif __has_include("GDInstanceSelection.h")
#include "GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#elif __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#endif
//#include "org/allbinary/game/canvas/Attachment.h"
// Mutable state shared by the instruction nodes of one scene. 

GDInstructionState::GDInstructionState() : GDInstructionState(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDInstructionState::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDInstructionState::GDInstructionState(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDInstructionState::cameraZoom(std::string layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->cameraZooms)->getOrDefault(javaRaw(layer), 1.0));;
}


    auto GDInstructionState::setCameraZoom(std::string layer, double zoom) -> void{

                        if((JavaTemps(), zoom > 0 && Double.isFinite(zoom)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->cameraZooms)->put(javaRaw(layer), zoom));
    

                        if((JavaTemps(), javaHere(this->dungeonLayers)->contains(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->cameraLeft(javaRaw(layer)))); return this->projectView(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->cameraTop(javaRaw(layer)))); }());
    

                                    }
                                

                                    }
                                
}


    auto GDInstructionState::copyCameraAngle(std::string source, std::string destination) -> void{
(JavaTemps(), javaHere(this->cameraAngles)->put(destination, JavaTemps().keep(javaHere(this->cameraAngles)->getOrDefault(javaRaw(source), 0.0))));
    
}


    auto GDInstructionState::cameraLeft(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->cameraX)->getOrDefault(javaRaw(layer), int32_t(0)));;
}


    auto GDInstructionState::cameraTop(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->cameraY)->getOrDefault(javaRaw(layer), int32_t(0)));;
}


    auto GDInstructionState::installVoiceRecognition(GDVoiceRecognition* service) -> void{
this->voiceRecognition= service;
    
}


    auto GDInstructionState::firstMatch(int32_t event, bool active) -> bool{

                        if(active)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->heldEvents)->add(event));;

                                    }
                                
(JavaTemps(), javaHere(this->heldEvents)->remove(event));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::booleanArgument(JavaArray<Object*> values, JavaArray<int32_t> numbers, int32_t index) -> bool{

                        if((JavaTemps(), !cppDesktopNull(values) && index < values.javaLength() && values[index] != 
                                    nullptr)
                                )
                        
                                    {
                                    
    std::string value = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(values[index])));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Boolean::parseBoolean(javaRaw(value)) || JavaObjects::equals("1", javaRaw(value)) || JavaString::equalsIgnoreCase("yes", javaRaw(value)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!cppDesktopNull(numbers) && index < numbers.javaLength() && numbers[index] != 0);
}


    auto GDInstructionState::swipePoint(std::string expression) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(this->objectSwipe)->measure(expression))));
}


GDInstructionState::Swipe::Swipe() : Swipe(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDInstructionState::Swipe::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDInstructionState::Swipe::Swipe(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDInstructionState::Swipe::begin(int32_t pointer, GPoint* point, int64_t now) -> void{

                        if(!this->enabled_ || this->active)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->active= true;
    
this->pointer= pointer;
    
this->start= now;
    
(JavaTemps(), this->x= javaFresh(javaHere(point)->getX()));
    
(JavaTemps(), this->y= javaFresh(javaHere(point)->getY()));
    
this->lastX= this->x;
    
this->lastY= this->y;
    
}


    auto GDInstructionState::Swipe::move(int32_t pointer, GPoint* point, bool ended, int64_t now, int64_t frame) -> void{

                        if(!this->active || pointer != this->pointer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->lastX= javaFresh(javaHere(point)->getX()));
    
(JavaTemps(), this->lastY= javaFresh(javaHere(point)->getY()));
    

                        if(ended)
                        
                                    {
                                    this->active= false;
    
this->end= now;
    
this->endFrame= frame;
    

                                    }
                                
}


    auto GDInstructionState::Swipe::measure(std::string expression) -> double{

    int32_t dx = this->lastX -this->x;;
    

    int32_t dy = this->lastY -this->y;;
    

    double length = (JavaTemps(), Math::ceil(JavaTemps().keep(Math::hypot(dx, dy))));;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::substring(expression, JavaTemps().keep(JavaString::lastIndexOf(expression, ':') +1))), "this.gdUtil.", "")), "()", "")), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"StartPointX", "StartPointY", "EndPointX", "EndPointY", "DirectionX", "DirectionY", "DirectionNormX", "DirectionNormY", "Length", "Angle"}; return labels; }))) {
            case 0 /* StartPointX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->x;
}
case 1 /* StartPointY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->y;
}
case 2 /* EndPointX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->lastX;
}
case 3 /* EndPointY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->lastY;
}
case 4 /* DirectionX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dx;
}
case 5 /* DirectionY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dy;
}
case 6 /* DirectionNormX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(length == 0
                        ?
                                0
                                :

                            dx /javaDivisor(length));;
}
case 7 /* DirectionNormY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(length == 0
                        ?
                                0
                                :

                            dy /javaDivisor(length));;
}
case 8 /* Length */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return length;
}
case 9 /* Angle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(dy, dx))));;
}
default: {throw (JavaTemps(), IllegalArgumentException(expression));
}

        }       
        
    
}


    auto GDInstructionState::Swipe::average(bool diagonal) -> std::string{

    int32_t index = (JavaTemps(), Math::floorMod(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(this->measure("Angle") /javaDivisor((diagonal
                        ?
                                45
                                :

                            90)) +0.5))))), diagonal
                        ?
                                8
                                :

                            4));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(diagonal
                        ?
                                javaRaw((JavaArray<std::string>{"RIGHT","DOWN-RIGHT","DOWN","DOWN-LEFT","LEFT","UP-LEFT","UP","UP-RIGHT"})[index])
                                :

                            javaRaw((JavaArray<std::string>{"RIGHT","DOWN","LEFT","UP"})[index]));;
}


    auto GDInstructionState::Swipe::value(std::string function, int64_t now) -> double{

    int32_t dx = this->lastX -this->x;;
    

    int32_t dy = this->lastY -this->y;;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::substring(function, JavaTemps().keep(JavaString::lastIndexOf(function, ':') +1))), "this.gdUtil.", "")), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"StartX", "StartY", "EndX", "EndY", "DistanceX", "DistanceY", "Distance", "Angle", "Duration"}; return labels; }))) {
            case 0 /* StartX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->x;
}
case 1 /* StartY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->y;
}
case 2 /* EndX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->active
                        ?
                                0
                                :

                            javaRaw(this->lastX));;
}
case 3 /* EndY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->active
                        ?
                                0
                                :

                            javaRaw(this->lastY));;
}
case 4 /* DistanceX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(dx));;
}
case 5 /* DistanceY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(dy));;
}
case 6 /* Distance */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::sqrt(static_cast<double>(dx) *dx +static_cast<double>(dy) *dy));;
}
case 7 /* Angle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(dy, dx))));;
}
case 8 /* Duration */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(((this->active
                        ?
                                now
                                :

                            javaRaw(this->end)) -this->start) *0.001);
}
default: {throw (JavaTemps(), IllegalArgumentException(function));
}

        }       
        
    
}


    auto GDInstructionState::Swipe::direction(std::string expected) -> bool{

    int32_t dx = this->lastX -this->x;;
    

    int32_t dy = this->lastY -this->y;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(expected, JavaTemps().keep(Math::abs(dx) > Math::abs(dy)
                        ?
                                (dx < 0
                        ?
                                "Left"
                                :

                            "Right")
                                :

                            (dy < 0
                        ?
                                "Up"
                                :

                            "Down"))));;
}


    auto GDInstructionState::Swipe::javaFields() -> void{
this->endFrame=  -1;
    
this->layer= "";
    
}


    auto GDInstructionState::layerVisible(std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->layersVisible)->getOrDefault(name, true));;
}


    auto GDInstructionState::setLayerVisible(std::string name, bool visible) -> void{
(JavaTemps(), javaHere(this->layersVisible)->put(name, visible));
    
}


    auto GDInstructionState::initiallyHidden(std::string name) -> void{
(JavaTemps(), javaHere(this->layersVisible)->putIfAbsent(name, false));
    
}


    auto GDInstructionState::inside(GDGameLayer* layer, GPoint* point) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->groupCoordinate(javaRaw(layer), JavaTemps().keep(javaHere(point)->getX()), true))); return this->inside(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->groupCoordinate(javaRaw(layer), JavaTemps().keep(javaHere(point)->getY()), false))); }());;
}


    auto GDInstructionState::inside(GDGameLayer* layer, int32_t x, int32_t y) -> bool{

                        if((JavaTemps(), !this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), javaHere(layer)->hasPathOrigin()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->pathContains(x, y));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->getXP())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(layer)->hitTop())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(layer)->getX2())); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(layer)->hitBottom())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaHere(layer)->sliderCoordinate(x, y, true))); return javaHere(JavaTemps().keep(RectangleCollisionUtil::getInstance()))->isInside(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(javaHere(layer)->sliderCoordinate(x, y, false))); }());;
}


    auto GDInstructionState::enableBehavior(GDGameLayer* layer, std::string behavior, bool enabled_) -> void{

                        if(enabled_)
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(this->disabledBehaviors)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->disabledBehaviors)->get(javaRaw(layer))))->remove(behavior));
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if((JavaTemps(), !javaHere(this->disabledBehaviors)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->disabledBehaviors)->put(javaRaw(layer), JavaTemps().keep(JavaNew<HashSet<std::string>>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->disabledBehaviors)->get(javaRaw(layer))))->add(behavior));
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::initializeBombPlayer(GDGameLayer* layer, std::string behavior, double id, double capacity, double range, std::string bombKey) -> void{

    std::string prefix = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(behavior))) +JavaString::valueOf("."));;
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("Id")), id));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("InitialBombCapacity")), capacity));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("InitialBombRange")), range));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("BombCapacity")), capacity));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("BombRange")), range));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf("IsDead")), false));
    

                        if((JavaTemps(), !JavaString::isEmpty(bombKey)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), "Keys.Bomb", bombKey));
    

                                    }
                                
}


    auto GDInstructionState::enabled(GDGameLayer* layer, std::string behavior) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!javaHere(this->disabledBehaviors)->containsKey(javaRaw(layer)) || !JavaString::contains(JavaTemps().keep(javaHere(this->disabledBehaviors)->get(javaRaw(layer))), behavior));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::stack(GDGameLayer* owner) -> ArrayList<GDGameLayer*>*{

                        if((JavaTemps(), !javaHere(this->stacks)->containsKey(owner)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->stacks)->put(owner, JavaTemps().keep(JavaNew<ArrayList<GDGameLayer*>>().get())));
    

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> stack = (JavaTemps(), javaFresh(javaHere(this->stacks)->get(owner)));;
    



        
                        for (
    int32_t i = (JavaTemps(), stack->size() -1);i >= 0; i--)
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(stack->get(i)))->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), stack->remove(i));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(stack);
}


    auto GDInstructionState::configureFlip(GDGameLayer* layer, std::string front, std::string back) -> void{

                        if((JavaTemps(), !javaHere(this->flipNames)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->flipNames)->put(javaRaw(layer), JavaTemps().keep((JavaArray<std::string>
                                                {
                                                    front,back
                                                }))));
    

                                    }
                                
}


    auto GDInstructionState::flipped(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->flipNames)->containsKey(javaRaw(layer)) && JavaObjects::equals(javaTemps([&] { return javaHere(this->flipNames)->get(javaRaw(layer))[1]; }), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimationFromIndex(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animation)))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::flip(GDGameLayer* layer, bool back) -> void{

                        if((JavaTemps(), javaHere(this->flipNames)->containsKey(javaRaw(layer))))
                        
                                    {
                                    
    std::string name = (JavaTemps(), javaHere(this->flipNames)->get(javaRaw(layer))[back
                        ?
                                1
                                :

                            0]);;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimation(name)))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                

                                    }
                                
}


    auto GDInstructionState::needsSpritePoints() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->spritePoints)));;
}


    auto GDInstructionState::registerPoint(std::string name, int32_t animation, std::string point, int32_t x, int32_t y) -> void{
(JavaTemps(), this->registerPoint(name, animation, javaRaw(point), x, y, int32_t(0), int32_t(0)));
    
}


    auto GDInstructionState::registerPoint(std::string name, int32_t animation, std::string point, int32_t x, int32_t y, int32_t originX, int32_t originY) -> void{
(JavaTemps(), javaHere(this->spritePoints)->put(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(name) +JavaString::valueOf("/"))) +JavaString::valueOf(animation))) +JavaString::valueOf("/"))) +JavaString::valueOf(javaRaw(point))), JavaTemps().keep((JavaArray<int32_t>{x,y,originX,originY}))));
    
}


    auto GDInstructionState::hasOffsetOrigin(GDObject* anyType, std::string point) -> bool{

    JavaArray<int32_t> xy = (JavaTemps(), javaHere(this->spritePoints)->get(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(anyType)->name)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(anyType)->animation)))) +JavaString::valueOf("/"))) +JavaString::valueOf(javaRaw(point)))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!cppDesktopNull(xy) && (xy[2] != 0 || xy[3] != 0));
}


    auto GDInstructionState::spriteWorldPoint(GDObject* anyType, std::string point, bool horizontal) -> int32_t{

    JavaArray<int32_t> xy = (JavaTemps(), javaHere(this->spritePoints)->get(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(anyType)->name)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(anyType)->animation)))) +JavaString::valueOf("/"))) +JavaString::valueOf(javaRaw(point)))));;
    

    int32_t base = (JavaTemps(), horizontal
                        ?
                                javaHere(anyType)->X()
                                :

                            javaHere(anyType)->Y());;
    

                        if((JavaTemps(), cppDesktopNull(xy)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return base;

                                    }
                                

    double x = (JavaTemps(), (xy[0] -xy[2]) *javaHere(anyType)->scaleX);;
    

    double y = (JavaTemps(), (xy[1] -xy[3]) *javaHere(anyType)->scaleY);;
    

    double angle = (JavaTemps(), Math::toRadians(JavaTemps().keep(javaHere(anyType)->Angle())));;
    

    double offset = (JavaTemps(), horizontal
                        ?
                                x *Math::cos(angle) -y *Math::sin(angle)
                                :

                            x *Math::sin(angle) +y *Math::cos(angle));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(base +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(offset))));
}


    auto GDInstructionState::pointOffset(GDGameLayer* layer, std::string point, int32_t axis, int32_t fallback) -> int32_t{

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->spritePoints))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return fallback;

                                    }
                                

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animation)))) +JavaString::valueOf("/"))) +JavaString::valueOf(javaRaw(point)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->spritePoints)->containsKey(key)
                        ?
                                javaRaw(javaHere(this->spritePoints)->get(key)[axis])
                                :

                            fallback);;
}


    auto GDInstructionState::pointerDown(std::string name) -> bool{

    int32_t code = (JavaTemps(), JavaString::equalsIgnoreCase("Right", name)
                        ?
                                3
                                :

                            (JavaString::equalsIgnoreCase("Middle", name)
                        ?
                                2
                                :

                            1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->pointerDown() && this->pressedButton == code);
}


    auto GDInstructionState::pressNumber() -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->pressNumber_;
}


    auto GDInstructionState::touchBeganOnSide(bool left, int32_t width) -> bool{

                        for (int32_t id : javaRange([&] { return javaIterable(javaRaw(this->touchStarts)); }))
                            {

                        if((JavaTemps(), javaHere(this->pressedPoints)->containsKey(id) && (javaHere(JavaTemps().keep(javaHere(this->pressedPoints)->get(id)))->getX() < width /2) == left))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::pointerDown() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->pressedPoints)));;
}


    auto GDInstructionState::randomIndex() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->randomIndex_;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::chooseRandom(BasicArrayList* layers, int32_t visibility) -> bool{

    int32_t count = 0;;
    
this->randomIndex_= 0;
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(layers)->size()); index++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(index)))));;
    

                        if((JavaTemps(), javaHere(layer)->isDestroyed() || (visibility != 0 && (visibility > 0) != javaHere(layer)->isVisible())))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
count++;
    

                        if((JavaTemps(), Math::random() *count < 1))
                        
                                    {
                                    this->randomIndex_= index;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count > 0;
}


    auto GDInstructionState::pressedCenter(BasicArrayList* objects, bool horizontal, int32_t fallback) -> int32_t{



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(objects)->size()); index++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(objects)->get(index)))));;
    

                        if((JavaTemps(), this->pressing(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX()
                                :

                            javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY());;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return fallback;
}


    auto GDInstructionState::startingSelectors() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->selectorStart >= 0 && this->selectorStart == this->frameIndex_;
}


    auto GDInstructionState::updateSelector(GDGameLayer* layer) -> void{

                        if(this->selectorStart < 0)
                        
                                    {
                                    this->selectorStart= this->frameIndex_;
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->selector))->chosen= 0);
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(this->clickEnds)->size()); index++)
        {

    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(javaHere(this->clickEnds)->get(index)));;
    

                        if((JavaTemps(), this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->clickStarts)->get(index))) && this->inside(javaRaw(layer), javaRaw(point))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->selector))->click(JavaTemps().keep(javaHere(point)->getX() -javaHere(layer)->getXP()), JavaTemps().keep(javaHere(point)->getY() -javaHere(layer)->getYP())));
    

                                    }
                                
}

}


    auto GDInstructionState::pressingAny(BasicArrayList* objects) -> bool{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(objects)->size()); i++)
        {

                        if((JavaTemps(), this->pressing(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(objects)->get(i)))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::hasPointerInput() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->pressedPoints)) || !JavaString::isEmpty(javaRaw(this->clickEnds)));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::updateSwitch(GDGameLayer* layer, bool initial) -> void{

    bool value = (JavaTemps(), javaHere(this->switches)->getOrDefault(javaRaw(layer), initial));;
    
(JavaTemps(), javaHere(this->previousSwitches)->put(javaRaw(layer), javaRaw(value)));
    

                        if((JavaTemps(), !javaHere(this->switches)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), this->setSwitch(javaRaw(layer), javaRaw(value)));
    

                                    }
                                

                        if((JavaTemps(), this->clicked(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), this->setSwitch(javaRaw(layer), !value));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::setSwitch(GDGameLayer* layer, bool checked) -> void{
(JavaTemps(), javaHere(this->switches)->put(javaRaw(layer), checked));
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimationFromIndex(checked
                        ?
                                1
                                :

                            0)))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                
}


    auto GDInstructionState::checked(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->switches)->getOrDefault(javaRaw(layer), false));;
}


    auto GDInstructionState::justSwitched(GDGameLayer* layer, bool value) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->checked(javaRaw(layer)) == value && javaHere(this->previousSwitches)->getOrDefault(javaRaw(layer), false) != value);
}


    auto GDInstructionState::registerTouchStick(int32_t player, std::string identifier, BasicArrayList* layers) -> void{
(JavaTemps(), javaHere(this->touchSticks)->put(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(player) +JavaString::valueOf(":"))) +JavaString::valueOf(identifier)), javaRaw(layers)));
    
}


    auto GDInstructionState::touchStick(int32_t player, std::string identifier, bool angle) -> double{

    JavaFin<BasicArrayList*> layers = (JavaTemps(), javaFresh(javaHere(this->touchSticks)->get(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(player) +JavaString::valueOf(":"))) +JavaString::valueOf(identifier)))));;
    

                        if((JavaTemps(), layers == 
                                    nullptr
                                 || javaHere(layers)->size() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(layers)->size()); index++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(index)))));;
    

                        if((JavaTemps(), this->stickPosition(javaRaw(layer)) != this->idlePoint))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->joystick(javaRaw(layer), angle));;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(angle
                        ?
                                this->joystick(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(int32_t(0))))), true)
                                :

                            0);;
}


    auto GDInstructionState::stickPosition(GDGameLayer* layer) -> GPoint*{

                        for (int32_t id : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->pressedPoints)->keySet())); }))
                            {

                        if((JavaTemps(), this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->pressedPoints)->get(id))) && javaHere(this->touchPoints)->containsKey(id)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->touchPoints)->get(id));;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->idlePoint;
}


    auto GDInstructionState::joystick(GDGameLayer* layer, bool angle) -> double{

    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(this->stickPosition(javaRaw(layer))));;
    

                        if(point == this->idlePoint)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(angle
                        ?
                                javaHere(this->stickAngles)->getOrDefault(javaRaw(layer), 0.0)
                                :

                            0);;

                                    }
                                

    double x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(point)->getX())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }());;
    

    double y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(point)->getY())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }());;
    

    double radius = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::min(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)) *0.5)));;
    

                        if(x != 0 || y != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(this->stickAngles)->put(javaRaw(layer), JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(y, x))))));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(angle
                        ?
                                javaHere(this->stickAngles)->getOrDefault(javaRaw(layer), 0.0)
                                :

                            Math::min(1, JavaTemps().keep(Math::hypot(x, y) /javaDivisor(radius))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::activateJoystick(GDGameLayer* layer, GDExtensionObjectList* pad) -> void{

                        if((JavaTemps(), !javaHere(this->joystickPads)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->joystickPads)->put(javaRaw(layer), JavaTemps().keep(javaHere(pad)->create(this, JavaTemps().keep(javaHere(layer)->getXP()), JavaTemps().keep(javaHere(layer)->getYP()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName)))));
    

                                    }
                                

    JavaFin<GDGameLayer*> handle = (JavaTemps(), javaFresh(javaHere(this->joystickPads)->get(javaRaw(layer))));;
    

    double radians = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->joystick(javaRaw(layer), true))));;
    

    double distance = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->joystick(javaRaw(layer), false))); return javaOrdered1 *Math::min(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)); }() *0.5);;
    

    int32_t x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX())); return javaOrdered1_1 -javaHere(JavaTemps().keep(handle->gdObject))->width /2; }())); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(distance *Math::cos(radians))))); }());;
    

    int32_t y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY())); return javaOrdered1_1 -javaHere(JavaTemps().keep(handle->gdObject))->height /2; }())); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(distance *Math::sin(radians))))); }());;
    
(JavaTemps(), handle->setPosition(x, y, JavaTemps().keep(javaHere(layer)->getZP() +1)));
    
(JavaTemps(), handle->updateGDObject(int32_t(0)));
    
}


    auto GDInstructionState::pressingX(GDGameLayer* layer) -> int32_t{

                        for (int32_t id : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->pressedPoints)->keySet())); }))
                            {

                        if((JavaTemps(), this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->pressedPoints)->get(id))) && javaHere(this->touchPoints)->containsKey(id)))
                        
                                    {
                                    
    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(javaHere(this->touchPoints)->get(id)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->sliderCoordinate(JavaTemps().keep(javaHere(point)->getX()), JavaTemps().keep(javaHere(point)->getY()), true));;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->getXP());;
}


    auto GDInstructionState::pressedOutside(GDGameLayer* layer) -> bool{

                        for (int32_t id : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->pressedPoints)->keySet())); }))
                            {

                        if((JavaTemps(), this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->pressedPoints)->get(id))) && javaHere(this->touchPoints)->containsKey(id) && !this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->touchPoints)->get(id)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::pressing(GDGameLayer* layer) -> bool{

                        for (int32_t id : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->pressedPoints)->keySet())); }))
                            {

                        if((JavaTemps(), this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->pressedPoints)->get(id))) && this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->touchPoints)->get(id)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::overPointer(GDGameLayer* layer, int32_t x, int32_t y) -> bool{

                        for (JavaFin<GPoint*> point : javaRange([&] { return javaIterable(javaRaw(this->clickEnds)); }))
                            {

                        if((JavaTemps(), this->inside(javaRaw(layer), javaRaw(point))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}


                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->clickEnds))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hovered(javaRaw(layer), x, y));;
}


    auto GDInstructionState::hovered(GDGameLayer* layer, int32_t x, int32_t y) -> bool{

                        if((JavaTemps(), !this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        for (JavaFin<GPoint*> point : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->touchPoints)->values())); }))
                            {

                        if((JavaTemps(), this->inside(javaRaw(layer), javaRaw(point))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}


                        if((JavaTemps(), javaHere(layer)->hasPathOrigin()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->pathContains(x, y));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->getXP())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(layer)->hitTop())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(layer)->getX2())); return javaHere(JavaTemps().keep(RectangleCollisionUtil::getInstance()))->isInside(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(javaHere(layer)->hitBottom()), x, y); }());;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::clickedIndex(BasicArrayList* layers) -> int32_t{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), !javaHere(layer)->isDestroyed() && this->clicked(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return i;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDInstructionState::updateInputFocus(GDGameLayer* layer) -> void{

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->clickEnds))))
                        
                                    {
                                    
    int32_t last = (JavaTemps(), javaHere(this->clickEnds)->size() -1);;
    

    bool focused = (JavaTemps(), javaHere(layer)->isVisible() && javaHere(layer)->sceneLayerVisible && this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->clickStarts)->get(last))) && this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->clickEnds)->get(last))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(GDTextInputFocus::getInstance()))->click(javaRaw(layer), focused));
    

                        if(focused)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(GDTextInputFocus::getInstance()))->press(javaRaw(layer), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->clickEnds)->get(last)))->getX() -javaHere(layer)->getXP())));
    

                                    }
                                

                                    }
                                
}


    auto GDInstructionState::insideChoice(GDGameLayer* layer, GPoint* point, JavaArray<int32_t> bounds, int32_t start) -> bool{

    int32_t x = (JavaTemps(), (javaHere(point)->getX() -javaHere(layer)->getXP()) *bounds[0]);;
    

    int32_t y = (JavaTemps(), (javaHere(point)->getY() -javaHere(layer)->getYP()) *bounds[1]);;
    

    int32_t width = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width);;
    

    int32_t height = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(x >= bounds[start] *width && x < (bounds[start] +bounds[start +2]) *width && y >= bounds[start +1] *height && y < (bounds[start +1] +bounds[start +3]) *height);
}


    auto GDInstructionState::dialogCoordinate(GDGameLayer* layer, bool horizontal) -> int32_t{

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->clickEnds))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                

    int32_t index = (JavaTemps(), javaHere(this->clickEnds)->size() -1);;
    

    JavaFin<GPoint*> start = (JavaTemps(), javaFresh(javaHere(this->clickStarts)->get(index)));;
    

                        if((JavaTemps(), javaHere(start)->getX() < javaHere(layer)->getXP() || javaHere(start)->getX() >= javaHere(layer)->getX2() || javaHere(start)->getY() < javaHere(layer)->getYP() || javaHere(start)->getY() >= javaHere(layer)->getY2()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                

    JavaFin<GPoint*> end = (JavaTemps(), javaFresh(javaHere(this->clickEnds)->get(index)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                end->getX() -javaHere(layer)->getXP()
                                :

                            end->getY() -javaHere(layer)->getYP());;
}


    auto GDInstructionState::titleHit(GDGameLayer* layer, JavaArray<int32_t> bounds) -> int32_t{

                        if((JavaTemps(), !this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->clickEnds)->size()); i++)
        {



        
                        for (
    int32_t start = 2;(JavaTemps(), start +3 < bounds.javaLength()); start += 4)
        {

                        if((JavaTemps(), GDInstructionState::insideChoice(javaRaw(layer), JavaTemps().keep(javaHere(this->clickStarts)->get(i)), bounds, javaRaw(start)) && GDInstructionState::insideChoice(javaRaw(layer), JavaTemps().keep(javaHere(this->clickEnds)->get(i)), bounds, javaRaw(start))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return (start -2) /4;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDInstructionState::choiceClicked(GDGameLayer* layer, JavaArray<int32_t> bounds) -> bool{

                        if((JavaTemps(), !this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->clickEnds)->size()); i++)
        {



        
                        for (
    int32_t start = 2;(JavaTemps(), start +3 < bounds.javaLength()); start += 4)
        {

                        if((JavaTemps(), GDInstructionState::insideChoice(javaRaw(layer), JavaTemps().keep(javaHere(this->clickStarts)->get(i)), bounds, javaRaw(start)) && GDInstructionState::insideChoice(javaRaw(layer), JavaTemps().keep(javaHere(this->clickEnds)->get(i)), bounds, javaRaw(start))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::hasDialogueClick() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->clickEnds)));;
}


    auto GDInstructionState::clicked(GDGameLayer* layer) -> bool{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->clickEnds)->size()); i++)
        {

                        if((JavaTemps(), this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->clickStarts)->get(i))) && this->inside(javaRaw(layer), JavaTemps().keep(javaHere(this->clickEnds)->get(i)))))
                        
                                    {
                                    (JavaTemps(), this->clickedObject= javaFresh(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GDInstructionState::Orbit::Orbit() : Orbit(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDInstructionState::Orbit::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDInstructionState::Orbit::Orbit(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(Exception.constructor)
            
    auto GDInstructionState::Orbit::animate(GDInstructionState* state, GDGameLayer* center, GDExtensionObjectList* factory, double seconds) -> void{

    JavaFin<ArrayList<GDGameLayer*>*> children = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(JavaTemps().keep(javaHere(factory)->instances))->size()); index++)
        {

    JavaFin<GDGameLayer*> child = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(factory)->instances))->get(index)))));;
    

                        if((JavaTemps(), !javaHere(child)->isDestroyed() && javaHere(JavaTemps().keep(javaHere(center)->linkedGDGameLayerList))->contains(javaRaw(child))))
                        
                                    {
                                    (JavaTemps(), children->add(javaRaw(child)));
    

                                    }
                                
}


    int32_t count = (JavaTemps(), Math::max(int32_t(0), javaNumberCast<int32_t>(javaRaw(this->quantity))));;
    

    bool changed = (JavaTemps(), count != children->size());;
    

        while((JavaTemps(), children->size() > count))
        {

    JavaFin<GDGameLayer*> removed = (JavaTemps(), javaFresh(children->remove(JavaTemps().keep(children->size() -1))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(center)->linkedGDGameLayerList))->remove(javaRaw(removed)));
    
(JavaTemps(), javaHere(JavaTemps().keep(removed->linkedGDGameLayerList))->remove(center));
    
(JavaTemps(), javaHere(this->offsets)->remove(javaRaw(removed)));
    
(JavaTemps(), removed->setDestroyed(true));
    
}


        while((JavaTemps(), children->size() < count))
        {

    JavaFin<GDGameLayer*> child = (JavaTemps(), javaFresh(javaHere(factory)->create(state, JavaTemps().keep(javaHere(center)->getXP()), JavaTemps().keep(javaHere(center)->getYP()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(center)->gdObject))->gdLayerName))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(center)->linkedGDGameLayerList))->add(javaRaw(child)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(child)->linkedGDGameLayerList))->add(center));
    
(JavaTemps(), children->add(javaRaw(child)));
    
}

(JavaTemps(), this->angle= javaFresh(javaRemainder((this->angle +this->speed *seconds), 360)));
    



        
                        for (
    int32_t index = 0;index < count; index++)
        {

    JavaFin<GDGameLayer*> child = (JavaTemps(), javaFresh(children->get(index)));;
    

                        if((JavaTemps(), !javaHere(this->offsets)->containsKey(javaRaw(child)) || (changed && this->fillGap)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->offsets)->put(javaRaw(child), JavaTemps().keep(360.0 *(index +1) /javaDivisor(count))));
    

                                    }
                                

    double radians = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->angle +javaHere(this->offsets)->get(javaRaw(child)))));;
    

    int32_t x = (JavaTemps(), javaHere(center)->getXP() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(center)->gdObject))->width -javaHere(JavaTemps().keep(javaHere(child)->gdObject))->width) *0.5 +this->radiusX *Math::cos(radians))))));;
    

    int32_t y = (JavaTemps(), javaHere(center)->getYP() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(center)->gdObject))->height -javaHere(JavaTemps().keep(javaHere(child)->gdObject))->height) *0.5 +this->radiusY *Math::sin(radians))))));;
    

    int32_t z = (JavaTemps(), javaHere(center)->getZP() +this->depth);;
    

    bool reorder = (JavaTemps(), javaHere(child)->getZP() != z);;
    
(JavaTemps(), javaHere(child)->setPosition(x, y, z));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(child)->gdObject))->zOrder= z);
    
(JavaTemps(), javaHere(child)->updateGDObject(int32_t(0)));
    

                        if(reorder)
                        
                                    {
                                    (JavaTemps(), javaHere(state)->updateDepth(javaRaw(child)));
    

                                    }
                                

                        if(this->spin != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->eventForces))->rotate(javaRaw(child), this->spin *seconds));
    

                                    }
                                
}

}


    auto GDInstructionState::Orbit::javaFields() -> void{
(JavaTemps(), this->offsets= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, double>>().get()));
    
}


    auto GDInstructionState::groupCoordinate(GDGameLayer* layer, int32_t pixel, bool horizontal) -> int32_t{

    std::string name = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName);;
    

                        if((JavaTemps(), !this->groupCamera || !javaHere(this->followedViews)->containsKey(name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return pixel;

                                    }
                                

    JavaFin<GDUtil*> util = (JavaTemps(), javaFresh(GDUtil::getInstance()));;
    

    int32_t center = (JavaTemps(), (horizontal
                        ?
                                util->SceneWindowWidth()
                                :

                            util->SceneWindowHeight()) /2);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->projectedOrigin(name, horizontal) +center)); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep((pixel -center) /javaDivisor(JavaTemps().keep(this->cameraZoom(name))))))); }());
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::overNamedObjects(GDSceneGlobals* scene, GDGlobals* game, std::string name, GPoint* point) -> bool{

    JavaFin<ArrayList<GDGameLayer*>*> members = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(this->variables)->collect(scene, name, javaRaw(members)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(members))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->collect(game, name, javaRaw(members)));
    

                                    }
                                

                        for (JavaFin<GDGameLayer*> item : javaRange([&] { return javaIterable(javaRaw(members)); }))
                            {

                        if((JavaTemps(), item->isDestroyed() || !item->isVisible() || !this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(item->gdObject))->gdLayerName))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t x = (JavaTemps(), this->groupCoordinate(javaRaw(item), JavaTemps().keep(javaHere(point)->getX()), true));;
    

    int32_t y = (JavaTemps(), this->groupCoordinate(javaRaw(item), JavaTemps().keep(javaHere(point)->getY()), false));;
    

                        if((JavaTemps(), item->viewControl != GDViewControl::EMPTY))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(JavaTemps().keep(item->viewControl))->contains(JavaTemps().keep(x -item->getXP()), JavaTemps().keep(y -item->getYP()))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), x >= item->getXP() && x < item->getX2() && y >= item->getYP() && y < item->getY2()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::usesGroupCamera(std::string layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->groupCamera && javaHere(this->followedViews)->containsKey(javaRaw(layer)));
}


GDInstructionState::Drag::Drag(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::Drag::Drag(GDGameLayer* layer, std::string behavior, int32_t x, int32_t y) : Drag(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(layer), behavior, x, y));
        }
        
auto GDInstructionState::Drag::javaConstruct(GDGameLayer* layer, std::string behavior, int32_t x, int32_t y) -> void
            {
this->layer= layer;
    
this->behavior= behavior;
    
(JavaTemps(), this->offsetX= javaFresh(x -javaHere(layer)->getXP()));
    
(JavaTemps(), this->offsetY= javaFresh(y -javaHere(layer)->getYP()));
    
}


GDInstructionState::DragOrigin::DragOrigin(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::DragOrigin::DragOrigin(GDGameLayer* layer, std::string behavior) : DragOrigin(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(layer), behavior));
        }
        
auto GDInstructionState::DragOrigin::javaConstruct(GDGameLayer* layer, std::string behavior) -> void
            {
(JavaTemps(), this->anyType= javaFresh(javaHere(layer)->gdObject));
    
this->behavior= behavior;
    
(JavaTemps(), this->x= javaFresh(javaHere(layer)->getXP()));
    
(JavaTemps(), this->y= javaFresh(javaHere(layer)->getYP()));
    
}


    auto GDInstructionState::dragCancelled(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->cancelledDrags)->contains(javaRaw(layer)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::cancelDrag(GDGameLayer* layer, int64_t duration, std::string easing) -> void{

    JavaFin<DragOrigin*> origin = (JavaTemps(), javaFresh(javaHere(this->dragOrigins)->get(javaRaw(layer))));;
    

                        if((JavaTemps(), origin == 
                                    nullptr
                                 || javaHere(origin)->anyType != javaHere(layer)->gdObject || javaHere(layer)->isDestroyed() || this->dragging(javaRaw(layer), JavaTemps().keep(javaHere(origin)->behavior)) || javaHere(this->dragReturns)->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->sceneTime())); return javaHere(this->tweens)->startPosition(javaRaw(layer), javaRaw(GDInstructionState::RETURN_TWEEN), JavaTemps().keep(javaHere(origin)->x), JavaTemps().keep(javaHere(origin)->y), easing, std::move(javaOrdered1), JavaTemps().keep(Math::max(int32_t(0), duration)), false); }());
    
(JavaTemps(), this->enableBehavior(javaRaw(layer), JavaTemps().keep(javaHere(origin)->behavior), false));
    
(JavaTemps(), javaHere(this->dragReturns)->put(javaRaw(layer), javaRaw(origin)));
    
(JavaTemps(), javaHere(this->dragOrigins)->remove(javaRaw(layer)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::finishDragReturns() -> void{

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->dragReturns))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Iterator<GDGameLayer*>*> layers = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->dragReturns)->keySet()))->iterator()));;
    

        while((JavaTemps(), javaHere(layers)->hasNext()))
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(layers)->next()));;
    

    JavaFin<DragOrigin*> origin = (JavaTemps(), javaFresh(javaHere(this->dragReturns)->get(javaRaw(layer))));;
    

                        if((JavaTemps(), javaHere(layer)->isDestroyed() || javaHere(layer)->gdObject != javaHere(origin)->anyType))
                        
                                    {
                                    (JavaTemps(), javaHere(layers)->remove());
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->tweens)->finished(javaRaw(layer), javaRaw(GDInstructionState::RETURN_TWEEN))))
                        
                                    {
                                    (JavaTemps(), this->enableBehavior(javaRaw(layer), JavaTemps().keep(javaHere(origin)->behavior), true));
    
(JavaTemps(), javaHere(this->cancelledDrags)->add(javaRaw(layer)));
    
(JavaTemps(), javaHere(layers)->remove());
    

                                    }
                                
}

}


    auto GDInstructionState::dragging(GDGameLayer* layer, std::string behavior) -> bool{

                        for (JavaFin<Drag*> drag : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->drags)->values())); }))
                            {

                        if((JavaTemps(), drag->layer == layer && JavaObjects::equals(behavior, JavaTemps().keep(drag->behavior))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::dropped(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->dropped_)->contains(javaRaw(layer)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::beginDrag(int32_t id, BasicArrayList* candidates, std::string behavior, double originX, double originY) -> void{

                        if((JavaTemps(), !javaHere(this->pressedPoints)->containsKey(id)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(javaHere(this->pressedPoints)->get(id)));;
    

    int32_t selected = (JavaTemps(), this->pickAt(javaRaw(candidates), JavaTemps().keep(javaHere(point)->getX() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(originX)))), JavaTemps().keep(javaHere(point)->getY() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(originY))))));;
    

                        if(selected < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(candidates)->get(selected)))));;
    

                        if((JavaTemps(), !this->enabled(javaRaw(layer), behavior) || !javaHere(layer)->isVisible()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(this->drags)->containsKey(id) && javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->drags)->get(id)))->layer))->getZP() > javaHere(layer)->getZP()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        for (JavaFin<Drag*> active : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->drags)->values())); }))
                            {

                        if((JavaTemps(), javaHere(active)->layer == layer))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
}

(JavaTemps(), javaHere(this->dragOrigins)->put(javaRaw(layer), JavaTemps().keep(JavaNew<DragOrigin>(javaRaw(layer), behavior).get())));
    
(JavaTemps(), javaHere(this->drags)->put(id, JavaTemps().keep(JavaNew<Drag>{javaOrdered(javaRaw(layer)),javaOrdered( behavior), JavaTemps().keep(this->groupCoordinate(javaRaw(layer), JavaTemps().keep(javaHere(point)->getX()), true)), JavaTemps().keep(this->groupCoordinate(javaRaw(layer), JavaTemps().keep(javaHere(point)->getY()), false))}.get())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::startTouch(int32_t id, GPoint* point) -> void{
(JavaTemps(), javaHere(this->relativePointer)->pressed(id, javaRaw(point)));
    
(JavaTemps(), javaHere(this->drags)->remove(id));
    
(JavaTemps(), this->pressedButton= javaFresh(javaHere(JavaTemps().keep(GDPointer::getInstance()))->latestButton()));
    

                        if(this->pressedButton == 1)
                        
                                    {
                                    (JavaTemps(), this->controlInput(id, javaRaw(point), true, false));
    

                                    }
                                
this->pressNumber_++;
    
this->touchStarted= true;
    

                        if(this->pressedButton == 1)
                        
                                    {
                                    (JavaTemps(), javaHere(this->swipe)->begin(id, javaRaw(point), javaRaw(this->sceneMillis)));
    
(JavaTemps(), javaHere(this->objectSwipe)->begin(id, javaRaw(point), javaRaw(this->sceneMillis)));
    

                                    }
                                
(JavaTemps(), javaHere(this->touchStarts)->add(id));
    
(JavaTemps(), javaHere(this->pressedPoints)->put(id, javaRaw(point)));
    
(JavaTemps(), javaHere(this->touchPoints)->put(id, javaRaw(point)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::moveTouch(int32_t id, GPoint* point, bool ended) -> void{
(JavaTemps(), this->controlInput(id, javaRaw(point), false, ended));
    
(JavaTemps(), javaHere(this->swipe)->move(id, javaRaw(point), ended, javaRaw(this->sceneMillis), javaRaw(this->frameIndex_)));
    
(JavaTemps(), javaHere(this->objectSwipe)->move(id, javaRaw(point), ended, javaRaw(this->sceneMillis), javaRaw(this->frameIndex_)));
    

                        if((JavaTemps(), javaHere(this->drags)->containsKey(id)))
                        
                                    {
                                    
    JavaFin<Drag*> drag = (JavaTemps(), javaFresh(javaHere(this->drags)->get(id)));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(drag->layer))->isDestroyed() && this->enabled(JavaTemps().keep(drag->layer), JavaTemps().keep(drag->behavior))))
                        
                                    {
                                    
    JavaFin<GPoint*> previous = (JavaTemps(), javaFresh(javaHere(this->touchPoints)->getOrDefault(id, javaRaw(point))));;
    

                        if((JavaTemps(), !ended || javaHere(previous)->getX() != javaHere(point)->getX() || javaHere(previous)->getY() != javaHere(point)->getY()))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->groupCoordinate(JavaTemps().keep(drag->layer), JavaTemps().keep(javaHere(point)->getX()), true) -drag->offsetX)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->groupCoordinate(JavaTemps().keep(drag->layer), JavaTemps().keep(javaHere(point)->getY()), false) -drag->offsetY)); return javaHere(JavaTemps().keep(drag->layer))->setPosition(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(JavaTemps().keep(drag->layer))->getZP())); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(drag->layer))->updateGDObject(int32_t(0)));
    

                                    }
                                

                        if(ended)
                        
                                    {
                                    (JavaTemps(), javaHere(this->dropped_)->add(JavaTemps().keep(drag->layer)));
    

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->drags)->remove(id));
    

                        }
                            

                        if(ended)
                        
                                    {
                                    (JavaTemps(), javaHere(this->drags)->remove(id));
    

                                    }
                                

                                    }
                                
(JavaTemps(), javaHere(this->relativePointer)->moved(id, javaRaw(point), ended));
    

                        if(ended)
                        
                                    {
                                    (JavaTemps(), javaHere(this->touchEnds)->add(id));
    

                        if((JavaTemps(), javaHere(this->pressedPoints)->containsKey(id)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->clickStarts)->add(JavaTemps().keep(javaHere(this->pressedPoints)->remove(id))));
    
(JavaTemps(), javaHere(this->clickEnds)->add(javaRaw(point)));
    

                                    }
                                
(JavaTemps(), javaHere(this->touchPoints)->remove(id));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->touchPoints)->containsKey(id)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->touchPoints)->put(id, javaRaw(point)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::updateButton(GDGameLayer* layer, std::string type, std::string asset, std::string idle, std::string focused, std::string pressed, std::string easeIn, std::string easeOut, int64_t fadeIn, int64_t fadeOut, int32_t thickness, std::string outline, int32_t x, int32_t y) -> void{

                        if((JavaTemps(), !javaHere(layer)->sceneLayerVisible || javaHere(layer)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(layer)->bitmapText != GDBitmapText::EMPTY && javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->width() > 0 && javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->height() > 0 && (javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width != javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->width() || javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height != javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->height() || javaHere(layer)->getWidth() != javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->width() || javaHere(layer)->getHeight() != javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->height())))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->setTextGeometry(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->width()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->height())));
    

                                    }
                                

    bool down = (JavaTemps(), this->pressing(javaRaw(layer)));;
    

    bool over = (JavaTemps(), !this->pressedOutside(javaRaw(layer)) && this->hovered(javaRaw(layer), x, y));;
    

    bool active = down || over;;
    

                        if((JavaTemps(), javaHere(layer)->bitmapText != GDBitmapText::EMPTY))
                        
                                    {
                                    
    std::string effect = down
                        ?
                                pressed
                                :

                            (over
                        ?
                                focused
                                :

                            idle);;
    

                        if((JavaTemps(), JavaString::endsWith(javaRaw(type), "ButtonObjectEffects")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->buttonOutline(JavaTemps().keep(JavaString::isEmpty(effect)
                        ?
                                0
                                :

                            thickness), outline));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::endsWith(javaRaw(type), "ButtonColorTintTween") && !JavaString::isEmpty(effect)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->setTint(JavaTemps().keep(GDRichText::rgb(effect))));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(layer)->buttonEffect == GDButtonEffect::EMPTY))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->buttonEffect= javaFresh(JavaNew<GDButtonEffect>(javaRaw(type), asset, thickness, outline).get()));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->buttonEffect))->update(javaRaw(layer), down
                        ?
                                "Pressed"
                                :

                            (over
                        ?
                                "Focused"
                                :

                            "Idle"), down
                        ?
                                pressed
                                :

                            (over
                        ?
                                focused
                                :

                            idle), JavaTemps().keep(this->sceneTime()), active
                        ?
                                easeIn
                                :

                            easeOut, active
                        ?
                                fadeIn
                                :

                            fadeOut));
    
}


    auto GDInstructionState::spawner(GDGameLayer* layer) -> GDObjectSpawner*{

                        if((JavaTemps(), !javaHere(this->spawners)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->spawners)->put(javaRaw(layer), JavaTemps().keep(JavaNew<GDObjectSpawner>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->spawners)->get(javaRaw(layer)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::stepLinkedPaths(BasicArrayList* layers, std::string behavior, int64_t elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> actor = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), actor->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->linkMotion)->remove(javaRaw(actor)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->linkMotion)->containsKey(javaRaw(actor)) && this->enabled(javaRaw(actor), behavior)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->linkMotion)->get(javaRaw(actor))))->step(javaRaw(actor), JavaTemps().keep(this->layerDelta(JavaTemps().keep(javaHere(JavaTemps().keep(actor->gdObject))->gdLayerName), elapsed)), acceleration, maximum, rotate, rotationSpeed, offset));
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::stepTurrets(BasicArrayList* layers, std::string name, int64_t elapsed) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), !javaHere(layer)->isDestroyed() && this->enabled(javaRaw(layer), name)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(name)))->step(javaRaw(layer), JavaTemps().keep(this->layerDelta(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName), elapsed))));
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::updateAbilities(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->abilities))->begin(JavaTemps().keep(this->sceneTime())));
    

                        if((JavaTemps(), javaHere(layer)->isDestroyed() || !javaHere(layer)->sceneLayerVisible || !javaHere(layer)->isVisible()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->abilities))->keys()))
                        
                                    {
                                    


        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(JavaTemps().keep(javaHere(layer)->abilities))->count()); index++)
        {

    std::string key = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->abilities))->key(index));;
    

                        if((JavaTemps(), !JavaString::isEmpty(key)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->held(key))); return javaHere(JavaTemps().keep(javaHere(layer)->abilities))->input(index, std::move(javaOrdered1), JavaTemps().keep(this->justPressed(key))); }());
    

                                    }
                                
}


                                    }
                                



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(this->clickStarts)->size()); index++)
        {

    JavaFin<GPoint*> down = (JavaTemps(), javaFresh(javaHere(this->clickStarts)->get(index)));;
    

    JavaFin<GPoint*> up = (JavaTemps(), javaFresh(javaHere(this->clickEnds)->get(index)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->abilities))->click(JavaTemps().keep(javaHere(down)->getX() -javaHere(layer)->getXP()), JavaTemps().keep(javaHere(down)->getY() -javaHere(layer)->getYP()), JavaTemps().keep(javaHere(up)->getX() -javaHere(layer)->getXP()), JavaTemps().keep(javaHere(up)->getY() -javaHere(layer)->getYP())));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::updateScroll(GDGameLayer* layer) -> void{

                        if((JavaTemps(), !javaHere(layer)->sceneLayerVisible || javaHere(layer)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->scrollView))->end());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t x = (JavaTemps(), javaHere(layer)->getXP());;
    

    int32_t y = (JavaTemps(), javaHere(layer)->getYP());;
    

                        for (int32_t id : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->pressedPoints)->keySet())); }))
                            {

    JavaFin<GPoint*> start = (JavaTemps(), javaFresh(javaHere(this->pressedPoints)->get(id)));;
    

                        if((JavaTemps(), javaHere(this->touchPoints)->containsKey(id)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->scrollView))->drag(id, JavaTemps().keep(javaHere(start)->getX() -x), JavaTemps().keep(javaHere(start)->getY() -y), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->touchPoints)->get(id)))->getY() -y), false));
    

                                    }
                                
}




        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->clickStarts)->size()); i++)
        {

    JavaFin<GPoint*> start = (JavaTemps(), javaFresh(javaHere(this->clickStarts)->get(i)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->scrollView))->drag(int32_t(0), JavaTemps().keep(javaHere(start)->getX() -x), JavaTemps().keep(javaHere(start)->getY() -y), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->clickEnds)->get(i)))->getY() -y), true));
    
}


                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->pressedPoints))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->scrollView))->end());
    

                                    }
                                
}


    auto GDInstructionState::pinching() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->touchPoints)->size() == 2);
}


    auto GDInstructionState::pinchCenter(bool horizontal, std::string layer) -> double{

                        if((JavaTemps(), !this->pinching()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double sum = 0;;
    

                        for (JavaFin<GPoint*> point : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->touchPoints)->values())); }))
                            {
(JavaTemps(), sum += horizontal
                        ?
                                javaHere(point)->getX()
                                :

                            javaHere(point)->getY());
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(sum /2 +(horizontal
                        ?
                                this->cameraLeft(javaRaw(layer))
                                :

                            this->cameraTop(javaRaw(layer))));
}


    auto GDInstructionState::startedTouches() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->touchStarts)->size());;
}


    auto GDInstructionState::hasPointer(int32_t id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->touchPoints)->containsKey(id));;
}


    auto GDInstructionState::startedId(int32_t index) -> int32_t{

                        if((JavaTemps(), index < 0 || index >= javaHere(this->touchStarts)->size()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->touchStarts)->get(index));;
}


    auto GDInstructionState::hasTouchEnded() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->touchEnds)));;
}


    auto GDInstructionState::ended(int32_t id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->touchEnds)->contains(id));;
}


    auto GDInstructionState::touchCoordinate(int32_t id, bool horizontal) -> int32_t{

                        if((JavaTemps(), !javaHere(this->touchPoints)->containsKey(id)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(javaHere(this->touchPoints)->get(id)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                javaHere(point)->getX()
                                :

                            javaHere(point)->getY());;
}


    auto GDInstructionState::draggingControl(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->controlPointers)->containsValue(javaRaw(layer)));;
}


    auto GDInstructionState::hasViewControl(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->viewControls)->contains(javaRaw(layer)));;
}


    auto GDInstructionState::addViewControl(GDGameLayer* layer) -> void{

                        if((JavaTemps(), !javaHere(this->viewControls)->contains(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->viewControls)->add(javaRaw(layer)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::controlInput(int32_t id, GPoint* point, bool press, bool ended) -> void{

                        if(press)
                        
                                    {
                                    (JavaTemps(), javaHere(this->controlPointers)->remove(id));
    

                        for (JavaVar<GDGameLayer*> control : javaRange([&] { return javaIterable(javaRaw(this->viewControls)); }))
                            {

                        if((JavaTemps(), control->isVisible() && !control->isDestroyed() && this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(control->gdObject))->gdLayerName)) && javaHere(JavaTemps().keep(control->viewControl))->contains(JavaTemps().keep(javaHere(point)->getX() -control->getXP()), JavaTemps().keep(javaHere(point)->getY() -control->getYP()))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->controlPointers)->put(id, javaRaw(control)));
    
break;

                    

                                    }
                                
}


                                    }
                                

                        if((JavaTemps(), javaHere(this->controlPointers)->containsKey(id)))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> control = (JavaTemps(), javaFresh(javaHere(this->controlPointers)->get(id)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(control->viewControl))->input(JavaTemps().keep(javaHere(point)->getX() -control->getXP()), press));
    
(JavaTemps(), javaHere(this->sliderValues)->put(javaRaw(control), JavaTemps().keep(javaHere(JavaTemps().keep(control->viewControl))->value())));
    

                        if(ended)
                        
                                    {
                                    (JavaTemps(), javaHere(this->controlPointers)->remove(id));
    

                                    }
                                

                                    }
                                
}


    auto GDInstructionState::addStrokeSurface(GDGameLayer* layer, int32_t width, int32_t height, int32_t background, int32_t color) -> void{

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(layer)->strokeSurface= javaFresh(JavaNew<GDStrokeSurface>(width, height).get()));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->strokeSurface))->setColor(color));
    
this->strokeBackground= (-16777216 /*0xff000000*/) | background;
    

                        if((JavaTemps(), !javaHere(this->strokeLayers)->contains(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->strokeLayers)->add(javaRaw(layer)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::renderStroke(GDGameLayer* source, GDGameLayer* target) -> bool{

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->strokeSurface))->width() == 0 || source == target))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDStrokeSurface*> copy = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(source)->strokeSurface))->snapshot()));;
    
(JavaTemps(), javaHere(target)->strokeSurface= copy);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(target)->gdObject))->setX(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(source)->getXP())); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(source)->strokeSurface))->left(); }())));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(target)->gdObject))->setY(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(source)->getYP())); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(source)->strokeSurface))->top(); }())));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(target)->gdObject))->updateSize(JavaTemps().keep(copy->width()), JavaTemps().keep(copy->height())));
    
(JavaTemps(), javaHere(target)->updateSize());
    
(JavaTemps(), javaHere(target)->updatePosition());
    
(JavaTemps(), javaHere(this->strokeLayers)->remove(javaRaw(target)));
    
(JavaTemps(), javaHere(this->strokeLayers)->add(javaRaw(target)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstructionState::forgetStroke(GDGameLayer* layer) -> void{

                        if((JavaTemps(), javaHere(layer)->strokeSurface != GDStrokeSurface::EMPTY))
                        
                                    {
                                    (JavaTemps(), javaHere(this->strokeLayers)->remove(javaRaw(layer)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::strokePixel(int32_t x, int32_t y) -> int32_t{

    int32_t color = this->strokeBackground;;
    

    int32_t depth = Integer.MIN_VALUE;;
    



        
                        for (
    int32_t i = (JavaTemps(), javaHere(this->strokeLayers)->size() -1);i >= 0; i--)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(this->strokeLayers)->get(i)));;
    

                        if((JavaTemps(), javaHere(layer)->isDestroyed() || javaHere(layer)->strokeSurface == GDStrokeSurface::EMPTY))
                        
                                    {
                                    (JavaTemps(), javaHere(this->strokeLayers)->remove(i));
    


                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !javaHere(layer)->isVisible() || !this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName)) || javaHere(layer)->getZP() <= depth))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t sample = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->strokeSurface))->pixel(JavaTemps().keep(x -javaHere(layer)->getXP()), JavaTemps().keep(y -javaHere(layer)->getYP())));;
    

                        if((JavaTemps(), (sample>> JavaUnsignedShift() >>24) != 0))
                        
                                    {
                                    color= sample;
    
(JavaTemps(), depth= javaHere(layer)->getZP());
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return color;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::channel(std::string function, int32_t x, int32_t y) -> int32_t{

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->strokeLayers))))
                        
                                    {
                                    
    int32_t component = (JavaTemps(), JavaString::endsWith(function, "Alpha")
                        ?
                                24
                                :

                            (JavaString::endsWith(function, "Red")
                        ?
                                16
                                :

                            (JavaString::endsWith(function, "Green")
                        ?
                                8
                                :

                            0)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((this->strokePixel(x, y)>> JavaUnsignedShift() >>component)&255);

                                    }
                                

                        if(this->displayImageUnavailable)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(!this->sampled || this->sampledX != x || this->sampledY != y)
                        
                                    {
                                    
    JavaVar<Object*> frame;;
    

        try {
            
    JavaFin<Object*> device = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(Class::forName("org.microemu.device.DeviceFactory")))->getMethod("getDevice")))->invoke(
                            nullptr)))));;
    

    JavaFin<Object*> display = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(device->getClass()))->getMethod("getDeviceDisplay")))->invoke(javaRaw(device))))));;
    
(JavaTemps(), frame= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(display->getClass()))->getMethod("getDisplayImage")))->invoke(javaRaw(display))))));
    

                //: 
} catch(ClassNotFoundException& unavailable_javaThrown)
            { const auto unavailable_javaHeld = javaCaught(unavailable_javaThrown); ClassNotFoundException& unavailable = *unavailable_javaHeld.get(); (void) unavailable;
this->displayImageUnavailable= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}

                //: 
 catch(NoSuchMethodException& unavailable_javaThrown)
            { const auto unavailable_javaHeld = javaCaught(unavailable_javaThrown); NoSuchMethodException& unavailable = *unavailable_javaHeld.get(); (void) unavailable;
this->displayImageUnavailable= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    JavaFin<Object*> image = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(frame)->getClass()))->getField("image")))->get(javaRaw(frame))))));;
    

    JavaFin<Object*> data = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(image->getClass()))->getMethod("getImageData")))->invoke(javaRaw(image))))));;
    

    JavaFin<Class*> type = (JavaTemps(), javaFresh(data->getClass()));;
    

                        if((JavaTemps(), x < 0 || y < 0 || x >= javaHere(JavaTemps().keep(javaHere(type)->getField("width")))->getInt(javaRaw(data)) || y >= javaHere(JavaTemps().keep(javaHere(type)->getField("height")))->getInt(javaRaw(data))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    int32_t pixel = (JavaTemps(), JavaBoxes::unboxed<int32_t>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(type)->getMethod("getPixel", javaRaw(Integer.TYPE), javaRaw(Integer.TYPE))))->invoke(javaRaw(data), x, y))));;
    

    JavaFin<Object*> palette = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(type)->getField("palette")))->get(javaRaw(data))))));;
    

    JavaFin<Object*> rgb = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(palette->getClass()))->getMethod("getRGB", javaRaw(Integer.TYPE))))->invoke(javaRaw(palette), pixel)))));;
    

    int32_t alpha = (JavaTemps(), JavaBoxes::unboxed<int32_t>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(type)->getMethod("getAlpha", javaRaw(Integer.TYPE), javaRaw(Integer.TYPE))))->invoke(javaRaw(data), x, y))));;
    
(JavaTemps(), this->sampledColor= javaFresh((alpha<<24) | (javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(rgb->getClass()))->getField("red")))->getInt(javaRaw(rgb))<<16) | (javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(rgb->getClass()))->getField("green")))->getInt(javaRaw(rgb))<<8) | javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(rgb->getClass()))->getField("blue")))->getInt(javaRaw(rgb))));
    
this->sampledX= x;
    
this->sampledY= y;
    
this->sampled= true;
    

                                    }
                                

    int32_t shift = (JavaTemps(), JavaString::endsWith(function, "Alpha")
                        ?
                                24
                                :

                            (JavaString::endsWith(function, "Red")
                        ?
                                16
                                :

                            (JavaString::endsWith(function, "Green")
                        ?
                                8
                                :

                            0)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((this->sampledColor>> JavaUnsignedShift() >>shift)&255);
}


    auto GDInstructionState::addFieldPath(GDGameLayer* layer, double width, double height, double minimumLength) -> void{
(JavaTemps(), javaHere(this->fieldPaths)->put(javaRaw(layer), JavaTemps().keep(JavaNew<GDFieldPath>(width, height, minimumLength).get())));
    
}


    auto GDInstructionState::noise2d(std::string generator, double x, double y) -> double{

    double frequency = (JavaTemps(), javaHere(this->noiseFrequencies)->getOrDefault(generator, 1.0));;
    

    double persistence = (JavaTemps(), javaHere(this->noisePersistence)->getOrDefault(generator, 0.5));;
    

    double lacunarity = (JavaTemps(), javaHere(this->noiseLacunarity)->getOrDefault(generator, 2.0));;
    

    int32_t octaves = (JavaTemps(), javaHere(this->noiseOctaves)->getOrDefault(generator, 1));;
    

    double amplitude = 1;;
    

    double weights = 0;;
    

    double total = 0;;
    



        
                        for (
    int32_t i = 0;i < octaves; i++)
        {
(JavaTemps(), total += amplitude *javaHere(this->noise)->value(x *frequency, y *frequency));
    
(JavaTemps(), weights += Math::abs(amplitude));
    
amplitude *= persistence;
    
frequency *= lacunarity;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(weights == 0
                        ?
                                0
                                :

                            total /javaDivisor(weights));;
}


    auto GDInstructionState::setViewRay(double x, double y, double z, double dx, double dy, double dz) -> void{

    double length = (JavaTemps(), Math::sqrt(dx *dx +dy *dy +dz *dz));;
    

                        if((JavaTemps(), !(length > 0) || !Double.isFinite(length)))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Invalid view direction"));

                                    }
                                
this->rayX= x;
    
this->rayY= y;
    
this->rayZ= z;
    
(JavaTemps(), this->rayDX= javaFresh(dx /javaDivisor(length)));
    
(JavaTemps(), this->rayDY= javaFresh(dy /javaDivisor(length)));
    
(JavaTemps(), this->rayDZ= javaFresh(dz /javaDivisor(length)));
    
this->hasViewRay= true;
    
}


GDInstructionState::OrientationSource::OrientationSource() : OrientationSource(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDInstructionState::OrientationSource::javaConstruct() -> void {
        }
        
GDInstructionState::OrientationSource::OrientationSource(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDInstructionState::OrientationSource::update(GDInstructionState* state, bool listening) -> void{
}

auto GDInstructionState::orientationSource_owner() -> JavaVar<OrientationSource*>& { static JavaOnce<JavaVar<OrientationSource*>> value; return value.get([](JavaVar<OrientationSource*>& made) { made = (JavaTemps(), javaFresh(JavaNew<OrientationSource>().get())); }); }
decltype(GDInstructionState::orientationSource) GDInstructionState::orientationSource = std::move(GDInstructionState::orientationSource_owner());

    auto GDInstructionState::listenForOrientation(bool enabled_) -> void{
this->orientationListening= enabled_;
    

                        if(!enabled_)
                        
                                    {
                                    this->orientationAvailable= false;
    
this->orientationFromDevice= false;
    
this->alpha= 0;
    
this->beta= 0;
    
this->gamma= 0;
    

                                    }
                                
}


    auto GDInstructionState::orientationActive() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->orientationListening && this->orientationAvailable;
}


    auto GDInstructionState::orientationSample(double heading, double pitch, double roll) -> void{

                        if((JavaTemps(), !this->orientationListening || !Double.isFinite(heading) || !Double.isFinite(pitch) || !Double.isFinite(roll)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->orientationFromDevice= true;
    
(JavaTemps(), this->alpha= javaFresh(javaRemainder(JavaTemps().keep(((javaRemainder(heading, 360)) +360)), 360)));
    
this->beta= pitch;
    
this->gamma= roll;
    
this->orientationAvailable= true;
    
}


    auto GDInstructionState::keyboardOrientation(int64_t elapsed) -> void{

                        if(!this->orientationListening || this->orientationFromDevice)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t spin = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((this->held("E")
                        ?
                                1
                                :

                            0))); return javaOrdered1 -(this->held("Q")
                        ?
                                1
                                :

                            0); }());;
    

    int32_t roll = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((this->held("Right")
                        ?
                                1
                                :

                            0))); return javaOrdered1 -(this->held("Left")
                        ?
                                1
                                :

                            0); }());;
    

    int32_t pitch = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((this->held("Down")
                        ?
                                1
                                :

                            0))); return javaOrdered1 -(this->held("Up")
                        ?
                                1
                                :

                            0); }());;
    

                        if(spin != 0 || roll != 0 || pitch != 0)
                        
                                    {
                                    this->orientationAvailable= true;
    

                                    }
                                
(JavaTemps(), this->alpha= javaFresh(javaRemainder(JavaTemps().keep((this->alpha +360 +spin *Math::min(javaNumberCast<int64_t>(100), elapsed) *0.12)), 360)));
    
this->beta= 20 *pitch;
    
this->gamma= 20 *roll;
    
}


    auto GDInstructionState::orientationAlpha() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->alpha;
}


    auto GDInstructionState::orientationBeta() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->beta;
}


    auto GDInstructionState::orientationGamma() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gamma;
}


GDInstructionState::ObjectTimer::ObjectTimer(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::ObjectTimer::ObjectTimer(int64_t now) : ObjectTimer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(now));
        }
        
auto GDInstructionState::ObjectTimer::javaConstruct(int64_t now) -> void
            {
        (JavaTemps(), this->javaFields());
this->start= now;
    
}


    auto GDInstructionState::ObjectTimer::elapsed(int64_t now) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((this->pausedAt < 0
                        ?
                                now
                                :

                            javaRaw(this->pausedAt)) -this->start);
}


    auto GDInstructionState::ObjectTimer::javaFields() -> void{
this->pausedAt=  -1;
    
}


    auto GDInstructionState::objectTimer(GDGameLayer* layer, std::string name) -> ObjectTimer*{

                        if((JavaTemps(), !javaHere(this->objectTimers)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->objectTimers)->put(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaNew<HashMap<std::string, ObjectTimer*>>().get())));
    

                                    }
                                

    JavaFin<HashMap<std::string, ObjectTimer*>*> clocks = (JavaTemps(), javaFresh(javaHere(this->objectTimers)->get(JavaTemps().keep(javaHere(layer)->gdObject))));;
    

                        if((JavaTemps(), !clocks->containsKey(name)))
                        
                                    {
                                    (JavaTemps(), clocks->put(name, JavaTemps().keep(JavaNew<ObjectTimer>(javaRaw(this->sceneMillis)).get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(clocks->get(name));;
}


    auto GDInstructionState::resetObjectTimer(GDGameLayer* layer, std::string name) -> void{

    JavaFin<ObjectTimer*> clock = (JavaTemps(), javaFresh(this->objectTimer(javaRaw(layer), name)));;
    
(JavaTemps(), clock->start= this->sceneMillis);
    

                        if((JavaTemps(), clock->pausedAt >= 0))
                        
                                    {
                                    (JavaTemps(), clock->pausedAt= javaFresh(clock->start));
    

                                    }
                                
}


    auto GDInstructionState::pauseObjectTimer(GDGameLayer* layer, std::string name, bool paused) -> void{

    JavaFin<ObjectTimer*> clock = (JavaTemps(), javaFresh(this->objectTimer(javaRaw(layer), name)));;
    

                        if((JavaTemps(), paused && clock->pausedAt < 0))
                        
                                    {
                                    (JavaTemps(), clock->pausedAt= this->sceneMillis);
    

                                    }
                                
                             else 
                        if((JavaTemps(), !paused && clock->pausedAt >= 0))
                        
                                    {
                                    (JavaTemps(), clock->start += javaAdded(JavaTemps().keep(this->sceneMillis -clock->pausedAt)));
    
(JavaTemps(), clock->pausedAt=  -1);
    

                                    }
                                
}


    auto GDInstructionState::hasObjectTimer(GDGameLayer* layer, std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->objectTimers)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject)) && javaHere(JavaTemps().keep(javaHere(this->objectTimers)->get(JavaTemps().keep(javaHere(layer)->gdObject))))->containsKey(name));
}


    auto GDInstructionState::objectTimerPaused(GDGameLayer* layer, std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hasObjectTimer(javaRaw(layer), name) && javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->objectTimers)->get(JavaTemps().keep(javaHere(layer)->gdObject))))->get(name)))->pausedAt >= 0);
}


    auto GDInstructionState::objectTimerReached(GDGameLayer* layer, std::string name, double seconds) -> bool{

                        if((JavaTemps(), !this->hasObjectTimer(javaRaw(layer), name)))
                        
                                    {
                                    (JavaTemps(), this->resetObjectTimer(javaRaw(layer), name));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objectSeconds(javaRaw(layer), name) >= seconds);
}


    auto GDInstructionState::readObjectTimer(GDGameLayer* layer, std::string name) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hasObjectTimer(javaRaw(layer), name)
                        ?
                                this->objectSeconds(javaRaw(layer), name)
                                :

                            0);;
}


    auto GDInstructionState::removeObjectTimer(GDGameLayer* layer, std::string name) -> void{

                        if((JavaTemps(), javaHere(this->objectTimers)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->objectTimers)->get(JavaTemps().keep(javaHere(layer)->gdObject))))->remove(name));
    

                                    }
                                
}


    auto GDInstructionState::objectSeconds(GDGameLayer* layer, std::string name) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->objectTimer(javaRaw(layer), name)))->elapsed(javaRaw(this->sceneMillis)) *0.001);
}


    auto GDInstructionState::sceneTime() -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->sceneMillis;
}


    auto GDInstructionState::cursorMoving(int32_t x, int32_t y) -> bool{

                        if(this->cursorSampleFrame != this->frameIndex_)
                        
                                    {
                                    this->cursorSampleFrame= this->frameIndex_;
    
this->movedCursor= this->cursorX != x || this->cursorY != y;
    
this->cursorX= x;
    
this->cursorY= y;
    

                        if(this->movedCursor)
                        
                                    {
                                    this->lastCursorMotion= this->sceneMillis;
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->movedCursor;
}


    auto GDInstructionState::cursorStill(int32_t x, int32_t y, double seconds) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!this->cursorMoving(x, y) && this->sceneMillis -this->lastCursorMotion >= seconds *1000);
}


GDInstructionState::DeferredCall::DeferredCall(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::DeferredCall::DeferredCall(int64_t due, Runnable* action) : DeferredCall(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(due, javaRaw(action)));
        }
        
auto GDInstructionState::DeferredCall::javaConstruct(int64_t due, Runnable* action) -> void
            {
this->due= due;
    
this->action= action;
    
}

//@Synchronized

    auto GDInstructionState::afterSeconds(double seconds, Runnable* action) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
(JavaTemps(), javaHere(this->deferred)->add(JavaTemps().keep(JavaNew<DeferredCall>(JavaTemps().keep(this->sceneMillis +Math::max(javaNumberCast<int64_t>(0), JavaTemps().keep(Math::round(seconds *1000)))), javaRaw(action)).get())));
    
}


    auto GDInstructionState::afterSeconds(double seconds, GDNode* action) -> void{
(JavaTemps(), this->afterSeconds(seconds, JavaTemps().keep([&]() {
    static thread_local GDInstructionState* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local GDNode* anonymous0_action{};
    anonymous0_action = action;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDInstructionState*> outer = anonymousOuter0;
    JavaVar<GDNode*> action = std::move(anonymous0_action);

    public: void run(){

        try {
            (JavaTemps(), javaHere(action)->process());
    

                //: 
} catch(Exception& failure_javaThrown)
            { const auto failure_javaHeld = javaCaught(failure_javaThrown); Exception& failure = *failure_javaHeld.get(); (void) failure;
throw (JavaTemps(), IllegalStateException(&failure));
}

}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
}


    auto GDInstructionState::resumeDueCalls() -> void{

    JavaVar<ArrayList<DeferredCall*>*> ready;;
    
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this)));


                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->deferred))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), ready= javaFresh(JavaNew<ArrayList<DeferredCall*>>().get()));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->deferred)->size()); )
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->deferred)->get(i)))->due <= this->sceneMillis))
                        
                                    {
                                    (JavaTemps(), ready->add(JavaTemps().keep(javaHere(this->deferred)->remove(i))));
    

                                    }
                                
                        else {
                            i++;
    

                        }
                            
}



}


                        for (JavaFin<DeferredCall*> call : javaRange([&] { return javaIterable(javaRaw(ready)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(call->action))->run());
    
}

}


    auto GDInstructionState::removeTimer(std::string timer) -> void{
(JavaTemps(), javaHere(this->timerStarts)->remove(timer));
    
(JavaTemps(), javaHere(this->pausedTimers)->remove(timer));
    
}


    auto GDInstructionState::timerPaused(std::string timer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pausedTimers)->containsKey(timer));;
}


    auto GDInstructionState::pauseTimer(std::string timer, bool paused) -> void{

                        if(paused)
                        
                                    {
                                    (JavaTemps(), javaHere(this->pausedTimers)->putIfAbsent(timer, javaRaw(this->sceneMillis)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->pausedTimers)->containsKey(timer)))
                        
                                    {
                                    
    int64_t duration = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->sceneMillis)); return javaOrdered1 -javaHere(this->pausedTimers)->remove(timer); }());;
    
(JavaTemps(), javaHere(this->timerStarts)->put(timer, JavaTemps().keep(javaHere(this->timerStarts)->getOrDefault(timer, javaNumberCast<int64_t>(0)) +duration)));
    

                                    }
                                
}


    auto GDInstructionState::resetTimer(std::string timer) -> void{
(JavaTemps(), javaHere(this->pausedTimers)->remove(timer));
    
(JavaTemps(), javaHere(this->timerStarts)->put(timer, javaRaw(this->sceneMillis)));
    
}


    auto GDInstructionState::repeatEvery(std::string timer, double interval) -> bool{
(JavaTemps(), javaHere(this->timerStarts)->putIfAbsent(timer, javaRaw(this->sceneMillis)));
    

                        if((JavaTemps(), this->timerSeconds(timer) < interval))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), this->resetTimer(timer));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstructionState::timerSeconds(std::string timer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((javaHere(this->pausedTimers)->getOrDefault(timer, javaRaw(this->sceneMillis)) -javaHere(this->timerStarts)->getOrDefault(timer, javaNumberCast<int64_t>(0))) *0.001);
}


    auto GDInstructionState::recordFrame(int64_t now) -> void{

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->frameTimes)) && now < javaHere(this->frameTimes)->getLast()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->frameTimes)->clear());
    

                                    }
                                

    int64_t duration = (JavaTemps(), JavaString::isEmpty(javaRaw(this->frameTimes))
                        ?
                                0
                                :

                            now -javaHere(this->frameTimes)->getFirst());;
    

                        if(duration > 0)
                        
                                    {
                                    (JavaTemps(), this->framesPerSecond= javaFresh(javaHere(this->frameTimes)->size() *1000.0 /javaDivisor(duration)));
    

                                    }
                                

        while((JavaTemps(), !JavaString::isEmpty(javaRaw(this->frameTimes)) && javaHere(this->frameTimes)->getFirst() < now -1000))
        {
(JavaTemps(), javaHere(this->frameTimes)->removeFirst());
    
}

(JavaTemps(), javaHere(this->frameTimes)->addLast(now));
    
}


    auto GDInstructionState::frameRate() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->framesPerSecond;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::showFrameRate(BasicArrayList* labels, std::string prefix, int32_t decimals) -> void{

    double factor = (JavaTemps(), Math::pow(10, JavaTemps().keep(Math::max(int32_t(0), decimals))));;
    

    double rounded = (JavaTemps(), Math::round(this->framesPerSecond *factor) /javaDivisor(factor));;
    

    std::string value = (JavaTemps(), decimals <= 0
                        ?
                                JavaString::numberText(javaNumberCast<int64_t>(rounded))
                                :

                            JavaString::numberText(rounded));;
    

                        if((JavaTemps(), decimals > 0 && JavaString::indexOf(javaRaw(value), '.') >= 0))
                        
                                    {
                                    
        while((JavaTemps(), JavaString::length(javaRaw(value)) -JavaString::indexOf(javaRaw(value), '.') -1 < decimals))
        {
value += "0";
    
}


                                    }
                                

    std::string text = (JavaTemps(), JavaString::valueOf(prefix) +JavaString::valueOf(javaRaw(value)));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(labels)->size()); i++)
        {

    JavaFin<GDGameLayer*> label = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(labels)->get(i)))));;
    

                        if((JavaTemps(), !JavaObjects::equals(text, JavaTemps().keep(label->Text()))))
                        
                                    {
                                    (JavaTemps(), label->setText(text));
    

                                    }
                                
}

}


    auto GDInstructionState::frameIndex() -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->frameIndex_;
}


    auto GDInstructionState::beginFrame(int64_t elapsed) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->beginFrame(elapsed, int32_t(0)));;
}


    auto GDInstructionState::beginFrame(int64_t elapsed, int32_t minimumFPS) -> int64_t{
this->frameIndex_++;
    
(JavaTemps(), this->dialogueDelta= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(elapsed, 100))) /1000.0));
    

                        for (JavaFin<GDGameLayer*> control : javaRange([&] { return javaIterable(javaRaw(this->viewControls)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(control->viewControl))->beginFrame());
    
}

this->sampled= false;
    
(JavaTemps(), javaHere(this->layerDeltas)->clear());
    

    double bounded = (JavaTemps(), minimumFPS > 0
                        ?
                                Math::min(elapsed, JavaTemps().keep(1000.0 /javaDivisor(minimumFPS)))
                                :

                            elapsed);;
    

    double scaled = bounded *this->timeScale +this->sceneRemainder;;
    

    int64_t delta = javaNumberCast<int64_t>(scaled);;
    
this->sceneRemainder= scaled -delta;
    
this->sceneMillis += delta;
    
(JavaTemps(), javaHere(this->vibration)->advance(elapsed));
    
(JavaTemps(), javaHere(GDInstructionState::orientationSource)->update(this, javaRaw(this->orientationListening)));
    
(JavaTemps(), this->keyboardOrientation(elapsed));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return delta;
}


    auto GDInstructionState::layerDelta(std::string layer, int64_t elapsed) -> int64_t{

                        if((JavaTemps(), !javaHere(this->layerTimeScale)->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return elapsed;

                                    }
                                

                        if((JavaTemps(), !javaHere(this->layerDeltas)->containsKey(javaRaw(layer))))
                        
                                    {
                                    
    double scaled = (JavaTemps(), elapsed *javaHere(this->layerTimeScale)->get(javaRaw(layer)) +javaHere(this->layerRemainders)->getOrDefault(javaRaw(layer), 0.0));;
    

    int64_t delta = javaNumberCast<int64_t>(scaled);;
    
(JavaTemps(), javaHere(this->layerRemainders)->put(javaRaw(layer), scaled -delta));
    
(JavaTemps(), javaHere(this->layerDeltas)->put(javaRaw(layer), delta));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->layerDeltas)->get(javaRaw(layer)));;
}


    auto GDInstructionState::open() -> void{
(JavaTemps(), javaHere(JavaTemps().keep(GDPointer::getInstance()))->watchButtons());
    
this->sceneStarted= !this->opened;
    
this->resumed= this->opened;
    
this->opened= true;
    
}


    auto GDInstructionState::flash(GDGameLayer* layer, std::string behavior, std::string kind, double period) -> GDFlash*{

                        if((JavaTemps(), !javaHere(this->flashes)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->flashes)->put(javaRaw(layer), JavaTemps().keep(JavaNew<HashMap<std::string, GDFlash*>>().get())));
    

                                    }
                                

    JavaFin<HashMap<std::string, GDFlash*>*> group = (JavaTemps(), javaFresh(javaHere(this->flashes)->get(javaRaw(layer))));;
    

                        if((JavaTemps(), !javaHere(group)->containsKey(behavior)))
                        
                                    {
                                    (JavaTemps(), javaHere(group)->put(behavior, JavaTemps().keep(JavaNew<GDFlash>(kind, period).get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(group)->get(behavior));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::updateFlash(GDGameLayer* layer, std::string behavior, std::string kind, double period, int64_t delta) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->flash(javaRaw(layer), behavior, kind, period)))->step(javaRaw(layer), this, delta));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::childKeys(GDSceneGlobals* scene, std::string path) -> JavaArray<std::string>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->variables)->childKeys(scene, path));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::bindNestedChild(GDSceneGlobals* scene, std::string path, std::string key, std::string keyVariable, std::string valueVariable) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->bindChild(scene, JavaTemps().keep(javaHere(this->variables)->get(scene, path)), key, keyVariable, valueVariable));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::structureKeys(Object* structure, JavaArray<std::string> declared) -> JavaArray<std::string>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->variables)->structureKeys(structure, declared));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::childCount(GDSceneGlobals* scene, std::string name) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->variables)->count(scene, name));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::bindArrayChild(GDSceneGlobals* scene, std::string name, int32_t index, std::string keyVariable, std::string valueVariable) -> bool{

    JavaFin<Object*> children = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(scene, name)))));;
    

    std::string key = (JavaTemps(), JavaString::numberText(index));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(children), key)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(keyVariable)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(scene, keyVariable, index));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(valueVariable)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(scene, valueVariable, JavaTemps().keep(javaHere(this->variables)->get(javaRaw(children), key))));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::bindChild(GDSceneGlobals* scene, Object* structure, std::string key, std::string keyVariable, std::string valueVariable) -> bool{

                        if((JavaTemps(), !javaHere(this->variables)->has(structure, key)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), javaHere(this->variables)->set(scene, keyVariable, key));
    
(JavaTemps(), javaHere(this->variables)->set(scene, valueVariable, JavaTemps().keep(javaHere(this->variables)->get(structure, key))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstructionState::hasPhysics() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->worlds)));;
}


    auto GDInstructionState::jointConnector(GDGameLayer* marker) -> GDJointConnector*{

                        if((JavaTemps(), !javaHere(this->jointConnectors)->containsKey(marker)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->jointConnectors)->put(marker, JavaTemps().keep(JavaNew<GDJointConnector>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->jointConnectors)->get(marker));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::placeExternalLayout(GDSceneGlobals* scene, GDGlobals* game, GDNode* layout, std::string x, std::string y) -> void{

    int32_t priorX = this->externalX;;
    

    int32_t priorY = this->externalY;;
    

        {
        
        auto finallyFunction_N127440 = [&]() {
            this->externalX= priorX;
    
this->externalY= priorY;
    

        };
        
        struct FinallyGuard_N127440 { decltype(finallyFunction_N127440)& function; bool active; ~FinallyGuard_N127440() noexcept(false) { if (active) function(); } } finallyGuard_N127440{finallyFunction_N127440, true};
        try {
        
        {
            (JavaTemps(), this->externalX= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->readDecimal(scene, game, x)))))));
    
(JavaTemps(), this->externalY= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->readDecimal(scene, game, y)))))));
    
(JavaTemps(), javaHere(layout)->process());
    

        }

        } catch (...) {
            finallyGuard_N127440.active = false;
            (JavaTemps(), finallyFunction_N127440());
            throw;
        }
        }

}


    auto GDInstructionState::offsetExternalObject(GDObject* anyType) -> void{
(JavaTemps(), javaHere(anyType)->setX(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); return javaOrdered1 +this->externalX; }())));
    
(JavaTemps(), javaHere(anyType)->setY(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); return javaOrdered1 +this->externalY; }())));
    
}


    auto GDInstructionState::physics() -> GDPhysicsWorld*{

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->worlds))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->worlds)->add(JavaTemps().keep(JavaNew<GDPhysicsWorld>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->worlds)->get(int32_t(0)));;
}


    auto GDInstructionState::physicsCoordinate(GDGameLayer* layer, GPoint* point, bool horizontal) -> double{

    int32_t pixel = (JavaTemps(), horizontal
                        ?
                                javaHere(point)->getX()
                                :

                            javaHere(point)->getY());;
    

    int32_t origin = (JavaTemps(), horizontal
                        ?
                                javaRaw(javaHere(layer)->viewOriginX)
                                :

                            javaRaw(javaHere(layer)->viewOriginY));;
    

                        if((JavaTemps(), javaHere(layer)->viewZoom == 1.0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return origin +pixel;

                                    }
                                

    JavaFin<GDUtil*> util = (JavaTemps(), javaFresh(GDUtil::getInstance()));;
    

    double center = (JavaTemps(), (horizontal
                        ?
                                util->SceneWindowWidth()
                                :

                            util->SceneWindowHeight()) *0.5);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(origin +center +(pixel -center) /javaDivisor(JavaTemps().keep(javaHere(layer)->viewZoom)));
}


    auto GDInstructionState::physicsPress(GDGameLayer* layer) -> int32_t{

                        for (int32_t id : javaRange([&] { return javaIterable(javaRaw(this->touchStarts)); }))
                            {

                        if((JavaTemps(), !javaHere(this->touchPoints)->containsKey(id)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GPoint*> start = (JavaTemps(), javaFresh(javaHere(this->pressedPoints)->get(id)));;
    

    int32_t x = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->physicsCoordinate(javaRaw(layer), javaRaw(start), true))))));;
    

    int32_t y = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->physicsCoordinate(javaRaw(layer), javaRaw(start), false))))));;
    

                        if((JavaTemps(), this->inside(javaRaw(layer), x, y)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return id;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDInstructionState::NO_PHYSICS_POINTER;
}


    auto GDInstructionState::physicsHeld(int32_t id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->touchPoints)->containsKey(id));;
}


    auto GDInstructionState::physicsPointer(GDGameLayer* layer, int32_t id, bool start, bool horizontal) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->physicsCoordinate(javaRaw(layer), JavaTemps().keep(start
                        ?
                                javaHere(this->pressedPoints)->get(id)
                                :

                            javaHere(this->touchPoints)->get(id)), horizontal));;
}


    auto GDInstructionState::pointerReleased(std::string button) -> bool{

    int32_t code = (JavaTemps(), JavaString::equalsIgnoreCase("Right", button)
                        ?
                                3
                                :

                            (JavaString::equalsIgnoreCase("Middle", button)
                        ?
                                2
                                :

                            1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hasTouchEnded() && this->pressedButton == code);
}


    auto GDInstructionState::followAxis(double current, double desired, double rate, int64_t elapsed) -> double{

    double speed = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(Math::min(1, rate))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(desired +(current -desired) *Math::pow(1 -speed, elapsed *0.001));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::worldImage(std::string resource) -> JavaArray<GDWorldImage*>{

                        if((JavaTemps(), !javaHere(this->worldImages)->containsKey(resource)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->worldImages)->put(resource, JavaTemps().keep((JavaArray<GDWorldImage*>
                                                {
                                                    JavaTemps().keep(JavaNew<GDWorldImage>(resource).get())
                                                }))));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->worldImages)->get(resource));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::spriteEffect(GDGameLayer* layer, std::string resource, std::string name, std::string type, double size, std::string color) -> void{

    JavaArray<GDWorldImage*> base = (JavaTemps(), this->worldImage(resource));;
    

                        if((JavaTemps(), !Boolean::parseBoolean(JavaTemps().keep(javaHere(JavaTemps().keep(this->effects(javaRaw(layer))))->getOrDefault(name, "false")))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->worldImage= base);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(resource) +JavaString::valueOf("/"))) +JavaString::valueOf(javaRaw(type)))) +JavaString::valueOf("/"))) +JavaString::valueOf(size))) +JavaString::valueOf("/"))) +JavaString::valueOf(color));;
    

                        if((JavaTemps(), !javaHere(this->worldImages)->containsKey(key)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->worldImages)->put(key, JavaTemps().keep((JavaArray<GDWorldImage*>
                                                {
                                                    JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(size))))); return javaHere(JavaTemps().keep(base[0]))->filter(javaRaw(type), std::move(javaOrdered1), JavaTemps().keep(GDInstruction::tintColor(color))); }())
                                                }))));
    

                                    }
                                
(JavaTemps(), javaHere(layer)->worldImage= javaFresh(javaHere(this->worldImages)->get(key)));
    
}


    auto GDInstructionState::limitFollow(std::string layer, int32_t left, int32_t top, int32_t right, int32_t bottom, int32_t width, int32_t height) -> void{

                        if((JavaTemps(), !javaHere(this->followLimits)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->followLimits)->put(javaRaw(layer), JavaTemps().keep((JavaArray<int32_t>(7)))));
    

                                    }
                                

    JavaArray<int32_t> limits = (JavaTemps(), javaHere(this->followLimits)->get(javaRaw(layer)));;
    
(JavaTemps(), limits[0]= left);
    
(JavaTemps(), limits[1]= top);
    
(JavaTemps(), limits[2]= right);
    
(JavaTemps(), limits[3]= bottom);
    
(JavaTemps(), limits[4]= width);
    
(JavaTemps(), limits[5]= height);
    
(JavaTemps(), limits[6]= javaNumberCast<int32_t>(javaRaw(this->frameIndex_)));
    
}


    auto GDInstructionState::projectedOrigin(std::string layer, bool horizontal) -> int32_t{

                        if((JavaTemps(), !javaHere(this->followedViews)->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                this->cameraLeft(javaRaw(layer))
                                :

                            this->cameraTop(javaRaw(layer)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::follow(BasicArrayList* layers, int32_t halfWidth, int32_t halfHeight, int64_t elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down) -> void{

                        if((JavaTemps(), javaHere(layers)->size() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(int32_t(0))))));;
    

    std::string name = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(target)->gdObject))->gdLayerName);;
    

    double x = (JavaTemps(), horizontal
                        ?
                                javaHere(JavaTemps().keep(javaHere(target)->gdObject))->CenterX() +offsetX -halfWidth
                                :

                            0);;
    

    double y = (JavaTemps(), vertical
                        ?
                                javaHere(JavaTemps().keep(javaHere(target)->gdObject))->CenterY() +offsetY -halfHeight
                                :

                            0);;
    

                        if((JavaTemps(), !javaHere(this->followedViews)->containsKey(name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->followedViews)->put(name, JavaTemps().keep((JavaArray<double>{x,y}))));
    

                                    }
                                

    JavaArray<double> view = (JavaTemps(), javaHere(this->followedViews)->get(name));;
    
(JavaTemps(), view[0]= javaFresh(GDInstructionState::followAxis(JavaTemps().keep(view[0]), x, JavaTemps().keep(view[0] > x
                        ?
                                left
                                :

                            right), elapsed)));
    
(JavaTemps(), view[1]= javaFresh(GDInstructionState::followAxis(JavaTemps().keep(view[1]), y, JavaTemps().keep(view[1] > y
                        ?
                                javaRaw(up)
                                :

                            javaRaw(down)), elapsed)));
    

                        if((JavaTemps(), javaHere(this->followLimits)->containsKey(name) && javaHere(this->followLimits)->get(name)[6] == javaNumberCast<int32_t>(javaRaw(this->frameIndex_))))
                        
                                    {
                                    
    JavaArray<int32_t> limits = (JavaTemps(), javaHere(this->followLimits)->get(name));;
    
(JavaTemps(), view[0]= javaFresh(GDInstruction::clamp(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(view[0]))))), JavaTemps().keep(limits[0]), JavaTemps().keep(limits[2]), JavaTemps().keep(limits[4]))));
    
(JavaTemps(), view[1]= javaFresh(GDInstruction::clamp(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(view[1]))))), JavaTemps().keep(limits[1]), JavaTemps().keep(limits[3]), JavaTemps().keep(limits[5]))));
    

                                    }
                                
(JavaTemps(), this->projectView(name, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(view[0]))))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(view[1])))))));
    
}


    auto GDInstructionState::easeView(std::string name, double left, double top, double targetZoom, double ratio) -> void{
this->groupCamera= true;
    

                        if((JavaTemps(), !javaHere(this->followedViews)->containsKey(name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->followedViews)->put(name, JavaTemps().keep((JavaArray<double>{JavaTemps().keep(this->cameraLeft(name)), JavaTemps().keep(this->cameraTop(name))}))));
    

                                    }
                                

    JavaArray<double> view = (JavaTemps(), javaHere(this->followedViews)->get(name));;
    
(JavaTemps(), view[0] += javaAddend(javaAdded(JavaTemps().keep((left -view[0]) *ratio))));
    
(JavaTemps(), view[1] += javaAddend(javaAdded(JavaTemps().keep((top -view[1]) *ratio))));
    
(JavaTemps(), this->projectView(name, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(view[0]))))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(view[1])))))));
    

    double zoom = (JavaTemps(), this->cameraZoom(name));;
    
(JavaTemps(), this->setCameraZoom(name, zoom +(targetZoom -zoom) *ratio));
    
}


    auto GDInstructionState::centerWorldView(std::string name, int32_t x, int32_t y) -> void{

                        if((JavaTemps(), !javaHere(this->followedViews)->containsKey(name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->followedViews)->put(name, JavaTemps().keep((JavaArray<double>(2)))));
    

                                    }
                                

    JavaArray<double> view = (JavaTemps(), javaHere(this->followedViews)->get(name));;
    
(JavaTemps(), view[0]= x);
    
(JavaTemps(), view[1]= y);
    
(JavaTemps(), this->projectView(name, x, y));
    
}


    auto GDInstructionState::projectView(std::string name, int32_t originX, int32_t originY) -> void{
(JavaTemps(), javaHere(this->cameraX)->put(name, originX));
    
(JavaTemps(), javaHere(this->cameraY)->put(name, originY));
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(this->layerManager)->getSize()); index++)
        {

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->layerManager)->getLayerAt(index))) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDGameLayer*> item = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(this->layerManager)->getLayerAt(index)))));;
    

                        if((JavaTemps(), JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(item->gdObject))->gdLayerName))))
                        
                                    {
                                    (JavaTemps(), item->viewOriginX= originX);
    
(JavaTemps(), item->viewOriginY= originY);
    

                        if((JavaTemps(), javaHere(this->dungeonLayers)->contains(name)))
                        
                                    {
                                    (JavaTemps(), item->viewZoom= javaFresh(this->cameraZoom(name)));
    

                                    }
                                

                                    }
                                

                                    }
                                
}

}


    auto GDInstructionState::reset() -> void{
this->frameIndex_++;
    
(JavaTemps(), javaHere(this->touchSticks)->clear());
    
this->initialDepthChecked= false;
    
this->initialDepthPending= false;
    
this->selectorStart=  -1;
    
(JavaTemps(), javaHere(this->quests)->reset());
    
(JavaTemps(), javaHere(this->orbits)->clear());
    
(JavaTemps(), javaHere(this->sceneFractions)->clear());
    
(JavaTemps(), javaHere(this->attachments)->clear());
    
(JavaTemps(), javaHere(this->oscillations)->clear());
    
(JavaTemps(), javaHere(this->objectSwipe)->enabled_= false);
    
(JavaTemps(), javaHere(this->objectSwipe)->active= false);
    
(JavaTemps(), javaHere(this->objectSwipe)->endFrame=  -1);
    
(JavaTemps(), javaHere(this->attracted)->clear());
    
(JavaTemps(), javaHere(this->swipe)->enabled_= false);
    
(JavaTemps(), javaHere(this->swipe)->active= false);
    
(JavaTemps(), javaHere(this->swipe)->endFrame=  -1);
    
(JavaTemps(), javaHere(this->swipe)->start= 0);
    
(JavaTemps(), javaHere(this->swipe)->end= 0);
    
(JavaTemps(), javaHere(this->swipe)->x= javaFresh(javaHere(this->swipe)->lastX= 0));
    
(JavaTemps(), javaHere(this->swipe)->y= javaFresh(javaHere(this->swipe)->lastY= 0));
    
(JavaTemps(), javaHere(this->swipe)->layer= "");
    
this->groupCamera= false;
    
(JavaTemps(), javaHere(this->followedViews)->clear());
    
(JavaTemps(), javaHere(this->followLimits)->clear());
    
(JavaTemps(), javaHere(this->worldImages)->clear());
    
(JavaTemps(), javaHere(this->noise)->setSeed(int32_t(0)));
    
(JavaTemps(), javaHere(this->noiseFrequencies)->clear());
    
(JavaTemps(), javaHere(this->noiseOctaves)->clear());
    
(JavaTemps(), javaHere(this->fieldPaths)->clear());
    
(JavaTemps(), javaHere(this->strokeLayers)->clear());
    
(JavaTemps(), javaHere(this->noisePersistence)->clear());
    
(JavaTemps(), javaHere(this->noiseLacunarity)->clear());
    
this->cameraPitch= 0;
    
this->cameraYaw= 0;
    
this->hasViewRay= false;
    
(JavaTemps(), javaHere(this->switches)->clear());
    
(JavaTemps(), javaHere(this->previousSwitches)->clear());
    
this->selectedTool= "None";
    
(JavaTemps(), javaHere(this->shadows)->clear());
    
(JavaTemps(), javaHere(this->panelControls)->reset());
    
(JavaTemps(), javaHere(this->joystickPads)->clear());
    
(JavaTemps(), javaHere(this->stickAngles)->clear());
    
(JavaTemps(), javaHere(this->eventForces)->reset());
    
(JavaTemps(), javaHere(this->sliderValues)->clear());
    
(JavaTemps(), javaHere(this->sliderMaximum)->clear());
    
(JavaTemps(), javaHere(this->controlPointers)->clear());
    
(JavaTemps(), javaHere(this->viewControls)->clear());
    
this->sampled= false;
    
(JavaTemps(), javaHere(this->disabledBehaviors)->clear());
    
(JavaTemps(), javaHere(this->lights)->reset());
    
(JavaTemps(), javaHere(this->topDown)->reset());
    
(JavaTemps(), javaHere(this->roomCamera)->reset());
    
(JavaTemps(), javaHere(this->unitSelection)->reset());
    
(JavaTemps(), javaHere(this->sliderNumbers)->clear());
    
(JavaTemps(), javaHere(this->paths)->clear());
    
(JavaTemps(), javaHere(this->navigation)->clear());
    
(JavaTemps(), javaHere(this->spritePoints)->clear());
    
(JavaTemps(), javaHere(this->reflections)->clear());
    
(JavaTemps(), javaHere(this->releasedGroups)->clear());
    
(JavaTemps(), javaHere(this->stacks)->clear());
    
(JavaTemps(), javaHere(this->dialogs)->clear());
    
(JavaTemps(), javaHere(this->bombCandidates)->clear());
    
(JavaTemps(), javaHere(this->flipNames)->clear());
    
(JavaTemps(), javaHere(this->flashes)->clear());
    
(JavaTemps(), javaHere(this->platforms)->reset());
    
(JavaTemps(), javaHere(this->hedgehog)->reset());
    
(JavaTemps(), javaHere(this->worlds)->clear());
    
this->generation++;
    
this->opened= false;
    
this->resumed= false;
    
this->touchStarted= false;
    
(JavaTemps(), javaHere(this->touchStarts)->clear());
    
(JavaTemps(), javaHere(this->touchEnds)->clear());
    
(JavaTemps(), javaHere(this->dropped_)->clear());
    
(JavaTemps(), javaHere(this->eventNumbers)->clear());
    
(JavaTemps(), javaHere(this->clickStarts)->clear());
    
(JavaTemps(), javaHere(this->clickEnds)->clear());
    
this->clickedObject= "";
    
this->timeScale= 1;
    
(JavaTemps(), javaHere(this->drags)->clear());
    
(JavaTemps(), javaHere(this->dragOrigins)->clear());
    
(JavaTemps(), javaHere(this->dragReturns)->clear());
    
(JavaTemps(), javaHere(this->cancelledDrags)->clear());
    
(JavaTemps(), javaHere(this->touchPoints)->clear());
    
(JavaTemps(), javaHere(this->relativePointer)->reset());
    
(JavaTemps(), javaHere(this->down)->clear());
    
(JavaTemps(), javaHere(this->heldEvents)->clear());
    
(JavaTemps(), javaHere(this->pressed)->clear());
    
(JavaTemps(), javaHere(this->released)->clear());
    
(JavaTemps(), javaHere(this->releasedControllers)->clear());
    
(JavaTemps(), javaHere(this->controllerPresses)->clear());
    
(JavaTemps(), javaHere(this->controllerReleases)->clear());
    
(JavaTemps(), javaHere(this->heldButtons)->clear());
    
(JavaTemps(), javaHere(this->controllerDown)->clear());
    
this->sceneStarted= false;
    

                        for (JavaVar<GDGameLayer*> layer : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->originalColors)->keySet())); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor= javaFresh(javaHere(this->originalColors)->get(javaRaw(layer))));
    
(JavaTemps(), javaHere(layer)->setBasicColor(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor)));
    
}

(JavaTemps(), javaHere(this->originalColors)->clear());
    
(JavaTemps(), javaHere(this->effects_)->clear());
    
(JavaTemps(), javaHere(this->cameraZooms)->clear());
    
(JavaTemps(), javaHere(this->dungeonLayers)->clear());
    
(JavaTemps(), javaHere(this->layersVisible)->clear());
    
(JavaTemps(), javaHere(this->spawners)->clear());
    
(JavaTemps(), javaHere(this->linkMotion)->clear());
    
(JavaTemps(), javaHere(this->cameraAngles)->clear());
    
(JavaTemps(), javaHere(this->cameraX)->clear());
    
(JavaTemps(), javaHere(this->cameraY)->clear());
    
(JavaTemps(), javaHere(this->tweens)->clear());
    
(JavaTemps(), javaHere(this->layerTimeScale)->clear());
    
(JavaTemps(), javaHere(this->layerDeltas)->clear());
    
(JavaTemps(), javaHere(this->layerRemainders)->clear());
    
this->sceneRemainder= 0;
    
(JavaTemps(), this->listenForOrientation(false));
    
(JavaTemps(), javaHere(this->saves)->clear());
    
(JavaTemps(), javaHere(this->flock)->clear());
    
(JavaTemps(), javaHere(this->titleClicks)->clear());
    
(JavaTemps(), javaHere(this->vibration)->stop());
    
this->sceneMillis= 0;
    
(JavaTemps(), javaHere(this->jointConnectors)->clear());
    
this->cursorSampleFrame=  -1;
    
this->lastCursorMotion= 0;
    
this->cursorX= 0;
    
this->cursorY= 0;
    
(JavaTemps(), javaHere(this->frameTimes)->clear());
    
this->framesPerSecond= 0;
    
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this)));

(JavaTemps(), javaHere(this->deferred)->clear());
    


}

(JavaTemps(), javaHere(this->timerStarts)->clear());
    
(JavaTemps(), javaHere(this->pausedTimers)->clear());
    
(JavaTemps(), javaHere(this->pressedPoints)->clear());
    
(JavaTemps(), javaHere(this->objectTimers)->clear());
    
(JavaTemps(), javaHere(this->storage)->clear());
    
(JavaTemps(), javaHere(this->fades)->clear());
    
(JavaTemps(), javaHere(this->responses)->clear());
    
(JavaTemps(), javaHere(this->variables)->reset());
    
}


    auto GDInstructionState::polledLetterMask() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->polledLetters;
}


    auto GDInstructionState::lastPressedKey() -> std::string{
this->polledLetters= (1<<26) -1;
    

                        if(!this->keySeen)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

                        if(this->lastPressedCode == Canvas::UP)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Up";

                                    }
                                

                        if(this->lastPressedCode == Canvas::DOWN)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Down";

                                    }
                                

                        if(this->lastPressedCode == Canvas::LEFT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Left";

                                    }
                                

                        if(this->lastPressedCode == Canvas::RIGHT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Right";

                                    }
                                

                        if(this->lastPressedCode == 32)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Space";

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(ABToGBUtil::getInstance()))->abCanvas != 
                                    nullptr)
                                )
                        
                                    {
                                    
        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(ABToGBUtil::getInstance()))->abCanvas))->getKeyName(javaRaw(this->lastPressedCode)));;

                //: 
} catch(Exception& unmapped_javaThrown)
            { const auto unmapped_javaHeld = javaCaught(unmapped_javaThrown); Exception& unmapped = *unmapped_javaHeld.get(); (void) unmapped;
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(static_cast<char>(javaRaw(this->lastPressedCode))));;
}


    auto GDInstructionState::gamepadButtonState(int32_t player, std::string controller, std::string layout, std::string button, int32_t id, bool held) -> void{

                        if(held)
                        
                                    {
                                    (JavaTemps(), this->gamepadButton(player, controller, layout, button, id));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->controllerDown)->containsKey(player) && javaHere(JavaTemps().keep(javaHere(this->controllerDown)->get(player)))->remove(id)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->releasedControllers)->add(player));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->heldButtons)->get(player)))->remove(button));
    

                        if((JavaTemps(), !javaHere(this->controllerReleases)->containsKey(player)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->controllerReleases)->put(player, JavaTemps().keep(JavaNew<HashSet<std::string>>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->controllerReleases)->get(player)))->add(button));
    

                                    }
                                
}


    auto GDInstructionState::gamepadCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->controllerNames)->size());;
}


    auto GDInstructionState::buttonHeld(int32_t player, std::string button) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->heldButtons)->containsKey(player) && (JavaString::isEmpty(button)
                        ?
                                !JavaString::isEmpty(JavaTemps().keep(javaHere(this->heldButtons)->get(player)))
                                :

                            JavaString::contains(JavaTemps().keep(javaHere(this->heldButtons)->get(player)), button)));
}


    auto GDInstructionState::buttonReleased(int32_t player, std::string button) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->controllerReleases)->containsKey(player) && JavaString::contains(JavaTemps().keep(javaHere(this->controllerReleases)->get(player)), button));
}


    auto GDInstructionState::stick(int32_t player, std::string name, bool angle) -> double{

    double x = (JavaTemps(), this->axisValue(player, name, "Horizontal"));;
    

    double y = (JavaTemps(), this->axisValue(player, name, "Vertical"));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(angle
                        ?
                                Math::toDegrees(JavaTemps().keep(Math::atan2(y, x)))
                                :

                            Math::min(1, JavaTemps().keep(Math::sqrt(x *x +y *y))));;
}


    auto GDInstructionState::anyGamepadButtonReleased(int32_t player) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->releasedControllers)->contains(player));;
}


    auto GDInstructionState::gamepadJustPressed(int32_t player, std::string button) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->controllerPresses)->containsKey(player) && JavaString::contains(JavaTemps().keep(javaHere(this->controllerPresses)->get(player)), button));
}


    auto GDInstructionState::gamepadButton(int32_t player, std::string controller, std::string layout, std::string button, int32_t id) -> void{
(JavaTemps(), this->gamepadButton(player, controller, layout, button));
    
(JavaTemps(), javaHere(this->lastButtonIds)->put(player, id));
    

                        if((JavaTemps(), !javaHere(this->controllerDown)->containsKey(player)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->controllerDown)->put(player, JavaTemps().keep(JavaNew<HashSet<int32_t>>().get())));
    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->controllerDown)->get(player)))->add(id)))
                        
                                    {
                                    
                        if((JavaTemps(), !javaHere(this->heldButtons)->containsKey(player)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->heldButtons)->put(player, JavaTemps().keep(JavaNew<HashSet<std::string>>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->heldButtons)->get(player)))->add(button));
    

                        if((JavaTemps(), !javaHere(this->controllerPresses)->containsKey(player)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->controllerPresses)->put(player, JavaTemps().keep(JavaNew<HashSet<std::string>>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->controllerPresses)->get(player)))->add(button));
    

                                    }
                                
}


    auto GDInstructionState::lastButtonId(int32_t player) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->lastButtonIds)->getOrDefault(player,  -1));;
}


    auto GDInstructionState::gamepadStick(int32_t player, std::string controller, bool right, float x, float y) -> void{
(JavaTemps(), javaHere(this->controllerNames)->put(player, controller));
    

                        if((JavaTemps(), !javaHere(this->stickPositions)->containsKey(player)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->stickPositions)->put(player, JavaTemps().keep((JavaArray<float>(4)))));
    

                                    }
                                

    JavaArray<float> axes = (JavaTemps(), javaHere(this->stickPositions)->get(player));;
    

    int32_t index = right
                        ?
                                2
                                :

                            0;;
    
(JavaTemps(), axes[index]= javaFresh(Math::max( -1, JavaTemps().keep(Math::min(1, x)))));
    
(JavaTemps(), axes[index +1]= javaFresh(Math::max( -1, JavaTemps().keep(Math::min(1, y)))));
    
}


    auto GDInstructionState::axisValue(int32_t player, std::string stick, std::string direction) -> float{

                        if((JavaTemps(), !javaHere(this->stickPositions)->containsKey(player)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaArray<float> axes = (JavaTemps(), javaHere(this->stickPositions)->get(player));;
    

    int32_t index = (JavaTemps(), JavaString::equalsIgnoreCase("right", stick)
                        ?
                                2
                                :

                            0);;
    

                        if((JavaTemps(), JavaString::equalsIgnoreCase("horizontal", direction)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(axes[index]);

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("vertical", direction)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(axes[index +1]);

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("left", direction)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0),  JavaTemps().keep(-axes[index])));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("right", direction)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(axes[index])));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("up", direction)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0),  JavaTemps().keep(-axes[index +1])));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("down", direction)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(axes[index +1])));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDInstructionState::gamepadButton(int32_t player, std::string controller, std::string layout, std::string button) -> void{
(JavaTemps(), javaHere(this->controllerNames)->put(player, controller));
    

                        if((JavaTemps(), !javaHere(this->controllerButtons)->containsKey(player)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->controllerButtons)->put(player, JavaTemps().keep(JavaNew<HashMap<std::string, std::string>>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->controllerButtons)->get(player)))->put(layout, button));
    
}


    auto GDInstructionState::disconnectGamepad(int32_t player) -> void{
(JavaTemps(), javaHere(this->lastButtonIds)->remove(player));
    
(JavaTemps(), javaHere(this->controllerDown)->remove(player));
    
(JavaTemps(), javaHere(this->controllerPresses)->remove(player));
    
(JavaTemps(), javaHere(this->controllerReleases)->remove(player));
    
(JavaTemps(), javaHere(this->heldButtons)->remove(player));
    
(JavaTemps(), javaHere(this->releasedControllers)->remove(player));
    
(JavaTemps(), javaHere(this->stickPositions)->remove(player));
    
(JavaTemps(), javaHere(this->controllerNames)->remove(player));
    
(JavaTemps(), javaHere(this->controllerButtons)->remove(player));
    
}


    auto GDInstructionState::gamepadType(int32_t player) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->controllerNames)->getOrDefault(player, ""));;
}


    auto GDInstructionState::lastGamepadButton(int32_t player, std::string layout) -> std::string{

                        if((JavaTemps(), !javaHere(this->controllerButtons)->containsKey(player)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->controllerButtons)->get(player)))->getOrDefault(layout, ""));;
}


    auto GDInstructionState::updateTextEntries(BasicArrayList* entries) -> void{



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(entries)->size()); index++)
        {

    JavaFin<GDGameLayer*> entry = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(entries)->get(index)))));;
    

                        if((JavaTemps(), !entry->textEntryActive))
                        
                                    {
                                    (JavaTemps(), entry->textEntryActive= true);
    
(JavaTemps(), entry->textEntryValue= "");
    


                        continue;
                    

                                    }
                                

                        for (int32_t code : javaRange([&] { return javaIterable(javaRaw(this->pressed)); }))
                            {

                        if((JavaTemps(), code == 8 && !JavaString::isEmpty(JavaTemps().keep(entry->textEntryValue))))
                        
                                    {
                                    (JavaTemps(), entry->textEntryValue= javaFresh(JavaString::substring(JavaTemps().keep(entry->textEntryValue), int32_t(0), JavaTemps().keep(JavaString::length(JavaTemps().keep(entry->textEntryValue)) -1))));
    

                                    }
                                
                             else 
                        if(code >= 32 && code <= 126)
                        
                                    {
                                    (JavaTemps(), entry->textEntryValue += javaAdded(static_cast<char>(code)));
    

                                    }
                                
}

}

}


    auto GDInstructionState::key(int32_t code, bool held) -> void{

                        if(held)
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(this->down)->add(code)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->pressed)->add(code));
    
this->lastPressedCode= code;
    
this->keySeen= true;
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if((JavaTemps(), javaHere(this->down)->remove(code)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->released)->add(code));
    

                                    }
                                

                        }
                            
}


    auto GDInstructionState::justPressed(std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hasKey(javaRaw(this->pressed), name));;
}


    auto GDInstructionState::held(std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hasKey(javaRaw(this->down), name));;
}


    auto GDInstructionState::anyKeyPressed() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->down)));;
}


    auto GDInstructionState::anyKeyReleased() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->released)));;
}


    auto GDInstructionState::justReleased(std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hasKey(javaRaw(this->released), name));;
}


    auto GDInstructionState::pollsPhysicalKey(int32_t code) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return (code == 32 && this->pollsSpace) || (code == 17 && this->pollsControl);
}


    auto GDInstructionState::hasKey(HashSet<int32_t>* keys, std::string name) -> bool{

                        if((JavaTemps(), JavaString::length(name) == 1))
                        
                                    {
                                    
    char letter = (JavaTemps(), Character::toUpperCase(JavaTemps().keep(JavaString::charAt(name, int32_t(0)))));;
    

                        if(letter >= 'A' && letter <= 'Z')
                        
                                    {
                                    (JavaTemps(), this->polledLetters |= 1<<javaDistance((letter -'A')));
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Add", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(107) || javaHere(keys)->contains(43));

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Subtract", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(109) || javaHere(keys)->contains(45));

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("LShift", name) || JavaString::equalsIgnoreCase("RShift", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(16));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("LControl", name)))
                        
                                    {
                                    this->pollsControl= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(17));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Back", name) || JavaString::equalsIgnoreCase("Backspace", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(8));;

                                    }
                                

                        if((JavaTemps(), JavaString::length(name) == 4 && JavaString::startsWith(name, "Num") && Character::isDigit(JavaTemps().keep(JavaString::charAt(name, 3)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(JavaString::charAt(name, 3))))));;

                                    }
                                

                        if((JavaTemps(), JavaString::length(name) == 7 && JavaString::startsWith(name, "Numpad") && Character::isDigit(JavaTemps().keep(JavaString::charAt(name, 6)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(JavaString::charAt(name, 6))))));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Escape", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(27));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Delete", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(127));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Space", name)))
                        
                                    {
                                    this->pollsSpace= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(32));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Up", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(javaRaw(Canvas::UP)));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Down", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(javaRaw(Canvas::DOWN)));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Left", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(javaRaw(Canvas::LEFT)));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Right", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(javaRaw(Canvas::RIGHT)));;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Return", name) || JavaString::equalsIgnoreCase("NumpadReturn", name) || JavaString::equalsIgnoreCase("Fire", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(keys)->contains(javaRaw(Canvas::KEY_NUM0)));;

                                    }
                                

                        for (int32_t code : javaRange([&] { return javaIterable(keys); }))
                            {

                        if((JavaTemps(), JavaString::length(name) == 1 && Character::toLowerCase(JavaTemps().keep(static_cast<char>(JavaTemps().keep(JavaBoxes::value<int32_t>(code))))) == Character::toLowerCase(JavaTemps().keep(JavaString::charAt(name, int32_t(0))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaString::length(name) == 1 && code >= 32 && code <= 126))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

        try {
            
                        if((JavaTemps(), javaHere(JavaTemps().keep(ABToGBUtil::getInstance()))->abCanvas != 
                                    nullptr
                                 && JavaString::equalsIgnoreCase(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(ABToGBUtil::getInstance()))->abCanvas))->getKeyName(code)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception& unmapped_javaThrown)
            { const auto unmapped_javaHeld = javaCaught(unmapped_javaThrown); Exception& unmapped = *unmapped_javaHeld.get(); (void) unmapped;
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


GDInstructionState::LinkedPress::LinkedPress(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::LinkedPress::LinkedPress(JavaArray<GDGameLayer*> slots, int32_t sourceSlot, int32_t targetSlot, HashMap<std::string, GDGameLayer*>* picks) : LinkedPress(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(slots, sourceSlot, targetSlot, picks));
        }
        
auto GDInstructionState::LinkedPress::javaConstruct(JavaArray<GDGameLayer*> slots, int32_t sourceSlot, int32_t targetSlot, HashMap<std::string, GDGameLayer*>* picks) -> void
            {
this->slots= slots;
    
this->sourceSlot= sourceSlot;
    
this->targetSlot= targetSlot;
    
(JavaTemps(), this->previousSource= javaFresh(slots[sourceSlot]));
    
(JavaTemps(), this->previousTarget= javaFresh(slots[targetSlot]));
    
(JavaTemps(), this->previousPicks= javaFresh(JavaNew<HashMap<std::string, GDGameLayer*>>(picks).get()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::beginLinkedPress(GDSceneGlobals* scene, std::string sourceName, std::string targetName, int32_t pointerId, JavaArray<GDGameLayer*> slots, int32_t sourceSlot, int32_t targetSlot) -> bool{

                        if((JavaTemps(), !javaHere(this->pressedPoints)->containsKey(pointerId) || !javaHere(this->touchPoints)->containsKey(pointerId)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> sources = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(this->variables)->collect(scene, sourceName, javaRaw(sources)));
    

    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(this->variables)->collect(scene, targetName, javaRaw(targets)));
    



        
                        for (
    int32_t index = (JavaTemps(), sources->size() -1);index >= 0; index--)
        {

    JavaFin<GDGameLayer*> source = (JavaTemps(), javaFresh(sources->get(index)));;
    

                        if((JavaTemps(), javaHere(source)->isDestroyed() || !javaHere(source)->isVisible() || !javaHere(source)->sceneLayerVisible || !this->inside(javaRaw(source), JavaTemps().keep(javaHere(this->pressedPoints)->get(pointerId))) || !this->inside(javaRaw(source), JavaTemps().keep(javaHere(this->touchPoints)->get(pointerId)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        for (JavaFin<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {

                        if((JavaTemps(), javaHere(target)->isDestroyed() || !(javaHere(JavaTemps().keep(javaHere(source)->linkedGDGameLayerList))->contains(javaRaw(target)) || javaHere(JavaTemps().keep(javaHere(target)->linkedGDGameLayerList))->contains(javaRaw(source)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(this->linkedPresses)->push(JavaTemps().keep(JavaNew<LinkedPress>(slots, sourceSlot, targetSlot, javaRaw(this->releasedGroups)).get())));
    
(JavaTemps(), javaHere(this->releasedGroups)->put(sourceName, javaRaw(source)));
    
(JavaTemps(), javaHere(this->releasedGroups)->put(targetName, javaRaw(target)));
    
(JavaTemps(), slots[sourceSlot]= source);
    
(JavaTemps(), slots[targetSlot]= target);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDInstructionState::endLinkedPress() -> void{

    JavaFin<LinkedPress*> saved = (JavaTemps(), javaFresh(javaHere(this->linkedPresses)->pop()));;
    
(JavaTemps(), saved->slots[saved->sourceSlot]= javaFresh(saved->previousSource));
    
(JavaTemps(), saved->slots[saved->targetSlot]= javaFresh(saved->previousTarget));
    
(JavaTemps(), javaHere(this->releasedGroups)->clear());
    
(JavaTemps(), javaHere(this->releasedGroups)->putAll(JavaTemps().keep(saved->previousPicks)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::pickPressedGroup(GDSceneGlobals* scene, GDGlobals* game, std::string group, std::string button) -> bool{

                        if((JavaTemps(), !this->pointerDown(button)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        for (JavaFin<GPoint*> start : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->pressedPoints)->values())); }))
                            {

                        if((JavaTemps(), this->pickGroupAt(scene, game, javaRaw(group), JavaTemps().keep(javaHere(start)->getX()), JavaTemps().keep(javaHere(start)->getY()))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::pickGroupAt(GDSceneGlobals* scene, GDGlobals* game, std::string group, int32_t x, int32_t y) -> bool{

    JavaFin<ArrayList<GDGameLayer*>*> objects = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(this->variables)->collect(scene, javaRaw(group), javaRaw(objects)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(objects))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->collect(game, javaRaw(group), javaRaw(objects)));
    

                                    }
                                

    JavaFin<RectangleCollisionUtil*> rectangles = (JavaTemps(), javaFresh(RectangleCollisionUtil::getInstance()));;
    



        
                        for (
    int32_t index = (JavaTemps(), javaHere(objects)->size() -1);index >= 0; index--)
        {

    JavaFin<GDGameLayer*> anyType = (JavaTemps(), javaFresh(javaHere(objects)->get(index)));;
    

                        if((JavaTemps(), !javaHere(anyType)->isDestroyed() && this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->gdObject))->gdLayerName)) && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->getXP())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(anyType)->getYP())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(anyType)->getX2())); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(anyType)->getY2())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->groupCoordinate(javaRaw(anyType), x, true))); return rectangles->isInside(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->groupCoordinate(javaRaw(anyType), y, false))); }() && (!javaHere(this->releasedGroups)->containsKey(javaRaw(group)) || javaHere(JavaTemps().keep(javaHere(this->releasedGroups)->get(javaRaw(group))))->getZP() < javaHere(anyType)->getZP())))
                        
                                    {
                                    (JavaTemps(), javaHere(this->releasedGroups)->put(javaRaw(group), javaRaw(anyType)));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->releasedGroups)->containsKey(javaRaw(group)));;
}


    auto GDInstructionState::groupPick(std::string group) -> GDGameLayer*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->releasedGroups)->get(javaRaw(group)));;
}


    auto GDInstructionState::endGroupPick(std::string group) -> void{
(JavaTemps(), javaHere(this->releasedGroups)->remove(javaRaw(group)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::deleteGroupPick(std::string group) -> bool{

                        if((JavaTemps(), !javaHere(this->releasedGroups)->containsKey(javaRaw(group))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> picked = (JavaTemps(), javaFresh(javaHere(this->releasedGroups)->get(javaRaw(group))));;
    

                        if((JavaTemps(), !picked->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), picked->setDestroyed(true));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::pickAt(BasicArrayList* layers, int32_t x, int32_t y) -> int32_t{

    JavaFin<RectangleCollisionUtil*> rectangles = (JavaTemps(), javaFresh(RectangleCollisionUtil::getInstance()));;
    

    int32_t selected =  -1;;
    

    int32_t top = Integer.MIN_VALUE;;
    



        
                        for (
    int32_t i = (JavaTemps(), javaHere(layers)->size() -1);i >= 0; i--)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), this->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName)) && (selected < 0 || javaHere(layer)->getZP() > top) && !javaHere(layer)->isDestroyed() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->getXP())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(layer)->hitTop())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(layer)->getX2())); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(layer)->hitBottom())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->groupCoordinate(javaRaw(layer), x, true))); return rectangles->isInside(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->groupCoordinate(javaRaw(layer), y, false))); }()))
                        
                                    {
                                    selected= i;
    
(JavaTemps(), top= javaHere(layer)->getZP());
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return selected;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::selectedLayers(GDSceneGlobals* scene, std::string name, int32_t node) -> JavaArray<GDGameLayer*>{

    JavaFin<ArrayList<GDGameLayer*>*> layers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(this->variables)->collect(scene, name, javaRaw(layers)));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->picks(node)))->restrict(javaRaw(layers)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layers)->toArray(JavaTemps().keep((JavaArray<GDGameLayer*>(0)))));;
}


    auto GDInstructionState::picks(int32_t node) -> GDInstanceSelection*{

                        if((JavaTemps(), !javaHere(this->instancePicks)->containsKey(node)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->instancePicks)->put(node, JavaTemps().keep(JavaNew<GDInstanceSelection>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->instancePicks)->get(node));;
}


    auto GDInstructionState::isPicked(int32_t node, GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->picks(node)))->includes(javaRaw(layer)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::pickedLayer(GDSceneGlobals* scene, std::string name, int32_t node) -> GDGameLayer*{

    JavaFin<ArrayList<GDGameLayer*>*> candidates = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(this->variables)->collect(scene, name, javaRaw(candidates)));
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(candidates)); }))
                            {

                        if((JavaTemps(), this->isPicked(node, javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(layer);

                                    }
                                
}

throw (JavaTemps(), IllegalStateException(JavaTemps().keep(JavaString::valueOf("No selected instance of ") +JavaString::valueOf(name))));
}


    auto GDInstructionState::finishFrame() -> void{
(JavaTemps(), javaHere(this->cancelledDrags)->clear());
    
(JavaTemps(), javaHere(this->relativePointer)->finishFrame());
    
(JavaTemps(), javaHere(this->nearestByNode)->clear());
    

                        for (JavaFin<GDInstanceSelection*> selection : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->instancePicks)->values())); }))
                            {
(JavaTemps(), selection->reset());
    
}

this->touchStarted= false;
    
(JavaTemps(), javaHere(this->touchStarts)->clear());
    
(JavaTemps(), javaHere(this->touchEnds)->clear());
    
(JavaTemps(), javaHere(this->dropped_)->clear());
    
(JavaTemps(), javaHere(this->eventNumbers)->clear());
    
(JavaTemps(), javaHere(this->clickStarts)->clear());
    
(JavaTemps(), javaHere(this->clickEnds)->clear());
    
this->clickedObject= "";
    
this->resumed= false;
    
(JavaTemps(), javaHere(this->pressed)->clear());
    
(JavaTemps(), javaHere(this->released)->clear());
    
(JavaTemps(), javaHere(this->releasedControllers)->clear());
    
(JavaTemps(), javaHere(this->controllerPresses)->clear());
    
(JavaTemps(), javaHere(this->controllerReleases)->clear());
    
this->sceneStarted= false;
    
}


    auto GDInstructionState::setLoopIndex(std::string key, int32_t index) -> void{
(JavaTemps(), javaHere(this->eventNumbers)->put(key, static_cast<double>(index)));
    
}


    auto GDInstructionState::eventNumber(std::string key) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<int32_t>(JavaTemps().keep(javaHere(this->eventNumbers)->getOrDefault(key, 0.0))));;
}


    auto GDInstructionState::structureNumber(std::string array, std::string index, std::string key) -> int32_t{

    std::string path = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(array) +JavaString::valueOf("["))) +JavaString::valueOf(JavaTemps().keep(this->eventNumber(index))))) +JavaString::valueOf("]."))) +JavaString::valueOf(key));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Double.parseDouble(JavaTemps().keep(javaHere(this->structureStrings)->getOrDefault(path, "0"))))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::readText(GDSceneGlobals* scene, GDGlobals* game, std::string expression) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<GDInstructionOperands>(scene, game).get())))->text(expression));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::readColor(GDSceneGlobals* scene, GDGlobals* game, std::string expression) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((-16777216 /*0xff000000*/) | GDRichText::rgb(JavaTemps().keep(this->readText(scene, game, expression))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::readNumber(GDSceneGlobals* scene, GDGlobals* game, std::string expression) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->readDecimal(scene, game, expression))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::readDecimal(GDSceneGlobals* scene, GDGlobals* game, std::string expression) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<GDInstructionOperands>(scene, game).get())))->number(expression));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::repeatExtensionCount(GDSceneGlobals* scene, GDGlobals* game, GDNode* expression, std::string argument) -> int32_t{

    JavaFin<GDInstructionOperands*> operands = (JavaTemps(), javaFresh(JavaNew<GDInstructionOperands>(scene, game).get()));;
    

    JavaArray<Object*> args = (JavaTemps(), JavaString::isEmpty(argument)
                        ?
                                JavaArray<Object*>(1)
                                :

                            JavaArray<Object*>{JavaTemps().keep(JavaBoxes::toObject("")),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(operands->number(argument))))});;
    
(JavaTemps(), javaHere(expression)->processExtensionParams(args, JavaTemps().keep((JavaArray<int32_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<int64_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<float>(JavaTemps().keep(args.javaLength()))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<int32_t>(JavaTemps().keep((javaHere(expression)->getReturnValue()))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::repeatCount(GDSceneGlobals* scene, GDGlobals* game, std::string expression) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<GDInstructionOperands>(scene, game).get())))->number(expression))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::sineMotion(BasicArrayList* layers, std::string behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, int64_t elapsed) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), javaHere(layer)->isDestroyed() || !this->enabled(javaRaw(layer), behavior)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !javaHere(this->oscillations)->containsKey(javaRaw(layer))))
                        
                                    {
                                    
    bool initial = x == 0 && y == 0;;
    
(JavaTemps(), javaHere(this->oscillations)->put(javaRaw(layer), JavaTemps().keep((JavaArray<double>{JavaTemps().keep((initial
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X()
                                :

                            x)),JavaTemps().keep((initial
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y()
                                :

                            y)),phaseX,phaseY}))));
    

                                    }
                                

    JavaArray<double> location = (JavaTemps(), javaHere(this->oscillations)->get(javaRaw(layer)));;
    

    int32_t left = (JavaTemps(), horizontal == 0
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X()
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(location[0] +Math::cos(JavaTemps().keep(Math::toRadians(JavaTemps().keep(location[2])))) *horizontal)))));;
    

    int32_t top = (JavaTemps(), vertical == 0
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y()
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(location[1] +Math::sin(JavaTemps().keep(Math::toRadians(JavaTemps().keep(location[3])))) *vertical)))));;
    
(JavaTemps(), javaHere(layer)->setPosition(left, top, JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
(JavaTemps(), location[2]= javaFresh(javaRemainder(JavaTemps().keep((location[2] +speedX *elapsed *0.001)), 360)));
    
(JavaTemps(), location[3]= javaFresh(javaRemainder(JavaTemps().keep((location[3] +speedY *elapsed *0.001)), 360)));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::attached(GDGameLayer* child, GDGameLayer* base) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->attachments)->containsKey(javaRaw(child)) && javaHere(JavaTemps().keep(javaHere(this->attachments)->get(javaRaw(child))))->base == base && !javaHere(base)->isDestroyed());
}


GDInstructionState::Attachment::Attachment(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::Attachment::Attachment(GDGameLayer* child, GDGameLayer* base) : Attachment(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(child), base));
        }
        
auto GDInstructionState::Attachment::javaConstruct(GDGameLayer* child, GDGameLayer* base) -> void
            {
this->base= base;
    
(JavaTemps(), this->start= javaFresh(javaHere(JavaTemps().keep(javaHere(base)->gdObject))->Angle()));
    
(JavaTemps(), this->baseX= javaFresh(Math::max(0.0001f, JavaTemps().keep(Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(base)->gdObject))->scaleX))))));
    
(JavaTemps(), this->baseY= javaFresh(Math::max(0.0001f, JavaTemps().keep(Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(base)->gdObject))->scaleY))))));
    
this->lastX= this->baseX;
    
this->lastY= this->baseY;
    
(JavaTemps(), this->offset= javaFresh(javaHere(JavaTemps().keep(javaHere(child)->gdObject))->Angle() -this->start));
    
(JavaTemps(), this->dx= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(child)->gdObject))->CenterX())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(base)->gdObject))->CenterX(); }()));
    
(JavaTemps(), this->dy= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(child)->gdObject))->CenterY())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(base)->gdObject))->CenterY(); }()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::Attachment::apply(GDGameLayer* child) -> void{

    int32_t angle = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->base)->gdObject))->Angle());;
    

    double radians = (JavaTemps(), Math::toRadians(angle -this->start));;
    

    double cos = (JavaTemps(), Math::cos(radians));;
    

    double sin = (JavaTemps(), Math::sin(radians));;
    

    float sx = (JavaTemps(), Math::max(0.0001f, JavaTemps().keep(Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->base)->gdObject))->scaleX)))));;
    

    float sy = (JavaTemps(), Math::max(0.0001f, JavaTemps().keep(Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->base)->gdObject))->scaleY)))));;
    

    double dx = (JavaTemps(), this->dx *sx /javaDivisor(javaRaw(this->baseX)));;
    

    double dy = (JavaTemps(), this->dy *sy /javaDivisor(javaRaw(this->baseY)));;
    

                        if(sx != this->lastX || sy != this->lastY)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(child)->gdObject))->scaleX *= sx /javaDivisor(javaRaw(this->lastX)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(child)->gdObject))->scaleY *= sy /javaDivisor(javaRaw(this->lastY)));
    
(JavaTemps(), javaHere(child)->updateSize());
    
this->lastX= sx;
    
this->lastY= sy;
    

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->base)->gdObject))->CenterX())); return javaOrdered2_1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(dx *cos -dy *sin))); }())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(child)->gdObject))->width /2; }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->base)->gdObject))->CenterY())); return javaOrdered2_1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(dx *sin +dy *cos))); }())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(child)->gdObject))->height /2; }())); return javaHere(child)->setPosition(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(child)->getZP())); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(child)->gdObject))->setAngle(javaNumberCast<int16_t>((angle +this->offset)), javaRaw(child)));
    
(JavaTemps(), javaHere(child)->updateGDObject(int32_t(0)));
    
}


    auto GDInstructionState::stick(GDGameLayer* child, GDGameLayer* base) -> void{

                        if(child != base)
                        
                                    {
                                    (JavaTemps(), javaHere(this->attachments)->put(javaRaw(child), JavaTemps().keep(JavaNew<Attachment>(javaRaw(child), base).get())));
    

                                    }
                                
}


    auto GDInstructionState::unstick(GDGameLayer* child) -> void{
(JavaTemps(), javaHere(this->attachments)->remove(javaRaw(child)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::updateAttachments() -> void{

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->attachments))))
                        
                                    {
                                    
                        for (JavaFin<GDGameLayer*> child : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->attachments)->keySet())); }))
                            {

    JavaFin<Attachment*> attachment = (JavaTemps(), javaFresh(javaHere(this->attachments)->get(javaRaw(child))));;
    

                        if((JavaTemps(), !javaHere(child)->isDestroyed() && !javaHere(JavaTemps().keep(attachment->base))->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), attachment->apply(javaRaw(child)));
    

                                    }
                                
}


                                    }
                                
}


    auto GDInstructionState::registerPlacementDepth(GDObject* anyType, int32_t logicalDepth, bool zeroDefault) -> void{

    std::string layer = (JavaTemps(), javaHere(anyType)->gdLayerName);;
    

    int32_t offset = (JavaTemps(), javaHere(anyType)->zOrder -logicalDepth);;
    
(JavaTemps(), javaHere(anyType)->placementDepthBase= offset);
    
(JavaTemps(), javaHere(this->depthOffsets)->put(javaRaw(layer), offset));
    

    int32_t next = (JavaTemps(), zeroDefault
                        ?
                                offset
                                :

                            (javaHere(anyType)->zOrder == Integer.MAX_VALUE
                        ?
                                javaRaw(Integer.MAX_VALUE)
                                :

                            javaHere(anyType)->zOrder +1));;
    

                        if((JavaTemps(), !javaHere(this->creationDepths)->containsKey(javaRaw(layer)) || next > javaHere(this->creationDepths)->get(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->creationDepths)->put(javaRaw(layer), next));
    

                                    }
                                
}


    auto GDInstructionState::layerDepthOffset(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->depthOffsets)->getOrDefault(javaRaw(layer), JavaTemps().keep(JavaString::isEmpty(javaRaw(layer))
                        ?
                                200
                                :

                            0)));;
}


    auto GDInstructionState::creationDepth(std::string layer) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->creationDepths)->getOrDefault(javaRaw(layer), JavaTemps().keep(this->layerDepthOffset(javaRaw(layer)))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::sortByY(GDGameLayer* layer) -> void{

    int32_t depth = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->placementDepthBase +javaHere(layer)->getYP());;
    

                        if((JavaTemps(), depth != javaHere(layer)->getZP()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->zOrder= depth);
    
(JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(javaHere(layer)->getXP()), JavaTemps().keep(javaHere(layer)->getYP()), depth));
    
(JavaTemps(), this->updateDepth(javaRaw(layer)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::updateDepth(GDGameLayer* layer) -> void{

                        if(!this->initialDepthChecked)
                        
                                    {
                                    this->initialDepthPending= true;
    

                                    }
                                
(JavaTemps(), javaHere(this->layerManager)->update(javaRaw(layer)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::initializeDepthOrder() -> void{

    int32_t count = (JavaTemps(), javaHere(this->layerManager)->getSize());;
    

                        if(count == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t previous = Integer.MAX_VALUE;;
    



        
                        for (
    int32_t i = 0;i < count; i++)
        {

                        if(
                                        (JavaTemps(), (dynamic_cast<const AllBinaryLayer*>(JavaTemps().keep(javaHere(this->layerManager)->getLayerAt(i))) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<AllBinaryLayer*> item = (JavaTemps(), javaFresh(javaCast<AllBinaryLayer*>(JavaTemps().keep(javaHere(this->layerManager)->getLayerAt(i)))));;
    

                        if((JavaTemps(), item->getZP() > previous))
                        
                                    {
                                    (JavaTemps(), javaHere(this->layerManager)->update(javaRaw(item)));
    

                                    }
                                
                        else {
                            (JavaTemps(), previous= javaFresh(item->getZP()));
    

                        }
                            

                                    }
                                
}

this->initialDepthChecked= true;
    
this->initialDepthPending= false;
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::update(GDSceneGlobals* scene) -> void{

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->shadows))))
                        
                                    {
                                    
    JavaFin<Iterator<GDShadowClones*>*> trails = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->shadows)->values()))->iterator()));;
    

        while((JavaTemps(), trails->hasNext()))
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(trails->next()))->expired()))
                        
                                    {
                                    (JavaTemps(), trails->remove());
    

                                    }
                                
}


                                    }
                                

                        if(this->initialDepthPending)
                        
                                    {
                                    (JavaTemps(), this->initializeDepthOrder());
    

                                    }
                                
(JavaTemps(), this->resumeDueCalls());
    
(JavaTemps(), javaHere(this->tweens)->update(javaRaw(this->sceneMillis)));
    
(JavaTemps(), this->finishDragReturns());
    

    int64_t now = (JavaTemps(), System.currentTimeMillis());;
    



        
                        for (
    int32_t i = (JavaTemps(), javaHere(this->fades)->size() -1);i >= 0; i--)
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->fades)->get(i)))->step(now)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->fades)->remove(i));
    

                                    }
                                
}


    JavaVar<Response*> response;;
    

        while((JavaTemps(), (response= javaHere(this->responses)->poll()) != 
                                    nullptr)
                                )
        {

                        if((JavaTemps(), response->generation == this->generation))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(scene, JavaTemps().keep(response->destination), JavaTemps().keep(response->body)));
    

                        for (JavaFin<GDNode*> action : javaRange([&] { return javaIterable(JavaTemps().keep(response->continuation)); }))
                            {
(JavaTemps(), javaHere(action)->process());
    
}


                                    }
                                
}

}


GDInstructionState::Fade::Fade(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::Fade::Fade(HashMap<int32_t, GDGlobals::Channel*>* channels, int32_t index, int32_t target, int64_t duration) : Fade(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(channels), index, javaRaw(target), duration));
        }
        
auto GDInstructionState::Fade::javaConstruct(HashMap<int32_t, GDGlobals::Channel*>* channels, int32_t index, int32_t target, int64_t duration) -> void
            {
        (JavaTemps(), this->javaFields());
this->channels= channels;
    
this->index= index;
    
(JavaTemps(), this->channel_= javaFresh(javaHere(channels)->get(index)));
    
(JavaTemps(), this->initial= javaFresh(javaHere(this->channel_)->volume));
    
(JavaTemps(), this->target= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(100, javaRaw(target))))));
    
this->duration= duration;
    
}


    auto GDInstructionState::Fade::step(int64_t now) -> bool{

                        if((JavaTemps(), javaHere(this->channels)->get(javaRaw(this->index)) != this->channel_))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    double ratio = (JavaTemps(), this->duration <= 0
                        ?
                                1
                                :

                            Math::min(1, JavaTemps().keep(Math::max(int32_t(0), now -this->start) /javaDivisor(static_cast<double>(javaRaw(this->duration))))));;
    

    int32_t volume = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->initial +(this->target -this->initial) *ratio))));;
    
(JavaTemps(), javaHere(this->channel_)->setVolume(volume));
    
(JavaTemps(), javaHere(this->channel_)->volumeFraction= 0);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ratio >= 1;
}


    auto GDInstructionState::Fade::javaFields() -> void{
(JavaTemps(), this->start= javaFresh(System.currentTimeMillis()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::channel(GDGlobals* game, int32_t index, std::string action, int32_t volume, double seconds) -> void{

                        if((JavaTemps(), JavaObjects::equals("FadeMusicVolume", javaRaw(action)) || JavaObjects::equals("FadeSoundVolume", javaRaw(action))))
                        
                                    {
                                    
    JavaFin<HashMap<int32_t, GDGlobals::Channel*>*> channels = (JavaTemps(), javaFresh(JavaObjects::equals("FadeSoundVolume", javaRaw(action))
                        ?
                                javaRaw(javaHere(game)->soundChannels)
                                :

                            javaRaw(javaHere(game)->musicChannels)));;
    

                        if((JavaTemps(), !javaHere(channels)->containsKey(index)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t j = (JavaTemps(), javaHere(this->fades)->size() -1);j >= 0; j--)
        {

    JavaFin<Fade*> current = (JavaTemps(), javaFresh(javaHere(this->fades)->get(j)));;
    

                        if((JavaTemps(), javaHere(current)->channels == channels && javaHere(current)->index == index))
                        
                                    {
                                    (JavaTemps(), javaHere(this->fades)->remove(j));
    

                                    }
                                
}


    JavaFin<Fade*> fade = (JavaTemps(), javaFresh(JavaNew<Fade>(javaOrdered(javaRaw(channels)),javaOrdered( index),javaOrdered( volume), javaNumberCast<int64_t>((seconds *1000))).get()));;
    

                        if((JavaTemps(), !fade->step(JavaTemps().keep(System.currentTimeMillis()))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->fades)->add(javaRaw(fade)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool music = (JavaTemps(), JavaObjects::equals("PauseMusicChannel", javaRaw(action)) || JavaObjects::equals("ResumeMusicChannel", javaRaw(action)));;
    

    JavaFin<GDGlobals::Channel*> sound = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((music
                        ?
                                javaRaw(javaHere(game)->musicChannels)
                                :

                            javaRaw(javaHere(game)->soundChannels))))->get(index)));;
    

                        if(sound == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PauseSoundCanal", javaRaw(action)) || JavaObjects::equals("PauseMusicChannel", javaRaw(action))))
                        
                                    {
                                    
                        if((JavaTemps(), !sound->paused))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(sound->player))->stop());
    
(JavaTemps(), sound->paused= true);
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), sound->paused))
                        
                                    {
                                    
    int64_t pausedAt = (JavaTemps(), javaHere(JavaTemps().keep(sound->player))->getMediaTime());;
    

                        if(pausedAt > 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(sound->player))->setMediaTime(pausedAt));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(sound->player))->getPlayerP()))->start());
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(sound->player))->start());
    

                        }
                            
(JavaTemps(), sound->paused= false);
    

                                    }
                                
}


    auto GDInstructionState::effects(GDGameLayer* layer) -> HashMap<std::string, std::string>*{

                        if((JavaTemps(), !javaHere(this->effects_)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->effects_)->put(javaRaw(layer), JavaTemps().keep(JavaNew<HashMap<std::string, std::string>>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->effects_)->get(javaRaw(layer)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::deleteStorage(std::string name, AbeClientInformationInterface* client) -> void{

    JavaFin<JSONPersistance*> storageFile = (JavaTemps(), javaFresh(JavaNew<JSONPersistance>(name).get()));;
    
(JavaTemps(), storageFile->loadAll(client));
    
(JavaTemps(), storageFile->deleteAll(client));
    
(JavaTemps(), this->unloadStorage(name));
    
}


    auto GDInstructionState::unloadStorage(std::string name) -> void{
(JavaTemps(), javaHere(this->storage)->remove(name));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::storeValue(std::string name, JSONObject* record, std::string path, Object* value, AbeClientInformationInterface* client) -> void{

    JavaVar<JSONObject*> parent = record;;
    

    int32_t begin = 0;;
    

    int32_t slash = (JavaTemps(), JavaString::indexOf(path, '/'));;
    

        while(slash >= 0)
        {

    std::string key = (JavaTemps(), JavaString::substring(path, begin, slash));;
    

                        if((JavaTemps(), !parent->has(key)))
                        
                                    {
                                    (JavaTemps(), parent->put(key, JavaTemps().keep(JavaNew<JSONObject>().get())));
    

                                    }
                                
(JavaTemps(), parent= javaFresh(parent->getJSONObject(key)));
    
begin= slash +1;
    
(JavaTemps(), slash= JavaString::indexOf(path, '/', begin));
    
}


    std::string key = (JavaTemps(), JavaString::substring(path, begin));;
    

                        if((JavaTemps(), parent->has(key) && !((dynamic_cast<const JSONObject*>(JavaTemps().keep(parent->get(key))) != nullptr))))
                        
                                    {
                                    (JavaTemps(), parent->put(key, javaRaw(value)));
    

                                    }
                                
                        else {
                            
                        if((JavaTemps(), !parent->has(key)))
                        
                                    {
                                    (JavaTemps(), parent->put(key, JavaTemps().keep(JavaNew<JSONObject>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(parent->getJSONObject(key)))->put("value", javaRaw(value)));
    

                        }
                            
(JavaTemps(), javaHere(JavaTemps().keep((JavaNew<JSONPersistance>(name).get())))->save(client, JavaTemps().keep(JavaString::valueOf(record))));
    
(JavaTemps(), this->refreshStorage(name, record));
    
}


    auto GDInstructionState::refreshStorage(std::string name, JSONObject* record) -> void{

                        if((JavaTemps(), javaHere(this->storage)->containsKey(name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->storage)->put(name, record));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionState::load(std::string name, AbeClientInformationInterface* client, bool cache) -> JSONObject*{

                        if((JavaTemps(), !cache && javaHere(this->storage)->containsKey(name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->storage)->get(name));;

                                    }
                                

    JavaFin<JSONPersistance*> persistence = (JavaTemps(), javaFresh(JavaNew<JSONPersistance>(name).get()));;
    
(JavaTemps(), javaHere(persistence)->loadAll(client));
    

    std::string json = (JavaTemps(), javaHere(persistence)->getJSONAsString());;
    

    JavaFin<JSONObject*> result = (JavaTemps(), javaFresh(JavaString::isEmpty(json)
                        ?
                                JavaNew<JSONObject>().get()
                                :

                            javaCast<JSONObject*>(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<JSONTokener>(json).get())))->nextValue()))));;
    

                        if(cache)
                        
                                    {
                                    (JavaTemps(), javaHere(this->storage)->put(name, javaRaw(result)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(result);
}


GDInstructionState::Response::Response(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionState::Response::Response(int32_t generation, std::string destination, std::string body, JavaArray<GDNode*> continuation) : Response(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(generation, destination, body, continuation));
        }
        
auto GDInstructionState::Response::javaConstruct(int32_t generation, std::string destination, std::string body, JavaArray<GDNode*> continuation) -> void
            {
this->continuation= continuation;
    
this->generation= generation;
    
this->destination= destination;
    
this->body= body;
    
}


    auto GDInstructionState::request(std::string url, std::string body, std::string method, std::string contentType, std::string result, std::string error, JavaArray<GDNode*> continuation) -> void{

    int32_t token = this->generation;;
    

    JavaFin<Thread*> worker = (JavaTemps(), javaFresh(JavaNew<Thread>(JavaTemps().keep([&]() {
    static thread_local GDInstructionState* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local int32_t anonymous0_token{};
    anonymous0_token = token;
    static thread_local std::string anonymous0_url{};
    anonymous0_url = url;
    static thread_local std::string anonymous0_body{};
    anonymous0_body = body;
    static thread_local std::string anonymous0_method{};
    anonymous0_method = method;
    static thread_local std::string anonymous0_contentType{};
    anonymous0_contentType = contentType;
    static thread_local std::string anonymous0_result{};
    anonymous0_result = result;
    static thread_local std::string anonymous0_error{};
    anonymous0_error = error;
    static thread_local JavaArray<GDNode*> anonymous0_continuation{};
    anonymous0_continuation = continuation;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDInstructionState*> outer = anonymousOuter0;
    int32_t token = std::move(anonymous0_token);
    std::string url = std::move(anonymous0_url);
    std::string body = std::move(anonymous0_body);
    std::string method = std::move(anonymous0_method);
    std::string contentType = std::move(anonymous0_contentType);
    std::string result = std::move(anonymous0_result);
    std::string error = std::move(anonymous0_error);
    JavaArray<GDNode*> continuation = std::move(anonymous0_continuation);

    public: void run(){

        try {
            
    JavaFin<HttpURLConnection*> connection = (JavaTemps(), javaFresh(javaCast<HttpURLConnection*>(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<URL>(url).get())))->openConnection()))));;
    

        {
        
        auto finallyFunction_N168732 = [&]() {
            (JavaTemps(), connection->disconnect());
    

        };
        
        struct FinallyGuard_N168732 { decltype(finallyFunction_N168732)& function; bool active; ~FinallyGuard_N168732() noexcept(false) { if (active) function(); } } finallyGuard_N168732{finallyFunction_N168732, true};
        try {
        
        {
            (JavaTemps(), connection->setConnectTimeout(10000));
    
(JavaTemps(), connection->setReadTimeout(15000));
    
(JavaTemps(), connection->setRequestMethod(JavaTemps().keep(JavaString::length(method) == 0
                        ?
                                "GET"
                                :

                            method)));
    
(JavaTemps(), connection->setRequestProperty("Content-Type", JavaTemps().keep(JavaString::length(contentType) == 0
                        ?
                                "application/x-www-form-urlencoded"
                                :

                            contentType)));
    

                        if((JavaTemps(), JavaString::length(body) != 0 && !JavaString::equalsIgnoreCase("GET", JavaTemps().keep(connection->getRequestMethod()))))
                        
                                    {
                                    (JavaTemps(), connection->setDoOutput(true));
    

    JavaFin<OutputStream*> output = (JavaTemps(), javaFresh(connection->getOutputStream()));;
    

        {
        
        auto finallyFunction_N169106 = [&]() {
            (JavaTemps(), output->close());
    

        };
        
        struct FinallyGuard_N169106 { decltype(finallyFunction_N169106)& function; bool active; ~FinallyGuard_N169106() noexcept(false) { if (active) function(); } } finallyGuard_N169106{finallyFunction_N169106, true};
        try {
        
        {
            (JavaTemps(), output->write(JavaTemps().keep(JavaString::getBytes(body, "UTF-8"))));
    

        }

        } catch (...) {
            finallyGuard_N169106.active = false;
            (JavaTemps(), finallyFunction_N169106());
            throw;
        }
        }


                                    }
                                

    JavaFin<InputStream*> input = (JavaTemps(), javaFresh(connection->getInputStream()));;
    

        {
        
        auto finallyFunction_N169243 = [&]() {
            (JavaTemps(), input->close());
    

        };
        
        struct FinallyGuard_N169243 { decltype(finallyFunction_N169243)& function; bool active; ~FinallyGuard_N169243() noexcept(false) { if (active) function(); } } finallyGuard_N169243{finallyFunction_N169243, true};
        try {
        
        {
            
    JavaFin<ByteArrayOutputStream*> data = (JavaTemps(), javaFresh(JavaNew<ByteArrayOutputStream>().get()));;
    

    JavaArray<int8_t> buffer = (JavaTemps(), JavaArray<int8_t>(4096));;
    

    int32_t length= 0;;
    

        while((JavaTemps(), (length= input->read(buffer)) !=  -1))
        {
(JavaTemps(), data->write(buffer, int32_t(0), length));
    
}

(JavaTemps(), javaHere(JavaTemps().keep(outer->responses))->add(JavaTemps().keep(JavaNew<Response>(javaOrdered(token),javaOrdered( javaRaw(result)), JavaTemps().keep(data->toString("UTF-8")), continuation).get())));
    

        }

        } catch (...) {
            finallyGuard_N169243.active = false;
            (JavaTemps(), finallyFunction_N169243());
            throw;
        }
        }


        }

        } catch (...) {
            finallyGuard_N168732.active = false;
            (JavaTemps(), finallyFunction_N168732());
            throw;
        }
        }


                //: 
} catch(Exception& problem_javaThrown)
            { const auto problem_javaHeld = javaCaught(problem_javaThrown); Exception& problem = *problem_javaHeld.get(); (void) problem;
(JavaTemps(), javaHere(JavaTemps().keep(outer->responses))->add(JavaTemps().keep(JavaNew<Response>(javaOrdered(token),javaOrdered( error), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaRaw(problem_javaHeld)))), continuation).get())));
    
}

}

    };
    return JavaNew<Anonymous0>().get();
}()), "GD request").get()));;
    
(JavaTemps(), worker->setDaemon(true));
    
(JavaTemps(), worker->start());
    
}


    auto GDInstructionState::javaFields() -> void{
(JavaTemps(), this->dialogue= javaFresh(JavaNew<GDDialogueTree>().get()));
    
(JavaTemps(), this->layerManager= javaFresh(AllBinaryGameLayerManager::getNullInstance()));
    
(JavaTemps(), this->variables= javaFresh(JavaNew<GDInstructionVariables>().get()));
    
(JavaTemps(), this->quests= javaFresh(JavaNew<GDQuestUI>().get()));
    
(JavaTemps(), this->layerTimeScale= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->cameraZooms= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->dungeonLayers= javaFresh(JavaNew<HashSet<std::string>>().get()));
    
(JavaTemps(), this->cameraAngles= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->cameraX= javaFresh(JavaNew<HashMap<std::string, int32_t>>().get()));
    
(JavaTemps(), this->cameraY= javaFresh(JavaNew<HashMap<std::string, int32_t>>().get()));
    
(JavaTemps(), this->originalColors= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, BasicColor*>>().get()));
    
(JavaTemps(), this->effects_= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, HashMap<std::string, std::string>*>>().get()));
    
(JavaTemps(), this->storage= javaFresh(JavaNew<HashMap<std::string, JSONObject*>>().get()));
    
(JavaTemps(), this->down= javaFresh(JavaNew<HashSet<int32_t>>().get()));
    
(JavaTemps(), this->pressed= javaFresh(JavaNew<HashSet<int32_t>>().get()));
    
(JavaTemps(), this->released= javaFresh(JavaNew<HashSet<int32_t>>().get()));
    
(JavaTemps(), this->releasedControllers= javaFresh(JavaNew<HashSet<int32_t>>().get()));
    
(JavaTemps(), this->voiceRecognition= javaFresh(JavaNew<GDVoiceRecognition>().get()));
    
(JavaTemps(), this->controllerPresses= javaFresh(JavaNew<HashMap<int32_t, HashSet<std::string>*>>().get()));
    
(JavaTemps(), this->controllerReleases= javaFresh(JavaNew<HashMap<int32_t, HashSet<std::string>*>>().get()));
    
(JavaTemps(), this->heldButtons= javaFresh(JavaNew<HashMap<int32_t, HashSet<std::string>*>>().get()));
    
(JavaTemps(), this->controllerDown= javaFresh(JavaNew<HashMap<int32_t, HashSet<int32_t>*>>().get()));
    
(JavaTemps(), this->fades= javaFresh(JavaNew<ArrayList<Fade*>>().get()));
    
(JavaTemps(), this->responses= javaFresh(JavaNew<ConcurrentLinkedQueue<Response*>>().get()));
    
(JavaTemps(), this->heldEvents= javaFresh(JavaNew<HashSet<int32_t>>().get()));
    
(JavaTemps(), this->attracted= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, bool>>().get()));
    
(JavaTemps(), this->curves= javaFresh(JavaNew<GDCurvePath>().get()));
    
(JavaTemps(), this->swipe= javaFresh(JavaNew<Swipe>().get()));
    
(JavaTemps(), this->objectSwipe= javaFresh(JavaNew<Swipe>().get()));
    
(JavaTemps(), this->touchStarts= javaFresh(JavaNew<ArrayList<int32_t>>().get()));
    
(JavaTemps(), this->touchEnds= javaFresh(JavaNew<HashSet<int32_t>>().get()));
    
(JavaTemps(), this->layerListMap= javaFresh(JavaNew<HashMap<std::string, BasicArrayList*>>().get()));
    
(JavaTemps(), this->touchPoints= javaFresh(JavaNew<HashMap<int32_t, GPoint*>>().get()));
    
(JavaTemps(), this->structureStrings= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
this->clickedObject= "";
    
(JavaTemps(), this->pressedPoints= javaFresh(JavaNew<HashMap<int32_t, GPoint*>>().get()));
    
(JavaTemps(), this->clickStarts= javaFresh(JavaNew<ArrayList<GPoint*>>().get()));
    
(JavaTemps(), this->clickEnds= javaFresh(JavaNew<ArrayList<GPoint*>>().get()));
    
(JavaTemps(), this->layersVisible= javaFresh(JavaNew<HashMap<std::string, bool>>().get()));
    
(JavaTemps(), this->disabledBehaviors= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, HashSet<std::string>*>>().get()));
    
(JavaTemps(), this->bombCandidates= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
(JavaTemps(), this->stacks= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, ArrayList<GDGameLayer*>*>>().get()));
    
(JavaTemps(), this->flipNames= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, JavaArray<std::string>>>().get()));
    
(JavaTemps(), this->spritePoints= javaFresh(JavaNew<HashMap<std::string, JavaArray<int32_t>>>().get()));
    
(JavaTemps(), this->reflections= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, HashMap<std::string, GDGameLayer*>*>>().get()));
    
this->pressedButton= 1;
    
this->selectorStart=  -1;
    
(JavaTemps(), this->switches= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, bool>>().get()));
    
(JavaTemps(), this->previousSwitches= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, bool>>().get()));
    
this->selectedTool= "None";
    
(JavaTemps(), this->shadows= javaFresh(JavaNew<HashMap<GDGameLayer*, GDShadowClones*>>().get()));
    
(JavaTemps(), this->panelControls= javaFresh(JavaNew<GDPanelControls>().get()));
    
(JavaTemps(), this->eventForces= javaFresh(JavaNew<GDEventForces>().get()));
    
(JavaTemps(), this->joystickPads= javaFresh(JavaNew<HashMap<GDGameLayer*, GDGameLayer*>>().get()));
    
(JavaTemps(), this->stickAngles= javaFresh(JavaNew<HashMap<GDGameLayer*, double>>().get()));
    
(JavaTemps(), this->touchSticks= javaFresh(JavaNew<HashMap<std::string, BasicArrayList*>>().get()));
    
(JavaTemps(), this->idlePoint= javaFresh(JavaNew<GPoint>(javaOrdered(int32_t(0)),javaOrdered( int32_t(0)), int32_t(0)).get()));
    
(JavaTemps(), this->dialogs= javaFresh(JavaNew<GDSettingsDialog::Values>().get()));
    
(JavaTemps(), this->titleClicks= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
(JavaTemps(), this->orbits= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, HashMap<std::string, Orbit*>*>>().get()));
    
(JavaTemps(), this->sceneFractions= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->eventNumbers= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->drags= javaFresh(JavaNew<HashMap<int32_t, Drag*>>().get()));
    
(JavaTemps(), this->dropped_= javaFresh(JavaNew<HashSet<GDGameLayer*>>().get()));
    
(JavaTemps(), this->dragOrigins= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, DragOrigin*>>().get()));
    
(JavaTemps(), this->dragReturns= javaFresh(JavaNew<HashMap<GDGameLayer*, DragOrigin*>>().get()));
    
(JavaTemps(), this->cancelledDrags= javaFresh(JavaNew<HashSet<GDGameLayer*>>().get()));
    
(JavaTemps(), this->spawners= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, GDObjectSpawner*>>().get()));
    
(JavaTemps(), this->linkMotion= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, GDLinkedGrid::Motion*>>().get()));
    
(JavaTemps(), this->sliderValues= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, double>>().get()));
    
(JavaTemps(), this->sliderMaximum= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, double>>().get()));
    
(JavaTemps(), this->viewControls= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
(JavaTemps(), this->controlPointers= javaFresh(JavaNew<HashMap<int32_t, GDGameLayer*>>().get()));
    
(JavaTemps(), this->strokeLayers= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
(JavaTemps(), this->noise= javaFresh(JavaNew<GDNoise2D>().get()));
    
(JavaTemps(), this->fieldPaths= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, GDFieldPath*>>().get()));
    
(JavaTemps(), this->noiseFrequencies= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->noiseOctaves= javaFresh(JavaNew<HashMap<std::string, int32_t>>().get()));
    
(JavaTemps(), this->noisePersistence= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->noiseLacunarity= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->relativePointer= javaFresh(JavaNew<GDRelativePointer>().get()));
    
this->timeScale= 1;
    
(JavaTemps(), this->saves= javaFresh(JavaNew<GDSceneSave>().get()));
    
(JavaTemps(), this->flock= javaFresh(JavaNew<GDFlock>().get()));
    
(JavaTemps(), this->vibration= javaFresh(JavaNew<GDDeviceVibration>().get()));
    
(JavaTemps(), this->objectTimers= javaFresh(JavaNew<WeakHashMap<GDObject*, HashMap<std::string, ObjectTimer*>*>>().get()));
    
(JavaTemps(), this->tweens= javaFresh(JavaNew<GDPositionTweens>().get()));
    
this->cursorSampleFrame=  -1;
    
(JavaTemps(), this->deferred= javaFresh(JavaNew<ArrayList<DeferredCall*>>().get()));
    
(JavaTemps(), this->timerStarts= javaFresh(JavaNew<HashMap<std::string, int64_t>>().get()));
    
(JavaTemps(), this->pausedTimers= javaFresh(JavaNew<HashMap<std::string, int64_t>>().get()));
    
(JavaTemps(), this->layerRemainders= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->layerDeltas= javaFresh(JavaNew<HashMap<std::string, int64_t>>().get()));
    
(JavaTemps(), this->frameTimes= javaFresh(JavaNew<ArrayDeque<int64_t>>().get()));
    
(JavaTemps(), this->lights= javaFresh(JavaNew<GDLightMap>().get()));
    
(JavaTemps(), this->topDown= javaFresh(JavaNew<GDTopDownMotion>().get()));
    
(JavaTemps(), this->roomCamera= javaFresh(JavaNew<GDRoomCamera>().get()));
    
(JavaTemps(), this->unitSelection= javaFresh(JavaNew<GDRtsSelection>().get()));
    
(JavaTemps(), this->sliderNumbers= javaFresh(JavaNew<HashMap<std::string, double>>().get()));
    
(JavaTemps(), this->paths= javaFresh(JavaNew<GDPathMotion>().get()));
    
(JavaTemps(), this->navigation= javaFresh(JavaNew<GDPathMotion>().get()));
    
(JavaTemps(), this->flashes= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, HashMap<std::string, GDFlash*>*>>().get()));
    
(JavaTemps(), this->platforms= javaFresh(JavaNew<GDPlatformMotion>().get()));
    
(JavaTemps(), this->hedgehog= javaFresh(JavaNew<GDHedgehogMotion>().get()));
    
(JavaTemps(), this->worlds= javaFresh(JavaNew<ArrayList<GDPhysicsWorld*>>(1).get()));
    
(JavaTemps(), this->jointConnectors= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, GDJointConnector*>>().get()));
    
(JavaTemps(), this->worldImages= javaFresh(JavaNew<HashMap<std::string, JavaArray<GDWorldImage*>>>().get()));
    
(JavaTemps(), this->followedViews= javaFresh(JavaNew<HashMap<std::string, JavaArray<double>>>().get()));
    
(JavaTemps(), this->followLimits= javaFresh(JavaNew<HashMap<std::string, JavaArray<int32_t>>>().get()));
    
(JavaTemps(), this->controllerNames= javaFresh(JavaNew<HashMap<int32_t, std::string>>().get()));
    
(JavaTemps(), this->controllerButtons= javaFresh(JavaNew<HashMap<int32_t, HashMap<std::string, std::string>*>>().get()));
    
(JavaTemps(), this->lastButtonIds= javaFresh(JavaNew<HashMap<int32_t, int32_t>>().get()));
    
(JavaTemps(), this->stickPositions= javaFresh(JavaNew<HashMap<int32_t, JavaArray<float>>>().get()));
    
(JavaTemps(), this->releasedGroups= javaFresh(JavaNew<HashMap<std::string, GDGameLayer*>>().get()));
    
(JavaTemps(), this->linkedPresses= javaFresh(JavaNew<ArrayDeque<LinkedPress*>>().get()));
    
(JavaTemps(), this->nearestByNode= javaFresh(JavaNew<HashMap<int32_t, GDGameLayer*>>().get()));
    
(JavaTemps(), this->instanceRandom= javaFresh(JavaNew<Random>().get()));
    
(JavaTemps(), this->instancePicks= javaFresh(JavaNew<HashMap<int32_t, GDInstanceSelection*>>().get()));
    
(JavaTemps(), this->oscillations= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, JavaArray<double>>>().get()));
    
(JavaTemps(), this->attachments= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, Attachment*>>().get()));
    
(JavaTemps(), this->depthOffsets= javaFresh(JavaNew<HashMap<std::string, int32_t>>().get()));
    
(JavaTemps(), this->creationDepths= javaFresh(JavaNew<HashMap<std::string, int32_t>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_CPP

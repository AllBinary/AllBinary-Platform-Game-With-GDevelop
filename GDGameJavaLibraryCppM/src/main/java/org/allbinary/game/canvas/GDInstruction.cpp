
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDInstruction.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/reflect/Field.h"
            #include "java/lang/NoSuchFieldException.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/NumberFormatException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Float.h"
        
            #include "java/lang/Double.h"
        
            #include "java/lang/Runnable.h"
        
#include <java/lang/reflect/Array.h>

      
#include <java/lang/reflect/Field.h>

      
#include <java/lang/reflect/Modifier.h>

      
#include <org/allbinary/game/configuration/persistance/GDStructure.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/IdentityHashMap.h>

      
#include <java/util/Map.h>

      
#include <java/util/ArrayList.h>

      
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDMarchingField.h>

      
#include <org/allbinary/game/layer/GDRectanglePath.h>

      
#include <org/allbinary/game/layer/GDStrokeSurface.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
#include <javax/microedition/lcdui/Image.h>

      
#include <org/allbinary/game/layer/GDRenderView.h>

      
#include <org/allbinary/game/layer/GDChatBubble.h>

      
#include <org/allbinary/game/layer/GDRichText.h>

      
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>

      
#include <org/allbinary/game/layer/SoftJoystickInterface.h>

      
#include <org/allbinary/game/layout/GDNode.h>

      
#include <org/allbinary/game/layout/GDScreenshot.h>

      
#include <org/allbinary/game/layout/GDPointer.h>

      
#include <org/allbinary/game/layout/GDConfig.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/input/motion/button/TouchScreenFactory.h>

      
#include <org/allbinary/input/motion/button/TouchScreenTypesFactory.h>

      
#include <org/allbinary/graphics/color/BasicColorUtil.h>

      
#include <org/allbinary/graphics/color/SmallBasicColorCacheFactory.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/json/me/JSONArray.h>

      
#include <org/json/me/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#elif __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#elif __has_include("GDGameInputProcessor.h")
#include "GDGameInputProcessor.h"
#endif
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
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#elif __has_include("GDTextInputFocus.h")
#include "GDTextInputFocus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#elif __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRecolorizer.h")
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#elif __has_include("GDRecolorizer.h")
#include "GDRecolorizer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneSave.h")
#include "org/allbinary/game/canvas/GDSceneSave.h"
#elif __has_include("GDSceneSave.h")
#include "GDSceneSave.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlashTransition.h")
#include "org/allbinary/game/canvas/GDFlashTransition.h"
#elif __has_include("GDFlashTransition.h")
#include "GDFlashTransition.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDialogueBox.h")
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#elif __has_include("GDDialogueBox.h")
#include "GDDialogueBox.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDWeaponHud.h")
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#elif __has_include("GDWeaponHud.h")
#include "GDWeaponHud.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDUpgradePicker.h")
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#elif __has_include("GDUpgradePicker.h")
#include "GDUpgradePicker.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShopDialog.h")
#include "org/allbinary/game/canvas/GDShopDialog.h"
#elif __has_include("GDShopDialog.h")
#include "GDShopDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#elif __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#elif __has_include("GDDirectories.h")
#include "GDDirectories.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDAbsorbus.h")
#include "org/allbinary/game/canvas/GDAbsorbus.h"
#elif __has_include("GDAbsorbus.h")
#include "GDAbsorbus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDJointConnector.h")
#include "org/allbinary/game/canvas/GDJointConnector.h"
#elif __has_include("GDJointConnector.h")
#include "GDJointConnector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDungeonGenerator.h")
#include "org/allbinary/game/canvas/GDDungeonGenerator.h"
#elif __has_include("GDDungeonGenerator.h")
#include "GDDungeonGenerator.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameOverDialog.h")
#include "org/allbinary/game/canvas/GDGameOverDialog.h"
#elif __has_include("GDGameOverDialog.h")
#include "GDGameOverDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCharacterSelector.h")
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#elif __has_include("GDCharacterSelector.h")
#include "GDCharacterSelector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTitleMenu.h")
#include "org/allbinary/game/canvas/GDTitleMenu.h"
#elif __has_include("GDTitleMenu.h")
#include "GDTitleMenu.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#elif __has_include("GDInstanceSelection.h")
#include "GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#elif __has_include("GDLinkedGrid.h")
#include "GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionExpression.h")
#include "org/allbinary/game/canvas/GDExtensionExpression.h"
#elif __has_include("GDExtensionExpression.h")
#include "GDExtensionExpression.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#elif __has_include("GDFieldPath.h")
#include "GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlash.h")
#include "org/allbinary/game/canvas/GDFlash.h"
#elif __has_include("GDFlash.h")
#include "GDFlash.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGamepadTester.h")
#include "org/allbinary/game/canvas/GDGamepadTester.h"
#elif __has_include("GDGamepadTester.h")
#include "GDGamepadTester.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDObjectSpawner.h")
#include "org/allbinary/game/canvas/GDObjectSpawner.h"
#elif __has_include("GDObjectSpawner.h")
#include "GDObjectSpawner.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#elif __has_include("GDPhysicsWorld.h")
#include "GDPhysicsWorld.h"
#endif
//#include "org/allbinary/game/canvas/RayMask.h"
// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 

GDInstruction::GDInstruction(JavaBlank javaBlank) : GDInstructionOperands(javaBlank) {
            (void) javaBlank;
        }

        decltype(GDInstruction::NO_PICK) GDInstruction::NO_PICK __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<GDGameLayer*>(0));

GDInstruction::GDInstruction(GDSceneGlobals* scene, GDGlobals* game, JavaArray<BasicArrayList*> channels, std::string type, bool inverted, JavaArray<std::string> parameters) : GDInstruction(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(scene, game, channels, type, inverted, parameters));
        }
        
auto GDInstruction::javaConstruct(GDSceneGlobals* scene, GDGlobals* game, JavaArray<BasicArrayList*> channels, std::string type, bool inverted, JavaArray<std::string> parameters) -> void
            {
        (JavaTemps(), JavaSuper<GDInstructionOperands>{this, scene, game});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
this->type= type;
    

                        if((JavaTemps(), JavaObjects::equals("DialogueTree::KeyPressed", type) || JavaObjects::equals("DialogueTree::KeyReleased", type) || JavaObjects::equals("KeyFromTextPressed", type) || JavaObjects::equals("KeyFromTextReleased", type) || JavaObjects::equals("AnyKeyPressed", type) || JavaObjects::equals("AnyKeyReleased", type)))
                        
                                    {
                                    (JavaTemps(), GDGameInputProcessor::registerLetterInput(scene));
    

                                    }
                                
this->inverted= inverted;
    
this->channels= channels;
    
this->parameters= parameters;
    
}


    auto GDInstruction::isSubmitted(GDGameLayer* layer) -> bool{

    int32_t submissions = (JavaTemps(), javaHere(JavaTemps().keep(GDTextInputFocus::getInstance()))->submissions(javaRaw(layer)));;
    

    bool submitted = submissions > this->seenSubmissions;;
    
this->seenSubmissions= submissions;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return submitted;
}

auto GDInstruction::NO_ORBIT_owner() -> JavaVar<GDInstructionState::Orbit*>& { static JavaOnce<JavaVar<GDInstructionState::Orbit*>> value; return value.get([](JavaVar<GDInstructionState::Orbit*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDInstructionState::Orbit>().get())); }); }
/*final*/JavaFin<GDInstructionState::Orbit*> GDInstruction::NO_ORBIT = std::move(GDInstruction::NO_ORBIT_owner());

    auto GDInstruction::withDungeonObject(std::string name, std::string image, GDExtensionObjectList* binding) -> GDInstruction*{
(JavaTemps(), javaHere(this->dungeonImages)->put(name, javaRaw(image)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->withNamedObject(name, binding));;
}

decltype(GDInstruction::NO_RECOLOR_IMAGES) GDInstruction::NO_RECOLOR_IMAGES __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<JavaArray<GDWorldImage*>>(0, JavaTemps().keep(JavaArray<GDWorldImage*>(0))));
decltype(GDInstruction::NO_RECOLOR_NAMES) GDInstruction::NO_RECOLOR_NAMES __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<JavaArray<std::string>>(0, JavaTemps().keep(JavaArray<std::string>(0))));

    auto GDInstruction::withRecolorFrames(JavaArray<JavaArray<std::string>> names) -> GDInstruction*{
this->recolorNames= names;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::recolor(GDGameLayer* layer) -> void{

                        if((JavaTemps(), this->recolorImages.javaLength() == 0))
                        
                                    {
                                    
                        if((JavaTemps(), this->recolorNames.javaLength() == 0))
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException(JavaTemps().keep(JavaString::valueOf("Missing Recolorizer frames ") +JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name)))));

                                    }
                                

    JavaArray<JavaArray<GDWorldImage*>> images = (JavaTemps(), JavaArray<JavaArray<GDWorldImage*>>(JavaTemps().keep(this->recolorNames.javaLength())));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->recolorNames.javaLength()); i++)
        {

    JavaArray<std::string> names = (JavaTemps(), this->recolorNames[i]);;
    

                        if((JavaTemps(), names.javaLength() == 0))
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException(JavaTemps().keep(JavaString::valueOf("Empty Recolorizer animation ") +JavaString::valueOf(i))));

                                    }
                                
(JavaTemps(), images[i]= javaFresh(JavaArray<GDWorldImage*>(JavaTemps().keep(names.javaLength()))));
    



        
                        for (
    int32_t j = 0;(JavaTemps(), j < names.javaLength()); j++)
        {
(JavaTemps(), images[i][j]= javaFresh(javaHere(this->state)->worldImage(JavaTemps().keep(names[j]))[0]));
    
}

}

this->recolorImages= images;
    

                                    }
                                

    int32_t from = (JavaTemps(), GDInstruction::tintColor(JavaTemps().keep(this->s(2))));;
    

    int32_t to = (JavaTemps(), JavaString::contains(JavaTemps().keep(this->p(3)), "RandomColor::")
                        ?
                                javaHere(this->util)->Random(0xffffff)
                                :

                            GDInstruction::tintColor(JavaTemps().keep(this->s(3))));;
    
(JavaTemps(), javaHere(layer)->recolorizer= javaFresh(JavaNew<GDRecolorizer>{JavaTemps().keep(javaHere(layer)->recolorizer),javaOrdered( javaRaw(this->recolorImages)), JavaTemps().keep(JavaNew<GDRecolorizer::Rule>{javaOrdered(javaRaw(from)),javaOrdered( javaRaw(to)), JavaTemps().keep(this->n(4)), JavaTemps().keep(this->n(5)), JavaTemps().keep(this->n(6))}.get())}.get()));
    
}


    auto GDInstruction::withSliceSource(std::string name, std::string resource) -> GDInstruction*{
(JavaTemps(), javaHere(this->sliceImages)->put(name, resource));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::sliceObjects(JavaArray<GDGameLayer*> picked) -> bool{

    JavaFin<GDExtensionObjectList*> factory = (JavaTemps(), javaFresh(javaHere(this->namedObjects)->get(JavaTemps().keep(this->p(2)))));;
    

                        if(factory == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> source = (JavaTemps(), javaFresh(this->sourceLayer(javaRaw(this->selection))));;
    

                        if((JavaTemps(), source == 
                                    nullptr
                                 || !javaHere(source)->isVisible()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    std::string path = (JavaTemps(), javaHere(this->sliceImages)->get(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->gdObject))->name)));;
    

                        if((JavaTemps(), (path).empty() || JavaString::isEmpty(javaRaw(path))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<Image*> image = (JavaTemps(), javaFresh(GDWorldImage::load(javaRaw(path))));;
    

    int32_t width = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->gdObject))->width);;
    

    int32_t height = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->gdObject))->height);;
    

    int32_t columns = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))));;
    

    int32_t rows = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(6)))
                        ?
                                4
                                :

                            6)))))));;
    

    int32_t dx = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::round(JavaTemps().keep(static_cast<float>(width) /javaDivisor(columns))))));;
    

    int32_t dy = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::round(JavaTemps().keep(static_cast<float>(height) /javaDivisor(rows))))));;
    

    JavaArray<int32_t> pixels = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(javaHere(image)->getWidth() *javaHere(image)->getHeight())));;
    
(JavaTemps(), javaHere(image)->getRGB(pixels, int32_t(0), JavaTemps().keep(javaHere(image)->getWidth()), int32_t(0), int32_t(0), JavaTemps().keep(javaHere(image)->getWidth()), JavaTemps().keep(javaHere(image)->getHeight())));
    

    JavaArray<GDWorldImage*> surface = (JavaTemps(), JavaArray<GDWorldImage*>{
                                                            JavaTemps().keep(JavaNew<GDWorldImage>(JavaTemps().keep(Image::createRGBImage(JavaTemps().keep((JavaArray<int32_t>{(-1 /*0xffffffff*/)})), 1, 1, true))).get())
                                                        });;
    

    bool created = false;;
    



        
                        for (
    int32_t y = 0;y < height; y += dy)
        {

    int32_t h = (JavaTemps(), Math::min(height -y, dy));;
    

    int32_t scan = (JavaTemps(), (y +h /2) *javaHere(image)->getHeight() /javaDivisor(height) *javaHere(image)->getWidth());;
    



        
                        for (
    int32_t x = 0;x < width; x += dx)
        {

    int32_t w = (JavaTemps(), Math::min(width -x, dx));;
    

    int32_t pixel = (JavaTemps(), pixels[scan +(x +w /2) *javaHere(image)->getWidth() /javaDivisor(width)]);;
    

                        if((JavaTemps(), (pixel>> JavaUnsignedShift() >>24) == 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDGameLayer*> part = (JavaTemps(), javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->gdObject))->X() +x)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->gdObject))->Y() +y)); return javaHere(factory)->create(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->gdObject))->gdLayerName)); }()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(part->gdObject))->updateSize(w, h));
    
(JavaTemps(), part->updateSize());
    
(JavaTemps(), part->worldImage= surface);
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(part->gdObject)); return javaHere(javaOrdered1)->basicColor= javaHere(this->util)->createTint(pixel); }());
    
(JavaTemps(), part->setBasicColor(JavaTemps().keep(javaHere(JavaTemps().keep(part->gdObject))->basicColor)));
    
(JavaTemps(), javaHere(JavaTemps().keep(part->linkedGDGameLayerList))->add(javaRaw(source)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->linkedGDGameLayerList))->add(javaRaw(part)));
    
(JavaTemps(), this->pick(picked, javaRaw(part)));
    
created= true;
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return created;
}


    auto GDInstruction::withNamedObject(std::string name, GDExtensionObjectList* binding) -> GDInstruction*{
(JavaTemps(), javaHere(this->namedObjects)->put(name, binding));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withMaskAnchor(double x, double y) -> GDInstruction*{
this->maskAnchorX= x;
    
this->maskAnchorY= y;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCreateSource(JavaArray<GDGameLayer*> context) -> GDInstruction*{
this->createSource= context;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCollisionActionContext(JavaArray<GDGameLayer*> context, int32_t secondOffset) -> GDInstruction*{
this->collisionContext= context;
    
this->collisionActionOffset= secondOffset;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCollisionTargets(int32_t node, JavaArray<GDGameLayer*> context) -> GDInstruction*{
this->targetCollision= node;
    
this->collisionContext= context;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withChoices(std::string name, JavaArray<int32_t> bounds) -> GDInstruction*{
this->choiceName= name;
    
this->choiceBounds= bounds;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withDrawingStyle() -> GDInstruction*{
this->drawingStyle= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withSelectionBox(GDExtensionObjectList* binding, int32_t color) -> GDInstruction*{
this->selectionBoxes= 
                                                {
                                                    binding
                                                };
    
this->boxColor= color;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::gridCell() -> bool{

    bool snap = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "TileMapTools::SnapOnTile"));;
    

    bool remove = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "TileMapTools::RemoveTileAtObject"));;
    

    int32_t cursorIndex = snap || remove
                        ?
                                1
                                :

                            3;;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(cursorIndex))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<ArrayList<GDGameLayer*>*> maps = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(cursorIndex +1)), javaRaw(maps)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(maps)) || JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> map = (JavaTemps(), javaFresh(maps->get(int32_t(0))));;
    

    JavaFin<GDGameLayer*> cursor = (JavaTemps(), javaFresh(this->sourceLayer(javaRaw(this->selection))));;
    

    int32_t cell = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(map)->grid))->at(javaRaw(map), javaRaw(cursor)));;
    

                        if(snap)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(map)->grid))->snap(javaRaw(map), javaRaw(cursor), javaRaw(cell)));
    

                                    }
                                
                             else 
                        if(remove)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(map)->grid))->set(javaRaw(map), javaRaw(cell),  -1));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "TileMapTools::TileIdAtObject")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (cell >= 0 && this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(map)->grid))->id(javaRaw(cell))), 1)));

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(map)->grid))->set(javaRaw(map), javaRaw(cell), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(map)->grid))->id(javaRaw(cell))), 1))))));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::withMotionSetting(double initial) -> GDInstruction*{
this->initialMotionSetting= initial;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withRoomView() -> GDInstruction*{
this->roomView= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withFloodTiles(GDExtensionObjectList* tiles) -> GDInstruction*{
this->floodTiles= 
                                                {
                                                    tiles
                                                };
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withBubbleText(GDExtensionObjectList* binding, std::string initial) -> GDInstruction*{

    int32_t count = (JavaTemps(), this->bubbleText.javaLength());;
    

    JavaArray<GDExtensionObjectList*> labels = (JavaTemps(), JavaArray<GDExtensionObjectList*>(count +1));;
    

    JavaArray<std::string> initialValues = (JavaTemps(), JavaArray<std::string>(count +1));;
    
(JavaTemps(), System.arraycopy(javaRaw(this->bubbleText), int32_t(0), labels, int32_t(0), count));
    
(JavaTemps(), System.arraycopy(javaRaw(this->bubbleInitial), int32_t(0), initialValues, int32_t(0), count));
    
(JavaTemps(), labels[count]= binding);
    
(JavaTemps(), initialValues[count]= initial);
    
this->bubbleText= labels;
    
this->bubbleInitial= initialValues;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withBubbleColor(std::string background, std::string tag) -> GDInstruction*{
(JavaTemps(), this->bubble= javaFresh(JavaNew<GDChatBubble>(background, tag).get()));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::bubbleString(int32_t index) -> std::string{

                        if((JavaTemps(), index >= this->bubbleText.javaLength()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDExtensionObjectList*> label = (JavaTemps(), javaFresh(this->bubbleText[index]));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(label->instances))->size() == 0))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); return label->create(std::move(javaOrdered1), int32_t(0), int32_t(0), JavaTemps().keep(this->s(5))); }()));;
    
(JavaTemps(), javaHere(layer)->setText(JavaTemps().keep(this->bubbleInitial[index])));
    

                                    }
                                

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(JavaTemps().keep(label->instances))->get(int32_t(0))))));;
    

                        if(index == 0)
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->chatBubble= this->bubble);
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->bubble)->nameLayer(javaRaw(layer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setX( JavaTemps().keep(-javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width -32)));
    
(JavaTemps(), javaHere(layer)->updatePosition());
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->Text());;
}


    auto GDInstruction::withSatellite(GDExtensionObjectList* binding) -> GDInstruction*{
(JavaTemps(), javaHere(this->creationBindings)->add(binding));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withOrbit(double quantity, double speed, double radiusX, double radiusY, double spin, double offset, double depth, bool fillGap) -> GDInstruction*{

    JavaFin<GDInstructionState::Orbit*> defaults = (JavaTemps(), javaFresh(JavaNew<GDInstructionState::Orbit>().get()));;
    
(JavaTemps(), javaHere(defaults)->quantity= quantity);
    
(JavaTemps(), javaHere(defaults)->speed= speed);
    
(JavaTemps(), javaHere(defaults)->radiusX= radiusX);
    
(JavaTemps(), javaHere(defaults)->radiusY= radiusY);
    
(JavaTemps(), javaHere(defaults)->spin= spin);
    
(JavaTemps(), javaHere(defaults)->angle= offset);
    
(JavaTemps(), javaHere(defaults)->depth= javaNumberCast<int32_t>(depth));
    
(JavaTemps(), javaHere(defaults)->fillGap= fillGap);
    
this->orbitDefaults= defaults;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::orbit(GDGameLayer* layer) -> void{

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->orbits))->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->orbits))->put(javaRaw(layer), JavaTemps().keep(JavaNew<HashMap<std::string, GDInstructionState::Orbit*>>().get())));
    

                                    }
                                

    JavaFin<HashMap<std::string, GDInstructionState::Orbit*>*> behaviors = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->orbits))->get(javaRaw(layer))));;
    

    std::string name = (JavaTemps(), this->p(1));;
    

                        if((JavaTemps(), !behaviors->containsKey(name)))
                        
                                    {
                                    
    JavaFin<GDInstructionState::Orbit*> defaults = this->orbitDefaults;;
    

    JavaFin<GDInstructionState::Orbit*> initial = (JavaTemps(), javaFresh(JavaNew<GDInstructionState::Orbit>().get()));;
    
(JavaTemps(), javaHere(initial)->quantity= javaFresh(javaHere(defaults)->quantity));
    
(JavaTemps(), javaHere(initial)->speed= javaFresh(javaHere(defaults)->speed));
    
(JavaTemps(), javaHere(initial)->radiusX= javaFresh(javaHere(defaults)->radiusX));
    
(JavaTemps(), javaHere(initial)->radiusY= javaFresh(javaHere(defaults)->radiusY));
    
(JavaTemps(), javaHere(initial)->spin= javaFresh(javaHere(defaults)->spin));
    
(JavaTemps(), javaHere(initial)->angle= javaFresh(javaHere(defaults)->angle));
    
(JavaTemps(), javaHere(initial)->depth= javaFresh(javaHere(defaults)->depth));
    
(JavaTemps(), javaHere(initial)->fillGap= javaFresh(javaHere(defaults)->fillGap));
    
(JavaTemps(), behaviors->put(name, javaRaw(initial)));
    

                                    }
                                

    JavaFin<GDInstructionState::Orbit*> orbit = (JavaTemps(), javaFresh(behaviors->get(name)));;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2))), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"SetRadiusX", "SetRadiusY", "SetQuantity", "SetOrbitAngularSpeed", "SetSpiningSpeed", "AnimateOrbitingObjects"}; return labels; }))) {
            case 0 /* SetRadiusX */: {(JavaTemps(), orbit->radiusX= javaFresh(this->adjusted(JavaTemps().keep(orbit->radiusX), 2)));
    
break;

                    
}
case 1 /* SetRadiusY */: {(JavaTemps(), orbit->radiusY= javaFresh(this->adjusted(JavaTemps().keep(orbit->radiusY), 2)));
    
break;

                    
}
case 2 /* SetQuantity */: {(JavaTemps(), orbit->quantity= javaFresh(this->adjusted(JavaTemps().keep(orbit->quantity), 2)));
    
break;

                    
}
case 3 /* SetOrbitAngularSpeed */: {(JavaTemps(), orbit->speed= javaFresh(this->adjusted(JavaTemps().keep(orbit->speed), 2)));
    
break;

                    
}
case 4 /* SetSpiningSpeed */: {(JavaTemps(), orbit->spin= javaFresh(this->adjusted(JavaTemps().keep(orbit->spin), 2)));
    
break;

                    
}
case 5 /* AnimateOrbitingObjects */: {
                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->creationBindings))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->creationBindings)->get(int32_t(0)))); return orbit->animate(std::move(javaOrdered1), javaRaw(layer), std::move(javaOrdered2), JavaTemps().keep(javaHere(this->util)->TimeDelta())); }());
    

                                    }
                                
break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(javaRaw(this->type)));
}

        }       
        
    
}


    auto GDInstruction::withJoystick(GDExtensionObjectList* binding) -> GDInstruction*{
(JavaTemps(), javaHere(this->creationBindings)->add(binding));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withPoint(int32_t x, int32_t y) -> GDInstruction*{
this->pointOffsetX= x;
    
this->pointOffsetY= y;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withInstanceFilters(int32_t outputNode, JavaArray<int32_t> inputs) -> GDInstruction*{

                        if(outputNode >= 0)
                        
                                    {
                                    this->resultNode= outputNode;
    

                                    }
                                

                        if((JavaTemps(), this->instanceFilters.javaLength() == 0))
                        
                                    {
                                    this->instanceFilters= inputs;
    

                                    }
                                
                             else 
                        if((JavaTemps(), inputs.javaLength() > 0))
                        
                                    {
                                    
    JavaArray<int32_t> combined = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(this->instanceFilters.javaLength() +inputs.javaLength())));;
    
(JavaTemps(), System.arraycopy(javaRaw(this->instanceFilters), int32_t(0), combined, int32_t(0), JavaTemps().keep(this->instanceFilters.javaLength())));
    
(JavaTemps(), System.arraycopy(inputs, int32_t(0), combined, JavaTemps().keep(this->instanceFilters.javaLength()), JavaTemps().keep(inputs.javaLength())));
    
this->instanceFilters= combined;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withPositionFilter(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted) -> GDInstruction*{
(JavaTemps(), this->addPositionFilter(javaRaw(target), horizontal, op, threshold, inverted));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::parameterCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->parameters.javaLength());
}


    auto GDInstruction::p(int32_t index) -> std::string{

    std::string value = (JavaTemps(), index < this->parameters.javaLength()
                        ?
                                javaRaw(this->parameters[index])
                                :

                            "");;
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(value)) && index < this->behaviorDefaults.javaLength()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->behaviorDefaults[index]);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::n(int32_t index) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->number(JavaTemps().keep(this->p(index))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::s(int32_t index) -> std::string{

    std::string expression = (JavaTemps(), this->p(index));;
    

                        if((JavaTemps(), (JavaString::startsWith(javaRaw(expression), "ObjectVarToJSON(") || JavaString::startsWith(javaRaw(expression), "this.gdUtil.ObjectVarToJSON(")) && JavaString::endsWith(javaRaw(expression), ")")))
                        
                                    {
                                    
    int32_t comma = (JavaTemps(), JavaString::indexOf(javaRaw(expression), ','));;
    

                        if(comma > 0)
                        
                                    {
                                    
    std::string source = (JavaTemps(), this->structurePath(JavaTemps().keep(JavaString::substring(javaRaw(expression), JavaTemps().keep(JavaString::indexOf(javaRaw(expression), '(') +1), comma))));;
    

    std::string path = (JavaTemps(), this->structurePath(JavaTemps().keep(JavaString::substring(javaRaw(expression), comma +1, JavaTemps().keep(JavaString::length(javaRaw(expression)) -1)))));;
    

    JavaFin<ArrayList<GDGameLayer*>*> layers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(javaRaw(source), javaRaw(layers)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(layers))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(layers))))->gdObject));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(anyType), javaRaw(path))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<JSONArray*> wrapper = (JavaTemps(), javaFresh(JavaNew<JSONArray>().get()));;
    
(JavaTemps(), javaHere(wrapper)->put(JavaTemps().keep(this->storageJson(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(anyType), javaRaw(path)))))));
    

    std::string encoded = (JavaTemps(), JavaString::valueOf(javaRaw(wrapper)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(encoded, 1, JavaTemps().keep(JavaString::length(encoded) -1)));;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), (JavaString::startsWith(javaRaw(expression), "GlobalVarToJSON(") || JavaString::startsWith(javaRaw(expression), "this.gdUtil.GlobalVarToJSON(")) && JavaString::endsWith(javaRaw(expression), ")")))
                        
                                    {
                                    
    std::string path = (JavaTemps(), this->structurePath(JavaTemps().keep(JavaString::substring(javaRaw(expression), JavaTemps().keep(JavaString::indexOf(javaRaw(expression), '(') +1), JavaTemps().keep(JavaString::length(javaRaw(expression)) -1)))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->variables)->has(javaRaw(this->game), javaRaw(path))
                        ?
                                GDInstructionOperands::stringValue(JavaTemps().keep(this->storageJson(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->game), javaRaw(path))))))
                                :

                            "");;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->text(javaRaw(expression)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::executeAwaited(JavaArray<GDNode*> continuation) -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(int32_t(0)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->p(4))); return javaHere(this->state)->request(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->p(5)), continuation); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::execute() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->execute( -1, javaRaw(GDInstruction::NO_PICK)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::executeIndex(int32_t index) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->execute(index, javaRaw(GDInstruction::NO_PICK)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::executePicked(JavaArray<GDGameLayer*> picked) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->execute( -1, picked));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::executeLinkSource(JavaArray<GDGameLayer*> picked, int32_t slot) -> bool{

                        if((JavaTemps(), slot < 0 || slot >= picked.javaLength() || picked[slot] == 
                                    nullptr
                                 || javaHere(JavaTemps().keep(picked[slot]))->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->execute( -1, JavaTemps().keep((JavaArray<GDGameLayer*>
                                                {
                                                    JavaTemps().keep(picked[slot])
                                                }))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::linkCreated(GDGameLayer* created, GDGameLayer* source) -> bool{

                        if((JavaTemps(), created == 
                                    nullptr
                                 || source == 
                                    nullptr
                                 || javaHere(created)->isDestroyed() || javaHere(source)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), GDInstruction::link(javaRaw(created), javaRaw(source)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::scaleCreatedText(JavaArray<GDGameLayer*> created) -> bool{
this->context= GDInstruction::NO_PICK;
    
(JavaTemps(), javaHere(this->selection)->clear());
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(created)); }))
                            {

                        if((JavaTemps(), layer != 
                                    nullptr
                                 && !javaHere(layer)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->add(javaRaw(layer)));
    

                                    }
                                
}




        
                        for (
    this->selected= 0; (JavaTemps(), this->selected < javaHere(this->selection)->size()); this->selected++)
        {
(JavaTemps(), this->change(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected)))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->selection)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::executeExtension(JavaArray<std::string> names, JavaArray<Object*> objects, JavaArray<int32_t> ints, JavaArray<int64_t> longs, JavaArray<float> floats) -> bool{
(JavaTemps(), javaHere(this->arguments)->clear());
    

    int32_t first = (JavaTemps(), names.javaLength() > 0 && JavaString::isEmpty(JavaTemps().keep(names[0]))
                        ?
                                1
                                :

                            0);;
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "BuiltinAsync::ResolveAsyncEventsFunction")))
                        
                                    {
                                    
                        if((JavaTemps(), first == 1 && !cppDesktopNull(objects) && objects.javaLength() > 0 && 
                                    (dynamic_cast<const Runnable*>(JavaTemps().keep(objects[0])) != nullptr))
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<Runnable*>(JavaTemps().keep(objects[0])))))->run());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



        
                        for (
    int32_t i = first;(JavaTemps(), i < names.javaLength()); i++)
        {

                        if((JavaTemps(), !cppDesktopNull(objects) && i < objects.javaLength() && objects[i] != 
                                    nullptr)
                                )
                        
                                    {
                                    
    JavaFin<Object*> argument = (JavaTemps(), javaFresh(objects[i]));;
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "CopyArgumentToVariable2") && javaHere(JavaTemps().keep(javaHere(argument)->getClass()))->isArray()))
                        
                                    {
                                    
    int32_t length = (JavaTemps(), Array::getLength(javaRaw(argument)));;
    

    JavaFin<Object*> copy = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::newInstance(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(argument)->getClass()))->getComponentType()), length)))));;
    
(JavaTemps(), System.arraycopy(javaRaw(argument), int32_t(0), javaRaw(copy), int32_t(0), length));
    
(JavaTemps(), javaHere(this->arguments)->put(JavaTemps().keep(names[i]), javaRaw(copy)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->arguments)->put(JavaTemps().keep(names[i]), javaRaw(argument)));
    

                        }
                            

                                    }
                                
                             else 
                        if((JavaTemps(), !cppDesktopNull(ints) && i < ints.javaLength()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->arguments)->put(JavaTemps().keep(names[i]), JavaTemps().keep(ints[i])));
    

                                    }
                                
                             else 
                        if((JavaTemps(), !cppDesktopNull(floats) && i < floats.javaLength()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->arguments)->put(JavaTemps().keep(names[i]), JavaTemps().keep(floats[i])));
    

                                    }
                                
                             else 
                        if((JavaTemps(), !cppDesktopNull(longs) && i < longs.javaLength()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->arguments)->put(JavaTemps().keep(names[i]), JavaTemps().keep(longs[i])));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->execute());;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::storagePicked(Object* client, JavaArray<GDGameLayer*> layers) -> bool{
this->context= layers;
    

        {
        
        auto finallyFunction_N84341 = [&]() {
            this->context= GDInstruction::NO_PICK;
    

        };
        
        struct FinallyGuard_N84341 { decltype(finallyFunction_N84341)& function; bool active; ~FinallyGuard_N84341() noexcept(false) { if (active) function(); } } finallyGuard_N84341{finallyFunction_N84341, true};
        try {
        
        {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->storage(JavaTemps().keep(javaCast<AbeClientInformationInterface*>(javaRaw(client)))));;

        }

        } catch (...) {
            finallyGuard_N84341.active = false;
            (JavaTemps(), finallyFunction_N84341());
            throw;
        }
        }

}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::storageExists(Object* client) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->storagePicked(client, javaRaw(GDInstruction::NO_PICK)));;
}

auto GDInstruction::NO_SAVE_BINDINGS_owner() -> JavaVar<GDSceneSave::Definition*>& { static JavaOnce<JavaVar<GDSceneSave::Definition*>> value; return value.get([](JavaVar<GDSceneSave::Definition*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDSceneSave::Definition>().get())); }); }
/*final*/JavaFin<GDSceneSave::Definition*> GDInstruction::NO_SAVE_BINDINGS = std::move(GDInstruction::NO_SAVE_BINDINGS_owner());

    auto GDInstruction::withSavedVariable(std::string name, bool global) -> GDInstruction*{

                        if(this->saveBindings == GDInstruction::NO_SAVE_BINDINGS)
                        
                                    {
                                    (JavaTemps(), this->saveBindings= javaFresh(JavaNew<GDSceneSave::Definition>().get()));
    

                                    }
                                
(JavaTemps(), javaHere(this->saveBindings)->variable(name, global));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withSavedSprite(std::string name, GDExtensionObjectList* factory, bool standard, std::string profiles) -> GDInstruction*{

                        if(this->saveBindings == GDInstruction::NO_SAVE_BINDINGS)
                        
                                    {
                                    (JavaTemps(), this->saveBindings= javaFresh(JavaNew<GDSceneSave::Definition>().get()));
    

                                    }
                                
(JavaTemps(), javaHere(this->saveBindings)->anyType(name, javaRaw(factory), standard, profiles));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::storage(AbeClientInformationInterface* client) -> bool{

                        if((JavaTemps(), JavaObjects::equals("SaveState::CreateGameSaveStateInStorage", javaRaw(this->type)) || JavaObjects::equals("SaveState::RestoreGameSaveStateFromStorage", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(javaRaw(this->scene)); auto&& javaOrdered3 = javaOrdered(javaRaw(this->game)); auto&& javaOrdered4 = javaOrdered(javaRaw(this->saveBindings)); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->saves))->run(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(JavaObjects::equals("SaveState::CreateGameSaveStateInStorage", javaRaw(this->type))), client); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DeleteFichier", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->deleteStorage(JavaTemps().keep(this->s(int32_t(0))), client));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    bool cache = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "LoadFile"));;
    

    JavaFin<JSONObject*> record = (JavaTemps(), javaFresh(javaHere(this->state)->load(JavaTemps().keep(this->s(int32_t(0))), client, cache)));;
    

                        if((JavaTemps(), JavaObjects::equals("GroupExists", javaRaw(this->type))))
                        
                                    {
                                    
    JavaVar<JSONObject*> current = record;;
    

    std::string key = (JavaTemps(), this->s(1));;
    

        while((JavaTemps(), !javaHere(current)->has(javaRaw(key))))
        {

    int32_t split = (JavaTemps(), JavaString::indexOf(javaRaw(key), '/'));;
    

                        if(split < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    std::string group = (JavaTemps(), JavaString::substring(javaRaw(key), int32_t(0), split));;
    

                        if((JavaTemps(), !javaHere(current)->has(group) || !((dynamic_cast<const JSONObject*>(JavaTemps().keep(javaHere(current)->get(group))) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), current= javaFresh(javaHere(current)->getJSONObject(group)));
    
(JavaTemps(), key= javaFresh(JavaString::substring(javaRaw(key), split +1)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("EcrireFichierExp", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(int32_t(0)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(this->state)->storeValue(std::move(javaOrdered1), javaRaw(record), std::move(javaOrdered2), JavaTemps().keep(this->n(2)), client); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("EcrireFichierTxt", javaRaw(this->type))))
                        
                                    {
                                    
    std::string text = (JavaTemps(), this->p(2));;
    

    std::string serialized;;
    

                        if((JavaTemps(), (JavaString::startsWith(text, "ToJSON(") || JavaString::startsWith(text, "this.gdUtil.ToJSON(")) && JavaString::endsWith(text, ")")))
                        
                                    {
                                    
    std::string path = (JavaTemps(), this->structurePath(JavaTemps().keep(JavaString::substring(text, JavaTemps().keep(JavaString::indexOf(text, '(') +1), JavaTemps().keep(JavaString::length(text) -1)))));;
    
(JavaTemps(), serialized= JavaString::valueOf(JavaTemps().keep(this->storageJson(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(this->owner(javaRaw(path))), javaRaw(path)))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), serialized= this->s(2));
    

                        }
                            
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(int32_t(0)))); return javaHere(this->state)->storeValue(std::move(javaOrdered1), javaRaw(record), JavaTemps().keep(this->s(1)), serialized, client); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(cache || this->readNumber(javaRaw(record), JavaTemps().keep(this->s(1))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::storageJson(Object* value) -> Object*{

                        if(value == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(0));

                                    }
                                

                        if(
                                        (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<JSONObject*> fields = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    

                        for (JavaFin<Map<Object*, Object*>::Entry*> entry : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep((javaRawMap<Map<Object*, Object*>>(javaRaw(value)))))->entrySet())); }))
                            {
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(entry)->getKey())))); return fields->put(std::move(javaOrdered1), JavaTemps().keep(this->storageJson(JavaTemps().keep(javaHere(entry)->getValue())))); }());
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(fields)));

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(value)->getClass()))->isArray()))
                        
                                    {
                                    
    JavaFin<JSONArray*> items = (JavaTemps(), javaFresh(JavaNew<JSONArray>().get()));;
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < Array::getLength(javaRaw(value))); index++)
        {
(JavaTemps(), items->put(JavaTemps().keep(this->storageJson(JavaTemps().keep(Array::get(javaRaw(value), index))))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(items)));

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDStructure*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<JSONObject*> fields = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    

                        for (JavaFin<Field*> field : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(value)->getClass()))->getDeclaredFields())); }))
                            {

    std::string key = (JavaTemps(), javaHere(field)->getName());;
    

                        if((JavaTemps(), !Modifier::isPublic(JavaTemps().keep(javaHere(field)->getModifiers())) || Modifier::isStatic(JavaTemps().keep(javaHere(field)->getModifiers())) || javaHere(field)->isSynthetic() || (JavaString::endsWith(javaRaw(key), "Index") && javaHere(this->variables)->has(javaRaw(value), JavaTemps().keep(JavaString::substring(javaRaw(key), int32_t(0), JavaTemps().keep(JavaString::length(javaRaw(key)) -5)))))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !JavaString::endsWith(javaRaw(key), "JSONObject") && !JavaString::endsWith(javaRaw(key), "JSONArray")))
                        
                                    {
                                    (JavaTemps(), fields->put(javaRaw(key), JavaTemps().keep(this->storageJson(JavaTemps().keep(javaHere(field)->get(javaRaw(value)))))));
    

                                    }
                                
}


                        for (std::string member : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->variables)->structureKeys(javaRaw(value), JavaTemps().keep((JavaArray<std::string>(0)))))); }))
                            {

                        if((JavaTemps(), !fields->has(member)))
                        
                                    {
                                    (JavaTemps(), fields->put(member, JavaTemps().keep(this->storageJson(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(value), member))))));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(fields)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(value)));
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::readNumber(JSONObject* record, std::string path) -> bool{

    JavaVar<JSONObject*> current = record;;
    

    std::string key = path;;
    

        while((JavaTemps(), !javaHere(current)->has(javaRaw(key))))
        {

    int32_t slash = (JavaTemps(), JavaString::indexOf(javaRaw(key), '/'));;
    

                        if(slash < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    std::string segment = (JavaTemps(), JavaString::substring(javaRaw(key), int32_t(0), slash));;
    

                        if((JavaTemps(), !javaHere(current)->has(segment) || !((dynamic_cast<const JSONObject*>(JavaTemps().keep(javaHere(current)->get(segment))) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), current= javaFresh(javaHere(current)->getJSONObject(segment)));
    
(JavaTemps(), key= javaFresh(JavaString::substring(javaRaw(key), slash +1)));
    
}


                        if(
                                        (JavaTemps(), (dynamic_cast<const JSONObject*>(JavaTemps().keep(javaHere(current)->get(javaRaw(key)))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), current= javaFresh(javaHere(current)->getJSONObject(javaRaw(key))));
    
key= "value";
    

                        if((JavaTemps(), !javaHere(current)->has(javaRaw(key))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                                    }
                                

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(current)->get(javaRaw(key))))));;
    

                        if((JavaTemps(), JavaObjects::equals("ReadStringFromStorage", javaRaw(this->type)) || JavaObjects::equals("LireFichierTxt", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(JavaTemps().keep(this->p(3))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(3))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(JavaString::valueOf(javaRaw(value)))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), !((dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)) && !((dynamic_cast<const JavaStringObject*>(javaRaw(value)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double number= 0.0;;
    

        try {
            (JavaTemps(), number= Double.parseDouble(JavaTemps().keep(JavaString::valueOf(javaRaw(value)))));
    

                //: 
} catch(NumberFormatException& invalid_javaThrown)
            { const auto invalid_javaHeld = javaCaught(invalid_javaThrown); NumberFormatException& invalid = *invalid_javaHeld.get(); (void) invalid;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                        if((JavaTemps(), Double.isNaN(number) || Double.isInfinite(number)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->set(std::move(javaOrdered1), JavaTemps().keep(this->p(3)), number); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::copyValue(Object* source) -> Object*{

                        if(
                                        (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(javaRaw(source)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<HashMap<std::string, Object*>*> result = (JavaTemps(), javaFresh(JavaNew<HashMap<std::string, Object*>>().get()));;
    

    JavaFin<Map<Object*, Object*>*> values = (JavaTemps(), javaFresh(javaRawMap<Map<Object*, Object*>>(javaRaw(source))));;
    

                        for (auto&& key_element : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(values)->keySet())); })) {
                            JavaFin<Object*> key = (JavaTemps(), javaFresh(JavaBoxes::toObject(std::move(key_element))));
                            {
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(javaRaw(key)))); return javaHere(result)->put(std::move(javaOrdered1), JavaTemps().keep(GDInstruction::copyValue(JavaTemps().keep(javaHere(values)->get(javaRaw(key)))))); }());
    
}

                        }
                    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(result)));

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const ArrayList<Object*>*>(javaRaw(source)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<ArrayList<Object*>*> copy = (JavaTemps(), javaFresh(JavaNew<ArrayList<Object*>>().get()));;
    

                        for (auto&& child_element : javaRange([&] { return javaIterable(JavaTemps().keep(dynamic_cast<ArrayList<Object*>*>(javaRaw(source)))); })) {
                            JavaFin<Object*> child = (JavaTemps(), javaFresh(JavaBoxes::toObject(std::move(child_element))));
                            {
(JavaTemps(), copy->add(JavaTemps().keep(GDInstruction::copyValue(javaRaw(child)))));
    
}

                        }
                    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(copy)));

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->getClass()))->isArray()))
                        
                                    {
                                    
    int32_t length = (JavaTemps(), Array::getLength(javaRaw(source)));;
    

    JavaFin<Class*> component = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(source)->getClass()))->getComponentType()));;
    

    JavaFin<Object*> copy = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::newInstance(javaRaw(component), length)))));;
    

                        if((JavaTemps(), component->isPrimitive()))
                        
                                    {
                                    (JavaTemps(), System.arraycopy(javaRaw(source), int32_t(0), javaRaw(copy), int32_t(0), length));
    

                                    }
                                
                        else {
                            


        
                        for (
    int32_t i = 0;i < length; i++)
        {

    JavaFin<Object*> child = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::get(javaRaw(source), i)))));;
    

                        if(child != 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), Array::set(javaRaw(copy), i, JavaTemps().keep(GDInstruction::copyValue(javaRaw(child)))));
    

                                    }
                                
}


                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(copy)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(source)));
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::copyToArgument(std::string argument, std::string source) -> bool{

    JavaFin<Object*> target = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(GDInstructionOperands::unquote(javaRaw(argument))))))));;
    

                        if(target == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<Object*> owner = (JavaTemps(), javaFresh(JavaObjects::equals(javaRaw(this->type), "CopyVariableToArgument")
                        ?
                                JavaBoxes::toObject(javaRaw(this->scene))
                                :

                            JavaBoxes::toObject(JavaTemps().keep(this->owner(javaRaw(source))))));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(owner), javaRaw(source))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<Object*> copy = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(GDInstruction::copyValue(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(owner), javaRaw(source))))))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaStringObject*>(javaRaw(target)) != nullptr))
                                    )
                        
                                    {
                                    
    std::string path = (JavaTemps(), JavaBoxes::unbox<std::string>(javaRaw(target)));;
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(this->owner(javaRaw(path))), javaRaw(path), javaRaw(copy)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(
                                    (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(javaRaw(target)) != nullptr)
                                 && 
                                    (javaIsRawMap<Map<Object*, Object*>>(javaRaw(copy)) != nullptr))
                                )
                        
                                    {
                                    
    JavaFin<Map<Object*, Object*>*> destination = (JavaTemps(), javaFresh(javaRawMap<Map<Object*, Object*>>(javaRaw(target))));;
    
(JavaTemps(), javaHere(destination)->clear());
    
(JavaTemps(), javaHere(destination)->putAll(JavaTemps().keep(javaRawMap<Map<Object*, Object*>>(javaRaw(copy)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(
                                    (JavaTemps(), (dynamic_cast<const ArrayList<Object*>*>(javaRaw(target)) != nullptr)
                                 && 
                                    (dynamic_cast<const ArrayList<Object*>*>(javaRaw(copy)) != nullptr))
                                )
                        
                                    {
                                    
    JavaFin<ArrayList<Object*>*> destination = (JavaTemps(), javaFresh(dynamic_cast<ArrayList<Object*>*>(javaRaw(target))));;
    
(JavaTemps(), javaHere(destination)->clear());
    
(JavaTemps(), javaHere(destination)->addAll(JavaTemps().keep(dynamic_cast<ArrayList<Object*>*>(javaRaw(copy)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), javaHere(target)->getClass() == copy->getClass() && javaHere(JavaTemps().keep(javaHere(target)->getClass()))->isArray() && Array::getLength(javaRaw(target)) == Array::getLength(javaRaw(copy))))
                        
                                    {
                                    (JavaTemps(), System.arraycopy(javaRaw(copy), int32_t(0), javaRaw(target), int32_t(0), JavaTemps().keep(Array::getLength(javaRaw(copy)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::adjusted(double original) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->adjusted(original, 2));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::adjusted(double original, int32_t operator_) -> double{

    double delta = (JavaTemps(), this->n(operator_ +1));;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(operator_)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/", "="}; return labels; }))) {
            case 0 /* + */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return original +delta;
}
case 1 /* - */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return original -delta;
}
case 2 /*  */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return original *delta;
}
case 3 /* / */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(delta == 0
                        ?
                                original
                                :

                            original /javaDivisor(delta));;
}
case 4 /* = */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return delta;
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Audio operator ") +JavaString::valueOf(JavaTemps().keep(this->p(operator_))))));
}

        }       
        
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::adjustAudioChannel() -> bool{

    int32_t index = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))));;
    

    JavaFin<GDGlobals::Channel*> channel = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((JavaObjects::equals("ModPlayingOffsetSoundChannel", javaRaw(this->type)) || JavaObjects::equals("SetSoundChannelPitch", javaRaw(this->type)) || JavaObjects::equals("SetSoundChannelVolume", javaRaw(this->type))
                        ?
                                javaRaw(javaHere(this->game)->soundChannels)
                                :

                            javaRaw(javaHere(this->game)->musicChannels))))->get(index)));;
    

                        if(channel == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ModPitchMusicChannel", javaRaw(this->type)) || JavaObjects::equals("SetSoundChannelPitch", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(channel)->player)); return GDGlobals::applyPitch(std::move(javaOrdered1), JavaTemps().keep(this->adjusted(JavaTemps().keep(GDGlobals::pitch(javaRaw(channel)))))); }());
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "ModPlayingOffset")))
                        
                                    {
                                    
    double position = (JavaTemps(), this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(channel)->player))->getMediaTime() /1000000.0)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(channel)->player))->setMediaTime(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep((Math::max(int32_t(0), position) *1000000))))));
    

                                    }
                                
                        else {
                            
    JavaFin<GDGlobals::Channel*> music = channel;;
    

    double volume = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(Math::min(100, JavaTemps().keep(this->adjusted(JavaTemps().keep(music->volume +music->volumeFraction)))))));;
    

    int32_t rounded = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(volume))));;
    

                        if((JavaTemps(), rounded != music->volume))
                        
                                    {
                                    (JavaTemps(), music->setVolume(rounded));
    

                                    }
                                
(JavaTemps(), music->volume= rounded);
    
(JavaTemps(), music->volumeFraction= volume -rounded);
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::flag(bool current) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals("Toggle", JavaTemps().keep(this->p(1)))
                        ?
                                !current
                                :

                            Boolean::parseBoolean(JavaTemps().keep(this->p(1))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::toggle(Object* owner, std::string path) -> void{
(JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), javaRaw(path), JavaTemps().keep(!JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->variables)->get(javaRaw(owner), javaRaw(path)))))));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::matches(double left, int32_t op) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(op))); return GDInstructionOperands::compare(left, std::move(javaOrdered1), JavaTemps().keep(this->n(op +1))); }());;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::readStructure(Object* destination, JSONObject* source) -> void{

                        for (auto&& key_element : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(source)->keysAsArray())); })) {
                            JavaFin<Object*> key = (JavaTemps(), javaFresh(JavaBoxes::toObject(std::move(key_element))));
                            {

    std::string child = (JavaTemps(), JavaString::valueOf(javaRaw(key)));;
    

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(source)->get(javaRaw(child))))));;
    

                        if(
                                    (JavaTemps(), (dynamic_cast<const JSONObject*>(javaRaw(value)) != nullptr)
                                 && javaHere(this->variables)->has(javaRaw(destination), javaRaw(child))))
                        
                                    {
                                    
    JavaFin<Object*> nested = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(destination), javaRaw(child))))));;
    

                        if((JavaTemps(), !((dynamic_cast<const JavaStringObject*>(javaRaw(nested)) != nullptr)) && !((dynamic_cast<const JavaNumber*>(javaRaw(nested)) != nullptr)) && !((dynamic_cast<const JavaBox<bool>*>(javaRaw(nested)) != nullptr))))
                        
                                    {
                                    (JavaTemps(), this->readStructure(javaRaw(nested), JavaTemps().keep(javaCast<JSONObject*>(javaRaw(value)))));
    


                        continue;
                    

                                    }
                                

                                    }
                                
(JavaTemps(), javaHere(this->variables)->set(javaRaw(destination), javaRaw(child), JavaTemps().keep(this->jsonValue(javaRaw(value)))));
    
}

                        }
                    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::jsonValue(Object* item) -> Object*{

                        if((JavaTemps(), JavaObjects::equals(javaRaw(item), javaRaw(JSONObject::NULL_))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(""));

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const JSONObject*>(javaRaw(item)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<HashMap<std::string, Object*>*> structure = (JavaTemps(), javaFresh(JavaNew<HashMap<std::string, Object*>>().get()));;
    
(JavaTemps(), this->readStructure(javaRaw(structure), JavaTemps().keep(javaCast<JSONObject*>(javaRaw(item)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(structure)));

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const JSONArray*>(javaRaw(item)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<JSONArray*> array = (JavaTemps(), javaFresh(javaCast<JSONArray*>(javaRaw(item))));;
    

    JavaArray<Object*> values = (JavaTemps(), JavaArray<Object*>(JavaTemps().keep(array->length())));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < array->length()); i++)
        {
(JavaTemps(), values[i]= javaFresh(this->jsonValue(JavaTemps().keep(array->get(i)))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(values)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(item)));
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::followGroup() -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    std::string layerName = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->selection)->get(int32_t(0))))->gdObject))->gdLayerName);;
    

    double left = Double.POSITIVE_INFINITY;;
    

    double top = Double.POSITIVE_INFINITY;;
    

    double right = Double.NEGATIVE_INFINITY;;
    

    double bottom = Double.NEGATIVE_INFINITY;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    
(JavaTemps(), left= Math::min(left, JavaTemps().keep(GDInstructionOperands::property(javaRaw(anyType), "BoundingBoxLeft"))));
    
(JavaTemps(), top= Math::min(top, JavaTemps().keep(GDInstructionOperands::property(javaRaw(anyType), "BoundingBoxTop"))));
    
(JavaTemps(), right= Math::max(right, JavaTemps().keep(GDInstructionOperands::property(javaRaw(anyType), "BoundingBoxRight"))));
    
(JavaTemps(), bottom= Math::max(bottom, JavaTemps().keep(GDInstructionOperands::property(javaRaw(anyType), "BoundingBoxBottom"))));
    
}


                        if((JavaTemps(), !Double.isFinite(left)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double width = (JavaTemps(), right -left +2 *this->n(2));;
    

    double height = (JavaTemps(), bottom -top +2 *this->n(3));;
    

    bool wrapper = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "FollowObjectsWithCamera::FollowObjectsWithCamera"));;
    

    double maximum = (JavaTemps(), this->n(wrapper
                        ?
                                5
                                :

                            4));;
    

    double speed = (JavaTemps(), this->n(wrapper
                        ?
                                8
                                :

                            5));;
    

    double ratio = speed > 0
                        ?
                                speed
                                :

                            0.05;;
    

    int32_t screenWidth = (JavaTemps(), javaHere(this->util)->SceneWindowWidth());;
    

    int32_t screenHeight = (JavaTemps(), javaHere(this->util)->SceneWindowHeight());;
    

    double targetZoom = (JavaTemps(), Math::min(maximum == 0
                        ?
                                1
                                :

                            maximum, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(screenWidth /javaDivisor(JavaTemps().keep(Math::max(1, width))))); return Math::min(std::move(javaOrdered1), JavaTemps().keep(screenHeight /javaDivisor(JavaTemps().keep(Math::max(1, height))))); }())));;
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), "__FollowObjects.CameraWidth", width));
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), "__FollowObjects.CameraHeight", height));
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), "__FollowObjects.CameraZoom", targetZoom));
    
(JavaTemps(), javaHere(this->state)->easeView(layerName, (left +right -screenWidth) /2, (top +bottom -screenHeight) /2, targetZoom, ratio));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::copyView() -> bool{

    std::string source = (JavaTemps(), this->s(1));;
    

    std::string destination = (JavaTemps(), this->s(3));;
    

    int32_t left = (JavaTemps(), this->copySetting(5)
                        ?
                                javaHere(this->state)->cameraLeft(javaRaw(source))
                                :

                            javaHere(this->state)->cameraLeft(javaRaw(destination)));;
    

    int32_t top = (JavaTemps(), this->copySetting(6)
                        ?
                                javaHere(this->state)->cameraTop(javaRaw(source))
                                :

                            javaHere(this->state)->cameraTop(javaRaw(destination)));;
    
(JavaTemps(), javaHere(this->state)->centerWorldView(javaRaw(destination), left, top));
    

                        if((JavaTemps(), this->copySetting(7)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->setCameraZoom(javaRaw(destination), JavaTemps().keep(javaHere(this->state)->cameraZoom(javaRaw(source)))));
    

                                    }
                                

                        if((JavaTemps(), this->copySetting(8)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->cameraAngles))->put(javaRaw(destination), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->cameraAngles))->getOrDefault(javaRaw(source), 0.0))));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::copySetting(int32_t index) -> bool{

    std::string flag = (JavaTemps(), this->p(index));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(flag) || JavaString::equalsIgnoreCase("yes", flag) || JavaString::equalsIgnoreCase("true", flag) || JavaString::equalsIgnoreCase("oui", flag));
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::travel(int32_t index, JavaArray<GDGameLayer*> picked) -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



        
                        for (
    this->selected= 0; (JavaTemps(), this->selected < javaHere(this->selection)->size()); this->selected++)
        {

    JavaFin<GDGameLayer*> actor = (JavaTemps(), javaFresh(javaHere(this->selection)->get(javaRaw(this->selected))));;
    

                        if(index >= 0 && index != this->selected)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), picked.javaLength() > 0 && (dynamic_cast<const void*>(javaRaw(actor)) != dynamic_cast<const void*>(JavaTemps().keep(this->sourceLayerForTravel(picked))))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->paths))->speed(javaRaw(actor)) > 0 || javaHere(JavaTemps().keep(javaHere(this->state)->paths))->found(javaRaw(actor))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t minimum = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::abs(JavaTemps().keep(this->n(3))))));;
    

    int32_t maximum = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::abs(JavaTemps().keep(this->n(4))))));;
    

    int32_t distance = (JavaTemps(), javaHere(this->util)->RandomInRange(minimum == 0
                        ?
                                100
                                :

                            minimum, maximum == 0
                        ?
                                200
                                :

                            maximum));;
    

    int32_t spread = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((180 *(1 -this->n(6))))));;
    

    double direction = (JavaTemps(), Math::toRadians(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(5))); return javaOrdered1 +javaHere(this->util)->RandomInRange( -spread, spread); }())));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->paths))->destination(javaRaw(actor), JavaTemps().keep(actor->getXP() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(distance *Math::cos(direction)))))), JavaTemps().keep(actor->getYP() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(distance *Math::sin(direction))))))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::sourceLayerForTravel(JavaArray<GDGameLayer*> picked) -> GDGameLayer*{

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(picked); }))
                            {

                        if((JavaTemps(), layer != 
                                    nullptr
                                 && javaHere(this->selection)->contains(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(layer);

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected)));;
}


    auto GDInstruction::withSceneCondition(GDNode* node, int32_t count) -> GDInstruction*{
(JavaTemps(), javaHere(this->behaviorExpressions)->put(javaRaw(this->type), javaRaw(node)));
    
this->sceneConditionArguments= count;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::evaluateSceneCondition(int32_t index, JavaArray<GDGameLayer*> picked) -> bool{

    JavaFin<GDNode*> node = (JavaTemps(), javaFresh(javaHere(this->behaviorExpressions)->get(javaRaw(this->type))));;
    

                        if(this->sceneConditionArguments == 0)
                        
                                    {
                                    (JavaTemps(), javaHere(node)->processExtensionParams(JavaTemps().keep((JavaArray<Object*>(1))), JavaTemps().keep((JavaArray<int32_t>(1))), JavaTemps().keep((JavaArray<int64_t>(1))), JavaTemps().keep((JavaArray<float>(1)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(node)->getReturnValue())));

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->selection)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(this->selection)->get(i)));;
    

                        if(index >= 0 && index != i)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), picked.javaLength() > 0 && this->sourceLayer(javaRaw(this->selection)) != layer))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(node)->processExtensionParams(JavaTemps().keep((JavaArray<Object*>
                                                {
                                                    JavaTemps().keep(JavaBoxes::toObject("")),JavaTemps().keep(JavaBoxes::toObject(javaRaw(layer)))
                                                })), JavaTemps().keep((JavaArray<int32_t>(2))), JavaTemps().keep((JavaArray<int64_t>(2))), JavaTemps().keep((JavaArray<float>(2)))));
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(node)->getReturnValue()))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;
}


    auto GDInstruction::withSettingsClient(AbeClientInformationInterface* client) -> GDInstruction*{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->dialogs))->bind(client));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withFloatingLabel(double distance, double seconds) -> GDInstruction*{
this->noticeDistance= distance;
    
this->noticeSeconds= seconds;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::afterDirectoryCreation(std::string result) -> GDInstruction*{
this->directoryResult= result;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::transition(bool start) -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    bool matched = false;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(!start)
                        
                                    {
                                    (JavaTemps(), matched |= javaHere(layer)->transition.javaLength() != 0 && javaHere(JavaTemps().keep(javaHere(layer)->transition[0]))->ended());
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(layer)->transition.javaLength() == 0 || javaHere(JavaTemps().keep(javaHere(layer)->transition[0]))->ended()))
                        
                                    {
                                    
    std::string color = (JavaTemps(), this->s(2));;
    
(JavaTemps(), javaHere(layer)->transition= 
                                                {
                                                    JavaTemps().keep(JavaNew<GDFlashTransition>{javaOrdered(javaRaw(this->state)), JavaTemps().keep(JavaString::isEmpty(color)
                        ?
                                0
                                :

                            GDRichText::rgb(color)), JavaTemps().keep(this->n(3)), JavaTemps().keep(this->s(4)), JavaTemps().keep(this->s(5)), JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(6)))
                        ?
                                255
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(this->n(6))))}.get())
                                                });
    
matched= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matched;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::dialogueBox() -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    std::string operation = (JavaTemps(), JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)));;
    

    int64_t frame = (JavaTemps(), javaHere(this->state)->frameIndex());;
    

    bool matches = false;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    JavaFin<GDDialogueBox*> box = (JavaTemps(), javaFresh(javaHere(layer)->dialogueBox));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(box)) == dynamic_cast<const void*>(javaRaw(GDDialogueBox::EMPTY)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), box->input(javaRaw(this->state), javaRaw(layer)));
    



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"IsOpen", "IsTyping", "IsWaitingForChoice", "WasFinished", "HasJustAdvanced", "WasTypedCharacter", "WasChoicePicked", "IsChoicePicked", "Open", "Close", "Clear", "SkipTyping", "Advance", "AddLine", "ShowLine", "AddChoice", "SetTypingSpeed", "SetShouldPauseGame", "SetShouldShowPortrait"}; return labels; }))) {
            case 0 /* IsOpen */: {(JavaTemps(), matches |= box->isOpen());
    


                        continue;
                    
}
case 1 /* IsTyping */: {(JavaTemps(), matches |= box->typing());
    


                        continue;
                    
}
case 2 /* IsWaitingForChoice */: {(JavaTemps(), matches |= box->waiting());
    


                        continue;
                    
}
case 3 /* WasFinished */: {(JavaTemps(), matches |= box->finished(frame));
    


                        continue;
                    
}
case 4 /* HasJustAdvanced */: {(JavaTemps(), matches |= box->advanced(frame));
    


                        continue;
                    
}
case 5 /* WasTypedCharacter */: {(JavaTemps(), matches |= box->typed(frame));
    


                        continue;
                    
}
case 6 /* WasChoicePicked */: {(JavaTemps(), matches |= box->chose(frame));
    


                        continue;
                    
}
case 7 /* IsChoicePicked */: {(JavaTemps(), matches |= box->chose(frame) && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(box->picked(frame))); return JavaObjects::equals(std::move(javaOrdered1), JavaTemps().keep(this->s(1))); }());
    


                        continue;
                    
}
case 8 /* Open */: {(JavaTemps(), box->open(javaRaw(this->state)));
    
break;

                    
}
case 9 /* Close */: {(JavaTemps(), box->close(javaRaw(this->state)));
    
break;

                    
}
case 10 /* Clear */: {(JavaTemps(), box->clear());
    
break;

                    
}
case 11 /* SkipTyping */: {(JavaTemps(), box->skip());
    
break;

                    
}
case 12 /* Advance */: {(JavaTemps(), box->advance(javaRaw(this->state)));
    
break;

                    
}
case 13 /* AddLine */:  case 14 /* ShowLine */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(3))); return box->addLine(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(JavaObjects::equals(operation, "ShowLine"))); }());
    
break;

                    
}
case 15 /* AddChoice */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return box->addChoice(std::move(javaOrdered1), JavaTemps().keep(this->s(2))); }());
    
break;

                    
}
case 16 /* SetTypingSpeed */: {(JavaTemps(), box->setSpeed(JavaTemps().keep(this->n(1))));
    
break;

                    
}
case 17 /* SetShouldPauseGame */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); return box->setPause(std::move(javaOrdered1), JavaTemps().keep(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(1))) || Boolean::parseBoolean(JavaTemps().keep(this->p(1))))); }());
    
break;

                    
}
case 18 /* SetShouldShowPortrait */: {(JavaTemps(), box->setPortrait(JavaTemps().keep(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(1))) || Boolean::parseBoolean(JavaTemps().keep(this->p(1))))));
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    
matches= true;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matches;
}

decltype(GDInstruction::NO_TESTER_CONTROLS) GDInstruction::NO_TESTER_CONTROLS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<JavaArray<std::string>>(0, JavaTemps().keep(JavaArray<std::string>(0))));

    auto GDInstruction::withGamepadTester(JavaArray<JavaArray<std::string>> controls, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight) -> GDInstruction*{
this->testerControls= controls;
    
this->testerWidth= width;
    
this->testerHeight= height;
    
this->testerSceneWidth= sceneWidth;
    
this->testerSceneHeight= sceneHeight;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::weaponHud() -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    std::string operation = (JavaTemps(), JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)));;
    

    bool matched = false;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    JavaFin<GDWeaponHud*> hud = (JavaTemps(), javaFresh(javaHere(layer)->weaponHud));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(hud)) == dynamic_cast<const void*>(javaRaw(GDWeaponHud::EMPTY)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"WasWeaponChanged", "SetSlot", "SelectSlot", "SetAmmo", "SetReloadTimeLeft", "TriggerFireFlash", "TriggerEmptyFlash"}; return labels; }))) {
            case 0 /* WasWeaponChanged */: {(JavaTemps(), matched |= hud->changed(javaRaw(this->state), javaRaw(layer)));
    


                        continue;
                    
}
case 1 /* SetSlot */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(5))))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(6))))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(7))))); return hud->setSlot(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(8))) || Boolean::parseBoolean(JavaTemps().keep(this->p(8))))); }());
    
break;

                    
}
case 2 /* SelectSlot */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); return hud->select(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->frameIndex())); }());
    
break;

                    
}
case 3 /* SetAmmo */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); return hud->ammo(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); }());
    
break;

                    
}
case 4 /* SetReloadTimeLeft */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(1))); return hud->reload(std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());
    
break;

                    
}
case 5 /* TriggerFireFlash */:  case 6 /* TriggerEmptyFlash */: {(JavaTemps(), hud->flash(JavaTemps().keep(System.currentTimeMillis()), JavaTemps().keep(JavaObjects::equals(operation, "TriggerEmptyFlash"))));
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    
matched= true;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matched;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::upgradePicker() -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    std::string operation = (JavaTemps(), JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)));;
    

    int64_t frame = (JavaTemps(), javaHere(this->state)->frameIndex());;
    

    bool matches = false;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    JavaFin<GDUpgradePicker*> picker = (JavaTemps(), javaFresh(javaHere(layer)->upgradePicker));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(picker)) == dynamic_cast<const void*>(javaRaw(GDUpgradePicker::EMPTY)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), picker->input(javaRaw(this->state), javaRaw(layer)));
    



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"IsOpen", "WasCardPicked", "IsCardPicked", "WasRerolled", "Clear", "AddCard", "SetTitle", "SetSubtitle", "SetRerollText", "SetRerollCount", "Open", "Close"}; return labels; }))) {
            case 0 /* IsOpen */: {(JavaTemps(), matches |= picker->isOpen());
    


                        continue;
                    
}
case 1 /* WasCardPicked */: {(JavaTemps(), matches |= picker->wasPicked(frame));
    


                        continue;
                    
}
case 2 /* IsCardPicked */: {(JavaTemps(), matches |= picker->picked(frame, JavaTemps().keep(this->s(1))));
    


                        continue;
                    
}
case 3 /* WasRerolled */: {(JavaTemps(), matches |= picker->rerolled(frame));
    


                        continue;
                    
}
case 4 /* Clear */: {(JavaTemps(), picker->clear());
    
break;

                    
}
case 5 /* AddCard */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->s(5))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->s(6))); return picker->add(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(this->s(7))); }());
    
break;

                    
}
case 6 /* SetTitle */: {(JavaTemps(), picker->title= javaFresh(this->s(1)));
    
break;

                    
}
case 7 /* SetSubtitle */: {(JavaTemps(), picker->subtitle= javaFresh(this->s(1)));
    
break;

                    
}
case 8 /* SetRerollText */: {(JavaTemps(), picker->rerollText= javaFresh(this->s(1)));
    
break;

                    
}
case 9 /* SetRerollCount */: {(JavaTemps(), picker->rerolls= javaFresh(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))))));
    
break;

                    
}
case 10 /* Open */: {(JavaTemps(), picker->open(javaRaw(this->state)));
    
break;

                    
}
case 11 /* Close */: {(JavaTemps(), picker->close(javaRaw(this->state)));
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    
matches= true;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matches;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::inventory() -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    std::string op = (JavaTemps(), JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)));;
    

    bool matched = false;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    JavaFin<GDShopDialog*> shop = (JavaTemps(), javaFresh(javaHere(layer)->shop));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(shop)) == dynamic_cast<const void*>(javaRaw(GDShopDialog::EMPTY)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), shop->input(javaRaw(this->state), javaRaw(layer)));
    



        switch ((JavaTemps(), JavaString::switchIndex(op, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"IsOpen", "IsItemBought", "WasItemBought", "IsPurchaseFailed", "WasClosed", "IsItemLocked", "Open", "Amount", "SetAmount", "SetAmountInstantly", "SetMoney", "AddItem", "AddItemsFromVariable", "SaveToVariable", "LoadFromVariable"}; return labels; }))) {
            case 0 /* IsOpen */: {(JavaTemps(), matched |= javaHere(layer)->isVisible());
    


                        continue;
                    
}
case 1 /* IsItemBought */: {(JavaTemps(), matched |= !JavaString::isEmpty(JavaTemps().keep(shop->bought())));;
    


                        continue;
                    
}
case 2 /* WasItemBought */: {(JavaTemps(), matched |= [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(shop->bought())); return JavaObjects::equals(std::move(javaOrdered1), JavaTemps().keep(this->s(1))); }());
    


                        continue;
                    
}
case 3 /* IsPurchaseFailed */: {(JavaTemps(), matched |= !JavaString::isEmpty(JavaTemps().keep(shop->failure())));;
    


                        continue;
                    
}
case 4 /* WasClosed */: {(JavaTemps(), matched |= shop->closed(JavaTemps().keep(javaHere(this->state)->frameIndex())));
    


                        continue;
                    
}
case 5 /* IsItemLocked */: {(JavaTemps(), matched |= shop->known(JavaTemps().keep(this->s(1))) && javaHere(JavaTemps().keep(shop->item(JavaTemps().keep(this->s(1)))))->locked);
    


                        continue;
                    
}
case 6 /* Open */: {(JavaTemps(), shop->open(javaRaw(layer), JavaTemps().keep(javaHere(this->state)->frameIndex())));
    
break;

                    
}
case 7 /* Amount */: {(JavaTemps(), matched |= this->matches(JavaTemps().keep(shop->amount()), 1));
    


                        continue;
                    
}
case 8 /* SetAmount */: {(JavaTemps(), shop->amount(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(shop->amount()), 1))))));
    
break;

                    
}
case 9 /* SetAmountInstantly */: {(JavaTemps(), shop->amount(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
    
break;

                    
}
case 10 /* SetMoney */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return shop->money(std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); }());
    
break;

                    
}
case 11 /* AddItem */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->s(5))); return shop->add(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->s(6))); }());
    
break;

                    
}
case 12 /* AddItemsFromVariable */: {
    std::string source = (JavaTemps(), this->p(1));;
    

    JavaFin<Object*> values = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(this->owner(javaRaw(source))), javaRaw(source))))));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), javaHere(this->variables)->has(javaRaw(values), JavaTemps().keep(JavaString::numberText(i)))); i++)
        {

    JavaFin<Object*> row = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(values), JavaTemps().keep(JavaString::numberText(i)))))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(row), "Id"))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(row), "Title"))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(row), "Description"))))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->numericVariable(javaRaw(row), "Price"))))); return shop->add(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(row), "Icon")))), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(row), "Category"))))); }());
    
}

break;

                    
}
case 13 /* SaveToVariable */:  case 14 /* LoadFromVariable */: {
    std::string path = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(this->p(1))) +JavaString::valueOf(".ShopInventory"));;
    

                        if((JavaTemps(), JavaObjects::equals("SaveToVariable", op)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(javaRaw(path)))); return javaHere(this->variables)->set(std::move(javaOrdered1), javaRaw(path), JavaTemps().keep(shop->save())); }());
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->variables)->has(JavaTemps().keep(this->owner(javaRaw(path))), javaRaw(path))))
                        
                                    {
                                    (JavaTemps(), shop->load(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(this->owner(javaRaw(path))), javaRaw(path)))))));
    

                                    }
                                
break;

                    
}
default: {
    std::string id = (JavaTemps(), this->s(1));;
    

                        if((JavaTemps(), !shop->known(id)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDShopDialog::Item*> item = (JavaTemps(), javaFresh(shop->item(id)));;
    



        switch ((JavaTemps(), JavaString::switchIndex(op, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"SetItemMaxLevel", "SetItemLevel", "SetItemPriceMultiplier", "SetItemCurrency", "SetItemCanBeEquipped", "EquipItem", "LockItem"}; return labels; }))) {
            case 0 /* SetItemMaxLevel */: {(JavaTemps(), javaHere(item)->max= javaFresh(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2)))))));
    
break;

                    
}
case 1 /* SetItemLevel */: {(JavaTemps(), javaHere(item)->level_= javaFresh(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2)))))));
    
break;

                    
}
case 2 /* SetItemPriceMultiplier */: {(JavaTemps(), javaHere(item)->multiplier= javaFresh(Math::max(int32_t(0), JavaTemps().keep(this->n(2)))));
    
break;

                    
}
case 3 /* SetItemCurrency */: {(JavaTemps(), javaHere(item)->currency= javaFresh(this->s(2)));
    
break;

                    
}
case 4 /* SetItemCanBeEquipped */: {(JavaTemps(), javaHere(item)->equip_= javaFresh(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2)))));
    
break;

                    
}
case 5 /* EquipItem */: {(JavaTemps(), shop->equip(javaRaw(item)));
    
break;

                    
}
case 6 /* LockItem */: {(JavaTemps(), javaHere(item)->locked= javaFresh(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2)))));
    
(JavaTemps(), javaHere(item)->lockReason= javaFresh(this->s(3)));
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    
break;

                    
}

        }       
        
    
matched= true;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matched;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::dialog() -> bool{

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "SettingsDialog::IsToggleOn")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (javaHere(JavaTemps().keep(javaHere(this->state)->dialogs))->number(JavaTemps().keep(this->s(1))) >= 0.5));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "SettingsDialog::ChoiceValue")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->dialogs))->label(JavaTemps().keep(this->s(3))))); return JavaString::compareTo(std::move(javaOrdered1_1), JavaTemps().keep(this->s(2))); }())); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), int32_t(0)); }());

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    std::string operation = (JavaTemps(), JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)));;
    

    bool matched = false;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    JavaFin<GDSettingsDialog*> dialog = (JavaTemps(), javaFresh(javaHere(layer)->dialog));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(dialog)) == dynamic_cast<const void*>(javaRaw(GDSettingsDialog::EMPTY)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), dialog->input(javaRaw(this->state), javaRaw(layer)));
    



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"AddSlider", "AddChoice", "AddToggle", "SetDescription", "Open", "IsOpen", "WasClosed", "WasAnySettingChanged", "IsSelectionMoved", "IsButtonClicked"}; return labels; }))) {
            case 0 /* AddSlider */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(this->n(6))); auto&& javaOrdered8 = javaOrdered(JavaTemps().keep(this->s(7))); return dialog->slider(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), std::move(javaOrdered8), JavaTemps().keep(this->s(8))); }());
    
break;

                    
}
case 1 /* AddChoice */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))))); return dialog->choice(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->s(5))); }());
    
break;

                    
}
case 2 /* AddToggle */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(3))) || Boolean::parseBoolean(JavaTemps().keep(this->p(3))))); return dialog->toggle(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->s(4))); }());
    
break;

                    
}
case 3 /* SetDescription */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return dialog->describe(std::move(javaOrdered1), JavaTemps().keep(this->s(2))); }());
    
break;

                    
}
case 4 /* Open */: {(JavaTemps(), dialog->open(javaRaw(this->state), javaRaw(layer)));
    
break;

                    
}
case 5 /* IsOpen */: {(JavaTemps(), matched |= javaHere(layer)->isVisible());
    


                        continue;
                    
}
case 6 /* WasClosed */: {(JavaTemps(), matched |= dialog->wasClosed(JavaTemps().keep(javaHere(this->state)->frameIndex())));
    


                        continue;
                    
}
case 7 /* WasAnySettingChanged */: {(JavaTemps(), matched |= dialog->changed(JavaTemps().keep(javaHere(this->state)->frameIndex())));
    


                        continue;
                    
}
case 8 /* IsSelectionMoved */: {(JavaTemps(), matched |= dialog->moved(JavaTemps().keep(javaHere(this->state)->frameIndex())));
    


                        continue;
                    
}
case 9 /* IsButtonClicked */: {(JavaTemps(), matched |= dialog->clicked(JavaTemps().keep(this->s(1))));
    


                        continue;
                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    
matched= true;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matched;
}


    auto GDInstruction::withAbsorptionSlots(int32_t source, int32_t target) -> GDInstruction*{
this->absorptionSource= source;
    
this->absorptionTarget= target;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::execute(int32_t index, JavaArray<GDGameLayer*> picked) -> bool{
this->context= picked;
    
(JavaTemps(), javaHere(this->selection)->clear());
    
this->selected= 0;
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->directoryResult)) && !JavaObjects::equals(javaRaw(GDDirectories::OK), JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), javaRaw(this->directoryResult))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Absorbus::PlaceImage") || JavaObjects::equals(javaRaw(this->type), "Absorbus::RemoveWithImage") || JavaObjects::equals(javaRaw(this->type), "Absorbus::Absorb") || JavaObjects::equals(javaRaw(this->type), "Absorbus::AreGoingNearer")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != GDAbsorbus::execute(this, javaRaw(this->type), picked, javaRaw(this->absorptionSource), javaRaw(this->absorptionTarget)));

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "JointConnector::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDJointConnector::execute(this, javaRaw(this->type), picked, index));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "DungeonGenerator::GenerateDungeonRooms") || JavaObjects::equals(javaRaw(this->type), "DungeonGenerator::GenerateDungeonCave")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDDungeonGenerator::generate(this, JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "Cave")), javaRaw(this->namedObjects), javaRaw(this->dungeonImages)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "DungeonGenerator::IsRoomEntrance")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (!JavaString::isEmpty(javaRaw(this->selection)) && this->numericVariable(JavaTemps().keep(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->selection))))->gdObject), "__DungeonGenerator.IsRoomEntrance") != 0));

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "DialogueTree::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::substring(javaRaw(this->type), javaTemps([&] { return std::string("DialogueTree::").length(); })))); return javaHere(JavaTemps().keep(javaHere(this->state)->dialogue))->execute(this, std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->frameIndex())); }());

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "BoidsMovement::BoidsMovement::")))
                        
                                    {
                                    
    std::string operation = (JavaTemps(), JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)));;
    

                        if((JavaTemps(), JavaObjects::equals("MoveToObject", operation)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(2))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(javaHere(this->selection)->get(int32_t(0))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    double weight = (JavaTemps(), this->n(3));;
    

                        for (JavaFin<GDGameLayer*> bird : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->flock))->seek(javaRaw(bird), javaRaw(target), weight));
    
}


                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("MoveToPosition", operation)))
                        
                                    {
                                    
    double x = (JavaTemps(), this->n(2));;
    

    double y = (JavaTemps(), this->n(3));;
    

    double weight = (JavaTemps(), this->n(4));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> bird : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->flock))->seek(javaRaw(bird), x, y, weight));
    
}


                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("AvoidObject", operation)))
                        
                                    {
                                    
    double radius = (JavaTemps(), this->n(3));;
    

    double weight = (JavaTemps(), this->n(4));;
    

    JavaFin<ArrayList<GDGameLayer*>*> obstacles = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(obstacles)));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> bird : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        for (JavaFin<GDGameLayer*> obstacle : javaRange([&] { return javaIterable(javaRaw(obstacles)); }))
                            {

                        if(bird != obstacle)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(obstacle->gdObject))->CenterX())); return javaHere(JavaTemps().keep(javaHere(this->state)->flock))->avoid(javaRaw(bird), std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(obstacle->gdObject))->CenterY()), radius, weight); }());
    

                                    }
                                
}

}


                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::startsWith(operation, "Set")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    std::string key = (JavaTemps(), JavaString::substring(operation, 3));;
    

    double value = (JavaTemps(), this->n(2));;
    

                        for (JavaFin<GDGameLayer*> bird : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->flock))->set(javaRaw(bird), javaRaw(key), javaRaw(value)));
    
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "GameOverDialog::GameOverDialog::SetScore") || JavaObjects::equals(javaRaw(this->type), "GameOverDialog::GameOverDialog::IsRetryClicked")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    bool accepted = false;;
    

                        for (JavaFin<GDGameLayer*> dialogLayer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    JavaFin<GDGameOverDialog*> gameOver = (JavaTemps(), javaFresh(dialogLayer->gameOverDialog));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(gameOver)) == dynamic_cast<const void*>(javaRaw(GDGameOverDialog::EMPTY)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::SetScore")))
                        
                                    {
                                    (JavaTemps(), gameOver->setScore(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
    
accepted= true;
    

                                    }
                                
                        else {
                            (JavaTemps(), accepted |= gameOver->retryClicked(javaRaw(this->state), javaRaw(dialogLayer)));
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != accepted;

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->quests))->enabled && (JavaString::startsWith(javaRaw(this->type), "InventoryUI::") || JavaString::startsWith(javaRaw(this->type), "Objectives::") || JavaString::startsWith(javaRaw(this->type), "ObjectiveMarker::") || JavaString::startsWith(javaRaw(this->type), "PauseMenu::PauseDialog::") || JavaObjects::equals(javaRaw(this->type), "Inventories::SetItemCount") || JavaObjects::equals(javaRaw(this->type), "Inventories::SetIsItemEquipped") || JavaObjects::equals(javaRaw(this->type), "Inventories::RemoveItem"))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->quests))->process(this, javaRaw(this->type)));

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "CharacterSelector::CharacterSelector::")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    std::string operation = (JavaTemps(), JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)));;
    

    bool matched = false;;
    

                        for (JavaVar<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(layer)->characterSelector != GDCharacterSelector::EMPTY))
                        
                                    {
                                    (JavaTemps(), matched |= javaHere(JavaTemps().keep(javaHere(layer)->characterSelector))->process(this, javaRaw(layer), operation));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matched;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "WeaponHUD::WeaponHUD::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->weaponHud());;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "UpgradePicker::UpgradePicker::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->upgradePicker());;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "DialogueBox::DialogueBox::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->dialogueBox());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->transition(true));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->transition(false));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "Shop::ShopDialog::") || JavaString::startsWith(javaRaw(this->type), "Shop::CurrencyCounter::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inventory());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "FloatingText::FloatingText::SetText")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(int32_t(0)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> label = (JavaTemps(), javaFresh(javaHere(this->selection)->get(JavaTemps().keep(javaHere(this->selection)->size() -1))));;
    
(JavaTemps(), label->floatingLabel= javaFresh(this->s(2)));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(label->getYP() -this->noticeDistance)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->start(javaRaw(label), "Notice", false, std::move(javaOrdered1), "easeOutQuad", std::move(javaOrdered2), javaNumberCast<int64_t>((1000 *this->noticeSeconds)), true); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "SettingsDialog::") || JavaString::startsWith(javaRaw(this->type), "PauseMenu::PauseDialog::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->dialog());;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "TitleMenu::TitleMenu::")))
                        
                                    {
                                    
    std::string name = (JavaTemps(), this->p(int32_t(0)));;
    
(JavaTemps(), this->collect(name, javaRaw(this->selection)));
    

    bool check = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::WasAnyButtonClicked"));;
    

    bool clicked = false;;
    

                        for (JavaVar<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    JavaFin<GDTitleMenu*> menu = (JavaTemps(), javaFresh(javaHere(layer)->titleMenu));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(menu)) == dynamic_cast<const void*>(javaRaw(GDTitleMenu::EMPTY)))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), check && menu->input(javaRaw(this->state), javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->titleClicks))->put(name, JavaTemps().keep(menu->clicked())));
    
clicked= true;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::SetButtonEnabled")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return menu->enable(std::move(javaOrdered1), JavaTemps().keep(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(2))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(this->p(2))))); }());
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::ShowMenu") || JavaString::endsWith(javaRaw(this->type), "::HideMenu")))
                        
                                    {
                                    (JavaTemps(), menu->show(javaRaw(layer), JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "::ShowMenu"))));
    

                                    }
                                
}


                        if(check && !clicked)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->titleClicks))->remove(name));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !check || this->inverted != clicked;

                                    }
                                

                        if((JavaTemps(), this->choiceBounds.javaLength() > 0))
                        
                                    {
                                    (JavaTemps(), this->collect(javaRaw(this->choiceName), javaRaw(this->selection)));
    

                        for (JavaFin<GDGameLayer*> choice : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->choiceClicked(javaRaw(choice), javaRaw(this->choiceBounds))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("RTSUnitSelection::IsSelected", javaRaw(this->type)) || JavaObjects::equals("RTSUnitSelection::IsPreSelected", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    bool pending = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::IsPreSelected"));;
    

                        for (JavaFin<GDGameLayer*> unit : javaRange([&] { return javaIterable(picked); }))
                            {

                        if((JavaTemps(), unit != 
                                    nullptr
                                 && javaHere(this->selection)->contains(javaRaw(unit))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->unitSelection))->contains(javaRaw(unit), pending));

                                    }
                                
}




        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->selection)->size()); i++)
        {

    JavaFin<GDGameLayer*> candidate = (JavaTemps(), javaFresh(javaHere(this->selection)->get(i)));;
    

                        if(index >= 0 && i != index)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->unitSelection))->contains(javaRaw(candidate), pending)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "TileMapTools::TileIdAtObject")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->gridCell());;

                                    }
                                

                        if(this->sceneConditionArguments >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->evaluateSceneCondition(index, picked));;

                                    }
                                

    std::string name = (JavaTemps(), this->p(int32_t(0)));;
    



        switch ((JavaTemps(), JavaString::switchIndex(javaRaw(this->type), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"ObjectSlicer::SliceObjectIntoPieces", "CreateByName", "TileMapTools::SnapOnTile", "TileMapTools::SetTileIdAtObject", "TileMapTools::RemoveTileAtObject", "RTSUnitSelection::RTSUnitSelection", "RoomBasedCameraMovement::ActiveRoomChanged", "RoomBasedCameraMovement::IsCameraMoving", "RoomBasedCameraMovement::IsCameraZooming", "RoomBasedCameraMovement::MoveCameraToActiveRoom", "Noise::Create", "Noise::SetSeed", "Noise::SetFrequency", "Noise::SetOctaves", "Noise::SetPersistence", "Noise::SetLacunarity", "Checkpoints::SaveCheckpoint", "Checkpoints::CheckpointExist", "Checkpoints::LoadCheckpoint", "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject", "RectangularFloodFill::RectangularFloodFill", "ChatBubble::ChatBubble::DrawChatBubble", "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag", "SpriteMasking::Mask", "SpriteMasking::MaskWithShapePainter", "CurvedMovement::CreatePathFromSvg", "CurvedMovement::ScalePath", "SetSceneVariableAsBoolean", "SceneVariableAsBoolean", "ToggleSceneVariableAsBoolean", "ToggleGlobalVariableAsBoolean", "PushNumber", "SceneVariablePushNumber", "GlobalVariablePushString", "PushString", "ArrayTools::AppendAll", "ArrayTools::ObjectShuffle", "ArrayTools::Shuffle", "ArrayTools::Sort", "VariableClearChildren", "ClearVariableChildren", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "SceneVariableChildCount", "RemoveVariableAt", "VariableRemoveChild", "VariableChildExists2", "VariableChildCount", "CompareArgumentAsNumber", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable2", "SendAsyncRequest", "UnloadFile", "SpatialSound::SetSoundPosition", "SpatialSound::SetListenerPosition", "GlobalVariableAsBoolean", "SetGlobalVariableAsBoolean", "GlobalVolume", "Toolbar::SelectedTool", "Toolbar::SetTool", "Toolbar::UpdateToolSelection", "SetGlobalVolume", "ModGlobalVolume", "SetSoundChannelPitch", "SetSoundChannelVolume", "SetMusicChannelVolume", "ModVolumeMusicCanal", "ModPitchMusicChannel", "ModPlayingOffsetMusicChannel", "ModPlayingOffsetSoundChannel", "SoundChannelPlayingOffset", "MusicChannelPlayingOffset", "SoundChannelPitch", "StopSoundChannel", "StopMusicChannel", "UnloadAllAudio", "MusicPlaying", "MusicPaused", "SoundChannelVolume", "MusicChannelVolume", "MusicCanalVolume", "FileSystem::MakeDirectory", "FileSystem.MakeDirectory", "Screenshot::TakeScreenshot", "ShowLayer", "HideLayer", "LayerVisible", "SetWindowTitle", "SetAdaptGameResolutionAtRuntime", "SetGameResolutionResizeMode", "HideCursor", "CacheSouris", "ShowCursor", "MontreSouris", "IsMouseInsideCanvas", "CameraBorderLeft", "CameraBorderTop", "CameraBorderRight", "CameraBorderBottom", "CameraAngle", "SetCameraAngle", "RotateCamera", "SetGameResolutionSize", "FollowObjectsWithCamera::FollowObjectsWithCamera", "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera", "CopyCameraSettings::CopyCameraSettings", "TravelToRandomPositions::TravelToRandomPositions", "Tween::TweenSceneVariableNumber3", "Tween::TweenCameraPosition", "ZoomCamera", "SetCameraCenterX", "SetCameraCenterY", "ClampCamera", "DragCameraWithPointer::DragCameraWithPointer", "PauseMusicChannel", "ResumeMusicChannel", "RePlaySoundCanal", "PauseSoundCanal", "FadeMusicVolume", "FadeSoundVolume", "MouseX", "CursorX", "MouseY", "SourisY", "SoundPaused", "SoundStopped", "SoundPlaying", "VarScene", "NumberVariable", "StringVariable", "SetStringVariable", "JSONToVariableStructure2", "JSONToGlobalVariableStructure", "ModVarGlobalTxt", "ModVarGlobal", "ModVarSceneTxt", "ModVarScene", "SetNumberVariable", "PinchGesture::IsPinching", "TouchX", "TouchY", "HasTouchEnded", "SystemInfo::HasTouchScreen", "SystemInfo::IsPreview", "AnyKeyReleased", "VoiceRecognition::StartListening", "VoiceRecognition::OnSuccess", "VoiceRecognition::OnError", "Gamepads::C_Any_Button_pressed", "Gamepads::C_Button_released", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::StickAngle", "Gamepads::StickForce", "Gamepads::IsButtonJustPressed", "Gamepads::C_any_button_released", "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide", "Player::IsSteppingOnFloor", "MousePointerLock::RequestPointerLock", "MousePointerLock::ExitPointerLock", "MousePointerLock::isPointerActuallyLocked", "MousePointerLock::isPointerLockUnavailable", "MousePointerLock::isPointerLocked", "MousePointerLock::isEmulatingPointerLock", "MousePointerLock::IsMoving", "MousePointerLock::MovementX", "MousePointerLock::MovementY", "MousePointerLock::TouchSpeedFactor", "MousePointerLock::SetMovementX", "MousePointerLock::SetMovementY", "MousePointerLock::SetTouchSpeedFactor", "CursorMovement::CursorIsMoving", "CursorMovement::CursorStayStill", "Gamepads::C_Controller_X_is_connected", "Gamepads::C_Controller_type", "Gamepads::C_Axis_pushed", "SpriteMultitouchJoystick::IsDirectionPushed4Way", "Gamepads::C_Button_pressed", "SpriteMultitouchJoystick::IsButtonPressed", "BackButton::onBackButtonPressed", "KeyFromTextPressed", "KeyPressed", "DeviceVibration::StartVibration", "DeviceVibration::StartVibrationPattern", "SaveState::SetVariableSaveConfiguration", "SaveState::SaveJustSucceeded", "SaveState::SaveJustFailed", "SaveState::LoadJustSucceeded", "SaveState::LoadJustFailed", "SaveState::TimeSinceLastSave", "SaveState::TimeSinceLastLoad", "DeviceSensors::ActivateOrientationListener", "DeviceSensors::DeactivateOrientationListener", "DeviceSensors::OrientationSensorActive", "DeviceVibration::StopVibration", "ResetTimer", "NoCollisionPoint", "AnyCollisionPoint", "NoCursorOnVisibleObject", "NoCursorOnObject", "CursorOnAny", "NoJoystickPressed", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed", "MouseButtonFromTextPressed", "SourisBouton", "MouseButtonPressed", "SwipeGesture::EnableSwipeDetection", "SwipeGesture::SetLayer", "SwipeGesture::DrawSwipe", "SwipeGesture::IsSwipeInProgress", "SwipeGesture::HasSwipeJustEnded", "SwipeGesture::SwipeDirection_4way", "SwipeGesture::Distance", "SwipeGesture::Duration", "AnyKeyPressed", "NbObjet", "KeyReleased", "MouseButtonReleased", "Physics2::GravityY", "Physics2::PrismaticJointLimitsEnabled", "Physics2::PrismaticJointMotorEnabled", "Physics2::RevoluteJointLimitsEnabled", "Physics2::RevoluteJointMotorEnabled", "Physics2::WheelJointMotorEnabled", "Physics2::DistanceJointDampingRatio", "Physics2::DistanceJointFrequency", "Physics2::DistanceJointLength", "Physics2::EnablePrismaticJointLimits", "Physics2::EnablePrismaticJointMotor", "Physics2::EnableRevoluteJointMotor", "Physics2::EnableWheelJointMotor", "Physics2::FrictionJointMaxForce", "Physics2::FrictionJointMaxTorque", "Physics2::GearJointRatio", "Physics2::MotorJointAngularOffset", "Physics2::MotorJointCorrectionFactor", "Physics2::MotorJointMaxForce", "Physics2::MotorJointMaxTorque", "Physics2::MotorJointOffset", "Physics2::MouseJointDampingRatio", "Physics2::MouseJointFrequency", "Physics2::MouseJointMaxForce", "Physics2::PrismaticJointLimits", "Physics2::PrismaticJointMaxMotorForce", "Physics2::PrismaticJointMotorSpeed", "Physics2::RevoluteJointLimits", "Physics2::RevoluteJointMaxMotorTorque", "Physics2::RopeJointMaxLength", "Physics2::WeldJointDampingRatio", "Physics2::WeldJointFrequency", "Physics2::WheelJointDampingRatio", "Physics2::WheelJointFrequency", "Physics2::RevoluteJointMotorSpeed", "Physics2::EnableRevoluteJointLimits", "Physics2::WheelJointMaxMotorTorque", "Physics2::WheelJointMotorSpeed", "Physics2::Gravity", "Physics2::TimeScale", "Physics2::JointReactionForce", "Physics2::MouseJointTarget", "Physics2::Remove joint", "HasAnyTouchOrMouseStarted", "HasAnyTouchStarted", "KeyFromTextJustPressed", "SetBooleanVariable", "BooleanVariable", "VarGlobalTxt", "BuiltinCommonInstructions::CompareStrings", "TimerPaused", "PauseTimer", "UnPauseTimer", "RepeatEveryXSeconds::Repeat", "Timer", "KeyFromTextReleased", "CompareTimer", "Inventories::HasItem", "Inventories::AddItem", "Inventories::RemoveItem", "Sticker::IsStuck", "Sticker::Sticker::IsStuck", "Distance", "LinkTools::LinkPathFinding::MoveTo", "LinkTools::LinkPathFinding::ForgetPath", "LinkTools::LinkPathFinding::HasReachedNode", "LinkTools::LinkPathFinding::HasReachedDestination", "LinkTools::LinkPathFinding::IsMoving", "LinkTools::CanReach", "LinkTools::CanReachWithMaxWeight", "LinkTools::CanReachWithMaxLength", "Isometry::SnapObjectToIsometricVirtualGrid", "LinkTools::LinkIsometricRectangularNeighbors", "MinesweeperFunctions::CalculateGridNeighbors", "LinkTools::LinkHexagonalNeighbors", "LinkedObjects::PickObjectsLinkedTo", "LinkedObjects::RemoveLinkBetween", "LinkedObjects::RemoveAllLinksOf", "RectangleMovement::MoveToNearestCorner", "RectangleMovement::MoveAlongBorderOfObject", "LinkedObjects::LinkObjects", "CharacterMovement::ChooseAnimationDirection", "PickRandomInstance", "AjoutHasard", "ObjectStack::Contains", "ObjectStack::ContainsAt", "ObjectStack::HasOnTop", "ObjectStack::ContainsBetween", "SnapToGrid::SnapObjectToVirtualGrid", "AjoutObjConcern", "PickAllInstances", "Raycaster3D::RaycastFromCameraCenter", "SceneInstancesCount", "BuiltinCommonInstructions::CompareNumbers", "Egal", "RenderToSprite::RenderObject", "AllBinaryProject::Show", "RenderToSprite::RenderScene", "FixCamera", "CentreCamera", "CenterCameraOnObject", "SceneJustResumed", "WithThreeJS::Rotate3DCameraLikeHead", "ChangeTimeScale", "ChangeLayerTimeScale", "TimeScale", "CameraCenterX", "CameraCenterY", "LayerTimeScale"}; return labels; }))) {
            case 0 /* ObjectSlicer::SliceObjectIntoPieces */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->sliceObjects(picked));;
}
case 1 /* CreateByName */: 

                            {
                            
    std::string requested = (JavaTemps(), this->s(2));;
    

                        if((JavaTemps(), !javaHere(this->namedObjects)->containsKey(requested)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaVar<GDGameLayer*> created = (JavaTemps(), javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))))); return javaHere(JavaTemps().keep(javaHere(this->namedObjects)->get(requested)))->create(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(this->s(5))); }()));;
    
(JavaTemps(), this->pick(picked, javaRaw(created)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 2 /* TileMapTools::SnapOnTile */:  case 3 /* TileMapTools::SetTileIdAtObject */:  case 4 /* TileMapTools::RemoveTileAtObject */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->gridCell());;
}
case 5 /* RTSUnitSelection::RTSUnitSelection */: 

                            {
                            
                        if((JavaTemps(), this->selectionBoxes.javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDExtensionObjectList*> boxes = (JavaTemps(), javaFresh(this->selectionBoxes[0]));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(boxes->instances))->size() == 0))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); return boxes->create(std::move(javaOrdered1), int32_t(0), int32_t(0), JavaTemps().keep(this->s(3))); }());
    

                                    }
                                

    JavaFin<GDGameLayer*> painter = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(JavaTemps().keep(boxes->instances))->get(int32_t(0))))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(painter->gdObject)); return javaHere(javaOrdered1)->zOrder= javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))); }());
    
(JavaTemps(), painter->setPosition(JavaTemps().keep(painter->getXP()), JavaTemps().keep(painter->getYP()), JavaTemps().keep(javaHere(JavaTemps().keep(painter->gdObject))->zOrder)));
    
(JavaTemps(), javaHere(this->state)->updateDepth(javaRaw(painter)));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(javaRaw(this->selection)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseY())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->p(7))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->p(5))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(this->p(6))); return javaHere(JavaTemps().keep(javaHere(this->state)->unitSelection))->update(std::move(javaOrdered1), std::move(javaOrdered2), javaRaw(painter), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), javaRaw(this->boxColor)); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 6 /* RoomBasedCameraMovement::ActiveRoomChanged */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->roomCamera))->changed);
}
case 7 /* RoomBasedCameraMovement::IsCameraMoving */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->roomCamera))->moving);
}
case 8 /* RoomBasedCameraMovement::IsCameraZooming */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->roomCamera))->zooming);
}
case 9 /* RoomBasedCameraMovement::MoveCameraToActiveRoom */: 

                            {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<ArrayList<GDGameLayer*>*> triggers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(triggers)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(triggers))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(javaRaw(this->selection)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(triggers->get(int32_t(0))))->gdObject)); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(this->n(6))); auto&& javaOrdered8 = javaOrdered(JavaTemps().keep(this->n(7))); auto&& javaOrdered9 = javaOrdered(JavaTemps().keep(javaHere(this->util)->SceneWindowWidth())); return javaHere(JavaTemps().keep(javaHere(this->state)->roomCamera))->follow(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), std::move(javaOrdered8), std::move(javaOrdered9), JavaTemps().keep(javaHere(this->util)->SceneWindowHeight())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 10 /* Noise::Create */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->noiseFrequencies))->putIfAbsent(JavaTemps().keep(this->s(1)), 1.0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 11 /* Noise::SetSeed */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->noise))->setSeed(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 12 /* Noise::SetFrequency */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->noiseFrequencies))->put(std::move(javaOrdered1), JavaTemps().keep(this->n(1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 13 /* Noise::SetOctaves */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->noiseOctaves))->put(std::move(javaOrdered1), JavaTemps().keep(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 14 /* Noise::SetPersistence */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->noisePersistence))->put(std::move(javaOrdered1), JavaTemps().keep(this->n(1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 15 /* Noise::SetLacunarity */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->noiseLacunarity))->put(std::move(javaOrdered1), JavaTemps().keep(this->n(1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 16 /* Checkpoints::SaveCheckpoint */:  case 17 /* Checkpoints::CheckpointExist */:  case 18 /* Checkpoints::LoadCheckpoint */: 

                            {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    bool save = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::SaveCheckpoint"));;
    

    bool exists = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::CheckpointExist"));;
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return exists && this->inverted;

                                    }
                                

    std::string key = (JavaTemps(), this->s(save
                        ?
                                4
                                :

                            (exists
                        ?
                                2
                                :

                            3)));;
    

    std::string horizontal = (JavaTemps(), JavaString::valueOf("__Checkpoints.Position.X") +JavaString::valueOf(javaRaw(key)));;
    

    std::string vertical = (JavaTemps(), JavaString::valueOf("__Checkpoints.Position.Y") +JavaString::valueOf(javaRaw(key)));;
    

                        if(save)
                        
                                    {
                                    
    double x = (JavaTemps(), this->n(2));;
    

    double y = (JavaTemps(), this->n(3));;
    

    bool selectedOwner = false;;
    

                        for (JavaVar<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->context)); }))
                            {

                        if((JavaTemps(), javaHere(this->selection)->contains(javaRaw(candidate))))
                        
                                    {
                                    selectedOwner= true;
    
break;

                    

                                    }
                                
}


                        for (JavaVar<GDGameLayer*> owner : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), selectedOwner && owner != this->sourceLayer(javaRaw(this->selection))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(owner)->gdObject), horizontal, x));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(owner)->gdObject), vertical, y));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    JavaFin<GDObject*> owner = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->selection))))->gdObject));;
    

    bool present = (JavaTemps(), javaHere(this->variables)->has(javaRaw(owner), horizontal) && javaHere(this->variables)->has(javaRaw(owner), vertical));;
    

                        if(exists)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != present;

                                    }
                                

                        if((JavaTemps(), !present && (JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(4))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(this->p(4))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    int32_t x = (JavaTemps(), present
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(this->numericVariable(javaRaw(owner), horizontal)))
                                :

                            0);;
    

    int32_t y = (JavaTemps(), present
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(this->numericVariable(javaRaw(owner), vertical)))
                                :

                            0);;
    

    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(targets)));
    

                        for (JavaVar<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {
(JavaTemps(), javaHere(target)->setPosition(x, y, JavaTemps().keep(javaHere(target)->getZP())));
    
(JavaTemps(), javaHere(target)->updateGDObject(int32_t(0)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 19 /* CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject */: 

                            {
                            
    JavaFin<GDExtensionObjectList*> copies = (JavaTemps(), javaFresh(javaHere(this->namedObjects)->get(JavaTemps().keep(this->p(1)))));;
    

                        if(copies == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->n(6))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(this->n(7))); auto&& javaOrdered8 = javaOrdered(JavaTemps().keep(this->s(8))); auto&& javaOrdered9 = javaOrdered(JavaTemps().keep(this->s(9))); return copies->createGrid(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), std::move(javaOrdered8), std::move(javaOrdered9), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(10))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 20 /* RectangularFloodFill::RectangularFloodFill */: 

                            {
                            
                        if((JavaTemps(), this->floodTiles.javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> rectangle : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(rectangle->gdObject)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->s(5))); return javaHere(JavaTemps().keep(this->floodTiles[0]))->fill(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(6))))); }());
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 21 /* ChatBubble::ChatBubble::DrawChatBubble */:  case 22 /* ChatBubble::ChatBubble::DrawChatBubbleWithNameTag */: {(JavaTemps(), this->collect(name, javaRaw(this->selection)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection)) || this->bubble == GDChatBubble::NONE))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->bubbleString(int32_t(0)))); return javaHere(this->bubble)->update(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(this->bubbleString(1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 23 /* SpriteMasking::Mask */: {
    JavaFin<ArrayList<GDGameLayer*>*> masks = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(masks)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(masks))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> masked : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), masked->clipToSprite(JavaTemps().keep(javaHere(masks)->get(int32_t(0))), javaRaw(this->maskAnchorX), javaRaw(this->maskAnchorY)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->selection)));;
}
case 24 /* SpriteMasking::MaskWithShapePainter */: {
    JavaFin<ArrayList<GDGameLayer*>*> painters = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(painters)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(painters))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> masked : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), masked->fieldMask= javaFresh(javaHere(JavaTemps().keep(painters->get(int32_t(0))))->field));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->selection)));;
}
case 25 /* CurvedMovement::CreatePathFromSvg */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(JavaTemps().keep(javaHere(this->state)->curves))->create(std::move(javaOrdered1), JavaTemps().keep(this->s(2))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 26 /* CurvedMovement::ScalePath */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->curves))->scale(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(3))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 27 /* SetSceneVariableAsBoolean */: {
    JavaFin<Object*> beforeFlag = (JavaTemps(), javaFresh(javaHere(this->variables)->has(javaRaw(this->scene), name)
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), name)))
                                :

                            JavaBoxes::toObject(JavaTemps().keep(std::decay_t<decltype(this->variables->get(this->scene, name))>{}))));;
    

    bool sceneFlag = (JavaTemps(), this->flag(
                                        JavaTemps().keep((dynamic_cast<const JavaNumber*>(javaRaw(beforeFlag)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<double>(javaRaw((beforeFlag))) != 0
                                :

                            JavaObjects::equals(javaRaw(Boolean::TRUE), javaRaw(beforeFlag)))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(beforeFlag)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), name, sceneFlag
                        ?
                                1
                                :

                            0));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), name, sceneFlag));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 28 /* SceneVariableAsBoolean */: {
    JavaFin<Object*> flagValue = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), name)))));;
    

    bool actualFlag = 
                                        (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(flagValue)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<double>(javaRaw((flagValue))) != 0
                                :

                            JavaObjects::equals(javaRaw(Boolean::TRUE), javaRaw(flagValue)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (actualFlag == Boolean::parseBoolean(JavaTemps().keep(this->p(1)))));
}
case 29 /* ToggleSceneVariableAsBoolean */: {(JavaTemps(), this->toggle(javaRaw(this->scene), name));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 30 /* ToggleGlobalVariableAsBoolean */: {(JavaTemps(), this->toggle(javaRaw(this->game), name));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 31 /* PushNumber */:  case 32 /* SceneVariablePushNumber */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "PushNumber")
                        ?
                                this->owner(name)
                                :

                            javaRaw(this->scene))); return javaHere(this->variables)->resize(std::move(javaOrdered1), name, int32_t(0), JavaTemps().keep(this->n(1)), true); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 33 /* GlobalVariablePushString */:  case 34 /* PushString */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "GlobalVariablePushString")
                        ?
                                javaRaw(this->game)
                                :

                            this->owner(name))); return javaHere(this->variables)->pushString(std::move(javaOrdered1), name, JavaTemps().keep(this->s(1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 35 /* ArrayTools::AppendAll */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return javaHere(this->variables)->appendAll(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->p(2))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 36 /* ArrayTools::ObjectShuffle */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> targetLayer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(targetLayer->gdObject)); return javaHere(this->variables)->reorder(std::move(javaOrdered1), JavaTemps().keep(this->p(2)), true); }());
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 37 /* ArrayTools::Shuffle */:  case 38 /* ArrayTools::Sort */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return javaHere(this->variables)->reorder(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "ArrayTools::Shuffle"))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 39 /* VariableClearChildren */:  case 40 /* ClearVariableChildren */: {
    JavaFin<Object*> owner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->owner(name)))));;
    

    JavaFin<Object*> children = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(owner), name)))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaBox<JavaArray<JavaArray<std::string>>>*>(javaRaw(children)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), name, JavaTemps().keep((JavaArray<JavaArray<std::string>>(0, JavaTemps().keep(JavaArray<std::string>(0)))))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), children != 
                                    nullptr
                                 && javaHere(JavaTemps().keep(children->getClass()))->isArray()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), name, JavaTemps().keep(Array::newInstance(JavaTemps().keep(javaHere(JavaTemps().keep(children->getClass()))->getComponentType()), int32_t(0)))));
    

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (javaIsRawMap<HashMap<Object*, Object*>>(javaRaw(children)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaRawMap<HashMap<Object*, Object*>>(javaRaw(children)))))->clear());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 41 /* SceneVariableRemoveAt */:  case 42 /* GlobalVariableRemoveAt */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "GlobalVariableRemoveAt")
                        ?
                                static_cast<Object*>(javaRaw(this->game))
                                :

                            static_cast<Object*>(javaRaw(this->scene)))); return javaHere(this->variables)->removeAt(std::move(javaOrdered1), name, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 43 /* SceneVariableChildCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(this->variables)->count(javaRaw(this->scene), name)), 1));
}
case 44 /* RemoveVariableAt */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); return javaHere(this->variables)->resize(std::move(javaOrdered1), name, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))), int32_t(0), false); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 45 /* VariableRemoveChild */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); return javaHere(this->variables)->removeChild(std::move(javaOrdered1), name, JavaTemps().keep(this->s(1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 46 /* VariableChildExists2 */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); return javaHere(this->variables)->has(std::move(javaOrdered1), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(name) +JavaString::valueOf("."))) +JavaString::valueOf(JavaTemps().keep(this->s(1))))); }());
}
case 47 /* VariableChildCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(this->variables)->count(JavaTemps().keep(this->owner(name)), name)), 1));
}
case 48 /* CompareArgumentAsNumber */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(this->number(JavaTemps().keep(GDInstructionOperands::unquote(name)))), 1));
}
case 49 /* CopyVariableToArgument */:  case 50 /* CopyVariableToArgument2 */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->copyToArgument(name, JavaTemps().keep(this->structurePath(JavaTemps().keep(this->p(1))))));;
}
case 51 /* CopyArgumentToVariable2 */: {
    std::string key = (JavaTemps(), GDInstructionOperands::unquote(name));;
    

                        if((JavaTemps(), !javaHere(this->arguments)->containsKey(javaRaw(key))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    std::string destination = (JavaTemps(), this->structurePath(JavaTemps().keep(this->p(1))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(javaRaw(destination)))); return javaHere(this->variables)->set(std::move(javaOrdered1), javaRaw(destination), JavaTemps().keep(GDInstruction::copyValue(JavaTemps().keep(javaHere(this->arguments)->get(javaRaw(key)))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 52 /* SendAsyncRequest */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(int32_t(0)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->p(4))); return javaHere(this->state)->request(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->p(5)), JavaTemps().keep((JavaArray<GDNode*>(0)))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 53 /* UnloadFile */: {(JavaTemps(), javaHere(this->state)->unloadStorage(JavaTemps().keep(this->s(int32_t(0)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 54 /* SpatialSound::SetSoundPosition */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); return javaHere(this->game)->positionSound(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(this->n(4))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 55 /* SpatialSound::SetListenerPosition */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(int32_t(0)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(1))); return javaHere(this->game)->moveListener(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(2))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 56 /* GlobalVariableAsBoolean */: {
    JavaFin<Object*> globalFlag = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->game), name)))));;
    

    bool activeFlag = 
                                        (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(globalFlag)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<double>(javaRaw((globalFlag))) != 0
                                :

                            JavaObjects::equals(javaRaw(Boolean::TRUE), javaRaw(globalFlag)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (activeFlag == Boolean::parseBoolean(JavaTemps().keep(this->p(1)))));
}
case 57 /* SetGlobalVariableAsBoolean */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->game)); return javaHere(this->variables)->set(std::move(javaOrdered1), name, JavaTemps().keep(Boolean::parseBoolean(JavaTemps().keep(this->p(1))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 58 /* GlobalVolume */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(this->game)->masterVolume()), 1));
}
case 59 /* Toolbar::SelectedTool */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(JavaTemps().keep(javaHere(this->state)->selectedTool), JavaTemps().keep(this->s(2))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), int32_t(0)); }());
}
case 60 /* Toolbar::SetTool */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); return javaHere(javaOrdered1)->selectedTool= this->s(2); }());
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> button : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(this->state)->setSwitch(javaRaw(button), JavaTemps().keep(JavaObjects::equals(JavaTemps().keep(javaHere(this->state)->selectedTool), JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(button->gdObject), "BuildingName"))))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 61 /* Toolbar::UpdateToolSelection */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> button : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->justSwitched(javaRaw(button), true)))
                        
                                    {
                                    
                        for (JavaFin<GDGameLayer*> otherButton : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if(otherButton != button)
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->setSwitch(javaRaw(otherButton), false));
    

                                    }
                                
}

break;

                    

                                    }
                                
}

(JavaTemps(), javaHere(this->state)->selectedTool= "None");
    

                        for (JavaFin<GDGameLayer*> button : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->checked(javaRaw(button))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->selectedTool= javaFresh(JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(button->gdObject), "BuildingName")))));
    
break;

                    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 62 /* SetGlobalVolume */:  case 63 /* ModGlobalVolume */: {(JavaTemps(), javaHere(this->game)->setMasterVolume(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(this->game)->masterVolume()), 1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 64 /* SetSoundChannelPitch */:  case 65 /* SetSoundChannelVolume */:  case 66 /* SetMusicChannelVolume */:  case 67 /* ModVolumeMusicCanal */:  case 68 /* ModPitchMusicChannel */:  case 69 /* ModPlayingOffsetMusicChannel */:  case 70 /* ModPlayingOffsetSoundChannel */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->adjustAudioChannel());;
}
case 71 /* SoundChannelPlayingOffset */:  case 72 /* MusicChannelPlayingOffset */: {
    JavaFin<GDGlobals::Channel*> playback = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((JavaObjects::equals("SoundChannelPlayingOffset", javaRaw(this->type))
                        ?
                                javaRaw(javaHere(this->game)->soundChannels)
                                :

                            javaRaw(javaHere(this->game)->musicChannels))))->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(playback == 
                                    nullptr
                                
                        ?
                                0
                                :

                            javaHere(JavaTemps().keep(playback->player))->getMediaTime() /1000000.0), 2));
}
case 73 /* SoundChannelPitch */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(GDGlobals::pitch(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->game)->soundChannels))->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))))))), 2));
}
case 74 /* StopSoundChannel */: {(JavaTemps(), javaHere(this->game)->stopSoundChannel(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 75 /* StopMusicChannel */: {(JavaTemps(), javaHere(this->game)->stopMusicChannel(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 76 /* UnloadAllAudio */: {(JavaTemps(), javaHere(this->game)->unloadAllAudio(javaRaw(this->channels)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 77 /* MusicPlaying */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->game)->musicPlaying(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
}
case 78 /* MusicPaused */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->game)->musicPaused(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
}
case 79 /* SoundChannelVolume */: 

                            {
                            
    JavaVar<GDGlobals::Channel*> channel = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->game)->soundChannels))->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(channel == 
                                    nullptr
                                
                        ?
                                0
                                :

                            javaHere(channel)->volume +javaHere(channel)->volumeFraction), 2));

                            }
                    

case 80 /* MusicChannelVolume */:  case 81 /* MusicCanalVolume */: {
    JavaFin<GDGlobals::Channel*> music = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->game)->musicChannels))->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(music == 
                                    nullptr
                                
                        ?
                                0
                                :

                            music->volume +music->volumeFraction), 2));
}
case 82 /* FileSystem::MakeDirectory */:  case 83 /* FileSystem.MakeDirectory */: 

                            {
                            
    bool created = (JavaTemps(), javaHere(JavaTemps().keep(GDDirectories::getInstance()))->makeDirectory(JavaTemps().keep(this->s(int32_t(0)))));;
    

                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(this->p(1)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->set(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), JavaTemps().keep(created
                        ?
                                javaRaw(GDDirectories::OK)
                                :

                            javaRaw(GDDirectories::ERROR))); }());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return created;

                            }
                    

case 84 /* Screenshot::TakeScreenshot */: {(JavaTemps(), javaHere(JavaTemps().keep(GDScreenshot::getInstance()))->save(JavaTemps().keep(this->s(1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 85 /* ShowLayer */:  case 86 /* HideLayer */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(this->state)->setLayerVisible(std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "ShowLayer"))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 87 /* LayerVisible */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->layerVisible(JavaTemps().keep(this->s(1))));
}
case 88 /* SetWindowTitle */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(ABToGBUtil::getInstance()))->abCanvas))->setTitle(JavaTemps().keep(this->s(1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 89 /* SetAdaptGameResolutionAtRuntime */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(1))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(1))) || Boolean::parseBoolean(JavaTemps().keep(this->p(1))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->parameters.javaLength() >= 4
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(this->n(2)))
                                :

                            0)); return javaHere(this->util)->setAdaptResolution(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->parameters.javaLength() >= 4
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(this->n(3)))
                                :

                            0)); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 90 /* SetGameResolutionResizeMode */: {(JavaTemps(), javaHere(this->util)->setResizeMode(JavaTemps().keep(this->s(1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 91 /* HideCursor */:  case 92 /* CacheSouris */: {(JavaTemps(), javaHere(JavaTemps().keep(GDPointer::getInstance()))->setVisible(false));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 93 /* ShowCursor */:  case 94 /* MontreSouris */: {(JavaTemps(), javaHere(JavaTemps().keep(GDPointer::getInstance()))->setVisible(true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 95 /* IsMouseInsideCanvas */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->util)->mouseInsideCanvas());
}
case 96 /* CameraBorderLeft */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(this->state)->cameraLeft(JavaTemps().keep(this->s(1)))), 3));
}
case 97 /* CameraBorderTop */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(this->state)->cameraTop(JavaTemps().keep(this->s(1)))), 3));
}
case 98 /* CameraBorderRight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(JavaTemps().keep(this->s(1))))); return javaOrdered1 +javaHere(this->util)->SceneWindowWidth(); }()), 3));
}
case 99 /* CameraBorderBottom */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraTop(JavaTemps().keep(this->s(1))))); return javaOrdered1 +javaHere(this->util)->SceneWindowHeight(); }()), 3));
}
case 100 /* CameraAngle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->cameraAngles))->getOrDefault(JavaTemps().keep(this->s(3)), 0.0)), 1));
}
case 101 /* SetCameraAngle */:  case 102 /* RotateCamera */: {
    std::string angleLayer = (JavaTemps(), this->s(3));;
    

    double previousAngle = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->cameraAngles))->getOrDefault(angleLayer, 0.0));;
    

    double angleValue = (JavaTemps(), this->n(2));;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(1)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/", "=", ""}; return labels; }))) {
            case 0 /* + */: {angleValue= previousAngle +angleValue;
    
break;

                    
}
case 1 /* - */: {angleValue= previousAngle -angleValue;
    
break;

                    
}
case 2 /*  */: {angleValue= previousAngle *angleValue;
    
break;

                    
}
case 3 /* / */: {
                        if(angleValue == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), angleValue= previousAngle /javaDivisor(angleValue));
    
break;

                    
}
case 4 /* = */:  case 5 /*  */: {break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Camera rotation operator ") +JavaString::valueOf(JavaTemps().keep(this->p(1))))));
}

        }       
        
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->cameraAngles))->put(angleLayer, angleValue));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 103 /* SetGameResolutionSize */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); return javaHere(this->util)->setResolution(std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 104 /* FollowObjectsWithCamera::FollowObjectsWithCamera */:  case 105 /* FollowObjectsWithCamera::FollowMultipleObjectsWithCamera */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->followGroup());;
}
case 106 /* CopyCameraSettings::CopyCameraSettings */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->copyView());;
}
case 107 /* TravelToRandomPositions::TravelToRandomPositions */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->travel(index, picked));;
}
case 108 /* Tween::TweenSceneVariableNumber3 */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); auto&& javaOrdered2 = javaOrdered(javaRaw(this->variables)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->structurePath(JavaTemps().keep(this->p(2))))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startSceneVariable(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), JavaTemps().keep(Math::round(JavaTemps().keep(1000 *this->n(5))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 109 /* Tween::TweenCameraPosition */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered1_1 -javaHere(this->util)->SceneWindowWidth() /2.0; }())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(3))); return javaOrdered1_1 -javaHere(this->util)->SceneWindowHeight() /2.0; }())); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->s(6))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startCamera(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(Math::round(JavaTemps().keep(this->n(5))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 110 /* ZoomCamera */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(this->state)->setCameraZoom(std::move(javaOrdered1), JavaTemps().keep(this->n(1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 111 /* SetCameraCenterX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->moveCamera(true));;
}
case 112 /* SetCameraCenterY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->moveCamera(false));;
}
case 113 /* ClampCamera */: {(JavaTemps(), this->clampCamera());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 114 /* DragCameraWithPointer::DragCameraWithPointer */: {(JavaTemps(), this->dragCamera());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 115 /* PauseMusicChannel */:  case 116 /* ResumeMusicChannel */:  case 117 /* RePlaySoundCanal */:  case 118 /* PauseSoundCanal */:  case 119 /* FadeMusicVolume */:  case 120 /* FadeSoundVolume */: {
    int32_t channel = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))));;
    

                        if(channel >= 0)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->game)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); return javaHere(this->state)->channel(std::move(javaOrdered1), javaRaw(channel), javaRaw(this->type), std::move(javaOrdered2), JavaTemps().keep(this->n(3))); }());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 121 /* MouseX */:  case 122 /* CursorX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(this->state)->cameraX))->getOrDefault(JavaTemps().keep(this->s(3)), int32_t(0)); }()), 1));
}
case 123 /* MouseY */:  case 124 /* SourisY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseY())); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(this->state)->cameraY))->getOrDefault(JavaTemps().keep(this->s(3)), int32_t(0)); }()), 1));
}
case 125 /* SoundPaused */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->game)->soundPaused(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
}
case 126 /* SoundStopped */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->game)->soundStopped(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
}
case 127 /* SoundPlaying */: {
    int32_t soundIndex = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (!javaHere(this->game)->soundPaused(soundIndex) && !javaHere(this->game)->soundStopped(soundIndex)));
}
case 128 /* VarScene */: {
                        if((JavaTemps(), JavaString::contains(name, "[")))
                        
                                    {
                                    
    std::string reference = (JavaTemps(), this->structurePath(name));;
    

    double left = (JavaTemps(), javaHere(this->variables)->has(javaRaw(this->scene), reference)
                        ?
                                JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(javaRaw(this->scene), reference))))
                                :

                            0);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(left, 1));

                                    }
                                
}
case 129 /* NumberVariable */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(this->number(name)), 1));
}
case 130 /* StringVariable */: {
    std::string stringField = (JavaTemps(), JavaString::contains(name, "].")
                        ?
                                this->structurePath(name)
                                :

                            name);;
    

    JavaFin<Object*> stringOwner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->owner(stringField)))));;
    

    std::string currentText = (JavaTemps(), javaHere(this->variables)->has(javaRaw(stringOwner), stringField)
                        ?
                                JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(stringOwner), stringField)))
                                :

                            "");;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(currentText, JavaTemps().keep(this->s(2))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), int32_t(0)); }());
}
case 131 /* SetStringVariable */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::contains(name, "].")
                        ?
                                this->structurePath(name)
                                :

                            name)); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->s(2))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 132 /* JSONToVariableStructure2 */:  case 133 /* JSONToGlobalVariableStructure */: {
    std::string serialized = (JavaTemps(), this->s(int32_t(0)));;
    

                        if((JavaTemps(), JavaString::isEmpty(serialized)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<JSONObject*> parsed = (JavaTemps(), javaFresh(JavaNew<JSONObject>(serialized).get()));;
    

    std::string destinationPath = (JavaTemps(), this->p(1));;
    

    JavaFin<Object*> destinationOwner = (JavaTemps(), javaFresh(JavaObjects::equals(javaRaw(this->type), "JSONToVariableStructure2")
                        ?
                                JavaBoxes::toObject(static_cast<Object*>(javaRaw(this->scene)))
                                :

                            JavaBoxes::toObject(static_cast<Object*>(javaRaw(this->game)))));;
    

                        if((JavaTemps(), javaHere(this->variables)->has(javaRaw(destinationOwner), destinationPath)))
                        
                                    {
                                    (JavaTemps(), this->readStructure(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(destinationOwner), destinationPath)), javaRaw(parsed)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->variables)->set(javaRaw(destinationOwner), destinationPath, JavaTemps().keep(this->jsonValue(javaRaw(parsed)))));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 134 /* ModVarGlobalTxt */: {
    std::string globalTextPath = (JavaTemps(), this->structurePath(name));;
    

    int32_t fieldDot = (JavaTemps(), JavaString::indexOf(globalTextPath, '.'));;
    

    std::string rootField = (JavaTemps(), fieldDot > 0
                        ?
                                JavaString::substring(globalTextPath, int32_t(0), fieldDot)
                                :

                            globalTextPath);;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->game)->implicitStructureStrings))->containsKey(globalTextPath) || !javaHere(this->variables)->has(javaRaw(this->game), rootField)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->game)->implicitStructureStrings))->put(globalTextPath, JavaTemps().keep(this->s(2))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->game)); return javaHere(this->variables)->set(std::move(javaOrdered1), globalTextPath, JavaTemps().keep(this->s(2))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 135 /* ModVarGlobal */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->game)); return javaHere(this->variables)->set(std::move(javaOrdered1), name, JavaTemps().keep(this->adjusted(JavaTemps().keep(this->numericVariable(javaRaw(this->game), name)), 1))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 136 /* ModVarSceneTxt */: {
    std::string textPath = (JavaTemps(), this->structurePath(name));;
    

    std::string textPrefix = (JavaTemps(), JavaObjects::equals("+", JavaTemps().keep(this->p(1))) && javaHere(this->variables)->has(javaRaw(this->scene), textPath)
                        ?
                                JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), textPath)))
                                :

                            "");;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->set(std::move(javaOrdered1), textPath, JavaTemps().keep(JavaString::valueOf(textPrefix) +JavaString::valueOf(JavaTemps().keep(this->s(2))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 137 /* ModVarScene */: {
    std::string numericPath = (JavaTemps(), this->structurePath(name));;
    

    double next = (JavaTemps(), this->n(2));;
    

    bool accumulate = (JavaTemps(), JavaString::contains(JavaTemps().keep(this->p(2)), "TimeDelta(") && (JavaObjects::equals("+", JavaTemps().keep(this->p(1))) || JavaObjects::equals("-", JavaTemps().keep(this->p(1)))));;
    

    double stored = (JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(1))) || !javaHere(this->variables)->has(javaRaw(this->scene), numericPath)
                        ?
                                0
                                :

                            JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(javaRaw(this->scene), numericPath)))));;
    

    double prior = (JavaTemps(), accumulate
                        ?
                                stored +javaHere(JavaTemps().keep(javaHere(this->state)->sceneFractions))->getOrDefault(numericPath, 0.0)
                                :

                            stored);;
    

    double result= 0.0;;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(1)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {result= prior +next;
    
break;

                    
}
case 1 /* - */: {result= prior -next;
    
break;

                    
}
case 2 /*  */: {result= prior *next;
    
break;

                    
}
case 3 /* / */: {(JavaTemps(), result= javaFresh(prior /javaDivisor(next)));
    
break;

                    
}
default: {result= next;
    
}

        }       
        
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), numericPath, javaRaw(result)));
    

                        if((JavaTemps(), JavaString::contains(JavaTemps().keep(this->p(2)), ".DraggableSliderControl::") || (JavaObjects::equals("=", JavaTemps().keep(this->p(1))) && (JavaString::contains(JavaTemps().keep(this->p(2)), "/") || JavaString::contains(JavaTemps().keep(this->p(2)), "ExtendedMath::")) && result != Math::rint(javaRaw(result)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->sliderNumbers))->put(numericPath, javaRaw(result)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->sliderNumbers))->remove(numericPath));
    

                        }
                            

                        if(accumulate)
                        
                                    {
                                    
    double written = (JavaTemps(), JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(javaRaw(this->scene), numericPath)))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->sceneFractions))->put(numericPath, result -written));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->sceneFractions))->remove(numericPath));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 138 /* SetNumberVariable */: {
                        if((JavaTemps(), JavaString::contains(name, "].") && JavaString::indexOf(name, '[') > 0))
                        
                                    {
                                    
    std::string field = (JavaTemps(), this->structurePath(name));;
    

    JavaFin<Object*> root = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->owner(javaRaw(field))))));;
    

    double priorChildValue = (JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(1)))
                        ?
                                0
                                :

                            this->numericVariable(javaRaw(root), javaRaw(field)));;
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(root), javaRaw(field), JavaTemps().keep(this->adjusted(priorChildValue, 1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), (JavaString::contains(name, ".") && !JavaString::startsWith(name, "this.") && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); return javaHere(this->variables)->has(std::move(javaOrdered1), JavaTemps().keep(JavaString::substring(name, int32_t(0), JavaTemps().keep(JavaString::indexOf(name, '.'))))); }()) || (JavaString::indexOf(name, '[') > 0 && JavaString::endsWith(name, "]") && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); return javaHere(this->variables)->has(std::move(javaOrdered1), JavaTemps().keep(JavaString::substring(name, int32_t(0), JavaTemps().keep(JavaString::indexOf(name, '['))))); }())))
                        
                                    {
                                    
    std::string path = (JavaTemps(), this->structurePath(name));;
    

    JavaFin<Object*> variableOwner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->owner(javaRaw(path))))));;
    

    double oldValue = (JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(1)))
                        ?
                                0
                                :

                            this->numericVariable(javaRaw(variableOwner), javaRaw(path)));;
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(variableOwner), javaRaw(path), JavaTemps().keep(this->adjusted(oldValue, 1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(1))) && javaHere(this->variables)->has(JavaTemps().keep(this->owner(name)), name)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); return javaHere(this->variables)->set(std::move(javaOrdered1), name, JavaTemps().keep(this->n(2))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    double previous = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->getOrDefault(name, 0.0));;
    

    double operand = (JavaTemps(), this->n(2));;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(1)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->put(name, previous +operand));
    
break;

                    
}
case 1 /* - */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->put(name, previous -operand));
    
break;

                    
}
case 2 /*  */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->put(name, previous *operand));
    
break;

                    
}
case 3 /* / */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->put(name, JavaTemps().keep(previous /javaDivisor(operand))));
    
break;

                    
}
default: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->put(name, operand));
    
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 139 /* PinchGesture::IsPinching */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->pinching());
}
case 140 /* TouchX */:  case 141 /* TouchY */: {
    bool horizontal = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "TouchX"));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->touchCoordinate(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))), horizontal))); return javaOrdered1 +(horizontal
                        ?
                                javaHere(this->state)->cameraLeft(JavaTemps().keep(this->s(4)))
                                :

                            javaHere(this->state)->cameraTop(JavaTemps().keep(this->s(4)))); }()), 2));
}
case 142 /* HasTouchEnded */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->ended(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
}
case 143 /* SystemInfo::HasTouchScreen */: {
    JavaFin<TouchScreenFactory*> touchScreenFactory = (JavaTemps(), javaFresh(TouchScreenFactory::getInstance()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (touchScreenFactory->isTouch() && (!javaHere(JavaTemps().keep(GDConfig::getInstance()))->isFingerControls() || touchScreenFactory->getTouchScreenType() != javaHere(JavaTemps().keep(TouchScreenTypesFactory::getInstance()))->NOTOUCH)));
}
case 144 /* SystemInfo::IsPreview */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;
}
case 145 /* AnyKeyReleased */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->anyKeyReleased());
}
case 146 /* VoiceRecognition::StartListening */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->voiceRecognition))->listen(JavaTemps().keep(this->s(1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 147 /* VoiceRecognition::OnSuccess */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->voiceRecognition))->success());
}
case 148 /* VoiceRecognition::OnError */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->voiceRecognition))->failed());
}
case 149 /* Gamepads::C_Any_Button_pressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->buttonHeld(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1)))), ""));
}
case 150 /* Gamepads::C_Button_released */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); return javaHere(this->state)->buttonReleased(std::move(javaOrdered1), JavaTemps().keep(this->s(2))); }());
}
case 151 /* SpriteMultitouchJoystick::StickForce */:  case 152 /* SpriteMultitouchJoystick::StickAngle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); auto&& javaOrdered1_2 = javaOrdered(JavaTemps().keep(this->s(4))); return javaHere(this->state)->touchStick(std::move(javaOrdered1_1), std::move(javaOrdered1_2), JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "StickAngle"))); }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(2))); }());
}
case 153 /* Gamepads::StickForce */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); return javaHere(this->state)->stick(std::move(javaOrdered1_1), JavaTemps().keep(this->s(4)), false); }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(2))); }());
}
case 154 /* Gamepads::IsButtonJustPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); return javaHere(this->state)->gamepadJustPressed(std::move(javaOrdered1), JavaTemps().keep(this->s(2))); }());
}
case 155 /* Gamepads::C_any_button_released */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->anyGamepadButtonReleased(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
}
case 156 /* SpriteMultitouchJoystick::HasTouchStartedOnScreenSide */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::equalsIgnoreCase("Left", JavaTemps().keep(this->s(2))))); return javaHere(this->state)->touchBeganOnSide(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->SceneWindowWidth())); }());
}
case 157 /* Player::IsSteppingOnFloor */: 

                            {
                            
    int32_t end = (JavaTemps(), this->parameters.javaLength() -1);;
    

    int32_t animationIndex = (JavaTemps(), Integer.parseInt(JavaTemps().keep(this->p(end))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> player : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->grounded(javaRaw(player)) || ![&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(animationIndex))); return JavaObjects::equals(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->getAnimationFromIndex(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->animation)))); }()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t frame = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(player)->getIndexedAnimationInterface()))->getFrame());;
    



        
                        for (
    int32_t i = animationIndex +1;i < end; i++)
        {

                        if((JavaTemps(), frame == Integer.parseInt(JavaTemps().keep(this->p(i)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                            }
                    

case 158 /* MousePointerLock::RequestPointerLock */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->request(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 159 /* MousePointerLock::ExitPointerLock */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->exit());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 160 /* MousePointerLock::isPointerActuallyLocked */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;
}
case 161 /* MousePointerLock::isPointerLockUnavailable */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;
}
case 162 /* MousePointerLock::isPointerLocked */:  case 163 /* MousePointerLock::isEmulatingPointerLock */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->active());
}
case 164 /* MousePointerLock::IsMoving */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->hover(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dx != 0 || javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dy != 0));
}
case 165 /* MousePointerLock::MovementX */:  case 166 /* MousePointerLock::MovementY */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->hover(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "MovementX")
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dx)
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dy)), 1));
}
case 167 /* MousePointerLock::TouchSpeedFactor */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->touchSpeed), 1));
}
case 168 /* MousePointerLock::SetMovementX */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->relativePointer)); return javaHere(javaOrdered1)->dx= this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dx), 1); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 169 /* MousePointerLock::SetMovementY */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->relativePointer)); return javaHere(javaOrdered1)->dy= this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dy), 1); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 170 /* MousePointerLock::SetTouchSpeedFactor */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->relativePointer)); return javaHere(javaOrdered1)->touchSpeed= this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->touchSpeed), 1); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 171 /* CursorMovement::CursorIsMoving */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->cursorMoving(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());
}
case 172 /* CursorMovement::CursorStayStill */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseY())); return javaHere(this->state)->cursorStill(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(1))); }());
}
case 173 /* Gamepads::C_Controller_X_is_connected */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != !JavaString::isEmpty(JavaTemps().keep(javaHere(this->state)->gamepadType(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))))));
}
case 174 /* Gamepads::C_Controller_type */: 

                            {
                            
    double controllerPlayer = (JavaTemps(), this->n(1));;
    

    std::string controllerType = (JavaTemps(), this->s(2));;
    

                        if((JavaTemps(), controllerPlayer < 1 || controllerPlayer > 5 || controllerPlayer != javaNumberCast<int32_t>(controllerPlayer) || JavaString::isEmpty(controllerType)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                                    }
                                

    std::string controllerName = (JavaTemps(), javaHere(this->state)->gamepadType(javaNumberCast<int32_t>(controllerPlayer)));;
    

    int32_t length = (JavaTemps(), JavaString::length(controllerType));;
    



        
                        for (
    int32_t offset = 0;(JavaTemps(), offset <= JavaString::length(controllerName) -length); offset++)
        {

                        if((JavaTemps(), JavaString::regionMatches(controllerName, true, offset, controllerType, int32_t(0), length)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                            }
                    

case 175 /* Gamepads::C_Axis_pushed */:  case 176 /* SpriteMultitouchJoystick::IsDirectionPushed4Way */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->held(JavaTemps().keep(this->s(3))));
}
case 177 /* Gamepads::C_Button_pressed */: {
                        if((JavaTemps(), javaHere(this->state)->gamepadCount() > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))); return javaHere(this->state)->buttonHeld(std::move(javaOrdered1), JavaTemps().keep(this->s(2))); }());

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->held(JavaTemps().keep(this->s(2))));
}
case 178 /* SpriteMultitouchJoystick::IsButtonPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->held(JavaTemps().keep(this->s(2))));
}
case 179 /* BackButton::onBackButtonPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->justPressed("Escape"));
}
case 180 /* KeyFromTextPressed */:  case 181 /* KeyPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->held(JavaTemps().keep(this->s(1))));
}
case 182 /* DeviceVibration::StartVibration */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->vibration))->start(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(int32_t(0)))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 183 /* DeviceVibration::StartVibrationPattern */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->vibration))->startPattern(JavaTemps().keep(this->s(int32_t(0)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 184 /* SaveState::SetVariableSaveConfiguration */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2))))); return javaHere(JavaTemps().keep(javaHere(this->state)->saves))->configure(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->s(3))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 185 /* SaveState::SaveJustSucceeded */:  case 186 /* SaveState::SaveJustFailed */:  case 187 /* SaveState::LoadJustSucceeded */:  case 188 /* SaveState::LoadJustFailed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::startsWith(javaRaw(this->type), "SaveState::Save"))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "Succeeded"))); return javaHere(JavaTemps().keep(javaHere(this->state)->saves))->completed(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(this->state)->frameIndex())); }());
}
case 189 /* SaveState::TimeSinceLastSave */:  case 190 /* SaveState::TimeSinceLastLoad */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "Save"))); return javaHere(JavaTemps().keep(javaHere(this->state)->saves))->elapsed(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->sceneTime())); }()), 1));
}
case 191 /* DeviceSensors::ActivateOrientationListener */: {(JavaTemps(), javaHere(this->state)->listenForOrientation(true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 192 /* DeviceSensors::DeactivateOrientationListener */: {(JavaTemps(), javaHere(this->state)->listenForOrientation(false));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 193 /* DeviceSensors::OrientationSensorActive */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->orientationActive());
}
case 194 /* DeviceVibration::StopVibration */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->vibration))->stop());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 195 /* ResetTimer */: {(JavaTemps(), javaHere(this->state)->resetTimer(JavaTemps().keep(this->s(1))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 196 /* NoCollisionPoint */:  case 197 /* AnyCollisionPoint */: 

                            {
                            
    bool requireHit = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "AnyCollisionPoint"));;
    

    double pointX = (JavaTemps(), this->n(1));;
    

    double pointY = (JavaTemps(), this->n(2));;
    
(JavaTemps(), this->collect(name, javaRaw(this->selection)));
    

                        for (JavaVar<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), !candidate->isDestroyed() && javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->contains(javaRaw(candidate), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(pointX +this->originX *Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(candidate->gdObject))->scaleX))))))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(pointY +this->originY *Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(candidate->gdObject))->scaleY))))))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != requireHit;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted == requireHit;

                            }
                    

case 198 /* NoCursorOnVisibleObject */:  case 199 /* NoCursorOnObject */:  case 200 /* CursorOnAny */: {
    bool matchRequired = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "CursorOnAny"));;
    

    bool visibleOnly = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "NoCursorOnVisibleObject"));;
    
(JavaTemps(), this->collect(name, javaRaw(this->selection)));
    

                        for (JavaVar<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), visibleOnly && !candidate->isVisible()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !candidate->isDestroyed() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->overPointer(javaRaw(candidate), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != matchRequired;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted == matchRequired;
}
case 201 /* NoJoystickPressed */:  case 202 /* SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed */: {(JavaTemps(), this->collect(name, javaRaw(this->selection)));
    

    bool joystickPressed = false;;
    

                        for (JavaFin<GDGameLayer*> joystick : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->pressing(javaRaw(joystick))))
                        
                                    {
                                    joystickPressed= true;
    
break;

                    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (JavaObjects::equals("NoJoystickPressed", javaRaw(this->type))
                        ?
                                !joystickPressed
                                :

                            joystickPressed));
}
case 203 /* MouseButtonFromTextPressed */:  case 204 /* SourisBouton */:  case 205 /* MouseButtonPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->pointerDown(JavaTemps().keep(this->s(1))));
}
case 206 /* SwipeGesture::EnableSwipeDetection */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->swipe)); return javaHere(javaOrdered1)->enabled_= Boolean::parseBoolean(JavaTemps().keep(this->p(1))); }());
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->enabled_))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->active= false);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 207 /* SwipeGesture::SetLayer */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->swipe)); return javaHere(javaOrdered1)->layer= this->s(2); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 208 /* SwipeGesture::DrawSwipe */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->active))
                        
                                    {
                                    
                        for (JavaVar<GDGameLayer*> painter : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(painter->primitiveDrawing)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDInstructionState::Swipe*> swipe = (JavaTemps(), javaFresh(javaHere(this->state)->swipe));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(swipe->x -painter->getXP())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(swipe->y -painter->getYP())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(swipe->lastX -painter->getXP())); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(swipe->lastY -painter->getYP())); return javaHere(JavaTemps().keep((javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(painter->primitiveDrawing)))))->draw(false, std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); }());
    

                                    }
                                
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 209 /* SwipeGesture::IsSwipeInProgress */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->active);
}
case 210 /* SwipeGesture::HasSwipeJustEnded */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->frameIndex())); return javaOrdered1 == javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->endFrame; }()));
}
case 211 /* SwipeGesture::SwipeDirection_4way */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->direction(JavaTemps().keep(this->s(1))));
}
case 212 /* SwipeGesture::Distance */:  case 213 /* SwipeGesture::Duration */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->value(javaRaw(this->type), JavaTemps().keep(javaHere(this->state)->sceneTime()))), 1));
}
case 214 /* AnyKeyPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->anyKeyPressed());
}
case 215 /* NbObjet */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(this->countInstances(name, JavaTemps().keep(this->instanceFilters.javaLength() > 0))), 1));
}
case 216 /* KeyReleased */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->justReleased(JavaTemps().keep(this->s(1))));
}
case 217 /* MouseButtonReleased */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->pointerReleased(JavaTemps().keep(this->s(1))));
}
case 218 /* Physics2::GravityY */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->changeGravityY(this));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 219 /* Physics2::PrismaticJointLimitsEnabled */:  case 220 /* Physics2::PrismaticJointMotorEnabled */:  case 221 /* Physics2::RevoluteJointLimitsEnabled */:  case 222 /* Physics2::RevoluteJointMotorEnabled */:  case 223 /* Physics2::WheelJointMotorEnabled */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::substring(javaRaw(this->type), javaTemps([&] { return std::string("Physics2::").length(); })))); return javaHere(javaOrdered1)->jointValue(std::move(javaOrdered2), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); }() != 0));
}
case 224 /* Physics2::DistanceJointDampingRatio */:  case 225 /* Physics2::DistanceJointFrequency */:  case 226 /* Physics2::DistanceJointLength */:  case 227 /* Physics2::EnablePrismaticJointLimits */:  case 228 /* Physics2::EnablePrismaticJointMotor */:  case 229 /* Physics2::EnableRevoluteJointMotor */:  case 230 /* Physics2::EnableWheelJointMotor */:  case 231 /* Physics2::FrictionJointMaxForce */:  case 232 /* Physics2::FrictionJointMaxTorque */:  case 233 /* Physics2::GearJointRatio */:  case 234 /* Physics2::MotorJointAngularOffset */:  case 235 /* Physics2::MotorJointCorrectionFactor */:  case 236 /* Physics2::MotorJointMaxForce */:  case 237 /* Physics2::MotorJointMaxTorque */:  case 238 /* Physics2::MotorJointOffset */:  case 239 /* Physics2::MouseJointDampingRatio */:  case 240 /* Physics2::MouseJointFrequency */:  case 241 /* Physics2::MouseJointMaxForce */:  case 242 /* Physics2::PrismaticJointLimits */:  case 243 /* Physics2::PrismaticJointMaxMotorForce */:  case 244 /* Physics2::PrismaticJointMotorSpeed */:  case 245 /* Physics2::RevoluteJointLimits */:  case 246 /* Physics2::RevoluteJointMaxMotorTorque */:  case 247 /* Physics2::RopeJointMaxLength */:  case 248 /* Physics2::WeldJointDampingRatio */:  case 249 /* Physics2::WeldJointFrequency */:  case 250 /* Physics2::WheelJointDampingRatio */:  case 251 /* Physics2::WheelJointFrequency */:  case 252 /* Physics2::RevoluteJointMotorSpeed */:  case 253 /* Physics2::EnableRevoluteJointLimits */:  case 254 /* Physics2::WheelJointMaxMotorTorque */:  case 255 /* Physics2::WheelJointMotorSpeed */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->adjustJoint(javaRaw(this->type), this));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 256 /* Physics2::Gravity */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(javaOrdered1)->gravity(std::move(javaOrdered2), JavaTemps().keep(this->n(3))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 257 /* Physics2::TimeScale */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->timeScale(JavaTemps().keep(this->n(2))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 258 /* Physics2::JointReactionForce */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->reactionForce(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2)))))), 3));
}
case 259 /* Physics2::MouseJointTarget */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); return javaHere(javaOrdered1)->target(std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(this->n(4))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 260 /* Physics2::Remove joint */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->remove(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 261 /* HasAnyTouchOrMouseStarted */:  case 262 /* HasAnyTouchStarted */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->touchStarted);
}
case 263 /* KeyFromTextJustPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->justPressed(JavaTemps().keep(this->s(1))));
}
case 264 /* SetBooleanVariable */: {
                        if((JavaTemps(), JavaString::contains(name, ".")))
                        
                                    {
                                    
    JavaFin<Object*> booleanOwner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->owner(name)))));;
    

    bool current = (JavaTemps(), javaHere(this->variables)->has(javaRaw(booleanOwner), name) && JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->variables)->get(javaRaw(booleanOwner), name))));;
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(booleanOwner), name, JavaTemps().keep(this->flag(javaRaw(current)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->put(name, JavaTemps().keep(this->flag(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->getOrDefault(name, 0.0) != 0))
                        ?
                                1.0
                                :

                            0.0)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 265 /* BooleanVariable */: {
                        if((JavaTemps(), JavaString::contains(name, ".")))
                        
                                    {
                                    
    JavaFin<Object*> booleanOwner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->owner(name)))));;
    

    bool current = (JavaTemps(), javaHere(this->variables)->has(javaRaw(booleanOwner), name) && JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->variables)->get(javaRaw(booleanOwner), name))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (current == Boolean::parseBoolean(JavaTemps().keep(this->p(1)))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->getOrDefault(name, 0.0) != 0))); return javaOrdered1 == Boolean::parseBoolean(JavaTemps().keep(this->p(1))); }()));
}
case 266 /* VarGlobalTxt */: 

                            {
                            
    std::string variable = (JavaTemps(), this->structurePath(name));;
    

    std::string value = (JavaTemps(), javaHere(this->variables)->has(javaRaw(this->game), variable)
                        ?
                                JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->game), variable)))
                                :

                            javaHere(JavaTemps().keep(javaHere(this->game)->implicitStructureStrings))->getOrDefault(variable, ""));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(javaRaw(value), JavaTemps().keep(this->s(2))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), int32_t(0)); }());

                            }
                    

case 267 /* BuiltinCommonInstructions::CompareStrings */: {
                        if((JavaTemps(), JavaString::endsWith(name, ".ObjectName()") && javaHere(this->state)->hasPointerInput()))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(name, int32_t(0), javaTemps([&] { return JavaString::length(name) -std::string(".ObjectName()").length(); }))), javaRaw(this->selection)));
    

                        for (JavaVar<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), (javaHere(this->state)->pressing(javaRaw(candidate)) || javaHere(this->state)->clicked(javaRaw(candidate))) && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(JavaTemps().keep(javaHere(JavaTemps().keep(candidate->gdObject))->name), JavaTemps().keep(this->s(2))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), int32_t(0)); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->s(int32_t(0)))); return JavaString::compareTo(std::move(javaOrdered1_1), JavaTemps().keep(this->s(2))); }())); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), int32_t(0)); }());
}
case 268 /* TimerPaused */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->timerPaused(JavaTemps().keep(this->s(1))));
}
case 269 /* PauseTimer */: {(JavaTemps(), javaHere(this->state)->pauseTimer(JavaTemps().keep(this->s(1)), true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 270 /* UnPauseTimer */: {(JavaTemps(), javaHere(this->state)->pauseTimer(JavaTemps().keep(this->s(1)), false));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 271 /* RepeatEveryXSeconds::Repeat */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(this->state)->repeatEvery(std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());
}
case 272 /* Timer */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->timerSeconds(JavaTemps().keep(this->s(2))))); return javaOrdered1 >= this->n(1); }()));
}
case 273 /* KeyFromTextReleased */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->justReleased(JavaTemps().keep(this->s(1))));
}
case 274 /* CompareTimer */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(this->state)->timerSeconds(JavaTemps().keep(this->s(1)))), 2));
}
case 275 /* Inventories::HasItem */: {
    std::string item = (JavaTemps(), this->s(2));;
    

    std::string itemCount = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("Inventories.") +JavaString::valueOf(JavaTemps().keep(this->s(1))))) +JavaString::valueOf("."))) +JavaString::valueOf(javaRaw(item)))) +JavaString::valueOf(".Count"));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != (!JavaString::isEmpty(javaRaw(item)) && javaHere(this->variables)->has(javaRaw(this->scene), itemCount) && JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(javaRaw(this->scene), itemCount)))) > 0));
}
case 276 /* Inventories::AddItem */:  case 277 /* Inventories::RemoveItem */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->behaviorExpressions)->get(javaRaw(this->type))))->processExtensionParams(JavaTemps().keep((JavaArray<Object*>
                                                {
                                                    JavaTemps().keep(JavaBoxes::toObject("")),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->s(1)))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->s(2))))
                                                })), JavaTemps().keep((JavaArray<int32_t>(3))), JavaTemps().keep((JavaArray<int64_t>(3))), JavaTemps().keep((JavaArray<float>(3)))));;
}
case 278 /* Sticker::IsStuck */:  case 279 /* Sticker::Sticker::IsStuck */: 

                            {
                            
    int32_t first = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Sticker::IsStuck")
                        ?
                                1
                                :

                            0);;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(javaRaw(first)))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<ArrayList<GDGameLayer*>*> parents = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(first +2)), javaRaw(parents)));
    

                        if(this->resultNode >= 0)
                        
                                    {
                                    
    JavaFin<GDInstanceSelection*> matches = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    
(JavaTemps(), javaHere(matches)->reset());
    

    bool found = false;;
    

                        for (JavaFin<GDGameLayer*> child : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(matches)->consider(javaRaw(child)));
    

    bool attached = false;;
    

                        for (JavaFin<GDGameLayer*> parent : javaRange([&] { return javaIterable(javaRaw(parents)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->attached(javaRaw(child), javaRaw(parent))))
                        
                                    {
                                    attached= true;
    
break;

                    

                                    }
                                
}


                        if(attached != this->inverted)
                        
                                    {
                                    (JavaTemps(), javaHere(matches)->include(javaRaw(child)));
    
found= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return found;

                                    }
                                

                        for (JavaFin<GDGameLayer*> child : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        for (JavaFin<GDGameLayer*> parent : javaRange([&] { return javaIterable(javaRaw(parents)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->attached(javaRaw(child), javaRaw(parent))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                            }
                    

case 280 /* Distance */: {
                        if(this->distanceTargets)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->selectDistanceTargets());;

                                    }
                                

                        if(this->resultNode >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objects(name, index, picked));;

                                    }
                                
(JavaTemps(), this->collect(name, javaRaw(this->selection)));
    

    JavaFin<ArrayList<GDGameLayer*>*> destinationsForDistance = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(destinationsForDistance)));
    

    double distanceLimit = (JavaTemps(), this->n(2));;
    

                        for (JavaFin<GDGameLayer*> from : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(from)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        for (JavaFin<GDGameLayer*> to : javaRange([&] { return javaIterable(javaRaw(destinationsForDistance)); }))
                            {

                        if((JavaTemps(), from == to || javaHere(to)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(to)->gdObject))->CenterX())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(from)->gdObject))->CenterX(); }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(to)->gdObject))->CenterY())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(from)->gdObject))->CenterY(); }());;
    

                        if((JavaTemps(), this->inverted != (Math::sqrt(dx *dx +dy *dy) < distanceLimit)))
                        
                                    {
                                    (JavaTemps(), this->pick(picked, javaRaw(from)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}
case 281 /* LinkTools::LinkPathFinding::MoveTo */:  case 282 /* LinkTools::LinkPathFinding::ForgetPath */:  case 283 /* LinkTools::LinkPathFinding::HasReachedNode */:  case 284 /* LinkTools::LinkPathFinding::HasReachedDestination */:  case 285 /* LinkTools::LinkPathFinding::IsMoving */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != GDLinkedGrid::pathAction(this, JavaTemps().keep(JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)))));
}
case 286 /* LinkTools::CanReach */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->canReach(picked));;
}
case 287 /* LinkTools::CanReachWithMaxWeight */:  case 288 /* LinkTools::CanReachWithMaxLength */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != GDLinkedGrid::reach(this, javaRaw(this->resultNode), JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "LinkTools::CanReachWithMaxWeight"))));
}
case 289 /* Isometry::SnapObjectToIsometricVirtualGrid */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDLinkedGrid::snap(this));;
}
case 290 /* LinkTools::LinkIsometricRectangularNeighbors */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDLinkedGrid::linkIsometric(this));;
}
case 291 /* MinesweeperFunctions::CalculateGridNeighbors */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->calculateGridNeighbors());;
}
case 292 /* LinkTools::LinkHexagonalNeighbors */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->linkHexagonalNeighbors(picked));;
}
case 293 /* LinkedObjects::PickObjectsLinkedTo */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<ArrayList<GDGameLayer*>*> sources = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(sources)));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(sources)) && picked.javaLength() > 0))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> source = (JavaTemps(), javaFresh(this->sourceLayer(javaRaw(sources))));;
    
(JavaTemps(), sources->clear());
    
(JavaTemps(), sources->add(javaRaw(source)));
    

                                    }
                                

    JavaFin<GDInstanceSelection*> linked = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    
(JavaTemps(), linked->reset());
    

    bool foundLink = false;;
    

                        for (JavaVar<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), linked->consider(javaRaw(candidate)));
    

                        for (JavaVar<GDGameLayer*> source : javaRange([&] { return javaIterable(javaRaw(sources)); }))
                            {

                        if((JavaTemps(), javaHere(JavaTemps().keep(candidate->linkedGDGameLayerList))->contains(javaRaw(source)) || javaHere(JavaTemps().keep(javaHere(source)->linkedGDGameLayerList))->contains(javaRaw(candidate))))
                        
                                    {
                                    (JavaTemps(), linked->include(javaRaw(candidate)));
    

                        if(!foundLink)
                        
                                    {
                                    (JavaTemps(), this->pick(picked, javaRaw(candidate)));
    

                                    }
                                
foundLink= true;
    
break;

                    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != foundLink;
}
case 294 /* LinkedObjects::RemoveLinkBetween */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<ArrayList<GDGameLayer*>*> linkedPartners = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(linkedPartners)));
    

                        for (JavaVar<GDGameLayer*> source : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        for (JavaFin<GDGameLayer*> partner : javaRange([&] { return javaIterable(javaRaw(linkedPartners)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->linkedGDGameLayerList))->remove(javaRaw(partner)));
    
(JavaTemps(), javaHere(JavaTemps().keep(partner->linkedGDGameLayerList))->remove(javaRaw(source)));
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 295 /* LinkedObjects::RemoveAllLinksOf */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaVar<GDGameLayer*> selectedOwner : javaRange([&] { return javaIterable(picked); }))
                            {

                        if((JavaTemps(), selectedOwner != 
                                    nullptr
                                 && javaHere(this->selection)->contains(javaRaw(selectedOwner))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->clear());
    
(JavaTemps(), javaHere(this->selection)->add(javaRaw(selectedOwner)));
    
break;

                    

                                    }
                                
}


                        for (JavaFin<GDGameLayer*> linkedOwner : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), GDInstruction::unlinkAll(javaRaw(linkedOwner)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 296 /* RectangleMovement::MoveToNearestCorner */:  case 297 /* RectangleMovement::MoveAlongBorderOfObject */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->followRectangleBorder(picked));;
}
case 298 /* LinkedObjects::LinkObjects */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), this->createdOrbitTarget && javaHere(this->selection)->size() > 1))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->selection)->subList(int32_t(0), JavaTemps().keep(javaHere(this->selection)->size() -1))))->clear());
    

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> partners = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(partners)));
    

                        if((JavaTemps(), this->instanceFilters.javaLength() > 0 && picked.javaLength() == 1))
                        
                                    {
                                    (JavaTemps(), GDInstruction::restrictLinkSource(javaRaw(this->selection), JavaTemps().keep(picked[0])));
    
(JavaTemps(), GDInstruction::restrictLinkSource(javaRaw(partners), JavaTemps().keep(picked[0])));
    

                                    }
                                

                        if((JavaTemps(), this->nearestNode >= 0 && javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->containsKey(javaRaw(this->nearestNode))))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> nearest = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->get(javaRaw(this->nearestNode))));;
    

                        if((JavaTemps(), javaHere(this->selection)->contains(javaRaw(nearest))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->clear());
    
(JavaTemps(), javaHere(this->selection)->add(javaRaw(nearest)));
    

                                    }
                                

                        if((JavaTemps(), partners->contains(javaRaw(nearest))))
                        
                                    {
                                    (JavaTemps(), partners->clear());
    
(JavaTemps(), partners->add(javaRaw(nearest)));
    

                                    }
                                

                                    }
                                

                        for (JavaVar<GDGameLayer*> first : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        for (JavaFin<GDGameLayer*> second : javaRange([&] { return javaIterable(javaRaw(partners)); }))
                            {
(JavaTemps(), GDInstruction::link(javaRaw(first), javaRaw(second)));
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 299 /* CharacterMovement::ChooseAnimationDirection */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objects(JavaTemps().keep(this->p(1)), index, picked));;
}
case 300 /* PickRandomInstance */:  case 301 /* AjoutHasard */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objects(JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(1)))
                        ?
                                name
                                :

                            this->p(1)), index, picked));;
}
case 302 /* ObjectStack::Contains */:  case 303 /* ObjectStack::ContainsAt */:  case 304 /* ObjectStack::HasOnTop */:  case 305 /* ObjectStack::ContainsBetween */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objects(JavaTemps().keep(this->p(3)), index, picked));;
}
case 306 /* SnapToGrid::SnapObjectToVirtualGrid */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objects(JavaTemps().keep(this->p(1)), index, picked));;
}
case 307 /* AjoutObjConcern */:  case 308 /* PickAllInstances */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(1)))
                        ?
                                name
                                :

                            this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return !this->inverted;
}
case 309 /* Raycaster3D::RaycastFromCameraCenter */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->castViewRay(picked));
}
case 310 /* SceneInstancesCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(this->countInstances(JavaTemps().keep(this->p(1)), false)), 2));
}
case 311 /* BuiltinCommonInstructions::CompareNumbers */:  case 312 /* Egal */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(this->n(int32_t(0))), 1));
}
case 313 /* RenderToSprite::RenderObject */: 

                            {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> sprites = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(sprites)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(sprites))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(this->createdOrbitTarget
                        ?
                                sprites->get(JavaTemps().keep(sprites->size() -1))
                                :

                            this->sourceLayer(javaRaw(sprites))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->renderStroke(JavaTemps().keep(this->sourceLayer(javaRaw(this->selection))), javaRaw(target)));;

                            }
                    

case 314 /* AllBinaryProject::Show */: 

                            {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    JavaFin<GDGameLayer*> canvas = (JavaTemps(), javaFresh(this->pickedViewLayer()));;
    

                        if((JavaTemps(), canvas->renderView == GDRenderView::EMPTY))
                        
                                    {
                                    (JavaTemps(), canvas->renderView= javaFresh(JavaNew<GDRenderView>().get()));
    

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); return javaHere(JavaTemps().keep(canvas->renderView))->showProject(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 315 /* RenderToSprite::RenderScene */: 

                            {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(this->pickedViewLayer()));;
    

                        if((JavaTemps(), javaHere(target)->renderView == GDRenderView::EMPTY))
                        
                                    {
                                    (JavaTemps(), javaHere(target)->renderView= javaFresh(JavaNew<GDRenderView>().get()));
    

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->layerManager)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(""))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraTop(""))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(this->util)->SceneWindowWidth())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaHere(this->util)->SceneWindowHeight())); return javaHere(JavaTemps().keep(javaHere(target)->renderView))->capture(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->p(2))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 316 /* FixCamera */: 

                            {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    JavaFin<GDObject*> focus = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->pickedViewLayer()))->gdObject));;
    

    std::string camera = (JavaTemps(), this->s(6));;
    

    int32_t width = (JavaTemps(), javaHere(this->util)->SceneWindowWidth());;
    

    int32_t height = (JavaTemps(), javaHere(this->util)->SceneWindowHeight());;
    

    int32_t left = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); return Math::max(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))) -width)); return Math::min(std::move(javaOrdered1_1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(focus->X())); return javaOrdered2_1 +(focus->width -width) /2; }())); }())); }());;
    

    int32_t top = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); return Math::max(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(5))) -height)); return Math::min(std::move(javaOrdered1_1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(focus->Y())); return javaOrdered2_1 +(focus->height -height) /2; }())); }())); }());;
    
(JavaTemps(), javaHere(this->state)->centerWorldView(camera, left, top));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                            }
                    

case 317 /* CentreCamera */:  case 318 /* CenterCameraOnObject */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    
    JavaFin<GDObject*> focus = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->selection)->get(int32_t(0))))->gdObject));;
    

    std::string camera = (JavaTemps(), this->s(3));;
    

    int32_t left = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(focus->X())); return javaOrdered1_1 +focus->width /2; }())); return javaOrdered1 -javaHere(this->util)->SceneWindowWidth() /2; }());;
    

    int32_t top = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(focus->Y())); return javaOrdered1_1 +focus->height /2; }())); return javaOrdered1 -javaHere(this->util)->SceneWindowHeight() /2; }());;
    

                        if(this->roomView)
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->centerWorldView(camera, left, top));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    bool physicsTarget = (JavaTemps(), javaHere(this->state)->hasPhysics() && javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->hasAnchor(JavaTemps().keep(javaHere(this->selection)->get(int32_t(0))), "Center"));;
    

                        if((JavaTemps(), physicsTarget && (JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(2))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(this->p(2))))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->followCamera(camera, JavaTemps().keep(javaHere(this->selection)->get(int32_t(0)))));
    

                                    }
                                

                        if((JavaTemps(), javaHere(this->state)->usesGroupCamera(camera) || javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->hasBodies() || javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->usesGrid(JavaTemps().keep(javaHere(this->selection)->get(int32_t(0)))) || javaHere(this->state)->hasPhysics()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->centerWorldView(camera, left, top));
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(camera) +left)); return this->setCameraOrigin(camera, std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->cameraTop(camera) +top)); }());
    

                        }
                            

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 319 /* SceneJustResumed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != javaHere(this->state)->resumed);
}
case 320 /* WithThreeJS::Rotate3DCameraLikeHead */: {
    int32_t sign = (JavaTemps(), JavaObjects::equals("-", JavaTemps().keep(this->p(1)))
                        ?
                                 -1
                                :

                            1);;
    

                        if((JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(1)))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->cameraPitch= 0);
    
(JavaTemps(), javaHere(this->state)->cameraYaw= 0);
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(this->p(2)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto javaBefore = javaHere(javaOrdered1)->cameraPitch; auto&& javaValue = javaOrdered(JavaTemps().keep(javaAdded(JavaTemps().keep(sign *this->n(2))))); (JavaTemps(), javaHere(javaOrdered1)->cameraPitch = javaBefore); return javaHere(javaOrdered1)->cameraPitch += javaValue; }());
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(this->p(3)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto javaBefore = javaHere(javaOrdered1)->cameraYaw; auto&& javaValue = javaOrdered(JavaTemps().keep(javaAdded(JavaTemps().keep(sign *this->n(3))))); (JavaTemps(), javaHere(javaOrdered1)->cameraYaw = javaBefore); return javaHere(javaOrdered1)->cameraYaw += javaValue; }());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 321 /* ChangeTimeScale */: {
    double scale = (JavaTemps(), this->n(1));;
    

                        if((JavaTemps(), scale >= 0 && Double.isFinite(scale)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->timeScale= scale);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 322 /* ChangeLayerTimeScale */: {
    double layerScale = (JavaTemps(), this->n(2));;
    

                        if((JavaTemps(), layerScale >= 0 && Double.isFinite(layerScale)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->layerTimeScale))->put(JavaTemps().keep(this->s(1)), layerScale));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 323 /* TimeScale */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(this->state)->timeScale), 1));
}
case 324 /* CameraCenterX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(JavaTemps().keep(this->s(3))))); return javaOrdered1 +javaHere(this->util)->SceneWindowWidth() /2.0; }()), 1));
}
case 325 /* CameraCenterY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraTop(JavaTemps().keep(this->s(3))))); return javaOrdered1 +javaHere(this->util)->SceneWindowHeight() /2.0; }()), 1));
}
case 326 /* LayerTimeScale */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->layerTimeScale))->getOrDefault(JavaTemps().keep(this->s(1)), 1.0)), 2));
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objects(name, index, picked));;
}

        }       
        
    
}


    auto GDInstruction::withNumberFilter(std::string name, std::string operator_, std::string value, bool inverted) -> GDInstruction*{
(JavaTemps(), javaHere(this->numberFilters)->add(JavaTemps().keep((JavaArray<std::string>
                                                {
                                                    name,operator_,javaRaw(value),JavaTemps().keep(Boolean::toString(inverted))
                                                }))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::matchesNumbers(GDObject* anyType) -> bool{

                        for (JavaArray<std::string> filter : javaRange([&] { return javaIterable(javaRaw(this->numberFilters)); }))
                            {

    double value = (JavaTemps(), this->numericVariable(javaRaw(anyType), JavaTemps().keep(filter[0])));;
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Boolean::parseBoolean(JavaTemps().keep(filter[3])))); return javaOrdered1 == [&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(filter[1])); return GDInstructionOperands::compare(javaRaw(value), std::move(javaOrdered1_1), JavaTemps().keep(this->number(JavaTemps().keep(filter[2])))); }(); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::withStringFilter(std::string name, std::string operator_, std::string text, bool inverted) -> GDInstruction*{
(JavaTemps(), javaHere(this->stringFilters)->add(JavaTemps().keep((JavaArray<std::string>
                                                {
                                                    name,operator_,text,JavaTemps().keep(Boolean::toString(inverted))
                                                }))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCaptionFilter(std::string operator_, std::string text, bool inverted) -> GDInstruction*{
(JavaTemps(), javaHere(this->captionFilters)->add(JavaTemps().keep((JavaArray<std::string>
                                                {
                                                    operator_,text,JavaTemps().keep(Boolean::toString(inverted))
                                                }))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::matchesCaptions(GDGameLayer* layer) -> bool{

                        for (JavaArray<std::string> filter : javaRange([&] { return javaIterable(javaRaw(this->captionFilters)); }))
                            {

    int32_t comparison = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->Text())); return JavaString::compareTo(std::move(javaOrdered1), JavaTemps().keep(this->text(JavaTemps().keep(filter[1])))); }());;
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Boolean::parseBoolean(JavaTemps().keep(filter[2])))); return javaOrdered1 == GDInstructionOperands::compare(comparison, JavaTemps().keep(filter[0]), int32_t(0)); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::matchesStrings(GDObject* anyType) -> bool{

                        for (JavaArray<std::string> filter : javaRange([&] { return javaIterable(javaRaw(this->stringFilters)); }))
                            {

    std::string stored = (JavaTemps(), javaHere(this->variables)->has(javaRaw(anyType), JavaTemps().keep(filter[0]))
                        ?
                                JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(anyType), JavaTemps().keep(filter[0]))))
                                :

                            "");;
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Boolean::parseBoolean(JavaTemps().keep(filter[3])))); return javaOrdered1 == [&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(stored, JavaTemps().keep(this->text(JavaTemps().keep(filter[2])))))); return GDInstructionOperands::compare(std::move(javaOrdered1_1), JavaTemps().keep(filter[1]), int32_t(0)); }(); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

decltype(GDInstruction::NO_DEFAULTS) GDInstruction::NO_DEFAULTS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<std::string>(0));

    auto GDInstruction::withAccumulatedForce() -> GDInstruction*{
this->accumulatedForce= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withBehaviorAction(GDNode* node, JavaArray<std::string> defaults) -> GDInstruction*{
this->behaviorAction= true;
    
(JavaTemps(), javaHere(this->behaviorExpressions)->put(javaRaw(this->type), javaRaw(node)));
    
this->behaviorDefaults= defaults;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}

decltype(GDInstruction::NO_HEALTH_DEFAULTS) GDInstruction::NO_HEALTH_DEFAULTS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<JavaArray<std::string>>(0, JavaTemps().keep(JavaArray<std::string>(0))));

    auto GDInstruction::withHealthDefaults(std::string initial, std::string maximum) -> GDInstruction*{
this->healthDefaults= 
                                                {
                                                    {"Health","Number",javaRaw(initial)},{"CurrentHealth","Number",javaRaw(initial)},{"MaxHealth","Number",maximum}
                                                };
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withSwipe(double seconds, double distance) -> GDInstruction*{
this->swipeSeconds= seconds;
    
this->swipeDistance= distance;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withBehaviorExpression(std::string function, GDNode* node) -> GDInstruction*{
(JavaTemps(), javaHere(this->behaviorExpressions)->put(function, javaRaw(node)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::behaviorValue(GDGameLayer* layer, std::string function, std::string argument) -> double{

    std::string name = (JavaTemps(), JavaString::replace(function, "::this.gdUtil.", "::"));;
    

                        if((JavaTemps(), JavaString::endsWith(name, "::JoystickAngle")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->joystick(javaRaw(layer), true));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(name, "::JoystickForce")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->joystick(javaRaw(layer), false));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(name, ".ObjectStack::Height")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->stack(javaRaw(layer))))->size());;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(name, ".ObjectStack::HeightOf")))
                        
                                    {
                                    
    JavaFin<ArrayList<GDGameLayer*>*> elements = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(JavaString::trim(javaRaw(argument))), javaRaw(elements)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(elements))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> stack = (JavaTemps(), javaFresh(javaHere(this->state)->stack(javaRaw(layer))));;
    

                        if((JavaTemps(), this->selected < javaHere(this->selection)->size() && elements->contains(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(stack->indexOf(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected)))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(stack->indexOf(JavaTemps().keep(this->sourceLayer(javaRaw(elements)))));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(name, ".ObjectSpawner::SpawnerCapacity")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->spawner(javaRaw(layer))))->capacity_);

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(name, ".ObjectSpawner::SpawnPeriod")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->spawner(javaRaw(layer))))->period_);

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(name, "::AimingAngle") || JavaString::contains(name, ".PlayingCard::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::behaviorValue(javaRaw(layer), function, javaRaw(argument)));;

                                    }
                                

    JavaFin<GDNode*> expression = (JavaTemps(), javaFresh(javaHere(this->behaviorExpressions)->get(name)));;
    

                        if(expression == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::behaviorValue(javaRaw(layer), function, javaRaw(argument)));;

                                    }
                                

    std::string behavior = (JavaTemps(), JavaString::substring(name, JavaTemps().keep(JavaString::indexOf(name, '.') +1), JavaTemps().keep(JavaString::indexOf(name, "::"))));;
    

    JavaArray<Object*> arguments = (JavaTemps(), JavaString::isEmpty(javaRaw(argument))
                        ?
                                JavaArray<Object*>{JavaTemps().keep(JavaBoxes::toObject("")),JavaTemps().keep(JavaBoxes::toObject(javaRaw(layer))),JavaTemps().keep(JavaBoxes::toObject(behavior))}
                                :

                            JavaArray<Object*>{JavaTemps().keep(JavaBoxes::toObject("")),JavaTemps().keep(JavaBoxes::toObject(javaRaw(layer))),JavaTemps().keep(JavaBoxes::toObject(behavior)),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->number(javaRaw(argument)))))});;
    
(JavaTemps(), javaHere(expression)->processExtensionParams(arguments, JavaTemps().keep((JavaArray<int32_t>(JavaTemps().keep(arguments.javaLength())))), JavaTemps().keep((JavaArray<int64_t>(JavaTemps().keep(arguments.javaLength())))), JavaTemps().keep((JavaArray<float>(JavaTemps().keep(arguments.javaLength()))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<double>(JavaTemps().keep((javaHere(expression)->getReturnValue()))));;
}


    auto GDInstruction::withButtonFilter(std::string type, bool inverted) -> GDInstruction*{
this->buttonFilter= type;
    
this->buttonInverted= inverted;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::buttonMatches(GDGameLayer* layer, std::string type) -> bool{

                        if((JavaTemps(), !javaHere(this->state)->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::IsClicked")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->clicked(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::IsPressed")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->pressing(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::IsPressedOutside")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->pressedOutside(javaRaw(layer)));;

                                    }
                                

    bool over = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->hovered(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());;
    

                        if((JavaTemps(), JavaString::endsWith(type, "::IsHovered")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(over && !javaHere(this->state)->pressing(javaRaw(layer)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!over && !javaHere(this->state)->pressing(javaRaw(layer)) && !javaHere(this->state)->pressedOutside(javaRaw(layer)));
}


    auto GDInstruction::withPointerSelection(std::string name) -> GDInstruction*{
this->pointerSelection= name;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCollisionOrigin(double x, double y) -> GDInstruction*{
this->originX= x;
    
this->originY= y;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withPointerSource() -> GDInstruction*{
this->pointerSource= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withPointerFilter() -> GDInstruction*{
this->pointerFilter= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCreatedMarchingField(int32_t width, int32_t height) -> GDInstruction*{
this->fieldCellWidth= width;
    
this->fieldCellHeight= height;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->withNewestInstance());;
}


    auto GDInstruction::withNewestStackMember() -> GDInstruction*{
this->newestStackMember= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCreatedOrbitTarget() -> GDInstruction*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->withNewestInstance());;
}


    auto GDInstruction::withNewestInstance() -> GDInstruction*{
this->createdOrbitTarget= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withPlatformCollisionSelection() -> GDInstruction*{
this->platformCollisionSelection= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withIteratedCollisionTarget() -> GDInstruction*{
this->iteratedCollisionTarget= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withCollisionSlot(int32_t slot) -> GDInstruction*{
this->collisionSlot= slot;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::tileOverlap(GDGameLayer* map, double left, double top, double right, double bottom) -> bool{

    JavaArray<int32_t> surfaces = (JavaTemps(), javaHere(map)->tileSurfaces);;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < surfaces.javaLength()); i += 4)
        {

                        if((JavaTemps(), right > javaHere(map)->getXP() +surfaces[i] && bottom > javaHere(map)->getYP() +surfaces[i +1] && left < javaHere(map)->getXP() +surfaces[i +2] && top < javaHere(map)->getYP() +surfaces[i +3]))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::intersectsTiles(GDGameLayer* map, GDGameLayer* other) -> bool{

    JavaArray<int32_t> surfaces = (JavaTemps(), javaHere(other)->tileSurfaces);;
    

                        if(surfaces == GDGameLayer::NO_TILE_SURFACES)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(other)->gdObject), "BoundingBoxLeft"))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(other)->gdObject), "BoundingBoxTop"))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(other)->gdObject), "BoundingBoxRight"))); return GDInstruction::tileOverlap(javaRaw(map), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(other)->gdObject), "BoundingBoxBottom"))); }());;

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < surfaces.javaLength()); i += 4)
        {

                        if((JavaTemps(), GDInstruction::tileOverlap(javaRaw(map), JavaTemps().keep(javaHere(other)->getXP() +surfaces[i]), JavaTemps().keep(javaHere(other)->getYP() +surfaces[i +1]), JavaTemps().keep(javaHere(other)->getXP() +surfaces[i +2]), JavaTemps().keep(javaHere(other)->getYP() +surfaces[i +3]))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

decltype(GDInstruction::NO_CONTACT) GDInstruction::NO_CONTACT __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<double>(0));

    auto GDInstruction::orbitContact(GDObject* surface, GDObject* moving, JavaArray<double> contact) -> bool{

    double angle = (JavaTemps(), Math::toRadians(JavaTemps().keep(javaHere(surface)->Angle())));;
    

    double cos = (JavaTemps(), Math::cos(angle));;
    

    double sin = (JavaTemps(), Math::sin(angle));;
    

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(moving)->CenterX())); return javaOrdered1 -javaHere(surface)->CenterX(); }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(moving)->CenterY())); return javaOrdered1 -javaHere(surface)->CenterY(); }());;
    

    double c = (JavaTemps(), Math::abs(cos));;
    

    double s = (JavaTemps(), Math::abs(sin));;
    

                        if((JavaTemps(), 2 *Math::abs(dx) > javaHere(moving)->width +c *javaHere(surface)->width +s *javaHere(surface)->height || 2 *Math::abs(dy) > javaHere(moving)->height +s *javaHere(surface)->width +c *javaHere(surface)->height))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double u = dx *cos +dy *sin;;
    

    double v = dy *cos -dx *sin;;
    

    double along = (JavaTemps(), (javaHere(surface)->width +c *javaHere(moving)->width +s *javaHere(moving)->height) *0.5 -Math::abs(u));;
    

    double across = (JavaTemps(), (javaHere(surface)->height +s *javaHere(moving)->width +c *javaHere(moving)->height) *0.5 -Math::abs(v));;
    

                        if(along < 0 || across < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), contact.javaLength() == 3))
                        
                                    {
                                    
    double sign = (JavaTemps(), Math::copySign(1.0, along < across
                        ?
                                u
                                :

                            v));;
    
(JavaTemps(), contact[0]= sign *(along < across
                        ?
                                cos
                                :

                             -sin));
    
(JavaTemps(), contact[1]= sign *(along < across
                        ?
                                sin
                                :

                            cos));
    
(JavaTemps(), contact[2]= javaFresh(Math::min(along, across) +1));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::fieldContact(GDMarchingField* field, GDGameLayer* body, JavaArray<double> displacement) -> bool{

    double left = (JavaTemps(), GDInstructionOperands::edgeCoordinate(body, "BoundingBoxLeft"));;
    

    double right = (JavaTemps(), GDInstructionOperands::edgeCoordinate(body, "BoundingBoxRight"));;
    

    double top = (JavaTemps(), GDInstructionOperands::edgeCoordinate(body, "BoundingBoxTop"));;
    

    double bottom = (JavaTemps(), GDInstructionOperands::edgeCoordinate(body, "BoundingBoxBottom"));;
    

    double west = 0;;
    

    double east = 0;;
    

    double north = 0;;
    

    double south = 0;;
    

    JavaArray<int32_t> bounds = (JavaTemps(), javaHere(field)->hitboxes());;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < bounds.javaLength()); i += 4)
        {

    int32_t x = (JavaTemps(), bounds[i]);;
    

    int32_t y = (JavaTemps(), bounds[i +1]);;
    

    int32_t endX = (JavaTemps(), x +bounds[i +2]);;
    

    int32_t endY = (JavaTemps(), y +bounds[i +3]);;
    

                        if(right <= x || left >= endX || top >= endY || bottom <= y)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), displacement.javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
(JavaTemps(), west= Math::max(west, right -x));
    
(JavaTemps(), east= Math::max(east, endX -left));
    
(JavaTemps(), north= Math::max(north, bottom -y));
    
(JavaTemps(), south= Math::max(south, endY -top));
    
}


                        if(west == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double dx = (JavaTemps(), west < east
                        ?
                                 -Math::ceil(west)
                                :

                            Math::ceil(east));;
    

    double dy = (JavaTemps(), north < south
                        ?
                                 -Math::ceil(north)
                                :

                            Math::ceil(south));;
    
(JavaTemps(), displacement[0]= javaFresh(Math::abs(dx) < Math::abs(dy)
                        ?
                                dx
                                :

                            0));
    
(JavaTemps(), displacement[1]= javaFresh(Math::abs(dx) < Math::abs(dy)
                        ?
                                0
                                :

                            dy));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::intersects(GDGameLayer* first, GDGameLayer* second) -> bool{

                        if((JavaTemps(), first == second || javaHere(first)->isDestroyed() || javaHere(second)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), javaHere(first)->field != GDMarchingField::EMPTY))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstruction::fieldContact(JavaTemps().keep(javaHere(first)->field), javaRaw(second), javaRaw(GDInstruction::NO_CONTACT)));;

                                    }
                                

                        if((JavaTemps(), javaHere(second)->field != GDMarchingField::EMPTY))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstruction::fieldContact(JavaTemps().keep(javaHere(second)->field), javaRaw(first), javaRaw(GDInstruction::NO_CONTACT)));;

                                    }
                                

                        if((JavaTemps(), javaHere(first)->hasPathBox() && javaHere(second)->hasPathBox()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(first)->pathContact(javaRaw(second)));;

                                    }
                                

    JavaFin<GDObject*> a = (JavaTemps(), javaFresh(javaHere(first)->gdObject));;
    

    JavaFin<GDObject*> b = (JavaTemps(), javaFresh(javaHere(second)->gdObject));;
    

                        if((JavaTemps(), b->orbitSurface && a->Angle() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstruction::orbitContact(javaRaw(b), javaRaw(a), javaRaw(GDInstruction::NO_CONTACT)));;

                                    }
                                

                        if((JavaTemps(), a->orbitSurface && b->Angle() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstruction::orbitContact(javaRaw(a), javaRaw(b), javaRaw(GDInstruction::NO_CONTACT)));;

                                    }
                                

                        if((JavaTemps(), a->Angle() == 0 && b->Angle() == 0 && a->width > 0 && a->height > 0 && b->width > 0 && b->height > 0))
                        
                                    {
                                    
                        if((JavaTemps(), a->collisionParts().javaLength() > 0 && b->collisionParts().javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(a->intersectsCenteredParts(javaRaw(b)));;

                                    }
                                

                        if((JavaTemps(), b->collisionParts().javaLength() > 0 && a->collisionParts().javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(b->intersectsCenteredParts(javaRaw(a)));;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), a->width > 0 && b->width > 0 && a->height > 0 && b->height > 0 && ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(javaRaw(a), "BoundingBoxRight"))); return javaOrdered1 < GDInstructionOperands::property(javaRaw(b), "BoundingBoxLeft"); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(javaRaw(b), "BoundingBoxRight"))); return javaOrdered1 < GDInstructionOperands::property(javaRaw(a), "BoundingBoxLeft"); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(javaRaw(a), "BoundingBoxBottom"))); return javaOrdered1 < GDInstructionOperands::property(javaRaw(b), "BoundingBoxTop"); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(javaRaw(b), "BoundingBoxBottom"))); return javaOrdered1 < GDInstructionOperands::property(javaRaw(a), "BoundingBoxTop"); }())))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), javaHere(first)->tileSurfaces != GDGameLayer::NO_TILE_SURFACES))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstruction::intersectsTiles(javaRaw(first), javaRaw(second)));;

                                    }
                                

                        if((JavaTemps(), javaHere(second)->tileSurfaces != GDGameLayer::NO_TILE_SURFACES))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstruction::intersectsTiles(javaRaw(second), javaRaw(first)));;

                                    }
                                

                        if((JavaTemps(), b->width == 0 && b->height == 0 && a->width > 0 && a->height > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(second)->getCollidableInferface()))->isCollision(javaRaw(second), javaRaw(first)));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(first)->getCollidableInferface()))->isCollision(javaRaw(first), javaRaw(second)));;
}


    auto GDInstruction::restrictLinkSource(ArrayList<GDGameLayer*>* layers, GDGameLayer* source) -> void{

                        if((JavaTemps(), javaHere(layers)->contains(javaRaw(source))))
                        
                                    {
                                    (JavaTemps(), javaHere(layers)->clear());
    
(JavaTemps(), javaHere(layers)->add(javaRaw(source)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::followRectangleBorder(JavaArray<GDGameLayer*> picked) -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), picked.javaLength() == 1))
                        
                                    {
                                    (JavaTemps(), GDInstruction::restrictLinkSource(javaRaw(this->selection), JavaTemps().keep(picked[0])));
    

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> centers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(3)), javaRaw(centers)));
    

    bool chooseCorner = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "RectangleMovement::MoveToNearestCorner"));;
    

                        for (JavaFin<GDGameLayer*> moving : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(moving)->isDestroyed() || javaHere(moving)->rectanglePath == GDRectanglePath::EMPTY))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t selectedCenter =  -1;;
    

    double distance = Double.POSITIVE_INFINITY;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < centers->size()); i++)
        {

    JavaFin<GDGameLayer*> center = (JavaTemps(), javaFresh(centers->get(i)));;
    

                        if((JavaTemps(), moving == center || javaHere(center)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(moving)->linkedGDGameLayerList))->contains(javaRaw(center))))
                        
                                    {
                                    selectedCenter= i;
    
break;

                    

                                    }
                                

    double nextDistance = (JavaTemps(), GDInstructionOperands::distanceToClosestEdge(javaRaw(center), javaRaw(moving)));;
    

                        if(nextDistance < distance)
                        
                                    {
                                    distance= nextDistance;
    
selectedCenter= i;
    

                                    }
                                
}


                        if(selectedCenter < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDGameLayer*> center = (JavaTemps(), javaFresh(centers->get(selectedCenter)));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(moving)->linkedGDGameLayerList))->contains(javaRaw(center))))
                        
                                    {
                                    (JavaTemps(), GDInstruction::link(javaRaw(moving), javaRaw(center)));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(moving)->gdObject), "__RectangleMovement.Linked", true));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(moving)->gdObject), "__RectangleMovement.DistanceToClosestEdge", distance));
    

                                    }
                                

    JavaFin<GDRectanglePath*> path = (JavaTemps(), javaFresh(javaHere(moving)->rectanglePath));;
    
(JavaTemps(), javaHere(path)->set("SetLeft", JavaTemps().keep(GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxLeft"))));
    
(JavaTemps(), javaHere(path)->set("SetRight", JavaTemps().keep(GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxRight"))));
    
(JavaTemps(), javaHere(path)->set("SetTop", JavaTemps().keep(GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxTop"))));
    
(JavaTemps(), javaHere(path)->set("SetBottom", JavaTemps().keep(GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxBottom"))));
    

                        if(chooseCorner)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::movingCenter(javaRaw(moving), true))); return javaHere(path)->nearestCorner(std::move(javaOrdered1), JavaTemps().keep(GDInstructionOperands::movingCenter(javaRaw(moving), false))); }());
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::withUnlinkOnDelete() -> GDInstruction*{
this->unlinkOnDelete= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::unlinkAll(GDGameLayer* owner) -> void{

    JavaFin<BasicArrayList*> links = (JavaTemps(), javaFresh(javaHere(owner)->linkedGDGameLayerList));;
    



        
                        for (
    int32_t n = (JavaTemps(), links->size() -1);n >= 0; n--)
        {

    JavaFin<GDGameLayer*> partner = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(links->get(n)))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(partner->linkedGDGameLayerList))->remove(javaRaw(owner)));
    
}

(JavaTemps(), links->clear());
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::link(GDGameLayer* first, GDGameLayer* second) -> void{

                        if((JavaTemps(), first == second || javaHere(first)->isDestroyed() || javaHere(second)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(first)->linkedGDGameLayerList))->contains(javaRaw(second))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(first)->linkedGDGameLayerList))->add(javaRaw(second)));
    

                                    }
                                

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(second)->linkedGDGameLayerList))->contains(javaRaw(first))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(second)->linkedGDGameLayerList))->add(javaRaw(first)));
    

                                    }
                                
}


    auto GDInstruction::bombCoordinate(int32_t position) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(position /javaDivisor(static_cast<double>(javaRaw(GDInstruction::BOMB_CELL))))))) *GDInstruction::BOMB_CELL);
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::canPutBomb(GDGameLayer* player) -> bool{

    std::string settings = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(JavaTemps().keep(this->p(1))))) +JavaString::valueOf("."));;
    

    int32_t capacity = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(player)->gdObject), JavaTemps().keep(JavaString::valueOf(settings) +JavaString::valueOf("BombCapacity"))))));;
    

    int32_t id = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(player)->gdObject), JavaTemps().keep(JavaString::valueOf(settings) +JavaString::valueOf("Id"))))));;
    

    int32_t x = (JavaTemps(), GDInstruction::bombCoordinate(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->X())));;
    

    int32_t y = (JavaTemps(), GDInstruction::bombCoordinate(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->Y())));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(2))); return this->collectScene(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->bombCandidates)); }());
    

    int32_t owned = 0;;
    

                        for (JavaFin<GDGameLayer*> bomb : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->state)->bombCandidates)); }))
                            {

                        if((JavaTemps(), bomb->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(bomb->gdObject))->X() == x && javaHere(JavaTemps().keep(bomb->gdObject))->Y() == y))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(bomb->gdObject)); return this->numericVariable(std::move(javaOrdered1), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(JavaTemps().keep(this->p(3))))) +JavaString::valueOf(".PlayerId"))); }() == id))
                        
                                    {
                                    owned++;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return owned < capacity;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::putBomb(GDGameLayer* player) -> void{

    JavaFin<GDExtensionObjectList*> factory = (JavaTemps(), javaFresh(javaHere(this->namedObjects)->get(JavaTemps().keep(this->p(2)))));;
    

                        if((JavaTemps(), factory == 
                                    nullptr
                                 || !this->canPutBomb(javaRaw(player))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    std::string settings = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(JavaTemps().keep(this->p(1))))) +JavaString::valueOf("."));;
    

    int32_t id = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(player)->gdObject), JavaTemps().keep(JavaString::valueOf(settings) +JavaString::valueOf("Id"))))));;
    

    int32_t range = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(player)->gdObject), JavaTemps().keep(JavaString::valueOf(settings) +JavaString::valueOf("BombRange"))))));;
    

    int32_t x = (JavaTemps(), GDInstruction::bombCoordinate(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->X())));;
    

    int32_t y = (JavaTemps(), GDInstruction::bombCoordinate(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->Y())));;
    

    JavaFin<GDGameLayer*> bomb = (JavaTemps(), javaFresh(javaHere(factory)->create(javaRaw(this->state), x, y, "")));;
    

    std::string behavior = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(JavaTemps().keep(this->p(3))))) +JavaString::valueOf("."));;
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(bomb->gdObject), JavaTemps().keep(JavaString::valueOf(behavior) +JavaString::valueOf("PlayerId")), id));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(bomb->gdObject)); return javaHere(this->variables)->set(std::move(javaOrdered1), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(this->p(3))) +JavaString::valueOf("::PlayerId")), id); }());
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(bomb->gdObject), JavaTemps().keep(JavaString::valueOf(behavior) +JavaString::valueOf("ExplosionRange")), range));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(bomb->gdObject), JavaTemps().keep(JavaString::valueOf("IsOverlaping.") +JavaString::valueOf(id)), true));
    
(JavaTemps(), javaHere(this->state)->resetObjectTimer(javaRaw(bomb), "Detonator"));
    
(JavaTemps(), javaHere(JavaTemps().keep(bomb->gdObject))->zOrder= javaFresh(javaHere(JavaTemps().keep(bomb->gdObject))->placementDepthBase +y +GDInstruction::BOMB_DEPTH));
    
(JavaTemps(), bomb->moveDXYZ(int32_t(0), int32_t(0), JavaTemps().keep(javaHere(JavaTemps().keep(bomb->gdObject))->zOrder -bomb->getZP())));
    
(JavaTemps(), javaHere(this->state)->updateDepth(javaRaw(bomb)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::bombContact(GDGameLayer* player, bool allow) -> void{

    std::string key = (JavaTemps(), JavaString::valueOf("IsOverlaping.") +JavaString::valueOf(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(player)->gdObject)); return this->numericVariable(std::move(javaOrdered1), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(JavaTemps().keep(this->p(1))))) +JavaString::valueOf(".Id"))); }())))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(2))); return this->collectScene(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->bombCandidates)); }());
    

                        for (JavaFin<GDGameLayer*> bomb : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->state)->bombCandidates)); }))
                            {

                        if((JavaTemps(), bomb->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool touching = (JavaTemps(), GDInstruction::intersects(javaRaw(player), javaRaw(bomb)));;
    

                        if(allow)
                        
                                    {
                                    
                        if(touching)
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(bomb->gdObject), javaRaw(key), true));
    

                                    }
                                


                        continue;
                    

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(bomb->gdObject), javaRaw(key))))))
                        
                                    {
                                    
    double distance = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->CenterX())); return javaOrdered1_1 -javaHere(JavaTemps().keep(bomb->gdObject))->CenterX(); }())); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(player)->gdObject))->CenterY())); return javaOrdered1_1 -javaHere(JavaTemps().keep(bomb->gdObject))->CenterY(); }())); }());;
    

                        if(distance <= GDInstruction::BOMB_CLEARANCE)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(bomb->gdObject), javaRaw(key), false));
    

                                    }
                                

                        if(touching)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->separate(javaRaw(player), javaRaw(bomb)));
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::calculateGridNeighbors() -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<ArrayList<GDGameLayer*>*> neighbors = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(neighbors)));
    

                        for (JavaFin<GDGameLayer*> cell : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(cell)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> tile = (JavaTemps(), javaFresh(javaHere(cell)->gdObject));;
    

    int32_t centerX = (JavaTemps(), tile->CenterX());;
    

    int32_t centerY = (JavaTemps(), tile->CenterY());;
    

    int32_t count = 0;;
    



        
                        for (
    int32_t row =  -1;row <= 1; row++)
        {



        
                        for (
    int32_t column =  -1;column <= 1; column++)
        {

    int32_t x = (JavaTemps(), centerX +column *tile->width);;
    

    int32_t y = (JavaTemps(), centerY +row *tile->width);;
    

                        for (JavaFin<GDGameLayer*> neighbor : javaRange([&] { return javaIterable(javaRaw(neighbors)); }))
                            {

                        if((JavaTemps(), neighbor == cell || javaHere(neighbor)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), this->linkPoint(javaRaw(neighbor), JavaTemps().keep(x +this->originX *Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(neighbor)->gdObject))->scaleX))), JavaTemps().keep(y +this->originY *Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(neighbor)->gdObject))->scaleY))))))
                        
                                    {
                                    count++;
    
break;

                    

                                    }
                                
}

}

}

(JavaTemps(), javaHere(this->variables)->set(javaRaw(tile), javaRaw(GDInstructionOperands::GRID_NEIGHBORS), count));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::linkHexagonalNeighbors(JavaArray<GDGameLayer*> picked) -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), picked.javaLength() == 1))
                        
                                    {
                                    (JavaTemps(), GDInstruction::restrictLinkSource(javaRaw(this->selection), JavaTemps().keep(picked[0])));
    

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> neighbors = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(neighbors)));
    

    double width = (JavaTemps(), this->n(3));;
    

    double row = (JavaTemps(), this->n(4) *0.75);;
    

                        for (JavaFin<GDGameLayer*> source : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(source)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        for (JavaFin<GDGameLayer*> neighbor : javaRange([&] { return javaIterable(javaRaw(neighbors)); }))
                            {

                        if((JavaTemps(), neighbor == source || javaHere(neighbor)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->gdObject))->X())); return javaOrdered1 +this->originX *Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(neighbor)->gdObject))->scaleX)); }());;
    

    double y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->gdObject))->Y())); return javaOrdered1 +this->originY *Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(neighbor)->gdObject))->scaleY)); }());;
    

                        if((JavaTemps(), this->linkPoint(javaRaw(neighbor), x +width, y) || this->linkPoint(javaRaw(neighbor), x -width, y) || this->linkPoint(javaRaw(neighbor), x +width /2, y +row) || this->linkPoint(javaRaw(neighbor), x -width /2, y +row) || this->linkPoint(javaRaw(neighbor), x +width /2, y -row) || this->linkPoint(javaRaw(neighbor), x -width /2, y -row)))
                        
                                    {
                                    (JavaTemps(), GDInstruction::link(javaRaw(source), javaRaw(neighbor)));
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::linkPoint(GDGameLayer* neighbor, double x, double y) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->contains(javaRaw(neighbor), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(x)))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(y))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::canReach(JavaArray<GDGameLayer*> picked) -> bool{

    JavaFin<GDInstanceSelection*> result = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    
(JavaTemps(), javaHere(result)->reset());
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collectScene(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(result)->consider(javaRaw(candidate)));
    
}

(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<IdentityHashMap<GDGameLayer*, bool>*> remaining = (JavaTemps(), javaFresh(JavaNew<IdentityHashMap<GDGameLayer*, bool>>().get()));;
    

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), !candidate->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), remaining->put(javaRaw(candidate), javaRaw(Boolean::TRUE)));
    

                                    }
                                
}


    JavaFin<ArrayList<GDGameLayer*>*> queue = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(queue)));
    

    int32_t head = 0;;
    

    int32_t distance = 0;;
    

    bool found = false;;
    

        while((JavaTemps(), head < queue->size()))
        {

    int32_t end = (JavaTemps(), queue->size());;
    

        while(head < end)
        {

    JavaFin<GDGameLayer*> source = (JavaTemps(), javaFresh(queue->get(head++)));;
    

                        if((JavaTemps(), javaHere(source)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(distance == 0)
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(source)->gdObject), "__linkTools.weightSum", int32_t(0)));
    

                                    }
                                

    JavaFin<BasicArrayList*> links = (JavaTemps(), javaFresh(javaHere(source)->linkedGDGameLayerList));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < links->size()); i++)
        {

    JavaFin<GDGameLayer*> adjacent = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(links->get(i)))));;
    

                        if((JavaTemps(), remaining->javaRemoveNullable(javaRaw(adjacent)) == 
                                    nullptr)
                                )
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(result)->include(javaRaw(adjacent)));
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(adjacent->gdObject), "__linkTools.weightSum", distance +1));
    
(JavaTemps(), queue->add(javaRaw(adjacent)));
    

                        if(!found)
                        
                                    {
                                    (JavaTemps(), this->pick(picked, javaRaw(adjacent)));
    

                                    }
                                
found= true;
    
}

}

distance++;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != found;
}


    auto GDInstruction::withCollisionPair(int32_t output, bool moving) -> GDInstruction*{
this->resultNode= output;
    
this->pairSelection= true;
    
this->movingPair= moving;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::selectPhysicsPairs() -> bool{

    JavaFin<GDInstanceSelection*> matches = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    
(JavaTemps(), javaHere(matches)->reset());
    

    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(targets)));
    

    bool started = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Physics2::CollisionStarted"));;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(matches)->consider(javaRaw(layer)));
    
}


                        if(!this->inverted)
                        
                                    {
                                    
                        for (JavaFin<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {
(JavaTemps(), javaHere(matches)->consider(javaRaw(target)));
    
}


                                    }
                                

    bool found = false;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool hit = false;;
    

                        for (JavaFin<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {

                        if((JavaTemps(), layer != target && !javaHere(target)->isDestroyed() && javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->touching(javaRaw(layer), javaRaw(target), started)))
                        
                                    {
                                    hit= true;
    

                        if(!this->inverted)
                        
                                    {
                                    (JavaTemps(), javaHere(matches)->include(javaRaw(target)));
    

                                    }
                                

                                    }
                                
}


                        if(hit != this->inverted)
                        
                                    {
                                    (JavaTemps(), javaHere(matches)->include(javaRaw(layer)));
    
found= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return found;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::selectPair() -> bool{

    JavaFin<GDInstanceSelection*> matches = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    
(JavaTemps(), javaHere(matches)->reset());
    

    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(targets)));
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), javaHere(matches)->consider(javaRaw(layer)));
    
}


                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {
(JavaTemps(), javaHere(matches)->consider(javaRaw(layer)));
    
}


    bool found = false;;
    

                        for (JavaFin<GDGameLayer*> source : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(source)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool blocked = false;;
    

                        for (JavaFin<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {

                        if((JavaTemps(), source == target || javaHere(target)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> a = (JavaTemps(), javaFresh(javaHere(source)->gdObject));;
    

    JavaFin<GDObject*> b = (JavaTemps(), javaFresh(javaHere(target)->gdObject));;
    

    double x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(a->X())); return javaOrdered1 -a->boxOriginX *Math::abs(JavaTemps().keep(a->scaleX)); }());;
    

    double y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(a->Y())); return javaOrdered1 -a->boxOriginY *Math::abs(JavaTemps().keep(a->scaleY)); }());;
    

    double u = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(b->X())); return javaOrdered1 -b->boxOriginX *Math::abs(JavaTemps().keep(b->scaleX)); }());;
    

    double v = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(b->Y())); return javaOrdered1 -b->boxOriginY *Math::abs(JavaTemps().keep(b->scaleY)); }());;
    

                        if((JavaTemps(), x +a->width <= u || x >= u +b->width || y +a->height <= v || y >= v +b->height))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(this->inverted)
                        
                                    {
                                    blocked= true;
    
break;

                    

                                    }
                                

                        if(this->movingPair)
                        
                                    {
                                    
                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->pairFrame)); return javaOrdered1 == javaHere(this->state)->frameIndex(); }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->previousPairX)); return javaOrdered1 == a->X(); }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->previousPairY)); return javaOrdered1 == a->Y(); }()))
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException(JavaTemps().keep(JavaString::valueOf("Collision loop did not move ") +JavaString::valueOf(JavaTemps().keep(a->name)))));

                                    }
                                
(JavaTemps(), this->pairFrame= javaFresh(javaHere(this->state)->frameIndex()));
    
(JavaTemps(), this->previousPairX= javaFresh(a->X()));
    
(JavaTemps(), this->previousPairY= javaFresh(a->Y()));
    

                                    }
                                
(JavaTemps(), javaHere(matches)->include(javaRaw(source)));
    
(JavaTemps(), javaHere(matches)->include(javaRaw(target)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                        if(this->inverted && !blocked)
                        
                                    {
                                    (JavaTemps(), javaHere(matches)->include(javaRaw(source)));
    
found= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return found;
}


    auto GDInstruction::saveActionPair(GDGameLayer* source, GDGameLayer* target) -> void{
(JavaTemps(), this->collisionContext[0]= source);
    
(JavaTemps(), this->collisionContext[1]= target);
    
(JavaTemps(), this->pick(javaRaw(this->collisionContext), javaRaw(source)));
    

    int32_t targetIndex = this->collisionActionOffset +this->collisionSlot;;
    

                        if((JavaTemps(), this->collisionSlot >= 0 && targetIndex < this->collisionContext.javaLength()))
                        
                                    {
                                    (JavaTemps(), this->collisionContext[targetIndex]= target);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::filteredContact(GDGameLayer* source, GDGameLayer* target) -> bool{

    JavaFin<GDObject*> a = (JavaTemps(), javaFresh(javaHere(source)->gdObject));;
    

    JavaFin<GDObject*> b = (JavaTemps(), javaFresh(javaHere(target)->gdObject));;
    

                        if((JavaTemps(), this->parameters.javaLength() > 4 && a->Angle() == 0 && b->Angle() == 0))
                        
                                    {
                                    
    int32_t tolerance = (JavaTemps(), JavaObjects::equals("yes", JavaTemps().keep(this->p(4)))
                        ?
                                1
                                :

                            0);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(a->X())); return javaOrdered1_1 +a->width; }())); return javaOrdered1 >= b->X() +tolerance; }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(b->X())); return javaOrdered1_1 +b->width; }())); return javaOrdered1 >= a->X() +tolerance; }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(a->Y())); return javaOrdered1_1 +a->height; }())); return javaOrdered1 >= b->Y() +tolerance; }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(b->Y())); return javaOrdered1_1 +b->height; }())); return javaOrdered1 >= a->Y() +tolerance; }());

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstruction::intersects(javaRaw(source), javaRaw(target)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::collisionSelection(JavaArray<GDGameLayer*> picked) -> bool{

    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(targets)));
    

    bool filter = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "CollisionNP"));;
    

    JavaFin<GDInstanceSelection*> selection = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    

                        if(filter)
                        
                                    {
                                    (JavaTemps(), selection->reset());
    

                                    }
                                

    bool matched = false;;
    

                        for (JavaFin<GDGameLayer*> source : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(source)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool overlap = false;;
    

                        for (JavaFin<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {

                        if((JavaTemps(), source == target || javaHere(target)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), overlap= filter
                        ?
                                this->filteredContact(javaRaw(source), javaRaw(target))
                                :

                            GDInstruction::intersects(javaRaw(source), javaRaw(target)));
    

                        if(overlap)
                        
                                    {
                                    
                        if(filter && !matched && !this->inverted && this->collisionActionOffset >= 0)
                        
                                    {
                                    (JavaTemps(), this->saveActionPair(javaRaw(source), javaRaw(target)));
    

                                    }
                                
break;

                    

                                    }
                                
}


                        if(filter)
                        
                                    {
                                    (JavaTemps(), selection->consider(javaRaw(source)));
    

                        if(this->inverted != overlap)
                        
                                    {
                                    
                        if(!matched)
                        
                                    {
                                    (JavaTemps(), this->pick(picked, javaRaw(source)));
    
(JavaTemps(), this->pick(javaRaw(this->createSource), javaRaw(source)));
    

                                    }
                                
(JavaTemps(), selection->include(javaRaw(source)));
    
matched= true;
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), overlap != JavaObjects::equals(javaRaw(this->type), "AllCollide")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return filter
                        ?
                                matched
                                :

                            !this->inverted;;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::colliding(JavaArray<GDGameLayer*> picked) -> bool{

    JavaFin<ArrayList<GDGameLayer*>*> candidates = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(candidates)));
    

                        if((JavaTemps(), this->iteratedCollisionTarget && this->collisionSlot >= 0 && this->collisionSlot < picked.javaLength()))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> iteration = (JavaTemps(), javaFresh(picked[this->collisionSlot]));;
    

                        if((JavaTemps(), !candidates->contains(javaRaw(iteration))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;

                                    }
                                
(JavaTemps(), candidates->clear());
    
(JavaTemps(), candidates->add(javaRaw(iteration)));
    

                                    }
                                

                        if(this->targetCollision >= 0)
                        
                                    {
                                    
    JavaFin<GDInstanceSelection*> hits = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->targetCollision))));;
    
(JavaTemps(), hits->reset());
    

    bool found = false;;
    

                        for (JavaFin<GDGameLayer*> second : javaRange([&] { return javaIterable(javaRaw(candidates)); }))
                            {
(JavaTemps(), hits->consider(javaRaw(second)));
    

                        if((JavaTemps(), javaHere(second)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool contact = false;;
    

                        for (JavaFin<GDGameLayer*> first : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), first != second && !javaHere(first)->isDestroyed() && this->filteredContact(javaRaw(first), javaRaw(second))))
                        
                                    {
                                    contact= true;
    

                        if(this->collisionActionOffset >= 0)
                        
                                    {
                                    (JavaTemps(), this->saveActionPair(javaRaw(first), javaRaw(second)));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->pick(javaRaw(this->collisionContext), javaRaw(first)));
    

                        }
                            

                        if((JavaTemps(), this->collisionSlot >= 0 && this->collisionSlot < this->collisionContext.javaLength()))
                        
                                    {
                                    (JavaTemps(), this->collisionContext[this->collisionSlot]= second);
    

                                    }
                                
break;

                    

                                    }
                                
}


                        if(contact != this->inverted)
                        
                                    {
                                    (JavaTemps(), hits->include(javaRaw(second)));
    
found= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return found;

                                    }
                                

                        for (JavaFin<GDGameLayer*> first : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

                        if((JavaTemps(), javaHere(first)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        for (JavaFin<GDGameLayer*> second : javaRange([&] { return javaIterable(javaRaw(candidates)); }))
                            {

                        if((JavaTemps(), first == second || javaHere(second)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), GDInstruction::intersects(javaRaw(first), javaRaw(second))))
                        
                                    {
                                    
                        if(this->inverted)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(this->collisionActionOffset >= 0)
                        
                                    {
                                    (JavaTemps(), this->saveActionPair(javaRaw(first), javaRaw(second)));
    

                                    }
                                
(JavaTemps(), this->pick(picked, javaRaw(first)));
    

                        if((JavaTemps(), this->collisionSlot >= 0 && this->collisionSlot < picked.javaLength()))
                        
                                    {
                                    (JavaTemps(), picked[this->collisionSlot]= second);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::dragCamera() -> void{

                        if((JavaTemps(), javaHere(this->state)->startedTouches() > 0 && !javaHere(this->state)->hasPointer(javaRaw(this->cameraPointer))))
                        
                                    {
                                    (JavaTemps(), this->cameraPointer= javaFresh(javaHere(this->state)->startedId(int32_t(0))));
    
(JavaTemps(), this->previousPointerX= javaFresh(javaHere(this->state)->touchCoordinate(javaRaw(this->cameraPointer), true)));
    
(JavaTemps(), this->previousPointerY= javaFresh(javaHere(this->state)->touchCoordinate(javaRaw(this->cameraPointer), false)));
    

                                    }
                                

                        if((JavaTemps(), !javaHere(this->state)->hasPointer(javaRaw(this->cameraPointer))))
                        
                                    {
                                    this->cameraPointer=  -1;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    std::string name = (JavaTemps(), this->s(2));;
    

    std::string direction = (JavaTemps(), this->s(3));;
    

    int32_t x = (JavaTemps(), javaHere(this->state)->touchCoordinate(javaRaw(this->cameraPointer), true));;
    

    int32_t y = (JavaTemps(), javaHere(this->state)->touchCoordinate(javaRaw(this->cameraPointer), false));;
    

    int32_t dx = (JavaTemps(), JavaObjects::equals(direction, "vertical")
                        ?
                                0
                                :

                            this->previousPointerX -x);;
    

    int32_t dy = (JavaTemps(), JavaObjects::equals(direction, "horizontal")
                        ?
                                0
                                :

                            this->previousPointerY -y);;
    
this->previousPointerX= x;
    
this->previousPointerY= y;
    

                        if(this->roomView)
                        
                                    {
                                    
    double zoom = (JavaTemps(), javaHere(this->state)->cameraZoom(name));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(name))); return javaOrdered1_1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(dx /javaDivisor(zoom))))); }())); return javaHere(this->state)->centerWorldView(name, std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraTop(name))); return javaOrdered1_1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(dy /javaDivisor(zoom))))); }())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(name) +dx)); return this->setCameraOrigin(name, std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->cameraTop(name) +dy)); }());
    
}


    auto GDInstruction::withDistanceTargets(int32_t output) -> GDInstruction*{
this->distanceTargets= true;
    
this->resultNode= output;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::selectDistanceTargets() -> bool{

    JavaFin<GDInstanceSelection*> result = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    
(JavaTemps(), javaHere(result)->reset());
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    JavaFin<GDGameLayer*> nearest = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->get(javaRaw(this->nearestNode))));;
    

    bool matched = false;;
    



        
                        for (
    this->selected= 0; (JavaTemps(), this->selected < javaHere(this->selection)->size()); this->selected++)
        {

    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(javaHere(this->selection)->get(javaRaw(this->selected))));;
    
(JavaTemps(), javaHere(result)->consider(javaRaw(target)));
    

                        if((JavaTemps(), nearest == 
                                    nullptr
                                 || nearest == target || javaHere(nearest)->isDestroyed() || javaHere(target)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(target)->gdObject))->CenterX())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(nearest)->gdObject))->CenterX(); }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(target)->gdObject))->CenterY())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(nearest)->gdObject))->CenterY(); }());;
    

                        if((JavaTemps(), this->inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::hypot(dx, dy))); return javaOrdered1 < this->n(2); }())))
                        
                                    {
                                    (JavaTemps(), javaHere(result)->include(javaRaw(target)));
    
matched= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return matched;
}


    auto GDInstruction::withNearestNode(int32_t node) -> GDInstruction*{
this->nearestNode= node;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::withObjectSlot(int32_t slot) -> GDInstruction*{
this->objectSlot= slot;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::pick(JavaArray<GDGameLayer*> picked, GDGameLayer* layer) -> void{

                        if((JavaTemps(), this->objectSlot >= 0 && this->objectSlot < picked.javaLength()))
                        
                                    {
                                    (JavaTemps(), picked[this->objectSlot]= layer);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::objects(std::string name, int32_t index, JavaArray<GDGameLayer*> picked) -> bool{

    bool sceneIndex = (JavaTemps(), index >= 0 && JavaObjects::equals(name, javaRaw(this->pointerSelection)) && !JavaString::isEmpty(name));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->add(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))))));
    

                                    }
                                
                             else 
                        if(sceneIndex)
                        
                                    {
                                    (JavaTemps(), this->collectScene(name, javaRaw(this->selection)));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->collect(name, javaRaw(this->selection)));
    

                        }
                            

                        if((JavaTemps(), (JavaObjects::equals(javaRaw(this->type), "VarObjet") && JavaString::contains(JavaTemps().keep(this->p(3)), ".Variable(") && !JavaString::startsWith(JavaTemps().keep(this->p(3)), JavaTemps().keep(JavaString::valueOf(name) +JavaString::valueOf(".")))) || this->platformCollisionSelection || JavaObjects::equals(javaRaw(this->type), "Raycast") || JavaObjects::equals(javaRaw(this->type), "RaycastToPosition") || JavaObjects::equals(javaRaw(this->type), "CollisionPoint") || JavaObjects::equals(javaRaw(this->type), "PickRandomInstance") || JavaObjects::equals(javaRaw(this->type), "AjoutHasard") || JavaString::startsWith(javaRaw(this->type), "ObjectStack::Contains") || JavaObjects::equals(javaRaw(this->type), "ObjectStack::HasOnTop")))
                        
                                    {
                                    
                                    }
                                
                             else 
                        if((JavaTemps(), this->objectSlot >= 0 && this->objectSlot < picked.javaLength()))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(picked[this->objectSlot]));;
    

                        if((JavaTemps(), layer != 
                                    nullptr
                                 && this->instanceFilters.javaLength() > 0 && JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name)) && !javaHere(this->selection)->contains(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), layer != 
                                    nullptr
                                 && (JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name)) || javaHere(this->selection)->contains(javaRaw(layer)))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->clear());
    
(JavaTemps(), javaHere(this->selection)->add(javaRaw(layer)));
    

                                    }
                                

                                    }
                                
                        else {
                            
                        for (JavaVar<GDGameLayer*> layer : javaRange([&] { return javaIterable(picked); }))
                            {

                        if((JavaTemps(), layer != 
                                    nullptr
                                 && this->instanceFilters.javaLength() > 0 && JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name)) && !javaHere(this->selection)->contains(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), layer != 
                                    nullptr
                                 && (JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name)) || javaHere(this->selection)->contains(javaRaw(layer)))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->clear());
    
(JavaTemps(), javaHere(this->selection)->add(javaRaw(layer)));
    
break;

                    

                                    }
                                
}


                        }
                            

                        if((JavaTemps(), this->createdOrbitTarget && index < 0 && javaHere(this->selection)->size() > 1))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->selection)->subList(int32_t(0), JavaTemps().keep(javaHere(this->selection)->size() -1))))->clear());
    

                                    }
                                

                        if(index >= 0)
                        
                                    {
                                    
                        if((JavaTemps(), index >= javaHere(this->selection)->size()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->clear());
    

                                    }
                                
                        else {
                            
    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(this->selection)->get(index)));;
    
(JavaTemps(), javaHere(this->selection)->clear());
    

                        if((JavaTemps(), !sceneIndex || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->overPointer(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->add(javaRaw(layer)));
    

                        if(sceneIndex)
                        
                                    {
                                    
                        for (int32_t node : javaRange([&] { return javaIterable(javaRaw(this->instanceFilters)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->picks(javaRaw(node))))->restrict(javaRaw(this->selection)));
    
}


                                    }
                                

                                    }
                                

                        }
                            

                                    }
                                

                        if(this->behaviorAction)
                        
                                    {
                                    
    JavaVar<GDExtensionExpression*> action = (JavaTemps(), javaFresh(javaCast<GDExtensionExpression*>(JavaTemps().keep(javaHere(this->behaviorExpressions)->get(javaRaw(this->type))))));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->selection)->size()); i++)
        {
this->selected= i;
    
(JavaTemps(), javaHere(action)->applyTo(this, JavaTemps().keep(javaHere(this->selection)->get(i)), javaRaw(this->healthDefaults)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(this->pairSelection)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->selectPair());;

                                    }
                                

                        if((JavaTemps(), this->resultNode >= 0 && (JavaObjects::equals(javaRaw(this->type), "Physics2::Collision") || JavaObjects::equals(javaRaw(this->type), "Physics2::CollisionStarted"))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->selectPhysicsPairs());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "NoneCollide") || JavaObjects::equals(javaRaw(this->type), "AllCollide") || (JavaObjects::equals(javaRaw(this->type), "CollisionNP") && this->resultNode >= 0)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->collisionSelection(picked));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "CollisionNP")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->colliding(picked));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "RaycastToPosition") || JavaObjects::equals(javaRaw(this->type), "Raycast")))
                        
                                    {
                                    
                        if(this->resultNode >= 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->picks(javaRaw(this->resultNode))))->reset());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->raycast(picked));;

                                    }
                                

                        if((JavaTemps(), this->resultNode >= 0 || JavaObjects::equals(javaRaw(this->type), "PickRandomInstance") || JavaObjects::equals(javaRaw(this->type), "AjoutHasard") || JavaObjects::equals(javaRaw(this->type), "EstTourne")))
                        
                                    {
                                    
    JavaFin<GDInstanceSelection*> matches = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    
(JavaTemps(), javaHere(matches)->reset());
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "PickRandomInstance") || JavaObjects::equals(javaRaw(this->type), "AjoutHasard")))
                        
                                    {
                                    
    bool chosen = (JavaTemps(), javaHere(matches)->choose(javaRaw(this->selection), JavaTemps().keep(javaHere(this->state)->instanceRandom)));;
    

                        if(chosen && !this->inverted)
                        
                                    {
                                    (JavaTemps(), javaHere(matches)->restrict(javaRaw(this->selection)));
    
(JavaTemps(), this->pick(picked, JavaTemps().keep(javaHere(this->selection)->get(int32_t(0)))));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->inverted != chosen;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "EstTourne")))
                        
                                    {
                                    
    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(targets)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->selection)); return javaHere(matches)->facing(std::move(javaOrdered1), javaRaw(targets), JavaTemps().keep(this->n(2)), javaRaw(this->inverted)); }());;

                                    }
                                

    bool found = false;;
    



        
                        for (
    this->selected= 0; (JavaTemps(), this->selected < javaHere(this->selection)->size()); this->selected++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(this->selection)->get(javaRaw(this->selected))));;
    
(JavaTemps(), javaHere(matches)->consider(javaRaw(layer)));
    

                        if((JavaTemps(), !javaHere(layer)->isDestroyed() && this->inverted != this->test(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(matches)->include(javaRaw(layer)));
    

                        if(!found)
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals("CollisionPoint", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), this->pick(picked, javaRaw(layer)));
    

                                    }
                                
(JavaTemps(), this->pick(javaRaw(this->createSource), javaRaw(layer)));
    

                                    }
                                
found= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return found;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "PickNearest")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->remove(javaRaw(this->nearestNode)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double x = (JavaTemps(), this->n(1));;
    

    double y = (JavaTemps(), this->n(2));;
    

    JavaVar<GDGameLayer*> nearest = (JavaTemps(), javaFresh(javaHere(this->selection)->get(int32_t(0))));;
    

    double best = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(nearest)->gdObject))->CenterX() -x)); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(nearest)->gdObject))->CenterY() -y)); }());;
    

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {

    double distance = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(candidate->gdObject))->CenterX() -x)); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(candidate->gdObject))->CenterY() -y)); }());;
    

                        if(this->inverted
                        ?
                                distance > best
                                :

                            distance < best)
                        
                                    {
                                    nearest= candidate;
    
best= distance;
    

                                    }
                                
}

(JavaTemps(), this->pick(picked, javaRaw(nearest)));
    

                        if(this->nearestNode >= 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->put(javaRaw(this->nearestNode), javaRaw(nearest)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), this->nearestNode >= 0 && javaHere(this->selection)->contains(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->get(javaRaw(this->nearestNode))))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selection)->clear());
    
(JavaTemps(), javaHere(this->selection)->add(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->get(javaRaw(this->nearestNode)))));
    

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "PickedInstancesCount")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->inverted != this->matches(JavaTemps().keep(this->pickedCount(name, javaRaw(this->selection))), 1));

                                    }
                                

    bool action = (JavaTemps(), (JavaString::startsWith(javaRaw(this->type), "LevelSelector::LevelSelector::") && !JavaString::endsWith(javaRaw(this->type), "::IsAnyLevelChosen")) || this->orbitDefaults != GDInstruction::NO_ORBIT || JavaObjects::equals(javaRaw(this->type), "ObjectStack::ObjectStack::AddOnTop") || JavaObjects::equals(javaRaw(this->type), "ObjectStack::ObjectStack::Remove") || JavaObjects::equals(javaRaw(this->type), "ObjectStack::ObjectStack::Clear") || JavaString::startsWith(javaRaw(this->type), "Recolorizer::") || JavaObjects::equals(javaRaw(this->type), "PlayingCard::PlayingCard::SetCardId") || JavaObjects::equals(javaRaw(this->type), "GamepadTester::GamepadTester::SetPlayerId") || JavaObjects::equals(javaRaw(this->type), "CancellableDraggable::CancellableDraggable::CancelLastDragging") || JavaObjects::equals(javaRaw(this->type), "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || JavaObjects::equals(javaRaw(this->type), "Sticker::Sticker::Unstick") || JavaObjects::equals(javaRaw(this->type), "ObjectStack::ObjectStack::MoveInto") || JavaObjects::equals(javaRaw(this->type), "ObjectStack::ObjectStack::Shuffle") || JavaObjects::equals(javaRaw(this->type), "ThreeDFlip::ThreeDFlip::Flip") || JavaObjects::equals(javaRaw(this->type), "Territory::Territory::Initialize") || JavaObjects::equals(javaRaw(this->type), "PathPainter::PathPainter::Abort") || JavaObjects::equals(javaRaw(this->type), "PathPainter::PathPainter::Reset") || JavaObjects::equals(javaRaw(this->type), "PathPainter::PathPainter::DrawPathOnField") || JavaObjects::equals(javaRaw(this->type), "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (JavaString::startsWith(javaRaw(this->type), "Turret::Turret::") && !JavaObjects::equals(javaRaw(this->type), "Turret::Turret::IsMoving")) || JavaObjects::equals(javaRaw(this->type), "ThreeDFlip::ThreeDFlip::FlipToSecond") || (JavaString::startsWith(javaRaw(this->type), "Flash::Flash") && !JavaString::endsWith(javaRaw(this->type), "::IsFlashing")) || JavaObjects::equals(javaRaw(this->type), "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || JavaString::startsWith(javaRaw(this->type), "VideoAction::") || JavaObjects::equals(javaRaw(this->type), "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || JavaObjects::equals(javaRaw(this->type), "ObjectSpawner::ObjectSpawner::SpawnObject") || (JavaString::startsWith(javaRaw(this->type), "MarchingSquares::MarchingSquaresBehavior::") && !JavaString::endsWith(javaRaw(this->type), "::ContainsPoint") && !JavaString::endsWith(javaRaw(this->type), "::CheckFieldValue") && !JavaString::endsWith(javaRaw(this->type), "::CheckFillOutside")) || JavaString::startsWith(javaRaw(this->type), "PrimitiveDrawing::") || (JavaString::startsWith(javaRaw(this->type), "Physics2::Add") && JavaString::contains(javaRaw(this->type), "Joint")) || JavaObjects::equals(javaRaw(this->type), "Physics2::SetFixedRotation") || JavaObjects::equals(javaRaw(this->type), "Physics2::SetDynamic") || JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyImpulse") || JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyForceTowardPosition") || JavaObjects::equals(javaRaw(this->type), "Physics2::SetStatic") || JavaObjects::equals(javaRaw(this->type), "Physics2::LinearVelocityX") || JavaObjects::equals(javaRaw(this->type), "Physics2::LinearVelocityY") || JavaObjects::equals(javaRaw(this->type), "Physics2::LinearVelocityAngle") || JavaObjects::equals(javaRaw(this->type), "Physics2::LinearDamping") || JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyForce") || JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyImpulseTowardPosition") || JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyPolarImpulse") || JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyPolarForce") || JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyTorque") || JavaObjects::equals(javaRaw(this->type), "ModVarObjet") || JavaObjects::equals(javaRaw(this->type), "OpacityCapability::OpacityBehavior::SetValue") || JavaObjects::equals(javaRaw(this->type), "Player::PlayerBehavior::PutBomb") || JavaObjects::equals(javaRaw(this->type), "Player::PlayerBehavior::AllowToWalkOnBomb") || JavaObjects::equals(javaRaw(this->type), "Player::PlayerBehavior::SeparateFromBomb") || JavaObjects::equals(javaRaw(this->type), "PauseObjectTimer") || JavaObjects::equals(javaRaw(this->type), "UnPauseObjectTimer") || JavaObjects::equals(javaRaw(this->type), "RemoveObjectTimer") || JavaObjects::equals(javaRaw(this->type), "Delete") || JavaObjects::equals(javaRaw(this->type), "ResetObjectTimer") || JavaObjects::equals(javaRaw(this->type), "SetNumberObjectVariable") || JavaObjects::equals(javaRaw(this->type), "Tween::TweenBehavior::AddObjectPositionTween2") || JavaObjects::equals(javaRaw(this->type), "Tween::TweenBehavior::AddObjectOpacityTween2") || JavaObjects::equals(javaRaw(this->type), "Tween::AddObjectOpacityTween") || JavaObjects::equals(javaRaw(this->type), "Tween::AddObjectScaleTween") || JavaObjects::equals(javaRaw(this->type), "Tween::AddObjectAngleTween") || JavaObjects::equals(javaRaw(this->type), "Tween::AddObjectPositionTween") || JavaObjects::equals(javaRaw(this->type), "Tween::AddObjectPositionXTween") || JavaObjects::equals(javaRaw(this->type), "Tween::AddObjectPositionYTween") || JavaObjects::equals(javaRaw(this->type), "Tween::TweenBehavior::AddObjectPositionXTween2") || JavaObjects::equals(javaRaw(this->type), "Tween::TweenBehavior::AddObjectPositionYTween2") || JavaObjects::equals(javaRaw(this->type), "Tween::TweenBehavior::AddObjectScaleTween2") || JavaObjects::equals(javaRaw(this->type), "SetCenter") || JavaObjects::equals(javaRaw(this->type), "SetCenterX") || JavaObjects::equals(javaRaw(this->type), "SetCenterY") || JavaObjects::equals(javaRaw(this->type), "FlippableCapability::FlippableBehavior::FlipY") || JavaObjects::equals(javaRaw(this->type), "FlippableCapability::FlippableBehavior::FlipX") || JavaObjects::equals(javaRaw(this->type), "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || JavaObjects::equals(javaRaw(this->type), "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || JavaObjects::equals(javaRaw(this->type), "ActivateBehavior") || JavaString::startsWith(javaRaw(this->type), "TopDownMovementBehavior::Simulate") || JavaObjects::equals(javaRaw(this->type), "AdvancedJump::HorizontalDash::SimulateDashKey") || JavaObjects::equals(javaRaw(this->type), "AdvancedJump::DiveDash::SimulateDiveKey") || JavaString::startsWith(javaRaw(this->type), "HedgehogPlatformer::HedgehogCharacter::Simulate") || JavaObjects::equals(javaRaw(this->type), "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SimulateLeftKey") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SimulateRightKey") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SimulateJumpKey") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SimulateUpKey") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SimulateDownKey") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SimulateLadderKey") || JavaObjects::equals(javaRaw(this->type), "TextContainerCapability::TextContainerBehavior::SetValue") || JavaObjects::equals(javaRaw(this->type), "TextInput::TextInputObject::SetText") || JavaObjects::equals(javaRaw(this->type), "TextInput::TextInputObject::Focus") || JavaObjects::equals(javaRaw(this->type), "TextObject::String") || JavaObjects::equals(javaRaw(this->type), "EnableEffect") || JavaObjects::equals(javaRaw(this->type), "SetEffectStringParameter") || JavaObjects::equals(javaRaw(this->type), "SetEffectDoubleParameter") || JavaObjects::equals(javaRaw(this->type), "SnapToGrid::SnapObjectToVirtualGrid") || JavaObjects::equals(javaRaw(this->type), "SetStringObjectVariable") || JavaObjects::equals(javaRaw(this->type), "SetBooleanObjectVariable") || JavaObjects::equals(javaRaw(this->type), "SetObjectVariableAsBoolean") || JavaObjects::equals(javaRaw(this->type), "Sticker::Sticker::Stick") || JavaObjects::equals(javaRaw(this->type), "ToggleObjectVariableAsBoolean") || JavaObjects::equals(javaRaw(this->type), "PushStringToObjectVariable") || JavaObjects::equals(javaRaw(this->type), "PushNumberToObjectVariable") || JavaObjects::equals(javaRaw(this->type), "ObjectVariableRemoveAt") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SetCanJump") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::JumpSpeed") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::SimulateControl") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::JumpSustainTime") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::Gravity") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::MaxFallingSpeed") || JavaObjects::equals(javaRaw(this->type), "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || JavaObjects::equals(javaRaw(this->type), "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || JavaObjects::equals(javaRaw(this->type), "SetX") || JavaObjects::equals(javaRaw(this->type), "SetY") || JavaObjects::equals(javaRaw(this->type), "Show") || JavaObjects::equals(javaRaw(this->type), "Hide") || JavaObjects::equals(javaRaw(this->type), "BehaviorRemapper::RemapForPlatformer::SetCustom") || JavaObjects::equals(javaRaw(this->type), "PauseAnimation") || JavaObjects::equals(javaRaw(this->type), "PlayAnimation") || JavaObjects::equals(javaRaw(this->type), "AnimatableCapability::AnimatableBehavior::PauseAnimation") || JavaObjects::equals(javaRaw(this->type), "AnimatableCapability::AnimatableBehavior::PlayAnimation") || JavaObjects::equals(javaRaw(this->type), "BBText::SetWrappingWidth") || JavaObjects::equals(javaRaw(this->type), "BBText::SetColor") || JavaObjects::equals(javaRaw(this->type), "TextObject::Text::SetFontSize") || JavaObjects::equals(javaRaw(this->type), "TextObject::Scale") || JavaObjects::equals(javaRaw(this->type), "TextObject::WrappingWidth") || JavaObjects::equals(javaRaw(this->type), "ResourceBar::ResourceBar::SetValue") || JavaObjects::equals(javaRaw(this->type), "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || JavaObjects::equals(javaRaw(this->type), "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || JavaObjects::equals(javaRaw(this->type), "Tween::StopTween") || JavaObjects::equals(javaRaw(this->type), "Tween::TweenBehavior::AddObjectVariableTween3") || JavaObjects::equals(javaRaw(this->type), "Tween::TweenBehavior::AddObjectOpacityTween3") || (JavaString::startsWith(javaRaw(this->type), "AbilityBar::AbilityBar::") && !JavaString::endsWith(javaRaw(this->type), "::WasTriggered")) || JavaObjects::equals(javaRaw(this->type), "ScoreCounter::ScoreCounter::SetScore") || JavaObjects::equals(javaRaw(this->type), "PanelSpriteButton::PanelSpriteButton::SetLabelText") || JavaObjects::equals(javaRaw(this->type), "PanelSpriteButton::PanelSpriteButton::SetOpacity") || JavaObjects::equals(javaRaw(this->type), "PanelSpriteButton::PanelSpriteButton::Activate") || JavaObjects::equals(javaRaw(this->type), "TopDownMovementBehavior::MaxSpeed") || JavaObjects::equals(javaRaw(this->type), "TopDownMovementBehavior::Deceleration") || JavaString::startsWith(javaRaw(this->type), "TileMap::Set") || JavaObjects::equals(javaRaw(this->type), "TopDownMovementBehavior::IgnoreDefaultControls") || JavaObjects::equals(javaRaw(this->type), "ChangeLayer") || JavaObjects::equals(javaRaw(this->type), "ChangeScaleWidth") || JavaObjects::equals(javaRaw(this->type), "ChangeScaleHeight") || JavaObjects::equals(javaRaw(this->type), "SetXY") || JavaObjects::equals(javaRaw(this->type), "MettreXY") || JavaObjects::equals(javaRaw(this->type), "MettreX") || JavaObjects::equals(javaRaw(this->type), "MettreY") || JavaObjects::equals(javaRaw(this->type), "Health::Health::Hit") || JavaObjects::equals(javaRaw(this->type), "Health::Health::SetHealth") || JavaObjects::equals(javaRaw(this->type), "MagneticEffect::MagneticEffect::Attraction") || JavaObjects::equals(javaRaw(this->type), "MagneticEffect::MagneticEffect::StopAttraction") || (JavaString::startsWith(javaRaw(this->type), "RectangleMovement::RectangleMovement::") && !JavaString::contains(javaRaw(this->type), "::Is")) || JavaObjects::equals(javaRaw(this->type), "CurvedMovement::SpeedPathMovement::SetPath") || JavaObjects::equals(javaRaw(this->type), "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || JavaObjects::equals(javaRaw(this->type), "CurvedMovement::SpeedPathMovement::AccelarateAt") || JavaObjects::equals(javaRaw(this->type), "AddForceVers") || JavaObjects::equals(javaRaw(this->type), "AddForceTowardObject") || JavaObjects::equals(javaRaw(this->type), "PutAroundPosition") || JavaObjects::equals(javaRaw(this->type), "PutAroundObject") || JavaObjects::equals(javaRaw(this->type), "AddForceAL") || JavaObjects::equals(javaRaw(this->type), "AddForceXY") || JavaObjects::equals(javaRaw(this->type), "ChangeScale") || JavaObjects::equals(javaRaw(this->type), "ChangePlan") || JavaObjects::equals(javaRaw(this->type), "SetZOrder") || JavaObjects::equals(javaRaw(this->type), "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || JavaObjects::equals(javaRaw(this->type), "SpineObject::SpineObject::SetAnimation") || JavaObjects::equals(javaRaw(this->type), "ChangeAnimationSpeedScale") || JavaObjects::equals(javaRaw(this->type), "PlatformBehavior::MaxSpeed") || JavaObjects::equals(javaRaw(this->type), "FlipX") || JavaObjects::equals(javaRaw(this->type), "AnimatableCapability::AnimatableBehavior::SetName") || JavaString::startsWith(javaRaw(this->type), "Bounce::Bounce::BounceOff") || JavaObjects::equals(javaRaw(this->type), "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || JavaObjects::equals(javaRaw(this->type), "DraggablePhysics::DraggablePhysics::SetMaxForce") || JavaObjects::equals(javaRaw(this->type), "DraggablePhysics::DraggablePhysics::SetMouseButton") || JavaObjects::equals(javaRaw(this->type), "DraggablePhysics::DraggablePhysics::SetFrequency") || JavaObjects::equals(javaRaw(this->type), "DraggablePhysics::DraggablePhysics::SetDamping") || JavaObjects::equals(javaRaw(this->type), "DraggablePhysics::DraggablePhysics::ReleaseDrag") || JavaObjects::equals(javaRaw(this->type), "PanelSpriteSlider::PanelSpriteSlider::SetValue") || JavaObjects::equals(javaRaw(this->type), "PanelSpriteSlider::PanelSpriteSlider::Activate") || JavaObjects::equals(javaRaw(this->type), "ScalableCapability::ScalableBehavior::SetX") || JavaObjects::equals(javaRaw(this->type), "ScalableCapability::ScalableBehavior::SetY") || JavaObjects::equals(javaRaw(this->type), "ResizableCapability::ResizableBehavior::SetWidth") || JavaObjects::equals(javaRaw(this->type), "ResizableCapability::ResizableBehavior::SetHeight") || JavaObjects::equals(javaRaw(this->type), "FaceForward::FaceForward::SetRotationSpeed") || JavaObjects::equals(javaRaw(this->type), "Checkbox::Checkbox::SetChecked") || JavaObjects::equals(javaRaw(this->type), "DraggableSliderControl::DraggableSliderControl::SetValue") || JavaObjects::equals(javaRaw(this->type), "DraggableSliderControl::DraggableSliderControl::SetValueMax") || JavaObjects::equals(javaRaw(this->type), "BitmapText::SetTint") || JavaObjects::equals(javaRaw(this->type), "BitmapText::BitmapTextObject::SetText") || JavaObjects::equals(javaRaw(this->type), "BitmapText::BitmapTextObject::SetOpacity") || JavaObjects::equals(javaRaw(this->type), "ScalableCapability::ScalableBehavior::SetValue") || JavaObjects::equals(javaRaw(this->type), "ChangeColor") || JavaObjects::equals(javaRaw(this->type), "Opacity") || JavaObjects::equals(javaRaw(this->type), "Rotate") || JavaObjects::equals(javaRaw(this->type), "RotateTowardPosition") || JavaObjects::equals(javaRaw(this->type), "TourneVersPos") || JavaObjects::equals(javaRaw(this->type), "TourneVers") || JavaObjects::equals(javaRaw(this->type), "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || JavaObjects::equals(javaRaw(this->type), "RotateTowardAngle") || JavaObjects::equals(javaRaw(this->type), "TiledUnitsBar::TiledUnitsBar::SetValue") || JavaObjects::equals(javaRaw(this->type), "TiledSpriteObject::Width") || JavaObjects::equals(javaRaw(this->type), "TiledSpriteObject::SetOpacity") || JavaObjects::equals(javaRaw(this->type), "TiledSpriteObject::XOffset") || JavaObjects::equals(javaRaw(this->type), "TiledSpriteObject::YOffset") || JavaObjects::equals(javaRaw(this->type), "SeparateFromObjects") || JavaObjects::equals(javaRaw(this->type), "AddForceTowardPosition") || JavaObjects::equals(javaRaw(this->type), "PathfindingBehavior::MaxSpeed") || JavaObjects::equals(javaRaw(this->type), "PathfindingBehavior::SetDestination") || JavaObjects::equals(javaRaw(this->type), "NavMeshPathfinding::MoveTo") || JavaObjects::equals(javaRaw(this->type), "CharacterMovement::ChooseAnimationDirection") || JavaObjects::equals(javaRaw(this->type), "DrawPathfinding::DrawPathfinding::DrawPathfinding") || JavaObjects::equals(javaRaw(this->type), "SetAngle") || JavaObjects::equals(javaRaw(this->type), "ChangeDirection") || JavaObjects::equals(javaRaw(this->type), "Arreter") || JavaObjects::equals(javaRaw(this->type), "ClearForces") || JavaObjects::equals(javaRaw(this->type), "ChangeSprite") || JavaObjects::equals(javaRaw(this->type), "ChangeAnimation") || JavaObjects::equals(javaRaw(this->type), "SetAnimationName") || JavaObjects::equals(javaRaw(this->type), "AnimatableCapability::AnimatableBehavior::SetIndex"));;
    

    int32_t end = (JavaTemps(), javaHere(this->selection)->size());;
    



        
                        for (
    this->selected= 0; this->selected < end; this->selected++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(this->selection)->get(javaRaw(this->selected))));;
    

                        if(action)
                        
                                    {
                                    
                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->buttonFilter)) && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->buttonInverted)); return javaOrdered1 == this->buttonMatches(javaRaw(layer), javaRaw(this->buttonFilter)); }()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), this->matchesNumbers(JavaTemps().keep(javaHere(layer)->gdObject)) && this->matchesStrings(JavaTemps().keep(javaHere(layer)->gdObject)) && this->matchesCaptions(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), this->change(javaRaw(layer)));
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), this->pointerFilter && ![&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->overPointer(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
                             else 
                        if((JavaTemps(), this->inverted != this->test(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), this->pick(picked, javaRaw(layer)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return action;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::test(GDGameLayer* layer) -> bool{

                        if((JavaTemps(), JavaObjects::equals("GamepadTester::GamepadTester::PlayerId", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->gamepadTester.javaLength() > 0 && this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gamepadTester[0]))->player), 1));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ResizableCapability::ResizableBehavior::Width", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(layer)->strokeSurface == GDStrokeSurface::EMPTY
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width)
                                :

                            javaHere(JavaTemps().keep(javaHere(layer)->strokeSurface))->width()), 2));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ResizableCapability::ResizableBehavior::Height", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(layer)->strokeSurface == GDStrokeSurface::EMPTY
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)
                                :

                            javaHere(JavaTemps().keep(javaHere(layer)->strokeSurface))->height()), 2));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "PathPainter::PathPainter::")))
                        
                                    {
                                    
                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDFieldPath*> path = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->get(javaRaw(layer))));;
    

    double x = (JavaTemps(), this->number("CursorX()"));;
    

    double y = (JavaTemps(), this->number("CursorY()"));;
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->frameIndex())); return javaHere(path)->step(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->pointerDown("Left")), x, y); }()))
                        
                                    {
                                    (JavaTemps(), javaHere(path)->display(javaRaw(layer), x, y));
    

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::HasIntersectionWithBall")))
                        
                                    {
                                    
    JavaFin<ArrayList<GDGameLayer*>*> fields = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(fields)));
    

                        for (JavaFin<GDGameLayer*> field : javaRange([&] { return javaIterable(javaRaw(fields)); }))
                            {

                        if((JavaTemps(), !javaHere(field)->isDestroyed() && javaHere(path)->intersects(JavaTemps().keep(javaHere(field)->field), x, y)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(path)->condition(javaRaw(this->type)));;

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "PlayingCard::PlayingCard::Check")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->checkCard(javaRaw(layer), javaRaw(this->type), std::move(javaOrdered1), JavaTemps().keep(this->p(2))); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ObjectStack::ObjectStack::CheckHeight", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->stack(javaRaw(layer))))->size())); return javaOrdered1 == this->n(2); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->contains(std::move(javaOrdered1), JavaTemps().keep(this->n(3))); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->valueAt(std::move(javaOrdered1_1), JavaTemps().keep(this->n(3))); }())); return javaOrdered1 > this->n(4); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->fillOutside())); return javaOrdered1 == this->copySetting(2); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ToggleSwitch::ToggleSwitch::IsChecked", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->control()))->checked());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->justSwitched(javaRaw(layer), JavaTemps().keep(javaHere(this->state)->checked(javaRaw(layer)))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PanelSpriteButton::PanelSpriteButton::IsActivated", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->enabled(javaRaw(layer), "ButtonFSM"));;

                                    }
                                

                        if((JavaTemps(), (JavaString::startsWith(javaRaw(this->type), "ButtonStates::ButtonFSM::") || JavaString::startsWith(javaRaw(this->type), "PanelSpriteButton::PanelSpriteButton::")) && (JavaString::endsWith(javaRaw(this->type), "::IsIdle") || JavaString::endsWith(javaRaw(this->type), "::IsClicked") || JavaString::endsWith(javaRaw(this->type), "::IsPressed") || JavaString::endsWith(javaRaw(this->type), "::IsPressedOutside") || JavaString::endsWith(javaRaw(this->type), "::IsHovered"))))
                        
                                    {
                                    
    std::string buttonBehavior = (JavaTemps(), JavaString::startsWith(javaRaw(this->type), "PanelSpriteButton::")
                        ?
                                "ButtonFSM"
                                :

                            this->p(1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->enabled(javaRaw(layer), buttonBehavior) && this->buttonMatches(javaRaw(layer), javaRaw(this->type)));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->spawner(javaRaw(layer))))->spawned);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->checked(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->justSwitched(javaRaw(layer), true));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->justSwitched(javaRaw(layer), false));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->isVisible() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->hovered(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DraggablePhysics::DraggablePhysics::IsBeingDragged", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->dragging(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MultitouchJoystick::MultitouchJoystick::IsPressed", javaRaw(this->type)) || JavaObjects::equals("MultitouchJoystick::MultitouchButton::IsPressed", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->pressing(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MultitouchJoystick::MultitouchButton::IsReleased", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->clicked(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ObjectStack::ObjectStack::Height", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->stack(javaRaw(layer))))->size()), 2));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ObjectStack::ObjectStack::IsEmpty", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(javaHere(this->state)->stack(javaRaw(layer)))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ObjectStack::Contains", javaRaw(this->type)) || JavaObjects::equals("ObjectStack::ContainsAt", javaRaw(this->type)) || JavaObjects::equals("ObjectStack::HasOnTop", javaRaw(this->type)) || JavaObjects::equals("ObjectStack::ContainsBetween", javaRaw(this->type))))
                        
                                    {
                                    
    JavaFin<ArrayList<GDGameLayer*>*> owners = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(owners)));
    

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->context)); }))
                            {

                        if((JavaTemps(), candidate != 
                                    nullptr
                                 && owners->contains(javaRaw(candidate))))
                        
                                    {
                                    (JavaTemps(), owners->clear());
    
(JavaTemps(), owners->add(javaRaw(candidate)));
    
break;

                    

                                    }
                                
}


    bool interval = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "ObjectStack::ContainsBetween"));;
    

    bool at = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "ObjectStack::ContainsAt"));;
    

    int32_t low = (JavaTemps(), interval || at
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(this->n(4)))
                                :

                            0);;
    

    int32_t high = (JavaTemps(), interval
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(this->n(5)))
                                :

                            (at
                        ?
                                low
                                :

                            javaRaw(Integer.MAX_VALUE)));;
    

                        for (JavaFin<GDGameLayer*> owner : javaRange([&] { return javaIterable(javaRaw(owners)); }))
                            {

    JavaFin<ArrayList<GDGameLayer*>*> stack = (JavaTemps(), javaFresh(javaHere(this->state)->stack(javaRaw(owner))));;
    

    int32_t position = (JavaTemps(), stack->indexOf(javaRaw(layer)));;
    

                        if(position < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "ObjectStack::HasOnTop")))
                        
                                    {
                                    
                        if((JavaTemps(), position == stack->size() -1))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                                    }
                                
                             else 
                        if(position >= low && position <= high)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ThreeDFlip::ThreeDFlip::IsFlipped", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->flipped(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("AdvancedJump::AdvancedJump::CanCoyoteJump", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->canCoyoteJump(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("AbilityBar::AbilityBar::WasTriggered", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->abilities))->triggered(JavaTemps().keep(this->s(1))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ScoreCounter::ScoreCounter::Score", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(layer)->score()), 1));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Swipe::Swipe::IsDone")))
                        
                                    {
                                    
    JavaFin<GDInstructionState::Swipe*> gesture = (JavaTemps(), javaFresh(javaHere(this->state)->objectSwipe));;
    
(JavaTemps(), gesture->enabled_= true);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(gesture->endFrame)); return javaOrdered1 == javaHere(this->state)->frameIndex(); }() && gesture->end -gesture->start <= this->swipeSeconds *1000 && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(gesture->measure("Length"))); return javaOrdered1 >= this->swipeDistance; }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", javaRaw(this->type)) && javaHere(this->state)->hasViewControl(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->draggingControl(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "RectangleMovement::RectangleMovement::Is")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::matches(JavaTemps().keep(javaHere(layer)->rectanglePath), JavaTemps().keep(JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), ':') +1)))));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "Flash::Flash") && JavaString::endsWith(javaRaw(this->type), "::IsFlashing")))
                        
                                    {
                                    
    std::string kind = (JavaTemps(), JavaString::substring(javaRaw(this->type), 7, JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::"))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->flash(javaRaw(layer), JavaTemps().keep(this->p(1)), kind, 0.1)))->running());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "CurvedMovement::SpeedPathMovement::Speed")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->curves))->speed(javaRaw(layer))), 2));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Player::PlayerBehavior::CanPutBomb")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->canPutBomb(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), javaHere(this->behaviorExpressions)->containsKey(javaRaw(this->type))))
                        
                                    {
                                    
    JavaFin<GDNode*> node = (JavaTemps(), javaFresh(javaHere(this->behaviorExpressions)->get(javaRaw(this->type))));;
    

    JavaArray<Object*> args = (JavaTemps(), JavaArray<Object*>(JavaTemps().keep(this->parameters.javaLength() +1)));;
    
(JavaTemps(), args[1]= javaFresh(JavaBoxes::toObject(javaRaw(layer))));
    
(JavaTemps(), args[2]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->p(1)))));
    

    JavaFin<ArrayList<GDGameLayer*>*> others = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    



        
                        for (
    int32_t p = 2;(JavaTemps(), p < this->parameters.javaLength()); p++)
        {
(JavaTemps(), this->collect(JavaTemps().keep(this->p(p)), javaRaw(others)));
    
(JavaTemps(), args[p +1]= javaFresh(JavaString::isEmpty(javaRaw(others))
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(this->s(p)))
                                :

                            JavaBoxes::toObject(JavaTemps().keep(others->get(int32_t(0))))));
    
}

(JavaTemps(), javaHere(node)->processExtensionParams(args, JavaTemps().keep((JavaArray<int32_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<int64_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<float>(JavaTemps().keep(args.javaLength()))))));
    

    JavaFin<Object*> result = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(node)->getReturnValue()))));;
    

                        if(
                                    (JavaTemps(), (dynamic_cast<const JavaStringObject*>(javaRaw(result)) != nullptr)
                                 && this->parameters.javaLength() >= 4))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(JavaTemps().keep((JavaBoxes::unbox<std::string>(javaRaw(result)))), JavaTemps().keep(this->s(3))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(2)), int32_t(0)); }());;

                                    }
                                

                        if(
                                    (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(result)) != nullptr)
                                 && this->parameters.javaLength() >= 4 && (JavaObjects::equals("=", JavaTemps().keep(this->p(2))) || JavaObjects::equals("!=", JavaTemps().keep(this->p(2))) || JavaString::startsWith(JavaTemps().keep(this->p(2)), "<") || JavaString::startsWith(JavaTemps().keep(this->p(2)), ">"))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(JavaBoxes::value<double>(javaRaw((result)))), 2));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), javaRaw(result)));;

                                    }
                                



        switch ((JavaTemps(), JavaString::switchIndex(javaRaw(this->type), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"Tween::Exists", "Tween::HasFinished", "Tween::IsPlaying", "CompareObjectTimer", "AnimatableCapability::AnimatableBehavior::Index", "OpacityCapability::OpacityBehavior::Value", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way", "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround", "TopDownMovementBehavior::IsMoving", "Distance", "ZOrder", "Plan", "TileMap::TilemapJsonFile", "TileMap::DisplayMode", "TileMap::LayerIndex", "Sprite", "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround", "PathfindingBehavior::Speed", "BehaviorActivated", "CharacterMovement::IsMoving", "NavMeshPathfinding::DestinationReached", "NavMeshPathfinding::PathFound", "Physics2::IsSleeping", "Physics2::JointFirstObject", "PathfindingBehavior::PathFound", "ScalableCapability::ScalableBehavior::X", "ScalableCapability::ScalableBehavior::Y", "ResizableCapability::ResizableBehavior::Width", "ResizableCapability::ResizableBehavior::Height", "ScaleWidth", "BBText::IsWrappingWidth", "Video::ToggleRequested", "Video::WasPlaying", "Video::WasPaused", "Video::Play", "Video::Pause", "Video::Mute", "Video::Loop", "Video::Volume", "Video::CurrentTime", "Opacity", "CompareOpacity", "TextObject::Opacity", "PosX", "PosY", "ObjectVariableChildCount", "BooleanObjectVariable", "ObjectVariableAsBoolean", "TextInput::TextInputObject::IsInputSubmitted", "TextInput::TextInputObject::Focused", "CompareObjectText", "TextInput::TextInputObject::Text", "TextContainerCapability::TextContainerBehavior::Value", "VarObjet", "NumberObjectVariable", "StringObjectVariable", "IsEffectEnabled", "Checkbox::Checkbox::IsChecked", "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged", "LevelSelector::LevelSelector::IsAnyLevelChosen", "TopDownMovementBehavior::XVelocity", "TopDownMovementBehavior::YVelocity", "Visible", "Invisible", "Arret", "Animation", "PlatformBehavior::CanJump", "PlatformBehavior::IsJumping", "Turret::Turret::IsMoving", "PlatformBehavior::IsMoving", "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle", "PlatformBehavior::IsFalling", "PlatformBehavior::IsOnLadder", "PlatformBehavior::IsOnFloor", "PanelSpriteButton::PanelSpriteButton::IsClicked", "ButtonStates::ButtonFSM::IsClicked", "ObjectTimerPaused", "ObjectTimer", "ButtonStates::ButtonFSM::IsHovered", "PanelSpriteButton::PanelSpriteButton::IsPressed", "ButtonStates::ButtonFSM::IsPressed", "FlippableCapability::FlippableBehavior::FlippedX", "FlippableCapability::FlippableBehavior::FlippedY", "HasNoForces", "DraggableBehavior::Dragged", "CancellableDraggable::CancellableDraggable::DraggingIsCancelled", "DraggableBehavior::Dropped", "Physics2::IsStatic", "Physics2::LinearVelocityLength", "Physics2::CollisionStarted", "Physics2::Collision", "CollisionPoint", "SpineObject::SpineObject::Animation", "AnimatableCapability::AnimatableBehavior::Name", "AnimationName", "SourisSurObjet", "IsCursorOnObject", "AnimatableCapability::AnimatableBehavior::HasAnimationEnded", "AnimationEnded", "AnimationEnded2", "AngleOfDisplacement", "IsTotalForceAngleAround"}; return labels; }))) {
            case 0 /* Tween::Exists */:  case 1 /* Tween::HasFinished */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->finished(javaRaw(layer), JavaTemps().keep(this->s(2))));;
}
case 2 /* Tween::IsPlaying */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->playing(javaRaw(layer), JavaTemps().keep(this->s(2))));;
}
case 3 /* CompareObjectTimer */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(this->state)->objectSeconds(javaRaw(layer), JavaTemps().keep(this->s(1)))), 2));;
}
case 4 /* AnimatableCapability::AnimatableBehavior::Index */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->animation), 2));;
}
case 5 /* OpacityCapability::OpacityBehavior::Value */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->opacity), 2));;
}
case 6 /* SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way */:  case 7 /* SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way */: {
                        if((JavaTemps(), !((dynamic_cast<const SoftJoystickInterface*>(javaRaw(anyType)) != nullptr)) || !javaHere(this->state)->pointerDown()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<SoftJoystickInterface*> stick = (JavaTemps(), javaFresh(javaCast<SoftJoystickInterface*>(javaRaw(anyType))));;
    

                        if((JavaTemps(), !javaHere(this->state)->hasPointer(JavaTemps().keep(stick->getId()))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double stickX = (JavaTemps(), stick->StickForceX());;
    

    double stickY = (JavaTemps(), stick->StickForceY());;
    

                        if((JavaTemps(), Math::max(JavaTemps().keep(Math::abs(stickX)), JavaTemps().keep(Math::abs(stickY))) < 0.1))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "8Way")))
                        
                                    {
                                    
    std::string vertical = (JavaTemps(), Math::abs(stickY) > 0.4142 *Math::abs(stickX)
                        ?
                                (stickY < 0
                        ?
                                "Down"
                                :

                            "Up")
                                :

                            "");;
    

    std::string horizontal = (JavaTemps(), Math::abs(stickX) > 0.4142 *Math::abs(stickY)
                        ?
                                (stickX < 0
                        ?
                                "Left"
                                :

                            "Right")
                                :

                            "");;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::equalsIgnoreCase(JavaTemps().keep((JavaString::valueOf(vertical) +JavaString::valueOf(horizontal))), JavaTemps().keep(this->s(1))));;

                                    }
                                

    std::string pushed = (JavaTemps(), Math::abs(stickX) > Math::abs(stickY)
                        ?
                                (stickX < 0
                        ?
                                "Left"
                                :

                            "Right")
                                :

                            (stickY < 0
                        ?
                                "Down"
                                :

                            "Up"));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::equalsIgnoreCase(pushed, JavaTemps().keep(this->s(1))));;
}
case 8 /* TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->movingAround(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->n(3))); }());;
}
case 9 /* TopDownMovementBehavior::IsMoving */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->moving(javaRaw(layer)) || javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityXBasicDecimalP()))->getUnscaled() != 0 || javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityYBasicDecimalP()))->getUnscaled() != 0);
}
case 10 /* Distance */: {
    JavaFin<ArrayList<GDGameLayer*>*> distanceTargets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(distanceTargets)));
    

    double limit = (JavaTemps(), this->n(2));;
    

                        for (JavaFin<GDGameLayer*> otherLayer : javaRange([&] { return javaIterable(javaRaw(distanceTargets)); }))
                            {

                        if((JavaTemps(), layer != otherLayer && !otherLayer->isDestroyed() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(otherLayer->gdObject))->CenterX())); return javaOrdered1_1 -javaHere(anyType)->CenterX(); }())); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(otherLayer->gdObject))->CenterY())); return javaOrdered1_1 -javaHere(anyType)->CenterY(); }())); }() < limit))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}
case 11 /* ZOrder */:  case 12 /* Plan */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->zOrder -javaHere(anyType)->placementDepthBase), 1));;
}
case 13 /* TileMap::TilemapJsonFile */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->tiledScene))->file), JavaTemps().keep(this->p(1))));;
}
case 14 /* TileMap::DisplayMode */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->tiledScene))->mode), JavaTemps().keep(this->s(1))));;
}
case 15 /* TileMap::LayerIndex */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->tiledScene))->index), 1));;
}
case 16 /* Sprite */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getIndexedAnimationInterface()))->getFrame()), 1));;
}
case 17 /* PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->paths))->movingAround(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->n(3))); }());;
}
case 18 /* PathfindingBehavior::Speed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->paths))->speed(javaRaw(layer))), 2));;
}
case 19 /* BehaviorActivated */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->enabled(javaRaw(layer), JavaTemps().keep(this->p(1))));;
}
case 20 /* CharacterMovement::IsMoving */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->moving(javaRaw(layer)) || javaHere(this->state)->enabled(javaRaw(layer), JavaTemps().keep(this->p(2))) && javaHere(JavaTemps().keep(javaHere(this->state)->navigation))->distanceSquared(javaRaw(layer)) > 9);
}
case 21 /* NavMeshPathfinding::DestinationReached */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->navigation))->reached(javaRaw(layer)));;
}
case 22 /* NavMeshPathfinding::PathFound */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->navigation))->found(javaRaw(layer)));;
}
case 23 /* Physics2::IsSleeping */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->sleeping(javaRaw(layer)));;
}
case 24 /* Physics2::JointFirstObject */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->firstJointBody(javaRaw(layer), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))));;
}
case 25 /* PathfindingBehavior::PathFound */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->paths))->found(javaRaw(layer)));;
}
case 26 /* ScalableCapability::ScalableBehavior::X */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->scaleX), 2));;
}
case 27 /* ScalableCapability::ScalableBehavior::Y */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->scaleY), 2));;
}
case 28 /* ResizableCapability::ResizableBehavior::Width */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->width), 2));;
}
case 29 /* ResizableCapability::ResizableBehavior::Height */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->height), 2));;
}
case 30 /* ScaleWidth */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->scaleX), 1));;
}
case 31 /* BBText::IsWrappingWidth */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->wrap), 1));;
}
case 32 /* Video::ToggleRequested */: 

                            {
                            
                        if((JavaTemps(), ![&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->overPointer(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->toggleRequested(false));;

                                    }
                                

                        if((JavaTemps(), javaHere(this->state)->held("Space")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->toggleRequested(true));;

                                    }
                                

                        if((JavaTemps(), !javaHere(this->state)->pointerReleased("Left")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->toggleRequested(false));;

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> videoControls = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(videoControls)));
    

                        for (JavaFin<GDGameLayer*> button : javaRange([&] { return javaIterable(javaRaw(videoControls)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->clicked(javaRaw(button))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->toggleRequested(true));;

                                    }
                                
}

(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(videoControls)));
    

                        for (JavaFin<GDGameLayer*> control : javaRange([&] { return javaIterable(javaRaw(videoControls)); }))
                            {

                        if((JavaTemps(), javaHere(this->state)->clicked(javaRaw(control))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->toggleRequested(false));;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->toggleRequested(JavaTemps().keep(javaHere(this->state)->clicked(javaRaw(layer)))));;

                            }
                    

case 33 /* Video::WasPlaying */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->wasPlaying());;
}
case 34 /* Video::WasPaused */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!javaHere(JavaTemps().keep(javaHere(anyType)->video))->wasPlaying());;
}
case 35 /* Video::Play */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->playing());;
}
case 36 /* Video::Pause */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!javaHere(JavaTemps().keep(javaHere(anyType)->video))->playing());;
}
case 37 /* Video::Mute */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->muted());;
}
case 38 /* Video::Loop */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->looping());;
}
case 39 /* Video::Volume */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->volume()), 1));;
}
case 40 /* Video::CurrentTime */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->time()), 1));;
}
case 41 /* Opacity */:  case 42 /* CompareOpacity */:  case 43 /* TextObject::Opacity */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->opacity), 1));;
}
case 44 /* PosX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->X()), 1));;
}
case 45 /* PosY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->Y()), 1));;
}
case 46 /* ObjectVariableChildCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(this->variables)->count(javaRaw(anyType), JavaTemps().keep(this->structurePath(JavaTemps().keep(this->p(1)))))), 2));;
}
case 47 /* BooleanObjectVariable */: {
    std::string booleanPath = (JavaTemps(), JavaString::contains(JavaTemps().keep(this->p(1)), "[")
                        ?
                                this->structurePath(JavaTemps().keep(this->p(1)))
                                :

                            this->p(1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((javaHere(this->variables)->has(javaRaw(anyType), booleanPath) && JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->variables)->get(javaRaw(anyType), booleanPath)))))); return javaOrdered1 == Boolean::parseBoolean(JavaTemps().keep(this->p(2))); }());
}
case 48 /* ObjectVariableAsBoolean */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->variables)->get(javaRaw(anyType), JavaTemps().keep(this->p(1))))))); return javaOrdered1 == Boolean::parseBoolean(JavaTemps().keep(this->p(2))); }());
}
case 49 /* TextInput::TextInputObject::IsInputSubmitted */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->isSubmitted(javaRaw(layer)));;
}
case 50 /* TextInput::TextInputObject::Focused */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getDimensionalBehavior()))->getAnimationBehavior()))->hasFocus());;
}
case 51 /* CompareObjectText */:  case 52 /* TextInput::TextInputObject::Text */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(layer)->Text())); return JavaString::compareTo(std::move(javaOrdered1_1), JavaTemps().keep(this->s(2))); }())); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(1)), int32_t(0)); }());;
}
case 53 /* TextContainerCapability::TextContainerBehavior::Value */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(layer)->Text())); return JavaString::compareTo(std::move(javaOrdered1_1), JavaTemps().keep(this->s(3))); }())); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(2)), int32_t(0)); }());;
}
case 54 /* VarObjet */: {
                        if((JavaTemps(), JavaString::contains(JavaTemps().keep(this->p(3)), ".Variable(") || 
                                    (dynamic_cast<const JavaStringObject*>(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(anyType), JavaTemps().keep(this->p(1))))) != nullptr))
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(this->numericVariable(javaRaw(anyType), JavaTemps().keep(this->p(1)))), 2));;

                                    }
                                
}
case 55 /* NumberObjectVariable */: {
    JavaFin<Object*> objectNumber = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(anyType), JavaTemps().keep(this->p(1)))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(
                                        JavaTemps().keep((dynamic_cast<const JavaNumber*>(javaRaw(objectNumber)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<double>(javaRaw((objectNumber)))
                                :

                            0), 2));;
}
case 56 /* StringObjectVariable */: {
    std::string value = (JavaTemps(), javaHere(this->variables)->has(javaRaw(anyType), JavaTemps().keep(this->p(1)))
                        ?
                                JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(anyType), JavaTemps().keep(this->p(1)))))
                                :

                            "");;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(javaRaw(value), JavaTemps().keep(this->s(3))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(2)), int32_t(0)); }());;
}
case 57 /* IsEffectEnabled */: {
    std::string effect = (JavaTemps(), this->s(1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->hasEffect(effect) && !JavaObjects::equals("false", JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->effects(javaRaw(layer))))->get(effect))));
}
case 58 /* Checkbox::Checkbox::IsChecked */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->control()))->checked());;
}
case 59 /* PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->enabled(javaRaw(layer), "PanelSpriteSlider") && javaHere(this->state)->pressing(javaRaw(layer)));
}
case 60 /* LevelSelector::LevelSelector::IsAnyLevelChosen */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->selector))->chosen > 0);
}
case 61 /* TopDownMovementBehavior::XVelocity */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->velocity(javaRaw(layer), true)), 2));;
}
case 62 /* TopDownMovementBehavior::YVelocity */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->velocity(javaRaw(layer), false)), 2));;
}
case 63 /* Visible */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->isVisible());;
}
case 64 /* Invisible */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!javaHere(layer)->isVisible());;
}
case 65 /* Arret */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityXBasicDecimalP()))->getUnscaled() == 0 && javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityYBasicDecimalP()))->getUnscaled() == 0 && javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityZBasicDecimalP()))->getUnscaled() == 0);
}
case 66 /* Animation */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(javaHere(anyType)->animation), 1));;
}
case 67 /* PlatformBehavior::CanJump */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->canJump(javaRaw(layer)));;
}
case 68 /* PlatformBehavior::IsJumping */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->jumping(javaRaw(layer)));;
}
case 69 /* Turret::Turret::IsMoving */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(JavaTemps().keep(this->p(1)))))->moving());;
}
case 70 /* PlatformBehavior::IsMoving */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->moving(javaRaw(layer)));;
}
case 71 /* PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->movingEvenALittle(javaRaw(layer)));;
}
case 72 /* PlatformBehavior::IsFalling */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->falling(javaRaw(layer)));;
}
case 73 /* PlatformBehavior::IsOnLadder */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->onLadder(javaRaw(layer)));;
}
case 74 /* PlatformBehavior::IsOnFloor */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->grounded(javaRaw(layer)));;
}
case 75 /* PanelSpriteButton::PanelSpriteButton::IsClicked */:  case 76 /* ButtonStates::ButtonFSM::IsClicked */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->clicked(javaRaw(layer)));;
}
case 77 /* ObjectTimerPaused */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->objectTimerPaused(javaRaw(layer), JavaTemps().keep(this->s(1))));;
}
case 78 /* ObjectTimer */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(this->state)->objectTimerReached(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());;
}
case 79 /* ButtonStates::ButtonFSM::IsHovered */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->hovered(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());;
}
case 80 /* PanelSpriteButton::PanelSpriteButton::IsPressed */:  case 81 /* ButtonStates::ButtonFSM::IsPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->pressing(javaRaw(layer)));;
}
case 82 /* FlippableCapability::FlippableBehavior::FlippedX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->scaleX < 0);
}
case 83 /* FlippableCapability::FlippableBehavior::FlippedY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->scaleY < 0);
}
case 84 /* HasNoForces */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->speed(javaRaw(layer)) == 0 && javaHere(layer)->isMovingX() == 0 && javaHere(layer)->isMovingY() == 0);
}
case 85 /* DraggableBehavior::Dragged */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->dragging(javaRaw(layer), JavaTemps().keep(this->p(1))));;
}
case 86 /* CancellableDraggable::CancellableDraggable::DraggingIsCancelled */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->dragCancelled(javaRaw(layer)));;
}
case 87 /* DraggableBehavior::Dropped */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->dropped(javaRaw(layer)));;
}
case 88 /* Physics2::IsStatic */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->stationary(javaRaw(layer)));;
}
case 89 /* Physics2::LinearVelocityLength */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), true))); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), false))); }()), 2));;
}
case 90 /* Physics2::CollisionStarted */:  case 91 /* Physics2::Collision */: {
    JavaFin<ArrayList<GDGameLayer*>*> colliders = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(colliders)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->touching(javaRaw(layer), javaRaw(colliders), JavaTemps().keep(JavaObjects::equals("Physics2::CollisionStarted", javaRaw(this->type)))));;
}
case 92 /* CollisionPoint */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(1))); return javaOrdered1_1 +this->originX *Math::abs(JavaTemps().keep(javaHere(anyType)->scaleX)); }())))))); return javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->contains(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered1_1 +this->originY *Math::abs(JavaTemps().keep(javaHere(anyType)->scaleY)); }())))))); }());;
}
case 93 /* SpineObject::SpineObject::Animation */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->animationMixingDuration)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(static_cast<float>(JavaTemps().keep(this->n(2))))); }());;
}
case 94 /* AnimatableCapability::AnimatableBehavior::Name */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(JavaTemps().keep(javaHere(anyType)->getAnimationFromIndex(JavaTemps().keep(javaHere(anyType)->animation))), JavaTemps().keep(this->s(3))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(this->p(2)), int32_t(0)); }());;
}
case 95 /* AnimationName */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return JavaObjects::equals(std::move(javaOrdered1), JavaTemps().keep(javaHere(anyType)->getAnimationFromIndex(JavaTemps().keep(javaHere(anyType)->animation)))); }());;
}
case 96 /* SourisSurObjet */:  case 97 /* IsCursorOnObject */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->hovered(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());;
}
case 98 /* AnimatableCapability::AnimatableBehavior::HasAnimationEnded */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->singleFrameEnded() || javaHere(layer)->hasAnimationEnded());
}
case 99 /* AnimationEnded */:  case 100 /* AnimationEnded2 */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->hasAnimationEnded());;
}
case 101 /* AngleOfDisplacement */:  case 102 /* IsTotalForceAngleAround */: {
    double vx = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityXBasicDecimalP()))->getUnscaled());;
    

    double vy = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityYBasicDecimalP()))->getUnscaled());;
    

    double angle = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->speed(javaRaw(layer)) > 0
                        ?
                                javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->angle(javaRaw(layer))
                                :

                            Math::toDegrees(JavaTemps().keep(Math::atan2(vy, vx))));;
    

                        if((JavaTemps(), JavaObjects::equals("AngleOfDisplacement", javaRaw(this->type))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::abs(JavaTemps().keep(this->n(1) -(angle < 0
                        ?
                                angle +360
                                :

                            angle))))); return javaOrdered1 < this->n(2) /2; }());

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(1))); return GDInstruction::around(angle, std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->matches(JavaTemps().keep(GDInstructionOperands::property(javaRaw(anyType), javaRaw(this->type))), 1));;
}

        }       
        
    
}


    auto GDInstruction::around(double angle, double target, double tolerance) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(JavaTemps().keep(Math::IEEEremainder(angle -target, 360))) <= tolerance);
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::centerPosition(int32_t position, int32_t size, int32_t op) -> int32_t{

    double center = position +size *0.5;;
    

    double value = (JavaTemps(), this->n(op +1));;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(op)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return position +javaNumberCast<int32_t>(javaRaw(value));
}
case 1 /* - */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return position -javaNumberCast<int32_t>(javaRaw(value));
}
case 2 /*  */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaNumberCast<int32_t>((center *value -size *0.5));
}
case 3 /* / */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(value == 0
                        ?
                                position
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep((center /javaDivisor(javaRaw(value)) -size *0.5))));;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return javaNumberCast<int32_t>((value -size *0.5));
}

        }       
        
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::reflect(GDExtensionObjectList* factory) -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(5))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->selection))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    int32_t surface = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->selection)->get(int32_t(0))))->getYP());;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(2))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    



        
                        for (
    this->selected= 0; (JavaTemps(), this->selected < javaHere(this->selection)->size()); this->selected++)
        {

    JavaFin<GDGameLayer*> source = (JavaTemps(), javaFresh(javaHere(this->selection)->get(javaRaw(this->selected))));;
    

                        if((JavaTemps(), javaHere(source)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->reflections))->containsKey(javaRaw(source))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->reflections))->put(javaRaw(source), JavaTemps().keep(JavaNew<HashMap<std::string, GDGameLayer*>>().get())));
    

                                    }
                                

    JavaFin<HashMap<std::string, GDGameLayer*>*> copies = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->reflections))->get(javaRaw(source))));;
    

    std::string target = (JavaTemps(), this->p(1));;
    

    int32_t x = (JavaTemps(), javaHere(source)->getXP());;
    

    int32_t y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(2 *surface -javaHere(source)->getYP() -javaHere(JavaTemps().keep(javaHere(source)->gdObject))->height)); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))); }());;
    

                        if((JavaTemps(), !copies->containsKey(javaRaw(target)) || javaHere(JavaTemps().keep(copies->get(javaRaw(target))))->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), copies->put(javaRaw(target), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); return javaHere(factory)->create(std::move(javaOrdered1), x, y, JavaTemps().keep(this->s(7))); }())));
    

                                    }
                                

    JavaFin<GDGameLayer*> mirror = (JavaTemps(), javaFresh(copies->get(javaRaw(target))));;
    

                        if((JavaTemps(), JavaObjects::equals("yes", JavaTemps().keep(this->p(8))) || JavaObjects::equals("true", JavaTemps().keep(this->p(8)))))
                        
                                    {
                                    (JavaTemps(), mirror->setDestroyed(true));
    
(JavaTemps(), copies->remove(javaRaw(target)));
    


                        continue;
                    

                                    }
                                
(JavaTemps(), mirror->setVisible(JavaTemps().keep(javaHere(source)->isVisible() && y >= [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(source)->getYP())); return javaOrdered1 +this->n(9); }())));
    
(JavaTemps(), mirror->reflect(javaRaw(source), x, y, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::bounce(GDGameLayer* layer) -> void{

    JavaFin<ArrayList<GDGameLayer*>*> obstacles = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(obstacles)));
    

                        for (JavaFin<GDGameLayer*> obstacle : javaRange([&] { return javaIterable(javaRaw(obstacles)); }))
                            {

                        if((JavaTemps(), obstacle == layer || obstacle->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), obstacle->field != GDMarchingField::EMPTY))
                        
                                    {
                                    
    JavaArray<double> shift = (JavaTemps(), JavaArray<double>(2));;
    

                        if((JavaTemps(), !GDInstruction::fieldContact(JavaTemps().keep(obstacle->field), javaRaw(layer), shift)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool horizontal = (JavaTemps(), shift[0] != 0);;
    

    int32_t sign = (JavaTemps(), (horizontal
                        ?
                                javaRaw(shift[0])
                                :

                            javaRaw(shift[1])) < 0
                        ?
                                 -1
                                :

                            1);;
    

                        if(horizontal)
                        
                                    {
                                    
    int64_t value = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityXBasicDecimalP()))->getUnscaled());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityXBasicDecimalP()))->setint(JavaTemps().keep(sign *javaNumberCast<int32_t>(JavaTemps().keep(Math::abs(javaRaw(value)))))));
    

                                    }
                                
                        else {
                            
    int64_t value = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityYBasicDecimalP()))->getUnscaled());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityYBasicDecimalP()))->setint(JavaTemps().keep(sign *javaNumberCast<int32_t>(JavaTemps().keep(Math::abs(javaRaw(value)))))));
    

                        }
                            
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->reflect(javaRaw(layer), horizontal, sign));
    
(JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(javaHere(layer)->getXP() +javaNumberCast<int32_t>(JavaTemps().keep(shift[0]))), JavaTemps().keep(javaHere(layer)->getYP() +javaNumberCast<int32_t>(JavaTemps().keep(shift[1]))), JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->forceAngle= javaHere(layer)->linearVelocityAngle(); }());
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(obstacle->gdObject))->orbitSurface && javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle() == 0 && javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->speed(javaRaw(layer)) > 0 && JavaObjects::equals(javaRaw(this->type), "Bounce::Bounce::BounceOff")))
                        
                                    {
                                    
    JavaArray<double> contact = (JavaTemps(), JavaArray<double>(3));;
    

                        if((JavaTemps(), !GDInstruction::orbitContact(JavaTemps().keep(obstacle->gdObject), JavaTemps().keep(javaHere(layer)->gdObject), contact)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->reflectNormal(javaRaw(layer), JavaTemps().keep(contact[0]), JavaTemps().keep(contact[1])));
    
(JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(javaHere(layer)->getXP() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(contact[0] *contact[2]))))), JavaTemps().keep(javaHere(layer)->getYP() +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(contact[1] *contact[2]))))), JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    

                                    }
                                

    int32_t dx = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(layer)->getX2()), JavaTemps().keep(obstacle->getX2())) -Math::max(JavaTemps().keep(javaHere(layer)->getXP()), JavaTemps().keep(obstacle->getXP())));;
    

    int32_t dy = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(layer)->getY2()), JavaTemps().keep(obstacle->getY2())) -Math::max(JavaTemps().keep(javaHere(layer)->getYP()), JavaTemps().keep(obstacle->getYP())));;
    

                        if(dx < 0 || dy < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool horizontal = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "Horizontally") || (!JavaString::endsWith(javaRaw(this->type), "Vertically") && dx < dy));;
    

    int32_t x = (JavaTemps(), javaHere(layer)->getXP());;
    

    int32_t y = (JavaTemps(), javaHere(layer)->getYP());;
    

                        if(horizontal)
                        
                                    {
                                    
    int32_t sign = (JavaTemps(), x +javaHere(layer)->getX2() < obstacle->getXP() +obstacle->getX2()
                        ?
                                 -1
                                :

                            1);;
    

    int64_t value = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityXBasicDecimalP()))->getUnscaled());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityXBasicDecimalP()))->setint(JavaTemps().keep(sign *javaNumberCast<int32_t>(JavaTemps().keep(Math::abs(javaRaw(value)))))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->reflect(javaRaw(layer), true, sign));
    
(JavaTemps(), javaHere(layer)->setPosition(x +sign *(dx +1), y, JavaTemps().keep(javaHere(layer)->getZP())));
    

                                    }
                                
                        else {
                            
    int32_t sign = (JavaTemps(), y +javaHere(layer)->getY2() < obstacle->getYP() +obstacle->getY2()
                        ?
                                 -1
                                :

                            1);;
    

    int64_t value = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityYBasicDecimalP()))->getUnscaled());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getVelocityProperties()))->getVelocityYBasicDecimalP()))->setint(JavaTemps().keep(sign *javaNumberCast<int32_t>(JavaTemps().keep(Math::abs(javaRaw(value)))))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->reflect(javaRaw(layer), false, sign));
    
(JavaTemps(), javaHere(layer)->setPosition(x, y +sign *(dy +1), JavaTemps().keep(javaHere(layer)->getZP())));
    

                        }
                            
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->forceAngle= javaHere(layer)->linearVelocityAngle(); }());
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::speedValue(double current, int32_t operator_) -> double{

    double operand = (JavaTemps(), this->n(operator_ +1));;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(operator_)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return current +operand;
}
case 1 /* - */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return current -operand;
}
case 2 /*  */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return current *operand;
}
case 3 /* / */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(operand == 0
                        ?
                                javaRaw(current)
                                :

                            current /javaDivisor(operand));;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return operand;
}

        }       
        
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::spawn(int32_t index, JavaArray<GDGameLayer*> picked, GDExtensionObjectList* target) -> bool{
(JavaTemps(), this->spawnTarget[0]= target);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->execute(index, picked));;
}


    auto GDInstruction::moveStackRange(ArrayList<GDGameLayer*>* destination, int32_t height, ArrayList<GDGameLayer*>* source, int32_t lower, int32_t upper) -> void{

    int32_t first = (JavaTemps(), Math::max(int32_t(0), lower));;
    

    int32_t last = (JavaTemps(), Math::min(upper, JavaTemps().keep(javaHere(source)->size() -1)));;
    

                        if(first > last)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t position = (JavaTemps(), height < 0
                        ?
                                Math::max(int32_t(0), JavaTemps().keep(javaHere(destination)->size() +height))
                                :

                            Math::min(height, JavaTemps().keep(javaHere(destination)->size())));;
    

    JavaFin<ArrayList<GDGameLayer*>*> moved = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>(JavaTemps().keep(javaHere(source)->subList(javaRaw(first), last +1))).get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->subList(javaRaw(first), last +1)))->clear());
    
(JavaTemps(), javaHere(destination)->addAll(JavaTemps().keep(Math::min(position, JavaTemps().keep(javaHere(destination)->size()))), javaRaw(moved)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::change(GDGameLayer* layer) -> void{

                        if((JavaTemps(), javaHere(layer)->strokeSurface != GDStrokeSurface::EMPTY && JavaString::startsWith(javaRaw(this->type), "PrimitiveDrawing::")))
                        
                                    {
                                    
    JavaFin<GDStrokeSurface*> surface = (JavaTemps(), javaFresh(javaHere(layer)->strokeSurface));;
    



        switch ((JavaTemps(), JavaString::switchIndex(javaRaw(this->type), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"PrimitiveDrawing::Drawer::ClearShapes", "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Circle"}; return labels; }))) {
            case 0 /* PrimitiveDrawing::Drawer::ClearShapes */: {(JavaTemps(), javaHere(surface)->clear());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 1 /* PrimitiveDrawing::OutlineColor */:  case 2 /* PrimitiveDrawing::FillColor */: {(JavaTemps(), javaHere(surface)->setColor(JavaTemps().keep(GDRichText::rgb(JavaTemps().keep(this->s(1))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 3 /* PrimitiveDrawing::LineV2 */: 

                            {
                            
    double x = (JavaTemps(), this->n(3));;
    

    double y = (JavaTemps(), this->n(4));;
    

    bool start = (JavaTemps(), javaHere(surface)->width() == 0 && javaHere(this->state)->pressNumber() > 0);;
    

    double priorX = (JavaTemps(), start
                        ?
                                x
                                :

                            this->n(1));;
    

    double priorY = (JavaTemps(), start
                        ?
                                y
                                :

                            this->n(2));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(priorX -javaHere(layer)->getXP())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(priorY -javaHere(layer)->getYP())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(x -javaHere(layer)->getXP())); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(y -javaHere(layer)->getYP())); return javaHere(surface)->stroke(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->n(5))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                            }
                    

case 4 /* PrimitiveDrawing::Circle */: {
    double centerX = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(1))); return javaOrdered1 -javaHere(layer)->getXP(); }());;
    

    double centerY = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered1 -javaHere(layer)->getYP(); }());;
    
(JavaTemps(), javaHere(surface)->stroke(centerX, centerY, centerX, centerY, JavaTemps().keep(2 *this->n(3))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
default: {break;

                    
}

        }       
        
    

                                    }
                                

                        if((JavaTemps(), this->fieldCellWidth > 0 && javaHere(layer)->field == GDMarchingField::EMPTY))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->SceneWindowWidth())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->util)->SceneWindowHeight())); return javaHere(layer)->initField(std::move(javaOrdered1), std::move(javaOrdered2), javaRaw(this->fieldCellWidth), javaRaw(this->fieldCellHeight)); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->setInterpolated(true));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->setFill(255, 255, 255, 255));
    

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(this->type), "Flash::Flash")))
                        
                                    {
                                    
    std::string kind = (JavaTemps(), JavaString::substring(javaRaw(this->type), 7, JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::"))));;
    

    JavaFin<GDFlash*> flash = (JavaTemps(), javaFresh(javaHere(this->state)->flash(javaRaw(layer), JavaTemps().keep(this->p(1)), kind, 0.1)));;
    

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::Stop")))
                        
                                    {
                                    (JavaTemps(), flash->stop(javaRaw(layer), javaRaw(this->state)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::SetHalfPeriodTime")))
                        
                                    {
                                    (JavaTemps(), flash->period(JavaTemps().keep(this->adjusted(JavaTemps().keep(flash->period()), 2))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::Flash")))
                        
                                    {
                                    
    bool opacity = (JavaTemps(), JavaObjects::equals(kind, "FlashOpacity"));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(opacity
                        ?
                                3
                                :

                            2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(JavaObjects::equals(kind, "FlashColor")
                        ?
                                javaHere(this->util)->createTint(JavaTemps().keep(GDInstruction::tintColor(JavaTemps().keep(this->s(3)))))
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(opacity
                        ?
                                this->n(4)
                                :

                            0)); return flash->start(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(JavaObjects::equals(kind, "FlashEffect")
                        ?
                                this->s(3)
                                :

                            "")); }());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        switch ((JavaTemps(), JavaString::switchIndex(javaRaw(this->type), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"PlayingCard::PlayingCard::SetCardId", "GamepadTester::GamepadTester::SetPlayerId", "Player::PlayerBehavior::PutBomb", "Player::PlayerBehavior::AllowToWalkOnBomb", "Player::PlayerBehavior::SeparateFromBomb", "ObjectStack::ObjectStack::MoveInto", "ObjectStack::ObjectStack::AddOnTop", "ObjectStack::ObjectStack::Remove", "ObjectStack::ObjectStack::Clear", "ObjectStack::ObjectStack::Shuffle", "ThreeDFlip::ThreeDFlip::Flip", "ThreeDFlip::ThreeDFlip::FlipToSecond", "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity", "ObjectSpawner::ObjectSpawner::SetSpawnPeriod", "ObjectSpawner::ObjectSpawner::SpawnObject", "FlipX", "FlippableCapability::FlippableBehavior::FlipX", "FlippableCapability::FlippableBehavior::FlipY", "MarchingSquares::MarchingSquaresBehavior::ClearField", "MarchingSquares::MarchingSquaresBehavior::SetCellWidth", "MarchingSquares::MarchingSquaresBehavior::SetCellHeight", "MarchingSquares::MarchingSquaresBehavior::SetFillOutside", "MarchingSquares::MarchingSquaresBehavior::SetThreshold", "MarchingSquares::MarchingSquaresBehavior::MergeField", "MarchingSquares::MarchingSquaresBehavior::TransformField", "MarchingSquares::MarchingSquaresBehavior::FloodFrom", "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom", "Territory::Territory::Initialize", "PathPainter::PathPainter::DrawPathOnField", "PathPainter::PathPainter::Abort", "PathPainter::PathPainter::Reset", "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked", "MarchingSquares::MarchingSquaresBehavior::ClampField", "MarchingSquares::MarchingSquaresBehavior::SetGridValue", "MarchingSquares::MarchingSquaresBehavior::AddHill", "MarchingSquares::MarchingSquaresBehavior::AddLine", "MarchingSquares::MarchingSquaresBehavior::AddDisk", "MarchingSquares::MarchingSquaresBehavior::MaskDisk", "MarchingSquares::MarchingSquaresBehavior::DrawField", "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes", "SnapToGrid::SnapObjectToVirtualGrid", "PrimitiveDrawing::OutlineOpacity", "PrimitiveDrawing::OutlineSize", "PrimitiveDrawing::Rectangle", "PrimitiveDrawing::FillOpacity", "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Line", "PrimitiveDrawing::Circle", "Physics2::AddDistanceJoint", "Physics2::AddRevoluteJointBetweenTwoBodies", "Physics2::AddPrismaticJoint", "Physics2::AddPulleyJoint", "Physics2::AddGearJoint", "Physics2::AddWheelJoint", "Physics2::AddWeldJoint", "Physics2::AddRopeJoint", "Physics2::AddFrictionJoint", "Physics2::AddMotorJoint", "Physics2::AddMouseJoint", "Physics2::AddRevoluteJoint", "Physics2::SetFixedRotation", "Physics2::SetDynamic", "Physics2::SetStatic", "Physics2::LinearVelocityX", "Physics2::LinearVelocityY", "Physics2::LinearVelocityAngle", "Physics2::LinearDamping", "Physics2::ApplyForce", "Physics2::ApplyPolarImpulse", "Physics2::ApplyPolarForce", "Physics2::ApplyTorque", "Physics2::ApplyImpulse", "Physics2::ApplyImpulseTowardPosition", "Physics2::ApplyForceTowardPosition", "ActivateBehavior", "PanelSpriteButton::PanelSpriteButton::Activate", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress", "TileMap::SetAnimationSpeedScale", "TileMap::SetDisplayMode", "TileMap::SetLayerIndex", "TileMap::SetTilemapJsonFile", "TopDownMovementBehavior::IgnoreDefaultControls", "TopDownMovementBehavior::MaxSpeed", "TopDownMovementBehavior::Deceleration", "TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey", "TopDownMovementBehavior::SimulateControl", "AdvancedJump::HorizontalDash::SimulateDashKey", "AdvancedJump::DiveDash::SimulateDiveKey", "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey", "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey", "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey", "PlatformBehavior::SimulateLeftKey", "PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateUpKey", "PlatformBehavior::SimulateDownKey", "PlatformBehavior::SimulateLadderKey", "PlatformBehavior::SimulateJumpKey", "Tween::StopTween", "Tween::TweenBehavior::AddObjectVariableTween3", "Tween::TweenBehavior::AddObjectOpacityTween3", "Tween::TweenBehavior::AddObjectOpacityTween2", "Tween::AddObjectOpacityTween", "Tween::TweenBehavior::AddObjectScaleTween2", "Tween::AddObjectScaleTween", "Tween::AddObjectAngleTween", "Tween::TweenBehavior::AddObjectPositionTween2", "Tween::AddObjectPositionTween", "Tween::TweenBehavior::AddObjectPositionXTween2", "Tween::TweenBehavior::AddObjectPositionYTween2", "Tween::AddObjectPositionXTween", "Tween::AddObjectPositionYTween", "SetCenter", "SetCenterX", "SetCenterY", "PlatformBehavior::MaxSpeed", "SpineObject::SpineObject::SetAnimation", "ChangeAnimationSpeedScale", "AnimatableCapability::AnimatableBehavior::SetSpeedScale", "Show", "Hide", "PauseAnimation", "AnimatableCapability::AnimatableBehavior::PauseAnimation", "PlayAnimation", "AnimatableCapability::AnimatableBehavior::PlayAnimation", "ChangeSprite", "ChangeAnimation", "AnimatableCapability::AnimatableBehavior::SetIndex", "AnimatableCapability::AnimatableBehavior::SetName", "SetAnimationName", "TextContainerCapability::TextContainerBehavior::SetValue", "TextInput::TextInputObject::Focus", "TextInput::TextInputObject::SetText", "TextObject::String", "PlatformBehavior::JumpSpeed", "PlatformBehavior::Gravity", "PlatformBehavior::MaxFallingSpeed", "PlatformBehavior::JumpSustainTime", "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight", "PlatformerTrajectory::PlatformerEvaluator::DrawJump", "PrimitiveDrawing::Drawer::ClearShapes", "PlatformBehavior::SetCanJump", "PlatformBehavior::SimulateControl", "ChangeLayer", "SetXY", "MettreXY", "SetX", "SetY", "MettreX", "MettreY", "VideoAction::Play", "VideoAction::Pause", "VideoAction::Mute", "VideoAction::Loop", "VideoAction::SetVolume", "VideoAction::SetTime", "ModVarObjet", "SetNumberObjectVariable", "Bounce::Bounce::BounceOff", "Bounce::Bounce::BounceOffHorizontally", "Bounce::Bounce::BounceOffVertically", "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue", "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue", "ResourceBar::ResourceBar::SetValue", "AbilityBar::AbilityBar::AddAbility", "AbilityBar::AbilityBar::SetLocked", "AbilityBar::AbilityBar::SetHighlighted", "AbilityBar::AbilityBar::ResetAllCooldowns", "ScoreCounter::ScoreCounter::SetScore", "PanelSpriteButton::PanelSpriteButton::SetLabelText", "TextObject::Text::SetFontSize", "TextObject::Scale", "TextObject::WrappingWidth", "BBText::SetWrappingWidth", "BBText::SetColor", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY", "OrbitingObjects::OrbitingObjectEmitter::SetQuantity", "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed", "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed", "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects", "ScalableCapability::ScalableBehavior::SetY", "ChangeScaleHeight", "ScalableCapability::ScalableBehavior::SetX", "ChangeScaleWidth", "ChangeScale", "LevelSelector::LevelSelector::SetUnlockedLevelCount", "LevelSelector::LevelSelector::SetStarsFromArray", "LevelSelector::LevelSelector::GoToPageOfLevel", "SetZOrder", "ChangePlan", "Health::Health::Hit", "Health::Health::SetHealth", "Turret::Turret::MoveClockwise", "Turret::Turret::MoveCounterClockwise", "Turret::Turret::MoveToward", "Turret::Turret::SetAimingAngleToward", "Turret::Turret::SetAimingAngle", "PutAroundObject", "PutAroundPosition", "MagneticEffect::MagneticEffect::StopAttraction", "MagneticEffect::MagneticEffect::Attraction", "RectangleMovement::RectangleMovement::ToogleClockwise", "RectangleMovement::RectangleMovement::TeleportToCorner", "RectangleMovement::RectangleMovement::SetLeft", "RectangleMovement::RectangleMovement::SetRight", "RectangleMovement::RectangleMovement::SetTop", "RectangleMovement::RectangleMovement::SetBottom", "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration", "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration", "CurvedMovement::SpeedPathMovement::SetPath", "CurvedMovement::SpeedPathMovement::SetPositionOnPath", "CurvedMovement::SpeedPathMovement::AccelarateAt", "TourneVers", "AddForceTowardObject", "AddForceVers", "AddForceAL", "AddForceXY", "Delete", "PauseObjectTimer", "UnPauseObjectTimer", "RemoveObjectTimer", "ResetObjectTimer", "DrawPathfinding::DrawPathfinding::DrawPathfinding", "PathfindingBehavior::MaxSpeed", "CharacterMovement::ChooseAnimationDirection", "NavMeshPathfinding::MoveTo", "PathfindingBehavior::SetDestination", "MultitouchJoystick::MultitouchJoystick::ActivateJoystick", "RotateTowardAngle", "TiledUnitsBar::TiledUnitsBar::SetValue", "TiledSpriteObject::XOffset", "TiledSpriteObject::YOffset", "SeparateFromObjects", "AddForceTowardPosition", "TourneVersPos", "RotateTowardPosition", "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked", "DraggablePhysics::DraggablePhysics::SetMouseButton", "DraggablePhysics::DraggablePhysics::ReleaseDrag", "DraggablePhysics::DraggablePhysics::SetMaxForce", "DraggablePhysics::DraggablePhysics::SetFrequency", "DraggablePhysics::DraggablePhysics::SetDamping", "FaceForward::FaceForward::SetRotationSpeed", "PanelSpriteSlider::PanelSpriteSlider::SetValue", "PanelSpriteSlider::PanelSpriteSlider::Activate", "Checkbox::Checkbox::SetChecked", "DraggableSliderControl::DraggableSliderControl::SetValue", "DraggableSliderControl::DraggableSliderControl::SetValueMax", "BitmapText::SetTint", "BitmapText::BitmapTextObject::SetText", "BehaviorRemapper::RemapForPlatformer::SetCustom", "Recolorizer::SpriteRecolorizer::Recolorize", "Recolorizer::PanelSpriteRecolorizer::Recolorize", "Recolorizer::TiledSpriteRecolorizer::Recolorize", "Recolorizer::SpriteRecolorizer::ResetColor", "Recolorizer::PanelSpriteRecolorizer::ResetColor", "Recolorizer::TiledSpriteRecolorizer::ResetColor", "ChangeColor", "ResizableCapability::ResizableBehavior::SetWidth", "ResizableCapability::ResizableBehavior::SetHeight", "TiledSpriteObject::Width", "OpacityCapability::OpacityBehavior::SetValue", "TiledSpriteObject::SetOpacity", "PanelSpriteButton::PanelSpriteButton::SetOpacity", "BitmapText::BitmapTextObject::SetOpacity", "Opacity", "ScalableCapability::ScalableBehavior::SetValue", "Rotate", "ChangeDirection", "SetAngle", "Arreter", "ClearForces", "SetStringObjectVariable", "CancellableDraggable::CancellableDraggable::CancelLastDragging", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS", "Sticker::Sticker::Unstick", "Sticker::Sticker::Stick", "SetObjectVariableAsBoolean", "SetBooleanObjectVariable", "ToggleObjectVariableAsBoolean", "PushStringToObjectVariable", "ObjectVariableRemoveAt", "PushNumberToObjectVariable"}; return labels; }))) {
            case 0 /* PlayingCard::PlayingCard::SetCardId */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->setCardId(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());
    
break;

                    
}
case 1 /* GamepadTester::GamepadTester::SetPlayerId */: {
    int32_t priorId = (JavaTemps(), javaHere(layer)->gamepadTester.javaLength() == 0
                        ?
                                1
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gamepadTester[0]))->player));;
    

    int32_t playerId = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(priorId, 1))));;
    
(JavaTemps(), javaHere(layer)->gamepadTester= 
                                                {
                                                    JavaTemps().keep(JavaNew<GDGamepadTester>(javaRaw(this->state), playerId, javaRaw(this->testerControls), javaRaw(this->testerWidth), javaRaw(this->testerHeight), javaRaw(this->testerSceneWidth), javaRaw(this->testerSceneHeight)).get())
                                                });
    
(JavaTemps(), javaHere(layer)->setTextGeometry(javaRaw(this->testerWidth), javaRaw(this->testerHeight)));
    
break;

                    
}
case 2 /* Player::PlayerBehavior::PutBomb */: {(JavaTemps(), this->putBomb(javaRaw(layer)));
    
break;

                    
}
case 3 /* Player::PlayerBehavior::AllowToWalkOnBomb */: {(JavaTemps(), this->bombContact(javaRaw(layer), true));
    
break;

                    
}
case 4 /* Player::PlayerBehavior::SeparateFromBomb */: {(JavaTemps(), this->bombContact(javaRaw(layer), false));
    
break;

                    
}
case 5 /* ObjectStack::ObjectStack::MoveInto */: 

                            {
                            
    JavaFin<ArrayList<GDGameLayer*>*> sources = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(3)), javaRaw(sources)));
    

    int32_t height = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))));;
    

    int32_t lower = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(5))));;
    

    int32_t upper = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(6))));;
    

                        for (JavaFin<GDGameLayer*> source : javaRange([&] { return javaIterable(javaRaw(sources)); }))
                            {
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->stack(javaRaw(layer)))); return GDInstruction::moveStackRange(std::move(javaOrdered1), height, JavaTemps().keep(javaHere(this->state)->stack(javaRaw(source))), lower, upper); }());
    
}

break;

                    

                            }
                    

case 6 /* ObjectStack::ObjectStack::AddOnTop */: {
    JavaFin<ArrayList<GDGameLayer*>*> additions = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(additions)));
    

                        if((JavaTemps(), this->newestStackMember && additions->size() > 1))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(additions->subList(int32_t(0), JavaTemps().keep(additions->size() -1))))->clear());
    

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> stack = (JavaTemps(), javaFresh(javaHere(this->state)->stack(javaRaw(layer))));;
    

                        for (JavaFin<GDGameLayer*> addition : javaRange([&] { return javaIterable(javaRaw(additions)); }))
                            {

                        if((JavaTemps(), !stack->contains(javaRaw(addition))))
                        
                                    {
                                    (JavaTemps(), stack->add(javaRaw(addition)));
    

                                    }
                                
}

break;

                    
}
case 7 /* ObjectStack::ObjectStack::Remove */: {
    JavaFin<ArrayList<GDGameLayer*>*> removals = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(removals)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->stack(javaRaw(layer))))->removeAll(javaRaw(removals)));
    
break;

                    
}
case 8 /* ObjectStack::ObjectStack::Clear */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->stack(javaRaw(layer))))->clear());
    
break;

                    
}
case 9 /* ObjectStack::ObjectStack::Shuffle */: 

                            {
                            
    JavaFin<ArrayList<GDGameLayer*>*> cards = (JavaTemps(), javaFresh(javaHere(this->state)->stack(javaRaw(layer))));;
    



        
                        for (
    int32_t i = (JavaTemps(), cards->size() -1);i > 0; i--)
        {

    int32_t otherIndex = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((Math::random() *(i +1)))));;
    

    JavaFin<GDGameLayer*> card = (JavaTemps(), javaFresh(cards->get(i)));;
    
(JavaTemps(), cards->set(i, JavaTemps().keep(cards->get(otherIndex))));
    
(JavaTemps(), cards->set(otherIndex, javaRaw(card)));
    
}

break;

                    

                            }
                    

case 10 /* ThreeDFlip::ThreeDFlip::Flip */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX= javaFresh(-javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX));
    
break;

                    
}
case 11 /* ThreeDFlip::ThreeDFlip::FlipToSecond */: {(JavaTemps(), javaHere(this->state)->flip(javaRaw(layer), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || JavaObjects::equals("true", JavaTemps().keep(this->p(2))))));
    
break;

                    
}
case 12 /* ObjectSpawner::ObjectSpawner::SetSpawnerCapacity */: {
    JavaFin<GDObjectSpawner*> owner = (JavaTemps(), javaFresh(javaHere(this->state)->spawner(javaRaw(layer))));;
    
(JavaTemps(), javaHere(owner)->capacity_= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(owner)->capacity_), 2)))));
    
break;

                    
}
case 13 /* ObjectSpawner::ObjectSpawner::SetSpawnPeriod */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->spawner(javaRaw(layer)))); return javaHere(javaOrdered1)->period_= Math::max(int32_t(0), JavaTemps().keep(this->n(2))); }());
    
break;

                    
}
case 14 /* ObjectSpawner::ObjectSpawner::SpawnObject */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->spawner(javaRaw(layer))))->spawn(javaRaw(this->state), javaRaw(layer), JavaTemps().keep(this->spawnTarget[0])));
    
break;

                    
}
case 15 /* FlipX */: {
    bool legacyFlip = (JavaTemps(), JavaObjects::equals("yes", JavaTemps().keep(this->p(1))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(1))) || Boolean::parseBoolean(JavaTemps().keep(this->p(1))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX= javaFresh(Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX)) *(legacyFlip
                        ?
                                 -1
                                :

                            1)));
    
break;

                    
}
case 16 /* FlippableCapability::FlippableBehavior::FlipX */:  case 17 /* FlippableCapability::FlippableBehavior::FlipY */: {
    bool flip = (JavaTemps(), JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2))));;
    

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "FlipY")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY= javaFresh(Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY)) *(flip
                        ?
                                 -1
                                :

                            1)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX= javaFresh(Math::abs(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX)) *(flip
                        ?
                                 -1
                                :

                            1)));
    

                        }
                            
break;

                    
}
case 18 /* MarchingSquares::MarchingSquaresBehavior::ClearField */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->clear());
    
break;

                    
}
case 19 /* MarchingSquares::MarchingSquaresBehavior::SetCellWidth */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->setCellSize(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->cellHeight())); }());
    
break;

                    
}
case 20 /* MarchingSquares::MarchingSquaresBehavior::SetCellHeight */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->cellWidth())); return javaHere(JavaTemps().keep(javaHere(layer)->field))->setCellSize(std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());
    
break;

                    
}
case 21 /* MarchingSquares::MarchingSquaresBehavior::SetFillOutside */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->setFillOutside(JavaTemps().keep(this->copySetting(2))));
    
break;

                    
}
case 22 /* MarchingSquares::MarchingSquaresBehavior::SetThreshold */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->setThreshold(JavaTemps().keep(this->n(2))));
    
break;

                    
}
case 23 /* MarchingSquares::MarchingSquaresBehavior::MergeField */: 

                            {
                            
    JavaFin<ArrayList<GDGameLayer*>*> fields = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(fields)));
    

    std::string operation = (JavaTemps(), this->s(4));;
    

                        for (JavaVar<GDGameLayer*> field : javaRange([&] { return javaIterable(javaRaw(fields)); }))
                            {

                        if((JavaTemps(), !javaHere(field)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->merge(JavaTemps().keep(javaHere(field)->field), operation));
    

                                    }
                                
}

break;

                    

                            }
                    

case 24 /* MarchingSquares::MarchingSquaresBehavior::TransformField */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->transform(std::move(javaOrdered1), JavaTemps().keep(this->n(3))); }());
    
break;

                    
}
case 25 /* MarchingSquares::MarchingSquaresBehavior::FloodFrom */:  case 26 /* MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(6)))
                        ?
                                0
                                :

                            this->n(6))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->flood(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "::UpsidedownFloodFrom"))); }());
    
break;

                    
}
case 27 /* Territory::Territory::Initialize */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->initializeTerritory(19));
    
break;

                    
}
case 28 /* PathPainter::PathPainter::DrawPathOnField */: 

                            {
                            
                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->containsKey(javaRaw(layer))))
                        
                                    {
                                    break;

                    

                                    }
                                

    JavaFin<ArrayList<GDGameLayer*>*> fields = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(fields)));
    

                        for (JavaVar<GDGameLayer*> field : javaRange([&] { return javaIterable(javaRaw(fields)); }))
                            {

                        if((JavaTemps(), !javaHere(field)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->get(javaRaw(layer))))->deposit(JavaTemps().keep(javaHere(field)->field)));
    

                                    }
                                
}

break;

                    

                            }
                    

case 29 /* PathPainter::PathPainter::Abort */:  case 30 /* PathPainter::PathPainter::Reset */: 

                            {
                            
                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->containsKey(javaRaw(layer))))
                        
                                    {
                                    break;

                    

                                    }
                                

    JavaFin<GDFieldPath*> path = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->get(javaRaw(layer))));;
    

    double cursorX = (JavaTemps(), this->number("CursorX()"));;
    

    double cursorY = (JavaTemps(), this->number("CursorY()"));;
    
(JavaTemps(), javaHere(path)->reset(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "::Reset") && javaHere(this->state)->pointerDown("Left")), cursorX, cursorY));
    
(JavaTemps(), javaHere(path)->display(javaRaw(layer), cursorX, cursorY));
    
break;

                    

                            }
                    

case 31 /* SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked */: {(JavaTemps(), javaHere(this->state)->setSwitch(javaRaw(layer), JavaTemps().keep(!javaHere(this->state)->checked(javaRaw(layer)))));
    
break;

                    
}
case 32 /* MarchingSquares::MarchingSquaresBehavior::ClampField */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->clamp(std::move(javaOrdered1), JavaTemps().keep(this->n(3))); }());
    
break;

                    
}
case 33 /* MarchingSquares::MarchingSquaresBehavior::SetGridValue */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->setGridValue(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(4))); }());
    
break;

                    
}
case 34 /* MarchingSquares::MarchingSquaresBehavior::AddHill */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(6))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->n(7))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->hill(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(this->s(8))); }());
    
break;

                    
}
case 35 /* MarchingSquares::MarchingSquaresBehavior::AddLine */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(6))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->stroke(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->n(7)), false); }());
    
break;

                    
}
case 36 /* MarchingSquares::MarchingSquaresBehavior::AddDisk */:  case 37 /* MarchingSquares::MarchingSquaresBehavior::MaskDisk */: {
    double diskX = (JavaTemps(), this->n(2));;
    

    double diskY = (JavaTemps(), this->n(3));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "MaskDisk"))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->stroke(diskX, diskY, diskX, diskY, std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "AddDisk") && JavaObjects::equals("Addition", JavaTemps().keep(this->s(6))))); }());
    
break;

                    
}
case 38 /* MarchingSquares::MarchingSquaresBehavior::DrawField */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->draw());
    
break;

                    
}
case 39 /* MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->updateHitboxes());
    
break;

                    
}
case 40 /* SnapToGrid::SnapObjectToVirtualGrid */: 

                            {
                            
    double cellWidth = (JavaTemps(), this->n(2));;
    

    double cellHeight = (JavaTemps(), this->n(3));;
    

                        if(cellWidth <= 0 || cellHeight <= 0)
                        
                                    {
                                    break;

                    

                                    }
                                

    double offsetX = (JavaTemps(), this->n(4));;
    

    double offsetY = (JavaTemps(), this->n(5));;
    

    int32_t x = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(cellWidth *Math::floor(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X() -offsetX) /javaDivisor(cellWidth) +0.5)) +offsetX)))));;
    

    int32_t y = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(cellHeight *Math::floor(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y() -offsetY) /javaDivisor(cellHeight) +0.5)) +offsetY)))));;
    
(JavaTemps(), javaHere(layer)->setPosition(x, y, JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    

                            }
                    

case 41 /* PrimitiveDrawing::OutlineOpacity */: {
                        if(
                                        (JavaTemps(), (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDPrimitiveDrawing*> outline = (JavaTemps(), javaFresh(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing))));;
    
(JavaTemps(), outline->outlineOpacity= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(outline->outlineOpacity), 1)))))))));
    

                                    }
                                
break;

                    
}
case 42 /* PrimitiveDrawing::OutlineSize */: {
                        if((JavaTemps(), this->drawingStyle && 
                                    (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr))
                                )
                        
                                    {
                                    
    JavaFin<GDPrimitiveDrawing*> outlines = (JavaTemps(), javaFresh(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing))));;
    
(JavaTemps(), outlines->outlineSize= javaFresh(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(outlines->outlineSize), 1)))))));
    
break;

                    

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->control())); return javaHere(javaOrdered1)->thickness= Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->control()))->thickness), 1))))))); }());
    
break;

                    
}
case 43 /* PrimitiveDrawing::Rectangle */: {
                        if((JavaTemps(), this->drawingStyle && 
                                    (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr))
                                )
                        
                                    {
                                    
    JavaFin<GDPrimitiveDrawing*> rectangles = (JavaTemps(), javaFresh(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing))));;
    

    int32_t ox = (JavaTemps(), rectangles->absolute
                        ?
                                javaHere(layer)->getXP()
                                :

                            0);;
    

    int32_t oy = (JavaTemps(), rectangles->absolute
                        ?
                                javaHere(layer)->getYP()
                                :

                            0);;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))) -ox)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))) -oy)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))) -ox)); return rectangles->rectangle(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))) -oy)); }());
    
break;

                    

                                    }
                                
(JavaTemps(), javaHere(this->state)->addViewControl(javaRaw(layer)));
    

    bool absolute = 
                                    (JavaTemps(), (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr)
                                 && javaHere(JavaTemps().keep((javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)))))->absolute);;
    

    int32_t shiftX = (JavaTemps(), absolute
                        ?
                                javaHere(layer)->getXP()
                                :

                            0);;
    

    int32_t shiftY = (JavaTemps(), absolute
                        ?
                                javaHere(layer)->getYP()
                                :

                            0);;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->control())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))) -shiftX)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))) -shiftY)); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))) -shiftX)); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))) -shiftY)); return javaHere(javaOrdered1)->rectangle(std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->control()))->outline)); }());
    
break;

                    
}
case 44 /* PrimitiveDrawing::FillOpacity */: {
                        if((JavaTemps(), javaHere(layer)->field != GDMarchingField::EMPTY))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->setFillOpacity(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->fillOpacity()), 1))))));
    

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDPrimitiveDrawing*> painter = (JavaTemps(), javaFresh(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing))));;
    
(JavaTemps(), painter->fillOpacity= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(painter->fillOpacity), 1)))))))));
    

                                    }
                                
break;

                    
}
case 45 /* PrimitiveDrawing::OutlineColor */:  case 46 /* PrimitiveDrawing::FillColor */:  case 47 /* PrimitiveDrawing::LineV2 */:  case 48 /* PrimitiveDrawing::Line */:  case 49 /* PrimitiveDrawing::Circle */: {
                        if((JavaTemps(), javaHere(layer)->field != GDMarchingField::EMPTY && JavaObjects::equals(javaRaw(this->type), "PrimitiveDrawing::FillColor")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->field))->setFillColor(JavaTemps().keep(GDRichText::rgb(JavaTemps().keep(this->s(1))))));
    
break;

                    

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDPrimitiveDrawing*> drawing = (JavaTemps(), javaFresh(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing))));;
    

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->type), "Color")))
                        
                                    {
                                    
    std::string rgb = (JavaTemps(), this->s(1));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "FillColor"))); return drawing->color(std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals(";;", rgb)
                        ?
                                0
                                :

                            GDRichText::rgb(rgb))); }());
    

                                    }
                                
                        else {
                            
    int32_t originX = (JavaTemps(), drawing->absolute
                        ?
                                javaHere(layer)->getXP()
                                :

                            0);;
    

    int32_t originY = (JavaTemps(), drawing->absolute
                        ?
                                javaHere(layer)->getYP()
                                :

                            0);;
    

    bool circle = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "Circle"));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->n(1))))) -originX)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->n(2))))) -originY)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(circle
                        ?
                                0
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->n(3))))) -originX)); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(circle
                        ?
                                0
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->n(4))))) -originY)); return drawing->draw(circle, std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->n(circle
                        ?
                                3
                                :

                            5))))))); }());
    

                        }
                            

                                    }
                                
break;

                    
}
case 50 /* Physics2::AddDistanceJoint */:  case 51 /* Physics2::AddRevoluteJointBetweenTwoBodies */:  case 52 /* Physics2::AddPrismaticJoint */:  case 53 /* Physics2::AddPulleyJoint */:  case 54 /* Physics2::AddGearJoint */:  case 55 /* Physics2::AddWheelJoint */:  case 56 /* Physics2::AddWeldJoint */:  case 57 /* Physics2::AddRopeJoint */:  case 58 /* Physics2::AddFrictionJoint */:  case 59 /* Physics2::AddMotorJoint */: {
    int32_t jointId= 0;;
    

                        if((JavaTemps(), JavaObjects::equals("Physics2::AddGearJoint", javaRaw(this->type))))
                        
                                    {
                                    (JavaTemps(), jointId= javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->gear(this));
    

                                    }
                                
                        else {
                            
    JavaFin<ArrayList<GDGameLayer*>*> partners = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(JavaTemps().keep(JavaObjects::equals("Physics2::AddMotorJoint", javaRaw(this->type))
                        ?
                                2
                                :

                            4))), javaRaw(partners)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(partners))))
                        
                                    {
                                    break;

                    

                                    }
                                
(JavaTemps(), jointId= javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->connect(javaRaw(this->type), javaRaw(layer), JavaTemps().keep(this->sourceLayer(javaRaw(partners))), this));
    

                        }
                            

    std::string output = (JavaTemps(), this->p(JavaTemps().keep(this->parameters.javaLength() -1)));;
    

                        if((JavaTemps(), jointId > 0 && !JavaString::isEmpty(output)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), output, jointId));
    

                                    }
                                
break;

                    
}
case 60 /* Physics2::AddMouseJoint */: {
    int32_t handle = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(4)))
                        ?
                                500
                                :

                            this->n(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(5)))
                        ?
                                10
                                :

                            this->n(5))); return javaHere(javaOrdered1)->mouse(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(JavaString::isEmpty(JavaTemps().keep(this->p(6)))
                        ?
                                1
                                :

                            this->n(6))); }());;
    

                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(this->p(7)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->set(std::move(javaOrdered1), JavaTemps().keep(this->p(7)), handle); }());
    

                                    }
                                
break;

                    
}
case 61 /* Physics2::AddRevoluteJoint */: {
                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->ready()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->afterSeconds(int32_t(0), JavaTemps().keep([&]() {
    static thread_local GDInstruction* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDInstruction*> outer = anonymousOuter0;

    public: void run(){

        try {
            (JavaTemps(), outer->execute());
    

                //: 
} catch(Exception& error_javaThrown)
            { const auto error_javaHeld = javaCaught(error_javaThrown); Exception& error = *error_javaHeld.get(); (void) error;
throw (JavaTemps(), IllegalStateException(&error));
}

}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
break;

                    

                                    }
                                

    int32_t joint = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(4))))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(5))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->n(6))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(this->n(7))); auto&& javaOrdered8 = javaOrdered(JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(8))))); auto&& javaOrdered9 = javaOrdered(JavaTemps().keep(this->n(9))); return javaHere(javaOrdered1)->pivot(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), std::move(javaOrdered8), std::move(javaOrdered9), JavaTemps().keep(this->n(10))); }());;
    

                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(this->p(11)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->set(std::move(javaOrdered1), JavaTemps().keep(this->p(11)), joint); }());
    

                                    }
                                
break;

                    
}
case 62 /* Physics2::SetFixedRotation */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->fixedRotation(javaRaw(layer), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2))))));
    
break;

                    
}
case 63 /* Physics2::SetDynamic */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->dynamic(javaRaw(layer)));
    
break;

                    
}
case 64 /* Physics2::SetStatic */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->stationaryMode(javaRaw(layer)));
    
break;

                    
}
case 65 /* Physics2::LinearVelocityX */:  case 66 /* Physics2::LinearVelocityY */: {
    JavaFin<GDPhysicsWorld*> physics = (JavaTemps(), javaFresh(javaHere(this->state)->physics()));;
    

    bool velocityX = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "X"));;
    

    double v = (JavaTemps(), this->speedValue(JavaTemps().keep(physics->velocity(javaRaw(layer), velocityX)), 2));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(velocityX
                        ?
                                v
                                :

                            physics->velocity(javaRaw(layer), true))); return physics->velocity(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(velocityX
                        ?
                                physics->velocity(javaRaw(layer), false)
                                :

                            v)); }());
    
break;

                    
}
case 67 /* Physics2::LinearVelocityAngle */: {
    double radians = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->n(2))));;
    

    double velocity = (JavaTemps(), this->n(3));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), JavaTemps().keep(velocity *Math::cos(radians)), JavaTemps().keep(velocity *Math::sin(radians))));
    
break;

                    
}
case 68 /* Physics2::LinearDamping */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->damping(javaRaw(layer), JavaTemps().keep(this->speedValue(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->damping(javaRaw(layer))), 2))));
    
break;

                    
}
case 69 /* Physics2::ApplyForce */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); return javaHere(javaOrdered1)->forceAt(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->n(5))); }());
    
break;

                    
}
case 70 /* Physics2::ApplyPolarImpulse */:  case 71 /* Physics2::ApplyPolarForce */: {
    double forceAngleRadians = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->n(2))));;
    

    double magnitude = (JavaTemps(), this->n(3));;
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Physics2::ApplyPolarImpulse")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(Math::cos(forceAngleRadians) *magnitude)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(Math::sin(forceAngleRadians) *magnitude)); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); return javaHere(javaOrdered1)->impulseAt(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->n(5))); }());
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(Math::cos(forceAngleRadians) *magnitude)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(Math::sin(forceAngleRadians) *magnitude)); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); return javaHere(javaOrdered1)->forceAt(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->n(5))); }());
    

                        }
                            
break;

                    
}
case 72 /* Physics2::ApplyTorque */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->torque(javaRaw(layer), JavaTemps().keep(this->n(2))));
    
break;

                    
}
case 73 /* Physics2::ApplyImpulse */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); return javaHere(javaOrdered1)->impulseAt(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->n(5))); }());
    
break;

                    
}
case 74 /* Physics2::ApplyImpulseTowardPosition */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(5))); return javaHere(javaOrdered1)->impulseToward(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->n(6))); }());
    
break;

                    
}
case 75 /* Physics2::ApplyForceTowardPosition */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(5))); return javaHere(javaOrdered1)->force(javaRaw(layer), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(this->n(6))); }());
    
break;

                    
}
case 76 /* ActivateBehavior */: {
    bool enabled = (JavaTemps(), JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2))));;
    

                        if((JavaTemps(), JavaObjects::equals("PlatformerObject", JavaTemps().keep(this->p(1)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->active(javaRaw(layer), enabled));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->state)->enableBehavior(javaRaw(layer), JavaTemps().keep(this->p(1)), enabled));
    

                        }
                            
break;

                    
}
case 77 /* PanelSpriteButton::PanelSpriteButton::Activate */: {(JavaTemps(), javaHere(this->state)->enableBehavior(javaRaw(layer), "ButtonFSM", JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(1))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(1))) || Boolean::parseBoolean(JavaTemps().keep(this->p(1))))));
    
break;

                    
}
case 78 /* SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl */: {(JavaTemps(), javaHere(this->state)->enableBehavior(javaRaw(layer), "Joystick", JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(1))) || Boolean::parseBoolean(JavaTemps().keep(this->p(1))))));
    
break;

                    
}
case 79 /* SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress */: {
                        if(
                                    (JavaTemps(), (dynamic_cast<const SoftJoystickInterface*>(JavaTemps().keep(javaHere(layer)->gdObject)) != nullptr)
                                 && javaHere(this->state)->startedTouches() > 0))
                        
                                    {
                                    
    int32_t id = (JavaTemps(), javaHere(this->state)->startedId(int32_t(0)));;
    
(JavaTemps(), javaHere(JavaTemps().keep((javaCast<SoftJoystickInterface*>(JavaTemps().keep(javaHere(layer)->gdObject)))))->setId(id));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->touchCoordinate(id, true))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width /2; }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->touchCoordinate(id, false))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height /2; }())); return javaHere(layer)->setPosition(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(layer)->getZP())); }());
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
(JavaTemps(), javaHere(this->state)->enableBehavior(javaRaw(layer), "Joystick", true));
    

                                    }
                                
break;

                    
}
case 80 /* TileMap::SetAnimationSpeedScale */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->tiledScene)); return javaHere(javaOrdered1)->speed= this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->tiledScene))->speed), 1); }());
    
break;

                    
}
case 81 /* TileMap::SetDisplayMode */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->tiledScene)); return javaHere(javaOrdered1)->mode= this->s(1); }());
    
break;

                    
}
case 82 /* TileMap::SetLayerIndex */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->tiledScene)); return javaHere(javaOrdered1)->index= javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->tiledScene))->index), 1))); }());
    
break;

                    
}
case 83 /* TileMap::SetTilemapJsonFile */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->tiledScene)); return javaHere(javaOrdered1)->file= this->p(1); }());
    
break;

                    
}
case 84 /* TopDownMovementBehavior::IgnoreDefaultControls */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->ignoreDefaultControls(javaRaw(layer), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(this->p(2))))));
    
break;

                    
}
case 85 /* TopDownMovementBehavior::MaxSpeed */:  case 86 /* TopDownMovementBehavior::Deceleration */: {
    bool speedSetting = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::MaxSpeed"));;
    

    double motionSetting = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->setting(javaRaw(layer), speedSetting, javaRaw(this->initialMotionSetting)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->configure(javaRaw(layer), speedSetting, JavaTemps().keep(this->adjusted(motionSetting, 2))));
    
break;

                    
}
case 87 /* TopDownMovementBehavior::SimulateLeftKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->control(javaRaw(layer), "Left"));
    
break;

                    
}
case 88 /* TopDownMovementBehavior::SimulateRightKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->control(javaRaw(layer), "Right"));
    
break;

                    
}
case 89 /* TopDownMovementBehavior::SimulateUpKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->control(javaRaw(layer), "Up"));
    
break;

                    
}
case 90 /* TopDownMovementBehavior::SimulateDownKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->control(javaRaw(layer), "Down"));
    
break;

                    
}
case 91 /* TopDownMovementBehavior::SimulateControl */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->control(javaRaw(layer), JavaTemps().keep(this->s(2))));
    
break;

                    
}
case 92 /* AdvancedJump::HorizontalDash::SimulateDashKey */: {
                        if((JavaTemps(), javaHere(this->state)->enabled(javaRaw(layer), JavaTemps().keep(this->p(1)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->dash(javaRaw(layer)));
    

                                    }
                                
break;

                    
}
case 93 /* AdvancedJump::DiveDash::SimulateDiveKey */: {
                        if((JavaTemps(), javaHere(this->state)->enabled(javaRaw(layer), JavaTemps().keep(this->p(1)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->dive(javaRaw(layer)));
    

                                    }
                                
break;

                    
}
case 94 /* HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->hedgehog))->control(javaRaw(layer), "Left"));
    
break;

                    
}
case 95 /* HedgehogPlatformer::HedgehogCharacter::SimulateRightKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->hedgehog))->control(javaRaw(layer), "Right"));
    
break;

                    
}
case 96 /* HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey */:  case 97 /* HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->hedgehog))->control(javaRaw(layer), "Jump"));
    
break;

                    
}
case 98 /* PlatformBehavior::SimulateLeftKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(javaRaw(layer), "Left"));
    
break;

                    
}
case 99 /* PlatformBehavior::SimulateRightKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(javaRaw(layer), "Right"));
    
break;

                    
}
case 100 /* PlatformBehavior::SimulateUpKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(javaRaw(layer), "Up"));
    
break;

                    
}
case 101 /* PlatformBehavior::SimulateDownKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(javaRaw(layer), "Down"));
    
break;

                    
}
case 102 /* PlatformBehavior::SimulateLadderKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(javaRaw(layer), "Ladder"));
    
break;

                    
}
case 103 /* PlatformBehavior::SimulateJumpKey */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(javaRaw(layer), "Jump"));
    
break;

                    
}
case 104 /* Tween::StopTween */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->stop(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(3))) || Boolean::parseBoolean(JavaTemps().keep(this->p(3))))); }());
    
break;

                    
}
case 105 /* Tween::TweenBehavior::AddObjectVariableTween3 */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->structurePath(JavaTemps().keep(this->p(3))))); auto&& javaOrdered3 = javaOrdered(javaRaw(this->variables)); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->s(5))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep((1000 *this->n(6)))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startVariable(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(7))) || Boolean::parseBoolean(JavaTemps().keep(this->p(7))))); }());
    
break;

                    
}
case 106 /* Tween::TweenBehavior::AddObjectOpacityTween3 */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(5))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep((1000 *this->n(6)))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startOpacity(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(7))) || Boolean::parseBoolean(JavaTemps().keep(this->p(7))))); }());
    
break;

                    
}
case 107 /* Tween::TweenBehavior::AddObjectOpacityTween2 */:  case 108 /* Tween::AddObjectOpacityTween */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(5))); return javaOrdered1_1 *(JavaString::endsWith(javaRaw(this->type), "Tween2")
                        ?
                                1000
                                :

                            1); }()))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startOpacity(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(6))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(6))) || Boolean::parseBoolean(JavaTemps().keep(this->p(6))))); }());
    
break;

                    
}
case 109 /* Tween::TweenBehavior::AddObjectScaleTween2 */:  case 110 /* Tween::AddObjectScaleTween */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(5))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(Math::round(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(6))); return javaOrdered1_1 *(JavaString::endsWith(javaRaw(this->type), "Tween2")
                        ?
                                1000
                                :

                            1); }())))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startScale(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(7))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(7))) || Boolean::parseBoolean(JavaTemps().keep(this->p(7))))); }());
    
break;

                    
}
case 111 /* Tween::AddObjectAngleTween */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep(this->n(5))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startAngle(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(6))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(6))))); }());
    
break;

                    
}
case 112 /* Tween::TweenBehavior::AddObjectPositionTween2 */:  case 113 /* Tween::AddObjectPositionTween */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(5))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(6))); return javaOrdered1_1 *(JavaString::endsWith(javaRaw(this->type), "Tween2")
                        ?
                                1000
                                :

                            1); }()))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startPosition(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(7))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(7))))); }());
    
break;

                    
}
case 114 /* Tween::TweenBehavior::AddObjectPositionXTween2 */:  case 115 /* Tween::TweenBehavior::AddObjectPositionYTween2 */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "XTween2"))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep((this->n(5) *1000))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->start(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(6))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(6))) || Boolean::parseBoolean(JavaTemps().keep(this->p(6))))); }());
    
break;

                    
}
case 116 /* Tween::AddObjectPositionXTween */:  case 117 /* Tween::AddObjectPositionYTween */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::endsWith(javaRaw(this->type), "XTween"))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep(this->n(5))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->start(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(6))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(6))))); }());
    
break;

                    
}
case 118 /* SetCenter */:  case 119 /* SetCenterX */:  case 120 /* SetCenterY */: {
    int32_t x = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "SetCenterY")
                        ?
                                javaHere(layer)->getXP()
                                :

                            this->centerPosition(JavaTemps().keep(javaHere(layer)->getXP()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width), 1));;
    

    int32_t y = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "SetCenterX")
                        ?
                                javaHere(layer)->getYP()
                                :

                            this->centerPosition(JavaTemps().keep(javaHere(layer)->getYP()), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height), JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "SetCenter")
                        ?
                                3
                                :

                            1)));;
    
(JavaTemps(), javaHere(layer)->setPosition(x, y, JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    
}
case 121 /* PlatformBehavior::MaxSpeed */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->setMaximumSpeed(javaRaw(layer), JavaTemps().keep(this->speedValue(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->maximumSpeed(javaRaw(layer))), 2))));
    
break;

                    
}
case 122 /* SpineObject::SpineObject::SetAnimation */: {
    float duration = (JavaTemps(), static_cast<float>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animationMixingDuration), 1))));;
    

                        if((JavaTemps(), Float.isFinite(duration)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animationMixingDuration= javaFresh(Math::max(0.0f, duration)));
    

                                    }
                                
break;

                    
}
case 123 /* ChangeAnimationSpeedScale */:  case 124 /* AnimatableCapability::AnimatableBehavior::SetSpeedScale */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->timeScale= static_cast<float>(JavaTemps().keep(this->speedValue(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->timeScale), JavaTemps().keep(JavaObjects::equals("ChangeAnimationSpeedScale", javaRaw(this->type))
                        ?
                                1
                                :

                            2)))); }());
    
break;

                    
}
case 125 /* Show */:  case 126 /* Hide */: {(JavaTemps(), javaHere(layer)->setVisible(JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "Show"))));
    
break;

                    
}
case 127 /* PauseAnimation */:  case 128 /* AnimatableCapability::AnimatableBehavior::PauseAnimation */: {(JavaTemps(), javaHere(layer)->pauseAnimation());
    
break;

                    
}
case 129 /* PlayAnimation */:  case 130 /* AnimatableCapability::AnimatableBehavior::PlayAnimation */: {(JavaTemps(), javaHere(layer)->animationPaused= false);
    
break;

                    
}
case 131 /* ChangeSprite */: {(JavaTemps(), javaHere(layer)->changeFrame(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))))));
    
break;

                    
}
case 132 /* ChangeAnimation */:  case 133 /* AnimatableCapability::AnimatableBehavior::SetIndex */: {
    int32_t animationOperand = (JavaTemps(), JavaObjects::equals("ChangeAnimation", javaRaw(this->type))
                        ?
                                2
                                :

                            3);;
    

                        if((JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(animationOperand -1))) && JavaString::startsWith(JavaTemps().keep(this->p(animationOperand)), "\"")))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimation(JavaTemps().keep(this->s(animationOperand)))))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                
break;

                    

                                    }
                                

    int32_t oldAnimation = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animation);;
    

    int32_t change = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(animationOperand))));;
    

    int32_t nextAnimation= 0;;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(animationOperand -1)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {nextAnimation= oldAnimation +change;
    
break;

                    
}
case 1 /* - */: {nextAnimation= oldAnimation -change;
    
break;

                    
}
case 2 /*  */: {nextAnimation= oldAnimation *change;
    
break;

                    
}
case 3 /* / */: {
                        if(change == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), nextAnimation= oldAnimation /javaDivisor(change));
    
break;

                    
}
default: {nextAnimation= change;
    
}

        }       
        
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimationByIndex(nextAnimation)))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                
break;

                    
}
case 134 /* AnimatableCapability::AnimatableBehavior::SetName */:  case 135 /* SetAnimationName */: {
    int32_t nameIndex = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "SetAnimationName")
                        ?
                                1
                                :

                            3);;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimation(JavaTemps().keep(this->s(nameIndex)))))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                
break;

                    
}
case 136 /* TextContainerCapability::TextContainerBehavior::SetValue */: {(JavaTemps(), javaHere(layer)->setText(JavaTemps().keep(this->s(3))));
    
break;

                    
}
case 137 /* TextInput::TextInputObject::Focus */: {(JavaTemps(), javaHere(JavaTemps().keep(GDTextInputFocus::getInstance()))->focus(javaRaw(layer)));
    
break;

                    
}
case 138 /* TextInput::TextInputObject::SetText */:  case 139 /* TextObject::String */: {(JavaTemps(), javaHere(layer)->setText(JavaTemps().keep(JavaObjects::equals("+", JavaTemps().keep(this->p(1)))
                        ?
                                [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->Text())); return javaOrdered1 +this->s(2); }()
                                :

                            this->s(2))));
    
break;

                    
}
case 140 /* PlatformBehavior::JumpSpeed */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->jumpSpeed(javaRaw(layer), JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->jumpSpeed(javaRaw(layer))), 2))));
    
break;

                    
}
case 141 /* PlatformBehavior::Gravity */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->gravity(javaRaw(layer), JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->gravity(javaRaw(layer))), 2))));
    
break;

                    
}
case 142 /* PlatformBehavior::MaxFallingSpeed */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->maxFall(javaRaw(layer), JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->maxFall(javaRaw(layer))), 2))));
    
break;

                    
}
case 143 /* PlatformBehavior::JumpSustainTime */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->sustain(javaRaw(layer), JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->sustain(javaRaw(layer))), 2))));
    
break;

                    
}
case 144 /* PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->jumpHeight(javaRaw(layer), JavaTemps().keep(this->n(2))));
    
break;

                    
}
case 145 /* PlatformerTrajectory::PlatformerEvaluator::DrawJump */: 

                            {
                            
    JavaFin<ArrayList<GDGameLayer*>*> jumpPainters = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(jumpPainters)));
    

                        for (JavaFin<GDGameLayer*> jumpPainter : javaRange([&] { return javaIterable(javaRaw(jumpPainters)); }))
                            {

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(jumpPainter->primitiveDrawing)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->drawJump(javaRaw(layer), JavaTemps().keep(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(jumpPainter->primitiveDrawing)))));
    

                                    }
                                
}

break;

                    

                            }
                    

case 146 /* PrimitiveDrawing::Drawer::ClearShapes */: {
                        if(
                                        (JavaTemps(), (dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)))))->clearShapes());
    

                                    }
                                
break;

                    
}
case 147 /* PlatformBehavior::SetCanJump */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->allowJump(javaRaw(layer)));
    
break;

                    
}
case 148 /* PlatformBehavior::SimulateControl */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(javaRaw(layer), JavaTemps().keep(this->s(2))));
    
break;

                    
}
case 149 /* ChangeLayer */: 

                            {
                            
    std::string destination = (JavaTemps(), this->s(1));;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(destination), JavaTemps().keep(javaHere(anyType)->gdLayerName))))
                        
                                    {
                                    break;

                    

                                    }
                                

    int32_t offset = (JavaTemps(), javaHere(this->state)->layerDepthOffset(javaRaw(destination)));;
    
(JavaTemps(), javaHere(anyType)->gdLayerName= destination);
    

                        if((JavaTemps(), offset > 200 || javaHere(anyType)->placementDepthBase > 200))
                        
                                    {
                                    
    int32_t logical = (JavaTemps(), javaHere(anyType)->zOrder -javaHere(anyType)->placementDepthBase);;
    
(JavaTemps(), javaHere(anyType)->placementDepthBase= offset);
    
(JavaTemps(), javaHere(anyType)->zOrder= logical +offset);
    

                        if((JavaTemps(), javaHere(layer)->getZP() != javaHere(anyType)->zOrder))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(javaHere(layer)->getXP()), JavaTemps().keep(javaHere(layer)->getYP()), JavaTemps().keep(javaHere(anyType)->zOrder)));
    
(JavaTemps(), javaHere(this->state)->updateDepth(javaRaw(layer)));
    

                                    }
                                

                                    }
                                
break;

                    

                            }
                    

case 150 /* SetXY */:  case 151 /* MettreXY */: {
                        if((JavaTemps(), JavaObjects::equals("+", JavaTemps().keep(this->p(1))) && JavaObjects::equals("+", JavaTemps().keep(this->p(3)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(4))); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->moveBy(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)); }());
    
break;

                    

                                    }
                                

    int32_t nextX = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered1 *(JavaObjects::equals("*", JavaTemps().keep(this->p(1)))
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X()
                                :

                            1); }()))));;
    

    int32_t nextY = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(4))); return javaOrdered1 *(JavaObjects::equals("*", JavaTemps().keep(this->p(3)))
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y()
                                :

                            1); }()))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setX(nextX));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setY(nextY));
    
(JavaTemps(), javaHere(layer)->updatePosition());
    
break;

                    
}
case 152 /* SetX */:  case 153 /* SetY */:  case 154 /* MettreX */:  case 155 /* MettreY */: {
    bool horizontal = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "MettreX") || JavaObjects::equals(javaRaw(this->type), "SetX"));;
    

    int32_t current = (JavaTemps(), horizontal
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X()
                                :

                            javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y());;
    

    double operand = (JavaTemps(), this->n(2));;
    

    int32_t result= 0;;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(1)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"=", "", "+", "-", "*", "/"}; return labels; }))) {
            case 0 /* = */:  case 1 /*  */: {result= javaNumberCast<int32_t>(operand);
    
break;

                    
}
case 2 /* + */: {result= javaNumberCast<int32_t>((current +operand));
    
break;

                    
}
case 3 /* - */: {result= javaNumberCast<int32_t>((current -operand));
    
break;

                    
}
case 4 /*  */: {result= javaNumberCast<int32_t>((current *operand));
    
break;

                    
}
case 5 /* / */: {
                        if(operand == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), result= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep((current /javaDivisor(operand))))));
    
break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(this->p(1))));
}

        }       
        
    

                        if(horizontal)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setX(javaRaw(result)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setY(javaRaw(result)));
    

                        }
                            
(JavaTemps(), javaHere(layer)->updatePosition());
    
break;

                    
}
case 156 /* VideoAction::Play */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->play());
    
break;

                    
}
case 157 /* VideoAction::Pause */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->pause());
    
break;

                    
}
case 158 /* VideoAction::Mute */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->mute(JavaTemps().keep(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(1))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(this->p(1))))));
    
break;

                    
}
case 159 /* VideoAction::Loop */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->loop(JavaTemps().keep(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(this->p(1))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(this->p(1))))));
    
break;

                    
}
case 160 /* VideoAction::SetVolume */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->volume(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->volume()), 1))));
    
break;

                    
}
case 161 /* VideoAction::SetTime */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->seek(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->video))->time()), 1))));
    
break;

                    
}
case 162 /* ModVarObjet */:  case 163 /* SetNumberObjectVariable */: {
    std::string field = (JavaTemps(), JavaString::contains(JavaTemps().keep(this->p(1)), "[")
                        ?
                                this->structurePath(JavaTemps().keep(this->p(1)))
                                :

                            this->p(1));;
    

    double number = (JavaTemps(), this->n(3));;
    

    double priorNumber = (JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(2))) || !javaHere(this->variables)->has(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(field))
                        ?
                                0
                                :

                            JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(field))))));;
    

    double updated= 0.0;;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(2)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {updated= priorNumber +number;
    
break;

                    
}
case 1 /* - */: {updated= priorNumber -number;
    
break;

                    
}
case 2 /*  */: {updated= priorNumber *number;
    
break;

                    
}
case 3 /* / */: {
                        if(number == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), updated= priorNumber /javaDivisor(number));
    
break;

                    
}
default: {updated= number;
    
}

        }       
        
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(field), updated));
    
break;

                    
}
case 164 /* Bounce::Bounce::BounceOff */:  case 165 /* Bounce::Bounce::BounceOffHorizontally */:  case 166 /* Bounce::Bounce::BounceOffVertically */: {(JavaTemps(), this->bounce(javaRaw(layer)));
    
break;

                    
}
case 167 /* PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->control()))->setMaximum(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->control()))->maximum()), 1))));
    
break;

                    
}
case 168 /* PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue */: {
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->viewControl))->isMeter()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->control()))->setValue(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->control()))->value()), 1))));
    
break;

                    

                                    }
                                
(JavaTemps(), javaHere(layer)->setBarValue(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(layer)->barValue()), 1))));
    
break;

                    
}
case 169 /* ResourceBar::ResourceBar::SetValue */: {(JavaTemps(), javaHere(layer)->setBarValue(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(layer)->barValue()), 1))));
    
break;

                    
}
case 170 /* AbilityBar::AbilityBar::AddAbility */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->s(2))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->s(3))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->s(4))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->n(5))); return javaHere(JavaTemps().keep(javaHere(layer)->abilities))->add(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(6))))); }());
    
break;

                    
}
case 171 /* AbilityBar::AbilityBar::SetLocked */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(JavaTemps().keep(javaHere(layer)->abilities))->lock(std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2))))); }());
    
break;

                    
}
case 172 /* AbilityBar::AbilityBar::SetHighlighted */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(JavaTemps().keep(javaHere(layer)->abilities))->highlight(std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(2))) || Boolean::parseBoolean(JavaTemps().keep(this->p(2))))); }());
    
break;

                    
}
case 173 /* AbilityBar::AbilityBar::ResetAllCooldowns */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->abilities))->reset());
    
break;

                    
}
case 174 /* ScoreCounter::ScoreCounter::SetScore */: {(JavaTemps(), javaHere(layer)->setScore(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(layer)->score()), 1))));
    
break;

                    
}
case 175 /* PanelSpriteButton::PanelSpriteButton::SetLabelText */: {
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimation(JavaTemps().keep(this->s(1)))))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                
break;

                    
}
case 176 /* TextObject::Text::SetFontSize */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->textStyle())); return javaHere(javaOrdered1)->fontPixels= this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->fontPixels), 1); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->refreshDimensions());
    
break;

                    
}
case 177 /* TextObject::Scale */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->textStyle())); return javaHere(javaOrdered1)->fontScale= Math::abs(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->fontScale), 1))); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->refreshDimensions());
    
break;

                    
}
case 178 /* TextObject::WrappingWidth */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->textStyle())); return javaHere(javaOrdered1)->naturalWrap= this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->naturalWrap), 1); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->refreshDimensions());
    
break;

                    
}
case 179 /* BBText::SetWrappingWidth */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->textStyle())); return javaHere(javaOrdered1)->wrap= Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->textStyle()))->wrap), 1))))); }());
    
break;

                    
}
case 180 /* BBText::SetColor */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->textStyle())); return javaHere(javaOrdered1)->color= GDRichText::rgb(JavaTemps().keep(this->s(1))); }());
    
break;

                    
}
case 181 /* OrbitingObjects::OrbitingObjectEmitter::SetRadiusX */:  case 182 /* OrbitingObjects::OrbitingObjectEmitter::SetRadiusY */:  case 183 /* OrbitingObjects::OrbitingObjectEmitter::SetQuantity */:  case 184 /* OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed */:  case 185 /* OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed */:  case 186 /* OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects */: {(JavaTemps(), this->orbit(javaRaw(layer)));
    
break;

                    
}
case 187 /* ScalableCapability::ScalableBehavior::SetY */:  case 188 /* ChangeScaleHeight */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->scaleY= static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY), JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "ChangeScaleHeight")
                        ?
                                1
                                :

                            2)))))); }());
    
(JavaTemps(), javaHere(layer)->setScalable());
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
(JavaTemps(), javaHere(layer)->updateSize());
    
break;

                    
}
case 189 /* ScalableCapability::ScalableBehavior::SetX */:  case 190 /* ChangeScaleWidth */: {(JavaTemps(), javaHere(layer)->setScaleWidth(JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX), JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "ChangeScaleWidth")
                        ?
                                1
                                :

                            2)))))))));
    
break;

                    
}
case 191 /* ChangeScale */: {
    float scaleValue = (JavaTemps(), static_cast<float>(JavaTemps().keep(this->n(2))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX= scaleValue);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY= scaleValue);
    
(JavaTemps(), javaHere(layer)->updateSize());
    
break;

                    
}
case 192 /* LevelSelector::LevelSelector::SetUnlockedLevelCount */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->selector)); return javaHere(javaOrdered1)->unlocked= javaNumberCast<int32_t>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->selector))->unlocked), 1))); }());
    
break;

                    
}
case 193 /* LevelSelector::LevelSelector::SetStarsFromArray */: {
    std::string starPath = (JavaTemps(), this->structurePath(JavaTemps().keep(this->p(1))));;
    

    JavaFin<Object*> stars = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(this->owner(starPath)), starPath)))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaBox<JavaArray<Object*>>*>(javaRaw(stars)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->selector))->setStars(JavaTemps().keep(JavaBoxes::unbox<JavaArray<Object*>>(javaRaw(stars)))));
    

                                    }
                                
break;

                    
}
case 194 /* LevelSelector::LevelSelector::GoToPageOfLevel */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->selector))->goToLevel(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))))));
    
break;

                    
}
case 195 /* SetZOrder */:  case 196 /* ChangePlan */: {
    double operandZ = (JavaTemps(), this->n(2));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->zOrder= javaNumberCast<int32_t>(JavaTemps().keep((JavaObjects::equals("+", JavaTemps().keep(this->p(1)))
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->zOrder +operandZ
                                :

                            (JavaObjects::equals("-", JavaTemps().keep(this->p(1)))
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->zOrder -operandZ
                                :

                            operandZ)))); }());
    

                        if((JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(this->p(1)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->zOrder += javaAdded(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->placementDepthBase)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(layer)->getZP() != javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->zOrder))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->moveDXYZ(int32_t(0), int32_t(0), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->zOrder -javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(this->state)->updateDepth(javaRaw(layer)));
    

                                    }
                                
break;

                    
}
case 197 /* Health::Health::Hit */: {
    JavaArray<Object*> hitArgs = (JavaTemps(), JavaArray<Object*>{
                                                            JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->healthDefaults))),JavaTemps().keep(JavaBoxes::toObject(javaRaw(layer))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->p(1)))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->n(2)))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->p(3)))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->p(4))))
                                                        });;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->behaviorExpressions)->get(javaRaw(this->type))))->processExtensionParams(hitArgs, JavaTemps().keep((JavaArray<int32_t>(6))), JavaTemps().keep((JavaArray<int64_t>(6))), JavaTemps().keep((JavaArray<float>(6)))));
    
break;

                    
}
case 198 /* Health::Health::SetHealth */: {
    JavaArray<Object*> healthArgs = (JavaTemps(), JavaArray<Object*>{
                                                            JavaTemps().keep(JavaBoxes::toObject("")),JavaTemps().keep(JavaBoxes::toObject(javaRaw(layer))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->p(1)))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->n(2))))
                                                        });;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->behaviorExpressions)->get(javaRaw(this->type))))->processExtensionParams(healthArgs, JavaTemps().keep((JavaArray<int32_t>(4))), JavaTemps().keep((JavaArray<int64_t>(4))), JavaTemps().keep((JavaArray<float>(4)))));
    
break;

                    
}
case 199 /* Turret::Turret::MoveClockwise */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(JavaTemps().keep(this->p(1)))))->moveClockwise());
    
break;

                    
}
case 200 /* Turret::Turret::MoveCounterClockwise */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(JavaTemps().keep(this->p(1)))))->moveCounterClockwise());
    
break;

                    
}
case 201 /* Turret::Turret::MoveToward */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(JavaTemps().keep(this->p(1))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->n(2))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->n(3))); return javaHere(javaOrdered1)->moveToward(std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->n(4))); }());
    
break;

                    
}
case 202 /* Turret::Turret::SetAimingAngleToward */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(JavaTemps().keep(this->p(1))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(javaOrdered1)->aimToward(javaRaw(layer), std::move(javaOrdered2), JavaTemps().keep(this->n(3))); }());
    
break;

                    
}
case 203 /* Turret::Turret::SetAimingAngle */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(JavaTemps().keep(this->p(1)))))->aim(javaRaw(layer), JavaTemps().keep(this->n(2))));
    
break;

                    
}
case 204 /* PutAroundObject */: 

                            {
                            
    JavaFin<ArrayList<GDGameLayer*>*> centers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(centers)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(centers))))
                        
                                    {
                                    break;

                    

                                    }
                                

    JavaFin<GDObject*> pivot = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(centers))))->gdObject));;
    

    double radius = (JavaTemps(), this->n(2));;
    

    double bearing = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->n(3))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(pivot->CenterX())); return javaOrdered2_1 +radius *Math::cos(bearing); }())))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width /2; }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(pivot->CenterY())); return javaOrdered2_1 +radius *Math::sin(bearing); }())))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height /2; }())); return javaHere(layer)->setPosition(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(layer)->getZP())); }());
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    

                            }
                    

case 205 /* PutAroundPosition */: 

                            {
                            
    double radius = (JavaTemps(), this->n(3));;
    

    double bearing = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->n(4))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(this->n(1))); return javaOrdered2_1 +radius *Math::cos(bearing); }())))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width /2; }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered2_1 +radius *Math::sin(bearing); }())))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height /2; }())); return javaHere(layer)->setPosition(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(layer)->getZP())); }());
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
break;

                    

                            }
                    

case 206 /* MagneticEffect::MagneticEffect::StopAttraction */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->attracted))->remove(javaRaw(layer)));
    
break;

                    
}
case 207 /* MagneticEffect::MagneticEffect::Attraction */: {
    JavaFin<ArrayList<GDGameLayer*>*> magnets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(magnets)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(magnets))))
                        
                                    {
                                    break;

                    

                                    }
                                

    JavaFin<GDGameLayer*> magnet = (JavaTemps(), javaFresh(this->sourceLayer(javaRaw(magnets))));;
    

    double magneticX = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(magnet->gdObject))->CenterX())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }());;
    

    double magneticY = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(magnet->gdObject))->CenterY())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }());;
    

    double separation = (JavaTemps(), Math::hypot(magneticX, magneticY));;
    

                        if((JavaTemps(), separation < this->n(3)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->attracted))->put(javaRaw(layer), javaRaw(Boolean::TRUE)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->attracted))->containsKey(javaRaw(layer))))
                        
                                    {
                                    
                        if((JavaTemps(), separation == 0 || GDInstruction::intersects(javaRaw(layer), javaRaw(magnet))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->stop(javaRaw(layer)));
    

                                    }
                                
                        else {
                            
    double speed = (JavaTemps(), this->n(4));;
    

                        if((JavaTemps(), Double.isFinite(speed)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->impulse(javaRaw(layer), JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(magneticY, magneticX)))), speed, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)));
    

                                    }
                                

                        }
                            

                        if((JavaTemps(), !JavaObjects::equals("yes", JavaTemps().keep(this->p(5))) && !Boolean::parseBoolean(JavaTemps().keep(this->p(5))) && separation >= this->n(3)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->attracted))->remove(javaRaw(layer)));
    

                                    }
                                

                                    }
                                
break;

                    
}
case 208 /* RectangleMovement::RectangleMovement::ToogleClockwise */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->rectanglePath))->toggle());
    
break;

                    
}
case 209 /* RectangleMovement::RectangleMovement::TeleportToCorner */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->rectanglePath))->corner(JavaTemps().keep(this->s(2))));
    
break;

                    
}
case 210 /* RectangleMovement::RectangleMovement::SetLeft */:  case 211 /* RectangleMovement::RectangleMovement::SetRight */:  case 212 /* RectangleMovement::RectangleMovement::SetTop */:  case 213 /* RectangleMovement::RectangleMovement::SetBottom */:  case 214 /* RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration */:  case 215 /* RectangleMovement::RectangleMovement::SetVerticalEdgeDuration */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), ':') +1)))); return javaHere(JavaTemps().keep(javaHere(layer)->rectanglePath))->set(std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());
    
break;

                    
}
case 216 /* CurvedMovement::SpeedPathMovement::SetPath */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->curves))->assign(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(4))) || JavaObjects::equals("true", JavaTemps().keep(this->p(4))))); }());
    
break;

                    
}
case 217 /* CurvedMovement::SpeedPathMovement::SetPositionOnPath */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->curves))->position(javaRaw(layer), JavaTemps().keep(this->n(3))));
    
break;

                    
}
case 218 /* CurvedMovement::SpeedPathMovement::AccelarateAt */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->curves))->accelerate(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->n(3))); }());
    
break;

                    
}
case 219 /* TourneVers */:  case 220 /* AddForceTowardObject */:  case 221 /* AddForceVers */: {
    JavaFin<ArrayList<GDGameLayer*>*> destinations = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(destinations)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(destinations))))
                        
                                    {
                                    break;

                    

                                    }
                                

    JavaFin<GDObject*> target = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(destinations->get(int32_t(0))))->gdObject));;
    

    double heading = (JavaTemps(), Math::toDegrees(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(target)->CenterY())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }())); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(target)->CenterX())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }())); }())));;
    

                        if((JavaTemps(), JavaObjects::equals("TourneVers", javaRaw(this->type))))
                        
                                    {
                                    
                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(target)->CenterX())); return javaOrdered1 != javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(target)->CenterY())); return javaOrdered1 != javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(heading)))), javaRaw(layer)));
    

                                    }
                                
break;

                    

                                    }
                                

                        if((JavaTemps(), this->n(3) == 0))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->impulse(javaRaw(layer), heading, std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)); }());
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "AddForceTowardObject") && JavaObjects::equals("1", JavaTemps().keep(this->p(3)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->add(javaRaw(layer), heading, JavaTemps().keep(this->n(2))));
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(layer)->AddForceUsingPolarCoordinates(heading, std::move(javaOrdered1), JavaTemps().keep(this->n(3))); }());
    

                        }
                            
break;

                    
}
case 222 /* AddForceAL */: {
                        if((JavaTemps(), (this->accumulatedForce || this->createdOrbitTarget || JavaString::contains(JavaTemps().keep(this->p(2)), ".Value(")) && this->n(3) != 0))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(1))); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->add(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->n(2))); }());
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->n(3) == 0 && !JavaString::contains(JavaTemps().keep(this->p(1)), "LinearVelocityAngle(")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(1))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->impulse(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)); }());
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::contains(JavaTemps().keep(this->p(1)), "LinearVelocityAngle(")
                        ?
                                javaHere(layer)->linearVelocityAngle()
                                :

                            this->n(1))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->n(2))); return javaHere(layer)->AddForceUsingPolarCoordinates(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(3))); }());
    

                        }
                            
break;

                    
}
case 223 /* AddForceXY */: {
    double forceX = (JavaTemps(), this->n(1));;
    

    double forceY = (JavaTemps(), this->n(2));;
    

                        if((JavaTemps(), JavaObjects::equals("1", JavaTemps().keep(this->p(3)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->setVelocity(javaRaw(layer), forceX, forceY));
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->impulseXY(javaRaw(layer), forceX, forceY, std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->frameIndex())); }());
    

                        }
                            
break;

                    
}
case 224 /* Delete */: {
                        if(this->unlinkOnDelete)
                        
                                    {
                                    (JavaTemps(), GDInstruction::unlinkAll(javaRaw(layer)));
    

                                    }
                                
(JavaTemps(), javaHere(this->state)->forgetStroke(javaRaw(layer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->flock))->remove(javaRaw(layer)));
    
(JavaTemps(), javaHere(layer)->setDestroyed(true));
    
break;

                    
}
case 225 /* PauseObjectTimer */:  case 226 /* UnPauseObjectTimer */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->s(1))); return javaHere(this->state)->pauseObjectTimer(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals("PauseObjectTimer", javaRaw(this->type)))); }());
    
break;

                    
}
case 227 /* RemoveObjectTimer */: {(JavaTemps(), javaHere(this->state)->removeObjectTimer(javaRaw(layer), JavaTemps().keep(this->s(1))));
    
break;

                    
}
case 228 /* ResetObjectTimer */: {(JavaTemps(), javaHere(this->state)->resetObjectTimer(javaRaw(layer), JavaTemps().keep(this->s(1))));
    
break;

                    
}
case 229 /* DrawPathfinding::DrawPathfinding::DrawPathfinding */: {(JavaTemps(), javaHere(layer)->pathOverlay= javaFresh(javaHere(this->state)->paths));
    
break;

                    
}
case 230 /* PathfindingBehavior::MaxSpeed */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->paths))->setSpeedLimit(javaRaw(layer), JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->paths))->limit(javaRaw(layer))), 2))));
    
break;

                    
}
case 231 /* CharacterMovement::ChooseAnimationDirection */: {
    bool walking = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->moving(javaRaw(layer)));;
    

    bool navigating = (JavaTemps(), javaHere(this->state)->enabled(javaRaw(layer), JavaTemps().keep(this->p(2))) && javaHere(JavaTemps().keep(javaHere(this->state)->navigation))->distanceSquared(javaRaw(layer)) > 9);;
    
(JavaTemps(), javaHere(this->state)->enableBehavior(javaRaw(layer), JavaTemps().keep(this->p(4)), walking));
    
(JavaTemps(), javaHere(this->state)->enableBehavior(javaRaw(layer), JavaTemps().keep(this->p(5)), navigating));
    

                        if((JavaTemps(), !walking && !navigating && javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimation("Idle")))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                
break;

                    
}
case 232 /* NavMeshPathfinding::MoveTo */: {
                        if((JavaTemps(), javaHere(this->state)->enabled(javaRaw(layer), JavaTemps().keep(this->p(1)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->n(2))))))); return javaHere(JavaTemps().keep(javaHere(this->state)->navigation))->destination(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->n(3))))))); }());
    

                                    }
                                
break;

                    
}
case 233 /* PathfindingBehavior::SetDestination */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))))); return javaHere(JavaTemps().keep(javaHere(this->state)->paths))->destination(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))))); }());
    
break;

                    
}
case 234 /* MultitouchJoystick::MultitouchJoystick::ActivateJoystick */: {
                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->creationBindings))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->activateJoystick(javaRaw(layer), JavaTemps().keep(javaHere(this->creationBindings)->get(int32_t(0)))));
    

                                    }
                                
break;

                    
}
case 235 /* RotateTowardAngle */: {
    double fromAngle = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle());;
    

    double angleDistance = (JavaTemps(), Math::IEEEremainder(JavaTemps().keep(this->n(1) -fromAngle), 360));;
    

    double turnLimit = (JavaTemps(), this->n(2) == 0
                        ?
                                180
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::abs(JavaTemps().keep(this->n(2))))); return javaOrdered1 *javaHere(this->util)->TimeDelta(); }());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(JavaTemps().keep(fromAngle +Math::max( -turnLimit, JavaTemps().keep(Math::min(turnLimit, angleDistance)))))))), javaRaw(layer)));
    
break;

                    
}
case 236 /* TiledUnitsBar::TiledUnitsBar::SetValue */: {(JavaTemps(), javaHere(layer)->setUnits(JavaTemps().keep(this->n(2))));
    
break;

                    
}
case 237 /* TiledSpriteObject::XOffset */: {(JavaTemps(), javaHere(layer)->textureOffsetX= javaFresh(this->adjusted(JavaTemps().keep(javaHere(layer)->textureOffsetX), 1)));
    
break;

                    
}
case 238 /* TiledSpriteObject::YOffset */: {(JavaTemps(), javaHere(layer)->textureOffsetY= javaFresh(this->adjusted(JavaTemps().keep(javaHere(layer)->textureOffsetY), 1)));
    
break;

                    
}
case 239 /* SeparateFromObjects */: {
    JavaFin<ArrayList<GDGameLayer*>*> barriers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(1)), javaRaw(barriers)));
    

                        for (JavaFin<GDGameLayer*> barrier : javaRange([&] { return javaIterable(javaRaw(barriers)); }))
                            {

                        if((JavaTemps(), barrier != layer && !barrier->isDestroyed()))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->navigation))->containsObstacle(javaRaw(barrier))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->useNavigationCollision(javaRaw(layer)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->separate(javaRaw(layer), javaRaw(barrier)));
    

                        }
                            

                                    }
                                
}

break;

                    
}
case 240 /* AddForceTowardPosition */: {
    double aimX = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(1))); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }());;
    

    double aimY = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }());;
    

                        if(aimX != 0 || aimY != 0)
                        
                                    {
                                    
    double targetHeading = (JavaTemps(), Math::toDegrees(JavaTemps().keep(Math::atan2(aimY, aimX))));;
    

                        if((JavaTemps(), JavaObjects::equals("1", JavaTemps().keep(this->p(4)))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->add(javaRaw(layer), targetHeading, JavaTemps().keep(this->n(3))));
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(3))); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->impulse(javaRaw(layer), targetHeading, std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)); }());
    

                        }
                            

                                    }
                                
break;

                    
}
case 241 /* TourneVersPos */:  case 242 /* RotateTowardPosition */: {
    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(1))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X(); }())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width *0.5; }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y(); }())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height *0.5; }());;
    

                        if(dx != 0 || dy != 0)
                        
                                    {
                                    
    double destination = (JavaTemps(), Math::toDegrees(JavaTemps().keep(Math::atan2(dy, dx))));;
    

    double speed = (JavaTemps(), Math::abs(JavaTemps().keep(this->n(3))));;
    

    double limit = (JavaTemps(), speed == 0
                        ?
                                180
                                :

                            speed *javaHere(this->util)->TimeDelta());;
    

    double rotation = (JavaTemps(), Math::IEEEremainder(JavaTemps().keep(destination -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle()), 360));;
    

    double angle = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle())); return javaOrdered1 +Math::max( -limit, JavaTemps().keep(Math::min(limit, rotation))); }());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(angle)))), javaRaw(layer)));
    

                                    }
                                
break;

                    
}
case 243 /* SpriteToggleSwitch::SpriteToggleSwitch::SetChecked */: {
    std::string setting = (JavaTemps(), this->parameters.javaLength() > 2 && !JavaString::isEmpty(JavaTemps().keep(this->p(2)))
                        ?
                                this->p(2)
                                :

                            this->p(1));;
    
(JavaTemps(), javaHere(this->state)->setSwitch(javaRaw(layer), JavaTemps().keep(JavaString::equalsIgnoreCase("yes", setting) || Boolean::parseBoolean(setting))));
    
break;

                    
}
case 244 /* DraggablePhysics::DraggablePhysics::SetMouseButton */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->dragButton(javaRaw(layer), JavaTemps().keep(this->s(3))));
    
break;

                    
}
case 245 /* DraggablePhysics::DraggablePhysics::ReleaseDrag */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->release(javaRaw(layer)));
    
break;

                    
}
case 246 /* DraggablePhysics::DraggablePhysics::SetMaxForce */:  case 247 /* DraggablePhysics::DraggablePhysics::SetFrequency */:  case 248 /* DraggablePhysics::DraggablePhysics::SetDamping */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::substring(javaRaw(this->type), JavaTemps().keep(JavaString::lastIndexOf(javaRaw(this->type), "::") +2)))); return javaHere(javaOrdered1)->dragSetting(javaRaw(layer), std::move(javaOrdered2), JavaTemps().keep(this->n(3))); }());
    
break;

                    
}
case 249 /* FaceForward::FaceForward::SetRotationSpeed */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(JavaTemps().keep(this->p(1))))) +JavaString::valueOf(".RotationSpeed"))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->n(2))); }());
    
break;

                    
}
case 250 /* PanelSpriteSlider::PanelSpriteSlider::SetValue */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->panelControls))->set(javaRaw(layer), JavaTemps().keep(this->n(2))));
    
break;

                    
}
case 251 /* PanelSpriteSlider::PanelSpriteSlider::Activate */: {(JavaTemps(), javaHere(this->state)->enableBehavior(javaRaw(layer), "PanelSpriteSlider", JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(1))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(1))) || Boolean::parseBoolean(JavaTemps().keep(this->p(1))))));
    
break;

                    
}
case 252 /* Checkbox::Checkbox::SetChecked */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->control()))->setChecked(JavaTemps().keep(this->copySetting(2))));
    
break;

                    
}
case 253 /* DraggableSliderControl::DraggableSliderControl::SetValue */: {
    double inputValue = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return Math::min(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->sliderMaximum))->getOrDefault(javaRaw(layer), javaRaw(Double.MAX_VALUE)))); }());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->sliderValues))->put(javaRaw(layer), inputValue));
    

                        if((JavaTemps(), javaHere(this->state)->hasViewControl(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->control()))->setValue(inputValue));
    

                                    }
                                
break;

                    
}
case 254 /* DraggableSliderControl::DraggableSliderControl::SetValueMax */: 

                            {
                            
    double maximum = (JavaTemps(), this->n(2));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->sliderMaximum))->put(javaRaw(layer), maximum));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->sliderValues))->put(javaRaw(layer), JavaTemps().keep(Math::min(maximum, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->sliderValues))->getOrDefault(javaRaw(layer), 0.0))))));
    

                        if((JavaTemps(), javaHere(this->state)->hasViewControl(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->control()))->setMaximum(maximum));
    

                                    }
                                
break;

                    

                            }
                    

case 255 /* BitmapText::SetTint */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->setTint(JavaTemps().keep(GDInstruction::tintColor(JavaTemps().keep(this->s(1))))));
    
break;

                    
}
case 256 /* BitmapText::BitmapTextObject::SetText */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->setText(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((JavaObjects::equals("+", JavaTemps().keep(this->p(1)))
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->bitmapText))->text()
                                :

                            ""))); return JavaString::valueOf(std::move(javaOrdered1)) +JavaString::valueOf(JavaTemps().keep(this->s(2))); }())));
    
break;

                    
}
case 257 /* BehaviorRemapper::RemapForPlatformer::SetCustom */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(2))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(3))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(this->p(4))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->p(5))); return javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->mapControls(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(this->p(6))); }());
    
break;

                    
}
case 258 /* Recolorizer::SpriteRecolorizer::Recolorize */:  case 259 /* Recolorizer::PanelSpriteRecolorizer::Recolorize */:  case 260 /* Recolorizer::TiledSpriteRecolorizer::Recolorize */: {(JavaTemps(), this->recolor(javaRaw(layer)));
    
break;

                    
}
case 261 /* Recolorizer::SpriteRecolorizer::ResetColor */:  case 262 /* Recolorizer::PanelSpriteRecolorizer::ResetColor */:  case 263 /* Recolorizer::TiledSpriteRecolorizer::ResetColor */: {(JavaTemps(), javaHere(layer)->recolorizer= GDRecolorizer::EMPTY);
    
break;

                    
}
case 264 /* ChangeColor */: {
    int32_t tint = (JavaTemps(), JavaString::contains(JavaTemps().keep(this->p(1)), "RandomColor::")
                        ?
                                ((-16777216 /*0xff000000*/) | javaHere(this->util)->Random(0xffffff))
                                :

                            GDInstruction::tintColor(JavaTemps().keep(this->s(1))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->basicColor= javaHere(this->util)->createTint(tint); }());
    
(JavaTemps(), javaHere(layer)->setBasicColor(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor)));
    
break;

                    
}
case 265 /* ResizableCapability::ResizableBehavior::SetWidth */:  case 266 /* ResizableCapability::ResizableBehavior::SetHeight */: {
    bool changeWidth = (JavaTemps(), JavaString::endsWith(javaRaw(this->type), "::SetWidth"));;
    

    int32_t dimension = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->adjusted(JavaTemps().keep(changeWidth
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width)
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)), 2))))))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->updateSize(JavaTemps().keep(changeWidth
                        ?
                                dimension
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width)), JavaTemps().keep(changeWidth
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)
                                :

                            dimension)));
    
(JavaTemps(), javaHere(layer)->updateSize());
    
break;

                    
}
case 267 /* TiledSpriteObject::Width */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width), 1))))))))); return javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->updateSize(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)); }());
    
(JavaTemps(), javaHere(layer)->updateSize());
    
break;

                    
}
case 268 /* OpacityCapability::OpacityBehavior::SetValue */:  case 269 /* TiledSpriteObject::SetOpacity */:  case 270 /* PanelSpriteButton::PanelSpriteButton::SetOpacity */:  case 271 /* BitmapText::BitmapTextObject::SetOpacity */:  case 272 /* Opacity */: {
    int32_t operatorIndex = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "OpacityCapability::OpacityBehavior::SetValue")
                        ?
                                2
                                :

                            1);;
    

    double value = (JavaTemps(), this->n(operatorIndex +1));;
    

    double opacity= 0.0;;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(operatorIndex)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {(JavaTemps(), opacity= javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity +value);
    
break;

                    
}
case 1 /* - */: {(JavaTemps(), opacity= javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity -value);
    
break;

                    
}
case 2 /*  */: {(JavaTemps(), opacity= javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity *value);
    
break;

                    
}
case 3 /* / */: {(JavaTemps(), opacity= value == 0
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity)
                                :

                            javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity /javaDivisor(javaRaw(value)));
    
break;

                    
}
default: {opacity= value;
    
}

        }       
        
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, opacity)))))));
    
(JavaTemps(), javaHere(layer)->updateGDObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)));
    
break;

                    
}
case 273 /* ScalableCapability::ScalableBehavior::SetValue */: {
    float scale = (JavaTemps(), static_cast<float>(JavaTemps().keep(this->adjusted(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX), 2))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX= scale);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY= scale);
    
(JavaTemps(), javaHere(layer)->setScalable());
    
(JavaTemps(), javaHere(layer)->updateGDObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)));
    
break;

                    
}
case 274 /* Rotate */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->rotate(javaRaw(layer), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(1))); return javaOrdered1 *javaHere(this->util)->TimeDelta(); }())));
    
break;

                    
}
case 275 /* ChangeDirection */:  case 276 /* SetAngle */: {
    double delta = (JavaTemps(), this->n(2));;
    

    int16_t previous = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep((JavaObjects::equals("+", JavaTemps().keep(this->p(1)))
                        ?
                                previous +delta
                                :

                            (JavaObjects::equals("-", JavaTemps().keep(this->p(1)))
                        ?
                                previous -delta
                                :

                            delta))))), javaRaw(layer)));
    
break;

                    
}
case 277 /* Arreter */:  case 278 /* ClearForces */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->stop(javaRaw(layer)));
    
break;

                    
}
case 279 /* SetStringObjectVariable */: {
    std::string prefix = (JavaTemps(), JavaObjects::equals("+", JavaTemps().keep(this->p(2))) && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(this->variables)->has(std::move(javaOrdered1), JavaTemps().keep(this->p(1))); }()
                        ?
                                JavaString::valueOf(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(this->variables)->get(std::move(javaOrdered1), JavaTemps().keep(this->p(1))); }()))
                                :

                            "");;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf(JavaTemps().keep(this->s(3))))); }());
    
break;

                    
}
case 280 /* CancellableDraggable::CancellableDraggable::CancelLastDragging */:  case 281 /* CancellableDraggable::CancellableDraggable::CancelLastDraggingS */: {
                        if((JavaTemps(), javaHere(this->selection)->size() == 1 || javaHere(this->state)->dropped(javaRaw(layer))))
                        
                                    {
                                    
    double milliseconds = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->n(2))); return javaOrdered1 *(JavaString::endsWith(javaRaw(this->type), "DraggingS")
                        ?
                                1000
                                :

                            1); }());;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::round(milliseconds))); return javaHere(this->state)->cancelDrag(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(this->s(3))); }());
    

                                    }
                                
break;

                    
}
case 282 /* Sticker::Sticker::Unstick */: {(JavaTemps(), javaHere(this->state)->unstick(javaRaw(layer)));
    
break;

                    
}
case 283 /* Sticker::Sticker::Stick */: {
    JavaFin<ArrayList<GDGameLayer*>*> bases = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(this->p(2)), javaRaw(bases)));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(bases))))
                        
                                    {
                                    
    JavaVar<GDGameLayer*> base = (JavaTemps(), javaFresh(this->sourceLayer(javaRaw(bases))));;
    

                        if((JavaTemps(), this->instanceFilters.javaLength() > 0 && bases->size() > 1))
                        
                                    {
                                    
                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(bases)); }))
                            {

                        if((JavaTemps(), GDInstruction::intersects(javaRaw(layer), javaRaw(candidate))))
                        
                                    {
                                    base= candidate;
    
break;

                    

                                    }
                                
}


                                    }
                                
(JavaTemps(), javaHere(this->state)->stick(javaRaw(layer), javaRaw(base)));
    

                                    }
                                
break;

                    
}
case 284 /* SetObjectVariableAsBoolean */:  case 285 /* SetBooleanObjectVariable */: {
                        if((JavaTemps(), JavaString::equalsIgnoreCase("Toggle", JavaTemps().keep(this->p(2)))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return this->toggle(std::move(javaOrdered1), JavaTemps().keep(this->p(1))); }());
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(Boolean::parseBoolean(JavaTemps().keep(this->p(2))) || JavaObjects::equals("yes", JavaTemps().keep(this->p(2))))); }());
    

                        }
                            
break;

                    
}
case 286 /* ToggleObjectVariableAsBoolean */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return this->toggle(std::move(javaOrdered1), JavaTemps().keep(this->p(1))); }());
    
break;

                    
}
case 287 /* PushStringToObjectVariable */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return javaHere(this->variables)->pushString(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->s(2))); }());
    
break;

                    
}
case 288 /* ObjectVariableRemoveAt */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return javaHere(this->variables)->resize(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->n(2)))), int32_t(0), false); }());
    
break;

                    
}
case 289 /* PushNumberToObjectVariable */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->p(1))); return javaHere(this->variables)->resize(std::move(javaOrdered1), std::move(javaOrdered2), int32_t(0), JavaTemps().keep(this->n(2)), true); }());
    
break;

                    
}
default: {
    std::string effect = (JavaTemps(), this->s(1));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->hasEffect(effect)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<HashMap<std::string, std::string>*> effects = (JavaTemps(), javaFresh(javaHere(this->state)->effects(javaRaw(layer))));;
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->type), "EnableEffect")))
                        
                                    {
                                    (JavaTemps(), javaHere(effects)->put(effect, JavaTemps().keep(Boolean::toString(JavaTemps().keep(JavaObjects::equals("yes", JavaTemps().keep(this->p(2))) || JavaObjects::equals("oui", JavaTemps().keep(this->p(2))))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(effect) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(this->s(2))))); return javaHere(effects)->put(std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals(javaRaw(this->type), "SetEffectDoubleParameter")
                        ?
                                JavaString::numberText(JavaTemps().keep(this->n(3)))
                                :

                            this->s(3))); }());
    

                        }
                            
(JavaTemps(), this->applyEffectColor(javaRaw(layer), effect, javaRaw(effects)));
    
}

        }       
        
    
}


    auto GDInstruction::tintColor(std::string color) -> int32_t{

                        if((JavaTemps(), JavaString::length(color) == 7 && JavaString::startsWith(color, "#")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((-16777216 /*0xff000000*/) | Integer.parseInt(JavaTemps().keep(JavaString::substring(color, 1)), 16));

                                    }
                                

    int32_t first = (JavaTemps(), JavaString::indexOf(color, ';'));;
    

    int32_t last = (JavaTemps(), JavaString::lastIndexOf(color, ';'));;
    

                        if(first < 1 || last <= first)
                        
                                    {
                                    throw (JavaTemps(), NumberFormatException(color));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorUtil::getInstance()))->getARGB(255, JavaTemps().keep(Integer.parseInt(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(color, int32_t(0), javaRaw(first))))))), JavaTemps().keep(Integer.parseInt(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(color, first +1, last)))))), JavaTemps().keep(Integer.parseInt(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(color, last +1))))))));;
}


    auto GDInstruction::applyEffectColor(GDGameLayer* layer, std::string effect, HashMap<std::string, std::string>* effects) -> void{

    std::string color = (JavaTemps(), javaHere(effects)->getOrDefault(JavaTemps().keep(JavaString::valueOf(effect) +JavaString::valueOf("/color")), ""));;
    

                        if((JavaTemps(), JavaObjects::equals("false", JavaTemps().keep(javaHere(effects)->get(effect)))))
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals(effect, JavaTemps().keep(javaHere(effects)->get("/activeColor"))) && javaHere(JavaTemps().keep(javaHere(this->state)->originalColors))->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->basicColor= javaHere(JavaTemps().keep(javaHere(this->state)->originalColors))->remove(javaRaw(layer)); }());
    
(JavaTemps(), javaHere(layer)->setBasicColor(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor)));
    
(JavaTemps(), javaHere(effects)->remove("/activeColor"));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaString::isEmpty(color)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t argb= 0;;
    

        try {
            (JavaTemps(), argb= GDInstruction::tintColor(color));
    

                //: 
} catch(NumberFormatException& invalidColor_javaThrown)
            { const auto invalidColor_javaHeld = javaCaught(invalidColor_javaThrown); NumberFormatException& invalidColor = *invalidColor_javaHeld.get(); (void) invalidColor;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}


                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->originalColors))->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->originalColors))->put(javaRaw(layer), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor)));
    

                                    }
                                
(JavaTemps(), javaHere(effects)->put("/activeColor", effect));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(javaOrdered1)->basicColor= javaHere(JavaTemps().keep(SmallBasicColorCacheFactory::getInstance()))->getAndOrCreate(argb); }());
    
(JavaTemps(), javaHere(layer)->setBasicColor(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->basicColor)));
    
}


    auto GDInstruction::clamp(int32_t offset, int32_t min, int32_t max, int32_t size) -> int32_t{

                        if(max -min < size)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return min +(max -min -size) /2;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(min, JavaTemps().keep(Math::min(offset, max -size))));;
}


    auto GDInstruction::expressionProperty(GDObject* anyType, std::string name) -> double{

                        if((JavaTemps(), JavaObjects::equals("ClampCamera", javaRaw(this->type)) || JavaObjects::equals("SetCameraCenterX", javaRaw(this->type)) || JavaObjects::equals("SetCameraCenterY", javaRaw(this->type))))
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals("X", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); return javaOrdered1_1 +javaHere(this->state)->cameraLeft(JavaTemps().keep(javaHere(anyType)->gdLayerName)); }())); return javaOrdered1 -javaHere(this->state)->projectedOrigin(JavaTemps().keep(javaHere(anyType)->gdLayerName), true); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Y", name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); return javaOrdered1_1 +javaHere(this->state)->cameraTop(JavaTemps().keep(javaHere(anyType)->gdLayerName)); }())); return javaOrdered1 -javaHere(this->state)->projectedOrigin(JavaTemps().keep(javaHere(anyType)->gdLayerName), false); }());

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::expressionProperty(javaRaw(anyType), name));;
}


    auto GDInstruction::pickedViewLayer() -> GDGameLayer*{

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(this->context)); }))
                            {

                        if((JavaTemps(), layer != 
                                    nullptr
                                 && javaHere(this->selection)->contains(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(layer);

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->selection)->get(int32_t(0)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::clampCamera() -> void{

    std::string name = (JavaTemps(), this->s(5));;
    

    int32_t width = (JavaTemps(), javaHere(this->util)->SceneWindowWidth());;
    

    int32_t height = (JavaTemps(), javaHere(this->util)->SceneWindowHeight());;
    

    double zoom = (JavaTemps(), javaHere(this->state)->cameraZoom(name));;
    

    int32_t visibleWidth = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(width /javaDivisor(zoom))))))));;
    

    int32_t visibleHeight = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(height /javaDivisor(zoom))))))));;
    

    int32_t dx = (width -visibleWidth) /2;;
    

    int32_t dy = (height -visibleHeight) /2;;
    

    int32_t left = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(1))) -dx);;
    

    int32_t top = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(2))) -dy);;
    

    int32_t right = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(3))) -dx);;
    

    int32_t bottom = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->n(4))) -dy);;
    
(JavaTemps(), javaHere(this->state)->limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstruction::clamp(JavaTemps().keep(javaHere(this->state)->cameraLeft(name)), left, right, visibleWidth))); return this->setCameraOrigin(name, std::move(javaOrdered1), JavaTemps().keep(GDInstruction::clamp(JavaTemps().keep(javaHere(this->state)->cameraTop(name)), top, bottom, visibleHeight))); }());
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::moveCamera(bool horizontal) -> bool{

    std::string name = (JavaTemps(), this->s(3));;
    

    int32_t left = (JavaTemps(), javaHere(this->state)->cameraLeft(name));;
    

    int32_t top = (JavaTemps(), javaHere(this->state)->cameraTop(name));;
    

    int32_t halfSize = (JavaTemps(), (horizontal
                        ?
                                javaHere(this->util)->SceneWindowWidth()
                                :

                            javaHere(this->util)->SceneWindowHeight()) /2);;
    

    int32_t center = (horizontal
                        ?
                                left
                                :

                            top) +halfSize;;
    

    double operand = (JavaTemps(), this->n(2));;
    

    int32_t next= 0;;
    



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(this->p(1)), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/", "=", ""}; return labels; }))) {
            case 0 /* + */: {next= javaNumberCast<int32_t>((center +operand));
    
break;

                    
}
case 1 /* - */: {next= javaNumberCast<int32_t>((center -operand));
    
break;

                    
}
case 2 /*  */: {next= javaNumberCast<int32_t>((center *operand));
    
break;

                    
}
case 3 /* / */: {
                        if(operand == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), next= javaNumberCast<int32_t>(JavaTemps().keep((center /javaDivisor(operand)))));
    
break;

                    
}
case 4 /* = */:  case 5 /*  */: {next= javaNumberCast<int32_t>(operand);
    
break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Camera operator ") +JavaString::valueOf(JavaTemps().keep(this->p(1))))));
}

        }       
        
    

                        if(this->roomView)
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->centerWorldView(name, horizontal
                        ?
                                next -halfSize
                                :

                            left, horizontal
                        ?
                                top
                                :

                            next -halfSize));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->setCameraOrigin(name, horizontal
                        ?
                                next -halfSize
                                :

                            left, horizontal
                        ?
                                top
                                :

                            next -halfSize));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::setCameraOrigin(std::string name, int32_t nextX, int32_t nextY) -> void{

                        if((JavaTemps(), javaHere(this->state)->hasPhysics() || javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->hasBodies()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->state)->centerWorldView(name, nextX, nextY));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t deltaX = (JavaTemps(), javaHere(this->state)->cameraLeft(name) -nextX);;
    

    int32_t deltaY = (JavaTemps(), javaHere(this->state)->cameraTop(name) -nextY);;
    

                        if(deltaX == 0 && deltaY == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<AllBinaryGameLayerManager*> manager = (JavaTemps(), javaFresh(javaHere(this->state)->layerManager));;
    

                        if(manager != 
                                    nullptr
                                )
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;(JavaTemps(), i < manager->getSize()); i++)
        {

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(manager->getLayerAt(i))) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(manager->getLayerAt(i)))));;
    

                        if((JavaTemps(), JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(javaHere(layer)->getXP() +deltaX), JavaTemps().keep(javaHere(layer)->getYP() +deltaY), JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->timeDelta)));
    

                                    }
                                

                                    }
                                
}


                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->cameraX))->put(name, nextX));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->cameraY))->put(name, nextY));
    
}


    auto GDInstruction::hit(double x, double y, double dx, double dy, double left, double top, double right, double bottom, bool far) -> double{

    double enter = 0;;
    

    double exit = 1;;
    

                        if(dx == 0)
                        
                                    {
                                    
                        if(x < left || x > right)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Double.NaN;

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), enter= Math::max(enter, JavaTemps().keep(((dx > 0
                        ?
                                left
                                :

                            right) -x) /javaDivisor(dx))));
    
(JavaTemps(), exit= Math::min(exit, JavaTemps().keep(((dx > 0
                        ?
                                right
                                :

                            left) -x) /javaDivisor(dx))));
    

                        }
                            

                        if(dy == 0)
                        
                                    {
                                    
                        if(y < top || y > bottom)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Double.NaN;

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), enter= Math::max(enter, JavaTemps().keep(((dy > 0
                        ?
                                top
                                :

                            bottom) -y) /javaDivisor(dy))));
    
(JavaTemps(), exit= Math::min(exit, JavaTemps().keep(((dy > 0
                        ?
                                bottom
                                :

                            top) -y) /javaDivisor(dy))));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(enter > exit
                        ?
                                javaRaw(Double.NaN)
                                :

                            (far
                        ?
                                exit
                                :

                            enter));;
}


    auto GDInstruction::boxHit(GDInstructionState* state, double distance, double left, double top, double right, double bottom, double z, double depth) -> double{

    double dx = (JavaTemps(), javaHere(state)->rayDX *distance);;
    

    double dy = (JavaTemps(), javaHere(state)->rayDY *distance);;
    

    double entry = (JavaTemps(), GDInstruction::hit(JavaTemps().keep(javaHere(state)->rayX), JavaTemps().keep(javaHere(state)->rayY), dx, dy, left, top, right, bottom, false));;
    

    double exit = (JavaTemps(), GDInstruction::hit(JavaTemps().keep(javaHere(state)->rayX), JavaTemps().keep(javaHere(state)->rayY), dx, dy, left, top, right, bottom, true));;
    

    double dz = (JavaTemps(), javaHere(state)->rayDZ *distance);;
    

                        if(dz == 0)
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(state)->rayZ < z || javaHere(state)->rayZ > z +depth))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Double.NaN;

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), entry= javaFresh(Math::max(javaRaw(entry), JavaTemps().keep(((dz > 0
                        ?
                                z
                                :

                            z +depth) -javaHere(state)->rayZ) /javaDivisor(dz)))));
    
(JavaTemps(), exit= Math::min(exit, JavaTemps().keep(((dz > 0
                        ?
                                z +depth
                                :

                            z) -javaHere(state)->rayZ) /javaDivisor(dz))));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(entry <= exit
                        ?
                                entry *distance
                                :

                            javaRaw(Double.NaN));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::castViewRay(JavaArray<GDGameLayer*> picked) -> bool{

                        if((JavaTemps(), !javaHere(this->state)->hasViewRay))
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException("Camera view ray unavailable"));

                                    }
                                

    double range = (JavaTemps(), this->n(2));;
    

                        if(!(range > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->p(1))); return this->collect(std::move(javaOrdered1), javaRaw(this->selection)); }());
    

    int32_t best =  -1;;
    

    double nearest = Double.POSITIVE_INFINITY;;
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(this->selection)->size()); index++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(this->selection)->get(index)));;
    

                        if((JavaTemps(), javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(anyType), "ProjectionDepth")))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double z = (JavaTemps(), JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(javaRaw(anyType), "ProjectionZ")))));;
    

    double depth = (JavaTemps(), JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(javaRaw(anyType), "ProjectionDepth")))));;
    

    double hit = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X2())); return GDInstruction::boxHit(std::move(javaOrdered1), range, std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), JavaTemps().keep(javaHere(anyType)->Y2()), z, depth); }());;
    

                        if(hit < nearest)
                        
                                    {
                                    nearest= hit;
    
best= index;
    

                                    }
                                
}


                        if(best < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), javaHere(this->state)->intersectionX= javaFresh(javaHere(this->state)->rayX +nearest *javaHere(this->state)->rayDX));
    
(JavaTemps(), javaHere(this->state)->intersectionY= javaFresh(javaHere(this->state)->rayY +nearest *javaHere(this->state)->rayDY));
    
(JavaTemps(), this->pick(picked, JavaTemps().keep(javaHere(this->selection)->get(best))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GDInstruction::RayMask::RayMask(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstruction::RayMask::RayMask(std::string name, int32_t animation, JavaArray<JavaArray<double>> polygons) : RayMask(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(name, animation, polygons));
        }
        
auto GDInstruction::RayMask::javaConstruct(std::string name, int32_t animation, JavaArray<JavaArray<double>> polygons) -> void
            {
this->name= name;
    
this->animation= animation;
    
this->polygons= polygons;
    
}

decltype(GDInstruction::NO_MASKS) GDInstruction::NO_MASKS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<RayMask*>(0));

    auto GDInstruction::withRayMask(std::string name, int32_t animation, JavaArray<JavaArray<double>> polygons) -> GDInstruction*{

    JavaArray<RayMask*> masks = (JavaTemps(), JavaArray<RayMask*>(JavaTemps().keep(this->rayMasks.javaLength() +1)));;
    
(JavaTemps(), System.arraycopy(javaRaw(this->rayMasks), int32_t(0), javaRaw(masks), int32_t(0), JavaTemps().keep(this->rayMasks.javaLength())));
    
(JavaTemps(), masks[this->rayMasks.javaLength()]= javaFresh(JavaNew<RayMask>(name, animation, polygons).get()));
    
this->rayMasks= masks;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this;
}


    auto GDInstruction::hitPolygon(JavaArray<double> points, double x, double y, double dx, double dy, bool far) -> double{

    double best = Double.NaN;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < points.javaLength()); i += 2)
        {

    int32_t next = (JavaTemps(), javaRemainder((i +2), JavaTemps().keep(points.javaLength())));;
    

    double edgeX = (JavaTemps(), points[next] -points[i]);;
    

    double edgeY = (JavaTemps(), points[next +1] -points[i +1]);;
    

    double cross = dx *edgeY -dy *edgeX;;
    

                        if((JavaTemps(), Math::abs(cross) < 1e-10))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double px = (JavaTemps(), points[i] -x);;
    

    double py = (JavaTemps(), points[i +1] -y);;
    

    double t = (JavaTemps(), (px *edgeY -py *edgeX) /javaDivisor(cross));;
    

    double u = (JavaTemps(), (px *dy -py *dx) /javaDivisor(cross));;
    

                        if(u < 0 || u > 1 || t < 0 || t > 1)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), Double.isNaN(best) || (far
                        ?
                                t > best
                                :

                            t < best)))
                        
                                    {
                                    best= t;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return best;
}


    auto GDInstruction::spriteHit(GDObject* anyType, double x, double y, double dx, double dy, bool far) -> double{

                        for (JavaFin<RayMask*> mask : javaRange([&] { return javaIterable(javaRaw(this->rayMasks)); }))
                            {

                        if((JavaTemps(), !JavaObjects::equals(JavaTemps().keep(mask->name), JavaTemps().keep(javaHere(anyType)->name)) || mask->animation != javaHere(anyType)->animation))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), javaHere(anyType)->scaleX == 0 || javaHere(anyType)->scaleY == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Double.NaN;

                                    }
                                

    double originX = (JavaTemps(), javaHere(anyType)->scaleX < 0
                        ?
                                javaHere(anyType)->X2()
                                :

                            javaHere(anyType)->X());;
    

    double originY = (JavaTemps(), javaHere(anyType)->scaleY < 0
                        ?
                                javaHere(anyType)->Y2()
                                :

                            javaHere(anyType)->Y());;
    

    double best = Double.NaN;;
    

                        for (JavaArray<double> polygon : javaRange([&] { return javaIterable(JavaTemps().keep(mask->polygons)); }))
                            {

    double t = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((x -originX) /javaDivisor(JavaTemps().keep(javaHere(anyType)->scaleX)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep((y -originY) /javaDivisor(JavaTemps().keep(javaHere(anyType)->scaleY)))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(dx /javaDivisor(JavaTemps().keep(javaHere(anyType)->scaleX)))); return GDInstruction::hitPolygon(polygon, std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(dy /javaDivisor(JavaTemps().keep(javaHere(anyType)->scaleY))), far); }());;
    

                        if((JavaTemps(), Double.isNaN(best) || (far
                        ?
                                t > best
                                :

                            t < best)))
                        
                                    {
                                    best= t;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return best;
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X2())); return GDInstruction::hit(x, y, dx, dy, std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(javaHere(anyType)->Y2()), far); }());;
}


                //@Throws(Exception.constructor)
            
    auto GDInstruction::raycast(JavaArray<GDGameLayer*> picked) -> bool{

    double x = (JavaTemps(), this->n(1));;
    

    double y = (JavaTemps(), this->n(2));;
    

    bool polar = (JavaTemps(), JavaObjects::equals(javaRaw(this->type), "Raycast"));;
    

    double first = (JavaTemps(), this->n(3));;
    

    double second = (JavaTemps(), this->n(4));;
    

    double dx = (JavaTemps(), polar
                        ?
                                Math::cos(JavaTemps().keep(Math::toRadians(javaRaw(first)))) *second
                                :

                            first -x);;
    

    double dy = (JavaTemps(), polar
                        ?
                                Math::sin(JavaTemps().keep(Math::toRadians(javaRaw(first)))) *second
                                :

                            second -y);;
    

    bool far = this->inverted;;
    

    double best = far
                        ?
                                 -1
                                :

                            2;;
    

    int32_t found =  -1;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->selection)->size()); i++)
        {

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->selection)->get(i)))->gdObject));;
    

    double radians = (JavaTemps(), Math::toRadians(JavaTemps().keep(polar
                        ?
                                javaHere(anyType)->Angle()
                                :

                            0)));;
    

    double cos = (JavaTemps(), Math::cos(radians));;
    

    double sin = (JavaTemps(), Math::sin(radians));;
    

    double ox = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(x +this->originX *Math::abs(JavaTemps().keep(javaHere(anyType)->scaleX)))); return javaOrdered1 -javaHere(anyType)->CenterX(); }());;
    

    double oy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(y +this->originY *Math::abs(JavaTemps().keep(javaHere(anyType)->scaleY)))); return javaOrdered1 -javaHere(anyType)->CenterY(); }());;
    

    double fraction = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->CenterX() +ox *cos +oy *sin)); return this->spriteHit(javaRaw(anyType), std::move(javaOrdered1), JavaTemps().keep(javaHere(anyType)->CenterY() +oy *cos -ox *sin), dx *cos +dy *sin, dy *cos -dx *sin, far); }());;
    

                        if(far
                        ?
                                fraction >= best
                                :

                            fraction <= best)
                        
                                    {
                                    best= fraction;
    
found= i;
    

                                    }
                                
}


                        if(found < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->set(std::move(javaOrdered1), JavaTemps().keep(this->p(5)), x +best *dx); }());
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->set(std::move(javaOrdered1), JavaTemps().keep(this->p(6)), y +best *dy); }());
    

                        if(this->resultNode >= 0)
                        
                                    {
                                    
    JavaFin<GDInstanceSelection*> hits = (JavaTemps(), javaFresh(javaHere(this->state)->picks(javaRaw(this->resultNode))));;
    

                        for (JavaFin<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(this->selection)); }))
                            {
(JavaTemps(), hits->consider(javaRaw(target)));
    
}

(JavaTemps(), hits->include(JavaTemps().keep(javaHere(this->selection)->get(found))));
    

                                    }
                                
(JavaTemps(), this->pick(picked, JavaTemps().keep(javaHere(this->selection)->get(found))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDInstruction::javaFields() -> void{
(JavaTemps(), this->creationBindings= javaFresh(JavaNew<ArrayList<GDExtensionObjectList*>>().get()));
    
this->orbitDefaults= GDInstruction::NO_ORBIT;
    
(JavaTemps(), this->namedObjects= javaFresh(JavaNew<HashMap<std::string, GDExtensionObjectList*>>().get()));
    
(JavaTemps(), this->dungeonImages= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
(JavaTemps(), this->sliceImages= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
this->recolorImages= GDInstruction::NO_RECOLOR_IMAGES;
    
this->recolorNames= GDInstruction::NO_RECOLOR_NAMES;
    
this->targetCollision=  -1;
    
this->collisionContext= GDInstruction::NO_PICK;
    
this->createSource= GDInstruction::NO_PICK;
    
this->collisionActionOffset=  -1;
    
(JavaTemps(), this->choiceBounds= javaFresh(JavaArray<int32_t>(0)));
    
this->choiceName= "";
    
(JavaTemps(), this->selectionBoxes= javaFresh(JavaArray<GDExtensionObjectList*>(0)));
    
(JavaTemps(), this->floodTiles= javaFresh(JavaArray<GDExtensionObjectList*>(0)));
    
this->bubble= GDChatBubble::NONE;
    
(JavaTemps(), this->bubbleText= javaFresh(JavaArray<GDExtensionObjectList*>(0)));
    
(JavaTemps(), this->bubbleInitial= javaFresh(JavaArray<std::string>(0)));
    
this->resultNode=  -1;
    
this->saveBindings= GDInstruction::NO_SAVE_BINDINGS;
    
this->sceneConditionArguments=  -1;
    
this->directoryResult= "";
    
this->testerControls= GDInstruction::NO_TESTER_CONTROLS;
    
this->absorptionSource=  -1;
    
this->absorptionTarget=  -1;
    
(JavaTemps(), this->numberFilters= javaFresh(JavaNew<ArrayList<JavaArray<std::string>>>().get()));
    
(JavaTemps(), this->stringFilters= javaFresh(JavaNew<ArrayList<JavaArray<std::string>>>().get()));
    
(JavaTemps(), this->captionFilters= javaFresh(JavaNew<ArrayList<JavaArray<std::string>>>().get()));
    
(JavaTemps(), this->behaviorExpressions= javaFresh(JavaNew<HashMap<std::string, GDNode*>>().get()));
    
this->behaviorDefaults= GDInstruction::NO_DEFAULTS;
    
this->healthDefaults= GDInstruction::NO_HEALTH_DEFAULTS;
    
this->buttonFilter= "";
    
this->objectSlot=  -1;
    
this->collisionSlot=  -1;
    
this->pairFrame=  -1;
    
this->cameraPointer=  -1;
    
(JavaTemps(), this->spawnTarget= javaFresh(JavaArray<GDExtensionObjectList*>(1)));
    
this->rayMasks= GDInstruction::NO_MASKS;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_CPP

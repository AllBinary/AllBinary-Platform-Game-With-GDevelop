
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDGameLayer.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Double.h"
        
#include <javax/microedition/khronos/opengles/GL.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/AndroidUtil.h>

      
#include <org/allbinary/game/canvas/GDPathMotion.h>

      
#include <org/allbinary/game/canvas/GDTitleMenu.h>

      
#include <org/allbinary/game/canvas/GDUpgradePicker.h>

      
#include <org/allbinary/game/canvas/GDGamepadTester.h>

      
#include <org/allbinary/game/canvas/GDWeaponHud.h>

      
#include <org/allbinary/game/canvas/GDCharacterSelector.h>

      
#include <org/allbinary/game/canvas/GDQuestUI.h>

      
#include <org/allbinary/game/canvas/GDGameOverDialog.h>

      
#include <org/allbinary/game/canvas/GDDialogueBox.h>

      
#include <org/allbinary/game/canvas/GDFlashTransition.h>

      
#include <org/allbinary/game/canvas/GDRecolorizer.h>

      
#include <org/allbinary/game/canvas/GDSettingsDialog.h>

      
#include <org/allbinary/game/canvas/GDShopDialog.h>

      
#include <javax/microedition/lcdui/NullGraphics.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/IndexedAnimationBehavior.h>

      
#include <org/allbinary/animation/NullIndexedAnimationFactory.h>

      
#include <org/allbinary/animation/NullRotationAnimationFactory.h>

      
#include <org/allbinary/animation/RotationAnimation.h>

      
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.h>

      
#include <org/allbinary/animation/text/TextChangeListener.h>

      
#include <org/allbinary/canvas/Processor.h>

      
#include <org/allbinary/game/combat/CombatBaseBehavior.h>

      
#include <org/allbinary/game/combat/damage/DamageableBaseBehavior.h>

      
#include <org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/layout/GDVideoTimeline.h>

      
#include <org/allbinary/game/identification/Group.h>

      
#include <org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>

      
#include <org/allbinary/game/multiplayer/layer/RemoteInfo.h>

      
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>

      
#include <org/allbinary/game/physics/velocity/DragVelocityBehavior.h>

      
#include <org/allbinary/game/physics/velocity/VelocityBehaviorBase.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/math/ScaleFactorFactory.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/math/FrameUtil.h>

      
#include <org/allbinary/media/ScaleProperties.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/view/ViewPosition.h>

      
#include <org/allbinary/view/ViewPositionBase.h>

      
#include <org/allbinary/animation/text/TextInterface.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#elif __has_include("ResetAnimationBehavior.h")
#include "ResetAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#elif __has_include("GDTwodBehavior.h")
#include "GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDBitmapText.h")
#include "org/allbinary/game/layer/GDBitmapText.h"
#elif __has_include("GDBitmapText.h")
#include "GDBitmapText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRectanglePath.h")
#include "org/allbinary/game/layer/GDRectanglePath.h"
#elif __has_include("GDRectanglePath.h")
#include "GDRectanglePath.h"
#endif
#if __has_include("org/allbinary/game/layer/GDStrokeSurface.h")
#include "org/allbinary/game/layer/GDStrokeSurface.h"
#elif __has_include("GDStrokeSurface.h")
#include "GDStrokeSurface.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPrimitiveDrawing.h")
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#elif __has_include("GDPrimitiveDrawing.h")
#include "GDPrimitiveDrawing.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAbilityBar.h")
#include "org/allbinary/game/layer/GDAbilityBar.h"
#elif __has_include("GDAbilityBar.h")
#include "GDAbilityBar.h"
#endif
#if __has_include("org/allbinary/game/layer/GDViewControl.h")
#include "org/allbinary/game/layer/GDViewControl.h"
#elif __has_include("GDViewControl.h")
#include "GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMarchingField.h")
#include "org/allbinary/game/layer/GDMarchingField.h"
#elif __has_include("GDMarchingField.h")
#include "GDMarchingField.h"
#endif
#if __has_include("org/allbinary/game/layer/GDScrollView.h")
#include "org/allbinary/game/layer/GDScrollView.h"
#elif __has_include("GDScrollView.h")
#include "GDScrollView.h"
#endif
#if __has_include("org/allbinary/game/layer/GDButtonEffect.h")
#include "org/allbinary/game/layer/GDButtonEffect.h"
#elif __has_include("GDButtonEffect.h")
#include "GDButtonEffect.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#elif __has_include("GDRichText.h")
#include "GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDParticleEmitter.h")
#include "org/allbinary/game/layer/GDParticleEmitter.h"
#elif __has_include("GDParticleEmitter.h")
#include "GDParticleEmitter.h"
#endif
#if __has_include("org/allbinary/game/layer/GDSkeletalSprite.h")
#include "org/allbinary/game/layer/GDSkeletalSprite.h"
#elif __has_include("GDSkeletalSprite.h")
#include "GDSkeletalSprite.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTiledScene.h")
#include "org/allbinary/game/layer/GDTiledScene.h"
#elif __has_include("GDTiledScene.h")
#include "GDTiledScene.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMutableGrid.h")
#include "org/allbinary/game/layer/GDMutableGrid.h"
#elif __has_include("GDMutableGrid.h")
#include "GDMutableGrid.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#elif __has_include("GDCameraProjection.h")
#include "GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRenderView.h")
#include "org/allbinary/game/layer/GDRenderView.h"
#elif __has_include("GDRenderView.h")
#include "GDRenderView.h"
#endif
#if __has_include("org/allbinary/game/layer/GDLightMap.h")
#include "org/allbinary/game/layer/GDLightMap.h"
#elif __has_include("GDLightMap.h")
#include "GDLightMap.h"
#endif
#if __has_include("org/allbinary/game/layer/GDLevelSelector.h")
#include "org/allbinary/game/layer/GDLevelSelector.h"
#elif __has_include("GDLevelSelector.h")
#include "GDLevelSelector.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMinimap.h")
#include "org/allbinary/game/layer/GDMinimap.h"
#elif __has_include("GDMinimap.h")
#include "GDMinimap.h"
#endif
#if __has_include("org/allbinary/game/layer/GDChatBubble.h")
#include "org/allbinary/game/layer/GDChatBubble.h"
#elif __has_include("GDChatBubble.h")
#include "GDChatBubble.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#elif __has_include("ScalableBaseProcessor.h")
#include "ScalableBaseProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/ResetRotationAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetRotationAnimationBehavior.h"
#elif __has_include("ResetRotationAnimationBehavior.h")
#include "ResetRotationAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDThreedBehavior.h")
#include "org/allbinary/game/layer/GDThreedBehavior.h"
#elif __has_include("GDThreedBehavior.h")
#include "GDThreedBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif
//#include "org/allbinary/game/layer/MoveAndUpdateProcessor.h"
#if __has_include("org/allbinary/game/layer/GDIndividualAnimationBehavior.h")
#include "org/allbinary/game/layer/GDIndividualAnimationBehavior.h"
#elif __has_include("GDIndividualAnimationBehavior.h")
#include "GDIndividualAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableProcessor.h")
#include "org/allbinary/game/layer/ScalableProcessor.h"
#elif __has_include("ScalableProcessor.h")
#include "ScalableProcessor.h"
#endif
//#include "org/allbinary/game/layer/MoveProcessor.h"
//#include "org/allbinary/game/layer/GDTextChangeListener.h"
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


GDGameLayer::GDGameLayer(JavaBlank javaBlank) : MultiPlayerGameLayer(javaBlank) {
            (void) javaBlank;
        }

        decltype(GDGameLayer::NO_TILE_SURFACES) GDGameLayer::NO_TILE_SURFACES __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<int32_t>(0));

    auto GDGameLayer::clipToSprite(GDGameLayer* source, double anchorX, double anchorY) -> void{

                        if(source == this)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->spriteMask= source;
    
(JavaTemps(), this->maskAssignment= javaFresh(javaHere(source)->assignment));
    
(JavaTemps(), javaHere(source)->maskSource= true);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->gdObject))->maskAnchorX= anchorX);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(source)->gdObject))->maskAnchorY= anchorY);
    
}


    auto GDGameLayer::initPathDrawing(bool absolute, int32_t fill, int32_t outline, int32_t thickness) -> void{
(JavaTemps(), this->initPathDrawing(absolute, fill, outline, thickness, true));
    
}


    auto GDGameLayer::initPathDrawing(bool absolute, int32_t fill, int32_t outline, int32_t thickness, bool clearBetweenFrames) -> void{

    JavaFin<GDPrimitiveDrawing*> drawing = (JavaTemps(), javaFresh(JavaNew<GDPrimitiveDrawing>().get()));;
    
(JavaTemps(), drawing->clearBetweenFrames= clearBetweenFrames);
    
(JavaTemps(), drawing->absolute= absolute);
    
(JavaTemps(), drawing->color(true, fill));
    
(JavaTemps(), drawing->color(false, outline));
    
(JavaTemps(), drawing->outlineSize= thickness);
    
this->primitiveDrawing= drawing;
    
}


    auto GDGameLayer::initRectanglePath(double width, double height, double horizontal, double vertical, bool clockwise, std::string corner, std::string easing) -> void{
(JavaTemps(), this->rectanglePath= javaFresh(JavaNew<GDRectanglePath>(this, width, height, horizontal, vertical, clockwise, corner, easing).get()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::rectangleCoordinate(BasicArrayList* owners, std::string property) -> int32_t{

                        if((JavaTemps(), javaHere(owners)->size() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<GDGameLayer*> owner = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(owners)->get(int32_t(0))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(javaHere(JavaTemps().keep(owner->rectanglePath))->value(property))))));
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initAbilityBar(std::string atlas, std::string names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys) -> void{
(JavaTemps(), this->abilities= javaFresh(JavaNew<GDAbilityBar>(atlas, names, width, height, x, y, size, spacing, vertical, keys).get()));
    
(JavaTemps(), javaHere(this->gdObject)->updateSize(width, height));
    
(JavaTemps(), this->setWidth(width));
    
(JavaTemps(), this->setHeight(height));
    
}


    auto GDGameLayer::control() -> GDViewControl*{

                        if(this->viewControl == GDViewControl::EMPTY)
                        
                                    {
                                    (JavaTemps(), this->viewControl= javaFresh(JavaNew<GDViewControl>().get()));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->viewControl;
}


    auto GDGameLayer::initField(int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight) -> void{
(JavaTemps(), this->field= javaFresh(JavaNew<GDMarchingField>(width, height, cellWidth, cellHeight).get()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initResourceBar(int32_t maximum, double value) -> void{
this->barMaximum= maximum;
    
(JavaTemps(), this->setBarValue(value));
    
}


    auto GDGameLayer::barValue() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->barValue_;
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::setBarValue(double value) -> void{
(JavaTemps(), this->barValue_= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(value, javaRaw(this->barMaximum))))));
    

    int32_t frame = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(javaRaw(this->barValue_)))));;
    

                        if((JavaTemps(), javaHere(this->gdObject)->setAnimationByIndex(frame)))
                        
                                    {
                                    (JavaTemps(), this->resetAnimation());
    

                                    }
                                
}


    auto GDGameLayer::score() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->score_;
}


    auto GDGameLayer::setScore(double value) -> void{
this->score_= value;
    
(JavaTemps(), javaHere(this->bitmapText)->setText(JavaTemps().keep(JavaString::valueOf("@") +JavaString::valueOf(JavaTemps().keep((value == javaNumberCast<int64_t>(value)
                        ?
                                JavaString::numberText(javaNumberCast<int64_t>(value))
                                :

                            JavaString::numberText(value)))))));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initScore(std::string asset, std::string metrics, int32_t width, int32_t height, int32_t rgb, double value) -> void{
(JavaTemps(), this->initBitmapText(asset, metrics, 1.0, int32_t(0), 0xffffff, ""));
    
(JavaTemps(), javaHere(this->bitmapText)->colorGlyphs("0123456789-.", rgb));
    
(JavaTemps(), javaHere(this->gdObject)->updateSize(width, height));
    
(JavaTemps(), this->setWidth(width));
    
(JavaTemps(), this->setHeight(height));
    
(JavaTemps(), this->setScore(value));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initScrollView(std::string asset, int32_t width, int32_t height, int32_t track, int32_t thumb) -> void{
(JavaTemps(), this->scrollView= javaFresh(JavaNew<GDScrollView>(asset, width, height, track, thumb).get()));
    
(JavaTemps(), javaHere(this->gdObject)->updateSize(width, height));
    
(JavaTemps(), this->setWidth(width));
    
(JavaTemps(), this->setHeight(height));
    
}


    auto GDGameLayer::textStyle() -> GDRichText*{

                        if(this->styledText == GDRichText::NONE)
                        
                                    {
                                    (JavaTemps(), this->styledText= javaFresh(JavaNew<GDRichText>().get()));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->styledText;
}


    auto GDGameLayer::setTextGeometry(int32_t width, int32_t height) -> void{
(JavaTemps(), javaHere(this->gdObject)->updateSize(width, height));
    
(JavaTemps(), this->setWidth(width));
    
(JavaTemps(), this->setHeight(height));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initBitmapText(std::string image, std::string metrics, double scale, int32_t wrap, int32_t tint, std::string initial) -> void{

                        if(this->bitmapText == GDBitmapText::EMPTY)
                        
                                    {
                                    (JavaTemps(), this->bitmapText= javaFresh(JavaNew<GDBitmapText>(javaRaw(image), metrics, scale, wrap, tint, initial).get()));
    

                                    }
                                
}

decltype(GDGameLayer::NO_WORLD_IMAGE) GDGameLayer::NO_WORLD_IMAGE __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<GDWorldImage*>(0));
decltype(GDGameLayer::SHARED_FRAME_FACTORY) GDGameLayer::SHARED_FRAME_FACTORY = (JavaTemps(), decltype(GDGameLayer::SHARED_FRAME_FACTORY){
                                                            JavaTemps().keep(NullRotationAnimationFactory::getFactoryInstance())
                                                        });
decltype(GDGameLayer::NO_EMITTERS) GDGameLayer::NO_EMITTERS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<GDParticleEmitter*>(0));

                //@Throws(Exception.constructor)
            
    auto GDGameLayer::reflect(GDGameLayer* source, int32_t x, int32_t y, int32_t opacity) -> void{
this->mirrored= true;
    

    JavaFin<GDObject*> original = (JavaTemps(), javaFresh(javaHere(source)->gdObject));;
    
(JavaTemps(), javaHere(this->gdObject)->zOrder= javaFresh(original->zOrder -1));
    
(JavaTemps(), this->setPosition(x, y, JavaTemps().keep(javaHere(this->gdObject)->zOrder)));
    
(JavaTemps(), javaHere(this->gdObject)->opacity= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, opacity)))));
    
(JavaTemps(), javaHere(this->gdObject)->scaleX= javaFresh(original->scaleX));
    

                        if((JavaTemps(), original->animation < this->initIndexedAnimationInterfaceArrayP.javaLength()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->gdObject)->animation= javaFresh(original->animation));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[original->animation]))->setFrame(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->initIndexedAnimationInterfaceArrayP[original->animation]))->getFrame())));
    

                                    }
                                
(JavaTemps(), javaHere(this->gdObject)->setAngle(JavaTemps().keep(javaNumberCast<int16_t>( JavaTemps().keep(-original->Angle()))), this));
    
(JavaTemps(), this->updateGDObject(int32_t(0)));
    
}


    auto GDGameLayer::configureUnits(int32_t unitWidth, int32_t width, int32_t height) -> void{

                        if(this->unitWidth == 0)
                        
                                    {
                                    this->unitWidth= unitWidth;
    
this->fullWidth= width;
    
(JavaTemps(), javaHere(this->gdObject)->updateSize(width, height));
    

                                    }
                                
}


    auto GDGameLayer::setUnits(double value) -> void{

                        if(this->unitWidth > 0)
                        
                                    {
                                    (JavaTemps(), javaHere(this->gdObject)->updateSize(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(Math::min(javaRaw(this->fullWidth), value *this->unitWidth)))))), JavaTemps().keep(javaHere(this->gdObject)->height)));
    

                                    }
                                
}


    auto GDGameLayer::configurePanel(int32_t left, int32_t top, int32_t right, int32_t bottom, bool tiled) -> void{

                        if((JavaTemps(), this->panelMargins.javaLength() == 0))
                        
                                    {
                                    this->panelMargins= {left,top,right,bottom};
    
this->panelTiled= tiled;
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initGrid(std::string image, std::string atlas, int32_t columns, int32_t rows, int32_t size, std::string cells, std::string solid) -> void{
(JavaTemps(), this->worldImage= 
                                                {
                                                    JavaTemps().keep(JavaNew<GDWorldImage>(javaRaw(image)).get())
                                                });
    
(JavaTemps(), this->grid= javaFresh(JavaNew<GDMutableGrid>(this, atlas, columns, rows, size, cells, solid).get()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initTiledScene(std::string image, std::string map, std::string mode, int32_t index, double fps, double speed) -> void{
(JavaTemps(), this->worldImage= 
                                                {
                                                    JavaTemps().keep(JavaNew<GDWorldImage>(javaRaw(image)).get())
                                                });
    
(JavaTemps(), this->tiledScene= javaFresh(JavaNew<GDTiledScene>(map, mode, index, fps, speed).get()));
    
}


    auto GDGameLayer::pathBox(int32_t x1, int32_t y1, int32_t x2, int32_t y2) -> void{

    double sx = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleX)));;
    

    double sy = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleY)));;
    
(JavaTemps(), this->pathLeft= javaFresh((Math::min(x1, x2) -this->pathOriginX) *sx));
    
(JavaTemps(), this->pathTop= javaFresh((Math::min(y1, y2) -this->pathOriginY) *sy));
    
(JavaTemps(), this->pathRight= javaFresh((Math::max(x1, x2) -this->pathOriginX) *sx));
    
(JavaTemps(), this->pathBottom= javaFresh((Math::max(y1, y2) -this->pathOriginY) *sy));
    
this->hasPathBox_= true;
    
}


    auto GDGameLayer::hasPathBox() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hasPathBox_ && javaHere(this->gdObject)->Angle() == 0);
}


    auto GDGameLayer::pathContact(GDGameLayer* other) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getXP() +this->pathRight >= javaHere(other)->getXP() +javaHere(other)->pathLeft && javaHere(other)->getXP() +javaHere(other)->pathRight >= this->getXP() +this->pathLeft && this->getYP() +this->pathBottom >= javaHere(other)->getYP() +javaHere(other)->pathTop && javaHere(other)->getYP() +javaHere(other)->pathBottom >= this->getYP() +this->pathTop);
}


    auto GDGameLayer::hasPathOrigin() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->pathFrame_ && (this->pathOriginX != 0 || this->pathOriginY != 0);
}


    auto GDGameLayer::spriteOriginX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->pathOriginX *Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleX)))))));
}


    auto GDGameLayer::spriteOriginY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->pathOriginY *Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleY)))))));
}


    auto GDGameLayer::pathContains(int32_t x, int32_t y) -> bool{

    double sx = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleX)));;
    

    double sy = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleY)));;
    

    double dx = (JavaTemps(), x -this->getXP() +this->pathOriginX *sx);;
    

    double dy = (JavaTemps(), y -this->getYP() +this->pathOriginY *sy);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(dx >= 0 && dx < javaHere(this->gdObject)->width *sx && dy >= 0 && dy < javaHere(this->gdObject)->height *sy);
}


    auto GDGameLayer::pathFrame(JavaArray<GDWorldImage*> frame, double originX, double originY) -> void{
this->hasPathBox_= false;
    
this->worldImage= frame;
    
this->pathFrame_= true;
    
this->pathOriginX= originX;
    
this->pathOriginY= originY;
    
}


    auto GDGameLayer::setSliderAngle(int32_t angle) -> void{
(JavaTemps(), this->sliderAngle= javaFresh(javaHere(JavaTemps().keep(GDCameraProjection::getInstance()))->supportsSliderRotation()
                        ?
                                angle
                                :

                            0));
    
}


    auto GDGameLayer::sliderCoordinate(int32_t x, int32_t y, bool horizontal) -> int32_t{

                        if(this->sliderAngle == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return horizontal
                        ?
                                x
                                :

                            y;;

                                    }
                                

    double centerX = (JavaTemps(), (this->getXP() +this->getX2()) *0.5);;
    

    double centerY = (JavaTemps(), (this->getYP() +this->getY2()) *0.5);;
    

    double angle = (JavaTemps(), Math::toRadians(javaRaw(this->sliderAngle)));;
    

    double dx = x -centerX;;
    

    double dy = y -centerY;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(horizontal
                        ?
                                centerX +dx *Math::cos(angle) +dy *Math::sin(angle)
                                :

                            centerY -dx *Math::sin(angle) +dy *Math::cos(angle))))));
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::initSelector(std::string resource, int32_t total, int32_t unlocked, bool showStars, JavaArray<int32_t> positions) -> void{

                        if(this->selector == GDLevelSelector::NONE)
                        
                                    {
                                    (JavaTemps(), this->selector= javaFresh(JavaNew<GDLevelSelector>(resource, total, unlocked, showStars, positions).get()));
    

                                    }
                                
}


    auto GDGameLayer::beginMap(bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed) -> void{

                        if(this->minimap == GDMinimap::NONE)
                        
                                    {
                                    (JavaTemps(), this->minimap= javaFresh(JavaNew<GDMinimap>().get()));
    

                                    }
                                
(JavaTemps(), javaHere(this->minimap)->begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed));
    
}


    auto GDGameLayer::configureCharacterSelector(JavaArray<std::string> labels, JavaArray<int32_t> bounds, JavaArray<JavaArray<std::string>> animations) -> void{
(JavaTemps(), javaHere(this->gdObject)->updateSize(JavaTemps().keep(bounds[0]), JavaTemps().keep(bounds[1])));
    
(JavaTemps(), this->updateSize());
    
(JavaTemps(), this->characterSelector= javaFresh(JavaNew<GDCharacterSelector>(labels, bounds, animations).get()));
    
}


    auto GDGameLayer::configureWeaponHud(int32_t width, int32_t height, bool hotkeys) -> void{
(JavaTemps(), javaHere(this->gdObject)->width= width);
    
(JavaTemps(), javaHere(this->gdObject)->height= height);
    
(JavaTemps(), this->weaponHud= javaFresh(JavaNew<GDWeaponHud>(width, height, hotkeys).get()));
    
}


    auto GDGameLayer::configureUpgradePicker(std::string title, std::string subtitle, std::string rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape) -> void{
(JavaTemps(), this->upgradePicker= javaFresh(JavaNew<GDUpgradePicker>(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape).get()));
    
}


GDGameLayer::MoveProcessor::MoveProcessor(JavaBlank javaBlank) : Processor(javaBlank) {
            (void) javaBlank;
        }

        
GDGameLayer::MoveProcessor::MoveProcessor(GDGameLayer* gameLayer) : MoveProcessor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(gameLayer));
        }
        
auto GDGameLayer::MoveProcessor::javaConstruct(GDGameLayer* gameLayer) -> void
            {
        (JavaTemps(), JavaSuper<Processor>{this});
this->gameLayer= gameLayer;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::MoveProcessor::processt(int64_t timeDelta) -> void{
(JavaTemps(), javaHere(this->gameLayer)->move());
    
}


GDGameLayer::MoveAndUpdateProcessor::MoveAndUpdateProcessor(JavaBlank javaBlank) : Processor(javaBlank) {
            (void) javaBlank;
        }

        
GDGameLayer::MoveAndUpdateProcessor::MoveAndUpdateProcessor(GDGameLayer* gameLayer) : MoveAndUpdateProcessor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(gameLayer));
        }
        
auto GDGameLayer::MoveAndUpdateProcessor::javaConstruct(GDGameLayer* gameLayer) -> void
            {
        (JavaTemps(), JavaSuper<Processor>{this});
this->gameLayer= gameLayer;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::MoveAndUpdateProcessor::processt(int64_t timeDelta) -> void{
(JavaTemps(), javaHere(this->gameLayer)->move());
    
(JavaTemps(), javaHere(this->gameLayer)->updateGDObject(timeDelta));
    
}


    auto GDGameLayer::configureCenteredText(int32_t width, int32_t height) -> void{
this->centeredTextBox= true;
    
(JavaTemps(), javaHere(this->gdObject)->width= width);
    
(JavaTemps(), javaHere(this->gdObject)->height= height);
    
(JavaTemps(), this->updateSize());
    
}


    auto GDGameLayer::hitTop() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getYP() -(this->centeredTextBox
                        ?
                                javaHere(this->gdObject)->height /2
                                :

                            0));
}


    auto GDGameLayer::hitBottom() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getY2() -(this->centeredTextBox
                        ?
                                javaHere(this->gdObject)->height /2
                                :

                            0));
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::configureTextBackdrop(std::string resource) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(GDCameraProjection::getInstance()))->textBackdrop(this, resource));
    
}


GDGameLayer::GDTextChangeListener::GDTextChangeListener(JavaBlank javaBlank) : TextChangeListener(javaBlank) {
            (void) javaBlank;
        }

        
GDGameLayer::GDTextChangeListener::GDTextChangeListener(GDGameLayer* gameLayer) : GDTextChangeListener(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(gameLayer));
        }
        
auto GDGameLayer::GDTextChangeListener::javaConstruct(GDGameLayer* gameLayer) -> void
            {
        (JavaTemps(), JavaSuper<TextChangeListener>{this});
this->gameLayer= gameLayer;
    
}


    auto GDGameLayer::GDTextChangeListener::onMeasure() -> void{

                        if((JavaTemps(), !javaHere(this->gameLayer)->centeredTextBox))
                        
                                    {
                                    (JavaTemps(), javaHere(this->gameLayer)->onMeasure());
    

                                    }
                                
}


GDGameLayer::GDGameLayer(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, JavaArray<Group*> groupInterface, std::string gdName, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment) : GDGameLayer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, javaRaw(viewPosition), gdObject, animationBehavior, rotationAdjustment));
        }
        
auto GDGameLayer::javaConstruct(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, JavaArray<Group*> groupInterface, std::string gdName, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, JavaArray<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, JavaArray<JavaArray<Rectangle*>> rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment) -> void
            {
        (JavaTemps(), JavaSuper<MultiPlayerGameLayer>{this, remoteInfo, groupInterface, gdName, layerInfo, javaRaw(viewPosition)});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
this->primitiveDrawing= primitiveDrawing;
    
this->gameLayerList= gameLayerList;
    
this->gameLayerDestroyedList= gameLayerDestroyedList;
    
this->behaviorList= behaviorList;
    
this->gdObject= gdObject;
    
this->animationPaused= false;
    
this->projectWidth= false;
    
this->velocityInterface= velocityInterface;
    
(JavaTemps(), this->initPositionXYZ(JavaTemps().keep(javaHere(this->gdObject)->xP), JavaTemps().keep(javaHere(this->gdObject)->yP), JavaTemps().keep(javaHere(this->gdObject)->zOrder)));
    
(JavaTemps(), this->initPosition());
    
(JavaTemps(), this->worldImage= javaFresh(javaHere(gdObject)->sharedFrame));
    

    JavaArray<AnimationInterfaceFactoryInterface*> factories = (JavaTemps(), this->worldImage.javaLength() == 0
                        ?
                                animationInterfaceFactoryInterfaceArray
                                :

                            javaRaw(GDGameLayer::SHARED_FRAME_FACTORY));;
    

    int32_t size = (JavaTemps(), factories.javaLength());;
    

    JavaFin<GDCameraProjection*> spriteProjection = (JavaTemps(), javaFresh(GDCameraProjection::getInstance()));;
    

    int32_t rasterLimit = (JavaTemps(), AndroidUtil::isAndroid()
                        ?
                                javaRaw(GDGameLayer::MAX_ANDROID_SPRITE_EDGE)
                                :

                            javaRaw(Integer.MAX_VALUE));;
    

    int32_t targetWidth = (JavaTemps(), javaHere(this->gdObject)->Width(javaRaw(NullGraphics::NULL_GRAPHICS)));;
    

    int32_t targetHeight = (JavaTemps(), javaHere(this->gdObject)->Height(javaRaw(NullGraphics::NULL_GRAPHICS)));;
    

    int32_t longestSide = (JavaTemps(), Math::max(targetWidth, targetHeight));;
    

                        if(longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0)
                        
                                    {
                                    (JavaTemps(), this->spriteRasterWidth= javaFresh(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaNumberCast<int64_t>(targetWidth) *rasterLimit /javaDivisor(longestSide))))))));
    
(JavaTemps(), this->spriteRasterHeight= javaFresh(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaNumberCast<int64_t>(targetHeight) *rasterLimit /javaDivisor(longestSide))))))));
    

                                    }
                                
                        else {
                            this->spriteRasterWidth= 0;
    
this->spriteRasterHeight= 0;
    

                        }
                            



        
                        for (
    int32_t index = 0;index < size; index++)
        {

    std::string animationName = (JavaTemps(), javaHere(this->gdObject)->getAnimationFromIndex(index));;
    

    JavaFin<ScaleProperties*> scaleProperties = (JavaTemps(), javaFresh(JavaNew<ScaleProperties>().get()));;
    
(JavaTemps(), scaleProperties->scaleX= javaFresh(javaHere(this->gdObject)->initScaleX *javaHere(this->gdObject)->customScale));
    
(JavaTemps(), scaleProperties->scaleY= javaFresh(javaHere(this->gdObject)->initScaleY *javaHere(this->gdObject)->customScale));
    
(JavaTemps(), scaleProperties->scaleWidth= javaFresh(this->spriteRasterWidth > 0
                        ?
                                javaRaw(this->spriteRasterWidth)
                                :

                            targetWidth));
    
(JavaTemps(), scaleProperties->scaleHeight= javaFresh(this->spriteRasterHeight > 0
                        ?
                                javaRaw(this->spriteRasterHeight)
                                :

                            targetHeight));
    

                        if((JavaTemps(), this->spriteRasterWidth == 0 && animationName != javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING && JavaString::indexOf(animationName, javaRaw(GDGameLayer::HACK_ANIMATION_NAME)) >= 0))
                        
                                    {
                                    (JavaTemps(), scaleProperties->shouldScale= true);
    

                                    }
                                

                        if((JavaTemps(), !((dynamic_cast<const CustomTextBoxIndexedAnimationFactory*>(JavaTemps().keep(factories[index])) != nullptr))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(factories[index]))->setInitialScale(javaRaw(scaleProperties)));
    

                                    }
                                
}

(JavaTemps(), this->initIndexedAnimationInterfaceArrayP= javaFresh(javaHere(animationBehavior)->init(javaRaw(this->gdObject), factories)));
    

                        for (JavaFin<IndexedAnimation*> animation : javaRange([&] { return javaIterable(javaRaw(this->initIndexedAnimationInterfaceArrayP)); }))
                            {
(JavaTemps(), spriteProjection->prepareSprite(javaRaw(animation)));
    
}

(JavaTemps(), this->setIndexedAnimationInterfaceArray(javaRaw(this->initIndexedAnimationInterfaceArrayP)));
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[0]))->getSize() >= 90 && rotationAdjustment))
                        
                                    {
                                    (JavaTemps(), this->resetAnimationBehavior= javaFresh(ResetRotationAnimationBehavior::getInstance()));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->resetAnimationBehavior= javaFresh(ResetAnimationBehavior::getInstance()));
    

                        }
                            
(JavaTemps(), javaHere(animationBehavior)->add(this));
    

    JavaVar<GDTwodBehavior*> dimensionalBehavior;;
    

                        if((JavaTemps(), this->initIndexedAnimationInterfaceArrayP.javaLength() > 0 && javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[0]))->isThreed()))
                        
                                    {
                                    (JavaTemps(), dimensionalBehavior= javaFresh(JavaNew<GDThreedBehavior>(javaOrdered(animationBehavior), JavaTemps().keep(JavaBoxes::unbox<JavaArray<RotationAnimation*>>(javaRaw(this->initIndexedAnimationInterfaceArrayP)))).get()));
    

                                    }
                                
                        else {
                            (JavaTemps(), dimensionalBehavior= javaFresh(JavaNew<GDTwodBehavior>(animationBehavior).get()));
    

                        }
                            
this->dimensionalBehavior= dimensionalBehavior;
    
(JavaTemps(), this->combatBaseBehaviorP= javaFresh(JavaNew<CombatBaseBehavior>{JavaTemps().keep(DamageableBaseBehavior::getInstance()), JavaTemps().keep(JavaNew<GDDestroyableSimpleBehavior>(this).get())}.get()));
    
(JavaTemps(), javaHere(this->dimensionalBehavior)->reset(this, gdObject));
    
this->rectangleArrayOfArrays= rectangleArrayOfArrays;
    
}


    auto GDGameLayer::hasCollisionMask() -> bool{

                        if((JavaTemps(), !cppDesktopNull(javaRaw(this->rectangleArrayOfArrays)) && this->rectangleArrayOfArrays.javaLength() > 0 && this->rectangleArrayOfArrays[0].javaLength() > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::setGDObject(GDObject* gdObject) -> void{
this->assignment++;
    
this->gamepadTester= GDGamepadTester::NONE;
    
this->strokeSurface= GDStrokeSurface::EMPTY;
    

                        if(this->skeleton != GDSkeletalSprite::EMPTY)
                        
                                    {
                                    this->skeleton= GDSkeletalSprite::EMPTY;
    
this->worldImage= GDGameLayer::NO_WORLD_IMAGE;
    

                                    }
                                
this->spriteMask= this;
    
this->maskSource= false;
    

    int32_t size = (JavaTemps(), this->initIndexedAnimationInterfaceArrayP.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), this->resetFrameTime(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[index])));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[index]))->setFrame(JavaTemps().keep(javaHere(this->frameUtil)->getFrameForAngle(javaNumberCast<int16_t>(0), 1))));
    
}

(JavaTemps(), javaHere(gdObject)->angleP= javaFresh(javaHere(this->gdObject)->angleP));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->dimensionalBehavior)->getAnimationBehavior()))->setAnimationArray(javaRaw(this->initIndexedAnimationInterfaceArrayP)));
    
(JavaTemps(), this->setIndexedAnimationInterfaceArray(javaRaw(this->initIndexedAnimationInterfaceArrayP)));
    
(JavaTemps(), javaHere(this->dimensionalBehavior)->reset(this, gdObject));
    
this->gdObject= gdObject;
    
this->animationPaused= false;
    
this->projectWidth= false;
    
this->recolorizer= GDRecolorizer::EMPTY;
    
this->mirrored= false;
    
this->emitters= GDGameLayer::NO_EMITTERS;
    
(JavaTemps(), this->initPositionXYZ(JavaTemps().keep(javaHere(this->gdObject)->xP), JavaTemps().keep(javaHere(this->gdObject)->yP), JavaTemps().keep(javaHere(this->gdObject)->zOrder)));
    
(JavaTemps(), this->initPosition());
    
(JavaTemps(), this->setDestroyed(false));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::set(GL* gl) -> void{

    int32_t size = (JavaTemps(), this->initIndexedAnimationInterfaceArrayP.javaLength());;
    

    JavaVar<OpenGLSurfaceChangedInterface*> openGLSurfaceChangedInterface;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), openGLSurfaceChangedInterface= javaFresh(javaCast<OpenGLSurfaceChangedInterface*>(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[index]))));
    
(JavaTemps(), openGLSurfaceChangedInterface->set(gl));
    
}

}


    auto GDGameLayer::getVelocityProperties() -> VelocityProperties*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->velocityInterface;
}


    auto GDGameLayer::setRotation(int16_t angleAdjustment) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->dimensionalBehavior)->getAnimationBehavior()))->setRotation(this, angleAdjustment));
    
}


    auto GDGameLayer::getInitIndexedAnimationInterfaceArray() -> JavaArray<IndexedAnimation*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->initIndexedAnimationInterfaceArrayP;
}


    auto GDGameLayer::setIndexedAnimationInterfaceArray(JavaArray<IndexedAnimation*> animationInterface) -> void{
this->indexedAnimationInterfaceArrayP= animationInterface;
    
}


    auto GDGameLayer::getIndexedAnimationInterfaceArray() -> JavaArray<IndexedAnimation*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->indexedAnimationInterfaceArrayP;
}


    auto GDGameLayer::getIndexedAnimationInterface() -> IndexedAnimation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->indexedAnimationInterfaceArrayP[javaHere(this->gdObject)->animation]);
}


    auto GDGameLayer::getCombatBaseBehavior() -> CombatBaseBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->combatBaseBehaviorP;
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::damage(int32_t damage, int32_t damageType) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->combatBaseBehaviorP)->getDamageableBaseBehavior()))->damage(damage, damageType));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::getDamage(int32_t damageType) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->combatBaseBehaviorP)->getDamageableBaseBehavior()))->getDamage(damageType));;
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::isDestroyed() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->combatBaseBehaviorP)->getDestroyableBaseBehavior()))->isDestroyed());;
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::setDestroyed(bool destroyed) -> void{
(JavaTemps(), javaHere(this->gameLayerList)->remove(this));
    
(JavaTemps(), javaHere(this->gameLayerDestroyedList)->add(this));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->combatBaseBehaviorP)->getDestroyableBaseBehavior()))->setDestroyed(destroyed));
    
}


    auto GDGameLayer::move() -> void{

    int64_t velocityX = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->velocityInterface)->getVelocityXBasicDecimalP()))->getUnscaled());;
    

    int64_t velocityY = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->velocityInterface)->getVelocityYBasicDecimalP()))->getUnscaled());;
    
this->realX= this->realX +velocityX;
    
this->realY= this->realY +velocityY;
    

    int32_t scaleFactorValue = (JavaTemps(), javaHere(this->scaleFactorFactory)->DEFAULT_SCALE_VALUE);;
    

    int32_t x = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((this->realX /javaDivisor(scaleFactorValue)))));;
    

    int32_t y = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((this->realY /javaDivisor(scaleFactorValue)))));;
    
(JavaTemps(), MultiPlayerGameLayer::setPosition(x, y, javaRaw(this->z)));
    
}


    auto GDGameLayer::isMovingX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(this->velocityInterface)->getVelocityXBasicDecimalP()))->getScaled() /javaDivisor(javaRaw(this->SCALE_FACTOR))))));
}


    auto GDGameLayer::isMovingY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(this->velocityInterface)->getVelocityYBasicDecimalP()))->getScaled() /javaDivisor(javaRaw(this->SCALE_FACTOR))))));
}


    auto GDGameLayer::setPosition(int32_t x, int32_t y, int32_t z) -> void{
(JavaTemps(), MultiPlayerGameLayer::setPosition(x, y, z));
    

    int32_t scaleFactorValue = (JavaTemps(), javaHere(JavaTemps().keep(ScaleFactorFactory::getInstance()))->DEFAULT_SCALE_VALUE);;
    
this->realX= x *scaleFactorValue;
    
this->realY= y *scaleFactorValue;
    
}


    auto GDGameLayer::AddForceUsingPolarCoordinates(double angle, double length, double clearing) -> void{
(JavaTemps(), this->AddForceUsingPolarCoordinates(static_cast<float>(angle), static_cast<float>(length), static_cast<float>(clearing)));
    
}


    auto GDGameLayer::AddForceUsingPolarCoordinates(float angle, float length, float clearing) -> void{

    int16_t adjustedAngle = javaNumberCast<int16_t>(angle);;
    

        while(adjustedAngle > 359)
        {
adjustedAngle -= 360;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle += 360;
    
}

(JavaTemps(), javaHere(this->gdObject)->forceAngle= javaNumberCast<int32_t>(adjustedAngle));
    
(JavaTemps(), javaHere(this->velocityInterface)->setVelocityi(javaNumberCast<int64_t>(length) *this->SCALE_FACTOR2, javaNumberCast<int32_t>(adjustedAngle), int32_t(0)));
    

                        if(clearing == 1)
                        
                                    {
                                    
                        if(this->processor == this->moveProcessor)
                        
                                    {
                                    (JavaTemps(), this->processor= javaFresh(javaConstructInner([&]() { return JavaNew<MoveAndUpdateProcessor>(this).get(); }, this)));
    

                                    }
                                

                                    }
                                
}


    auto GDGameLayer::linearVelocityAngle() -> int32_t{

    int64_t vx = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(this->getVelocityProperties()))->getVelocityXBasicDecimalP()))->getUnscaled());;
    

    int64_t vy = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(this->getVelocityProperties()))->getVelocityYBasicDecimalP()))->getUnscaled());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(vy, vx))))))));
}


    auto GDGameLayer::StopForce() -> void{
(JavaTemps(), javaHere(this->velocityInterface)->setVelocityi(int32_t(0), int32_t(0), int32_t(0)));
    
}


    auto GDGameLayer::AddForce(double x, double y) -> void{
(JavaTemps(), this->AddForce(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(x)))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(y))))));
    
}


    auto GDGameLayer::AddForce(int32_t x, int32_t y) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->velocityInterface)->getVelocityXBasicDecimalP()))->setint(x *this->SCALE_FACTOR2));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->velocityInterface)->getVelocityYBasicDecimalP()))->setint(y *this->SCALE_FACTOR2));
    
}


    auto GDGameLayer::rememberPlacement() -> void{
(JavaTemps(), this->placementX= javaFresh(javaHere(this->gdObject)->xP));
    
(JavaTemps(), this->placementY= javaFresh(javaHere(this->gdObject)->yP));
    
this->hasPlacement= true;
    
}


    auto GDGameLayer::restorePlacement() -> void{

                        if(this->titleMenu != GDTitleMenu::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->titleMenu)->reset(this));
    

                                    }
                                

                        if(this->upgradePicker != GDUpgradePicker::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->upgradePicker)->reset());
    

                                    }
                                

                        if(this->characterSelector != GDCharacterSelector::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->characterSelector)->reset());
    

                                    }
                                

                        if(this->gameOverDialog != GDGameOverDialog::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->gameOverDialog)->reset());
    

                                    }
                                

                        if(this->dialogueBox != GDDialogueBox::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->dialogueBox)->reset());
    

                                    }
                                
this->transition= GDFlashTransition::NONE;
    
this->textEntryActive= false;
    
this->textEntryValue= "";
    

                        if(this->dialog != GDSettingsDialog::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->dialog)->reset(this));
    

                                    }
                                

                        if(this->shop != GDShopDialog::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->shop)->reset(this));
    

                                    }
                                
this->floatingLabel= "";
    

                        if(this->hasPlacement)
                        
                                    {
                                    (JavaTemps(), javaHere(this->gdObject)->setX(javaRaw(this->placementX)));
    
(JavaTemps(), javaHere(this->gdObject)->setY(javaRaw(this->placementY)));
    
(JavaTemps(), this->updatePosition());
    

                                    }
                                
}


    auto GDGameLayer::updatePosition() -> void{
(JavaTemps(), this->setPosition(JavaTemps().keep(javaHere(this->gdObject)->xP), JavaTemps().keep(javaHere(this->gdObject)->yP), JavaTemps().keep(javaHere(this->gdObject)->zOrder)));
    
}


    auto GDGameLayer::updateSize() -> void{
(JavaTemps(), this->setWidth(JavaTemps().keep(javaHere(this->gdObject)->width)));
    
(JavaTemps(), this->setHeight(JavaTemps().keep(javaHere(this->gdObject)->height)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::process(int64_t timeDelta) -> void{
(JavaTemps(), javaHere(this->processor)->processt(timeDelta));
    
}


    auto GDGameLayer::updateGDObject(int64_t timeDelta) -> void{
(JavaTemps(), javaHere(this->gdObject)->setX(javaRaw(this->x)));
    
(JavaTemps(), javaHere(this->gdObject)->setY(javaRaw(this->y)));
    
(JavaTemps(), this->updateRotation(timeDelta));
    

    int32_t opacity = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(this->gdObject)->opacity)));;
    

                        if(opacity < 0)
                        
                                    {
                                    opacity= 0;
    

                                    }
                                

    int32_t size = (JavaTemps(), this->initIndexedAnimationInterfaceArrayP.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[index]))->setAlpha(opacity));
    
(JavaTemps(), javaHere(this->scalableProcessor)->process(this, JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[index])));
    

                        if((JavaTemps(), javaHere(this->gdObject)->basicColor != javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->NULL_COLOR))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[index]))->changeBasicColor(JavaTemps().keep(javaHere(this->gdObject)->basicColor)));
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::hasAnimationEnded() -> bool{

    JavaFin<IndexedAnimation*> current = (JavaTemps(), javaFresh(this->initIndexedAnimationInterfaceArrayP[javaHere(this->gdObject)->animation]));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDIndividualAnimationBehavior::hasAnimationEnded(javaRaw(current)));;
}


    auto GDGameLayer::resetFrameTime(IndexedAnimation* animation) -> void{

                        if(
                                        (JavaTemps(), (dynamic_cast<const IndexedAnimationBehavior*>(JavaTemps().keep(javaHere(animation)->getAnimationBehavior())) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<IndexedAnimationBehavior*> behavior = (JavaTemps(), javaFresh(javaCast<IndexedAnimationBehavior*>(JavaTemps().keep(javaHere(animation)->getAnimationBehavior()))));;
    
(JavaTemps(), behavior->elapsedTime= 0);
    

                                    }
                                
}


    auto GDGameLayer::pauseAnimation() -> void{
(JavaTemps(), this->pausedFrame= javaFresh(javaHere(JavaTemps().keep(this->getIndexedAnimationInterface()))->getFrame()));
    
this->animationPaused= true;
    
}


    auto GDGameLayer::changeFrame(int32_t frame) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->getIndexedAnimationInterface()))->setFrame(frame));
    
this->pausedFrame= frame;
    
}


    auto GDGameLayer::advanceSingleFrame(int64_t delta, int32_t duration) -> void{

                        if((JavaTemps(), this->timedAnimation != javaHere(this->gdObject)->animation))
                        
                                    {
                                    (JavaTemps(), this->timedAnimation= javaFresh(javaHere(this->gdObject)->animation));
    
this->singleFrameElapsed= 0;
    

                                    }
                                
this->singleFrameDuration= duration;
    

                        if(!this->animationPaused && duration >= 0 && this->singleFrameElapsed < duration)
                        
                                    {
                                    (JavaTemps(), this->singleFrameElapsed += Math::round(JavaTemps().keep(delta *Math::abs(JavaTemps().keep(static_cast<double>(JavaTemps().keep(javaHere(this->gdObject)->timeScale)))))));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::singleFrameEnded() -> bool{

                        if((JavaTemps(), this->timedAnimation != javaHere(this->gdObject)->animation))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->singleFrameDuration >= 0 && this->singleFrameElapsed >= this->singleFrameDuration;
}


    auto GDGameLayer::resetAnimation() -> void{
this->pausedFrame= 0;
    
this->timedAnimation=  -1;
    
(JavaTemps(), this->resetFrameTime(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[javaHere(this->gdObject)->animation])));
    
(JavaTemps(), javaHere(this->resetAnimationBehavior)->resetAnimation(javaRaw(this->indexedAnimationInterfaceArrayP), JavaTemps().keep(javaHere(this->gdObject)->animation)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::animate(int64_t timeDelta) -> void{
(JavaTemps(), javaHere(this->velocityBehavior)->reduce(javaRaw(this->velocityInterface), 30, 100));
    

                        if((JavaTemps(), javaHere(this->gdObject)->video != GDVideoTimeline::EMPTY))
                        
                                    {
                                    
    JavaFin<GDVideoTimeline*> clip = (JavaTemps(), javaFresh(javaHere(this->gdObject)->video));;
    
(JavaTemps(), clip->advance(timeDelta));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->gdObject)); return javaHere(javaOrdered1)->animation= clip->strip(); }());
    
(JavaTemps(), this->changeFrame(JavaTemps().keep(clip->offset())));
    

                                    }
                                
                             else 
                        if(this->animationPaused)
                        
                                    {
                                    
    JavaFin<IndexedAnimation*> current = (JavaTemps(), javaFresh(this->getIndexedAnimationInterface()));;
    

                        if((JavaTemps(), current->getFrame() != this->pausedFrame && this->pausedFrame >= 0 && this->pausedFrame < current->getSize()))
                        
                                    {
                                    (JavaTemps(), current->setFrame(javaRaw(this->pausedFrame)));
    

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->dimensionalBehavior)->getAnimationBehavior()))->animate(javaRaw(this->gdObject), javaRaw(this->initIndexedAnimationInterfaceArrayP), timeDelta));
    

                        }
                            
(JavaTemps(), javaHere(this->primitiveDrawing)->nextFrame());
    
}


    auto GDGameLayer::updateRotation(int64_t timeDelta) -> void{
(JavaTemps(), javaHere(this->dimensionalBehavior)->updateRotation(this, timeDelta));
    
}


    auto GDGameLayer::setScaleWidth(float value) -> void{
(JavaTemps(), javaHere(this->gdObject)->scaleX= value);
    
(JavaTemps(), this->projectWidth= javaFresh(javaHere(JavaTemps().keep(GDCameraProjection::getInstance()))->supportsWidthScale() && (dynamic_cast<const void*>(javaRaw(this->scalableProcessor)) == dynamic_cast<const void*>(JavaTemps().keep(ScalableBaseProcessor::getInstance())))));
    

                        if(!this->projectWidth)
                        
                                    {
                                    (JavaTemps(), this->setScalable());
    
(JavaTemps(), this->updateGDObject(int32_t(0)));
    

                                    }
                                
(JavaTemps(), this->updateSize());
    
}


    auto GDGameLayer::setScalable() -> void{
this->projectWidth= false;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->scalableProcessor)) == dynamic_cast<const void*>(JavaTemps().keep(ScalableBaseProcessor::getInstance())))))
                        
                                    {
                                    
    int32_t size = (JavaTemps(), this->initIndexedAnimationInterfaceArrayP.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[index]))->setMaxScale(5.0f, 5.0f));
    
}


                                    }
                                
(JavaTemps(), this->scalableProcessor= javaFresh(ScalableProcessor::getInstance()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::isDestination(GDGameLayer* gdGameLayer) -> bool{
throw (JavaTemps(), RuntimeException());
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::AnimationFrameCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->getIndexedAnimationInterface()))->getSize());;
}


    auto GDGameLayer::paint(Graphics* graphics) -> void{
(JavaTemps(), this->paintView(graphics, javaRaw(this->viewOriginX), javaRaw(this->viewOriginY), false));
    
}


    auto GDGameLayer::paintView(Graphics* graphics, int32_t originX, int32_t originY, bool captured) -> void{

                        if(this->maskSource)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDGameLayer*> source = this->spriteMask;;
    

                        if((JavaTemps(), source == this || !javaHere(source)->maskSource || javaHere(source)->assignment != this->maskAssignment))
                        
                                    {
                                    (JavaTemps(), this->paintContents(graphics, originX, originY, captured));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDObject*> mask = (JavaTemps(), javaFresh(javaHere(source)->gdObject));;
    

    int32_t width = (JavaTemps(), Math::round(JavaTemps().keep(mask->width *Math::abs(JavaTemps().keep(mask->scaleX)))));;
    

    int32_t height = (JavaTemps(), Math::round(JavaTemps().keep(mask->height *Math::abs(JavaTemps().keep(mask->scaleY)))));;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t x = (JavaTemps(), javaHere(source)->getXP() -(captured
                        ?
                                originX
                                :

                            javaRaw(javaHere(source)->viewOriginX)) -javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(width *mask->maskAnchorX)))));;
    

    int32_t y = (JavaTemps(), javaHere(source)->getYP() -(captured
                        ?
                                originY
                                :

                            javaRaw(javaHere(source)->viewOriginY)) -javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(height *mask->maskAnchorY)))));;
    

    int32_t clipX = (JavaTemps(), javaHere(graphics)->getClipX());;
    

    int32_t clipY = (JavaTemps(), javaHere(graphics)->getClipY());;
    

    int32_t clipWidth = (JavaTemps(), javaHere(graphics)->getClipWidth());;
    

    int32_t clipHeight = (JavaTemps(), javaHere(graphics)->getClipHeight());;
    

    JavaFin<GDCameraProjection*> projection = (JavaTemps(), javaFresh(GDCameraProjection::getInstance()));;
    

    int32_t saved = (JavaTemps(), projection->clipViewport(graphics, x, y, width, height));;
    

        {
        
        auto finallyFunction_N95696 = [&]() {
            (JavaTemps(), projection->restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight));
    

        };
        
        struct FinallyGuard_N95696 { decltype(finallyFunction_N95696)& function; bool active; ~FinallyGuard_N95696() noexcept(false) { if (active) function(); } } finallyGuard_N95696{finallyFunction_N95696, true};
        try {
        
        {
            (JavaTemps(), this->paintContents(graphics, originX, originY, captured));
    

        }

        } catch (...) {
            finallyGuard_N95696.active = false;
            (JavaTemps(), finallyFunction_N95696());
            throw;
        }
        }

}


    auto GDGameLayer::paintContents(Graphics* graphics, int32_t originX, int32_t originY, bool captured) -> void{

                        if(!this->sceneLayerVisible)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->transition.javaLength() != 0))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->transition[0]))->paint(graphics));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->lightMap != GDLightMap::NONE)
                        
                                    {
                                    (JavaTemps(), javaHere(this->lightMap)->paint(graphics));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->chatBubble != GDChatBubble::NONE)
                        
                                    {
                                    (JavaTemps(), javaHere(this->chatBubble)->paint(graphics, this));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

        try {
            (JavaTemps(), MultiPlayerGameLayer::paintFirst(graphics));
    

    JavaFin<ViewPositionBase*> viewPosition = (JavaTemps(), javaFresh(this->getViewPosition()));;
    

    int32_t x = (JavaTemps(), javaHere(viewPosition)->getX() -originX);;
    

    int32_t y = (JavaTemps(), javaHere(viewPosition)->getY() -originY);;
    

                        if(this->strokeSurface != GDStrokeSurface::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->strokeSurface)->paint(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), !captured && this->renderView != GDRenderView::EMPTY && javaHere(this->renderView)->paint(graphics, x, y, JavaTemps().keep(javaHere(this->gdObject)->width), JavaTemps().keep(javaHere(this->gdObject)->height))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double zoom = (JavaTemps(), captured
                        ?
                                1.0
                                :

                            javaRaw(this->viewZoom));;
    

    JavaFin<GDCameraProjection*> projection = (JavaTemps(), javaFresh(GDCameraProjection::getInstance()));;
    

    float widthScale = (JavaTemps(), this->projectWidth
                        ?
                                Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleX))
                                :

                            1.0f);;
    

                        if(widthScale == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Graphics*> spriteGraphics = (JavaTemps(), javaFresh(widthScale == 1.0f
                        ?
                                graphics
                                :

                            projection->scaleWidth(graphics, widthScale, x)));;
    

                        if(this->mirrored)
                        
                                    {
                                    (JavaTemps(), projection->reflect(graphics, zoom, y, JavaTemps().keep(javaHere(this->gdObject)->height)));
    

                                    }
                                
                             else 
                        if(zoom != 1.0)
                        
                                    {
                                    (JavaTemps(), projection->transform(graphics, zoom));
    

                                    }
                                

                        if(this->sliderAngle != 0)
                        
                                    {
                                    (JavaTemps(), projection->rotateSlider(graphics, zoom, javaRaw(this->sliderAngle), JavaTemps().keep(x +(this->getX2() -this->getXP()) /2), JavaTemps().keep(y +(this->getY2() -this->getYP()) /2)));
    

                                    }
                                

    JavaFin<GDRecolorizer*> palette = this->recolorizer;;
    

    bool fade = (JavaTemps(), javaHere(this->gdObject)->opacity < 255 && ((dynamic_cast<const void*>(javaRaw(palette)) == dynamic_cast<const void*>(javaRaw(GDRecolorizer::EMPTY)))
                        ?
                                this->worldImage.javaLength() == 0
                                :

                            this->tiledImage || this->panelMargins.javaLength() > 0));;
    

    float previousAlpha = (JavaTemps(), fade
                        ?
                                projection->beginOpacity(graphics, JavaTemps().keep(Math::max(0.0f, JavaTemps().keep(javaHere(this->gdObject)->opacity /255.0f))))
                                :

                            1.0f);;
    

        {
        
        auto finallyFunction_N97695 = [&]() {
            
                        if(fade)
                        
                                    {
                                    (JavaTemps(), projection->endOpacity(graphics, previousAlpha));
    

                                    }
                                

                        if(this->sliderAngle != 0 || this->mirrored || zoom != 1.0)
                        
                                    {
                                    (JavaTemps(), projection->transform(graphics, 1.0));
    

                                    }
                                

        };
        
        struct FinallyGuard_N97695 { decltype(finallyFunction_N97695)& function; bool active; ~FinallyGuard_N97695() noexcept(false) { if (active) function(); } } finallyGuard_N97695{finallyFunction_N97695, true};
        try {
        
        {
            
                        if(this->field != GDMarchingField::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->field)->paintFill(graphics));
    

                                    }
                                

                        if((JavaTemps(), this->fieldMask != GDMarchingField::EMPTY && this->worldImage.javaLength() > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(this->fieldMask)->paint(javaRaw(spriteGraphics), JavaTemps().keep(this->worldImage[0]), x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->emitters.javaLength() != 0))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->emitters[0]))->paint(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->pathOverlay != GDPathMotion::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->pathOverlay)->paint(this, graphics, x, y));
    

                                    }
                                

                        if(this->viewControl != GDViewControl::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->viewControl)->paint(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->dialogueBox != GDDialogueBox::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->dialogueBox)->paint(graphics, x, y, JavaTemps().keep(javaHere(this->gdObject)->width), JavaTemps().keep(javaHere(this->gdObject)->height)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->gameOverDialog != GDGameOverDialog::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->gameOverDialog)->paint(graphics, x, y, JavaTemps().keep(javaHere(this->gdObject)->width), JavaTemps().keep(javaHere(this->gdObject)->height)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->questPanel != GDQuestUI::Panel::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->questPanel)->paint(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->characterSelector != GDCharacterSelector::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->characterSelector)->paint(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->weaponHud != GDWeaponHud::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->weaponHud)->paint(graphics, x, y, JavaTemps().keep(System.currentTimeMillis())));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->gamepadTester.javaLength() > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->gamepadTester[0]))->paint(graphics, this, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->upgradePicker != GDUpgradePicker::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->upgradePicker)->paint(graphics, x, y, JavaTemps().keep(javaHere(this->gdObject)->width), JavaTemps().keep(javaHere(this->gdObject)->height)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->abilities != GDAbilityBar::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->abilities)->paint(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->buttonEffect != GDButtonEffect::EMPTY && javaHere(this->buttonEffect)->paint(graphics, x, y)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->scrollView != GDScrollView::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->scrollView)->paint(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->styledText != GDRichText::NONE && javaHere(this->styledText)->paint(graphics, this, x, y)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->primitiveDrawing)->paintXY(graphics, x, y));
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->worldImage.javaLength() > 0 || (dynamic_cast<const void*>(javaRaw(palette)) != dynamic_cast<const void*>(javaRaw(GDRecolorizer::EMPTY)))))
                        
                                    {
                                    
    JavaFin<GDWorldImage*> image = (JavaTemps(), javaFresh((dynamic_cast<const void*>(javaRaw(palette)) == dynamic_cast<const void*>(javaRaw(GDRecolorizer::EMPTY)))
                        ?
                                javaRaw(this->worldImage[0])
                                :

                            palette->frame(JavaTemps().keep(javaHere(this->gdObject)->animation), JavaTemps().keep(javaHere(JavaTemps().keep(this->getIndexedAnimationInterface()))->getFrame()))));;
    

                        if(this->pathFrame_)
                        
                                    {
                                    
    float sx = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleX)));;
    

    float sy = (JavaTemps(), Math::abs(JavaTemps().keep(javaHere(this->gdObject)->scaleY)));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(x -javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->pathOriginX *sx))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(y -javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->pathOriginY *sy))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(this->gdObject)->Angle())); return javaHere(image)->draw(graphics, std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(Math::round(JavaTemps().keep(javaHere(this->gdObject)->width *sx))), JavaTemps().keep(Math::round(JavaTemps().keep(javaHere(this->gdObject)->height *sy)))); }());
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->panelMargins.javaLength() > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(image)->panel(graphics, x, y, JavaTemps().keep(javaHere(this->gdObject)->width), JavaTemps().keep(javaHere(this->gdObject)->height), javaRaw(this->panelMargins), javaRaw(this->panelTiled)));
    

                                    }
                                
                             else 
                        if(this->tiledImage)
                        
                                    {
                                    (JavaTemps(), javaHere(image)->tile(graphics, x, y, JavaTemps().keep(javaHere(this->gdObject)->width), JavaTemps().keep(javaHere(this->gdObject)->height), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(javaRaw(this->textureOffsetX))))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(javaRaw(this->textureOffsetY))))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(this->gdObject)->opacity)))));
    

                                    }
                                
                        else {
                            
    int32_t rgb = (JavaTemps(), javaHere(this->gdObject)->basicColor == javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->NULL_COLOR
                        ?
                                0xffffff
                                :

                            javaHere(JavaTemps().keep(javaHere(this->gdObject)->basicColor))->intValue()&0xffffff);;
    

    int32_t opacity = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(Math::min(255, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(this->gdObject)->opacity)))))));;
    

                        if((JavaTemps(), this->worldImage == javaHere(this->gdObject)->sharedFrame && this->worldImage.javaLength() > 0 && (dynamic_cast<const void*>(javaRaw(palette)) == dynamic_cast<const void*>(javaRaw(GDRecolorizer::EMPTY))) && rgb == 0xffffff && opacity == 255 && javaHere(this->gdObject)->Angle() == 0 && javaHere(this->gdObject)->width == javaHere(JavaTemps().keep(javaHere(image)->getSource()))->getWidth() && javaHere(this->gdObject)->height == javaHere(JavaTemps().keep(javaHere(image)->getSource()))->getHeight()))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawImage(JavaTemps().keep(javaHere(image)->getSource()), x, y, Graphics::LEFT | Graphics::TOP));
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(x -javaHere(this->skeleton)->offsetX(JavaTemps().keep(javaHere(this->gdObject)->width)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(y -javaHere(this->skeleton)->offsetY(JavaTemps().keep(javaHere(this->gdObject)->height)))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaHere(this->gdObject)->Angle())); return javaHere(image)->draw(graphics, std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(javaHere(this->gdObject)->width), JavaTemps().keep(javaHere(this->gdObject)->height), opacity<<24 | rgb); }());
    

                        }
                            

                        }
                            

                                    }
                                
                             else 
                        if(this->bitmapText == GDBitmapText::EMPTY)
                        
                                    {
                                    
                        if(this->centeredTextBox)
                        
                                    {
                                    
    JavaFin<TextInterface*> text = (JavaTemps(), javaFresh(javaCast<TextInterface*>(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[0]))));;
    

    int32_t textX = (JavaTemps(), x +(javaHere(this->gdObject)->width -javaHere(text)->getWidth()) /2);;
    

    int32_t textY = (JavaTemps(), y -javaHere(text)->getFontHeight() /2);;
    
(JavaTemps(), javaHere(JavaTemps().keep(this->indexedAnimationInterfaceArrayP[javaHere(this->gdObject)->animation]))->paintXY(javaRaw(spriteGraphics), textX, textY));
    

                                    }
                                
                             else 
                        if(this->spriteRasterWidth > 0)
                        
                                    {
                                    
    int32_t width = (JavaTemps(), javaHere(this->gdObject)->width);;
    

    int32_t height = (JavaTemps(), javaHere(this->gdObject)->height);;
    

    int32_t left = (JavaTemps(), spriteGraphics->getClipX());;
    

    int32_t top = (JavaTemps(), spriteGraphics->getClipY());;
    

    int32_t clipWidth = (JavaTemps(), spriteGraphics->getClipWidth());;
    

    int32_t clipHeight = (JavaTemps(), spriteGraphics->getClipHeight());;
    

    int32_t saved = (JavaTemps(), projection->clipViewport(javaRaw(spriteGraphics), x, y, width, height));;
    

        {
        
        auto finallyFunction_N100271 = [&]() {
            (JavaTemps(), projection->restoreViewport(javaRaw(spriteGraphics), saved, left, top, clipWidth, clipHeight));
    

        };
        
        struct FinallyGuard_N100271 { decltype(finallyFunction_N100271)& function; bool active; ~FinallyGuard_N100271() noexcept(false) { if (active) function(); } } finallyGuard_N100271{finallyFunction_N100271, true};
        try {
        
        {
            
    bool transformed = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(width) /javaDivisor(javaRaw(this->spriteRasterWidth)))); return projection->viewport(javaRaw(spriteGraphics), x, y, std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(height) /javaDivisor(javaRaw(this->spriteRasterHeight)))); }());;
    
(JavaTemps(), javaHere(JavaTemps().keep(this->indexedAnimationInterfaceArrayP[javaHere(this->gdObject)->animation]))->paintXY(javaRaw(spriteGraphics), transformed
                        ?
                                0
                                :

                            x, transformed
                        ?
                                0
                                :

                            y));
    

        }

        } catch (...) {
            finallyGuard_N100271.active = false;
            (JavaTemps(), finallyFunction_N100271());
            throw;
        }
        }


                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(this->indexedAnimationInterfaceArrayP[javaHere(this->gdObject)->animation]))->paintXY(javaRaw(spriteGraphics), x, y));
    

                        }
                            
(JavaTemps(), javaHere(this->primitiveDrawing)->paintXY(graphics, x, y));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->gdObject)->opacity > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(this->bitmapText)->paint(graphics, x, y));
    

                                    }
                                

        }

        } catch (...) {
            finallyGuard_N97695.active = false;
            (JavaTemps(), finallyFunction_N97695());
            throw;
        }
        }


                        if(this->titleMenu != GDTitleMenu::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->titleMenu)->paint(graphics, x, y));
    

                                    }
                                

                        if(this->dialog != GDSettingsDialog::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->dialog)->paint(graphics, x, y));
    

                                    }
                                

                        if(this->shop != GDShopDialog::EMPTY)
                        
                                    {
                                    (JavaTemps(), javaHere(this->shop)->paint(graphics, x, y));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->floatingLabel))))
                        
                                    {
                                    (JavaTemps(), GDShopDialog::paintNotice(graphics, x, y, javaRaw(this->floatingLabel)));
    

                                    }
                                

                        if(this->selector != GDLevelSelector::NONE)
                        
                                    {
                                    (JavaTemps(), javaHere(this->selector)->paint(graphics, x, y));
    

                                    }
                                

                        if(this->minimap != GDMinimap::NONE)
                        
                                    {
                                    (JavaTemps(), javaHere(this->minimap)->paint(graphics, x, y));
    

                                    }
                                

                        if((JavaTemps(), !captured && !AndroidUtil::isAndroid() && this->bitmapText == GDBitmapText::EMPTY && this->worldImage.javaLength() == 0))
                        
                                    {
                                    (JavaTemps(), this->paintDebug(graphics));
    

                                    }
                                

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "paint", &e));
    
}

}


    auto GDGameLayer::paintThreed(Graphics* graphics) -> void{

                        if(!this->sceneLayerVisible)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

        try {
            
    JavaFin<ViewPositionBase*> viewPosition = (JavaTemps(), javaFresh(this->getViewPosition()));;
    

    int32_t x = (JavaTemps(), javaHere(viewPosition)->getX() -this->viewOriginX);;
    

    int32_t y = (JavaTemps(), javaHere(viewPosition)->getY() -this->viewOriginY);;
    

    int32_t z = (JavaTemps(), javaHere(viewPosition)->getZ());;
    
(JavaTemps(), javaHere(JavaTemps().keep(this->indexedAnimationInterfaceArrayP[javaHere(this->gdObject)->animation]))->paintThreedXYZ(graphics, x, y, z));
    
(JavaTemps(), javaHere(this->primitiveDrawing)->paintThreedXYZ(graphics, x, y, z));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "paintThreed", &e));
    
}

}


    auto GDGameLayer::paintPoints(Graphics* graphics) -> void{
}


    auto GDGameLayer::paintAngle(int16_t angle, Graphics* graphics) -> void{

    int32_t adjustedAngle = angle;;
    
}


    auto GDGameLayer::paintDebug(Graphics* graphics) -> void{

                        if(!this->sceneLayerVisible)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), MultiPlayerGameLayer::paintDebug(graphics));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->getCollidableInferface()))->paint(this, graphics));
    
}


    auto GDGameLayer::setBasicColor(BasicColor* basicColor) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[0]))->setBasicColorP(basicColor));
    
}


    auto GDGameLayer::setBackgroundBasicColor(BasicColor* basicColor) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[0]))->setBackgroundBasicColorP(basicColor));
    
}


    auto GDGameLayer::setText(int32_t value) -> void{
(JavaTemps(), this->setText(JavaTemps().keep(JavaString::numberText(value))));
    
}


    auto GDGameLayer::setText(std::string text) -> void{

    JavaFin<TextInterface*> textInterface = (JavaTemps(), javaFresh((javaCast<TextInterface*>(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[0])))));;
    

                        if((JavaTemps(), (text).empty()))
                        
                                    {
                                    (JavaTemps(), textInterface->setTextWithOnMeasure(JavaTemps().keep(javaHere(this->stringUtil)->EMPTY_STRING), javaRaw(this->textChangeListener)));
    

                                    }
                                
                        else {
                            (JavaTemps(), textInterface->setTextWithOnMeasure(javaRaw(text), javaRaw(this->textChangeListener)));
    

                        }
                            
}


    auto GDGameLayer::onMeasure() -> void{
throw (JavaTemps(), RuntimeException());
}


    auto GDGameLayer::Text() -> std::string{

                        if(this->textEntryActive)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->textEntryValue;

                                    }
                                

    JavaFin<TextInterface*> textInterface = (JavaTemps(), javaFresh((javaCast<TextInterface*>(JavaTemps().keep(this->initIndexedAnimationInterfaceArrayP[0])))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(textInterface->getText());;
}


    auto GDGameLayer::getDimensionalBehavior() -> GDTwodBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->dimensionalBehavior;
}


    auto GDGameLayer::setValue(int32_t value) -> void{
throw (JavaTemps(), RuntimeException());
}


    auto GDGameLayer::Value() -> int32_t{
throw (JavaTemps(), RuntimeException());
}


    auto GDGameLayer::toStringAppend(StringMaker* stringBuffer) -> void{
(JavaTemps(), MultiPlayerGameLayer::toStringAppend(javaRaw(stringBuffer)));
    

                        if(this->dimensionalBehavior != 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->dimensionalBehavior)->getAnimationBehavior()))->toString(javaRaw(this->gdObject), javaRaw(stringBuffer)));
    

                                    }
                                
(JavaTemps(), javaHere(stringBuffer)->append(JavaTemps().keep(JavaString::valueOf(javaRaw(this->gdObject)))));
    
}


    auto GDGameLayer::toString() -> std::string{

    JavaFin<StringMaker*> stringBuffer = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    
(JavaTemps(), this->toStringAppend(javaRaw(stringBuffer)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(stringBuffer)));;
}


    auto GDGameLayer::javaFields() -> void{
(JavaTemps(), this->stringUtil= javaFresh(StringUtil::getInstance()));
    
(JavaTemps(), this->frameUtil= javaFresh(FrameUtil::getInstance()));
    
(JavaTemps(), this->scaleFactorFactory= javaFresh(ScaleFactorFactory::getInstance()));
    
(JavaTemps(), this->SCALE_FACTOR= javaFresh(javaHere(this->scaleFactorFactory)->DEFAULT_SCALE_FACTOR));
    
this->SCALE_FACTOR2= this->SCALE_FACTOR *2;
    
(JavaTemps(), this->quarterWidth= javaFresh((this->getHalfWidth()>>1) -1));
    
(JavaTemps(), this->quarterHeight= javaFresh((this->getHalfHeight()>>1) -1));
    
this->indexedAnimationInterfaceArrayP= NullIndexedAnimationFactory::NULL_INDEXED_ANIMATION_ARRAY;
    
(JavaTemps(), this->linkedGDGameLayerList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
this->tileSurfaces= GDGameLayer::NO_TILE_SURFACES;
    
this->spriteMask= this;
    
this->bitmapText= GDBitmapText::EMPTY;
    
this->rectanglePath= GDRectanglePath::EMPTY;
    
this->strokeSurface= GDStrokeSurface::EMPTY;
    
this->abilities= GDAbilityBar::EMPTY;
    
this->viewControl= GDViewControl::EMPTY;
    
this->field= GDMarchingField::EMPTY;
    
this->fieldMask= GDMarchingField::EMPTY;
    
this->scrollView= GDScrollView::EMPTY;
    
this->buttonEffect= GDButtonEffect::EMPTY;
    
this->styledText= GDRichText::NONE;
    
this->pathOverlay= GDPathMotion::EMPTY;
    
this->emitters= GDGameLayer::NO_EMITTERS;
    
(JavaTemps(), this->panelMargins= javaFresh(JavaArray<int32_t>(0)));
    
this->worldImage= GDGameLayer::NO_WORLD_IMAGE;
    
this->recolorizer= GDRecolorizer::EMPTY;
    
this->skeleton= GDSkeletalSprite::EMPTY;
    
this->tiledScene= GDTiledScene::EMPTY;
    
this->grid= GDMutableGrid::EMPTY;
    
this->renderView= GDRenderView::EMPTY;
    
this->lightMap= GDLightMap::NONE;
    
this->selector= GDLevelSelector::NONE;
    
this->minimap= GDMinimap::NONE;
    
this->chatBubble= GDChatBubble::NONE;
    
this->viewZoom= 1.0;
    
this->titleMenu= GDTitleMenu::EMPTY;
    
this->upgradePicker= GDUpgradePicker::EMPTY;
    
this->gamepadTester= GDGamepadTester::NONE;
    
this->weaponHud= GDWeaponHud::EMPTY;
    
this->characterSelector= GDCharacterSelector::EMPTY;
    
this->questPanel= GDQuestUI::Panel::EMPTY;
    
this->gameOverDialog= GDGameOverDialog::EMPTY;
    
this->dialogueBox= GDDialogueBox::EMPTY;
    
this->transition= GDFlashTransition::NONE;
    
this->dialog= GDSettingsDialog::EMPTY;
    
this->shop= GDShopDialog::EMPTY;
    
this->floatingLabel= "";
    
this->sceneLayerVisible= true;
    
(JavaTemps(), this->scalableProcessor= javaFresh(ScalableBaseProcessor::getInstance()));
    
(JavaTemps(), this->moveProcessor= javaFresh(javaConstructInner([&]() { return JavaNew<MoveProcessor>(this).get(); }, this)));
    
this->processor= this->moveProcessor;
    
this->velocityBehavior= DragVelocityBehavior::instance;
    
(JavaTemps(), this->textChangeListener= javaFresh(javaConstructInner([&]() { return JavaNew<GDTextChangeListener>(this).get(); }, this)));
    
this->timedAnimation=  -1;
    
this->textEntryValue= "";
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_CPP

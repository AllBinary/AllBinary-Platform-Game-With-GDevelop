
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/pickup/PickupLayer.h>
#include <org/allbinary/game/layer/weapon/WeaponLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/score/displayable/HighScoreTextBox.h>
#include <org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h>
#include <org/allbinary/graphics/form/ScrollCurrentSelectionForm.h>
#include <org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>
#include <org/allbinary/game/displayable/canvas/BasicPaintablesCanvas.h>
#include <org/allbinary/game/displayable/canvas/DemoCanvas.h>
#include <org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h>
#include <org/allbinary/game/displayable/canvas/GameInputMappingInstructionsCanvas.h>
#include <org/allbinary/game/displayable/canvas/StartCanvas.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/game/score/displayable/HighScoresCanvas.h>
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h>
#include <org/allbinary/graphics/form/item/CustomTextBox.h>
#include <org/allbinary/animation/image/sprite/AdjustedSpriteIndexedAnimation.h>
#include <org/allbinary/game/displayable/canvas/GameCommandCanvas.h>
#include <org/allbinary/game/input/TestingInputSingleton.h>
#include <org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h>
#include <org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h>
#include <org/allbinary/game/layer/PlayerGameInputGameLayer.h>
#include <org/allbinary/game/paint/OverScanColorFillPaintable.h>
#include <org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h>
#include <javax/microedition/lcdui/NullCanvas.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/ag/layer/pickup/health/HealLayer.h>
#include <org/allbinary/game/ag/layer/pickup/life/LifeLayer.h>
#include <org/allbinary/game/ag/layer/pickup/points/PointsLayer.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/configuration/feature/GameFeatureCanvas.h>
#include <org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h>
#include <org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h>
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#include <org/allbinary/game/displayable/canvas/NullDisplayable.h>
#include <org/allbinary/game/displayable/canvas/OverlayPaintable.h>
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#include <org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>
#include <org/allbinary/game/layer/geographic/map/MiniMapLayer.h>
#include <org/allbinary/game/layer/pickup/IconLayer.h>
#include <org/allbinary/game/paint/BasicGameDemoPaintable.h>
#include <org/allbinary/game/paint/ColorFillPaintable.h>
#include <org/allbinary/game/paint/help/InputMappingHelpPaintable.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/allbinary/graphics/paint/AnimationCompositePaintable.h>
#include <org/microemu/graphics/form/item/CustomCustomItem.h>
#include <org/allbinary/game/ag/life/HealthIncludingLifeBar.h>
#include <org/allbinary/game/displayable/canvas/BasicPopupMenuPaintable.h>
#include <org/allbinary/game/displayable/canvas/EndGamePaintable.h>
#include <org/allbinary/game/displayable/canvas/GameCanvasNonBotPaintable.h>
#include <org/allbinary/game/health/HealthBar.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>
#include <org/allbinary/game/layer/PaintableLayerComposite.h>
#include <org/allbinary/game/layer/SWTBlackPaintable.h>
#include <org/allbinary/game/paint/AboutPaintable.h>
#include <org/allbinary/game/paint/ColorFillBasePaintable.h>
#include <org/allbinary/game/paint/FullScreenPaintable.h>
#include <org/allbinary/game/paint/help/HelpPaintable.h>
#include <org/allbinary/game/paint/MainGameDemoStatePaintable.h>
#include <org/allbinary/game/paint/OwnershipPaintable.h>
#include <org/allbinary/game/paint/PressStartMenuPaintable.h>
#include <org/allbinary/game/score/HighScoresPaintable.h>
#include <org/allbinary/graphics/canvas/transition/progress/ProgressPaintable.h>
#include <org/allbinary/graphics/form/FormPaintable.h>
#include <org/allbinary/graphics/form/MultipleScrollSelectionFormRectPaintable.h>
#include <org/allbinary/graphics/paint/PaintableComposite.h>
#include <org/allbinary/graphics/paint/SimpleTextPaintable.h>
#include <org/allbinary/input/motion/button/TouchButton.h>
#include <org/allbinary/input/motion/button/TouchButtonsMappingPaintable.h>
#include <org/allbinary/input/motion/button/TouchButtonsPaintable.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/NullLayer.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Integer.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/game/TiledLayer.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/AllBinaryJ2METiledLayer.h")
#include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"
#elif __has_include("AllBinaryJ2METiledLayer.h")
#include "AllBinaryJ2METiledLayer.h"
#endif


PlacementAllBinaryJ2METiledLayer::PlacementAllBinaryJ2METiledLayer(int32_t dataId, TiledLayer* tiledLayer, std::vector<std::vector<int32_t>> i_Map2DArray, int32_t debugColor) : AllBinaryJ2METiledLayer(dataId, tiledLayer, i_Map2DArray, debugColor), colorArray({BasicColorFactory::getInstance()->RED->intValue(), BasicColorFactory::getInstance()->GREEN->intValue(), BasicColorFactory::getInstance()->YELLOW->intValue(), BasicColorFactory::getInstance()->BLUE->intValue()}){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


    auto PlacementAllBinaryJ2METiledLayer::setPosition(int32_t x, int32_t y, int32_t z) -> void{
AllBinaryJ2METiledLayer::setPosition(x, y, z);
    
}


    auto PlacementAllBinaryJ2METiledLayer::paint(Graphics* graphics) -> void{
AllBinaryJ2METiledLayer::paint(graphics);
    
}


    auto PlacementAllBinaryJ2METiledLayer::paintPlacementDebug(Graphics* graphics) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_PLACEMENTALLBINARYJ2METILEDLAYER_CPP


        /*
                *  
                * Copyright (c) 2006 All Binary 
                * All Rights Reserved. 
                * Don't Duplicate or Distributed. 
                * Trade Secret Information 
                * For Internal Use Only 
                * Confidential 
                * Unpublished 
                *  
                * Created By: Travis Berthelot 
                * Date: August 6, 2006 
                *  
                *  
                * Modified By         When       ?   
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_CPP
        #define ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/map/GDGeographicMap.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/game/map/GDGeographicMap.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/ImageBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h>
#include <org/allbinary/animation/caption/CaptionIndexedAnimation.h>
#include <org/allbinary/animation/compound/CompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/ScrollBarAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/SliderAnimation.h>
#include <org/allbinary/animation/image/ImageAnimation.h>
#include <org/allbinary/animation/image/ImageArrayAnimation.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/TweenedImageAnimation.h>
#include <org/allbinary/animation/RotationAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/ag/ai/HorizontaRotationManeuverAI.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/gd/resource/GDBombLaserretro003Sound.h>
#include <org/allbinary/game/gd/resource/GDLaserretro004Sound.h>
#include <org/allbinary/game/gd/resource/GDLowrandomSound.h>
#include <org/allbinary/game/gd/resource/GDRetroExplosionShort07Sound.h>
#include <org/allbinary/game/gd/resource/GDRetroExplosionShort08Sound.h>
#include <org/allbinary/game/gd/resource/GDRetroExplosionShort10Sound.h>
#include <org/allbinary/game/gd/resource/GDTwotone2Sound.h>
#include <org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/graphics/CellPosition.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/audio/PCClipWavPlayer.h>
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Image.h>

      
#include <javax/microedition/lcdui/game/TiledLayer.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>

      
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>

      
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.h>

      
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h>

      
#include <org/allbinary/time/GameTickTimeDelayHelperFactory.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/mapeditor/core/Animation.h>

      
#include <org/mapeditor/core/Frame.h>

      
#include <org/mapeditor/core/Tile.h>

      
#include <org/mapeditor/core/TileLayer.h>

      
#include <org/mapeditor/core/TileSet.h>

      
#include <org/mapeditor/core/TiledMap.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/map/Object.h")
#include "org/allbinary/game/map/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


GDGeographicMap::GDGeographicMap(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, std::vector<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory) : RaceTrackGeographicMap(new RaceTrackInfo(SmallIntegerSingletonFactory::getInstance()->getAt(tileLayer->getId()), JavaString::valueOf(SmallIntegerSingletonFactory::getInstance()->getAt(tileLayer->getId())), new RaceTrackFrictionProperties(int32_t(0), int32_t(0)), foregroundColor, backgroundColor, int32_t(0), int32_t(0), int32_t(0)), new RaceTrackData(SmallIntegerSingletonFactory::getInstance()->getAt(int32_t(0)), map->getTileWidth(), map->getTileHeight(), map->getTileWidth() /4, map->getTileHeight() /4, cellTypeIdToGeographicMapCellType, tileLayer->getMapArray()), tiledLayerFactoryInterface, new SimpleGeographicMapCellPositionFactory(), new GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->map= map;
    

    BasicArrayList* tileList = new BasicArrayListD();;
    
this->createAnimationTiles(tileList);
    

    int32_t size = tileList->size();;
    
this->animationTileIndexArray= std::vector<int32_t>(size);
    
this->startTimeFrameArray= std::vector<int64_t>(size);
    
this->currentFrameArray= std::vector<int32_t>(size);
    
this->animationArray= std::vector<Animation*>(size);
    
this->setAnimations(tileList);
    
}


    auto GDGeographicMap::getMap() -> TiledMap*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->map;
}


    auto GDGeographicMap::createAnimationTiles(BasicArrayList* tileList) -> void{

    BasicArrayList* tileSetList = this->map->getTileSets();;
    

    int32_t size = tileSetList->size();;
    

                        if(size > 0)
                        
                                    {
                                    
    TileSet* tileSet;;
    

    Tile* tile;;
    

    Animation* animation;;
    

    int32_t tileCount= 0;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
tileSet= dynamic_cast<TileSet*>(tileSetList->get(index));
    
tileCount= tileSet->getTilecount();
    



        
                        for (
    int32_t index2 = 0;index2 < tileCount; index2++)
        {
tile= tileSet->getTile(index2);
    
animation= tile->getAnimation();
    

                        if((dynamic_cast<const void*>(animation) != dynamic_cast<const void*>(Animation::NULL_ANIMATION)))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(tileList, tile));;
    

                                    }
                                
}

}


                                    }
                                
}


    auto GDGeographicMap::setAnimations(BasicArrayList* tileList) -> void{

    Features* features = Features::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

                        if(features->isFeature(openGLFeatureFactory->OPENGL_2D_AND_3D) || features->isFeature(openGLFeatureFactory->OPENGL_3D))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t size = tileList->size();;
    

    int32_t animationTileIndex= 0;;
    

    std::string CREATING_ANIMATION_TILE = "Creating AnimationTile: ";;
    

    Tile* tile;;
    

    Animation* animation;;
    

    AllBinaryJ2METiledLayer* allBinaryJ2METiledLayer = dynamic_cast<AllBinaryJ2METiledLayer*>(this->getAllBinaryTiledLayer());;
    

    TiledLayer* tiledLayer = allBinaryJ2METiledLayer->getTiledLayer();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
tile= dynamic_cast<Tile*>(tileList->get(index));
    
animationTileIndex= tiledLayer->createAnimatedTile(tile->getId());
    
this->logUtil->putF(JavaString::valueOf(CREATING_ANIMATION_TILE) +JavaString::valueOf(animationTileIndex), this, this->commonStrings->PROCESS);
    
this->animationArray[index]= animation= tile->getAnimation();
    
this->animationTileIndexArray[index]= animationTileIndex;
    
allBinaryJ2METiledLayer->updateCells((dynamic_cast<TileLayer*>(this->map->getLayer(int32_t(0))))->getMapArray(), (dynamic_cast<Frame*>(animation->getFrame()->get(int32_t(0))))->getTileid(), animationTileIndex);
    
}

}


    auto GDGeographicMap::update() -> void{

    Features* features = Features::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

                        if(features->isFeature(openGLFeatureFactory->OPENGL_2D_AND_3D) || features->isFeature(openGLFeatureFactory->OPENGL_3D))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int64_t startTime = GameTickTimeDelayHelperFactory::getInstance()->startTime;;
    

    int32_t size = static_cast<int32_t>(this->animationArray.size());;
    

    Animation* animation;;
    

    Frame* frame;;
    

    TiledLayer* tiledLayer = (dynamic_cast<AllBinaryJ2METiledLayer*>(this->getAllBinaryTiledLayer()))->getTiledLayer();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
animation= dynamic_cast<Animation*>(this->animationArray[index]);
    
frame= dynamic_cast<Frame*>(animation->getFrame()->get(this->currentFrameArray[index]));
    

                        if(startTime -this->startTimeFrameArray[index] > frame->getDuration())
                        
                                    {
                                    this->startTimeFrameArray[index]= startTime;
    
tiledLayer->setAnimatedTile(this->animationTileIndexArray[index], frame->getTileid());
    

                        if(this->currentFrameArray[index] +1 < animation->getFrame()->size())
                        
                                    {
                                    this->currentFrameArray[index]++;
    

                                    }
                                
                        else {
                            this->currentFrameArray[index]= 0;
    

                        }
                            

                                    }
                                
}

}


    auto GDGeographicMap::reset() -> void{

    AllBinaryTiledLayer* allBinaryTiledLayer = this->getAllBinaryTiledLayer();;
    

    int32_t lastHeight = GameTickDisplayInfoSingleton::getInstance()->getLastHeight();;
    

    int32_t y =  -lastHeight +allBinaryTiledLayer->getHeight();;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setPosition(values...)) { if (auto* widget = dynamic_cast<PlacementAllBinaryJ2METiledLayer*>(receiver)) return widget->PlacementAllBinaryJ2METiledLayer::setPosition(values...); if (auto* widget = dynamic_cast<AllBinaryJ2METiledLayer*>(receiver)) return widget->AllBinaryJ2METiledLayer::setPosition(values...); return receiver->setPosition(values...); }(allBinaryTiledLayer, int32_t(0),  -y, allBinaryTiledLayer->getZP()));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGeographicMap::getCellPositionAtXY(int32_t x, int32_t y) -> GeographicMapCellPosition*{

    AllBinaryTiledLayer* allBinaryTiledLayer = this->getAllBinaryTiledLayer();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return RaceTrackGeographicMap::getCellPositionAtXY(x +allBinaryTiledLayer->getXP(), y +allBinaryTiledLayer->getYP());;
}


    auto GDGeographicMap::getCellPositionAtXYNoThrow(int32_t x, int32_t y) -> GeographicMapCellPosition*{

    AllBinaryTiledLayer* allBinaryTiledLayer = this->getAllBinaryTiledLayer();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return RaceTrackGeographicMap::getCellPositionAtXYNoThrow(x +allBinaryTiledLayer->getXP(), y +allBinaryTiledLayer->getYP());;
}




        #endif //ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_CPP

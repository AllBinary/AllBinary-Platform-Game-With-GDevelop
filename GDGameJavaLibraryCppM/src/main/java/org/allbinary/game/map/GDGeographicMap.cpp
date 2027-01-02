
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

      
#include <org/mapeditor/core/TiledAnimation.h>

      
#include <org/mapeditor/core/TiledFrame.h>

      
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


GDGeographicMap::GDGeographicMap(JavaBlank javaBlank) : RaceTrackGeographicMap(javaBlank) {
            (void) javaBlank;
        }

        
GDGeographicMap::GDGeographicMap(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, JavaArray<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory) : GDGeographicMap(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory));
        }
        
auto GDGeographicMap::javaConstruct(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, JavaArray<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory) -> void
            {
        (JavaTemps(), JavaSuper<RaceTrackGeographicMap>{this, JavaTemps().keep(JavaNew<RaceTrackInfo>{JavaTemps().keep(javaHere(JavaTemps().keep(SmallIntegerSingletonFactory::getInstance()))->getAt(JavaTemps().keep(javaHere(tileLayer)->getId()))), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(SmallIntegerSingletonFactory::getInstance()))->getAt(JavaTemps().keep(javaHere(tileLayer)->getId()))))), JavaTemps().keep(JavaNew<RaceTrackFrictionProperties>(javaOrdered(int32_t(0)), int32_t(0)).get()),javaOrdered( foregroundColor),javaOrdered( backgroundColor),javaOrdered( int32_t(0)),javaOrdered( int32_t(0)), int32_t(0)}.get()), JavaTemps().keep(JavaNew<RaceTrackData>(JavaTemps().keep(javaHere(JavaTemps().keep(SmallIntegerSingletonFactory::getInstance()))->getAt(int32_t(0))), JavaTemps().keep(javaHere(map)->getTileWidth()), JavaTemps().keep(javaHere(map)->getTileHeight()), JavaTemps().keep(javaHere(map)->getTileWidth() /4), JavaTemps().keep(javaHere(map)->getTileHeight() /4),javaOrdered( cellTypeIdToGeographicMapCellType), JavaTemps().keep(javaHere(tileLayer)->getMapArray())).get()),javaOrdered( tiledLayerFactoryInterface), JavaTemps().keep(JavaNew<SimpleGeographicMapCellPositionFactory>().get()), JavaTemps().keep(JavaNew<GeographicMapCellPositionBaseFactory>().get()), geographicMapCellTypeFactory, customMapGeneratorBaseFactory});


                            //For kotlin this is before the body of the constructor.
                    
this->map= map;
    

    JavaFin<BasicArrayList*> tileList = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    
(JavaTemps(), this->createAnimationTiles(javaRaw(tileList)));
    

    int32_t size = (JavaTemps(), javaHere(tileList)->size());;
    
(JavaTemps(), this->animationTileIndexArray= javaFresh(JavaArray<int32_t>(size)));
    
(JavaTemps(), this->startTimeFrameArray= javaFresh(JavaArray<int64_t>(size)));
    
(JavaTemps(), this->currentFrameArray= javaFresh(JavaArray<int32_t>(size)));
    
(JavaTemps(), this->animationArray= javaFresh(JavaArray<TiledAnimation*>(size)));
    
(JavaTemps(), this->setAnimations(javaRaw(tileList)));
    
}


    auto GDGeographicMap::getMap() -> TiledMap*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->map;
}


    auto GDGeographicMap::createAnimationTiles(BasicArrayList* tileList) -> void{

    JavaFin<BasicArrayList*> tileSetList = (JavaTemps(), javaFresh(javaHere(this->map)->getTileSets()));;
    

    int32_t size = (JavaTemps(), tileSetList->size());;
    

                        if(size > 0)
                        
                                    {
                                    
    JavaVar<TileSet*> tileSet;;
    

    JavaVar<Tile*> tile;;
    

    JavaVar<TiledAnimation*> animation;;
    

    int32_t tileCount= 0;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), tileSet= javaFresh(javaCast<TileSet*>(JavaTemps().keep(tileSetList->get(index)))));
    
(JavaTemps(), tileCount= tileSet->getTilecount());
    



        
                        for (
    int32_t index2 = 0;index2 < tileCount; index2++)
        {
(JavaTemps(), tile= javaFresh(tileSet->getTile(index2)));
    
(JavaTemps(), animation= javaFresh(tile->getAnimation()));
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(animation)) != dynamic_cast<const void*>(javaRaw(TiledAnimation::NULL_ANIMATION)))))
                        
                                    {
                                    (JavaTemps(), javaHere(tileList)->add(javaRaw(tile)));
    

                                    }
                                
}

}


                                    }
                                
}


    auto GDGeographicMap::setAnimations(BasicArrayList* tileList) -> void{

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

    JavaFin<OpenGLFeatureFactory*> openGLFeatureFactory = (JavaTemps(), javaFresh(OpenGLFeatureFactory::getInstance()));;
    

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_2D_AND_3D)) || features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_3D))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t size = (JavaTemps(), javaHere(tileList)->size());;
    

    int32_t animationTileIndex= 0;;
    

    std::string CREATING_ANIMATION_TILE = "Creating AnimationTile: ";;
    

    JavaVar<Tile*> tile;;
    

    JavaVar<TiledAnimation*> animation;;
    

    JavaFin<AllBinaryJ2METiledLayer*> allBinaryJ2METiledLayer = (JavaTemps(), javaFresh(javaCast<AllBinaryJ2METiledLayer*>(JavaTemps().keep(this->getAllBinaryTiledLayer()))));;
    

    JavaFin<TiledLayer*> tiledLayer = (JavaTemps(), javaFresh(allBinaryJ2METiledLayer->getTiledLayer()));;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), tile= javaFresh(javaCast<Tile*>(JavaTemps().keep(javaHere(tileList)->get(index)))));
    
(JavaTemps(), animationTileIndex= tiledLayer->createAnimatedTile(JavaTemps().keep(tile->getId())));
    
(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(JavaString::valueOf(CREATING_ANIMATION_TILE) +JavaString::valueOf(animationTileIndex)), this, JavaTemps().keep(javaHere(this->commonStrings)->PROCESS)));
    
(JavaTemps(), this->animationArray[index]= javaFresh(animation= tile->getAnimation()));
    
(JavaTemps(), this->animationTileIndexArray[index]= animationTileIndex);
    
(JavaTemps(), allBinaryJ2METiledLayer->updateCells(JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<TileLayer*>(JavaTemps().keep(javaHere(this->map)->getLayer(int32_t(0)))))))->getMapArray()), JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<TiledFrame*>(JavaTemps().keep(javaHere(JavaTemps().keep(animation->getFrame()))->get(int32_t(0)))))))->getTileid()), animationTileIndex));
    
}

}


    auto GDGeographicMap::update() -> void{

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

    JavaFin<OpenGLFeatureFactory*> openGLFeatureFactory = (JavaTemps(), javaFresh(OpenGLFeatureFactory::getInstance()));;
    

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_2D_AND_3D)) || features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_3D))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int64_t startTime = (JavaTemps(), javaHere(JavaTemps().keep(GameTickTimeDelayHelperFactory::getInstance()))->startTime);;
    

    int32_t size = (JavaTemps(), this->animationArray.javaLength());;
    

    JavaVar<TiledAnimation*> animation;;
    

    JavaVar<TiledFrame*> frame;;
    

    JavaFin<TiledLayer*> tiledLayer = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((javaCast<AllBinaryJ2METiledLayer*>(JavaTemps().keep(this->getAllBinaryTiledLayer())))))->getTiledLayer()));;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), animation= javaFresh(javaCast<TiledAnimation*>(JavaTemps().keep(this->animationArray[index]))));
    
(JavaTemps(), frame= javaFresh(javaCast<TiledFrame*>(JavaTemps().keep(javaHere(JavaTemps().keep(animation->getFrame()))->get(JavaTemps().keep(this->currentFrameArray[index]))))));
    

                        if((JavaTemps(), startTime -this->startTimeFrameArray[index] > frame->getDuration()))
                        
                                    {
                                    (JavaTemps(), this->startTimeFrameArray[index]= startTime);
    
(JavaTemps(), tiledLayer->setAnimatedTile(JavaTemps().keep(this->animationTileIndexArray[index]), JavaTemps().keep(frame->getTileid())));
    

                        if((JavaTemps(), this->currentFrameArray[index] +1 < javaHere(JavaTemps().keep(animation->getFrame()))->size()))
                        
                                    {
                                    (JavaTemps(), this->currentFrameArray[index]++);
    

                                    }
                                
                        else {
                            (JavaTemps(), this->currentFrameArray[index]= 0);
    

                        }
                            

                                    }
                                
}

}


    auto GDGeographicMap::reset() -> void{

    JavaFin<AllBinaryTiledLayer*> allBinaryTiledLayer = (JavaTemps(), javaFresh(this->getAllBinaryTiledLayer()));;
    

    int32_t lastHeight = (JavaTemps(), javaHere(JavaTemps().keep(GameTickDisplayInfoSingleton::getInstance()))->getLastHeight());;
    

    int32_t y =  (JavaTemps(), -lastHeight +allBinaryTiledLayer->getHeight());;
    
(JavaTemps(), allBinaryTiledLayer->setPosition(int32_t(0),  -y, JavaTemps().keep(allBinaryTiledLayer->getZP())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGeographicMap::getCellPositionAtXY(int32_t x, int32_t y) -> GeographicMapCellPosition*{

    JavaFin<AllBinaryTiledLayer*> allBinaryTiledLayer = (JavaTemps(), javaFresh(this->getAllBinaryTiledLayer()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(RaceTrackGeographicMap::getCellPositionAtXY(JavaTemps().keep(x +allBinaryTiledLayer->getXP()), JavaTemps().keep(y +allBinaryTiledLayer->getYP())));;
}


    auto GDGeographicMap::getCellPositionAtXYNoThrow(int32_t x, int32_t y) -> GeographicMapCellPosition*{

    JavaFin<AllBinaryTiledLayer*> allBinaryTiledLayer = (JavaTemps(), javaFresh(this->getAllBinaryTiledLayer()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(RaceTrackGeographicMap::getCellPositionAtXYNoThrow(JavaTemps().keep(x +allBinaryTiledLayer->getXP()), JavaTemps().keep(y +allBinaryTiledLayer->getYP())));;
}




        #endif //ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_CPP

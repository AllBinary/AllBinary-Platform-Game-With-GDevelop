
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
        



        #ifndef ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/behavior/topview/GeographicMapTopViewMaskGameLayerBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.h>

      
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>

      
#include <org/allbinary/game/layer/GDCustomGameLayer.h>

      
#include <org/allbinary/game/physics/acceleration/GravityUtil.h>

      
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>

      
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/view/ViewPositionBase.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h")
#include "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h"
#elif __has_include("GeographicMapTopViewLayerBehavior.h")
#include "GeographicMapTopViewLayerBehavior.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/TopViewCharacterInterface.h")
#include "org/allbinary/game/behavior/topview/TopViewCharacterInterface.h"
#elif __has_include("TopViewCharacterInterface.h")
#include "TopViewCharacterInterface.h"
#endif


GeographicMapTopViewMaskGameLayerBehavior::GeographicMapTopViewMaskGameLayerBehavior(JavaBlank javaBlank) : GeographicMapTopViewLayerBehavior(javaBlank) {
            (void) javaBlank;
        }

        
GeographicMapTopViewMaskGameLayerBehavior::GeographicMapTopViewMaskGameLayerBehavior(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY) : GeographicMapTopViewMaskGameLayerBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(maxGravityActionIndex, autoStepBlocks, offsetY));
        }
        
auto GeographicMapTopViewMaskGameLayerBehavior::javaConstruct(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY) -> void
            {
        (JavaTemps(), JavaSuper<GeographicMapTopViewLayerBehavior>{this, maxGravityActionIndex});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
this->autoStepBlocks= autoStepBlocks;
    
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::gravity(VelocityProperties* velocityProperties, JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition) -> void{

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) != dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->geographicMapBehavior)->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, javaRaw(geographicMapCellPosition)));
    

    bool hasSolidBlock = (JavaTemps(), this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray));;
    

                        if(!hasSolidBlock)
                        
                                    {
                                    (JavaTemps(), javaHere(this->gravityUtil)->process(velocityProperties, JavaTemps().keep(javaHere(this->gravityUtil)->GAME_GRAVITY_VELOCITY)));
    
(JavaTemps(), javaHere(velocityProperties)->limitXYToForwardAndReverseMaxVelocity());
    
(JavaTemps(), this->GeographicMapTopViewLayerBehavior::gravity());
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::get(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, BasicArrayList* geographicMapCellPositionList, AllBinaryLayer* layer, int32_t x, int32_t y) -> BasicArrayList*{

    JavaFin<GDCustomGameLayer*> customGameLayer = (JavaTemps(), javaFresh(javaCast<GDCustomGameLayer*>(javaRaw(layer))));;
    

    int32_t frame = (JavaTemps(), javaHere(JavaTemps().keep(customGameLayer->getIndexedAnimationInterface()))->getFrame());;
    

    JavaFin<Rectangle*> maskRectangle = (JavaTemps(), javaFresh(customGameLayer->rectangleArrayOfArrays[javaHere(JavaTemps().keep(customGameLayer->gdObject))->animation][frame]));;
    

    JavaFin<GPoint*> maskPoint = (JavaTemps(), javaFresh(maskRectangle->getPoint()));;
    

    JavaFin<ViewPositionBase*> viewPosition = (JavaTemps(), javaFresh(customGameLayer->getViewPosition()));;
    

    int32_t viewX = (JavaTemps(), viewPosition->getX());;
    

    int32_t viewY = (JavaTemps(), viewPosition->getY());;
    

    int32_t xCellPosition = (JavaTemps(), viewX +maskPoint->getX() + -x);;
    

    int32_t yCellPosition = (JavaTemps(), viewY +maskPoint->getY() + -y);;
    

    int32_t x2CellPosition = (JavaTemps(), viewX +maskPoint->getX() + -x +maskRectangle->getWidth());;
    

    int32_t y2CellPosition = (JavaTemps(), viewY +maskPoint->getY() + -y +maskRectangle->getHeight());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(geographicMapInterfaceArray[0]))->getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, javaRaw(geographicMapCellPositionList)));;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getLeftPosition(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, AllBinaryLayer* layer) -> GeographicMapCellPosition*{

    JavaFin<GDCustomGameLayer*> customGameLayer = (JavaTemps(), javaFresh(javaCast<GDCustomGameLayer*>(javaRaw(layer))));;
    

    int32_t frame = (JavaTemps(), javaHere(JavaTemps().keep(customGameLayer->getIndexedAnimationInterface()))->getFrame());;
    

    JavaFin<Rectangle*> maskRectangle = (JavaTemps(), javaFresh(customGameLayer->rectangleArrayOfArrays[javaHere(JavaTemps().keep(customGameLayer->gdObject))->animation][frame]));;
    

    JavaFin<GPoint*> maskPoint = (JavaTemps(), javaFresh(maskRectangle->getPoint()));;
    

    JavaFin<ViewPositionBase*> viewPosition = (JavaTemps(), javaFresh(customGameLayer->getViewPosition()));;
    

    int32_t viewX = (JavaTemps(), viewPosition->getX());;
    

    int32_t viewY = (JavaTemps(), viewPosition->getY());;
    

    int32_t xCellPosition = (JavaTemps(), viewX +maskPoint->getX());;
    

    int32_t yCellPosition = (JavaTemps(), viewY +maskPoint->getY() +maskRectangle->getHeight());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(geographicMapInterfaceArray[0]))->getCellPositionAtXYNoThrow(xCellPosition, yCellPosition));;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getRightPosition(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, AllBinaryLayer* layer) -> GeographicMapCellPosition*{

    JavaFin<GDCustomGameLayer*> customGameLayer = (JavaTemps(), javaFresh(javaCast<GDCustomGameLayer*>(javaRaw(layer))));;
    

    int32_t frame = (JavaTemps(), javaHere(JavaTemps().keep(customGameLayer->getIndexedAnimationInterface()))->getFrame());;
    

    JavaFin<Rectangle*> maskRectangle = (JavaTemps(), javaFresh(customGameLayer->rectangleArrayOfArrays[javaHere(JavaTemps().keep(customGameLayer->gdObject))->animation][frame]));;
    

    JavaFin<GPoint*> maskPoint = (JavaTemps(), javaFresh(maskRectangle->getPoint()));;
    

    JavaFin<ViewPositionBase*> viewPosition = (JavaTemps(), javaFresh(customGameLayer->getViewPosition()));;
    

    int32_t viewX = (JavaTemps(), viewPosition->getX());;
    

    int32_t viewY = (JavaTemps(), viewPosition->getY());;
    

    int32_t xCellPosition = (JavaTemps(), viewX +maskPoint->getX() +maskRectangle->getWidth());;
    

    int32_t yCellPosition = (JavaTemps(), viewY +maskPoint->getY() +maskRectangle->getHeight());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(geographicMapInterfaceArray[0]))->getCellPositionAtXYNoThrow(xCellPosition, yCellPosition));;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) -> GeographicMapCellPosition*{

    JavaFin<BasicArrayList*> geographicMapCellPositionList = this->unsafeGeographicMapCellPositionList;;
    
(JavaTemps(), this->get(geographicMapInterfaceArray, javaRaw(geographicMapCellPositionList), layer, x, y));
    

    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(this->getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, javaRaw(geographicMapCellPositionList), velocityProperties, layer)));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) == dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(geographicMapCellPosition);
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, BasicArrayList* geographicMapCellPositionList, VelocityProperties* velocityProperties, AllBinaryLayer* layer) -> GeographicMapCellPosition*{
(JavaTemps(), javaHere(this->unsafePossibleGeographicMapCellPositionList)->clear());
    

                        if((JavaTemps(), javaHere(geographicMapCellPositionList)->size() > 0))
                        
                                    {
                                    
    int32_t size = (JavaTemps(), javaHere(geographicMapCellPositionList)->size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

    JavaFin<GeographicMapCellPosition*> possibleStepGeographicMapCellPosition = (JavaTemps(), javaFresh(javaCast<GeographicMapCellPosition*>(JavaTemps().keep(javaHere(geographicMapCellPositionList)->get(index)))));;
    

    JavaFin<AllBinaryTiledLayer*> tiledLayer = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(geographicMapInterfaceArray[0]))->getAllBinaryTiledLayer()));;
    

                        if((JavaTemps(), possibleStepGeographicMapCellPosition->getColumn() > 0 && possibleStepGeographicMapCellPosition->getRow() > 0 && possibleStepGeographicMapCellPosition->getColumn() < tiledLayer->getColumns() && possibleStepGeographicMapCellPosition->getRow() < tiledLayer->getRows()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->geographicMapBehavior)->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, javaRaw(possibleStepGeographicMapCellPosition)));
    

    bool hasSolidBlock = (JavaTemps(), this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray));;
    

    bool hasOffMap = (JavaTemps(), this->isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray));;
    

                        if(hasSolidBlock || hasOffMap)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->unsafePossibleGeographicMapCellPositionList)->add(javaRaw(possibleStepGeographicMapCellPosition)));
    

                        }
                            

                                    }
                                
}


                        if((JavaTemps(), javaHere(this->unsafePossibleGeographicMapCellPositionList)->size() > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaCast<GeographicMapCellPosition*>(JavaTemps().keep(javaHere(this->unsafePossibleGeographicMapCellPositionList)->get(int32_t(0)))));

                                    }
                                

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::moveAndLand(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) -> void{

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) != dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    
    JavaFin<TopViewCharacterInterface*> topViewCharacterInterface = (JavaTemps(), javaFresh((javaCast<TopViewCharacterInterface*>(javaRaw(layer)))));;
    
(JavaTemps(), topViewCharacterInterface->terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y));
    

                                    }
                                
                        else {
                            
                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::move(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) -> bool{

    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(this->getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)));;
    
(JavaTemps(), this->moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, javaRaw(geographicMapCellPosition), velocityProperties, layer, x, y));
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) == dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::left(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) -> void{

    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(this->getLeftPosition(geographicMapInterfaceArray, layer)));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) != dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    
    JavaFin<GeographicMapCellPosition*> possibleStepGeographicMapCellPosition = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(geographicMapInterfaceArray[0]))->getGeographicMapCellPositionFactory()))->getAt(JavaTemps().keep(javaHere(geographicMapCellPosition)->getColumn()), JavaTemps().keep(javaHere(geographicMapCellPosition)->getRow() -1))));;
    
(JavaTemps(), javaHere(this->geographicMapBehavior)->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, javaRaw(possibleStepGeographicMapCellPosition)));
    

    bool hasSolidBlock = (JavaTemps(), this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray));;
    

    JavaFin<TopViewCharacterInterface*> topViewCharacterInterface = (JavaTemps(), javaFresh((javaCast<TopViewCharacterInterface*>(javaRaw(layer)))));;
    

                        if(hasSolidBlock)
                        
                                    {
                                    
                        if(this->autoStepBlocks)
                        
                                    {
                                    (JavaTemps(), topViewCharacterInterface->leftp());
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(velocityProperties)->getVelocityXBasicDecimalP()))->setint(int32_t(0)));
    

                        }
                            

                                    }
                                
                        else {
                            (JavaTemps(), topViewCharacterInterface->leftp());
    

                        }
                            

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::right(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) -> void{

    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(this->getRightPosition(geographicMapInterfaceArray, layer)));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) != dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    
    JavaFin<GeographicMapCellPosition*> possibleStepGeographicMapCellPosition = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(geographicMapInterfaceArray[0]))->getGeographicMapCellPositionFactory()))->getAt(JavaTemps().keep(javaHere(geographicMapCellPosition)->getColumn()), JavaTemps().keep(javaHere(geographicMapCellPosition)->getRow() -1))));;
    
(JavaTemps(), javaHere(this->geographicMapBehavior)->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, javaRaw(possibleStepGeographicMapCellPosition)));
    

    bool hasSolidBlock = (JavaTemps(), this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray));;
    

    JavaFin<TopViewCharacterInterface*> topViewCharacterInterface = (JavaTemps(), javaFresh((javaCast<TopViewCharacterInterface*>(javaRaw(layer)))));;
    

                        if(hasSolidBlock)
                        
                                    {
                                    
                        if(this->autoStepBlocks)
                        
                                    {
                                    (JavaTemps(), topViewCharacterInterface->rightp());
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(velocityProperties)->getVelocityXBasicDecimalP()))->setint(int32_t(0)));
    

                        }
                            

                                    }
                                
                        else {
                            (JavaTemps(), topViewCharacterInterface->rightp());
    

                        }
                            

                                    }
                                
}


    auto GeographicMapTopViewMaskGameLayerBehavior::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->gravityUtil= javaFresh(GravityUtil::getInstance()));
    
(JavaTemps(), this->geographicMapBehavior= javaFresh(JavaNew<MultiGeographicMapBehavior>().get()));
    
(JavaTemps(), this->unsafeGeographicMapCellPositionList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->unsafePossibleGeographicMapCellPositionList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_CPP

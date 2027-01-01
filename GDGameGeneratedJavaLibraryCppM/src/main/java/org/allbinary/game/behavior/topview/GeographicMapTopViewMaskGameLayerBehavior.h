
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
        



        #ifndef ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class MultiGeographicMapBehavior;
class AllBinaryTiledLayer;
class GDCustomGameLayer;
class GravityUtil;
class VelocityProperties;
class GPoint;
class Rectangle;
class AllBinaryLayer;
class LogUtil;
class BasicGeographicMap;
class GeographicMapCellPosition;
class GeographicMapCellType;
class SimpleGeographicMapCellPositionFactory;
class BasicArrayList;
class BasicArrayListD;
class ViewPositionBase;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h"
#if !__has_include("org/allbinary/game/behavior/topview/TopViewCharacterInterface.h") && __has_include("TopViewCharacterInterface.h")
#include "TopViewCharacterInterface.h"
#else
class TopViewCharacterInterface;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GeographicMapTopViewMaskGameLayerBehavior: public GeographicMapTopViewLayerBehavior {

    public: using JavaTwoStep = void;
    public: explicit GeographicMapTopViewMaskGameLayerBehavior(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<GravityUtil*> gravityUtil = {};

    private: /*final*/JavaFin<MultiGeographicMapBehavior*> geographicMapBehavior = {};

    public: /*final*/JavaFin<BasicArrayList*> unsafeGeographicMapCellPositionList = {};

    public: /*final*/JavaFin<BasicArrayList*> unsafePossibleGeographicMapCellPositionList = {};

    private: /*final*/bool autoStepBlocks = {};

public: GeographicMapTopViewMaskGameLayerBehavior(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY);
public: void javaConstruct(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY);

                //@Throws(Exception.constructor)
            
    public: virtual void gravity(VelocityProperties* velocityProperties, JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: BasicArrayList* get(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, BasicArrayList* geographicMapCellPositionList, AllBinaryLayer* layer, int32_t x, int32_t y);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: GeographicMapCellPosition* getLeftPosition(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, AllBinaryLayer* layer);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: GeographicMapCellPosition* getRightPosition(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, AllBinaryLayer* layer);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual GeographicMapCellPosition* getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual GeographicMapCellPosition* getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, BasicArrayList* geographicMapCellPositionList, VelocityProperties* velocityProperties, AllBinaryLayer* layer);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void moveAndLand(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual bool move(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void left(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void right(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray, JavaArray<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer);
    public: //array parameters by reference: temporaries

    private: void javaFields();


    public: using GeographicMapTopViewLayerBehavior::gravity;
};

            


        #endif //ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.h>)
#include <org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryTiledLayer.h>)
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDCustomGameLayer.h>)
#include <org/allbinary/game/layer/GDCustomGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/physics/acceleration/GravityUtil.h>)
#include <org/allbinary/game/physics/acceleration/GravityUtil.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/VelocityProperties.h>)
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>
#endif
#if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif
#if __has_include(<org/allbinary/graphics/Rectangle.h>)
#include <org/allbinary/graphics/Rectangle.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayer.h>)
#include <org/allbinary/layer/AllBinaryLayer.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>)
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>)
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/view/ViewPositionBase.h>)
#include <org/allbinary/view/ViewPositionBase.h>
#endif
#if __has_include("org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h")
#include "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/TopViewCharacterInterface.h")
#include "org/allbinary/game/behavior/topview/TopViewCharacterInterface.h"
#endif

        #endif
    

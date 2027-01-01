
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDGameLayerManager.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/GameInfo.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#elif __has_include("AllBinaryGameLayerManager.h")
#include "AllBinaryGameLayerManager.h"
#endif


GDGameLayerManager::GDGameLayerManager(JavaBlank javaBlank) : AllBinaryGameLayerManager(javaBlank) {
            (void) javaBlank;
        }

        
GDGameLayerManager::GDGameLayerManager(BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo) : GDGameLayerManager(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(backgroundBasicColor, foregroundBasicColor, gameInfo));
        }
        
auto GDGameLayerManager::javaConstruct(BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo) -> void
            {
        (JavaTemps(), JavaSuper<AllBinaryGameLayerManager>{this, backgroundBasicColor, foregroundBasicColor, gameInfo});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayerManager::remove(AllBinaryLayer* layerInterface) -> void{

                        if(layerInterface == 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(this->logUtil)->putF("Remove: null", this, "remove"));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), AllBinaryGameLayerManager::remove(layerInterface));
    
}


    auto GDGameLayerManager::getGeographicMapInterface() -> JavaArray<BasicGeographicMap*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->geographicMapInterfaceArray;
}


    auto GDGameLayerManager::setGeographicMapInterface(JavaArray<BasicGeographicMap*> geographicMapInterfaceArray) -> void{

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(commonStrings->START +this), this, JavaTemps().keep(commonStrings->PROCESS)));
    
this->geographicMapInterfaceArray= geographicMapInterfaceArray;
    
(JavaTemps(), this->geographicMapCellTypeArray_= javaFresh(JavaArray<GeographicMapCellType*>(JavaTemps().keep(this->geographicMapInterfaceArray.javaLength()))));
    

    JavaFin<GeographicMapEventHandler*> geographicMapEventHandler = (JavaTemps(), javaFresh(GeographicMapEventHandler::getInstance()));;
    
(JavaTemps(), geographicMapEventHandler->fireEvent());
    
(JavaTemps(), geographicMapEventHandler->removeAllListeners());
    
}


    auto GDGameLayerManager::geographicMapCellTypeArray() -> JavaArray<GeographicMapCellType*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->geographicMapCellTypeArray_;
}


    auto GDGameLayerManager::javaFields() -> void{
this->geographicMapInterfaceArray= BasicGeographicMap::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    
this->geographicMapCellTypeArray_= GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    
this->layout= 0;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_CPP

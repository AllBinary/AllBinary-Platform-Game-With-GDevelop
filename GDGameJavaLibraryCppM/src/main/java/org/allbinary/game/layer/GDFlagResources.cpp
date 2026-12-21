
        /*
                *  
                *  To change this template, choose Tools | Templates  and open the template in the editor.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDFlagResources.h"
        
#include <org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h>
#include <org/allbinary/graphics/form/ScrollCurrentSelectionForm.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/layer/GDRotationBehavior.h>
#include <org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/layer/waypoint/FlagGameResources.h>

      
#include <org/allbinary/logic/NullUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
decltype(GDFlagResources::instance) GDFlagResources::instance = NullUtil::getInstance()->NULL_OBJECT;

    auto GDFlagResources::getInstance() -> FlagGameResources* { static std::unique_ptr<GDFlagResources> value(new GDFlagResources()); return value.get(); }


GDFlagResources::GDFlagResources(){

    std::string ROOT = "/gd_flag";;
    

    std::string SMALL = "_64_by_64.png";;
    

    std::string MEDIUM = SMALL;;
    

    std::string SIZE_FOUR = SMALL;;
    

    std::string SIZE_FIVE = SMALL;;
    

    std::string SIZE_SIX = SMALL;;
    

    std::vector<std::string> SIZE = 
                                                        {
                                                            SMALL,MEDIUM,SIZE_FOUR,SIZE_FIVE,SIZE_SIX
                                                        };;
    
FlagGameResources::init(ROOT, SIZE);
    
this->NAME= "Player Waypoint";
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDFLAGRESOURCES_CPP

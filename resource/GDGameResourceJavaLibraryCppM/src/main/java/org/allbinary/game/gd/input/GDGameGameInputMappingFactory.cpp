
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
        



        #ifndef ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_CPP
        #define ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/input/GameKeyFactory.h>

      
#include <org/allbinary/game/input/mapping/GameInputMapping.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
auto GDGameGameInputMappingFactory::SINGLETON_owner() -> GDGameGameInputMappingFactory* { static std::unique_ptr<GDGameGameInputMappingFactory> value(new GDGameGameInputMappingFactory()); return value.get(); }
GDGameGameInputMappingFactory* GDGameGameInputMappingFactory::SINGLETON = nullptr;

    auto GDGameGameInputMappingFactory::getInstance() -> GDGameGameInputMappingFactory* { return SINGLETON_owner(); }


GDGameGameInputMappingFactory::GDGameGameInputMappingFactory() : gameInputMappingArray(std::vector<GameInputMapping*>(7)){

    GameKeyFactory* gameKeyFactory = GameKeyFactory::getInstance();;
    
this->gameInputMappingArray[0]= new GameInputMapping("Fire", gameKeyFactory->KEY_NUM1);
    
this->gameInputMappingArray[1]= new GameInputMapping("Up", gameKeyFactory->UP);
    
this->gameInputMappingArray[2]= new GameInputMapping("Left", gameKeyFactory->LEFT);
    
this->gameInputMappingArray[3]= new GameInputMapping("Right", gameKeyFactory->RIGHT);
    
this->gameInputMappingArray[4]= new GameInputMapping("Down", gameKeyFactory->DOWN);
    
this->gameInputMappingArray[5]= new GameInputMapping("Zoom Out", gameKeyFactory->KEY_NUM3);
    
this->gameInputMappingArray[6]= new GameInputMapping("Zoom In", gameKeyFactory->KEY_NUM0);
    
}


    auto GDGameGameInputMappingFactory::get() -> std::vector<GameInputMapping*>&{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameInputMappingArray;
}




        #endif //ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_CPP

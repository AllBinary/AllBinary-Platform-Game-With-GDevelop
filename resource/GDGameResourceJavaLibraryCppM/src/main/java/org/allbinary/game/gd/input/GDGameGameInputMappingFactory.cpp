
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
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/input/GameKeyFactory.h>

      
#include <org/allbinary/game/input/mapping/GameInputMapping.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameGameInputMappingFactory::GDGameGameInputMappingFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDGameGameInputMappingFactory::SINGLETON_owner() -> JavaVar<GDGameGameInputMappingFactory*>& { static JavaOnce<JavaVar<GDGameGameInputMappingFactory*>> value; return value.get([](JavaVar<GDGameGameInputMappingFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDGameGameInputMappingFactory>().get())); }); }
/*final*/JavaFin<GDGameGameInputMappingFactory*> GDGameGameInputMappingFactory::SINGLETON = std::move(GDGameGameInputMappingFactory::SINGLETON_owner());

    auto GDGameGameInputMappingFactory::getInstance() -> GDGameGameInputMappingFactory* { return JavaTemps().keep(SINGLETON != nullptr ? javaRaw(javaRaw(SINGLETON)) : javaRaw(JavaTemps().keep(SINGLETON_owner()))); }


GDGameGameInputMappingFactory::GDGameGameInputMappingFactory() : GDGameGameInputMappingFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameGameInputMappingFactory::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());

    JavaFin<GameKeyFactory*> gameKeyFactory = (JavaTemps(), javaFresh(GameKeyFactory::getInstance()));;
    
(JavaTemps(), this->gameInputMappingArray[0]= javaFresh(JavaNew<GameInputMapping>("Fire", JavaTemps().keep(gameKeyFactory->KEY_NUM1)).get()));
    
(JavaTemps(), this->gameInputMappingArray[1]= javaFresh(JavaNew<GameInputMapping>("Up", JavaTemps().keep(gameKeyFactory->UP)).get()));
    
(JavaTemps(), this->gameInputMappingArray[2]= javaFresh(JavaNew<GameInputMapping>("Left", JavaTemps().keep(gameKeyFactory->LEFT)).get()));
    
(JavaTemps(), this->gameInputMappingArray[3]= javaFresh(JavaNew<GameInputMapping>("Right", JavaTemps().keep(gameKeyFactory->RIGHT)).get()));
    
(JavaTemps(), this->gameInputMappingArray[4]= javaFresh(JavaNew<GameInputMapping>("Down", JavaTemps().keep(gameKeyFactory->DOWN)).get()));
    
(JavaTemps(), this->gameInputMappingArray[5]= javaFresh(JavaNew<GameInputMapping>("Zoom Out", JavaTemps().keep(gameKeyFactory->KEY_NUM3)).get()));
    
(JavaTemps(), this->gameInputMappingArray[6]= javaFresh(JavaNew<GameInputMapping>("Zoom In", JavaTemps().keep(gameKeyFactory->KEY_NUM0)).get()));
    
}


    auto GDGameGameInputMappingFactory::get() -> JavaArray<GameInputMapping*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameInputMappingArray;
}


    auto GDGameGameInputMappingFactory::javaFields() -> void{
(JavaTemps(), this->gameInputMappingArray= javaFresh(JavaArray<GameInputMapping*>(7)));
    
}




        #endif //ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_CPP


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
        



        #ifndef ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H
        #define ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GameKeyFactory;
class GameInputMapping;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameGameInputMappingFactory
            : public virtual Object
             {

    private: static GDGameGameInputMappingFactory* SINGLETON_owner();
    private: static GDGameGameInputMappingFactory* SINGLETON;

    public: static GDGameGameInputMappingFactory* getInstance();

    private: std::vector<GameInputMapping*> gameInputMappingArray;

public: GDGameGameInputMappingFactory();

    public: std::vector<GameInputMapping*>& get();

};

            


        #endif //ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_GD_INPUT_GDGAMEGAMEINPUTMAPPINGFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/GameKeyFactory.h>)
#include <org/allbinary/game/input/GameKeyFactory.h>
#endif
#if __has_include(<org/allbinary/game/input/mapping/GameInputMapping.h>)
#include <org/allbinary/game/input/mapping/GameInputMapping.h>
#endif

        #endif
    

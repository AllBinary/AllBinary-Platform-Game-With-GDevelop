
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class CollidableCompositeLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class TempGameLayerUtil
            : public virtual Object
             {

    private: static TempGameLayerUtil* instance_owner();
    private: static TempGameLayerUtil* instance;

    public: static TempGameLayerUtil* getInstance();


            
    public: TempGameLayerUtil();
        
    public: std::vector<CollidableCompositeLayer*> gameLayerArray;

    public: void clear();

    public: void clear2();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/CollidableCompositeLayer.h>)
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#endif

        #endif
    

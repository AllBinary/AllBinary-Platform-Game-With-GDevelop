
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
        



        #ifndef ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class CollidableCompositeLayer;
class LogUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDDestroyableSimpleBehavior: public DestroyableSimpleBehavior {

    public: using JavaTwoStep = void;
    public: explicit GDDestroyableSimpleBehavior(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

public: GDDestroyableSimpleBehavior(CollidableCompositeLayer* ownerLayer);
public: void javaConstruct(CollidableCompositeLayer* ownerLayer);

    public: virtual void setDestroyed(bool destroyed);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/CollidableCompositeLayer.h>)
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include("org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h"
#endif

        #endif
    

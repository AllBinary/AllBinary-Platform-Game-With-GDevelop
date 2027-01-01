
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/collision/CollidableBaseBehavior.h>
class CollidableInterfaceCompositeInterface;
class Group;

class CollidableCompositeLayer;
class GDNode;
class ForcedLogUtil;
class StringMaker;
class StringUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h") && __has_include("GDConditionWithGroupActions.h")
#include "GDConditionWithGroupActions.h"
#else
class GDConditionWithGroupActions;
#endif
#if !__has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h") && __has_include("CollidableDestroyableDamageableLayer.h")
#include "CollidableDestroyableDamageableLayer.h"
#else
class CollidableDestroyableDamageableLayer;
#endif
#if !__has_include("org/allbinary/game/layer/special/TempGameLayerUtil.h") && __has_include("TempGameLayerUtil.h")
#include "TempGameLayerUtil.h"
#else
class TempGameLayerUtil;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDWithAllBinaryCollidableBehavior: public CollidableBaseBehavior {

    public: using JavaTwoStep = void;
    public: explicit GDWithAllBinaryCollidableBehavior(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDConditionWithGroupActions*> conditionWIthGroupActions = {};

public: GDWithAllBinaryCollidableBehavior(GDConditionWithGroupActions* collidableBehavior, bool collidable);
public: void javaConstruct(GDConditionWithGroupActions* collidableBehavior, bool collidable);

    private: const /*final*/std::string IS_COLLISION = "isCollision";

    public: virtual bool isCollision(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer);

                //@Throws(Exception.constructor)
            
    public: virtual void collide(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer);

    public: virtual bool isCollisionInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface);

                //@Throws(Exception.constructor)
            
    public: virtual void collideInterface(CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface);

    public: virtual std::string toString(CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer, StringMaker* stringBuilder);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDWITHALLBINARYCOLLIDABLEBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/game/collision/CollidableBaseBehavior.h>)
#include <org/allbinary/game/collision/CollidableBaseBehavior.h>
#endif
#if __has_include(<org/allbinary/game/collision/CollidableInterfaceCompositeInterface.h>)
#include <org/allbinary/game/collision/CollidableInterfaceCompositeInterface.h>
#endif
#if __has_include(<org/allbinary/game/identification/Group.h>)
#include <org/allbinary/game/identification/Group.h>
#endif

#if __has_include(<org/allbinary/game/layer/CollidableCompositeLayer.h>)
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDNode.h>)
#include <org/allbinary/game/layout/GDNode.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/ForcedLogUtil.h>)
#include <org/allbinary/logic/communication/log/ForcedLogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h")
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h")
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/special/TempGameLayerUtil.h")
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#endif

        #endif
    

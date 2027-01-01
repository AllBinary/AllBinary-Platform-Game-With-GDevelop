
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDNodeUtil.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#elif __has_include("GDNode.h")
#include "GDNode.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNodes.h")
#include "org/allbinary/game/layout/GDNodes.h"
#elif __has_include("GDNodes.h")
#include "GDNodes.h"
#endif


GDNodeUtil::GDNodeUtil() : GDNodeUtil(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDNodeUtil::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDNodeUtil::GDNodeUtil(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDNodeUtil::instance_owner() -> JavaVar<GDNodeUtil*>& { static JavaOnce<JavaVar<GDNodeUtil*>> value; return value.get([](JavaVar<GDNodeUtil*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDNodeUtil>().get())); }); }
/*final*/JavaFin<GDNodeUtil*> GDNodeUtil::instance = std::move(GDNodeUtil::instance_owner());

    auto GDNodeUtil::getInstance() -> GDNodeUtil* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDNodeUtil::getOrCreateInstance(int32_t index) -> GDNodes*{

        while((JavaTemps(), index > javaHere(this->gdNodesList)->size() -1))
        {
(JavaTemps(), javaHere(this->gdNodesList)->add(JavaTemps().keep(JavaNew<GDNodes>().get())));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaCast<GDNodes*>(JavaTemps().keep(javaHere(this->gdNodesList)->get(index))));
}


    auto GDNodeUtil::javaFields() -> void{
(JavaTemps(), this->NULL_GDNODE= javaFresh(JavaNew<GDNode>(javaRaw(Integer.MIN_VALUE)).get()));
    
(JavaTemps(), this->gdNodesList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_CPP

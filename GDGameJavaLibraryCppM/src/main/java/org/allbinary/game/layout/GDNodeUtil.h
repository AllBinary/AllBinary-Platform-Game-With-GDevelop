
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Integer.h"
        
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layout/GDNode.h") && __has_include("GDNode.h")
#include "GDNode.h"
#else
class GDNode;
#endif
#if !__has_include("org/allbinary/game/layout/GDNodes.h") && __has_include("GDNodes.h")
#include "GDNodes.h"
#else
class GDNodes;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDNodeUtil
            : public virtual Object
             {

    private: static JavaVar<GDNodeUtil*>& instance_owner();
    private: static /*final*/JavaFin<GDNodeUtil*> instance;

    public: static GDNodeUtil* getInstance();


            
    public: GDNodeUtil();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDNodeUtil(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDNode*> NULL_GDNODE = {};

    public: /*final*/JavaFin<BasicArrayList*> gdNodesList = {};

    public: virtual GDNodes* getOrCreateInstance(int32_t index);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_H_COMPLETE
        #if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNodes.h")
#include "org/allbinary/game/layout/GDNodes.h"
#endif

        #endif
    

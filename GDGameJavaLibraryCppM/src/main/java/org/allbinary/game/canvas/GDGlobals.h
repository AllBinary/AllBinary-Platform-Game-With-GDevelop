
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GroupFactory;
class NullUtil;
class CommonStrings;
class ArrayUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGlobals
            : public virtual Object
             {


            
    public: GDGlobals();
        
    /*protected*/ public: NullUtil* nullUtil;

    /*protected*/ public: ArrayUtil* arrayUtil;

    /*protected*/ public: GroupFactory* groupFactory;

    /*protected*/ public: CommonStrings* commonStrings;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_COMPLETE
        #if __has_include(<org/allbinary/game/identification/GroupFactory.h>)
#include <org/allbinary/game/identification/GroupFactory.h>
#endif
#if __has_include(<org/allbinary/logic/NullUtil.h>)
#include <org/allbinary/logic/NullUtil.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/util/ArrayUtil.h>)
#include <org/allbinary/util/ArrayUtil.h>
#endif

        #endif
    

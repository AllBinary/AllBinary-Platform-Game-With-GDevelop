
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringMaker;
class CommonSeps;
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDConditionWithGroupActions
            : public virtual Object
             {

    private: static JavaVar<GDConditionWithGroupActions*>& NULL_GD_CONDITION_WITH_GROUP_ACTIONS_owner();
    public: static JavaOwned<JavaVar<GDConditionWithGroupActions*>, &NULL_GD_CONDITION_WITH_GROUP_ACTIONS_owner> NULL_GD_CONDITION_WITH_GROUP_ACTIONS;

    public: using JavaTwoStep = void;
    public: explicit GDConditionWithGroupActions(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<BasicArrayList*> groupWithActionsList = {};

    public: /*final*/JavaFin<BasicArrayList*> actionForGroupsList = {};

public: GDConditionWithGroupActions();
public: void javaConstruct();

    public: virtual void append(StringMaker* stringBuilder);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif

        #endif
    

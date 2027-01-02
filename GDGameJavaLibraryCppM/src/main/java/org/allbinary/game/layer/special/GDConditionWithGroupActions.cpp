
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDConditionWithGroupActions::GDConditionWithGroupActions(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS_owner() -> JavaVar<GDConditionWithGroupActions*>& { static JavaOnce<JavaVar<GDConditionWithGroupActions*>> value; return value.get([](JavaVar<GDConditionWithGroupActions*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDConditionWithGroupActions>().get())); }); }
decltype(GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS) GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS = std::move(GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS_owner());

GDConditionWithGroupActions::GDConditionWithGroupActions() : GDConditionWithGroupActions(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDConditionWithGroupActions::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


    auto GDConditionWithGroupActions::append(StringMaker* stringBuilder) -> void{
(JavaTemps(), javaHere(stringBuilder)->append("GDConditionWithGroupActions: "));
    

    int32_t size = (JavaTemps(), javaHere(this->groupWithActionsList)->size());;
    
(JavaTemps(), javaHere(stringBuilder)->appendint(size));
    
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(javaHere(JavaTemps().keep(CommonSeps::getInstance()))->SPACE)));
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(stringBuilder)->append(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->groupWithActionsList)->get(index))))));
    
}

}


    auto GDConditionWithGroupActions::javaFields() -> void{
(JavaTemps(), this->groupWithActionsList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->actionForGroupsList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_GDCONDITIONWITHGROUPACTIONS_CPP

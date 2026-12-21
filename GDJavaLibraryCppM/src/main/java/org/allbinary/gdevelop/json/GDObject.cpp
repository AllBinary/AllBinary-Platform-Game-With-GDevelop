
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDObject.h"
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#elif __has_include("GDVariable.h")
#include "GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDEffect.h")
#include "org/allbinary/gdevelop/json/GDEffect.h"
#elif __has_include("GDEffect.h")
#include "GDEffect.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDBehavior.h")
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif


GDObject::GDObject(std::string type, JSONObject* jsonObject) : variableList(new BasicArrayListD()), effectsList(new BasicArrayListD()), behaviorContentList(new BasicArrayListD()){
this->jsonObject= jsonObject;
    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->type= type;
    
this->name= jsonObject->getString(gdProjectStrings->NAME);
    

                        if(jsonObject->has(gdProjectStrings->TAGS))
                        
                                    {
                                    this->tags= jsonObject->getString(gdProjectStrings->TAGS);
    

                                    }
                                
                        else {
                            this->tags= StringUtil::getInstance()->EMPTY_STRING;
    

                        }
                            

    JSONArray* variableJSONArray = jsonObject->getJSONArray(gdProjectStrings->VARIABLES);;
    

    int32_t size = variableJSONArray->length();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->variableList, new GDVariable(variableJSONArray->getJSONObject(index))));;
    
}


                        if(jsonObject->has(gdProjectStrings->EFFECTS))
                        
                                    {
                                    
    JSONArray* effectsJSONArray = jsonObject->getJSONArray(gdProjectStrings->EFFECTS);;
    
size= effectsJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->effectsList, new GDEffect(effectsJSONArray->getJSONObject(index))));;
    
}


                                    }
                                

    JSONArray* behaviorsJSONArray = jsonObject->getJSONArray(gdProjectStrings->BEHAVIORS);;
    
size= behaviorsJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->behaviorContentList, new GDBehavior(behaviorsJSONArray->getJSONObject(index))));;
    
}

}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_CPP


        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDVARIABLE_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDVARIABLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDVariable.h"
        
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

      
#include <org/allbinary/util/ABHashMap.h>

      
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
#if __has_include("org/allbinary/gdevelop/json/GDTypeFactory.h")
#include "org/allbinary/gdevelop/json/GDTypeFactory.h"
#elif __has_include("GDTypeFactory.h")
#include "GDTypeFactory.h"
#endif


GDVariable::GDVariable(JSONObject* jsonObject) : childVariableMap(new ABHashMap<std::string, GDVariable*>()), childVariableList(new BasicArrayListD()){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    GDTypeFactory* typeFactory = GDTypeFactory::getInstance();;
    
this->type= typeFactory->get(jsonObject->getString(gdProjectStrings->TYPE));
    

    std::string string;;
    

    double value;;
    

    bool boolValue;;
    

                        if(typeFactory->isPrimitive(this->type))
                        
                                    {
                                    
                        if(this->type == typeFactory->STRING)
                        
                                    {
                                    string= jsonObject->getString(gdProjectStrings->VALUE);
    
value= 0;
    
boolValue= false;
    

                                    }
                                
                             else 
                        if(this->type == typeFactory->NUMBER)
                        
                                    {
                                    string= StringUtil::getInstance()->EMPTY_STRING;
    
value= jsonObject->getDouble(gdProjectStrings->VALUE);
    
boolValue= false;
    

                                    }
                                
                             else 
                        if(this->type == typeFactory->BOOLEAN)
                        
                                    {
                                    string= StringUtil::getInstance()->EMPTY_STRING;
    
value= 0;
    
boolValue= jsonObject->getBoolean(gdProjectStrings->VALUE);
    

                                    }
                                
                        else {
                            string= StringUtil::getInstance()->EMPTY_STRING;
    
value= 0;
    
boolValue= false;
    

                        }
                            

                                    }
                                
                        else {
                            string= StringUtil::getInstance()->EMPTY_STRING;
    
value= 0;
    
boolValue= false;
    

                        if(jsonObject->has(gdProjectStrings->CHILDREN))
                        
                                    {
                                    
    JSONArray* variableJSONArray = jsonObject->getJSONArray(gdProjectStrings->CHILDREN);;
    

    int32_t size = variableJSONArray->length();;
    

    JSONObject* childJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
childJSONObject= variableJSONArray->getJSONObject(index);
    

                        if(this->type == typeFactory->STRUCTURE)
                        
                                    {
                                    this->childVariableMap->put(childJSONObject->getString(gdProjectStrings->NAME), new GDVariable(childJSONObject));
    

                                    }
                                
                             else 
                        if(this->type == typeFactory->ARRAY)
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->childVariableList, new GDVariable(childJSONObject)));;
    

                                    }
                                
}


                                    }
                                

                        }
                            
this->string= string;
    
this->value= value;
    
this->boolValue= boolValue;
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDVARIABLE_CPP


        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDInitialInstance.h"
        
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
        
            #include "java/lang/Double.h"
        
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
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#elif __has_include("GDVariable.h")
#include "GDVariable.h"
#endif


GDInitialInstance::GDInitialInstance(JSONObject* jsonObject) : numberPropertiesMap(new ABHashMap<std::string, double>()), stringPropertiesMap(new ABHashMap<std::string, std::string>()), initialVariableList(new BasicArrayListD()){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->name= jsonObject->getString(gdProjectStrings->NAME);
    
this->x= jsonObject->getDouble(gdProjectStrings->X);
    
this->y= jsonObject->getDouble(gdProjectStrings->Y);
    
this->angle= jsonObject->getDouble(gdProjectStrings->ANGLE);
    
this->zOrder= jsonObject->getInt(gdProjectStrings->Z_ORDER);
    
this->personalizedSize= jsonObject->getBoolean(gdProjectStrings->CUSTOM_SIZE);
    
this->layer= jsonObject->getString(gdProjectStrings->LAYER);
    
this->width= jsonObject->getDouble(gdProjectStrings->WIDTH);
    
this->height= jsonObject->getDouble(gdProjectStrings->HEIGHT);
    
this->persistentUuid= jsonObject->getString(gdProjectStrings->PERSISTED_UUID);
    

    JSONArray* numberPropertiesJSONArray = jsonObject->getJSONArray(gdProjectStrings->NUMBER_PROPERTIES);;
    

    int32_t size = numberPropertiesJSONArray->length();;
    

    JSONObject* nextJSONObject;;
    

    std::string name;;
    

    double valueAsDouble;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= numberPropertiesJSONArray->getJSONObject(index);
    
name= nextJSONObject->getString(gdProjectStrings->NAME);
    
valueAsDouble= nextJSONObject->getDouble(gdProjectStrings->VALUE);
    
this->numberPropertiesMap->put(name, valueAsDouble);
    
}


    JSONArray* stringPropertiesJSONArray = jsonObject->getJSONArray(gdProjectStrings->STRING_PROPERTIES);;
    
size= stringPropertiesJSONArray->length();
    

    std::string value;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= stringPropertiesJSONArray->getJSONObject(index);
    
name= nextJSONObject->getString(gdProjectStrings->NAME);
    
value= nextJSONObject->getString(gdProjectStrings->VALUE);
    
this->stringPropertiesMap->put(name, value);
    
}


    JSONArray* variableJSONArray = jsonObject->getJSONArray(gdProjectStrings->INITIAL_VARIABLE);;
    
size= variableJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->initialVariableList, new GDVariable(variableJSONArray->getJSONObject(index))));;
    
}

}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_CPP

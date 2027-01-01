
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


GDInitialInstance::GDInitialInstance(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInitialInstance::GDInitialInstance(JSONObject* jsonObject) : GDInitialInstance(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(jsonObject));
        }
        
auto GDInitialInstance::javaConstruct(JSONObject* jsonObject) -> void
            {
        (JavaTemps(), this->javaFields());

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    
(JavaTemps(), this->name= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(gdProjectStrings->NAME))));
    
(JavaTemps(), this->x= javaFresh(javaHere(jsonObject)->getDouble(JavaTemps().keep(gdProjectStrings->X))));
    
(JavaTemps(), this->y= javaFresh(javaHere(jsonObject)->getDouble(JavaTemps().keep(gdProjectStrings->Y))));
    
(JavaTemps(), this->angle= javaFresh(javaHere(jsonObject)->getDouble(JavaTemps().keep(gdProjectStrings->ANGLE))));
    
(JavaTemps(), this->zOrder= javaFresh(javaHere(jsonObject)->getInt(JavaTemps().keep(gdProjectStrings->Z_ORDER))));
    
(JavaTemps(), this->personalizedSize= javaFresh(javaHere(jsonObject)->getBoolean(JavaTemps().keep(gdProjectStrings->CUSTOM_SIZE))));
    
(JavaTemps(), this->layer= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(gdProjectStrings->LAYER))));
    
(JavaTemps(), this->width= javaFresh(this->personalizedSize || javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->WIDTH))
                        ?
                                javaHere(jsonObject)->getDouble(JavaTemps().keep(gdProjectStrings->WIDTH))
                                :

                            0));
    
(JavaTemps(), this->height= javaFresh(this->personalizedSize || javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->HEIGHT))
                        ?
                                javaHere(jsonObject)->getDouble(JavaTemps().keep(gdProjectStrings->HEIGHT))
                                :

                            0));
    
(JavaTemps(), this->persistentUuid= javaFresh(javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->PERSISTED_UUID))
                        ?
                                javaHere(jsonObject)->getString(JavaTemps().keep(gdProjectStrings->PERSISTED_UUID))
                                :

                            ""));
    

    JavaFin<JSONArray*> numberPropertiesJSONArray = (JavaTemps(), javaFresh(javaHere(jsonObject)->getJSONArray(JavaTemps().keep(gdProjectStrings->NUMBER_PROPERTIES))));;
    

    int32_t size = (JavaTemps(), numberPropertiesJSONArray->length());;
    

    JavaVar<JSONObject*> nextJSONObject;;
    

    std::string name;;
    

    double valueAsDouble;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), nextJSONObject= javaFresh(numberPropertiesJSONArray->getJSONObject(index)));
    
(JavaTemps(), name= nextJSONObject->getString(JavaTemps().keep(gdProjectStrings->NAME)));
    
(JavaTemps(), valueAsDouble= nextJSONObject->getDouble(JavaTemps().keep(gdProjectStrings->VALUE)));
    
(JavaTemps(), javaHere(this->numberPropertiesMap)->put(name, valueAsDouble));
    
}


    JavaFin<JSONArray*> stringPropertiesJSONArray = (JavaTemps(), javaFresh(javaHere(jsonObject)->getJSONArray(JavaTemps().keep(gdProjectStrings->STRING_PROPERTIES))));;
    
(JavaTemps(), size= stringPropertiesJSONArray->length());
    

    std::string value;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), nextJSONObject= javaFresh(stringPropertiesJSONArray->getJSONObject(index)));
    
(JavaTemps(), name= nextJSONObject->getString(JavaTemps().keep(gdProjectStrings->NAME)));
    
(JavaTemps(), value= nextJSONObject->getString(JavaTemps().keep(gdProjectStrings->VALUE)));
    
(JavaTemps(), javaHere(this->stringPropertiesMap)->put(name, value));
    
}


    JavaFin<JSONArray*> variableJSONArray = (JavaTemps(), javaFresh(javaHere(jsonObject)->getJSONArray(JavaTemps().keep(gdProjectStrings->INITIAL_VARIABLE))));;
    
(JavaTemps(), size= variableJSONArray->length());
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(this->initialVariableList)->add(JavaTemps().keep(JavaNew<GDVariable>(JavaTemps().keep(variableJSONArray->getJSONObject(index))).get())));
    
}

}


    auto GDInitialInstance::javaFields() -> void{
(JavaTemps(), this->numberPropertiesMap= javaFresh(JavaNew<ABHashMap<std::string, double>>().get()));
    
(JavaTemps(), this->stringPropertiesMap= javaFresh(JavaNew<ABHashMap<std::string, std::string>>().get()));
    
(JavaTemps(), this->initialVariableList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_CPP

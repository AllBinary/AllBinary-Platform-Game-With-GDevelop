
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


GDObject::GDObject(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDObject::GDObject(std::string type, JSONObject* jsonObject) : GDObject(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(type, jsonObject));
        }
        
auto GDObject::javaConstruct(std::string type, JSONObject* jsonObject) -> void
            {
        (JavaTemps(), this->javaFields());
this->jsonObject= jsonObject;
    

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    
this->type= type;
    
(JavaTemps(), this->name= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(gdProjectStrings->NAME))));
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->TAGS))))
                        
                                    {
                                    (JavaTemps(), this->tags= javaFresh(javaHere(jsonObject)->getString(JavaTemps().keep(gdProjectStrings->TAGS))));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->tags= javaFresh(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING));
    

                        }
                            

    JavaFin<JSONArray*> variableJSONArray = (JavaTemps(), javaFresh(javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->VARIABLES))
                        ?
                                javaHere(jsonObject)->getJSONArray(JavaTemps().keep(gdProjectStrings->VARIABLES))
                                :

                            JavaNew<JSONArray>().get()));;
    

    int32_t size = (JavaTemps(), variableJSONArray->length());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(this->variableList)->add(JavaTemps().keep(JavaNew<GDVariable>(JavaTemps().keep(variableJSONArray->getJSONObject(index))).get())));
    
}


                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->EFFECTS))))
                        
                                    {
                                    
    JavaFin<JSONArray*> effectsJSONArray = (JavaTemps(), javaFresh(javaHere(jsonObject)->getJSONArray(JavaTemps().keep(gdProjectStrings->EFFECTS))));;
    
(JavaTemps(), size= effectsJSONArray->length());
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(this->effectsList)->add(JavaTemps().keep(JavaNew<GDEffect>(JavaTemps().keep(effectsJSONArray->getJSONObject(index))).get())));
    
}


                                    }
                                

    JavaFin<JSONArray*> behaviorsJSONArray = (JavaTemps(), javaFresh(javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->BEHAVIORS))
                        ?
                                javaHere(jsonObject)->getJSONArray(JavaTemps().keep(gdProjectStrings->BEHAVIORS))
                                :

                            JavaNew<JSONArray>().get()));;
    
(JavaTemps(), size= behaviorsJSONArray->length());
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(this->behaviorContentList)->add(JavaTemps().keep(JavaNew<GDBehavior>(JavaTemps().keep(behaviorsJSONArray->getJSONObject(index))).get())));
    
}

}


    auto GDObject::javaFields() -> void{
(JavaTemps(), this->variableList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->effectsList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->behaviorContentList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_CPP

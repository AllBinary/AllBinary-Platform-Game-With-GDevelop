
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDEffect.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
#include <org/allbinary/util/ABHashMap.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif


GDEffect::GDEffect(JSONObject* jsonObject) : doubleParameterMap(new ABHashMap<std::string, double>()), stringParameterMap(new ABHashMap<std::string, std::string>()), booleanParameterMap(new ABHashMap<std::string, bool>()){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->name= jsonObject->getString(gdProjectStrings->NAME);
    
this->effectType= jsonObject->getString(gdProjectStrings->EFFECT_TYPE);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_CPP

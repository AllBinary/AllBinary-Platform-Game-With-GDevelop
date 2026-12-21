
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
template<typename T1, typename T2> class ABHashMap;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/GDProjectStrings.h") && __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#else
class GDProjectStrings;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDEffect
            : public virtual Object
             {

    public: std::string name = {};

    public: std::string effectType = {};

    public: ABHashMap<std::string, double>* doubleParameterMap;

    public: ABHashMap<std::string, std::string>* stringParameterMap;

    public: ABHashMap<std::string, bool>* booleanParameterMap;

public: GDEffect(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDEFFECT_H_COMPLETE
        #if __has_include(<org/allbinary/util/ABHashMap.h>)
#include <org/allbinary/util/ABHashMap.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif

        #endif
    

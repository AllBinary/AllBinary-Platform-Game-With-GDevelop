
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringUtil;
class BasicArrayList;
class BasicArrayListD;
class JSONArray;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/GDProjectStrings.h") && __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#else
class GDProjectStrings;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDVariable.h") && __has_include("GDVariable.h")
#include "GDVariable.h"
#else
class GDVariable;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDEffect.h") && __has_include("GDEffect.h")
#include "GDEffect.h"
#else
class GDEffect;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDBehavior.h") && __has_include("GDBehavior.h")
#include "GDBehavior.h"
#else
class GDBehavior;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDObject
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDObject(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<JSONObject*> jsonObject = {};

    public: /*final*/std::string type = {};

    public: /*final*/std::string name = {};

    public: /*final*/std::string tags = {};

    public: /*final*/JavaFin<BasicArrayList*> variableList = {};

    public: /*final*/JavaFin<BasicArrayList*> effectsList = {};

    public: /*final*/JavaFin<BasicArrayList*> behaviorContentList = {};

public: GDObject(std::string type, JSONObject* jsonObject);
public: void javaConstruct(std::string type, JSONObject* jsonObject);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDOBJECT_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/json/JSONArray.h>)
#include <org/json/JSONArray.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDEffect.h")
#include "org/allbinary/gdevelop/json/GDEffect.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDBehavior.h")
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#endif

        #endif
    

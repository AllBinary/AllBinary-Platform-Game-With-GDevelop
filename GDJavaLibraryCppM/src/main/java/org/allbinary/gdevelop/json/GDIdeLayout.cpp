
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDIdeLayout.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/json/JSONArray.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDEditorSettings.h")
#include "org/allbinary/gdevelop/json/GDEditorSettings.h"
#elif __has_include("GDEditorSettings.h")
#include "GDEditorSettings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif


GDIdeLayout::GDIdeLayout(JSONObject* jsonObject){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->editorSettings= new GDEditorSettings(jsonObject->getJSONObject(gdProjectStrings->EDITOR_SETTINGS));
    
this->objectsGroups= jsonObject->getJSONArray(gdProjectStrings->OBJECT_GROUPS);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDIDELAYOUT_CPP

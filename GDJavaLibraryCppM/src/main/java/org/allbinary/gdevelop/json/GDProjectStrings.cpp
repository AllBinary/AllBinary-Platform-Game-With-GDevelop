
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDProjectStrings.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDProjectStrings::GDProjectStrings() {
        }
        auto GDProjectStrings::instance_owner() -> GDProjectStrings* { static std::unique_ptr<GDProjectStrings> value(new GDProjectStrings()); return value.get(); }
GDProjectStrings* GDProjectStrings::instance = nullptr;

    auto GDProjectStrings::getInstance() -> GDProjectStrings* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECTSTRINGS_CPP


        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDIncludeConfigFactory::GDIncludeConfigFactory() {
        }
        auto GDIncludeConfigFactory::instance_owner() -> GDIncludeConfigFactory* { static std::unique_ptr<GDIncludeConfigFactory> value(new GDIncludeConfigFactory()); return value.get(); }
GDIncludeConfigFactory* GDIncludeConfigFactory::instance = nullptr;

    auto GDIncludeConfigFactory::getInstance() -> GDIncludeConfigFactory* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_CPP

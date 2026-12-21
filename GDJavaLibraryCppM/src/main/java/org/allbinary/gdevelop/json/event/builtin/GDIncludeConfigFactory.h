
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDIncludeConfigFactory
            : public virtual Object
             {

    private: static GDIncludeConfigFactory* instance_owner();
    private: static GDIncludeConfigFactory* instance;

    public: static GDIncludeConfigFactory* getInstance();


            
    public: GDIncludeConfigFactory();
        
    public: const int32_t INCLUDE_ALL = 0;

    public: const int32_t INCLUDE_EVENTS_GROUP = 1;

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDINCLUDECONFIGFACTORY_H_COMPLETE
        
        #endif
    


        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H
        #define ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDProjectBehaviorsSharedData
            : public virtual Object
             {

    private: static GDProjectBehaviorsSharedData* NULL_GDBEHAVIORSHAREDDATA_owner();
    public: static GDProjectBehaviorsSharedData* NULL_GDBEHAVIORSHAREDDATA;

    public: std::string type = {};

public: GDProjectBehaviorsSharedData(std::string type);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_PROJECT_GDPROJECTBEHAVIORSSHAREDDATA_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif

        #endif
    

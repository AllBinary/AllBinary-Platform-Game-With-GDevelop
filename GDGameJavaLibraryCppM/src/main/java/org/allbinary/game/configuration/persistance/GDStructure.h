
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2026 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H
        #define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDStructure
            : public virtual Object
             {

    private: static JavaVar<GDStructure*>& instance_owner();
    private: static /*final*/JavaFin<GDStructure*> instance;

    public: static GDStructure* getInstance();


            
    public: GDStructure();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDStructure(JavaBlank javaBlank);
        
    public: int32_t Size = {};

    public: virtual int32_t getJSONType();

    public: virtual std::string toJSONAsString();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_GDSTRUCTURE_H_COMPLETE
        
        #endif
    

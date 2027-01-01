
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDInitialVariables
            : public virtual Object
             {

    private: static JavaVar<GDInitialVariables*>& instance_owner();
    private: static /*final*/JavaFin<GDInitialVariables*> instance;

    public: static GDInitialVariables* getInstance();


            
    public: GDInitialVariables();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDInitialVariables(JavaBlank javaBlank);
        
    public: virtual void reset();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_H_COMPLETE
        
        #endif
    


        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDObjectStrings
            : public virtual Object
             {

    private: static JavaVar<GDObjectStrings*>& instance_owner();
    private: static /*final*/JavaFin<GDObjectStrings*> instance;

    public: static GDObjectStrings* getInstance();


            
    public: GDObjectStrings();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDObjectStrings(JavaBlank javaBlank);
        
    public: const /*final*/std::string GDOBJECT = "GDObject";

    public: const /*final*/std::string NAME = "name";

    public: const /*final*/std::string GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null";

    public: const /*final*/std::string CALLING_GDNODE = " calling GDNode: ";

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_H_COMPLETE
        
        #endif
    
